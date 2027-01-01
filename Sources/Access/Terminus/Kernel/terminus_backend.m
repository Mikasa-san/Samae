//
//  terminus_backend.m
//  Terminus
//
//  Thin compatibility layer over the vendored Terminus primitive.
//

#import "terminus_backend.h"

#import <Foundation/Foundation.h>
#import <stdatomic.h>
#import <string.h>
#import <sys/sysctl.h>
#import <sys/time.h>
#import <dispatch/dispatch.h>
#import <errno.h>
#import <limits.h>
#import <fcntl.h>
#import <pthread.h>
#import <signal.h>
#import <stdlib.h>
#import <sys/socket.h>
#import <sys/stat.h>
#import <sys/un.h>
#import <unistd.h>

// Use explicit relative include paths: Terminus already has a different krw.h
// in this directory, and quoted includes search the including file's
// directory first.
#import "../Engine/Sources/KRW/krw.h"
#import "../Engine/Sources/KRW/krw_private.h"
#import "../Engine/Sources/KRW/target_profile.h"
#import "../Engine/Sources/KRW/kernel_manifest.h"
#import "terminus_beta_build.h"
#import "os_version_gate.h"
#import "../Engine/Sources/KRW/build_alias.h"
#import "../Engine/Sources/KRW/duo_milestone.h"
#import "terminus_duo_selftest.h"
#import "terminus_a13_legacy.h"
#import "offsets.h"
#import "../SamaeTerminusLog.h"

static _Atomic bool gTerminusBackendActive = false;
// Set when krw_deinit could not restore the carrier. This is process-lifetime
// state: only a reboot clears it.
static bool gTerminusCleanupIncomplete = false;
// Set when the last krw_init failed because KASLR found no unambiguous slide.
// Only a device restart reliably clears the conditions that produce that
// failure (no freed kernel stacks with a usable frame chain on this boot).
static bool gTerminusKASLRRestartRequired = false;
static bool gTerminusBuildNotReady = false;
static char gTerminusProfileName[64];

// ---- Persistent helper process -------------------------------------------
//
// The helper is the same binary launched with --terminus-helper. It owns the
// ANE/KRW and serves the terminus_backend_* interface over a Unix socket. The
// app process is a thin client: its normal Terminus KRW calls are proxied, so
// closing the app does not tear the ANE carrier down.
static bool gTerminusHelperProcess = false;
static bool gTerminusHelperClient = false;
static int gTerminusHelperClientFd = -1;
static bool gTerminusHelperInfoValid = false;
static uint64_t gTerminusHelperKernelBase = 0;
static uint64_t gTerminusHelperKernelSlide = 0;
static uint64_t gTerminusHelperIPDefaultTTL = 0;
static uint64_t gTerminusHelperIP6DefaultHopLimit = 0;
static uint64_t gTerminusHelperAllproc = 0;
static uint64_t gTerminusHelperKernproc = 0;
static char gTerminusHelperProfile[64];
static pthread_mutex_t gTerminusHelperClientLock = PTHREAD_MUTEX_INITIALIZER;

typedef enum {
    TerminusHelperOpInfo = 1,
    TerminusHelperOpRead = 2,
    TerminusHelperOpWrite = 3,
    TerminusHelperOpKmax64 = 4,
    TerminusHelperOpKwrite64Exact = 5,
    TerminusHelperOpReady = 6,
    TerminusHelperOpDuoStart = 7,
    TerminusHelperOpDuoInfo = 8,
    TerminusHelperOpDuoCallName = 9,
    TerminusHelperOpDuoCallAddress = 10,
    TerminusHelperOpDuoRead = 11,
    TerminusHelperOpDuoWrite = 12,
    TerminusHelperOpDuoStop = 13,
    TerminusHelperOpNetworkSysctl = 14,
} TerminusHelperOp;

typedef struct {
    uint32_t magic;
    uint32_t op;
    uint64_t a0;
    uint64_t a1;
    uint32_t size;
    uint32_t reserved;
} TerminusHelperRequest;

typedef struct {
    uint32_t magic;
    uint32_t status;
    uint32_t size;
    uint32_t reserved;
} TerminusHelperResponse;

typedef struct {
    uint64_t kernelBase;
    uint64_t kernelSlide;
    uint64_t allproc;
    uint64_t kernproc;
    char profile[64];
} TerminusHelperInfo;

// Added after the original Info response so an existing helper from an older
// app version can still attach. An older helper rejects this op without
// closing the connection; the TTL tool then reports unavailable.
typedef struct {
    uint64_t ipDefaultTTL;
    uint64_t ip6DefaultHopLimit;
} TerminusHelperNetworkSysctl;

typedef struct {
    uint32_t active;
    uint32_t reserved;
    int32_t pid;
    uint32_t pad;
    uint64_t generation;
} TerminusHelperDuoInfo;

typedef struct {
    uint32_t ok;
    uint32_t reserved;
    int32_t pid;
    uint32_t pad;
    uint64_t generation;
    char error[512];
} TerminusHelperDuoStartReply;

typedef struct {
    uint64_t result;
    uint32_t ok;
    uint32_t reserved;
    char error[512];
} TerminusHelperDuoCallReply;

typedef struct {
    uint64_t args[8];
    char name[256];
} TerminusHelperDuoCallRequest;

static const uint32_t kTerminusHelperMagic = 0x544C5248u;  // "TLRH"
static const uint32_t kTerminusHelperMaxPayload = 64u * 1024u * 1024u;

static bool TerminusHelperReadAll(int fd, void *buffer, size_t size);
static bool TerminusHelperWriteAll(int fd, const void *buffer, size_t size);
static int TerminusHelperClientRequest(TerminusHelperOp op,
                                       uint64_t a0, uint64_t a1,
                                       const void *inData, uint32_t inSize,
                                       void *outData, uint32_t *outSize);
static bool TerminusHelperClientConnect(void);
static void TerminusHelperClientDisconnect(void);
static bool TerminusHelperClientReady(void);

static NSString *TerminusSysctl(NSString *name)
{
    const char *cname = name.UTF8String;
    size_t size = 0;
    if (!cname || sysctlbyname(cname, NULL, &size, NULL, 0) != 0 ||
        size < 2) {
        return @"";
    }
    NSMutableData *data = [NSMutableData dataWithLength:size];
    if (sysctlbyname(cname, data.mutableBytes, &size, NULL, 0) != 0) {
        return @"";
    }
    return [NSString stringWithUTF8String:data.bytes] ?: @"";
}

static bool TerminusIsA13Machine(NSString *machine)
{
    return [machine isEqualToString:@"iPhone12,1"] ||
           [machine isEqualToString:@"iPhone12,3"] ||
           [machine isEqualToString:@"iPhone12,5"] ||
           [machine isEqualToString:@"iPhone12,8"];
}

// The list of exact machine/build pairs for which Terminus's own kernel
// offsets were ported to the iOS 27 layout. A Terminus profile existing is
// necessary but not sufficient: every consumer of Terminus's offsets (RemoteCall,
// Process Viewer, tweaks) must agree with the primitive's build.
//
// Known-good rows require their offsets and a hardware validation record.
// Preliminary rows are admitted only to collect that record and are labelled
// "untested" in the README.
static bool SamaeTerminusOffsetsSupported(NSString *machine, NSString *build)
{
    // iOS 27.0 counts as 27.0.1 on phones where the kernels are identical.
    build = @(KRWOffsetsBuild(machine.UTF8String, build.UTF8String) ?: "");
    if ([build isEqualToString:@"24B156"] && TerminusIsA13Machine(machine)) {
        return true;
    }
    // Preliminary A13 support on 27.0.1 / 24A446 (and 27.0 / 24A437 through
    // KRWOffsetsBuild). The current core resolves the carrier from the exact
    // kernelcache and live ANE, and the A13 Legacy session resolves the
    // process/task/thread layout from the live kernel, so the old static Duo
    // rows do not gate this path. Upstream has validated an A13 device (SE 2)
    // on 24A446. Terminus has not run an A13 device on this build yet; admitted
    // so testers can validate it.
    if ([build isEqualToString:@"24A446"] && TerminusIsA13Machine(machine)) {
        return true;
    }
    if ([build isEqualToString:@"24B156"] &&
        ([machine isEqualToString:@"iPhone14,2"] ||
         [machine isEqualToString:@"iPhone14,3"] ||
         [machine isEqualToString:@"iPhone14,4"] ||
         [machine isEqualToString:@"iPhone14,5"] ||
         [machine isEqualToString:@"iPhone14,6"] ||
         [machine isEqualToString:@"iPhone14,7"] ||
         [machine isEqualToString:@"iPhone14,8"])) {
        return true;
    }
    // iPhone 17 Pro Max, iPhone 15 Pro Max and iPhone 18 Pro
    // on 27.0.1 / 24A446.  These are the exact-build profiles carried by the
    // Terminus remote-call table; the 18,2 row is the iPhone 17 Pro Max
    // build Terminus was validated on. The iPhone 17 Pro (18,1) and iPhone 17
    // (18,3, PR #16) share its kernelcache, profile values and offsets;
    // neither has run Terminus's tweaks yet.
    if ([build isEqualToString:@"24A446"] &&
        ([machine isEqualToString:@"iPhone18,1"] ||
         [machine isEqualToString:@"iPhone18,2"] ||
         [machine isEqualToString:@"iPhone18,3"] ||
         [machine isEqualToString:@"iPhone16,2"] ||
         [machine isEqualToString:@"iPhone19,2"] ||
         [machine isEqualToString:@"iPhone19,7"])) {
        return true;
    }
    // iPhone Duo (iPhone19,4) on the day-one 27.1 update and the
    // factory-preinstalled 27.1 build; both share the 24A94425 target.
    if (([build isEqualToString:@"24A94425"] ||
         [build isEqualToString:@"24A94232"]) &&
        [machine isEqualToString:@"iPhone19,4"]) {
        return true;
    }
    // Community profiles with both a kernel-R/W profile and a RemoteCall
    // offset table, from Terminus pull requests. None has been run in
    // Terminus yet; README marks them "untested".
    //   iPhone 17 Pro / Pro Max on 27.2.1 (24B156)      PR #26, #8
    //   iPhone 16e (iPhone17,5) on 27.0.1 (24A446)      PR #13
    //   iPhone 16 Pro (iPhone17,1) on 27.0.1 (24A446)   upstream PR #10
    //   iPhone19,3 on 27.0.1 (24A446)                   PR #21
    //   iPhone 13 Pro (iPhone14,2) on 27.0.1 (24A446)   PR #22; allproc
    //     static from PR #159 (live-verified on iPhone14,4/24A446).
    //   iPhone Duo (iPhone19,4) on 24B91034             PR #17
    if ([build isEqualToString:@"24B156"] &&
        ([machine isEqualToString:@"iPhone18,1"] ||
         [machine isEqualToString:@"iPhone18,2"])) {
        return true;
    }
    //   iPhone 15 Pro (iPhone17,1 is A18; iPhone16,1 here is 15 Pro) on
    //     27.0.1 (24A446)                               Terminus PR #33
    //   iPhone 16 Pro Max (iPhone17,2) on 27.0.1 (24A446): the iPhone 16
    //     Pro's kernelcache, profile and RemoteCall offsets. On 27.2.1
    //     (24B156): from the C4rl0sG fork, UNVERIFIED (no device logs);
    //     kernel-R/W only, no RemoteCall, so tweaks stay gated.
    //   iPhone 16 (iPhone17,3) and iPhone 13 Pro Max (iPhone14,3) on 27.0.1
    //     (24A446): the kernelcaches of the 16 Pro and the 13 Pro, so their
    //     RemoteCall offsets; profiles from Terminus PR #30 and #18.
    //   iPhone 15 (iPhone15,4) on 27.0.1 (24A446)       Terminus PR #51
    //   iPhone 14 Pro (iPhone15,2) and 14 Pro Max (iPhone15,3) on 27.0.1
    //     (24A446): profile from Terminus PR #40; the iPhone 15's kernel
    //     build, so its RemoteCall offsets, moved to this load address.
    //   iPhone Air (iPhone18,4) on 27.0.1 (24A446)      Terminus PR #48;
    //     RemoteCall offsets from Cheese333334/terminus-iphone-air.
    if ([build isEqualToString:@"24A446"] &&
        ([machine isEqualToString:@"iPhone17,5"] ||
         [machine isEqualToString:@"iPhone17,1"] ||
         [machine isEqualToString:@"iPhone19,3"] ||
         [machine isEqualToString:@"iPhone16,1"] ||
         [machine isEqualToString:@"iPhone17,2"] ||
         [machine isEqualToString:@"iPhone17,3"] ||
         [machine isEqualToString:@"iPhone17,4"] ||
         [machine isEqualToString:@"iPhone18,4"] ||
         [machine isEqualToString:@"iPhone18,5"] ||
         [machine isEqualToString:@"iPhone14,2"] ||
         [machine isEqualToString:@"iPhone14,3"] ||
         [machine isEqualToString:@"iPhone14,4"] ||
         [machine isEqualToString:@"iPhone14,5"] ||
         [machine isEqualToString:@"iPhone14,6"] ||
         [machine isEqualToString:@"iPhone14,7"] ||
         [machine isEqualToString:@"iPhone14,8"] ||
         [machine isEqualToString:@"iPhone15,2"] ||
         [machine isEqualToString:@"iPhone15,3"] ||
         [machine isEqualToString:@"iPhone15,4"] ||
         [machine isEqualToString:@"iPhone15,5"])) {
        return true;
    }
    //   iPhone 17 (iPhone18,3) and iPhone Air (iPhone18,4) on 27.2.1
    //     (24B156)                                      Terminus PR #34, #38
    //   iPhone 14 Pro (iPhone15,2) on 27.2.1 (24B156)   Terminus PR #37
    //     iPhone18,4's RemoteCall offsets come from Fluidity PR #4.
    //     iPhone15,2 carries a kernel-R/W profile but no RemoteCall offset
    //     table yet, so tweaks that inject into SpringBoard stay gated;
    //     kernel read/write still runs.
    if ([build isEqualToString:@"24B156"] &&
        ([machine isEqualToString:@"iPhone18,3"] ||
         [machine isEqualToString:@"iPhone18,4"] ||
         [machine isEqualToString:@"iPhone17,2"] ||
         [machine isEqualToString:@"iPhone15,2"])) {
        return true;
    }
    //   iPhone 14 Pro (iPhone15,2) on 27.2 (24B119)     Terminus PR #37
    if ([build isEqualToString:@"24B119"] &&
        ([machine isEqualToString:@"iPhone15,2"] ||
         [machine isEqualToString:@"iPhone14,2"] ||
         [machine isEqualToString:@"iPhone14,3"] ||
         [machine isEqualToString:@"iPhone14,4"] ||
         [machine isEqualToString:@"iPhone14,5"] ||
         [machine isEqualToString:@"iPhone14,6"] ||
         [machine isEqualToString:@"iPhone14,7"] ||
         [machine isEqualToString:@"iPhone14,8"])) {
        return true;
    }
    if ([build isEqualToString:@"24B119"] &&
        ([machine isEqualToString:@"iPhone12,1"] ||
         [machine isEqualToString:@"iPhone12,3"] ||
         [machine isEqualToString:@"iPhone12,5"] ||
         [machine isEqualToString:@"iPhone12,8"] ||
         [machine isEqualToString:@"iPhone15,2"] ||
         [machine isEqualToString:@"iPhone15,3"] ||
         [machine isEqualToString:@"iPhone15,4"] ||
         [machine isEqualToString:@"iPhone15,5"] ||
         [machine isEqualToString:@"iPhone16,1"] ||
         [machine isEqualToString:@"iPhone16,2"] ||
         [machine isEqualToString:@"iPhone17,1"] ||
         [machine isEqualToString:@"iPhone17,2"] ||
         [machine isEqualToString:@"iPhone17,3"] ||
         [machine isEqualToString:@"iPhone17,4"] ||
         [machine isEqualToString:@"iPhone17,5"] ||
         [machine isEqualToString:@"iPhone18,1"] ||
         [machine isEqualToString:@"iPhone18,2"] ||
         [machine isEqualToString:@"iPhone18,3"] ||
         [machine isEqualToString:@"iPhone18,4"] ||
         [machine isEqualToString:@"iPhone18,5"] ||
         [machine isEqualToString:@"iPhone19,2"] ||
         [machine isEqualToString:@"iPhone19,3"] ||
         [machine isEqualToString:@"iPhone19,7"])) {
        return true;
    }
    if ([build isEqualToString:@"24B156"] &&
        ([machine isEqualToString:@"iPhone15,2"] ||
         [machine isEqualToString:@"iPhone15,3"] ||
         [machine isEqualToString:@"iPhone15,4"] ||
         [machine isEqualToString:@"iPhone15,5"] ||
         [machine isEqualToString:@"iPhone16,1"] ||
         [machine isEqualToString:@"iPhone16,2"] ||
         [machine isEqualToString:@"iPhone17,1"] ||
         [machine isEqualToString:@"iPhone17,2"] ||
         [machine isEqualToString:@"iPhone17,3"] ||
         [machine isEqualToString:@"iPhone17,4"] ||
         [machine isEqualToString:@"iPhone17,5"] ||
         [machine isEqualToString:@"iPhone18,5"] ||
         [machine isEqualToString:@"iPhone19,2"] ||
         [machine isEqualToString:@"iPhone19,3"] ||
         [machine isEqualToString:@"iPhone19,7"])) {
        return true;
    }
    if ([build isEqualToString:@"24B91034"] &&
        [machine isEqualToString:@"iPhone19,4"]) {
        return true;
    }
    // iPhone 12 (iPhone13,2) and iPhone 12 Pro (iPhone13,3) on 27.0.1 / 24A446.
    // Both share the byte-identical kernelcache.release.iphone13. PR #70
    // runtime-validated H13 K/R/W on iPhone13,2 and the A14/H13 RemoteCall
    // table on iPhone13,3. The iPhone 12 mini (iPhone13,1) and 12 Pro Max
    // (iPhone13,4) have that kernelcache too; testers ran tweaks on both with
    // the upstream Beta 7 build (upstream issues #269, #88 and #228).
    if ([build isEqualToString:@"24A446"] &&
        ([machine isEqualToString:@"iPhone13,1"] ||
         [machine isEqualToString:@"iPhone13,2"] ||
         [machine isEqualToString:@"iPhone13,3"] ||
         [machine isEqualToString:@"iPhone13,4"])) {
        return true;
    }
    // A13 on 24A446 is admitted above as preliminary. Its old selector rows
    // are still used by the Legacy path; their thread_mach_exc_type typo
    // (0xefc, past the end of the 0x5d0-byte thread) is corrected in
    // offsets_24a94425.h.
    // Experimental, not admitted here: every iPhone 12 on 24B119 and 24B156.
    // Their profiles have a carrier plan but no Terminus run.
    // Not admitted: iPhone 14 Pro Max (iPhone15,3) on the beta 24B5089g build.
    // No thread and task layout is known for that build; 24B119 and 24B156 have
    // their own exact-build A16 targets.
    // iPhone 16 Pro Max (iPhone17,2) on iOS 27.2 beta 2 (24B5089g): exact
    // kernelcache globals and A18 Pro RemoteCall target runtime-validated on
    // device with the two-map zero carrier (Issue #216 / trouplei@3d0df6f).
    if ([build isEqualToString:@"24B5089g"] &&
        [machine isEqualToString:@"iPhone17,2"]) {
        return true;
    }
    // iPad Air 5 (iPad13,17, M1). 24A446 was validated on device with the
    // beta 5+ Terminus core: H13 read and two-map H18 zero carriers, the M1
    // RemoteCall target, main-thread targeting, and the dynamic TRO stack
    // signature path. Kernel, layout, Duo general-session, and r_* main-thread
    // self-tests passed on a clean boot. iPadOS 27.0 / 24A437 has a
    // byte-identical com.apple.kernel and AppleH11ANEInterface and maps here
    // through KRWOffsetsBuild; a 27.0 device run is still pending.
    if ([build isEqualToString:@"24A446"] &&
        [machine isEqualToString:@"iPad13,17"]) {
        return true;
    }
    // iPad Pro 13-inch (M5), iPad17,3 / 24A5390f (iPadOS 27.0 beta 4).
    // Profile verified against the exact kernelcache; carrier plan and
    // RemoteCall verified on device (PR #357: KASLR, KRW, Cylinder, HUD).
    if ([build isEqualToString:@"24A5390f"] &&
        [machine isEqualToString:@"iPad17,3"]) {
        return true;
    }
    return false;
}

// A pair that Terminus's allowlist does not list yet, but that has a manifest
// profile within iOS 27.0 to 27.2.1 and whose ANE carrier plan the database
// classifies as supported, can run as Experimental when the user opts in.
// Profiles without a supported plan (beta_hybrid geometry, subtype-3
// redirect) stay blocked: they fail before the kernel R/W comes up.
static const KRWKernelManifestEntry *TerminusExperimentalEntry(void)
{
    if (!SamaeTerminusOSAllowed()) return NULL;
    NSString *machine = TerminusSysctl(@"hw.machine");
    NSString *build = TerminusSysctl(@"kern.osversion");
    if (!machine.length || !build.length) return NULL;
    const char *m = machine.UTF8String, *b = build.UTF8String;
    if (SamaeTerminusOffsetsSupported(machine, build)) return NULL;
    if (TerminusIsBetaBuild(m, b)) return NULL;
    const KRWKernelManifestEntry *entry = KRWKernelManifestFind(m, b);
    if (!entry) {
        // 27.0 phones whose kernel is identical to 27.0.1 (24A435/24A437).
        entry = KRWKernelManifestFind(m,
            KRWOffsetsBuild(m, b));
    }
    if (!entry || !entry->supported || entry->plan != 1) return NULL;
    return entry;
}

bool terminus_backend_experimental_available(void)
{
    return TerminusExperimentalEntry() != NULL;
}

bool terminus_backend_experimental_enabled(void)
{
    return [NSUserDefaults.standardUserDefaults
        boolForKey:@"SamaeTerminusExperimental"];
}

void terminus_backend_set_experimental_enabled(bool enabled)
{
    [NSUserDefaults.standardUserDefaults
        setBool:enabled ? YES : NO forKey:@"SamaeTerminusExperimental"];
}

const char *terminus_backend_experimental_identifier(void)
{
    const KRWKernelManifestEntry *entry = TerminusExperimentalEntry();
    return entry ? entry->identifier : NULL;
}

bool terminus_backend_experimental_imported(void)
{
    const KRWKernelManifestEntry *entry = TerminusExperimentalEntry();
    return entry && entry->imported != 0;
}

int terminus_backend_support_level(void)
{
    if (!SamaeTerminusOSAllowed()) return TerminusSupportNone;
    NSString *machine = TerminusSysctl(@"hw.machine");
    NSString *build = TerminusSysctl(@"kern.osversion");
    if (!machine.length || !build.length) return TerminusSupportNone;
    if (SamaeTerminusOffsetsSupported(machine, build))
        return KRWTargetProfileFind(machine, build) ? TerminusSupportSupported
                                                    : TerminusSupportNone;
    if (TerminusExperimentalEntry())
        return terminus_backend_experimental_enabled() ? TerminusSupportSupported
                                                       : TerminusSupportExperimental;
    if (terminus_backend_file_tools_only())
        return TerminusSupportBetaFilesOnly;
    return TerminusSupportNone;
}

bool terminus_backend_target_supported(void)
{
    if (!SamaeTerminusOSAllowed()) return false;
    NSString *machine = TerminusSysctl(@"hw.machine");
    NSString *build = TerminusSysctl(@"kern.osversion");
    if (!machine.length || !build.length) return false;
    if (SamaeTerminusOffsetsSupported(machine, build))
        return KRWTargetProfileFind(machine, build) != NULL;
    if (TerminusExperimentalEntry()) return terminus_backend_experimental_enabled();
    return TerminusIsBetaBuild(machine.UTF8String, build.UTF8String);
}

bool terminus_backend_file_tools_only(void)
{
    if (!SamaeTerminusOSAllowed()) return false;
    NSString *machine = TerminusSysctl(@"hw.machine");
    NSString *build = TerminusSysctl(@"kern.osversion");
    return !SamaeTerminusOffsetsSupported(machine, build) &&
           TerminusIsBetaBuild(machine.UTF8String, build.UTF8String);
}

bool terminus_backend_launchd_remote_call_supported(void)
{
    // Off on every Terminus target. It has never worked on iOS 27:
    //   - A13 (24B156): arming launchd wedges one of its threads.
    //   - MTE phones: launchd's kernel pointers reach the bulk read without
    //     their tag, which panics in host_statistics64.
    //   - 14 Pro and 15 Pro Max: launchd isn't found at all (issues #3, #41).
    // Every phone where tweaks are confirmed uses the local Duo SpringBoard
    // session instead.
    return false;
}

bool terminus_backend_springboard_session_supported(void)
{
    return !TerminusIsA13Machine(TerminusSysctl(@"hw.machine")) &&
           !terminus_backend_file_tools_only();
}

bool terminus_backend_is_active(void)
{
    if (gTerminusHelperClient) return true;
    return atomic_load_explicit(&gTerminusBackendActive, memory_order_relaxed);
}

bool terminus_backend_is_ready(void)
{
    if (gTerminusHelperClient) return TerminusHelperClientReady();
    return terminus_backend_is_active() && krw_is_ready();
}

const char *terminus_backend_profile_name(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperProfile[0] ? gTerminusHelperProfile : NULL;
    return gTerminusProfileName[0] ? gTerminusProfileName : NULL;
}

static void TerminusLogger(NSString *line)
{
    if (!line.length) return;
    printf("[TERMINUS] %s\n", line.UTF8String);
}

int terminus_backend_start(void)
{
    if (!SamaeTerminusOSAllowed()) {
        printf("[TERMINUS] blocked: Samae only runs on iOS 27.0 to 27.2.1\n");
        return -1;
    }
    if (!terminus_backend_target_supported()) {
        printf("[TERMINUS] target has no supported profile/offset combination\n");
        return -1;
    }
    if (!gTerminusHelperProcess) {
        if (gTerminusHelperClient) return 0;
        if (TerminusHelperClientConnect()) {
            atomic_store_explicit(&gTerminusBackendActive, true,
                                  memory_order_relaxed);
            return 0;
        }
    }
    if (terminus_backend_is_ready()) return 0;
    gTerminusKASLRRestartRequired = false;

    NSString *machine = TerminusSysctl(@"hw.machine");
    NSString *build = TerminusSysctl(@"kern.osversion");
    const KRWTargetProfile *profile = KRWTargetProfileFind(machine, build);
    if (terminus_backend_file_tools_only()) {
        // No recorded address may match this name, so none is used.
        snprintf(gTerminusProfileName, sizeof(gTerminusProfileName), "%s-%s",
                 machine.lowercaseString.UTF8String, build.UTF8String);
        printf("[TERMINUS] iOS beta: kernel access and file tools only\n");
    } else if (!profile) {
        printf("[TERMINUS] profile lookup failed for %s/%s\n",
               machine.UTF8String, build.UTF8String);
        return -1;
    } else {
        strlcpy(gTerminusProfileName, profile->identifier ?: "unknown",
                sizeof(gTerminusProfileName));
    }
    printf("[TERMINUS] starting profile=%s\n", gTerminusProfileName);

    // Upstream krw_init is a single call: it resolves the kernel layout,
    // brings up the carrier, and cleans itself up on failure. Every accepted
    // target uses the persistent socket carrier, so the backend no longer
    // opens a bulk session around initialization.
    int status = krw_init(^(NSString *line) {
        TerminusLogger(line);
    });
    gTerminusBuildNotReady = status != KRWStatusOK &&
        [krw_last_error() containsString:@"has no confirmed plan"];
    if (status != KRWStatusOK) {
        gTerminusKASLRRestartRequired = krw_last_init_requires_restart();
        if (gTerminusKASLRRestartRequired) {
            printf("[TERMINUS] KASLR recovery failed; a device restart is "
                   "required before the next run\n");
        }
        printf("[TERMINUS] krw_init failed: %s\n",
               krw_last_error().UTF8String ?: "unknown error");
        return -1;
    }

    gTerminusCleanupIncomplete = false;
    gTerminusKASLRRestartRequired = false;
    atomic_store_explicit(&gTerminusBackendActive, true, memory_order_relaxed);

    KRWInfo info = krw_info();
    printf("[TERMINUS] ready base=%#llx slide=%#llx carrier=%s\n",
           info.kernelBase, info.kernelSlide,
           krw_uses_socket_carrier() ? "socket" : "ane-bulk");
    return 0;
}

bool terminus_backend_resume_bulk_reads(void)
{
    // The new core's normal targets keep a socket carrier; their reads need no
    // ANE bulk session. If a non-socket target had its read session closed by
    // a SpringBoard session, reopen it once before the next file operation.
    if (gTerminusHelperClient || TerminusDuoGeneralSessionActive() ||
        krw_uses_socket_carrier() || krw_kread_bulk_session_active()) return true;
    log_user("[TERMINUS] Reopening the fast kernel read session…\n");
    if (krw_kread_bulk_session_begin() == KRWStatusOK) return true;
    log_user("[TERMINUS] The fast kernel read session could not be reopened: %s\n",
             krw_last_error().UTF8String ?: "unknown error");
    (void)krw_kread_bulk_session_end();
    return false;
}

bool terminus_backend_needs_restart(void)
{
    if (gTerminusHelperClient || !terminus_backend_target_supported()) return false;
    return gTerminusCleanupIncomplete || gTerminusKASLRRestartRequired ||
           (TerminusA13LegacyDevice() && TerminusA13LegacyNeedsRestart()) ||
           (TerminusDuoCleanupRequiresReboot() &&
            !TerminusDuoCleanupReopenSuffices());
}

bool terminus_backend_build_not_ready(void)
{
    return gTerminusBuildNotReady;
}

bool terminus_backend_kaslr_restart_required(void)
{
    return gTerminusKASLRRestartRequired;
}

bool terminus_backend_needs_reopen(void)
{
    if (gTerminusHelperClient || !terminus_backend_target_supported()) return false;
    if (TerminusDuoCleanupRequiresReboot() && !TerminusDuoCleanupReopenSuffices()) return false;
    return TerminusDuoCleanupReopenSuffices() || TerminusDuoSessionUsedUp();
}

bool terminus_backend_shutdown(void)
{
    if (gTerminusHelperClient) {
        TerminusHelperClientDisconnect();
        atomic_store_explicit(&gTerminusBackendActive, false,
                              memory_order_relaxed);
        printf("[TERMINUS] helper client detached; helper keeps the KRW\n");
        return true;
    }
    if (!atomic_load_explicit(&gTerminusBackendActive, memory_order_relaxed)) {
        return true;
    }
    printf("[TERMINUS] shutting down\n");
    bool ok = true;
    // krw_deinit ends any temporary bulk overlay, quiesces ANE, restores the
    // socket queue words, and closes its sockets. Never end the bulk session
    // separately or close carrier descriptors here.
    int status = krw_deinit();
    if (status != KRWStatusOK) {
        ok = false;
        gTerminusCleanupIncomplete = true;
    }
    if (!ok) {
        printf("[TERMINUS] krw_deinit failed: %s\n",
               krw_last_error().UTF8String ?: "unknown error");
    }
    atomic_store_explicit(&gTerminusBackendActive, false, memory_order_relaxed);
    gTerminusProfileName[0] = '\0';
    return ok;
}

int terminus_backend_read(uint64_t address, void *output, size_t size)
{
    if (gTerminusHelperClient) {
        if (size > kTerminusHelperMaxPayload) return KRWStatusInvalidArgument;
        uint32_t outSize = (uint32_t)size;
        int status = TerminusHelperClientRequest(TerminusHelperOpRead,
                                                 address, (uint64_t)size,
                                                 NULL, 0, output, &outSize);
        if (status != KRWStatusOK) return status;
        return outSize == (uint32_t)size ? KRWStatusOK
                                         : KRWStatusPrimitiveFailed;
    }
    if (!terminus_backend_is_ready()) return KRWStatusNotReady;
    return krw_kreadbuf(address, output, size);
}

int terminus_backend_write(uint64_t address, const void *input, size_t size)
{
    if (gTerminusHelperClient) {
        if (size > kTerminusHelperMaxPayload) return KRWStatusInvalidArgument;
        return TerminusHelperClientRequest(TerminusHelperOpWrite,
                                           address, 0, input,
                                           (uint32_t)size, NULL, NULL);
    }
    if (!terminus_backend_is_ready()) return KRWStatusNotReady;
    return krw_kwritebuf(address, input, size);
}

int terminus_backend_kmax64(uint64_t address, uint64_t value)
{
    if (gTerminusHelperClient) {
        return TerminusHelperClientRequest(TerminusHelperOpKmax64,
                                           address, value, NULL, 0, NULL, NULL);
    }
    if (!terminus_backend_is_ready()) return KRWStatusNotReady;
    return krw_kmax64(address, value);
}

int terminus_backend_kwrite64_exact(uint64_t address, uint64_t value)
{
    if (gTerminusHelperClient) {
        return TerminusHelperClientRequest(TerminusHelperOpKwrite64Exact,
                                           address, value, NULL, 0, NULL, NULL);
    }
    if (!terminus_backend_is_ready()) return KRWStatusNotReady;
    return krw_kwrite64_exact(address, value);
}

uint64_t terminus_backend_kernel_base(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperKernelBase : 0;
    if (!terminus_backend_is_active()) return 0;
    return krw_info().kernelBase;
}

uint64_t terminus_backend_kernel_slide(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperKernelSlide : 0;
    if (!terminus_backend_is_active()) return 0;
    return krw_info().kernelSlide;
}

uint64_t terminus_backend_ip_defttl_address(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperIPDefaultTTL : 0;
    if (!terminus_backend_is_active()) return 0;
    return krw_info().ipDefaultTTL;
}

uint64_t terminus_backend_ip6_defhlim_address(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperIP6DefaultHopLimit : 0;
    if (!terminus_backend_is_active()) return 0;
    return krw_info().ip6DefaultHopLimit;
}

// XPF-resolved `kernelSymbol.allproc` (the LIST_HEAD, not its first element)
// from the exact kernelcache for each admitted profile. XPF resolves it
// independently of the kld symbol sets, which carry names but no addresses.
static uint64_t TerminusAllprocStatic(const char *identifier)
{
    if (!identifier) return 0;
    if (strcmp(identifier, "iphone12,1-24B156") == 0) {
        return 0xfffffff00ad58200ULL;
    }
    if (strcmp(identifier, "iphone12,3-24B156") == 0) {
        return 0xfffffff00ad68200ULL;
    }
    if (strcmp(identifier, "iphone12,8-24B156") == 0) {
        // Upstream Terminus demo rc_compat.m 24B156 address.
        return 0xfffffff00acc0200ULL;
    }
    if (strcmp(identifier, "iphone18,3-24B119") == 0) {
        // Exact 24B119 iPhone18,3 kernelcache (same allproc as
        // KRWDuoRemoteCallTarget24B119A19 in offsets_24a94425.h).
        return 0xfffffe000b868940ULL;
    }
    if (strcmp(identifier, "iphone18,1-24A446") == 0 ||
        strcmp(identifier, "iphone18,2-24A446") == 0 ||
        strcmp(identifier, "iphone18,3-24A446") == 0) {
        return 0xfffffe000b79c840ULL;
    }
    // iPhone 15 Pro and 15 Pro Max share one kernelcache.
    if (strcmp(identifier, "iphone16,1-24A446") == 0 ||
        strcmp(identifier, "iphone16,2-24A446") == 0) {
        // Exact 24A446 profiles: the same value is recorded for the
        // iPhone 16 Pro/Pro Max on 24A435, 24A437 and 24A446.
        return 0xfffffff00b364580ULL;
    }
    // iPhone 15 Pro, 27.2.1: from PR #163 by RyoKamui, run on that model.
    if (strcmp(identifier, "iphone16,1-24B156") == 0) {
        return 0xfffffff00b3b0640ULL;
    }
    if (strcmp(identifier, "iphone19,2-24A446") == 0) {
        return 0xfffffe000b7c8840ULL;
    }
    if (strcmp(identifier, "iphone19,4-24A94425") == 0 ||
        strcmp(identifier, "iphone19,4-24A94232") == 0) {
        return 0xfffffe000b7cc840ULL;
    }
    // iPhone 13 / 13 mini / 13 Pro / 13 Pro Max (iPhone14,2-14,5) on
    // 24A446: from the proc_iterate allproc/zombproc loops in the exact
    // kernelcache (decoded SHA-256 d99b7719...), live-verified on
    // iPhone14,4/24A446 (sandbox escape and OTA writes);
    // upstream Terminus #159.
    if (strcmp(identifier, "iphone14,2-24A446") == 0 ||
        strcmp(identifier, "iphone14,3-24A446") == 0 ||
        strcmp(identifier, "iphone14,4-24A446") == 0 ||
        strcmp(identifier, "iphone14,5-24A446") == 0) {
        return 0xfffffff00ad74580ULL;
    }
    // iPhone 17 (iPhone18,3) on 27.2.1: rcfinder allproc of the exact
    // 24B156 kernelcache (sha256 020d4abc...); matches the reference log allproc
    // 0x4864940 relative to kernbase 0xfffffe0007004000.
    // upstream Terminus #103.
    if (strcmp(identifier, "iphone18,3-24B156") == 0) {
        return 0xfffffe000b868940ULL;
    }
    // Community rows: the allproc of each one's RemoteCall offset table
    // (offsets_24a94425.h), so the two cannot disagree.
    if (strcmp(identifier, "iphone18,1-24B156") == 0 ||
        strcmp(identifier, "iphone18,2-24B156") == 0) {
        return 0xfffffe000b7f4940ULL;
    }
    if (strcmp(identifier, "iphone17,5-24A446") == 0) {
        return 0xfffffff00b79c280ULL;
    }
    if (strcmp(identifier, "iphone17,1-24A446") == 0 ||
        strcmp(identifier, "iphone17,2-24A446") == 0 ||
        strcmp(identifier, "iphone17,3-24A446") == 0) {
        // shutdownwait-function global, 11 xrefs; checked with rcfinder.
        return 0xfffffff00b790280ULL;
    }
    if (strcmp(identifier, "iphone17,2-24B5089g") == 0) {
        return 0xfffffff00b870500ULL;
    }
    if (strcmp(identifier, "iphone15,4-24A446") == 0) {
        return 0xfffffff00af58180ULL;
    }
    if (strcmp(identifier, "iphone15,2-24A446") == 0 ||
        strcmp(identifier, "iphone15,3-24A446") == 0) {
        return 0xfffffff00ad28180ULL;
    }
    if (strcmp(identifier, "iphone18,4-24A446") == 0) {
        return 0xfffffe000b7f8840ULL;
    }
    if (strcmp(identifier, "iphone18,4-24B156") == 0) {
        return 0xfffffe000b854940ULL;
    }
    if (strcmp(identifier, "iphone19,3-24A446") == 0) {
        return 0xfffffe000b780840ULL;
    }
    if (strcmp(identifier, "iphone19,4-24B91034") == 0) {
        return 0xfffffe000b820940ULL;
    }
    return 0;
}

uint64_t terminus_backend_allproc(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperAllproc : 0;
    if (!terminus_backend_is_active()) return 0;
    uint64_t staticAddress = TerminusAllprocStatic(gTerminusProfileName);
    if (!staticAddress) return 0;
    uint64_t slide = krw_info().kernelSlide;
    uint64_t address = staticAddress + slide;
    return address ? address : 0;
}

uint64_t terminus_backend_pid_hash_descriptor(void)
{
    // The helper protocol doesn't carry this address.
    if (gTerminusHelperClient || !terminus_backend_is_active()) return 0;
    uint64_t address = 0;
    return krw_pid_hash_descriptor(&address) == KRWStatusOK ? address : 0;
}

// proc_find's PID-0 path loads this global (disassembly of the exact
// iPhone12,3/24B156 kernel at 0xfffffff00a70cdf8 -> 0xfffffff007c82d90).
static uint64_t TerminusKernprocGlobalStatic(const char *identifier)
{
    if (identifier && strcmp(identifier, "iphone12,3-24B156") == 0) {
        return 0xfffffff007c82d90ULL;
    }
    // PR #163 by RyoKamui, run on that model.
    if (identifier && strcmp(identifier, "iphone16,1-24B156") == 0) {
        return 0xfffffff007da34a0ULL;
    }
    // iPhone 15 Pro and 15 Pro Max on 24A446: exact-build profiles for
    // 24A435, 24A437 and 24A446 all give the same kernproc global.
    if (identifier && (strcmp(identifier, "iphone16,1-24A446") == 0 ||
                       strcmp(identifier, "iphone16,2-24A446") == 0)) {
        return 0xfffffff007d93358ULL;
    }
    if (identifier && strcmp(identifier, "iphone18,3-24B119") == 0) {
        return 0xfffffe0007f14fa8ULL;
    }
    if (strcmp(identifier, "iphone18,3-24B156") == 0) {
        // Exact 24B156 kernelcache: the fatal-signal initproc check loads
        // 0xfffffe0007f14fa8; the reference log kernproc 0xf10fa8 relative to
        // kernbase 0xfffffe0007004000. upstream Terminus #103.
        return 0xfffffe0007f14fa8ULL;
    }
    return 0;
}

uint64_t terminus_backend_kernproc_global(void)
{
    if (gTerminusHelperClient)
        return gTerminusHelperInfoValid ? gTerminusHelperKernproc : 0;
    if (!terminus_backend_is_active()) return 0;
    uint64_t staticAddress =
        TerminusKernprocGlobalStatic(gTerminusProfileName);
    if (!staticAddress) return 0;
    return staticAddress + krw_info().kernelSlide;
}

// ---- Helper process / socket client --------------------------------------

const char *terminus_backend_helper_socket_path(void)
{
    static char path[PATH_MAX];
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        // Keep this short: the app container UUID plus "/h.sock" must fit in
        // sockaddr_un.sun_path (104 bytes).
        NSString *name = [NSHomeDirectory()
            stringByAppendingPathComponent:@"h.sock"];
        strlcpy(path, name.fileSystemRepresentation, sizeof(path));
    });
    return path;
}

bool terminus_backend_is_helper_process(void)
{
    return gTerminusHelperProcess;
}

bool terminus_backend_is_helper_client(void)
{
    return gTerminusHelperClient;
}

static NSString *TerminusHelperWaitPath(void)
{
    return [NSHomeDirectory() stringByAppendingPathComponent:@"h.wait"];
}

// A helper installed while the current app is still alive advertises the PID
// it is waiting for. That app must keep using its own local KRW/target session
// instead of attaching to the not-yet-serving helper (which would deadlock on
// the helper's wait loop).
bool terminus_backend_helper_waiting_for_self(void)
{
    NSString *raw = [NSString stringWithContentsOfFile:TerminusHelperWaitPath()
                                              encoding:NSUTF8StringEncoding
                                                 error:nil];
    if (!raw.length) return false;
    long long advertised = strtoll(raw.UTF8String, NULL, 10);
    return advertised > 0 && (pid_t)advertised == getpid();
}

// Helper already running (or this process is the helper). The socket is bound
// before the helper's chain starts, so its presence is enough to attempt
// recovery; an attach still validates the helper is actually serving.
bool terminus_backend_helper_available(void)
{
    if (gTerminusHelperProcess || gTerminusHelperClient) return true;
    if (terminus_backend_helper_waiting_for_self()) return false;
    const char *path = terminus_backend_helper_socket_path();
    return path && path[0] && access(path, F_OK) == 0;
}

// Attach to an already-running helper without ever falling back to a fresh
// exploit chain. Used by the read-only/recovery callers.
bool terminus_backend_helper_attach(void)
{
    if (gTerminusHelperProcess) return false;
    if (gTerminusHelperClient) return true;
    if (!TerminusHelperClientConnect()) return false;
    atomic_store_explicit(&gTerminusBackendActive, true, memory_order_relaxed);
    return true;
}

bool terminus_backend_helper_process_requested(int argc, char **argv)
{
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--terminus-helper") == 0) return true;
    }
    return false;
}

static bool TerminusHelperWriteAll(int fd, const void *buffer, size_t size)
{
    const uint8_t *cursor = buffer;
    while (size > 0) {
        ssize_t wrote = send(fd, cursor, size, MSG_NOSIGNAL);
        if (wrote > 0) {
            cursor += wrote;
            size -= (size_t)wrote;
            continue;
        }
        if (wrote < 0 && errno == EINTR) continue;
        return false;
    }
    return true;
}

static bool TerminusHelperReadAll(int fd, void *buffer, size_t size)
{
    uint8_t *cursor = buffer;
    while (size > 0) {
        ssize_t got = recv(fd, cursor, size, 0);
        if (got > 0) {
            cursor += got;
            size -= (size_t)got;
            continue;
        }
        if (got < 0 && errno == EINTR) continue;
        return false;
    }
    return true;
}

static int TerminusHelperClientRequest(TerminusHelperOp op,
                                       uint64_t a0, uint64_t a1,
                                       const void *inData, uint32_t inSize,
                                       void *outData, uint32_t *outSize)
{
    if (!gTerminusHelperClient) return KRWStatusNotReady;
    if (inSize > kTerminusHelperMaxPayload) return KRWStatusInvalidArgument;

    pthread_mutex_lock(&gTerminusHelperClientLock);
    int fd = gTerminusHelperClientFd;
    if (fd < 0) {
        pthread_mutex_unlock(&gTerminusHelperClientLock);
        return KRWStatusNotReady;
    }

    uint32_t requestedOut = (outData && outSize) ? *outSize : 0;
    bool ok = true;
    TerminusHelperRequest req;
    memset(&req, 0, sizeof(req));
    req.magic = kTerminusHelperMagic;
    req.op = (uint32_t)op;
    req.a0 = a0;
    req.a1 = a1;
    req.size = inSize;
    if (!TerminusHelperWriteAll(fd, &req, sizeof(req))) ok = false;
    if (ok && inSize && !TerminusHelperWriteAll(fd, inData, inSize)) ok = false;

    TerminusHelperResponse resp;
    memset(&resp, 0, sizeof(resp));
    if (ok && !TerminusHelperReadAll(fd, &resp, sizeof(resp))) ok = false;
    if (ok && (resp.magic != kTerminusHelperMagic ||
               resp.size > kTerminusHelperMaxPayload)) ok = false;

    if (ok && resp.size > 0) {
        if (outData && outSize && resp.size <= requestedOut) {
            if (!TerminusHelperReadAll(fd, outData, resp.size)) ok = false;
        } else {
            void *scratch = malloc(resp.size);
            if (!scratch) {
                ok = false;
            } else {
                if (!TerminusHelperReadAll(fd, scratch, resp.size)) ok = false;
                free(scratch);
            }
            if (ok && outData && outSize) ok = false;  // response did not fit
        }
    }
    if (ok && outSize) *outSize = resp.size;
    int status = (int)resp.status;

    if (!ok) {
        close(fd);
        gTerminusHelperClientFd = -1;
        gTerminusHelperClient = false;
        gTerminusHelperInfoValid = false;
        status = KRWStatusPrimitiveFailed;
    }
    pthread_mutex_unlock(&gTerminusHelperClientLock);
    return status;
}

static bool TerminusHelperClientConnect(void)
{
    if (terminus_backend_helper_waiting_for_self()) return false;
    const char *path = terminus_backend_helper_socket_path();
    if (!path || !path[0]) return false;
    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (fd < 0) return false;

    struct sockaddr_un address;
    memset(&address, 0, sizeof(address));
    address.sun_family = AF_UNIX;
    if (strlen(path) >= sizeof(address.sun_path)) {
        close(fd);
        return false;
    }
    strlcpy(address.sun_path, path, sizeof(address.sun_path));
    if (connect(fd, (struct sockaddr *)&address, sizeof(address)) != 0) {
        close(fd);
        return false;
    }

    pthread_mutex_lock(&gTerminusHelperClientLock);
    gTerminusHelperClientFd = fd;
    gTerminusHelperClient = true;
    gTerminusHelperInfoValid = false;
    pthread_mutex_unlock(&gTerminusHelperClientLock);

    TerminusHelperInfo info;
    memset(&info, 0, sizeof(info));
    uint32_t outSize = (uint32_t)sizeof(info);
    int status = TerminusHelperClientRequest(TerminusHelperOpInfo, 0, 0,
                                             NULL, 0, &info, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(info)) {
        TerminusHelperClientDisconnect();
        return false;
    }

    TerminusHelperNetworkSysctl network = {0};
    uint32_t networkSize = (uint32_t)sizeof(network);
    int networkStatus = TerminusHelperClientRequest(
        TerminusHelperOpNetworkSysctl, 0, 0, NULL, 0, &network, &networkSize);
    if (!gTerminusHelperClient) return false;
    if (networkStatus != KRWStatusOK || networkSize != sizeof(network)) {
        memset(&network, 0, sizeof(network));
    }

    pthread_mutex_lock(&gTerminusHelperClientLock);
    gTerminusHelperInfoValid = true;
    strlcpy(gTerminusHelperProfile, info.profile,
            sizeof(gTerminusHelperProfile));
    strlcpy(gTerminusProfileName, info.profile,
            sizeof(gTerminusProfileName));
    gTerminusHelperKernelBase = info.kernelBase;
    gTerminusHelperKernelSlide = info.kernelSlide;
    gTerminusHelperIPDefaultTTL = network.ipDefaultTTL;
    gTerminusHelperIP6DefaultHopLimit = network.ip6DefaultHopLimit;
    gTerminusHelperAllproc = info.allproc;
    gTerminusHelperKernproc = info.kernproc;
    atomic_store_explicit(&gTerminusBackendActive, true, memory_order_relaxed);
    pthread_mutex_unlock(&gTerminusHelperClientLock);

    printf("[TERMINUS] attached to helper base=%#llx slide=%#llx profile=%s\n",
           (unsigned long long)info.kernelBase,
           (unsigned long long)info.kernelSlide,
           info.profile);
    return true;
}

static void TerminusHelperClientDisconnect(void)
{
    pthread_mutex_lock(&gTerminusHelperClientLock);
    int fd = gTerminusHelperClientFd;
    gTerminusHelperClientFd = -1;
    gTerminusHelperClient = false;
    gTerminusHelperInfoValid = false;
    pthread_mutex_unlock(&gTerminusHelperClientLock);
    if (fd >= 0) close(fd);
}

static bool TerminusHelperClientReady(void)
{
    uint32_t ready = 0;
    uint32_t outSize = sizeof(ready);
    int status = TerminusHelperClientRequest(TerminusHelperOpReady, 0, 0,
                                             NULL, 0, &ready, &outSize);
    return status == KRWStatusOK && outSize == sizeof(ready) && ready != 0;
}

static void TerminusHelperSetError(NSString **error, const char *message,
                                   NSString *fallback)
{
    if (!error) return;
    if (message && message[0]) {
        *error = [NSString stringWithUTF8String:message] ?: fallback;
    } else {
        *error = fallback;
    }
}

bool terminus_backend_helper_duo_start(pid_t *pid, uint64_t *generation,
                                       NSString **error)
{
    if (!gTerminusHelperClient) {
        TerminusHelperSetError(error, NULL, @"Terminus helper is not attached");
        return false;
    }
    TerminusHelperDuoStartReply reply;
    memset(&reply, 0, sizeof(reply));
    uint32_t outSize = sizeof(reply);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoStart,
                                             0, 0, NULL, 0,
                                             &reply, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(reply)) {
        TerminusHelperSetError(error, NULL, @"helper Duo start transport failed");
        return false;
    }
    if (reply.error[0]) {
        TerminusHelperSetError(error, reply.error, @"helper Duo start failed");
    }
    if (!reply.ok) return false;
    if (pid) *pid = (pid_t)reply.pid;
    if (generation) *generation = reply.generation;
    return true;
}

bool terminus_backend_helper_duo_stop(void)
{
    if (!gTerminusHelperClient) return false;
    TerminusHelperDuoCallReply reply;
    memset(&reply, 0, sizeof(reply));
    uint32_t outSize = sizeof(reply);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoStop, 0, 0,
                                             NULL, 0, &reply, &outSize);
    return status == KRWStatusOK && outSize == sizeof(reply) && reply.ok != 0;
}

bool terminus_backend_helper_duo_active(void)
{
    if (!gTerminusHelperClient) return false;
    TerminusHelperDuoInfo info;
    memset(&info, 0, sizeof(info));
    uint32_t outSize = sizeof(info);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoInfo, 0, 0,
                                             NULL, 0, &info, &outSize);
    return status == KRWStatusOK && outSize == sizeof(info) && info.active != 0;
}

bool terminus_backend_helper_duo_pid(pid_t *pid)
{
    if (!gTerminusHelperClient) return false;
    TerminusHelperDuoInfo info;
    memset(&info, 0, sizeof(info));
    uint32_t outSize = sizeof(info);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoInfo, 0, 0,
                                             NULL, 0, &info, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(info)) return false;
    if (pid) *pid = (pid_t)info.pid;
    return true;
}

bool terminus_backend_helper_duo_generation(uint64_t *generation)
{
    if (!gTerminusHelperClient) return false;
    TerminusHelperDuoInfo info;
    memset(&info, 0, sizeof(info));
    uint32_t outSize = sizeof(info);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoInfo, 0, 0,
                                             NULL, 0, &info, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(info)) return false;
    if (generation) *generation = info.generation;
    return true;
}

bool terminus_backend_helper_duo_call_name(const char *name,
                                           const uint64_t *args,
                                           uint64_t *result, NSString **error)
{
    if (!gTerminusHelperClient || !name || !name[0]) return false;
    TerminusHelperDuoCallRequest request;
    memset(&request, 0, sizeof(request));
    strlcpy(request.name, name, sizeof(request.name));
    if (args) memcpy(request.args, args, sizeof(request.args));
    TerminusHelperDuoCallReply reply;
    memset(&reply, 0, sizeof(reply));
    uint32_t outSize = sizeof(reply);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoCallName,
                                             0, 0, &request,
                                             (uint32_t)sizeof(request),
                                             &reply, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(reply)) {
        TerminusHelperSetError(error, NULL, @"helper Duo call transport failed");
        return false;
    }
    if (reply.error[0]) {
        TerminusHelperSetError(error, reply.error, @"helper Duo call failed");
    }
    if (result) *result = reply.result;
    return reply.ok != 0;
}

bool terminus_backend_helper_duo_call_address(uint64_t address,
                                              const uint64_t *args,
                                              uint64_t *result,
                                              NSString **error)
{
    if (!gTerminusHelperClient) return false;
    TerminusHelperDuoCallRequest request;
    memset(&request, 0, sizeof(request));
    if (args) memcpy(request.args, args, sizeof(request.args));
    TerminusHelperDuoCallReply reply;
    memset(&reply, 0, sizeof(reply));
    uint32_t outSize = sizeof(reply);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoCallAddress,
                                             address, 0, &request,
                                             (uint32_t)sizeof(request),
                                             &reply, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(reply)) {
        TerminusHelperSetError(error, NULL, @"helper Duo call transport failed");
        return false;
    }
    if (reply.error[0]) {
        TerminusHelperSetError(error, reply.error, @"helper Duo call failed");
    }
    if (result) *result = reply.result;
    return reply.ok != 0;
}

bool terminus_backend_helper_duo_read(uint64_t address, void *buffer,
                                      size_t size, NSString **error)
{
    if (!gTerminusHelperClient) return false;
    if (size > kTerminusHelperMaxPayload) return false;
    size_t capacity = sizeof(TerminusHelperDuoCallReply) + size;
    uint8_t *scratch = malloc(capacity ?: 1);
    if (!scratch) return false;
    uint32_t outSize = (uint32_t)capacity;
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoRead,
                                             address, (uint64_t)size,
                                             NULL, 0, scratch, &outSize);
    if (status != KRWStatusOK || outSize < sizeof(TerminusHelperDuoCallReply)) {
        free(scratch);
        TerminusHelperSetError(error, NULL, @"helper Duo read transport failed");
        return false;
    }
    TerminusHelperDuoCallReply *reply = (TerminusHelperDuoCallReply *)scratch;
    if (!reply->ok) {
        TerminusHelperSetError(error, reply->error, @"helper Duo read failed");
        free(scratch);
        return false;
    }
    if (outSize != sizeof(TerminusHelperDuoCallReply) + size) {
        free(scratch);
        TerminusHelperSetError(error, NULL, @"helper Duo read size mismatch");
        return false;
    }
    if (size) memcpy(buffer, scratch + sizeof(TerminusHelperDuoCallReply), size);
    free(scratch);
    return true;
}

bool terminus_backend_helper_duo_write(uint64_t address, const void *buffer,
                                       size_t size, NSString **error)
{
    if (!gTerminusHelperClient) return false;
    if (size > kTerminusHelperMaxPayload) return false;
    TerminusHelperDuoCallReply reply;
    memset(&reply, 0, sizeof(reply));
    uint32_t outSize = sizeof(reply);
    int status = TerminusHelperClientRequest(TerminusHelperOpDuoWrite,
                                             address, 0, buffer,
                                             (uint32_t)size, &reply, &outSize);
    if (status != KRWStatusOK || outSize != sizeof(reply)) {
        TerminusHelperSetError(error, NULL, @"helper Duo write transport failed");
        return false;
    }
    if (reply.error[0]) {
        TerminusHelperSetError(error, reply.error, @"helper Duo write failed");
    }
    return reply.ok != 0;
}

static int TerminusHelperBindSocket(NSString *socketPath)
{
    const char *path = socketPath.fileSystemRepresentation;
    if (!path || !path[0] ||
        strlen(path) >= sizeof(((struct sockaddr_un *)0)->sun_path)) {
        return -1;
    }
    unlink(path);
    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (fd < 0) return -1;
    struct sockaddr_un address;
    memset(&address, 0, sizeof(address));
    address.sun_family = AF_UNIX;
    strlcpy(address.sun_path, path, sizeof(address.sun_path));
    if (bind(fd, (struct sockaddr *)&address, sizeof(address)) != 0) {
        close(fd);
        return -1;
    }
    chmod(path, 0666);
    if (listen(fd, 8) != 0) {
        close(fd);
        unlink(path);
        return -1;
    }
    return fd;
}

static void TerminusHelperServeClient(int fd)
{
    for (;;) {
        TerminusHelperRequest req;
        if (!TerminusHelperReadAll(fd, &req, sizeof(req))) break;
        if (req.magic != kTerminusHelperMagic ||
            req.size > kTerminusHelperMaxPayload) break;

        void *payload = NULL;
        if (req.size > 0) {
            payload = malloc(req.size);
            if (!payload) break;
            if (!TerminusHelperReadAll(fd, payload, req.size)) {
                free(payload);
                break;
            }
        }

        TerminusHelperResponse resp;
        memset(&resp, 0, sizeof(resp));
        resp.magic = kTerminusHelperMagic;
        resp.status = KRWStatusOK;

        void *out = NULL;
        uint32_t outSize = 0;
        int status = KRWStatusOK;
        switch ((TerminusHelperOp)req.op) {
            case TerminusHelperOpInfo: {
                outSize = (uint32_t)sizeof(TerminusHelperInfo);
                TerminusHelperInfo *info = calloc(1, sizeof(*info));
                if (!info) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                info->kernelBase = terminus_backend_kernel_base();
                info->kernelSlide = terminus_backend_kernel_slide();
                info->allproc = terminus_backend_allproc();
                info->kernproc = terminus_backend_kernproc_global();
                const char *profile = terminus_backend_profile_name();
                if (profile) strlcpy(info->profile, profile,
                                     sizeof(info->profile));
                out = info;
                break;
            }
            case TerminusHelperOpRead: {
                uint64_t requested = req.a1;
                if (requested > kTerminusHelperMaxPayload) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                outSize = (uint32_t)requested;
                if (outSize > 0) {
                    out = malloc(outSize);
                    if (!out) {
                        status = KRWStatusInvalidArgument;
                        break;
                    }
                }
                status = terminus_backend_read(req.a0, out, (size_t)outSize);
                if (status != KRWStatusOK) {
                    free(out);
                    out = NULL;
                    outSize = 0;
                }
                break;
            }
            case TerminusHelperOpWrite:
                status = terminus_backend_write(req.a0, payload, req.size);
                break;
            case TerminusHelperOpKmax64:
                status = terminus_backend_kmax64(req.a0, req.a1);
                break;
            case TerminusHelperOpKwrite64Exact:
                status = terminus_backend_kwrite64_exact(req.a0, req.a1);
                break;
            case TerminusHelperOpReady: {
                outSize = sizeof(uint32_t);
                out = calloc(1, outSize);
                if (!out) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                *(uint32_t *)out = terminus_backend_is_ready() ? 1 : 0;
                break;
            }
            case TerminusHelperOpDuoStart: {
                NSString *startError = nil;
                BOOL ok = TerminusDuoGeneralSessionStart(&startError);
                TerminusHelperDuoStartReply *reply =
                    calloc(1, sizeof(*reply));
                if (!reply) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                reply->ok = ok ? 1 : 0;
                reply->pid = (int32_t)krw_duo_general_session_pid();
                reply->generation = krw_duo_general_session_generation();
                if (startError) {
                    strlcpy(reply->error,
                            startError.UTF8String ?: "Duo start failed",
                            sizeof(reply->error));
                }
                out = reply;
                outSize = (uint32_t)sizeof(*reply);
                break;
            }
            case TerminusHelperOpDuoInfo: {
                TerminusHelperDuoInfo *info = calloc(1, sizeof(*info));
                if (!info) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                info->active = TerminusDuoGeneralSessionActive() ? 1 : 0;
                info->pid = (int32_t)krw_duo_general_session_pid();
                info->generation = krw_duo_general_session_generation();
                out = info;
                outSize = (uint32_t)sizeof(*info);
                break;
            }
            case TerminusHelperOpDuoCallName: {
                TerminusHelperDuoCallReply *reply =
                    calloc(1, sizeof(*reply));
                if (!reply) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                if (payload && req.size == sizeof(TerminusHelperDuoCallRequest)) {
                    TerminusHelperDuoCallRequest *call = payload;
                    NSError *duoError = nil;
                    uint64_t result = 0;
                    BOOL ok = krw_duo_general_call_name(call->name,
                                                        call->args,
                                                        &result,
                                                        &duoError);
                    reply->ok = ok ? 1 : 0;
                    reply->result = result;
                    if (duoError) {
                        strlcpy(reply->error,
                                duoError.localizedDescription.UTF8String ?: "Duo call failed",
                                sizeof(reply->error));
                    }
                } else {
                    strlcpy(reply->error, "bad Duo call-name request",
                            sizeof(reply->error));
                }
                out = reply;
                outSize = (uint32_t)sizeof(*reply);
                break;
            }
            case TerminusHelperOpDuoCallAddress: {
                TerminusHelperDuoCallReply *reply =
                    calloc(1, sizeof(*reply));
                if (!reply) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                if (payload && req.size == sizeof(TerminusHelperDuoCallRequest)) {
                    TerminusHelperDuoCallRequest *call = payload;
                    NSError *duoError = nil;
                    uint64_t result = 0;
                    BOOL ok = krw_duo_general_call_address(req.a0,
                                                           call->args,
                                                           &result,
                                                           &duoError);
                    reply->ok = ok ? 1 : 0;
                    reply->result = result;
                    if (duoError) {
                        strlcpy(reply->error,
                                duoError.localizedDescription.UTF8String ?: "Duo call failed",
                                sizeof(reply->error));
                    }
                } else {
                    strlcpy(reply->error, "bad Duo call-address request",
                            sizeof(reply->error));
                }
                out = reply;
                outSize = (uint32_t)sizeof(*reply);
                break;
            }
            case TerminusHelperOpDuoRead: {
                uint64_t requested = req.a1;
                if (requested > kTerminusHelperMaxPayload) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                size_t capacity = sizeof(TerminusHelperDuoCallReply) +
                    (size_t)requested;
                uint8_t *scratch = calloc(1, capacity ?: 1);
                if (!scratch) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                TerminusHelperDuoCallReply *reply =
                    (TerminusHelperDuoCallReply *)scratch;
                NSError *duoError = nil;
                BOOL ok = krw_duo_general_read(req.a0,
                                               scratch + sizeof(*reply),
                                               (size_t)requested, &duoError);
                reply->ok = ok ? 1 : 0;
                if (duoError) {
                    strlcpy(reply->error,
                            duoError.localizedDescription.UTF8String ?: "Duo read failed",
                            sizeof(reply->error));
                }
                out = scratch;
                outSize = (uint32_t)capacity;
                break;
            }
            case TerminusHelperOpDuoWrite: {
                TerminusHelperDuoCallReply *reply =
                    calloc(1, sizeof(*reply));
                if (!reply) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                NSError *duoError = nil;
                BOOL ok = krw_duo_general_write(req.a0, payload,
                                                (size_t)req.size, &duoError);
                reply->ok = ok ? 1 : 0;
                if (duoError) {
                    strlcpy(reply->error,
                            duoError.localizedDescription.UTF8String ?: "Duo write failed",
                            sizeof(reply->error));
                }
                out = reply;
                outSize = (uint32_t)sizeof(*reply);
                break;
            }
            case TerminusHelperOpDuoStop: {
                TerminusDuoGeneralSessionStop();
                TerminusHelperDuoCallReply *reply =
                    calloc(1, sizeof(*reply));
                if (!reply) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                reply->ok = 1;
                out = reply;
                outSize = (uint32_t)sizeof(*reply);
                break;
            }
            case TerminusHelperOpNetworkSysctl: {
                outSize = (uint32_t)sizeof(TerminusHelperNetworkSysctl);
                TerminusHelperNetworkSysctl *network =
                    calloc(1, sizeof(*network));
                if (!network) {
                    status = KRWStatusInvalidArgument;
                    break;
                }
                network->ipDefaultTTL =
                    terminus_backend_ip_defttl_address();
                network->ip6DefaultHopLimit =
                    terminus_backend_ip6_defhlim_address();
                out = network;
                break;
            }
            default:
                status = KRWStatusInvalidArgument;
                break;
        }
        if (payload) {
            free(payload);
            payload = NULL;
        }

        resp.status = (uint32_t)status;
        resp.size = (status == KRWStatusOK) ? outSize : 0;
        bool ok = TerminusHelperWriteAll(fd, &resp, sizeof(resp));
        if (ok && resp.size > 0) {
            if (!TerminusHelperWriteAll(fd, out, resp.size)) ok = false;
        }
        if (out) {
            free(out);
            out = NULL;
        }
        if (!ok) break;
    }
}

int terminus_backend_helper_process_main(int argc, char **argv)
{
    gTerminusHelperProcess = true;

    NSString *socketPath = nil;
    pid_t waitPid = 0;
    bool handoff = false;
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--terminus-helper") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-') {
                socketPath = [NSString stringWithUTF8String:argv[i + 1]];
            }
            if (i + 2 < argc) {
                waitPid = (pid_t)strtol(argv[i + 2], NULL, 10);
            }
            if (i + 3 < argc && strcmp(argv[i + 3], "--handoff") == 0) {
                handoff = true;
            }
            break;
        }
    }
    if (!socketPath.length) {
        socketPath = [NSString stringWithUTF8String:
            terminus_backend_helper_socket_path()];
    }

    if (waitPid > 0) {
        // Advertise the PID we are waiting for before the socket becomes
        // visible. The installing app uses this to ignore the waiting helper
        // and keep using its own local KRW/target session.
        [[NSString stringWithFormat:@"%d", (int)waitPid]
            writeToFile:TerminusHelperWaitPath()
             atomically:YES
               encoding:NSUTF8StringEncoding
                  error:nil];
    }
    int listenFd = TerminusHelperBindSocket(socketPath);
    if (listenFd < 0) {
        printf("[TERMINUS HELPER] socket bind failed path=%s errno=%d\n",
               socketPath.UTF8String, errno);
        if (waitPid > 0)
            [[NSFileManager defaultManager] removeItemAtPath:
                TerminusHelperWaitPath() error:nil];
        return 1;
    }
    printf("[TERMINUS HELPER] pid=%d socket=%s waiting_for_app=%d\n",
           getpid(), socketPath.UTF8String, waitPid);

    // The installing app still owns the old Terminus chain until it exits.
    // Starting a second ANE chain underneath it would overlap the bulk
    // session and corrupt the next init. Wait for the app to leave. There is
    // deliberately no short timeout: the helper may be installed at background
    // time while the app remains alive for hours, and it must not start its
    // chain while that app's local KRW/target session still exists.
    if (waitPid > 0) {
        if (handoff) {
            // First-run handoff: the app installs the helper, shuts down its
            // local chain, and writes h.go. The app remains alive and will
            // attach once the wait-file advertisement is gone.
            NSString *marker = [NSHomeDirectory()
                stringByAppendingPathComponent:@"h.go"];
            while (![[NSFileManager defaultManager] fileExistsAtPath:marker])
                usleep(100000);
            [[NSFileManager defaultManager] removeItemAtPath:marker error:nil];
        } else {
            while (kill(waitPid, 0) == 0) usleep(100000);
        }
        [[NSFileManager defaultManager] removeItemAtPath:
            TerminusHelperWaitPath() error:nil];
    }

    printf("[TERMINUS HELPER] starting chain\n");
    if (terminus_backend_start() != 0) {
        printf("[TERMINUS HELPER] chain failed\n");
        close(listenFd);
        unlink(socketPath.fileSystemRepresentation);
        return 1;
    }
    printf("[TERMINUS HELPER] chain ready; serving\n");

    for (;;) {
        int clientFd = accept(listenFd, NULL, NULL);
        if (clientFd < 0) {
            if (errno == EINTR) continue;
            break;
        }
        TerminusHelperServeClient(clientFd);
        close(clientFd);
    }
    close(listenFd);
    unlink(socketPath.fileSystemRepresentation);
    return 0;
}

// First-run handoff: install the helper in handoff mode, shut down this
// process's local Terminus chain, signal the helper, and attach to it. The app
// stays alive; the helper's wait-file advertisement prevents the app's normal
// KRW/target paths from attaching until the local chain is gone.
bool terminus_backend_transition_to_helper(void)
{
    if (gTerminusHelperProcess) return false;
    if (gTerminusHelperClient) return true;
    if (!terminus_backend_target_supported()) return false;
    if (!terminus_backend_launchd_remote_call_supported()) {
        printf("[TERMINUS] persistent-helper handoff disabled "
               "(launchd RemoteCall unsupported on this target); using the "
               "local Duo SpringBoard target session\n");
        return false;
    }
    if (!terminus_backend_is_ready()) return false;
    if (!terminus_backend_install_helper_with_handoff(true)) return false;

    if (atomic_load_explicit(&gTerminusBackendActive, memory_order_relaxed)) {
        (void)terminus_backend_shutdown();   // local chain off before helper chain
    }

    NSString *marker = [NSHomeDirectory()
        stringByAppendingPathComponent:@"h.go"];
    if (![@"go" writeToFile:marker atomically:YES
                   encoding:NSUTF8StringEncoding error:nil]) {
        return false;
    }
    for (int i = 0; i < 300; i++) {
        if (!terminus_backend_helper_waiting_for_self()) break;
        usleep(100000);
    }
    if (!TerminusHelperClientConnect()) return false;
    atomic_store_explicit(&gTerminusBackendActive, true, memory_order_relaxed);
    return true;
}
