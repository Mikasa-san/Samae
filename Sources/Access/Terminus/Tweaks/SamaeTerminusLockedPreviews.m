//
//  SamaeTerminusLockedPreviews.m
//  Terminus
//
//  See SamaeTerminusLockedPreviews.h. Found in iOS 18.0.1's BulletinBoard:
//  -[BBServer protectionStateChangedForBundleIdentifiers:] sets a locked
//  app's section contentPreviewSetting to 3 and, once the app is no longer
//  locked, a 3 back to 0 (default), saving the section either way. Its only
//  question is -[BBAppProtectionMonitor isApplicationLocked:]; publishing
//  asks isApplicationHidden: instead, so hidden apps stay hidden.
//

#import "SamaeTerminusLockedPreviews.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../SamaeTerminusLog.h"
#import "../TaskRop/RemoteCall.h"

#import <Foundation/Foundation.h>
#import <stdio.h>
#import <sys/sysctl.h>
#import <sys/time.h>

#define LP_LOCKED_PREVIEW_SETTING 3

static uint64_t gLPMethod = 0;
static uint64_t gLPOriginalImp = 0;
static bool gLPApplied = false;

// isApplicationLocked:'s own IMP, kept across Terminus launches so a later
// session can still put it back. Shared-cache addresses hold for the boot.
static NSString *const kSamaeTerminusLockedPreviewsOriginalImpKey = @"SamaeTerminusLockedPreviewsOriginalImp";
static NSString *const kSamaeTerminusLockedPreviewsOriginalImpBootKey = @"SamaeTerminusLockedPreviewsOriginalImpBootTime";
static NSString *const kSamaeTerminusLockedPreviewsRelockPendingKey = @"SamaeTerminusLockedPreviewsRelockPending";

static uint64_t lp_boot_time(void)
{
    struct timeval bootTime = {0};
    size_t size = sizeof(bootTime);
    if (sysctlbyname("kern.boottime", &bootTime, &size, NULL, 0) != 0) return 0;
    return (uint64_t)bootTime.tv_sec;
}

static void lp_save_original_imp(uint64_t imp)
{
    NSUserDefaults *d = NSUserDefaults.standardUserDefaults;
    [d setObject:@(imp) forKey:kSamaeTerminusLockedPreviewsOriginalImpKey];
    [d setObject:@(lp_boot_time()) forKey:kSamaeTerminusLockedPreviewsOriginalImpBootKey];
}

static uint64_t lp_saved_original_imp(void)
{
    NSUserDefaults *d = NSUserDefaults.standardUserDefaults;
    if ([[d objectForKey:kSamaeTerminusLockedPreviewsOriginalImpBootKey] unsignedLongLongValue] != lp_boot_time()) return 0;
    return [[d objectForKey:kSamaeTerminusLockedPreviewsOriginalImpKey] unsignedLongLongValue];
}

static void lp_clear_saved_original_imp(void)
{
    NSUserDefaults *d = NSUserDefaults.standardUserDefaults;
    [d removeObjectForKey:kSamaeTerminusLockedPreviewsOriginalImpKey];
    [d removeObjectForKey:kSamaeTerminusLockedPreviewsOriginalImpBootKey];
}

static uint64_t lp_locked_method(void)
{
    uint64_t cls = r_class("BBAppProtectionMonitor");
    uint64_t sel = r_sel("isApplicationLocked:");
    if (!r_is_objc_ptr(cls) || !sel) return 0;
    return r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", cls, sel, 0, 0, 0, 0, 0, 0);
}

// -[NSObject isProxy] returns NO and ignores the argument.
static uint64_t lp_false_imp(void)
{
    uint64_t NSObject = r_class("NSObject");
    uint64_t sel = r_sel("isProxy");
    if (!r_is_objc_ptr(NSObject) || !sel) return 0;
    uint64_t method = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", NSObject, sel, 0, 0, 0, 0, 0, 0);
    return method ? r_dlsym_call(R_TIMEOUT, "method_getImplementation", method, 0, 0, 0, 0, 0, 0, 0) : 0;
}

static uint64_t lp_find_server(void)
{
    return SamaeTerminusLockedPreviewsFindBbserver();
}

// Could `word` be a heap object? Most words there are packed relocations or
// other data, and each failed read is an error in the log. Bits 56-59 may hold
// a memory tag (A19), the other high bits are 0.
static bool lp_may_be_object(uint64_t word)
{
    return (word & 0xf0ff00000000000fULL) == 0 &&
           (word & 0xffffffffULL) != 0 &&
           (word & 0xffff00000000ULL) != 0;
}

// The BBServer instance is a BulletinBoard static next to the exported
// __BBServerQueue (0x128 before it on 18.0.1). Nearby words are accepted
// only when their isa is BBServer's class, read from memory, so nothing is
// ever messaged that isn't the server.
uint64_t SamaeTerminusLockedPreviewsFindBbserver(void)
{
    uint64_t serverCls = r_class("BBServer");
    uint64_t queueSym = r_symbol("__BBServerQueue", "com.apple.bulletinboard", true);
    if (!r_is_objc_ptr(serverCls) || !queueSym) {
        printf("[LOCKPREV] BBServer class 0x%llx or __BBServerQueue 0x%llx missing\n", serverCls, queueSym);
        return 0;
    }

    enum { kWords = 0x100 };
    uint64_t base = queueSym - (kWords / 2) * 8;
    uint64_t words[kWords] = {0};
    if (!remote_read(base, words, sizeof(words))) {
        printf("[LOCKPREV] reading around __BBServerQueue failed\n");
        return 0;
    }
    for (int i = 0; i < kWords; i++) {
        uint64_t candidate = words[i];
        if (!r_is_objc_ptr(candidate) || !lp_may_be_object(candidate)) continue;
        uint64_t isa = 0;
        if (!remote_read(candidate, &isa, sizeof(isa))) continue;
        if (isa == serverCls ||
            (isa & 0x0000000ffffffff8ULL) == serverCls ||
            (isa & 0x007ffffffffffff8ULL) == serverCls) {
            printf("[LOCKPREV] BBServer 0x%llx at __BBServerQueue%+lld\n",
                   candidate, (long long)(base + i * 8) - (long long)queueSym);
            return candidate;
        }
    }
    printf("[LOCKPREV] no BBServer near __BBServerQueue 0x%llx\n", queueSym);
    return 0;
}

// iOS 27 removed +[BBServer savedSectionInfo]. Its section-info dictionary is
// now in the server's _sectionInfoStore (or its own _sectionInfoByID), so use
// those and only send the old selector when the class still has it.
// A missing selector on the target thread aborts SpringBoard, so guard it.
uint64_t SamaeTerminusLockedPreviewsSavedSectionInfo(uint64_t server)
{
    uint64_t serverCls = r_class("BBServer");
    if (r_responds(serverCls, "savedSectionInfo")) {
        uint64_t saved = r_msg2(serverCls, "savedSectionInfo", 0, 0, 0, 0);
        if (r_is_objc_ptr(saved)) return saved;
    }
    if (!r_is_objc_ptr(server)) return 0;

    // The store first: iOS 27's server loads, reads and writes section infos
    // there. Its own _sectionInfoByID isn't what those paths use.
    uint64_t store = r_ivar_value(server, "_sectionInfoStore");
    if (r_is_objc_ptr(store) && r_responds(store, "sectionInfoByID")) {
        uint64_t saved = r_msg2(store, "sectionInfoByID", 0, 0, 0, 0);
        if (r_is_objc_ptr(saved)) return saved;
    }
    uint64_t saved = r_ivar_value(server, "_sectionInfoByID");
    return r_is_objc_ptr(saved) ? saved : 0;
}

// iOS 27: a locked section has isLocked set. Before, its preview setting is 3.
static const char *lp_locked_predicate(void)
{
    uint64_t cls = r_class("BBSectionInfo");
    uint64_t sel = r_sel("isLocked");
    bool hasFlag = r_is_objc_ptr(cls) && sel &&
        r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", cls, sel, 0, 0, 0, 0, 0, 0) != 0;
    return hasFlag ? "isLocked == YES" : "contentPreviewSetting == 3";
}

// Section IDs from the server's saved section infos: with onlyLocked, the
// ones saved as locked; otherwise all of them.
static uint64_t lp_section_ids(uint64_t server, bool onlyLocked, uint64_t *countOut)
{
    *countOut = 0;
    uint64_t saved = SamaeTerminusLockedPreviewsSavedSectionInfo(server);
    if (!r_is_objc_ptr(saved)) {
        printf("[LOCKPREV] saved section info unavailable\n");
        return 0;
    }
    uint64_t ids = 0;
    if (onlyLocked) {
        uint64_t values = r_msg2(saved, "allValues", 0, 0, 0, 0);
        uint64_t format = r_nsstr_retained(lp_locked_predicate());
        uint64_t predicate = format ? r_msg2(r_class("NSPredicate"), "predicateWithFormat:", format, 0, 0, 0) : 0;
        uint64_t locked = (r_is_objc_ptr(values) && r_is_objc_ptr(predicate))
            ? r_msg2(values, "filteredArrayUsingPredicate:", predicate, 0, 0, 0) : 0;
        uint64_t key = r_nsstr_retained("sectionID");
        ids = (r_is_objc_ptr(locked) && key) ? r_msg2(locked, "valueForKey:", key, 0, 0, 0) : 0;
        if (key) r_release(key);
        if (format) r_release(format);
    } else {
        ids = r_msg2(saved, "allKeys", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(ids)) return 0;
    *countOut = r_msg2(ids, "count", 0, 0, 0, 0);
    return r_msg2(r_class("NSSet"), "setWithArray:", ids, 0, 0, 0);
}

// Async on the server's own queue; the server saves and broadcasts the result.
static bool lp_reevaluate(uint64_t server, uint64_t ids)
{
    if (!r_is_objc_ptr(server) || !r_is_objc_ptr(ids)) return false;
    r_msg2(server, "protectionStateChangedForBundleIdentifiers:", ids, 0, 0, 0);
    return r_last_call_ok();
}

bool SamaeTerminusLockedPreviewsApplyInSession(void)
{
    uint64_t method = lp_locked_method();
    uint64_t falseImp = lp_false_imp();
    if (!method || !falseImp) {
        log_user("[LOCKPREV] This iOS version has no App Protection notification check (needs iOS 18). Nothing changed.\n");
        return false;
    }
    uint64_t server = lp_find_server();
    if (!server) {
        log_user("[LOCKPREV] The notification server could not be found on this iOS build. Nothing changed.\n");
        return false;
    }

    uint64_t current = r_dlsym_call(R_TIMEOUT, "method_getImplementation", method, 0, 0, 0, 0, 0, 0, 0);
    const bool again = current == falseImp;
    if (!again) {
        uint64_t old = r_dlsym_call(R_TIMEOUT, "method_setImplementation", method, falseImp, 0, 0, 0, 0, 0, 0);
        if (!old) {
            printf("[LOCKPREV] method_setImplementation failed\n");
            return false;
        }
        gLPOriginalImp = old;
        lp_save_original_imp(old);
    } else {
        gLPOriginalImp = lp_saved_original_imp();
    }
    gLPMethod = method;
    gLPApplied = true;

    uint64_t count = 0;
    uint64_t ids = lp_section_ids(server, true, &count);
    printf("[LOCKPREV] isApplicationLocked: patched; %llu locked section(s)\n", count);
    // From here on turning the tweak off has something to put back.
    [NSUserDefaults.standardUserDefaults setBool:YES forKey:kSamaeTerminusLockedPreviewsRelockPendingKey];
    if (!r_is_objc_ptr(ids)) {
        log_user("[LOCKPREV] The notification settings of the apps could not be read, so previews stay hidden.\n");
        return false;
    }
    if (count > 0 && !lp_reevaluate(server, ids)) {
        printf("[LOCKPREV] re-evaluation call failed\n");
        return false;
    }
    if (count > 0) log_user("[LOCKPREV] Previews restored for %llu Face ID-locked app(s).\n", count);
    // Restored sections don't count as locked anymore.
    else if (again) log_user("[LOCKPREV] Already active since the last respring: locked apps show their previews. Nothing new to change.\n");
    else log_user("[LOCKPREV] No app is set to Require Face ID right now. Apps you lock later keep their previews until a respring.\n");
    return true;
}

bool SamaeTerminusLockedPreviewsStopInSession(void)
{
    uint64_t method = gLPMethod ?: lp_locked_method();
    uint64_t falseImp = lp_false_imp();
    if (!method || !falseImp) return false;

    uint64_t current = r_dlsym_call(R_TIMEOUT, "method_getImplementation", method, 0, 0, 0, 0, 0, 0, 0);
    if (current == falseImp) {
        uint64_t original = gLPOriginalImp ?: lp_saved_original_imp();
        if (!original) {
            log_user("[LOCKPREV] The original check isn't known any more; respring to lock the previews again.\n");
            return false;
        }
        r_dlsym_call(R_TIMEOUT, "method_setImplementation", method, original, 0, 0, 0, 0, 0, 0);
    }
    lp_clear_saved_original_imp();
    gLPApplied = false;

    // With the real check back, the server sets locked apps to 3 again.
    uint64_t server = lp_find_server();
    uint64_t count = 0;
    uint64_t ids = server ? lp_section_ids(server, false, &count) : 0;
    bool ok = count == 0 || lp_reevaluate(server, ids);
    printf("[LOCKPREV] stopped; re-evaluated %llu section(s) ok=%d\n", count, ok);
    if (ok) {
        [NSUserDefaults.standardUserDefaults removeObjectForKey:kSamaeTerminusLockedPreviewsRelockPendingKey];
        log_user("[LOCKPREV] Previews of Face ID-locked apps are hidden again.\n");
    }
    return ok;
}

bool SamaeTerminusLockedPreviewsRelockPending(void)
{
    return [NSUserDefaults.standardUserDefaults boolForKey:kSamaeTerminusLockedPreviewsRelockPendingKey];
}

void SamaeTerminusLockedPreviewsForgetRemoteState(void)
{
    gLPMethod = 0;
    gLPOriginalImp = 0;
    gLPApplied = false;
}
