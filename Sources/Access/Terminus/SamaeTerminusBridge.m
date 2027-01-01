#import "SamaeTerminusBridge.h"

#import <Foundation/Foundation.h>
#import <fcntl.h>
#import <pthread.h>
#import <sys/sysctl.h>
#import <unistd.h>

#import "Kernel/terminus_backend.h"
#import "Kernel/terminus_sbx.h"
#import "Kernel/offsets.h"
#import "Kernel/kexploit_opa334.h"
// This is the dynamic Terminus KRW API, not the legacy header of the same name
// under Kernel/. The quoted include would find that one first.
#import "../Engine/Sources/KRW/krw.h"

static NSArray<NSString *> *gConsumedPaths;
static NSString *gLastStatus = @"";
static pthread_mutex_t gBackendWarmLock = PTHREAD_MUTEX_INITIALIZER;

static NSString *SysctlString(const char *name) {
    char value[128] = {0};
    size_t size = sizeof value - 1;
    if (sysctlbyname(name, value, &size, NULL, 0) != 0) return nil;
    return @(value);
}

static NSURL *StateURL(NSString *name) {
    NSURL *documents = [NSFileManager.defaultManager
        URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask]
        .firstObject;
    return [documents URLByAppendingPathComponent:name];
}

static NSString *AttemptBuildTag(void) {
    NSBundle *bundle = [NSBundle mainBundle];
    NSString *version = [bundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"?";
    NSString *build = [bundle objectForInfoDictionaryKey:@"CFBundleVersion"] ?: @"?";
    return [NSString stringWithFormat:@"%@(%@)", version, build];
}

// The unfinished-run guard is scoped to this app build. A real Terminus crash
// should not auto-repeat after a reboot; an app update starts with a clean
// slate, and an explicit Test Access retry clears it as well. Older builds
// wrote a bare integer here, so that stale format is retired once.
static NSInteger CurrentUnfinishedAttempts(NSURL *url) {
    NSData *data = [NSData dataWithContentsOfURL:url];
    if (data.length == 0) return 0;
    id plist = [NSPropertyListSerialization propertyListWithData:data
        options:0 format:NULL error:NULL];
    if ([plist isKindOfClass:NSDictionary.class]) {
        NSDictionary *state = plist;
        NSString *build = state[@"build"];
        if ([build isKindOfClass:NSString.class] &&
            [build isEqualToString:AttemptBuildTag()]) {
            return [state[@"attempts"] integerValue];
        }
        NSLog(@"[Terminus] retiring unfinished-attempt state from another app build");
    } else {
        NSLog(@"[Terminus] retiring legacy unfinished-attempt counter");
    }
    [NSFileManager.defaultManager removeItemAtURL:url error:nil];
    return 0;
}

static void WriteUnfinishedAttempts(NSURL *url, NSInteger attempts) {
    NSDictionary *state = @{
        @"attempts": @(attempts),
        @"build": AttemptBuildTag(),
    };
    NSData *data = [NSPropertyListSerialization dataWithPropertyList:state
        format:NSPropertyListXMLFormat_v1_0 options:0 error:nil];
    [data writeToURL:url atomically:YES];
}

void terminus_reset_unfinished_attempts(void) {
    NSURL *url = StateURL(@".terminus_attempts");
    if ([[NSFileManager defaultManager] fileExistsAtPath:url.path]) {
        [NSFileManager.defaultManager removeItemAtURL:url error:nil];
        NSLog(@"[Terminus] cleared unfinished-attempt state for an explicit retry");
    }
}

// One-line outcome in Documents/terminus_status.txt, readable from Files or
// Filza when no console is attached.
static void RecordStatus(NSString *status) {
    gLastStatus = [status copy] ?: @"";
    NSLog(@"[Terminus] %@", status);
    NSString *line = [NSString stringWithFormat:@"%@ %@ %@ %@\n", [NSDate date],
        SysctlString("hw.machine") ?: @"?", SysctlString("kern.osversion") ?: @"?",
        status];
    [line writeToURL:StateURL(@"terminus_status.txt") atomically:YES
            encoding:NSUTF8StringEncoding error:nil];
}

static BOOL CanWriteOutsideContainer(void) {
    int fd = open("/var/mobile/.sbx_check", O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) return NO;
    close(fd);
    unlink("/var/mobile/.sbx_check");
    return YES;
}

static void AdoptRoots(void) {
    gConsumedPaths = @[@"/", @"/private/var"];
}

bool terminus_os_supported(void) {
    // Terminus's Terminus table is exact machine/build based. Unknown targets
    // fall back to Samae's non-Terminus routes instead of starting an ANE
    // chain with a guessed layout.
    return terminus_backend_target_supported();
}

bool terminus_experimental_available(void) {
    return terminus_backend_experimental_available();
}

bool terminus_experimental_enabled(void) {
    return terminus_backend_experimental_enabled();
}

void terminus_set_experimental_enabled(bool enabled) {
    terminus_backend_set_experimental_enabled(enabled);
}

NSString *terminus_experimental_identifier(void) {
    const char *identifier = terminus_backend_experimental_identifier();
    return identifier ? @(identifier) : @"";
}

bool terminus_requires_manual_start(void) {
    uint32_t family = 0;
    size_t size = sizeof(family);
    if (sysctlbyname("hw.cpufamily", &family, &size, NULL, 0) != 0) return false;
    // A18, A18 Pro, M4. Terminus's fresh Terminus chain needs a manual start
    // on these because it has roughly a 50/50 chance of restarting the phone.
    return family == 0x204526d0U || family == 0x75d4acb9U ||
           family == 0x6f5129acU;
}

bool terminus_warm_kernel_backend(void) {
    if (!terminus_backend_target_supported()) return false;
    // Once the backend is serving, every later EnsureBackend/run call should
    // reuse it. Avoid re-running offset setup and the ANE acquisition entry
    // point for tools opened after the first one (and after an automatic
    // foreground resume).
    if (terminus_backend_is_ready()) return true;
    pthread_mutex_lock(&gBackendWarmLock);
    if (terminus_backend_is_ready()) {
        pthread_mutex_unlock(&gBackendWarmLock);
        return true;
    }
    // Use Terminus's full Terminus entry point rather than calling
    // terminus_backend_start() directly. The exploit layer records the active
    // Terminus mode there; kexploit_krw_ready() and the RemoteCall code rely on
    // that state before they trust a live backend.
    // offsets_init() is called by every acquisition path inside kexploit_opa334.
    int result = kexploit_opa334();
    bool ok = result == 0 && terminus_backend_is_ready();
    if (ok) (void)kexploit_krw_ready();
    pthread_mutex_unlock(&gBackendWarmLock);
    return ok;
}

bool terminus_consume_cached_tokens(void) {
    NSString *error = nil;
    if (!terminus_sbx_escape(&error)) return false;
    if (!CanWriteOutsideContainer()) return false;
    AdoptRoots();
    RecordStatus(@"OK: cached Terminus sandbox tokens consumed");
    return YES;
}

// A run that takes the app or device down never reaches the cleanup below, so
// the counter survives. After two such runs in the same app build Terminus
// waits for an explicit retry (Test Access) or the next app update.
static const NSInteger kMaximumUnfinishedAttempts = 2;

int terminus_sandbox_escape(void) {
    @autoreleasepool {
        gConsumedPaths = nil;
        gLastStatus = @"";
        if (!terminus_backend_target_supported()) {
            RecordStatus(@"disabled: this iOS 27 build has no Samae Terminus target");
            return -11;
        }

        NSURL *attemptsURL = StateURL(@".terminus_attempts");
        NSInteger attempts = CurrentUnfinishedAttempts(attemptsURL);
        if (attempts >= kMaximumUnfinishedAttempts) {
            RecordStatus([NSString stringWithFormat:
                @"disabled: %ld earlier runs did not finish with this app build. "
                @"Tap Test Access to retry.", (long)attempts]);
            return -10;
        }
        WriteUnfinishedAttempts(attemptsURL, attempts + 1);

        NSString *backendError = nil;
        if (!terminus_warm_kernel_backend()) {
            // The backend records the exact carrier/model error. Keep a short
            // fallback for a gate that returns before KRW runs.
            NSString *detail = krw_last_error();
            backendError = detail.length
                ? [NSString stringWithFormat:@"Terminus could not start: %@", detail]
                : @"Terminus could not start. Check the kernelcache, network and device support.";
        } else {
            // Kernel bring-up is the risky part. Once the backend is ready, an
            // app termination while issuing tokens is not a failed run.
            [NSFileManager.defaultManager removeItemAtURL:attemptsURL error:nil];
        }

        BOOL escaped = NO;
        if (!backendError) {
            NSString *failure = nil;
            escaped = terminus_sbx_escape(&failure);
            if (!escaped) {
                backendError = failure.length ? failure
                    : @"Terminus did not issue the root sandbox tokens.";
            }
        }

        [NSFileManager.defaultManager removeItemAtURL:attemptsURL error:nil];
        if (!escaped) {
            RecordStatus([NSString stringWithFormat:@"Terminus init failed: %@",
                backendError ?: @"unknown error"]);
            return -1;
        }

        BOOL canWrite = CanWriteOutsideContainer();
        AdoptRoots();
        RecordStatus(canWrite ? @"OK: Terminus sandbox tokens consumed" :
            @"Terminus tokens issued but the sandbox is still closed");
        return canWrite ? 0 : -3;
    }
}

NSArray<NSString *> *terminus_consumed_paths(void) {
    return gConsumedPaths ?: @[];
}

NSString *terminus_last_status(void) {
    return gLastStatus ?: @"";
}
