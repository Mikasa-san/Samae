//
//  carplay_siri.m
//  SamaeTerminusCarPlaySiri.m
//
//  See carplay_siri.h. From iOS 18.0.1's DashBoard.framework:
//   - -[DBSiriMonitor _updateSiriEnabled] stores
//     AFPreferences.assistantIsEnabled && assistantIsSupportedForLanguageCode:
//     through -setSiriEnabled:, which tells its observers only when the value
//     changes. It runs at init and on AFPreferencesDidChangeNotification.
//   - -[DBLockOutController updateLockOutModeAnimated:takeScreen:] picks
//     lock-out mode 3 (LOCKOUT_SIRI_MESSAGE) when -siriEnabled is NO; it
//     re-checks when the monitor reports a change, among other events.
//
//  So: -siriEnabled is swapped to an IMP that answers YES (any later check
//  passes), and -[AFPreferences assistantIsEnabled] answers YES for a moment
//  while a preferences-changed notification is posted, so the monitor flips
//  to YES and tells the lock-out controller. assistantIsEnabled is put back
//  afterwards. Everything stays inside the CarPlay process, which exits when
//  the car disconnects.
//

#import "SamaeTerminusCarPlaySiri.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../SamaeTerminusLog.h"
#import "../TaskRop/RemoteCall.h"
#import "../Kernel/kutils.h"
#import "../Kernel/terminus_backend.h"
#import "../Kernel/terminus_duo_selftest.h"
#import "../Engine/Sources/KRW/rc_layout.h"

#import <Foundation/Foundation.h>
#import <stdio.h>
#import <unistd.h>

static const char *const kCPSProcess = "CarPlay";

static uint64_t cps_method(const char *className, const char *selName)
{
    uint64_t cls = r_class(className);
    uint64_t sel = r_sel(selName);
    if (!r_is_objc_ptr(cls) || !sel) return 0;
    return r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", cls, sel, 0, 0, 0, 0, 0, 0);
}

static uint64_t cps_imp(uint64_t method)
{
    return method ? r_dlsym_call(R_TIMEOUT, "method_getImplementation", method, 0, 0, 0, 0, 0, 0, 0) : 0;
}

// -[NSObject allowsWeakReference] answers YES for any live object and has no
// side effects: used as "return YES".
static uint64_t cps_true_imp(void)
{
    return cps_imp(cps_method("NSObject", "allowsWeakReference"));
}

// AFPreferencesDidChangeNotification's value is the string of the same name
// (iOS 18.0.1 shared cache). Notification names compare by value, so a fresh
// string works; reading the constant itself fails (its shared-cache data page
// can't be mapped from Samae).
static const char *const kCPSPreferencesNotification = "AFPreferencesDidChangeNotification";

// Once per process. Kept by the patched class, where the next run finds it.
// Without it the lift still works, for this connection only.
static bool cps_keep_running(void)
{
    const uint64_t owner = r_class("DBSiriMonitor"), key = r_sel("siriEnabled");
    if (!r_is_objc_ptr(owner) || !key) return false;
    if (r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject", owner, key,
                     0, 0, 0, 0, 0, 0)) {
        printf("[CARPLAY] already kept running\n");
        return true;
    }
    uint64_t name = r_alloc_str("com.hitori.samae.carplay");
    uint64_t transaction = name ? r_dlsym_call(R_TIMEOUT, "os_transaction_create",
                                               name, 0, 0, 0, 0, 0, 0, 0) : 0;
    if (name) r_free(name);     // copied
    bool ok = r_is_objc_ptr(transaction);
    if (ok) {
        r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", owner, key,
                     transaction, 1 /* retain, nonatomic */, 0, 0, 0, 0);
        ok = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject", owner, key,
                          0, 0, 0, 0, 0, 0) == transaction;
        r_release(transaction);
    }
    printf("[CARPLAY] kept running=%d\n", ok);
    return ok;
}

static SamaeTerminusCarPlaySiriResult cps_apply_in_session(void)
{
    uint64_t monitorGetter = cps_method("DBSiriMonitor", "siriEnabled");
    uint64_t assistantEnabled = cps_method("AFPreferences", "assistantIsEnabled");
    uint64_t trueImp = cps_true_imp();
    uint64_t notificationName = r_nsstr_retained(kCPSPreferencesNotification);
    printf("[CARPLAY] siriEnabled=0x%llx assistantIsEnabled=0x%llx yes=0x%llx note=0x%llx\n",
           monitorGetter, assistantEnabled, trueImp, notificationName);
    if (!monitorGetter || !assistantEnabled || !trueImp || !notificationName) {
        if (notificationName) r_release(notificationName);
        log_user("[CARPLAY] This iOS version has no CarPlay Siri check Samae knows. Nothing changed.\n");
        return SamaeTerminusCarPlaySiriUnsupported;
    }

    // 1. The monitor's answer: YES from now on, for this CarPlay process.
    if (cps_imp(monitorGetter) != trueImp) {
        uint64_t old = r_dlsym_call(R_TIMEOUT, "method_setImplementation", monitorGetter, trueImp, 0, 0, 0, 0, 0, 0);
        if (!old || cps_imp(monitorGetter) != trueImp) {
            if (notificationName) r_release(notificationName);
            printf("[CARPLAY] swapping -[DBSiriMonitor siriEnabled] failed\n");
            return SamaeTerminusCarPlaySiriFailed;
        }
    } else {
        log_user("[CARPLAY] This CarPlay process was already changed by an earlier run.\n");
    }

    // 2. Make the monitor re-check and report the change: assistantIsEnabled
    // answers YES while the preferences notification is handled.
    uint64_t originalAssistant = r_dlsym_call(R_TIMEOUT, "method_setImplementation",
                                              assistantEnabled, trueImp, 0, 0, 0, 0, 0, 0);
    if (!originalAssistant) {
        if (notificationName) r_release(notificationName);
        printf("[CARPLAY] swapping -[AFPreferences assistantIsEnabled] failed\n");
        return SamaeTerminusCarPlaySiriFailed;
    }
    uint64_t center = r_msg2(r_class("NSNotificationCenter"), "defaultCenter", 0, 0, 0, 0);
    bool posted = false;
    if (r_is_objc_ptr(center)) {
        // On the borrowed thread, not the main one (it may be the main thread
        // itself): the monitor's handler runs here, and the lock-out
        // controller moves its update to the main queue on its own.
        r_msg2(center, "postNotificationName:object:", notificationName, 0, 0, 0);
        posted = r_last_call_ok();
    }
    // Let a main-queue follow-up run before assistantIsEnabled is restored.
    // On iOS 27 Duo, CarPlay's main thread is the parked thread, so pump its
    // main run loop instead of sleeping while parked.
    if (!remote_call_run_main_loop(1500)) {
        usleep(1500000);
    }
    if (originalAssistant != trueImp) {
        r_dlsym_call(R_TIMEOUT, "method_setImplementation", assistantEnabled, originalAssistant, 0, 0, 0, 0, 0, 0);
    }
    if (notificationName) r_release(notificationName);
    printf("[CARPLAY] notification posted=%d, assistantIsEnabled restored\n", posted);
    if (!posted) {
        log_user("[CARPLAY] CarPlay was patched, but it didn't re-check Siri. Apply again.\n");
        return SamaeTerminusCarPlaySiriFailed;
    }
    log_user(cps_keep_running()
        ? "[CARPLAY] CarPlay stays running after the car disconnects, so the next connection should work too.\n"
        : "[CARPLAY] CarPlay couldn't be kept running. Apply again at the next connection.\n");
    return SamaeTerminusCarPlaySiriApplied;
}

bool SamaeTerminusCarPlaySiriConnected(void)
{
    if (terminus_backend_target_supported()) {
        if (terminus_backend_is_active() && !RCDemoCurrentLayout()) {
            NSString *layoutError = nil;
            if (!RCDemoResolveTarget(&layoutError)) {
                printf("[CARPLAY] live layout resolve failed: %s\n",
                       layoutError.UTF8String ?: "unknown");
            }
        }
        pid_t pid = RCDemoPIDForName(kCPSProcess);
        if (pid > 1) {
            printf("[CARPLAY] found %s pid=%d\n", kCPSProcess, (int)pid);
            return true;
        }
        return terminus_backend_is_active() ? (proc_find_by_name(kCPSProcess) != 0) : false;
    }
    return proc_find_by_name(kCPSProcess) != 0;
}

SamaeTerminusCarPlaySiriResult SamaeTerminusCarPlaySiriApply(void)
{
    if (TerminusDuoRemoteCallSupported()) {
        if (!SamaeTerminusCarPlaySiriConnected()) {
            log_user("[CARPLAY] CarPlay isn't connected right now. Apply again while the car shows "
                     "\"CarPlay Not Available\".\n");
            return SamaeTerminusCarPlaySiriNotConnected;
        }
        NSString *duoError = nil;
        void (^duoLogger)(NSString *) = log_verbose_enabled()
            ? ^(NSString *line) { if (line.length) log_user("%s\n", line.UTF8String); }
            : nil;
        if (!TerminusDuoGeneralSessionStartForProcessWithLogger(@(kCPSProcess),
                                                                duoLogger,
                                                                &duoError)) {
            if (!SamaeTerminusCarPlaySiriConnected()) {
                log_user("[CARPLAY] CarPlay isn't connected right now. Apply again while the car shows "
                         "\"CarPlay Not Available\".\n");
                return SamaeTerminusCarPlaySiriNotConnected;
            }
            log_user("[CARPLAY] Couldn't attach to CarPlay (%s).\n",
                     duoError.UTF8String ?: "Duo session failed");
            return SamaeTerminusCarPlaySiriFailed;
        }
        SamaeTerminusCarPlaySiriResult result = SamaeTerminusCarPlaySiriFailed;
        @try {
            result = cps_apply_in_session();
        } @catch (NSException *e) {
            printf("[CARPLAY] exception: %s\n", e.reason.UTF8String);
        } @finally {
            TerminusDuoGeneralSessionStop();
        }
        if (result == SamaeTerminusCarPlaySiriApplied) {
            log_user("[CARPLAY] CarPlay works without Siri now.\n");
        }
        return result;
    }

    // Original thread only: CarPlay refuses to resume a new thread (KERN_DENIED,
    // 1.21.0 build 1021002 log), and the fallback's teardown of that orphaned
    // thread killed CarPlay every time, which brought the lock-out back.
    if (init_remote_call_original_thread_only_with_first_exception_timeout(kCPSProcess, false, 10000) != 0) {
        if (remote_call_last_init_failure() == RemoteCallInitFailureProcessMissing) {
            log_user("[CARPLAY] CarPlay isn't connected right now. Apply again while the car shows "
                     "\"CarPlay Not Available\".\n");
            return SamaeTerminusCarPlaySiriNotConnected;
        }
        log_user("[CARPLAY] Couldn't attach to CarPlay (%s).\n",
                 remote_call_init_failure_description(remote_call_last_init_failure()));
        return SamaeTerminusCarPlaySiriFailed;
    }
    SamaeTerminusCarPlaySiriResult result = SamaeTerminusCarPlaySiriFailed;
    @try {
        result = cps_apply_in_session();
    } @catch (NSException *e) {
        printf("[CARPLAY] exception: %s\n", e.reason.UTF8String);
    } @finally {
        destroy_remote_call();
    }
    if (result == SamaeTerminusCarPlaySiriApplied) {
        log_user("[CARPLAY] CarPlay works without Siri now.\n");
    }
    return result;
}
