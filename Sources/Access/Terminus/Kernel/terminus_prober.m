//
//  terminus_prober.m
//  Terminus
//
//  See terminus_prober.h. Device identity and Terminus profile status.
//

#import "terminus_prober.h"

#import <sys/sysctl.h>
#import <sys/types.h>

#import "terminus_backend.h"
#import "../Engine/Sources/KASLR/kaslr_slide.h"
#import "../Engine/Sources/KRW/build_alias.h"
#import "../Engine/Sources/KRW/kernel_manifest.h"
#import "../Engine/Sources/KRW/target_profile.h"
#import "../Engine/Sources/KRW/duo_milestone.h"
#import "../Engine/Sources/KRW/target.h"

#pragma mark - sysctl helpers

static NSString *ProbeSysctlString(const char *name) {
    size_t size = 0;
    if (sysctlbyname(name, NULL, &size, NULL, 0) != 0 || size == 0) return @"";
    char *buf = (char *)malloc(size + 1);
    if (!buf) return @"";
    if (sysctlbyname(name, buf, &size, NULL, 0) != 0) { free(buf); return @""; }
    buf[size] = '\0';
    NSString *out = [NSString stringWithUTF8String:buf] ?: @"";
    free(buf);
    return out;
}

#pragma mark - kernelcache identity
// Same locations the KRW kernelcache loader uses: the bundled resource first,
// then the copy it downloaded into Caches/Kernelcaches.
static NSString *ProbeKernelcachePath(NSString *machine, NSString *build) {
    NSArray<NSString *> *names = @[
        [NSString stringWithFormat:@"kernelcache.%@-%@", machine, build],
        [NSString stringWithFormat:@"kernelcache.%@-%@",
            machine.lowercaseString, build],
    ];
    for (NSString *name in names) {
        NSString *path = [NSBundle.mainBundle pathForResource:name ofType:nil];
        if (path.length) return path;
    }
    NSURL *caches = [[[NSFileManager defaultManager]
        URLsForDirectory:NSCachesDirectory inDomains:NSUserDomainMask]
        firstObject];
    NSString *path = [[[caches URLByAppendingPathComponent:@"Kernelcaches"
                                               isDirectory:YES]
        URLByAppendingPathComponent:[NSString stringWithFormat:
            @"kernelcache.%@-%@.im4p", machine, build]] path];
    return [NSFileManager.defaultManager fileExistsAtPath:path] ? path : nil;
}
#pragma mark - device info (no kernel access)

NSString *TerminusProberGenerateDeviceInfo(void) {
    NSMutableString *r = [NSMutableString string];
    void (^add)(NSString *) = ^(NSString *line) {
        [r appendString:line];
        [r appendString:@"\n"];
    };
    NSString *machine = ProbeSysctlString("hw.machine");
    NSString *build = ProbeSysctlString("kern.osversion");
    NSString *osRelease = ProbeSysctlString("kern.osproductversion");
    NSString *appVersion =
        [NSBundle.mainBundle.infoDictionary[@"CFBundleShortVersionString"]
            description] ?: @"?";
    NSString *appBuild =
        [NSBundle.mainBundle.infoDictionary[@"CFBundleVersion"]
            description] ?: @"?";
    uint32_t subtype = 0;
    size_t subtypeSize = sizeof(subtype);
    BOOL haveSubtype =
        sysctlbyname("hw.cpusubtype", &subtype, &subtypeSize, NULL, 0) == 0;

    add(@"===== Samae device info =====");
    add([NSString stringWithFormat:@"samae             : %@ (%@)",
         appVersion, appBuild]);
    add([NSString stringWithFormat:@"hw.machine        : %@", machine]);
    add([NSString stringWithFormat:@"hw.model          : %@",
         ProbeSysctlString("hw.model")]);
    add([NSString stringWithFormat:@"hw.cpusubtype     : %@",
         haveSubtype ? [NSString stringWithFormat:@"%u", subtype] : @"?"]);
    add([NSString stringWithFormat:@"ios               : %@ (%@)",
         osRelease, build]);
    uint32_t aneSubtype = 0;
    NSString *aneErr = nil;
    BOOL aneOK = KRWReadANECPUSubtype(&aneSubtype, &aneErr);
    add([NSString stringWithFormat:@"ane subtype       : %@",
         aneOK ? [NSString stringWithFormat:@"%u", aneSubtype] :
                 (aneErr ?: @"unavailable")]);
    add([NSString stringWithFormat:@"kern.version      : %@",
         ProbeSysctlString("kern.version")]);
    add([NSString stringWithFormat:@"kernel-R/W profile: %@",
         KRWTargetProfileFind(machine, build) ? @"present" : @"NONE"]);
    add([NSString stringWithFormat:@"RemoteCall target : %@",
         krw_duo_remotecall_milestone_is_supported() ? @"present" : @"NONE"]);
    add([NSString stringWithFormat:@"terminus admitted : %@",
         terminus_backend_file_tools_only() ? @"iOS beta: files only" :
         terminus_backend_target_supported() ? @"YES" : @"NO"]);
    const KRWKernelManifestEntry *manifest = KRWKernelManifestFind(
        machine.UTF8String, KRWOffsetsBuild(machine.UTF8String,
                                            build.UTF8String));
    add([NSString stringWithFormat:@"manifest profile  : %s%s",
         manifest ? manifest->identifier : "NONE",
         manifest && manifest->imported ? " (candidate, ios-offsets-db)" : ""]);
    int level = terminus_backend_support_level();
    const char *support =
        level == TerminusSupportSupported ?
            (terminus_backend_experimental_available() ?
                "experimental (enabled)" : "supported") :
        level == TerminusSupportExperimental ? "experimental (opt-in missing)" :
        level == TerminusSupportBetaFilesOnly ? "beta: files only" :
                                                "blocked";
    add([NSString stringWithFormat:@"support level     : %s",
         support]);
    NSString *kcPath = ProbeKernelcachePath(machine, build);
    char kcDigest[65] = {0};
    NSString *kcSHA = kcPath &&
        kslide_kernelcache_sha256(kcPath.fileSystemRepresentation, kcDigest) ?
        @(kcDigest) : nil;
    add([NSString stringWithFormat:@"kernelcache       : %@",
         kcPath ? kcPath.lastPathComponent : @"not downloaded"]);
    if (kcSHA) {
        const KRWKernelManifestEntry *group = KRWKernelManifestFindBySHA(
            machine.UTF8String, kcSHA.UTF8String);
        add([NSString stringWithFormat:@"kernelcache sha256: %@", kcSHA]);
        add([NSString stringWithFormat:@"kernel group      : %s",
             group ? group->sha256 : "not in the manifest"]);
    }
    add(@"===== end =====");
    return r;
}
