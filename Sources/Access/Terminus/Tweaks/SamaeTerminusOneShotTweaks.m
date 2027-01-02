//
//  SamaeTerminusOneShotTweaks.m
//

#import "SamaeTerminusOneShotTweaks.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../TaskRop/RemoteCall.h"
#import "../Kernel/terminus_backend.h"
#import <Foundation/Foundation.h>
#import <stdio.h>
#import <string.h>
#import <unistd.h>
#import "../SamaeTerminusLog.h"
#import "SamaeTerminusSpringBoardWalk.h"
#import "SamaeTerminusPreferenceSwitches.h"
#import <errno.h>
#import <signal.h>
#import <stdlib.h>
#import <sys/sysctl.h>
#import <sys/time.h>

static int ds_ios_major_version(void)
{
    return (int)[[NSProcessInfo processInfo] operatingSystemVersion].majorVersion;
}

// The A13/24B156 App Library path is remote-call bound (the measured run spent
// 210 s and 74 remote calls in it). There the SpringBoardHome selectors below
// are verified to exist, and the plural trailing-controller setters are absent,
// so skip the per-selector respondsToSelector: probes. Other iOS 27 targets keep
// the original guarded path.
static bool ds_use_applib_a13_fastpath(void)
{
    if (ds_ios_major_version() < 27) return false;
    return terminus_backend_target_supported() &&
           !terminus_backend_launchd_remote_call_supported();
}

#pragma mark - Undo journal

// Stored in Terminus's defaults as
//   { pid, boot, tweaks: { name: [ { t, a, o, p, n, obj, cls } ] } }
// t: "w" memory write (n bytes at a), "m" method swap (a = Method), "x" a
// marker for a tweak undone by code rather than by values (double-tap).
// o: the value before any tweak changed it, p: the value the tweak wrote.
// Numbers are hex strings: signed IMPs don't fit a plist integer.
static NSString *const kSamaeTerminusJournalKey = @"SamaeTerminusJournal";
static NSString *const kSamaeTerminusTweakNames[SamaeTerminusTweakCount] = {
    @"applib", @"flyin", @"dots", @"wake", @"backlight", @"doubletap", @"drag", @"dockbg", @"pagedots", @"todayview",
};
static int g_ds_journal_tweak = -1;

static uint64_t ds_boot_time(void)
{
    struct timeval bootTime = {0};
    size_t size = sizeof(bootTime);
    if (sysctlbyname("kern.boottime", &bootTime, &size, NULL, 0) != 0) return 0;
    return (uint64_t)bootTime.tv_sec;
}

static NSString *ds_hex(uint64_t value)
{
    return [NSString stringWithFormat:@"%llx", value];
}

static uint64_t ds_unhex(id value)
{
    return [value isKindOfClass:NSString.class] ? strtoull([value UTF8String], NULL, 16) : 0;
}

static NSMutableDictionary *ds_journal_load(void)
{
    NSDictionary *raw = [NSUserDefaults.standardUserDefaults dictionaryForKey:kSamaeTerminusJournalKey];
    if (!raw) return nil;
    NSMutableDictionary *tweaks = [NSMutableDictionary dictionary];
    NSDictionary *rawTweaks = [raw[@"tweaks"] isKindOfClass:NSDictionary.class] ? raw[@"tweaks"] : @{};
    for (NSString *name in rawTweaks) {
        NSArray *entries = rawTweaks[name];
        if ([entries isKindOfClass:NSArray.class] && entries.count) tweaks[name] = [entries mutableCopy];
    }
    return [@{ @"pid": raw[@"pid"] ?: @0, @"boot": raw[@"boot"] ?: @0, @"tweaks": tweaks } mutableCopy];
}

static void ds_journal_save(NSDictionary *journal)
{
    NSUserDefaults *d = NSUserDefaults.standardUserDefaults;
    if ([journal[@"tweaks"] count] == 0) [d removeObjectForKey:kSamaeTerminusJournalKey];
    else [d setObject:journal forKey:kSamaeTerminusJournalKey];
}

static bool ds_journal_is_for(NSDictionary *journal, int pid)
{
    return journal && pid > 0 && [journal[@"pid"] intValue] == pid &&
           [journal[@"boot"] unsignedLongLongValue] == ds_boot_time();
}

// The journal of the open session's SpringBoard; a journal of an earlier
// SpringBoard is dropped, its patches died with it.
static NSMutableDictionary *ds_journal_for_session(void)
{
    int pid = remote_call_current_pid();
    NSMutableDictionary *journal = ds_journal_load();
    if (!ds_journal_is_for(journal, pid)) {
        journal = [@{ @"pid": @(pid), @"boot": @(ds_boot_time()),
                      @"tweaks": [NSMutableDictionary dictionary] } mutableCopy];
    }
    return journal;
}

static void ds_journal_record(NSString *type, uint64_t addr, uint64_t orig, uint64_t patched,
                              int size, uint64_t obj, uint64_t cls)
{
    if (g_ds_journal_tweak < 0 || g_ds_journal_tweak >= SamaeTerminusTweakCount || !addr) return;
    if (remote_call_current_pid() <= 0) return;
    @synchronized (kSamaeTerminusJournalKey) {
        NSMutableDictionary *journal = ds_journal_for_session();
        NSMutableDictionary *tweaks = journal[@"tweaks"];
        NSString *me = kSamaeTerminusTweakNames[g_ds_journal_tweak];
        NSString *a = ds_hex(addr);
        // Already changed by this or another tweak: what it held before that
        // is the value to put back.
        BOOL known = NO;
        for (NSString *name in tweaks) {
            for (NSDictionary *e in tweaks[name]) {
                if ([e[@"t"] isEqual:type] && [e[@"a"] isEqual:a]) {
                    orig = ds_unhex(e[@"o"]);
                    known = YES;
                    break;
                }
            }
            if (known) break;
        }
        NSMutableArray *mine = tweaks[me] ?: [NSMutableArray array];
        NSDictionary *entry = @{ @"t": type, @"a": a, @"o": ds_hex(orig), @"p": ds_hex(patched),
                                 @"n": @(size), @"obj": ds_hex(obj), @"cls": ds_hex(cls) };
        NSUInteger index = [mine indexOfObjectPassingTest:^BOOL(NSDictionary *e, NSUInteger i, BOOL *stop) {
            return [e[@"t"] isEqual:type] && [e[@"a"] isEqual:a];
        }];
        if (index != NSNotFound) mine[index] = entry;
        else [mine addObject:entry];
        tweaks[me] = mine;
        ds_journal_save(journal);
    }
}

void SamaeTerminusJournalBegin(SamaeTerminusTweak tweak)
{
    g_ds_journal_tweak = (tweak >= 0 && tweak < SamaeTerminusTweakCount) ? (int)tweak : -1;
}

void SamaeTerminusJournalWrite(uint64_t addr, const void *newValue, int size,
                             uint64_t obj, uint64_t cls)
{
    if (!addr || !newValue || (size != 1 && size != 4 && size != 8)) return;
    uint64_t orig = 0, patched = 0;
    if (!remote_read(addr, &orig, (uint64_t)size)) return;
    memcpy(&patched, newValue, (size_t)size);
    ds_journal_record(@"w", addr, orig, patched, size, obj, cls);
}

static void ds_journal_method(uint64_t method, uint64_t origImp, uint64_t patchedImp)
{
    ds_journal_record(@"m", method, origImp, patchedImp, 8, 0, 0);
}

bool SamaeTerminusTweakUndoPending(SamaeTerminusTweak tweak)
{
    if (tweak < 0 || tweak >= SamaeTerminusTweakCount) return false;
    @synchronized (kSamaeTerminusJournalKey) {
        NSMutableDictionary *journal = ds_journal_load();
        if (!journal) return false;
        int pid = [journal[@"pid"] intValue];
        int current = remote_call_current_pid();
        // Without a session: a SpringBoard that has exited (respring) or a
        // previous boot means its patches are gone.
        bool alive = [journal[@"boot"] unsignedLongLongValue] == ds_boot_time() && pid > 0 &&
                     (current > 0 ? current == pid : !(kill(pid, 0) != 0 && errno == ESRCH));
        if (!alive) {
            [NSUserDefaults.standardUserDefaults removeObjectForKey:kSamaeTerminusJournalKey];
            return false;
        }
        return [journal[@"tweaks"][kSamaeTerminusTweakNames[tweak]] count] > 0;
    }
}

static uint64_t ds_try_msg0(uint64_t obj, const char *selName)
{
    if (!r_is_objc_ptr(obj) || !r_responds(obj, selName)) return 0;
    return r_msg2(obj, selName, 0, 0, 0, 0);
}

static uint64_t ds_object_class(uint64_t obj)
{
    if (!r_is_objc_ptr(obj)) return 0;
    uint64_t cls = r_dlsym_call(R_TIMEOUT, "object_getClass", obj, 0, 0, 0, 0, 0, 0, 0);
    if (r_is_objc_ptr(cls)) return cls;
    return ds_try_msg0(obj, "class");
}

// Diagnostics only. Knowing which concrete classes SpringBoard hands back is
// the difference between fixing the iOS 17 path and guessing at it.
static void ds_read_class_name(uint64_t obj, char *out, size_t outLen)
{
    if (!out || outLen == 0) return;
    snprintf(out, outLen, "%s", "<none>");
    if (!r_is_objc_ptr(obj)) return;
    uint64_t cls = r_dlsym_call(R_TIMEOUT, "object_getClass", obj, 0, 0, 0, 0, 0, 0, 0);
    if (!r_is_objc_ptr(cls)) return;
    uint64_t name = r_dlsym_call(R_TIMEOUT, "class_getName", cls, 0, 0, 0, 0, 0, 0, 0);
    if (!name) return;
    uint64_t heap = r_dlsym_call(R_TIMEOUT, "strdup", name, 0, 0, 0, 0, 0, 0, 0);
    if (!heap) return;
    if (!remote_read_string(heap, out, outLen))
        snprintf(out, outLen, "%s", "<none>");
    r_free(heap);
}

static void ds_log_target(const char *label, uint64_t obj)
{
    char cls[96];
    ds_read_class_name(obj, cls, sizeof(cls));
    printf("[DST:APPLIB]   %-24s obj=0x%llx class=%s\n", label, obj, cls);
}

typedef struct {
    uint64_t cls;
    int pid;
    uint64_t generation;
    char name[64];
    uint64_t offset;
} DSIvarCacheEntry;

typedef struct {
    int pid;
    uint64_t generation;
    char name[64];
    uint64_t targetName;
} DSIvarNameCacheEntry;

static DSIvarCacheEntry gDSIvarCache[96];
static int gDSIvarCacheNext = 0;
static DSIvarNameCacheEntry gDSIvarNameCache[64];
static int gDSIvarNameCacheNext = 0;

// Keep one target-side string per ivar name instead of malloc/free + remote
// string-write on every poke. The entry is scoped to the target process
// generation so a respring cannot reuse a stale pointer.
static uint64_t ds_ivar_name_ptr(const char *name)
{
    if (!name) return 0;
    size_t len = strlen(name);
    if (len >= sizeof(gDSIvarNameCache[0].name)) return 0;
    int pid = remote_call_current_pid();
    uint64_t gen = remote_call_current_process_generation();
    for (int i = 0; i < 64; i++) {
        if (gDSIvarNameCache[i].targetName &&
            gDSIvarNameCache[i].pid == pid &&
            gDSIvarNameCache[i].generation == gen &&
            strcmp(gDSIvarNameCache[i].name, name) == 0) {
            return gDSIvarNameCache[i].targetName;
        }
    }
    uint64_t ptr = r_alloc_str(name);
    if (!ptr) return 0;
    DSIvarNameCacheEntry *e = &gDSIvarNameCache[gDSIvarNameCacheNext];
    gDSIvarNameCacheNext = (gDSIvarNameCacheNext + 1) % 64;
    e->pid = pid;
    e->generation = gen;
    memcpy(e->name, name, len + 1);
    e->targetName = ptr;
    return ptr;
}

static uint64_t ds_resolve_ivar_target(uint64_t obj, uint64_t cls, const char *name)
{
    if (!r_is_objc_ptr(obj) || !r_is_objc_ptr(cls) || !name) return 0;

    int pid = remote_call_current_pid();
    uint64_t gen = remote_call_current_process_generation();
    size_t len = strlen(name);
    for (int i = 0; i < 96; i++) {
        DSIvarCacheEntry *e = &gDSIvarCache[i];
        if (e->offset && e->cls == cls && e->pid == pid &&
            e->generation == gen && strcmp(e->name, name) == 0) {
            return obj + e->offset;
        }
    }

    uint64_t nameMem = ds_ivar_name_ptr(name);
    if (!nameMem) return 0;
    uint64_t ivar = r_dlsym_call(100, "class_getInstanceVariable",
                                 cls, nameMem, 0, 0, 0, 0, 0, 0);
    if (!ivar) {
        printf("[DST]   %s: ivar not found\n", name);
        return 0;
    }

    uint64_t offset = r_dlsym_call(100, "ivar_getOffset",
                                   ivar, 0, 0, 0, 0, 0, 0, 0);
    if (!offset) {
        printf("[DST]   %s: offset=0\n", name);
        return 0;
    }
    if (len < sizeof(gDSIvarCache[0].name)) {
        DSIvarCacheEntry *e = &gDSIvarCache[gDSIvarCacheNext];
        gDSIvarCacheNext = (gDSIvarCacheNext + 1) % 96;
        e->cls = cls;
        e->pid = pid;
        e->generation = gen;
        memcpy(e->name, name, len + 1);
        e->offset = offset;
    }
    return obj + offset;
}

// No settle sleep after these pokes or the main-thread setters below: an ivar
// write is a plain memory write, and r_msg2_main waits for the setter to
// finish. The fixed 50 ms that used to follow each one was most of the time
// Disable Icon Fly-In, Zero Wake Animation and Zero Backlight Fade took.
static bool ds_poke_pointer_ivar(uint64_t obj, uint64_t cls, const char *name, uint64_t value)
{
    uint64_t target = ds_resolve_ivar_target(obj, cls, name);
    if (!target) return false;
    SamaeTerminusJournalWrite(target, &value, sizeof(value), obj, cls);
    if (!remote_write(target, &value, sizeof(value))) return false;
    uint64_t readback = remote_read64(target);
    printf("[DST]   %-40s @ 0x%llx -> 0x%llx\n", name, target, readback);
    return readback == value;
}

static bool ds_poke_bool_ivar(uint64_t obj, uint64_t cls, const char *name, bool value)
{
    if (!r_is_objc_ptr(obj) || !r_is_objc_ptr(cls) || !name) return false;

    uint64_t nameMem = ds_ivar_name_ptr(name);
    uint64_t ivar = nameMem
        ? r_dlsym_call(100, "class_getInstanceVariable",
                       cls, nameMem, 0, 0, 0, 0, 0, 0)
        : 0;
    if (!ivar) return false;

    // Only write actual Objective-C BOOL/bool ivars. This avoids treating a
    // similarly named object or integer field as a one-byte flag.
    uint64_t types = r_dlsym_call(100, "ivar_getTypeEncoding",
                                  ivar, 0, 0, 0, 0, 0, 0, 0);
    uint64_t typesCopy = types
        ? r_dlsym_call(100, "strdup", types, 0, 0, 0, 0, 0, 0, 0)
        : 0;
    char encoding[8] = {0};
    bool encodingOK = typesCopy &&
        remote_read(typesCopy, encoding, sizeof(encoding) - 1);
    r_free(typesCopy);
    if (!encodingOK ||
        (encoding[0] != 'B' && encoding[0] != 'c' && encoding[0] != 'C')) {
        return false;
    }

    uint64_t offset = r_dlsym_call(100, "ivar_getOffset",
                                   ivar, 0, 0, 0, 0, 0, 0, 0);
    if (!offset) return false;
    uint8_t byte = value ? 1 : 0;
    uint64_t target = obj + offset;
    SamaeTerminusJournalWrite(target, &byte, 1, obj, cls);
    if (!remote_write(target, &byte, sizeof(byte))) return false;
    uint8_t readback = 0xff;
    if (!remote_read(target, &readback, sizeof(readback))) return false;
    printf("[DST:APPLIB]   %s @ 0x%llx -> %u\n",
           name, target, (unsigned)readback);
    return readback == byte;
}

static bool ds_disable_app_library_flags_on_target(uint64_t obj, const char *tag)
{
    if (!r_is_objc_ptr(obj)) return false;

    struct {
        const char *setter;
        const char *getter;
    } properties[] = {
        { "setAppLibraryAllowed:", "isAppLibraryAllowed" },
        { "setAllowsAppLibrary:", "allowsAppLibrary" },
        { "setAppLibraryEnabled:", "isAppLibraryEnabled" },
        { "setLibraryEnabled:", "isLibraryEnabled" },
        { "setShowsAppLibrary:", "showsAppLibrary" },
    };

    bool changed = false;
    for (size_t i = 0; i < sizeof(properties) / sizeof(properties[0]); i++) {
        if (!r_responds(obj, properties[i].setter)) {
            printf("[DST:APPLIB] %s %s absent\n", tag, properties[i].setter);
            continue;
        }
        r_msg2_main(obj, properties[i].setter, 0, 0, 0, 0);
        bool verified = r_last_main_ok();
        bool hasGetter = r_responds(obj, properties[i].getter);
        if (verified && hasGetter) {
            uint64_t value = r_msg2_main(obj, properties[i].getter, 0, 0, 0, 0);
            verified = r_last_main_ok() && value == 0;
        }
        // No getter: a setter whose reply confirms it ran is the best
        // evidence available (as before). Counting it as unverified made App
        // Library report failure on objects where the change did apply.
        printf("[DST:APPLIB] %s via %s verified=%d\n",
               tag, properties[i].setter, verified);
        changed |= verified;
    }

    uint64_t cls = ds_object_class(obj);
    const char *ivars[] = {
        "_canPresentOverscrollLibraryForPageTransition",
        "_appLibraryAllowed",
        "_allowsAppLibrary",
        "_appLibraryEnabled",
        "_libraryEnabled",
        "_showsAppLibrary",
        NULL,
    };
    for (int i = 0; ivars[i]; i++) {
        if (!ds_poke_bool_ivar(obj, cls, ivars[i], false)) {
            printf("[DST:APPLIB] %s ivar %s unresolved\n", tag, ivars[i]);
        } else {
            changed = true;
        }
    }
    return changed;
}

static bool ds_set_trailing_controllers(uint64_t obj, uint64_t value, const char *tag)
{
    if (!r_is_objc_ptr(obj)) return false;

    if (ds_use_applib_a13_fastpath()) {
        uint64_t cls = ds_object_class(obj);
        bool ok = ds_poke_pointer_ivar(obj, cls,
                                       "_trailingCustomViewControllers", value);
        if (ok) {
            printf("[DST:APPLIB] %s via _trailingCustomViewControllers\n", tag);
        }
        return ok;
    }

    const char *setters[] = {
        "setTrailingCustomViewControllers:",
        "_setTrailingCustomViewControllers:",
    };
    for (size_t i = 0; i < sizeof(setters) / sizeof(setters[0]); i++) {
        if (!r_responds(obj, setters[i])) continue;
        r_msg2_main(obj, setters[i], value, 0, 0, 0);
        bool ok = r_last_main_ok();
        printf("[DST:APPLIB] %s via %s confirmed=%d\n", tag, setters[i], ok);
        return ok;
    }

    uint64_t cls = ds_object_class(obj);
    return ds_poke_pointer_ivar(obj, cls, "_trailingCustomViewControllers", value);
}

static bool ds_set_trailing_controller(uint64_t obj, uint64_t value, const char *tag)
{
    if (!r_is_objc_ptr(obj)) return false;

    const char *setters[] = {
        "setTrailingCustomViewController:",
        "_setTrailingCustomViewController:",
    };
    for (size_t i = 0; i < sizeof(setters) / sizeof(setters[0]); i++) {
        if (!r_responds(obj, setters[i])) continue;
        r_msg2_main(obj, setters[i], value, 0, 0, 0);
        bool ok = r_last_main_ok();
        printf("[DST:APPLIB] %s via %s confirmed=%d\n", tag, setters[i], ok);
        return ok;
    }

    // No ivar fallback. Writing _trailingCustomViewController directly skips the
    // setter's teardown, so it cannot remove a page that has already been built
    // -- proven on iOS 17, where the poke "succeeded" on both the root folder
    // controller and its view while the App Library stayed on screen -- and it
    // overwrites a strong reference without releasing it. The manager's real
    // setter above is what does the work; the gate hooks handle iOS 17.
    printf("[DST:APPLIB] %s has no trailing-controller setter; skipped\n", tag);
    return false;
}

static bool ds_clear_overlay_library_controller(uint64_t mgr)
{
    if (!r_is_objc_ptr(mgr)) return false;

    if (r_responds(mgr, "setOverlayLibraryViewController:")) {
        r_msg2_main(mgr, "setOverlayLibraryViewController:", 0, 0, 0, 0);
        bool ok = r_last_main_ok();
        printf("[DST:APPLIB] iconManager via setOverlayLibraryViewController: confirmed=%d\n",
               ok);
        return ok;
    }

    uint64_t cls = ds_object_class(mgr);
    bool ok = ds_poke_pointer_ivar(mgr, cls, "_overlayLibraryViewController", 0);
    if (ok) printf("[DST:APPLIB] iconManager via _overlayLibraryViewController\n");
    return ok;
}

static bool ds_force_object_method_nil(uint64_t obj,
                                       const char *className,
                                       const char *selectorName,
                                       uint64_t argument)
{
    uint64_t cls = r_class(className);
    uint64_t selector = r_sel(selectorName);
    uint64_t NSObject = r_class("NSObject");
    uint64_t falseSelector = r_sel("isProxy");
    if (!r_is_objc_ptr(obj) || !r_is_objc_ptr(cls) || !selector ||
        !r_is_objc_ptr(NSObject) || !falseSelector) return false;

    uint64_t method = r_dlsym_call(
        R_TIMEOUT, "class_getInstanceMethod",
        cls, selector, 0, 0, 0, 0, 0, 0);
    uint64_t falseMethod = r_dlsym_call(
        R_TIMEOUT, "class_getInstanceMethod",
        NSObject, falseSelector, 0, 0, 0, 0, 0, 0);
    uint64_t falseIMP = falseMethod
        ? r_dlsym_call(R_TIMEOUT, "method_getImplementation",
                       falseMethod, 0, 0, 0, 0, 0, 0, 0)
        : 0;
    if (!method || !falseIMP) {
        printf("[DST:APPLIB] hook %s.%s unavailable (method=0x%llx falseIMP=0x%llx)\n",
               className, selectorName, method, falseIMP);
        return false;
    }

    uint64_t oldIMP = r_dlsym_call(
        R_TIMEOUT, "method_setImplementation",
        method, falseIMP, 0, 0, 0, 0, 0, 0);
    uint64_t value = r_msg2_main(obj, selectorName, argument, 0, 0, 0);
    printf("[DST:APPLIB] hooked %s.%s oldIMP=0x%llx value=0x%llx\n",
           className, selectorName, oldIMP, value);
    return oldIMP != 0 && value == 0;
}

// Replace a zero-argument method with -[NSObject isProxy], which returns NO.
// For BOOL getters that reads as NO; for an integer count it reads as 0. Used on
// iOS 17, where the App Library page is not controlled by any writable property
// -- the class dump showed getters with no matching setters -- so the only way
// to switch it off is to change what the getters answer.
static bool ds_force_method_zero(const char *className, const char *selectorName)
{
    uint64_t cls = r_class(className);
    uint64_t selector = r_sel(selectorName);
    uint64_t NSObject = r_class("NSObject");
    uint64_t falseSelector = r_sel("isProxy");
    if (!r_is_objc_ptr(cls) || !selector || !r_is_objc_ptr(NSObject) || !falseSelector) {
        printf("[DST:APPLIB] hook %s.%s: class/selector unavailable\n",
               className, selectorName);
        return false;
    }
    uint64_t method = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod",
                                   cls, selector, 0, 0, 0, 0, 0, 0);
    uint64_t falseMethod = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod",
                                        NSObject, falseSelector, 0, 0, 0, 0, 0, 0);
    uint64_t falseIMP = falseMethod
        ? r_dlsym_call(R_TIMEOUT, "method_getImplementation",
                       falseMethod, 0, 0, 0, 0, 0, 0, 0)
        : 0;
    if (!method || !falseIMP) {
        printf("[DST:APPLIB] hook %s.%s unavailable (method=0x%llx falseIMP=0x%llx)\n",
               className, selectorName, method, falseIMP);
        return false;
    }
    uint64_t oldIMP = r_dlsym_call(R_TIMEOUT, "method_setImplementation",
                                   method, falseIMP, 0, 0, 0, 0, 0, 0);
    printf("[DST:APPLIB] hooked %s.%s oldIMP=0x%llx\n", className, selectorName, oldIMP);
    if (oldIMP) ds_journal_method(method, oldIMP, falseIMP);
    return oldIMP != 0;
}

static bool ds_disable_app_library_singular_path(uint64_t mgr,
                                                 uint64_t rootFC,
                                                 uint64_t rootView)
{
    bool trailingOK = false;

    uint64_t iconController = ds_try_msg0(mgr, "iconController");
    uint64_t iconModel = ds_try_msg0(mgr, "iconModel");
    uint64_t managerConfig = ds_try_msg0(mgr, "configuration");
    bool flagsOK = false;

    // Exact writable iOS 17 property from SBHIconManager.h. Keep this
    // explicit instead of relying on the speculative cross-version list so
    // the log always records its before/after state.
    if (r_responds(mgr, "setCanPresentOverscrollLibraryForPageTransition:") &&
        r_responds(mgr, "canPresentOverscrollLibraryForPageTransition")) {
        uint64_t before = r_msg2_main(
            mgr, "canPresentOverscrollLibraryForPageTransition", 0, 0, 0, 0);
        r_msg2_main(mgr, "setCanPresentOverscrollLibraryForPageTransition:",
                    0, 0, 0, 0);
        uint64_t after = r_msg2_main(
            mgr, "canPresentOverscrollLibraryForPageTransition", 0, 0, 0, 0);
        printf("[DST:APPLIB] iconManager canPresentOverscrollLibrary %llu -> %llu\n",
               before, after);
        flagsOK |= after == 0;
    } else {
        printf("[DST:APPLIB] iconManager overscroll-library property unavailable\n");
    }

    // On iOS 17 none of these five setters exists on any class, and the only
    // ivar that resolves is the manager's _canPresentOverscrollLibraryForPage-
    // Transition, already handled above. Sweeping the other five targets costs
    // ~60 remote round trips to learn nothing, so restrict it to the manager
    // there. Later versions keep the full sweep.
    bool ios17 = ds_ios_major_version() == 17;
    flagsOK |= ds_disable_app_library_flags_on_target(mgr, "iconManager");
    if (!ios17) {
        flagsOK |= ds_disable_app_library_flags_on_target(iconController, "iconController");
        flagsOK |= ds_disable_app_library_flags_on_target(iconModel, "iconModel");
        flagsOK |= ds_disable_app_library_flags_on_target(managerConfig, "iconManager.configuration");
        flagsOK |= ds_disable_app_library_flags_on_target(rootFC, "rootFolderController");
        flagsOK |= ds_disable_app_library_flags_on_target(rootView, "rootFolderView");
    }

    // Exact iOS 17 SBHIconManager state from the 17.5 SpringBoardHome
    // headers. Clear an in-flight/visible library before detaching the
    // trailing controller, then force its overscroll presenter to reconcile.
    if (r_responds(mgr, "setMainDisplayLibraryViewVisible:libraryViewTransitioning:")) {
        r_msg2_main(mgr, "setMainDisplayLibraryViewVisible:libraryViewTransitioning:",
                    0, 0, 0, 0);
        printf("[DST:APPLIB] iconManager main library visible=0 transitioning=0\n");
    } else {
        if (r_responds(mgr, "setMainDisplayLibraryViewVisible:")) {
            r_msg2_main(mgr, "setMainDisplayLibraryViewVisible:", 0, 0, 0, 0);
        }
        if (r_responds(mgr, "setMainDisplayLibraryViewVisibilityTransitioning:")) {
            r_msg2_main(mgr, "setMainDisplayLibraryViewVisibilityTransitioning:",
                        0, 0, 0, 0);
        }
    }

    trailingOK |= ds_set_trailing_controller(mgr, 0, "iconManager");
    (void)ds_clear_overlay_library_controller(mgr);
    trailingOK |= ds_set_trailing_controller(rootFC, 0, "rootFolderController");

    if (r_is_objc_ptr(rootView)) {
        trailingOK |= ds_set_trailing_controller(rootView, 0, "rootFolderView");
    }

    if (r_responds(mgr, "_updateOverscrollModalLibraryForScrollToPresented:")) {
        r_msg2_main(mgr, "_updateOverscrollModalLibraryForScrollToPresented:",
                    0, 0, 0, 0);
        printf("[DST:APPLIB] iconManager reconciled overscroll presenter hidden\n");
    }

    // SBRootFolderController caches its page topology. Clearing the manager's
    // trailing controller alone does not necessarily remove the already
    // constructed trailing page until SBHIconManager performs a forced
    // relayout (both selectors are present in the iOS 17.5 headers).
    if (r_responds(mgr, "setNeedsRelayout:")) {
        r_msg2_main(mgr, "setNeedsRelayout:", 1, 0, 0, 0);
    }
    if (r_responds(mgr, "layoutIconListsWithAnimationType:forceRelayout:")) {
        r_msg2_main(mgr, "layoutIconListsWithAnimationType:forceRelayout:",
                    0, 1, 0, 0);
        printf("[DST:APPLIB] iconManager forced root-page relayout\n");
    } else if (r_responds(mgr, "relayout")) {
        r_msg2_main(mgr, "relayout", 0, 0, 0, 0);
        printf("[DST:APPLIB] iconManager relayout fallback\n");
    }

    printf("[DST:APPLIB] singular flags=%d trailing=%d\n",
           flagsOK, trailingOK);
    return flagsOK && trailingOK;
}

static bool ds_poke_double_ivar(uint64_t obj, uint64_t cls, const char *name, double value)
{
    uint64_t target = ds_resolve_ivar_target(obj, cls, name);
    if (!target) return false;

    union { double d; uint64_t u; } out = { .d = value };
    SamaeTerminusJournalWrite(target, &out.u, sizeof(out.u), obj, cls);
    if (!remote_write(target, &out.u, sizeof(out.u))) return false;

    // remote_read64 is a memory read, not a remote call: r_last_call_ok()
    // would report some earlier call. The value comparison is the check.
    union { uint64_t u; double d; } readback = { .u = remote_read64(target) };
    printf("[DST]   %-40s @ 0x%llx -> %f\n", name, target, readback.d);
    return readback.u == out.u;
}

static void ds_main_set_needs_layout(uint64_t view, const char *tag)
{
    if (!r_is_objc_ptr(view)) return;

    if (r_responds(view, "setNeedsLayout")) {
        uint64_t sel = r_sel("setNeedsLayout");
        r_perform_main(view, sel, 0, false);
        printf("[DST]   %s setNeedsLayout\n", tag);
    }
}

static void ds_refresh_root_folder_after_app_library_change(uint64_t rootFC, uint64_t rootView)
{
    printf("[DST:APPLIB] marking root folder views dirty\n");

    if (ds_use_applib_a13_fastpath()) {
        // One setNeedsLayout on the root folder controller's view. The old path
        // messaged currentIconListView, rootFolderView and the controller view
        // separately, each behind a respondsToSelector: probe; on A13 that was
        // ~54 s. The controller view is the top of the hierarchy and cascades.
        uint64_t view = r_is_objc_ptr(rootFC)
            ? r_msg2(rootFC, "view", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(view)) view = rootView;
        if (r_is_objc_ptr(view)) {
            uint64_t sel = r_sel("setNeedsLayout");
            if (sel) r_perform_main(view, sel, 0, false);
            printf("[DST]   %s setNeedsLayout\n",
                   view == rootView ? "rootFolderView"
                                    : "rootFolderController.view");
        }
        return;
    }

    if (r_is_objc_ptr(rootFC) &&
        r_responds(rootFC, "currentIconListView")) {
        uint64_t currentList = r_msg2(rootFC, "currentIconListView", 0, 0, 0, 0);
        ds_main_set_needs_layout(currentList, "currentIconListView");
    }

    ds_main_set_needs_layout(rootView, "rootFolderView");

    uint64_t fcView = ds_try_msg0(rootFC, "view");
    if (fcView != rootView) {
        ds_main_set_needs_layout(fcView, "rootFolderController.view");
    }
}

bool SamaeTerminusTweakDisableAppLibraryInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakAppLibrary);
    printf("[DST:APPLIB] disabling app library\n");

    bool a13Fast = ds_use_applib_a13_fastpath();

    uint64_t clsIC = r_class("SBIconController");
    uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
    uint64_t mgr = a13Fast ? r_msg2(ctrl, "iconManager", 0, 0, 0, 0)
                           : ds_try_msg0(ctrl, "iconManager");
    uint64_t rootFC = a13Fast ? r_msg2(mgr, "rootFolderController", 0, 0, 0, 0)
                              : ds_try_msg0(mgr, "rootFolderController");
    if (!r_is_objc_ptr(rootFC)) {
        printf("[DST:APPLIB] rootFolderController nil\n");
        return false;
    }

    uint64_t rootView = a13Fast ? r_msg2(rootFC, "rootFolderView", 0, 0, 0, 0)
                                : ds_try_msg0(rootFC, "rootFolderView");
    if (!r_is_objc_ptr(rootView)) {
        printf("[DST:APPLIB] rootFolderView nil\n");
    }

    bool ok = false;
    if (ds_ios_major_version() == 17) {
        printf("[DST:APPLIB] using iOS 17 singular controller path\n");
        ds_log_target("SBIconController", ctrl);
        ds_log_target("iconManager", mgr);
        ds_log_target("iconManager.iconController", ds_try_msg0(mgr, "iconController"));
        ds_log_target("iconManager.iconModel", ds_try_msg0(mgr, "iconModel"));
        ds_log_target("iconManager.configuration", ds_try_msg0(mgr, "configuration"));
        ds_log_target("rootFolderController", rootFC);
        ds_log_target("rootFolderView", rootView);

        // SBIconController is SBHIconManager's delegate on iOS 17. Stop the
        // manager from sourcing library controllers.
        bool librarySourceHookOK = ds_force_object_method_nil(
            ctrl, "SBIconController", "libraryViewControllersForIconManager:", mgr);

        // A class dump of this device's SpringBoard (iOS 17.3.1) settled what
        // the previous approach got wrong. None of setAppLibraryAllowed:,
        // setAllowsAppLibrary:, setAppLibraryEnabled:, setLibraryEnabled: or
        // setShowsAppLibrary: exists anywhere on iOS 17, and neither
        // SBRootFolderController nor SBRootFolderView has a
        // setTrailingCustomViewController: -- the old code fell back to writing
        // the ivar directly, which cannot tear down a page already built.
        //
        // What does exist are getters with no setters, so the way to switch the
        // page off is to change the answers:
        //   SBIconController -isAppLibrarySupported     the master gate
        //   SBIconController -isAppLibraryAllowed       (on the controller, NOT
        //                                                the manager, which is
        //                                                where it was looked for)
        //   SBRootFolderView -_trailingCustomPageCount  the page itself
        //   SBRootFolderView -_trailingCustomViewShouldBeIndicatedInPageControl
        //                                               the page-control dot
        int gateHooks = 0;
        gateHooks += ds_force_method_zero("SBIconController", "isAppLibrarySupported");
        gateHooks += ds_force_method_zero("SBIconController", "isAppLibraryAllowed");
        gateHooks += ds_force_method_zero("SBRootFolderView", "_trailingCustomPageCount");
        gateHooks += ds_force_method_zero("SBRootFolderView",
                                          "_trailingCustomViewShouldBeIndicatedInPageControl");
        printf("[DST:APPLIB] iOS 17 gate hooks installed=%d/4\n", gateHooks);

        ok = ds_disable_app_library_singular_path(mgr, rootFC, rootView);
        ok = ok || gateHooks > 0;

        // The hook is deliberately NOT folded into the result. It is one of
        // three independent things this path attempts, and ANDing it in meant a
        // path that had actually worked still reported failure. Log it instead.
        if (ok || librarySourceHookOK) {
            ds_refresh_root_folder_after_app_library_change(rootFC, rootView);
        }
        printf("[DST:APPLIB] iOS 17 library source hook=%d gates=%d singular=%d\n",
               librarySourceHookOK, gateHooks, ok);
        ok = ok || librarySourceHookOK;
        printf("[DST:APPLIB] result=%d\n", ok);
        return ok;
    }

    uint64_t NSArray = r_class("NSArray");
    uint64_t emptyArr = r_is_objc_ptr(NSArray) ? r_msg2(NSArray, "new", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(emptyArr)) {
        emptyArr = r_is_objc_ptr(NSArray) ? r_msg2(NSArray, "array", 0, 0, 0, 0) : 0;
    }
    if (!r_is_objc_ptr(emptyArr)) {
        printf("[DST:APPLIB] empty NSArray failed\n");
        return false;
    }

    ok = false;
    ok |= ds_set_trailing_controllers(rootFC, emptyArr, "rootFolderController");

    if (r_is_objc_ptr(rootView)) {
        ok |= ds_set_trailing_controllers(rootView, emptyArr, "rootFolderView");
    }

    if (!ok && ds_ios_major_version() != 17) {
        printf("[DST:APPLIB] plural path failed; trying singular controller fallback\n");
        ok = ds_disable_app_library_singular_path(mgr, rootFC, rootView);
    }

    if (ok) ds_refresh_root_folder_after_app_library_change(rootFC, rootView);

    printf("[DST:APPLIB] result=%d\n", ok);
    return ok;
}

bool SamaeTerminusTweakDisableIconFlyInInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakIconFlyIn);
    printf("[DST:FLYIN] disabling icon fly-in animation\n");

    uint64_t cls = r_class("SBCoverSheetPresentationManager");
    uint64_t mgr = 0;
    // iOS 27 no longer implements +sharedInstance on this class; the manager
    // is per window scene and the stock binary exposes these two accessors.
    // Sending the old selector throws an uncaught NSInvalidArgumentException
    // on the target thread and aborts SpringBoard, so guard every send.
    if (r_responds(cls, "sharedInstanceForMainDisplayIfExists")) {
        mgr = r_msg2(cls, "sharedInstanceForMainDisplayIfExists", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(mgr) && r_responds(cls, "sharedInstanceForMainDisplay")) {
        mgr = r_msg2(cls, "sharedInstanceForMainDisplay", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(mgr) && r_responds(cls, "sharedInstance")) {
        mgr = r_msg2(cls, "sharedInstance", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(mgr)) {
        printf("[DST:FLYIN] presentation manager missing\n");
        return false;
    }

    bool ok = false;
    // Stock iOS 27 has a dedicated setter; use it instead of relying on the
    // private animation ivars that are the iOS 17 approach.
    if (r_responds(mgr, "disableIconFlyInAnimation:")) {
        r_msg2(mgr, "disableIconFlyInAnimation:", 1, 0, 0, 0);
        ok = true;
        printf("[DST:FLYIN] via disableIconFlyInAnimation:\n");
    }
    if (!ok) {
        uint64_t mgrCls = ds_object_class(mgr);
        ok = true;
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInTension", 1.0e6);
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInFriction", 1.0e6);
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInInteractiveResponseMin", 0.0001);
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInInteractiveResponseMax", 0.0001);
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInInteractiveDampingRatioMin", 1.0);
        ok &= ds_poke_double_ivar(mgr, mgrCls, "_iconFlyInInteractiveDampingRatioMax", 1.0);
        printf("[DST:FLYIN] via ivar pokes\n");
    }
    // iOS 27 has a dedicated cover-sheet icon fly-in animator. The manager's
    // flag alone does not suppress the animator on 27.0.1, so make its
    // prepare method a no-op as well; this is what actually stops the home
    // screen icons from flying in when the cover sheet is dismissed.
    if (ds_force_method_zero("SBCoverSheetIconFlyInAnimator",
                             "prepareWithVelocity:forFlyIn:")) {
        ok = true;
        printf("[DST:FLYIN] SBCoverSheetIconFlyInAnimator prepare disabled\n");
    }
    printf("[DST:FLYIN] result=%d\n", ok);
    return ok;
}

// iOS 17 has no clear-all on SpringBoard's home screen service: reset the
// flags app by app (only the marked ones: a few hundred apps, so reading is
// cheap and setting is rare). Must run before the getters are forced to NO.
static int ds_dots_reset_apps(void)
{
    uint64_t ctrl = r_msg2(r_class("SBApplicationController"), "sharedInstance", 0, 0, 0, 0);
    uint64_t list = r_is_objc_ptr(ctrl) && r_responds(ctrl, "allApplications")
        ? r_msg2_main_retained(ctrl, "allApplications") : 0;
    if (!r_is_objc_ptr(list)) {
        printf("[DST:DOTS] application list unavailable\n");
        return -1;
    }
    static uint64_t apps[1024];
    int n = r_array_items_of_class(list, r_class("SBApplication"), apps, 1024);
    int reset = 0;
    for (int i = 0; i < n; i++) {
        bool newly = r_msg2(apps[i], "_isNewlyInstalled", 0, 0, 0, 0) & 1;
        bool updated = r_msg2(apps[i], "_isRecentlyUpdated", 0, 0, 0, 0) & 1;
        if (newly) r_msg2_main(apps[i], "_setNewlyInstalled:", 0, 0, 0, 0);
        if (updated) r_msg2_main(apps[i], "_setRecentlyUpdated:", 0, 0, 0, 0);
        if (newly || updated) reset++;
    }
    r_release(list);
    printf("[DST:DOTS] %d app(s), %d with a dot reset\n", n, reset);
    return reset;
}

// Redraws the name-label dot of the icons on every Home Screen page and in
// the dock.
static int ds_dots_refresh_icons(void)
{
    uint64_t ctrl = r_msg2_main(r_class("SBIconController"), "sharedInstance", 0, 0, 0, 0);
    uint64_t mgr = r_is_objc_ptr(ctrl) ? r_msg2_main(ctrl, "iconManager", 0, 0, 0, 0) : 0;
    uint64_t root = r_is_objc_ptr(mgr) ? r_msg2_main(mgr, "rootFolderController", 0, 0, 0, 0) : 0;
    uint64_t rootView = r_is_objc_ptr(root) ? r_msg2_main(root, "rootFolderView", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(rootView)) return 0;
    uint64_t lists[48];
    int nLists = 0;
    uint64_t pages = r_responds_main(rootView, "iconListViews") ? r_msg2_main_retained(rootView, "iconListViews") : 0;
    if (r_is_objc_ptr(pages)) {
        nLists = r_array_items_of_class(pages, r_class("SBIconListView"), lists, 47);
        r_release(pages);
    }
    uint64_t dock = r_responds_main(rootView, "dockListView") ? r_msg2_main(rootView, "dockListView", 0, 0, 0, 0) : 0;
    if (r_is_objc_ptr(dock)) lists[nLists++] = dock;
    uint64_t iconViewCls = r_class("SBIconView");
    static uint64_t icons[128];
    int refreshed = 0;
    for (int l = 0; l < nLists; l++) {
        int n = SamaeTerminusCollectViewsMain(lists[l], iconViewCls, icons, 128);
        for (int i = 0; i < n; i++) {
            if (!r_responds_main(icons[i], "_updateLabelAccessoryView")) continue;
            r_msg2_main(icons[i], "_updateLabelAccessoryView", 0, 0, 0, 0);
            refreshed++;
        }
    }
    return refreshed;
}

// 0 when there is no such dock (iPad, or the iPad Dock tweak).
static uint64_t ds_root_folder_view(void)
{
    uint64_t ctrl = r_msg2_main(r_class("SBIconController"), "sharedInstance", 0, 0, 0, 0);
    uint64_t mgr = r_is_objc_ptr(ctrl) ? r_msg2_main(ctrl, "iconManager", 0, 0, 0, 0) : 0;
    uint64_t root = r_is_objc_ptr(mgr) ? r_msg2_main(mgr, "rootFolderController", 0, 0, 0, 0) : 0;
    uint64_t rootView = r_is_objc_ptr(root) ? r_msg2_main(root, "rootFolderView", 0, 0, 0, 0) : 0;
    return r_is_objc_ptr(rootView) ? rootView : 0;
}

static uint64_t ds_dock_view(void)
{
    uint64_t rootView = ds_root_folder_view();
    uint64_t dock = rootView && r_responds_main(rootView, "dockView")
        ? r_msg2_main(rootView, "dockView", 0, 0, 0, 0) : 0;
    return r_is_objc_ptr(dock) && r_responds_main(dock, "backgroundView") &&
           r_responds_main(dock, "dockListView") ? dock : 0;
}

// Diagnostic: the views from the icons up to the window.
static void ds_log_dock_parents(uint64_t icons, uint64_t glass)
{
    uint64_t view = icons;
    for (int i = 0; i < 6 && r_is_objc_ptr(view); i++) {
        char name[96];
        ds_read_class_name(view, name, sizeof(name));
        printf("[DST:DOCK] icons+%d %s 0x%llx%s\n", i, name, view, view == glass ? " (glass)" : "");
        view = r_msg2_main(view, "superview", 0, 0, 0, 0);
    }
}

static void ds_update_dock_view(uint64_t dock)
{
    // Corner radius, and the light/dark look the icons take from the view.
    if (r_responds_main(dock, "_updateCornerRadii")) r_msg2_main(dock, "_updateCornerRadii", 0, 0, 0, 0);
    if (r_responds_main(dock, "_updateBackgroundUserInterfaceStyle"))
        r_msg2_main(dock, "_updateBackgroundUserInterfaceStyle", 0, 0, 0, 0);
}

// Clearing the glass from its view (_setBackground: with nil) ran without an
// error but left it on screen. So do what -[SBDockView initWithDockListView:
// forSnapshot:] does, minus the glass: a plain UIView in _glassView with the
// icons in it. The dock lays that view out like the one it replaces.
static bool ds_replace_dock_glass_view(uint64_t dock, uint64_t glass, uint64_t icons)
{
    uint64_t name = ds_ivar_name_ptr("_glassView");
    uint64_t ivar = name ? r_dlsym_call(R_TIMEOUT, "class_getInstanceVariable",
                                        ds_object_class(dock), name, 0, 0, 0, 0, 0, 0) : 0;
    uint64_t held = ivar ? r_dlsym_call(R_TIMEOUT, "object_getIvar", dock, ivar, 0, 0, 0, 0, 0, 0) : 0;
    if (!held || held != glass) {
        printf("[DST:DOCK] _glassView 0x%llx, backgroundView 0x%llx\n", held, glass);
        log_user("[DOCK] This iOS version draws the dock in a way Samae doesn't know. Nothing was changed.\n");
        return false;
    }
    uint64_t plain = r_msg2_main(r_class("UIView"), "new", 0, 0, 0, 0);
    if (!r_is_objc_ptr(plain) || !r_last_main_ok()) return false;

    // Before the icons: the glass view is the dock's only other subview.
    r_msg2_main(dock, "addSubview:", plain, 0, 0, 0);
    if (!r_last_main_ok()) return false;
    // Retains the new view and gives up the old one, which its superview still
    // holds until it is removed on the main thread below.
    r_dlsym_call(R_TIMEOUT, "object_setIvarWithStrongDefault", dock, ivar, plain, 0, 0, 0, 0, 0);
    if (r_msg2_main(dock, "backgroundView", 0, 0, 0, 0) != plain) {
        r_msg2_main(plain, "removeFromSuperview", 0, 0, 0, 0);
        printf("[DST:DOCK] could not swap the glass view\n");
        return false;
    }
    r_msg2_main(plain, "addSubview:", icons, 0, 0, 0);
    if (r_msg2_main(icons, "superview", 0, 0, 0, 0) != plain) {
        // The icons are still in the glass view: keep that one.
        r_dlsym_call(R_TIMEOUT, "object_setIvarWithStrongDefault", dock, ivar, glass, 0, 0, 0, 0, 0);
        r_msg2_main(plain, "removeFromSuperview", 0, 0, 0, 0);
        printf("[DST:DOCK] could not move the icons\n");
        return false;
    }
    r_msg2_main(glass, "removeFromSuperview", 0, 0, 0, 0);
    bool ok = r_last_main_ok();
    r_msg2_main(dock, "setNeedsLayout", 0, 0, 0, 0);
    r_msg2_main(dock, "layoutIfNeeded", 0, 0, 0, 0);
    ok = ok && r_last_main_ok();
    ds_update_dock_view(dock);
    ds_log_dock_parents(icons, glass);
    return ok;
}

// iPhone Duo (and iPad): a floating dock instead of SBDockView, one per window
// scene, so one for each of the Duo's screens.
static int ds_floating_docks(uint64_t *docks, int cap)
{
    uint64_t app = r_msg2_main(r_class("UIApplication"), "sharedApplication", 0, 0, 0, 0);
    uint64_t set = r_is_objc_ptr(app) && r_responds_main(app, "connectedScenes")
        ? r_msg2_main_retained(app, "connectedScenes") : 0;
    uint64_t all = set ? r_msg2_main_retained(set, "allObjects") : 0;
    uint64_t scenes[16];
    int n = all ? r_array_items_of_class(all, 0, scenes, 16) : 0, count = 0;
    for (int i = 0; i < n && count < cap; i++) {
        uint64_t ctrl = r_responds_main(scenes[i], "floatingDockController")
            ? r_msg2_main(scenes[i], "floatingDockController", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(ctrl)) continue;
        uint64_t vc = r_responds_main(ctrl, "floatingDockViewController")
            ? r_msg2_main(ctrl, "floatingDockViewController", 0, 0, 0, 0) : ctrl;
        if (!r_is_objc_ptr(vc)) continue;
        uint64_t dock = r_responds_main(vc, "dockView") ? r_msg2_main(vc, "dockView", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(dock) && r_responds_main(vc, "floatingDockView"))
            dock = r_msg2_main(vc, "floatingDockView", 0, 0, 0, 0);
        if (!r_is_objc_ptr(dock) || !r_responds_main(dock, "mainPlatterView") ||
            !r_responds_main(dock, "userIconListView")) continue;
        bool seen = false;
        for (int j = 0; j < count; j++) seen = seen || docks[j] == dock;
        if (!seen) docks[count++] = dock;
    }
    r_release(all);
    r_release(set);
    return count;
}

static bool ds_view_is_inside(uint64_t view, uint64_t ancestor)
{
    for (int i = 0; i < 12 && r_is_objc_ptr(view); i++) {
        if (view == ancestor) return true;
        view = r_msg2_main(view, "superview", 0, 0, 0, 0);
    }
    return false;
}

// Moves every subview, in order. False if one stayed behind.
static bool ds_move_subviews(uint64_t from, uint64_t to)
{
    uint64_t list = r_msg2_main_retained(from, "subviews");
    uint64_t views[32];
    int n = list ? r_array_items_of_class(list, 0, views, 32) : 0;
    for (int i = 0; i < n; i++) r_msg2_main(to, "addSubview:", views[i], 0, 0, 0);
    r_release(list);
    list = r_msg2_main_retained(from, "subviews");
    bool ok = list && r_msg2_main(list, "count", 0, 0, 0, 0) == 0 && r_last_main_ok();
    r_release(list);
    return ok;
}

static bool ds_set_glass_container(uint64_t dock, uint64_t ivar, uint64_t view)
{
    r_dlsym_call(R_TIMEOUT, "object_setIvarWithStrongDefault", dock, ivar, view, 0, 0, 0, 0, 0);
    return r_dlsym_call(R_TIMEOUT, "object_getIvar", dock, ivar, 0, 0, 0, 0, 0, 0) == view;
}

// The views an apply replaced or added stay with the dock, for the undo.
static uint64_t ds_dock_kept(uint64_t dock, const char *key)
{
    return r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject", dock, r_sel(key), 0, 0, 0, 0, 0, 0);
}

static bool ds_dock_keep(uint64_t dock, const char *key, uint64_t view)
{
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", dock, r_sel(key), view, 1 /* RETAIN_NONATOMIC */,
                 0, 0, 0, 0);
    return ds_dock_kept(dock, key) == view;
}

static void ds_layout_floating_dock(uint64_t dock)
{
    if (r_responds_main(dock, "updateMainPlatterMetrics"))
        r_msg2_main(dock, "updateMainPlatterMetrics", 0, 0, 0, 0);
    r_msg2_main(dock, "setNeedsLayout", 0, 0, 0, 0);
    r_msg2_main(dock, "layoutIfNeeded", 0, 0, 0, 0);
}

static bool ds_show_floating_dock_background(uint64_t dock, uint64_t platter, uint64_t ivar)
{
    uint64_t glass = ds_dock_kept(dock, "samaeDockGlass");
    uint64_t host = ds_dock_kept(dock, "samaeDockHost");
    bool ok = true;
    if (r_is_objc_ptr(glass)) {
        uint64_t plain = r_dlsym_call(R_TIMEOUT, "object_getIvar", dock, ivar, 0, 0, 0, 0, 0, 0);
        if (r_is_objc_ptr(plain) && plain != glass) {
            // Its tag is where the glass was among the platter's subviews.
            uint64_t index = r_msg2_main(plain, "tag", 0, 0, 0, 0);
            r_msg2_main(platter, "insertSubview:atIndex:", glass, index, 0, 0);
            ok = ds_move_subviews(plain, glass) && ds_set_glass_container(dock, ivar, glass);
            if (ok) r_msg2_main(plain, "removeFromSuperview", 0, 0, 0, 0);
        }
    }
    if (!ok) return false;              // the icons may still be in the plain view
    r_msg2_main(platter, "setHidden:", 0, 0, 0, 0);
    if (r_is_objc_ptr(host)) r_msg2_main(host, "removeFromSuperview", 0, 0, 0, 0);
    uint64_t shadow = r_ivar_value(platter, "_shadowView");
    if (r_is_objc_ptr(shadow)) r_msg2_main(shadow, "setHidden:", 0, 0, 0, 0);
    if (r_responds_main(platter, "setHasShadow:")) r_msg2_main(platter, "setHasShadow:", 1, 0, 0, 0);
    ok = r_last_main_ok();
    ds_dock_keep(dock, "samaeDockGlass", 0);
    ds_dock_keep(dock, "samaeDockHost", 0);
    ds_layout_floating_dock(dock);
    return ok;
}

// The Duo's outer screen draws glass on the platter itself, too: hide that, and
// keep the icons in a plain view of the same size next to it.
static bool ds_move_dock_off_platter(uint64_t dock, uint64_t platter, uint64_t content,
                                     uint64_t icons)
{
    if (r_is_objc_ptr(ds_dock_kept(dock, "samaeDockHost"))) return true;
    uint64_t parent = r_msg2_main(platter, "superview", 0, 0, 0, 0);
    uint64_t host = r_msg2_main(r_class("UIView"), "new", 0, 0, 0, 0);
    if (!r_is_objc_ptr(parent) || !r_is_objc_ptr(host)) return false;
    bool ok = ds_dock_keep(dock, "samaeDockHost", host);
    r_msg2_main(host, "release", 0, 0, 0, 0);
    if (!ok) return false;
    r_msg2_main(host, "setTranslatesAutoresizingMaskIntoConstraints:", 0, 0, 0, 0);
    r_msg2_main(parent, "insertSubview:aboveSubview:", host, platter, 0, 0);
    static const char *const anchors[] = { "leadingAnchor", "topAnchor", "widthAnchor", "heightAnchor" };
    for (int i = 0; ok && i < 4; i++) {
        uint64_t mine = r_msg2_main(host, anchors[i], 0, 0, 0, 0);
        uint64_t its = r_msg2_main(platter, anchors[i], 0, 0, 0, 0);
        uint64_t same = r_is_objc_ptr(mine) && r_is_objc_ptr(its)
            ? r_msg2_main(mine, "constraintEqualToAnchor:", its, 0, 0, 0) : 0;
        ok = r_is_objc_ptr(same);
        if (ok) r_msg2_main(same, "setActive:", 1, 0, 0, 0);
        ok = ok && r_last_main_ok();
    }
    if (!ok) return false;
    r_msg2_main(host, "addSubview:", content, 0, 0, 0);
    if (!ds_view_is_inside(icons, host)) return false;     // they would go with the platter
    r_msg2_main(platter, "setHidden:", 1, 0, 0, 0);
    return r_last_main_ok();
}

// After dabarry06's fix for the iPhone Duo (issue 180), which works on both of
// its screens. The glass view is kept, so the undo puts the same one back.
static bool ds_set_floating_dock_background_hidden(uint64_t dock, bool hidden)
{
    uint64_t platter = r_msg2_main(dock, "mainPlatterView", 0, 0, 0, 0);
    uint64_t icons = r_msg2_main(dock, "userIconListView", 0, 0, 0, 0);
    uint64_t name = ds_ivar_name_ptr("_glassContainerView");
    uint64_t ivar = name ? r_dlsym_call(R_TIMEOUT, "class_getInstanceVariable",
                                        ds_object_class(dock), name, 0, 0, 0, 0, 0, 0) : 0;
    uint64_t glass = ivar ? r_dlsym_call(R_TIMEOUT, "object_getIvar", dock, ivar, 0, 0, 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(platter) || !r_is_objc_ptr(icons) || !r_is_objc_ptr(glass)) {
        printf("[DST:DOCK] floating 0x%llx: platter 0x%llx icons 0x%llx glass 0x%llx\n", dock, platter, icons, glass);
        log_user("[DOCK] This iOS version draws the dock in a way Samae doesn't know. Nothing was changed.\n");
        return false;
    }
    if (!hidden) {
        bool ok = ds_show_floating_dock_background(dock, platter, ivar);
        printf("[DST:DOCK] floating 0x%llx glass put back=%d\n", dock, ok);
        return ok;
    }
    ds_log_dock_parents(icons, glass);

    if (!r_is_objc_ptr(ds_dock_kept(dock, "samaeDockGlass"))) {
        uint64_t siblings = r_msg2_main_retained(platter, "subviews");
        uint64_t index = siblings ? r_msg2_main(siblings, "indexOfObject:", glass, 0, 0, 0) : UINT64_MAX;
        r_release(siblings);
        struct { double x, y, w, h; } frame = {0};
        uint64_t plain = r_msg2_main(r_class("UIView"), "new", 0, 0, 0, 0);
        if (index > 64 || !r_is_objc_ptr(plain) ||
            !r_msg2_main_struct_ret(glass, "frame", &frame, sizeof(frame), NULL, 0, NULL, 0, NULL, 0, NULL, 0) ||
            !ds_dock_keep(dock, "samaeDockGlass", glass)) {
            if (r_is_objc_ptr(plain)) r_msg2_main(plain, "release", 0, 0, 0, 0);
            printf("[DST:DOCK] floating 0x%llx: glass is not in the platter\n", dock);
            log_user("[DOCK] This iOS version draws the dock in a way Samae doesn't know. Nothing was changed.\n");
            return false;
        }
        r_msg2_main(plain, "setTag:", index, 0, 0, 0);
        r_msg2_main_raw(plain, "setFrame:", &frame, sizeof(frame), NULL, 0, NULL, 0, NULL, 0);
        r_msg2_main(plain, "setAutoresizingMask:", r_msg2_main(glass, "autoresizingMask", 0, 0, 0, 0), 0, 0, 0);
        r_msg2_main(platter, "insertSubview:aboveSubview:", plain, glass, 0, 0);
        bool ok = ds_set_glass_container(dock, ivar, plain) && ds_move_subviews(glass, plain) &&
                  ds_view_is_inside(icons, dock) && !ds_view_is_inside(icons, glass);
        r_msg2_main(plain, "release", 0, 0, 0, 0);
        if (!ok) {
            // Everything back before the plain view goes.
            bool back = ds_move_subviews(plain, glass) && ds_set_glass_container(dock, ivar, glass);
            if (back) {
                r_msg2_main(plain, "removeFromSuperview", 0, 0, 0, 0);
                ds_dock_keep(dock, "samaeDockGlass", 0);
            }
            printf("[DST:DOCK] floating 0x%llx: could not swap the glass view, back=%d\n", dock, back);
            return false;
        }
        r_msg2_main(glass, "removeFromSuperview", 0, 0, 0, 0);
        glass = plain;
    }

    uint64_t shadow = r_ivar_value(platter, "_shadowView");
    if (r_responds_main(platter, "setHasShadow:")) r_msg2_main(platter, "setHasShadow:", 0, 0, 0, 0);
    if (r_is_objc_ptr(shadow)) r_msg2_main(shadow, "setHidden:", 1, 0, 0, 0);

    // SBFloatingDockPlatterView itself draws Liquid Glass on both Duo screens
    // (inner and outer): move the icon container into a plain sibling view
    // pinned to the platter and hide the platter.
    bool ok = ds_move_dock_off_platter(dock, platter, glass, icons);
    if (!ok) ds_show_floating_dock_background(dock, platter, ivar);
    if (ok) ds_layout_floating_dock(dock);
    ds_log_dock_parents(icons, 0);
    printf("[DST:DOCK] floating 0x%llx hidden=%d\n", dock, ok);
    return ok;
}

static bool ds_set_floating_docks_background_hidden(const uint64_t *docks, int count, bool hidden)
{
    // Hook before swapping and calling ds_layout_floating_dock() so layout
    // cannot paint glass back onto the fresh plain view.
    bool kept = true;
    if (hidden)
        kept = ds_force_method_zero("UIView", "sbh_applyDockGlassWithUserInterfaceStyle:") &&
               ds_force_method_zero("UIView", "sbh_applyDockGlassWithGrouping:userInterfaceStyle:");
    bool ok = true;
    for (int i = 0; i < count; i++) ok = ds_set_floating_dock_background_hidden(docks[i], hidden) && ok;
    return ok && kept;
}

static bool ds_set_dock_background_hidden(bool hidden)
{
    uint64_t dock = ds_dock_view();
    if (!dock) {
        uint64_t docks[4];
        int count = ds_floating_docks(docks, 4);
        if (count) return ds_set_floating_docks_background_hidden(docks, count, hidden);
    }
    uint64_t view = dock ? r_msg2_main(dock, "backgroundView", 0, 0, 0, 0) : 0;
    uint64_t icons = dock ? r_msg2_main(dock, "dockListView", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(view) || !r_is_objc_ptr(icons)) {
        log_user("[DOCK] This Home Screen has no dock background to change.\n");
        return false;
    }

    if (!r_responds_main(dock, "_applyGlass")) {
        // Before the glass dock: a view of its own behind the icons.
        r_msg2_main(view, "setHidden:", hidden ? 1 : 0, 0, 0, 0);
        bool now = r_msg2_main(view, "isHidden", 0, 0, 0, 0) & 1;
        bool ok = r_last_main_ok() && now == hidden;
        printf("[DST:DOCK] separate background 0x%llx hidden=%d wanted=%d\n", view, now, hidden);
        return ok;
    }

    // iOS 27: SBDockView adds the icons to the glass view, so hiding it hides
    // them too. Go by the class, not by isDescendantOfView: that answered NO
    // on a 17 Pro Max whose icons did disappear with the view.
    if (!hidden) {
        // The undo has put iOS's own methods back by now. This gives the view
        // the dock has, the plain one below included, its glass.
        // A view that has had a color never draws glass again, even with the
        // color cleared: that one makes way for a new view first.
        bool ok = true;
        if (r_msg2_main(view, "backgroundColor", 0, 0, 0, 0))
            ok = ds_replace_dock_glass_view(dock, view, icons);
        ok = ok && r_last_main_ok();
        r_msg2_main(dock, "_applyGlass", 0, 0, 0, 0);
        ok = ok && r_last_main_ok();
        ds_update_dock_view(dock);
        printf("[DST:DOCK] glass put back=%d\n", ok);
        return ok;
    }
    ds_log_dock_parents(icons, view);
    // iOS sets the glass again when light/dark changes: make that do nothing.
    bool kept = ds_force_method_zero("UIView", "sbh_applyDockGlassWithUserInterfaceStyle:") &&
                ds_force_method_zero("UIView", "sbh_applyDockGlassWithGrouping:userInterfaceStyle:");
#if SAMAETERMINUS_LIQUID_GLASS_AVAILABLE
    // _applyGlass too: with "Dock Without Glass" it paints that view grey.
    kept = kept && ds_force_method_zero("SBDockView", "_applyGlass");
#endif
    bool ok = ds_replace_dock_glass_view(dock, view, icons);
    printf("[DST:DOCK] glass view replaced=%d stays removed=%d\n", ok, kept);
    return ok && kept;
}

static bool ds_color_view(uint64_t view, uint64_t color)
{
    if (!r_is_objc_ptr(view)) return false;
    r_msg2_main(view, "setBackgroundColor:", color, 0, 0, 0);
    return r_last_main_ok();
}

bool SamaeTerminusTweakColorDockInSession(const double *rgba)
{
    uint64_t color = 0;
    if (rgba) {
        color = r_msg2_main_raw(r_class("UIColor"),
                                "colorWithRed:green:blue:alpha:",
                                &rgba[0], sizeof(double),
                                &rgba[1], sizeof(double),
                                &rgba[2], sizeof(double),
                                &rgba[3], sizeof(double));
        if (!r_is_objc_ptr(color)) return false;
    }
    // The plain view that took the glass view's place. The dock rounds it.
    uint64_t dock = ds_dock_view();
    if (dock) {
        bool ok = !rgba || r_responds_main(dock, "_applyGlass");
        ok = ok && ds_color_view(r_msg2_main(dock, "backgroundView", 0, 0, 0, 0), color);
        printf("[DST:DOCK] color=%d result=%d\n", rgba != NULL, ok);
        return ok;
    }
    // iPad Dock and the Duo: the view that took the platter's place.
    uint64_t docks[4];
    int count = ds_floating_docks(docks, 4);
    bool ok = count > 0;
    for (int i = 0; i < count; i++) {
        uint64_t host = ds_dock_kept(docks[i], "samaeDockHost");
        double radius = 0;
        if (rgba && r_responds_main(docks[i], "currentDockContinuousCornerRadius") &&
            r_msg2_main_struct_ret(docks[i], "currentDockContinuousCornerRadius",
                                   &radius, sizeof(radius), NULL, 0, NULL, 0, NULL, 0, NULL, 0) &&
            radius > 0 && radius < 200 &&
            r_responds_main(host, "_setContinuousCornerRadius:"))
            r_msg2_main_raw(host, "_setContinuousCornerRadius:",
                            &radius, sizeof(radius), NULL, 0, NULL, 0, NULL, 0);
        ok = ds_color_view(host, color) && ok;
        printf("[DST:DOCK] floating 0x%llx color=%d radius=%.1f result=%d\n",
               docks[i], rgba != NULL, radius, ok);
    }
    return ok;
}

bool SamaeTerminusTweakHideDockBackgroundInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakDockBackground);
    // Before the change, so an interrupted one can still be undone.
    ds_journal_record(@"x", 1, 0, 0, 0, 0, 0);
    return ds_set_dock_background_hidden(true);
}

// Gives the class its own copy of a method it inherits, so that replacing it
// leaves the other subclasses alone. Harmless when it has one already.
static bool ds_own_method(const char *className, const char *superName, const char *selectorName)
{
    uint64_t cls = r_class(className), super = r_class(superName), selector = r_sel(selectorName);
    if (!r_is_objc_ptr(cls) || !r_is_objc_ptr(super) || !selector) return false;
    uint64_t inherited = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", super, selector, 0, 0, 0, 0, 0, 0);
    if (!inherited) return false;
    uint64_t imp = r_dlsym_call(R_TIMEOUT, "method_getImplementation", inherited, 0, 0, 0, 0, 0, 0, 0);
    uint64_t types = r_dlsym_call(R_TIMEOUT, "method_getTypeEncoding", inherited, 0, 0, 0, 0, 0, 0, 0);
    if (!imp || !types) return false;
    r_dlsym_call(R_TIMEOUT, "class_addMethod", cls, selector, imp, types, 0, 0, 0, 0);
    uint64_t own = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", cls, selector, 0, 0, 0, 0, 0, 0);
    return r_last_call_ok() && own && own != inherited;
}

static uint64_t ds_page_slider(void)
{
    uint64_t rootView = ds_root_folder_view();
    uint64_t accessory = rootView && r_responds_main(rootView, "scrollAccessoryView")
        ? r_msg2_main(rootView, "scrollAccessoryView", 0, 0, 0, 0) : 0;
    return r_is_objc_ptr(accessory) && r_responds_main(accessory, "showsGlassBackground") &&
           r_responds_main(accessory, "setShowsGlassBackground:") &&
           r_responds_main(accessory, "pageControl") &&
           r_responds_main(r_msg2_main(accessory, "pageControl", 0, 0, 0, 0), "actsAsButton")
        ? accessory : 0;
}

// 1 is UIPageControlBackgroundStyleProminent.
static bool ds_page_slider_shown(uint64_t slider)
{
    uint64_t control = r_msg2_main(slider, "pageControl", 0, 0, 0, 0);
    return (r_msg2_main(slider, "showsGlassBackground", 0, 0, 0, 0) & 0xff) != 0 &&
           r_is_objc_ptr(control) && r_msg2_main(control, "backgroundStyle", 0, 0, 0, 0) == 1;
}

// The glass behind the dots. -[SBRootFolderView updatePageControlConfiguration]
// turns it on for the Search button and while the Home Screen is edited, and
// off again after that and when the screen turns. So: on once, and then the
// setter does nothing. Folders have the same view but never call it.
static bool ds_show_page_slider(void)
{
    uint64_t slider = ds_page_slider();
    uint64_t control = slider ? r_msg2_main(slider, "pageControl", 0, 0, 0, 0) : 0;
    if (!slider || !ds_own_method("SBIconListPageControl", "UIPageControl", "setBackgroundStyle:")) {
        log_user("[PAGEDOTS] This iOS version can't keep the empty slider on screen. The dots are hidden.\n");
        return false;
    }
    if (!ds_page_slider_shown(slider)) {
        r_msg2_main(control, "setBackgroundStyle:", 1, 0, 0, 0);
        r_msg2_main(slider, "setShowsGlassBackground:", 1, 0, 0, 0);
    }
    bool shown = ds_page_slider_shown(slider) && r_last_main_ok();
    bool stays = shown && ds_force_method_zero("SBIconListPageControl", "setBackgroundStyle:") &&
                 ds_force_method_zero("SBFolderScrollAccessoryView", "setShowsGlassBackground:");
    printf("[DST:PAGEDOTS] slider shown=%d stays=%d\n", shown, stays);
    return stays;
}

// The setters work again: SpringBoard decides.
static void ds_release_page_slider(void)
{
    uint64_t rootView = ds_root_folder_view(), slider = ds_page_slider();
    uint64_t control = slider ? r_msg2_main(slider, "pageControl", 0, 0, 0, 0) : 0;
    if (!control || !r_responds_main(rootView, "updatePageControlConfiguration")) return;
    r_msg2_main(control, "setBackgroundStyle:",
                r_msg2_main(control, "actsAsButton", 0, 0, 0, 0) & 0xff, 0, 0, 0);
    r_msg2_main(rootView, "updatePageControlConfiguration", 0, 0, 0, 0);
}

// An empty mask: nothing in the view is drawn, but it still gets touches.
// Hiding the view, or alpha 0, also ends the fast swipe along the dots.
static bool ds_set_view_masked(uint64_t view, bool masked)
{
    uint64_t layer = r_msg2_main(view, "layer", 0, 0, 0, 0);
    uint64_t name = r_nsstr_retained("SamaeTerminusHiddenView");
    if (!r_is_objc_ptr(layer) || !name) return false;
    uint64_t mask = r_msg2_main(layer, "mask", 0, 0, 0, 0);
    uint64_t maskName = r_is_objc_ptr(mask) ? r_msg2_main(mask, "name", 0, 0, 0, 0) : 0;
    bool ours = r_is_objc_ptr(maskName) && (r_msg2_main(maskName, "isEqualToString:", name, 0, 0, 0) & 0xff);
    bool ok = true;
    if (mask && !ours) {
        ok = !masked;                       // iOS's own mask: leave it alone
    } else if (masked && !ours) {
        uint64_t empty = r_msg2_main(r_class("CALayer"), "new", 0, 0, 0, 0);
        ok = r_is_objc_ptr(empty);
        if (ok) {
            r_msg2_main(empty, "setName:", name, 0, 0, 0);
            r_msg2_main(layer, "setMask:", empty, 0, 0, 0);
            ok = r_msg2_main(layer, "mask", 0, 0, 0, 0) == empty;
            r_msg2_main(empty, "release", 0, 0, 0, 0);
        }
    } else if (!masked && ours) {
        r_msg2_main(layer, "setMask:", 0, 0, 0, 0);
        ok = r_last_main_ok() && r_msg2_main(layer, "mask", 0, 0, 0, 0) == 0;
    }
    r_msg2_main(name, "release", 0, 0, 0, 0);
    return ok && r_last_main_ok();
}

static bool ds_set_page_dots_hidden(bool hidden)
{
    uint64_t rootView = ds_root_folder_view();
    uint64_t accessory = rootView && r_responds_main(rootView, "scrollAccessoryView")
        ? r_msg2_main(rootView, "scrollAccessoryView", 0, 0, 0, 0) : 0;
    // SpringBoard's own way to the dots inside the page control. Not -[
    // SBRootFolderView setPageControlHidden:], which hides the Search button too.
    uint64_t dots = r_is_objc_ptr(accessory) && r_responds_main(accessory, "_pageIndicatorsView")
        ? r_msg2_main(accessory, "_pageIndicatorsView", 0, 0, 0, 0) : 0;
    char name[96] = "";
    if (r_is_objc_ptr(dots)) ds_read_class_name(dots, name, sizeof(name));
    printf("[DST:PAGEDOTS] %s 0x%llx hidden=%d\n", name[0] ? name : "none", dots, hidden);
    if (!strstr(name, "Indicator")) {
        log_user("[PAGEDOTS] This iOS version draws the page dots in a way Samae doesn't know. Nothing was changed.\n");
        return false;
    }
    bool ok = ds_set_view_masked(dots, hidden);
    // An earlier test build hid the view itself.
    r_msg2_main(dots, "setHidden:", 0, 0, 0, 0);
    printf("[DST:PAGEDOTS] masked=%d ok=%d\n", hidden, ok);
    return ok && r_last_main_ok();
}

bool SamaeTerminusTweakHidePageDotsInSession(bool showSlider)
{
    // The option was changed, or SpringBoard has made a new Home Screen while
    // the setters do nothing: start again from SpringBoard's own state.
    if (SamaeTerminusTweakUndoPending(SamaeTerminusTweakPageDots)) {
        uint64_t slider = ds_page_slider();
        bool redo = slider && (showSlider ? !ds_page_slider_shown(slider)
                                          : (r_msg2_main(slider, "showsGlassBackground", 0, 0, 0, 0) & 0xff) != 0);
        if (redo && !SamaeTerminusTweakUndoInSession(SamaeTerminusTweakPageDots)) return false;
    }
    SamaeTerminusJournalBegin(SamaeTerminusTweakPageDots);
    // Before the change, so an interrupted one can still be undone.
    ds_journal_record(@"x", 1, 0, 0, 0, 0, 0);
    if (!ds_set_page_dots_hidden(true)) return false;
    return !showSlider || ds_show_page_slider();
}

static bool g_ds_today_moved_pages = false;

bool SamaeTerminusTweakTodayViewMovedPages(void)
{
    bool moved = g_ds_today_moved_pages;
    g_ds_today_moved_pages = false;
    return moved;
}

// -[SBRootFolderController setLeadingCustomViewPageHidden:] removes the page,
// goes to the first icon page if the Today View is open, and lays out the pages
// and their dots again.
static bool ds_set_today_view_hidden(bool hidden)
{
    uint64_t ctrl = r_msg2_main(r_class("SBIconController"), "sharedInstance", 0, 0, 0, 0);
    uint64_t mgr = r_is_objc_ptr(ctrl) ? r_msg2_main(ctrl, "iconManager", 0, 0, 0, 0) : 0;
    uint64_t root = r_is_objc_ptr(mgr) ? r_msg2_main(mgr, "rootFolderController", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(root) || !r_responds_main(root, "setLeadingCustomViewPageHidden:") ||
        !r_responds_main(root, "isLeadingCustomViewPageHidden") ||
        !r_responds_main(root, "leadingCustomViewController")) {
        log_user("[TODAY] This iOS version doesn't let Samae remove the Today View page. Nothing was changed.\n");
        return false;
    }
    if (!r_msg2_main(root, "leadingCustomViewController", 0, 0, 0, 0)) {
        if (!r_last_main_ok()) return false;
        if (hidden) log_user("[TODAY] The Today View isn't a page of the Home Screen on this device, so it can't be removed. Nothing was changed.\n");
        return !hidden;
    }
    bool now = (r_msg2_main(root, "isLeadingCustomViewPageHidden", 0, 0, 0, 0) & 0xff) != 0;
    if (!r_last_main_ok()) return false;
    if (now != hidden) {
        g_ds_today_moved_pages = true;
        r_msg2_main(root, "setLeadingCustomViewPageHidden:", hidden, 0, 0, 0);
        now = (r_msg2_main(root, "isLeadingCustomViewPageHidden", 0, 0, 0, 0) & 0xff) != 0;
    }
    printf("[DST:TODAY] hidden=%d wanted=%d\n", now, hidden);
    return r_last_main_ok() && now == hidden;
}

static void ds_update_dot_count(void)
{
    uint64_t rootView = ds_root_folder_view();
    if (rootView && r_responds_main(rootView, "_updatePageControlNumberOfPages"))
        r_msg2_main(rootView, "_updatePageControlNumberOfPages", 0, 0, 0, 0);
}

// The Today View has no dot, so SpringBoard takes it off the page count for the
// dots -- also when its page is hidden and not in that count anymore. Then there
// is a dot too few, and the current one is a page off.
static void ds_fix_dots_without_today_view(void)
{
    if (!ds_force_method_zero("SBRootFolderView",
            "_countOfLeadingCustomViewsThatShouldNotBeIndicatedInPageControl"))
        printf("[DST:TODAY] the page dots can't be corrected on this iOS version\n");
    ds_update_dot_count();
}

bool SamaeTerminusTweakDisableTodayViewInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakTodayView);
    ds_journal_record(@"x", 1, 0, 0, 0, 0, 0);
    if (!ds_set_today_view_hidden(true)) return false;
    ds_fix_dots_without_today_view();
    return true;
}

// iOS brings the search back when you leave an app within 8 seconds of opening
// it from there. SBHomeScreenReturnToSpotlightPolicy compares the time that
// passed with this limit, so below zero it is always too late.
bool SamaeTerminusTweakNoSpotlightReturnInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakSpotlightReturn);
    uint64_t app = r_msg2_main(r_class("UIApplication"), "sharedApplication", 0, 0, 0, 0);
    uint64_t set = r_is_objc_ptr(app) && r_responds_main(app, "connectedScenes")
        ? r_msg2_main_retained(app, "connectedScenes") : 0;
    uint64_t all = set ? r_msg2_main_retained(set, "allObjects") : 0;
    uint64_t scenes[16], seen[16];
    int n = all ? r_array_items_of_class(all, 0, scenes, 16) : 0, homes = 0, found = 0, done = 0;
    // iPhone Duo has a home screen for each of its displays.
    for (int i = 0; i < n; i++) {
        uint64_t ctrl = r_responds_main(scenes[i], "homeScreenController")
            ? r_msg2_main(scenes[i], "homeScreenController", 0, 0, 0, 0) : 0;
        uint64_t home = r_is_objc_ptr(ctrl) && r_responds_main(ctrl, "homeScreenViewController")
            ? r_msg2_main(ctrl, "homeScreenViewController", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(home)) continue;
        homes++;
        // Its getter is a direct method: no selector, so only the ivar reaches it.
        uint64_t policy = r_ivar_value(home, "_returnToSpotlightPolicy");
        bool known = false;
        for (int j = 0; j < found; j++) known = known || seen[j] == policy;
        if (!r_is_objc_ptr(policy) || known) continue;
        seen[found++] = policy;
        if (ds_poke_double_ivar(policy, ds_object_class(policy),
                                "_reactivationWindowDuration", -1.0)) done++;
    }
    bool reached = n > 0 && r_last_main_ok();
    r_release(all);
    r_release(set);
    printf("[DST:SPOTLIGHT] scenes=%d home screens=%d policies=%d changed=%d\n",
           n, homes, found, done);
    if (reached && found == 0)
        log_user("[SPOTLIGHT] This device or iOS version doesn't return to Spotlight in a way Samae can change. Nothing was changed.\n");
    return found > 0 && done == found;
}

bool SamaeTerminusTweakHideNewAppDotsInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakNewAppDots);
    printf("[DST:DOTS] hiding new app dots\n");
    // Existing ones. iOS 18: SpringBoard's own clear (what its home screen
    // service offers other processes), which drops the stored state and
    // refreshes the icons. iOS 17 doesn't have it: reset the apps' flags and
    // redraw the icons ourselves.
    uint64_t app = r_msg2(r_class("UIApplication"), "sharedApplication", 0, 0, 0, 0);
    uint64_t service = r_is_objc_ptr(app) ? r_ivar_value(app, "_homeScreenService") : 0;
    bool cleared = false, perApp = false;
    if (r_is_objc_ptr(service) && r_responds(service, "clearNewlyInstalledAndRecentlyUpdatedAppIndicators")) {
        r_msg2_main(service, "clearNewlyInstalledAndRecentlyUpdatedAppIndicators", 0, 0, 0, 0);
        cleared = r_last_main_ok();
    } else {
        perApp = true;
        cleared = ds_dots_reset_apps() >= 0;
    }

    // Future ones: the apps' own answer is "not new" until the next respring.
    bool newly = ds_force_method_zero("SBApplication", "_isNewlyInstalled");
    bool updated = ds_force_method_zero("SBApplication", "_isRecentlyUpdated");
    int refreshed = perApp ? ds_dots_refresh_icons() : 0;
    printf("[DST:DOTS] existing cleared=%d (%s), icons redrawn=%d, hooks newlyInstalled=%d recentlyUpdated=%d\n",
           cleared, perApp ? "per app" : "home screen service", refreshed, newly, updated);
    return cleared && newly && updated;
}

// iOS 27 removed +sharedInstance from SBScreenWakeAnimationController; it is
// created per window scene (initWithWindowScene:). SBLockScreenManager exposes
// the main one via -screenWakeAnimationController. Guard both paths so a
// missing selector cannot abort SpringBoard on the target thread.
static uint64_t ds_wake_animation_controller(void)
{
    uint64_t cls = r_class("SBScreenWakeAnimationController");
    if (r_responds(cls, "sharedInstance")) {
        uint64_t ctrl = r_msg2(cls, "sharedInstance", 0, 0, 0, 0);
        if (r_is_objc_ptr(ctrl)) return ctrl;
    }

    uint64_t lsmCls = r_class("SBLockScreenManager");
    uint64_t lsm = 0;
    if (r_responds(lsmCls, "sharedInstance")) {
        lsm = r_msg2(lsmCls, "sharedInstance", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(lsm) && r_responds(lsmCls, "sharedInstanceIfExists")) {
        lsm = r_msg2(lsmCls, "sharedInstanceIfExists", 0, 0, 0, 0);
    }
    if (r_is_objc_ptr(lsm) && r_responds(lsm, "screenWakeAnimationController")) {
        uint64_t ctrl = r_msg2(lsm, "screenWakeAnimationController", 0, 0, 0, 0);
        if (r_is_objc_ptr(ctrl)) return ctrl;
    }
    return 0;
}

bool SamaeTerminusTweakZeroBacklightFadeInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakBacklightFade);
    printf("[DST:BLF] zeroing backlight fade durations\n");

    uint64_t ctrl = ds_wake_animation_controller();
    uint64_t selFetch = r_sel("_animationSettingsForBacklightChangeSource:isWake:");
    if (!r_is_objc_ptr(ctrl) || !selFetch) {
        printf("[DST:BLF] wake animation controller missing\n");
        return false;
    }

    uint64_t seen[16] = {0};
    int seenCount = 0;
    uint64_t settingsCls = 0;
    uint64_t ivarOffset = 0;
    int poked = 0;

    for (int src = 0; src <= 3; src++) {
        for (int isWake = 0; isWake <= 1; isWake++) {
            uint64_t settings = r_msg(ctrl, selFetch, (uint64_t)src, (uint64_t)isWake, 0, 0);
            if (!r_is_objc_ptr(settings)) continue;

            bool dup = false;
            for (int i = 0; i < seenCount; i++) {
                if (seen[i] == settings) { dup = true; break; }
            }
            if (dup) continue;
            if (seenCount < 16) seen[seenCount++] = settings;

            if (!ivarOffset) {
                settingsCls = ds_object_class(settings);
                uint64_t nameMem = r_alloc_str("_backlightFadeDuration");
                uint64_t ivar = nameMem ? r_dlsym_call(100, "class_getInstanceVariable",
                                                       settingsCls, nameMem, 0, 0, 0, 0, 0, 0) : 0;
                r_free(nameMem);
                if (!ivar) {
                    printf("[DST:BLF] _backlightFadeDuration ivar missing\n");
                    return false;
                }
                ivarOffset = r_dlsym_call(100, "ivar_getOffset", ivar, 0, 0, 0, 0, 0, 0, 0);
                if (!ivarOffset) return false;
                printf("[DST:BLF] _backlightFadeDuration offset=0x%llx\n", ivarOffset);
            }

            union { double d; uint64_t u; } zero = { .d = 0.0 };
            uint64_t target = settings + ivarOffset;
            SamaeTerminusJournalWrite(target, &zero.u, sizeof(zero.u), settings, ds_object_class(settings));
            if (remote_write(target, &zero.u, sizeof(zero.u))) {
                printf("[DST:BLF]   settings=0x%llx -> 0\n", settings);
                poked++;
            }
        }
    }

    printf("[DST:BLF] poked=%d seen=%d\n", poked, seenCount);
    return poked > 0;
}

bool SamaeTerminusTweakZeroWakeAnimationInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakWakeAnimation);
    printf("[DST:WAKE] zeroing wake animation\n");

    uint64_t ctrl = ds_wake_animation_controller();
    uint64_t selFetch = r_sel("_animationSettingsForBacklightChangeSource:isWake:");
    if (!r_is_objc_ptr(ctrl) || !selFetch) {
        printf("[DST:WAKE] wake animation controller missing\n");
        return false;
    }

    uint64_t outer = r_msg(ctrl, selFetch, 0, 1, 0, 0);
    if (!r_is_objc_ptr(outer)) {
        printf("[DST:WAKE] outer settings nil\n");
        return false;
    }

    uint64_t outerCls = ds_object_class(outer);
    bool ok = true;
    ok &= ds_poke_double_ivar(outer, outerCls, "_backlightFadeDuration", 0.0);
    ok &= ds_poke_double_ivar(outer, outerCls, "_speedMultiplierForWake", 1000.0);
    ok &= ds_poke_double_ivar(outer, outerCls, "_speedMultiplierForLiftToWake", 1000.0);

    uint64_t target = ds_resolve_ivar_target(outer, outerCls, "_contentWakeSettings");
    uint64_t content = target ? remote_read64(target) : 0;
    if (!r_is_objc_ptr(content)) {
        printf("[DST:WAKE] _contentWakeSettings nil\n");
        return ok;
    }

    uint64_t contentCls = ds_object_class(content);
    ok &= ds_poke_double_ivar(content, contentCls, "_duration", 0.0);
    ok &= ds_poke_double_ivar(content, contentCls, "_speed", 1000.0);
    ok &= ds_poke_double_ivar(content, contentCls, "_delay", 0.0);
    printf("[DST:WAKE] result=%d\n", ok);
    return ok;
}

// outcome codes returned by ds_install_double_tap_on_view so callers can
// summarise per-iteration results without each call printing its own line.
typedef enum { DTLockOutcomeFailed = 0, DTLockOutcomeInstalled, DTLockOutcomeAlreadyInstalled } DTLockOutcome;

typedef struct {
    double x;
    double y;
    double width;
    double height;
} DSTCGRect;

typedef struct { double x, y; } DSTCGPoint;

static bool ds_object_class_name(uint64_t obj, char *out, size_t outLen)
{
    if (!r_is_objc_ptr(obj) || !out || outLen < 2) return false;
    out[0] = '\0';

    uint64_t remoteName = r_dlsym_call(R_TIMEOUT, "object_getClassName",
                                       obj, 0, 0, 0, 0, 0, 0, 0);
    if (!remoteName) return false;
    uint64_t copy = r_dlsym_call(R_TIMEOUT, "strdup",
                                 remoteName, 0, 0, 0, 0, 0, 0, 0);
    if (!copy) return false;
    bool readOK = remote_read_string(copy, out, outLen);
    r_free(copy);
    return readOK && out[0] != '\0';
}

// The iPad's Home Screen rotates, and iOS 27 doesn't reliably resize the tap
// catcher with its page. One that fits a portrait page leaves the right side
// uncovered in landscape. So on iPad it is a square of the page's longer side:
// it covers both, and the page never passes on touches outside itself.
static bool ds_is_ipad(void)
{
    static int ipad = -1;
    if (ipad < 0) {
        char machine[32] = {0};
        size_t size = sizeof(machine) - 1;
        ipad = sysctlbyname("hw.machine", machine, &size, NULL, 0) == 0 &&
               strncmp(machine, "iPad", 4) == 0;
    }
    return ipad == 1;
}

static DSTCGRect ds_catcher_rect(DSTCGRect bounds)
{
    if (ds_is_ipad()) bounds.width = bounds.height = fmax(bounds.width, bounds.height);
    return bounds;
}

static bool ds_set_view_frame_to_bounds(uint64_t view, uint64_t parent)
{
    DSTCGRect bounds = {0};
    if (!r_msg2_main_struct_ret(parent, "bounds", &bounds, sizeof(bounds),
                                NULL, 0, NULL, 0, NULL, 0, NULL, 0)) {
        return false;
    }
    bounds = ds_catcher_rect(bounds);
    r_msg2_main_raw(view, "setFrame:",
                    &bounds, sizeof(bounds),
                    NULL, 0, NULL, 0, NULL, 0);
    // -setFrame: returns void: only the dispatch status says it ran.
    if (!r_last_main_ok()) return false;
    if (bounds.width < 1.0 || bounds.height < 1.0)
        printf("[DST:LOCK] parent 0x%llx has no size yet\n", parent);
    return true;
}

// After a main-thread call whose completion is unknown: is gr attached to
// view? 1 yes, 0 no, -1 can't tell.
static int ds_view_has_recognizer(uint64_t view, uint64_t gr)
{
    uint64_t list = r_msg2_main_retained(view, "gestureRecognizers");
    if (!list) return r_last_main_ok() ? 0 : -1;   // nil array: none attached
    uint64_t has = r_msg2(list, "containsObject:", gr, 0, 0, 0);
    bool ok = r_last_call_ok();
    r_release(list);
    return ok ? (has & 0xff ? 1 : 0) : -1;
}

// Is view a subview of parent? Same convention.
static int ds_view_in_parent(uint64_t view, uint64_t parent)
{
    uint64_t superview = r_msg2_main(view, "superview", 0, 0, 0, 0);
    if (!r_last_main_ok()) return -1;
    return superview == parent ? 1 : 0;
}

// Failed installs below leave their unattached recognizer / catcher alive
// on purpose: releasing it would deallocate a UIKit object, and no release
// path here is sure to do that on SpringBoard's main thread (the cached
// main-thread invocation keeps its own retain of the target until it is
// retargeted from the RemoteCall thread). A rare failure leaks one object.

static DTLockOutcome ds_install_double_tap_on_view(uint64_t view, uint64_t sb, uint64_t selLock, uint64_t assocKey, const char *tag, bool verbose)
{
    if (!r_is_objc_ptr(view) || !r_is_objc_ptr(sb) || !selLock || !assocKey) return DTLockOutcomeFailed;

    uint64_t existing = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                     view, assocKey, 0, 0, 0, 0, 0, 0);
    if (r_is_objc_ptr(existing)) {
        if (verbose) printf("[DST:LOCK] %s already installed\n", tag);
        return DTLockOutcomeAlreadyInstalled;
    }

    uint64_t clsGR = r_class("UITapGestureRecognizer");
    uint64_t gr = r_is_objc_ptr(clsGR) ? r_msg2(clsGR, "alloc", 0, 0, 0, 0) : 0;
    gr = r_is_objc_ptr(gr) ? r_msg2(gr, "initWithTarget:action:", sb, selLock, 0, 0) : 0;
    if (!r_is_objc_ptr(gr)) {
        printf("[DST:LOCK] %s recognizer allocation failed\n", tag);
        return DTLockOutcomeFailed;
    }

    r_msg2(gr, "setNumberOfTapsRequired:", 2, 0, 0, 0);
    if (r_responds(gr, "setCancelsTouchesInView:"))
        r_msg2(gr, "setCancelsTouchesInView:", 0, 0, 0, 0);
    if (r_responds(gr, "setDelaysTouchesBegan:"))
        r_msg2(gr, "setDelaysTouchesBegan:", 0, 0, 0, 0);

    r_msg2_main(view, "addGestureRecognizer:", gr, 0, 0, 0);
    if (!r_last_main_ok()) {
        // It may or may not have run: look before recording anything, so a
        // retry neither misses the install nor adds a second recognizer.
        int attached = ds_view_has_recognizer(view, gr);
        if (attached == 0) {
            printf("[DST:LOCK] %s addGestureRecognizer: did not run\n", tag);
            return DTLockOutcomeFailed;
        }
        if (attached < 0) {
            // Can't tell: leave gr (it may be attached) and record nothing;
            // the next apply looks again.
            printf("[DST:LOCK] %s addGestureRecognizer: outcome unknown\n", tag);
            return DTLockOutcomeFailed;
        }
    }
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 view, assocKey, gr, 1, 0, 0, 0, 0);
    r_release(gr);   // the view and the association hold it now
    if (verbose) printf("[DST:LOCK] installed on %s view=0x%llx\n", tag, view);
    return DTLockOutcomeInstalled;
}

// Install a transparent, backmost hit target. Interactive children remain
// above it, so icon and dock controls do not deliver their touches through
// this recognizer.
static DTLockOutcome ds_install_double_tap_catcher(uint64_t parent,
                                                   uint64_t sb,
                                                   uint64_t selLock,
                                                   uint64_t catcherAssocKey,
                                                   uint64_t gestureAssocKey,
                                                   const char *tag,
                                                   bool verbose)
{
    if (!r_is_objc_ptr(parent) || !catcherAssocKey) return DTLockOutcomeFailed;

    uint64_t existing = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                     parent, catcherAssocKey, 0, 0, 0, 0, 0, 0);
    if (r_is_objc_ptr(existing)) {
        uint64_t superview = r_msg2_main(existing, "superview", 0, 0, 0, 0);
        if (superview != parent) {
            ds_set_view_frame_to_bounds(existing, parent);
            r_msg2_main(parent, "insertSubview:atIndex:", existing, 0, 0, 0);
            if (!r_last_main_ok() && ds_view_in_parent(existing, parent) != 1) {
                printf("[DST:LOCK] %s catcher reattach not confirmed\n", tag);
                return DTLockOutcomeFailed;
            }
            if (verbose) printf("[DST:LOCK] %s catcher reattached\n", tag);
            return DTLockOutcomeInstalled;
        }
        if (verbose) printf("[DST:LOCK] %s catcher already installed\n", tag);
        return DTLockOutcomeAlreadyInstalled;
    }

    uint64_t UIView = r_class("UIView");
    uint64_t catcher = r_is_objc_ptr(UIView) ? r_msg2_main(UIView, "alloc", 0, 0, 0, 0) : 0;
    catcher = r_is_objc_ptr(catcher) ? r_msg2_main(catcher, "init", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(catcher) || !ds_set_view_frame_to_bounds(catcher, parent)) {
        printf("[DST:LOCK] %s catcher allocation/frame failed\n", tag);
        return DTLockOutcomeFailed;
    }

    r_msg2_main(catcher, "setAutoresizingMask:", (1u << 1) | (1u << 4), 0, 0, 0);
    r_msg2_main(catcher, "setUserInteractionEnabled:", 1, 0, 0, 0);
    r_msg2_main(parent, "insertSubview:atIndex:", catcher, 0, 0, 0);
    if (!r_last_main_ok()) {
        int inParent = ds_view_in_parent(catcher, parent);
        if (inParent != 1) {
            printf("[DST:LOCK] %s catcher insert %s\n", tag,
                   inParent == 0 ? "did not run" : "not confirmed");
            if (inParent < 0) r_msg2_main(catcher, "removeFromSuperview", 0, 0, 0, 0);
            return DTLockOutcomeFailed;
        }
    }

    // Without a gesture key the parent's own recognizer gets the taps.
    DTLockOutcome outcome = gestureAssocKey ?
        ds_install_double_tap_on_view(catcher, sb, selLock, gestureAssocKey, tag, verbose) :
        DTLockOutcomeInstalled;
    if (outcome == DTLockOutcomeFailed) {
        r_msg2_main(catcher, "removeFromSuperview", 0, 0, 0, 0);
        return outcome;
    }

    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 parent, catcherAssocKey, catcher, 1, 0, 0, 0, 0);
    r_release(catcher);   // the parent and the association hold it now
    return outcome;
}

static bool ds_install_home_page_catcher(uint64_t list,
                                         uint64_t sb,
                                         uint64_t selLock,
                                         uint64_t catcherAssocKey,
                                         uint64_t gestureAssocKey)
{
    if (!r_is_objc_ptr(list)) return false;
    char cls[96] = {0};
    ds_object_class_name(list, cls, sizeof(cls));
    if (!strstr(cls, "IconListView") || strstr(cls, "Dock")) return false;
    if (r_responds(list, "isDock") &&
        r_msg2(list, "isDock", 0, 0, 0, 0)) return false;

    return ds_install_double_tap_catcher(
        list, sb, selLock, catcherAssocKey, gestureAssocKey,
        cls[0] ? cls : "home page", true) != DTLockOutcomeFailed;
}

static int ds_install_home_page_catchers(uint64_t rootFC,
                                         uint64_t sb,
                                         uint64_t selLock,
                                         uint64_t catcherAssocKey,
                                         uint64_t gestureAssocKey)
{
    if (!r_is_objc_ptr(rootFC)) return 0;
    int installed = 0;

    // Prefer the indexed accessor: visibleIconListViews may contain only the
    // currently displayed page, which would leave every other Home Screen
    // page without an empty-area catcher.
    if (r_responds(rootFC, "iconListViewCount") &&
        r_responds(rootFC, "iconListViewAtIndex:")) {
        uint64_t count = r_msg2_main(rootFC, "iconListViewCount", 0, 0, 0, 0);
        if (count > 32) count = 32;
        for (uint64_t i = 0; i < count; i++) {
            uint64_t list = r_msg2_main(rootFC, "iconListViewAtIndex:", i, 0, 0, 0);
            if (ds_install_home_page_catcher(list, sb, selLock,
                                             catcherAssocKey, gestureAssocKey)) {
                installed++;
            }
        }
        if (installed > 0) return installed;
    }

    const char *arraySelectors[] = { "visibleIconListViews", "iconListViews", NULL };
    for (int s = 0; arraySelectors[s]; s++) {
        if (!r_responds(rootFC, arraySelectors[s])) continue;
        uint64_t lists = r_msg2_main(rootFC, arraySelectors[s], 0, 0, 0, 0);
        uint64_t count = r_is_objc_ptr(lists) ?
            r_msg2_main(lists, "count", 0, 0, 0, 0) : 0;
        if (count > 32) count = 32;
        for (uint64_t i = 0; i < count; i++) {
            uint64_t list = r_msg2_main(lists, "objectAtIndex:", i, 0, 0, 0);
            if (ds_install_home_page_catcher(list, sb, selLock,
                                             catcherAssocKey, gestureAssocKey)) {
                installed++;
            }
        }
        if (installed > 0) return installed;
    }

    const char *currentSelectors[] = {
        "currentIconListView",
        "currentRootIconListView",
        "currentIconList",
        "currentRootIconList",
        NULL,
    };
    for (int s = 0; currentSelectors[s]; s++) {
        if (!r_responds(rootFC, currentSelectors[s])) continue;
        uint64_t list = r_msg2_main(rootFC, currentSelectors[s], 0, 0, 0, 0);
        if (ds_install_home_page_catcher(list, sb, selLock,
                                         catcherAssocKey, gestureAssocKey)) {
            installed++;
            break;
        }
    }
    return installed;
}

static bool ds_class_name_contains(uint64_t obj, const char *needle)
{
    char cls[96] = {0};
    return ds_object_class_name(obj, cls, sizeof(cls)) &&
           strstr(cls, needle) != NULL;
}

static uint64_t ds_cover_sheet_from_controller_array(uint64_t controllers)
{
    uint64_t count = r_is_objc_ptr(controllers) ?
        r_msg2_main(controllers, "count", 0, 0, 0, 0) : 0;
    if (count > 32) count = 32;
    for (uint64_t i = 0; i < count; i++) {
        uint64_t child = r_msg2_main(controllers, "objectAtIndex:", i, 0, 0, 0);
        if (r_is_objc_ptr(child) &&
            ds_class_name_contains(child, "CSCoverSheetViewController")) {
            return child;
        }
    }
    return 0;
}

static uint64_t ds_resolve_cover_sheet_controller(uint64_t root)
{
    uint64_t coverSheet = r_responds(root, "coverSheetViewController") ?
        r_msg2_main(root, "coverSheetViewController", 0, 0, 0, 0) : 0;
    if (r_is_objc_ptr(coverSheet)) return coverSheet;

    coverSheet = r_ivar_value(root, "_coverSheetViewController");
    if (r_is_objc_ptr(coverSheet)) return coverSheet;

    const char *arraySelectors[] = { "childViewControllers", "viewControllers", NULL };
    for (int s = 0; arraySelectors[s]; s++) {
        if (!r_responds(root, arraySelectors[s])) continue;
        uint64_t controllers = r_msg2_main(root, arraySelectors[s], 0, 0, 0, 0);
        coverSheet = ds_cover_sheet_from_controller_array(controllers);
        if (r_is_objc_ptr(coverSheet)) return coverSheet;
    }
    return 0;
}

static uint64_t ds_cover_sheet_main_page_view(uint64_t window)
{
    uint64_t root = r_is_objc_ptr(window) ?
        r_msg2_main(window, "rootViewController", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(root)) return 0;
    char cls[96] = {0};
    ds_object_class_name(root, cls, sizeof(cls));
    printf("[DST:LOCK] cover sheet root=%s 0x%llx\n",
           cls[0] ? cls : "unknown", root);
    if (r_responds(root, "loadViewIfNeeded")) {
        r_msg2_main(root, "loadViewIfNeeded", 0, 0, 0, 0);
    }

    uint64_t coverSheet = ds_resolve_cover_sheet_controller(root);
    // Some releases expose CSCoverSheetViewController directly as the root.
    if (!r_is_objc_ptr(coverSheet) && strstr(cls, "CSCoverSheet")) {
        coverSheet = root;
    }
    if (!r_is_objc_ptr(coverSheet)) return 0;
    if (r_responds(coverSheet, "loadViewIfNeeded")) {
        r_msg2_main(coverSheet, "loadViewIfNeeded", 0, 0, 0, 0);
    }

    uint64_t mainPage = r_responds(coverSheet, "mainPageContentViewController") ?
        r_msg2_main(coverSheet, "mainPageContentViewController", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(mainPage)) {
        mainPage = r_ivar_value(coverSheet, "_mainPageContentViewController");
    }
    if (!r_is_objc_ptr(mainPage)) return 0;
    if (r_responds(mainPage, "loadViewIfNeeded")) {
        r_msg2_main(mainPage, "loadViewIfNeeded", 0, 0, 0, 0);
    }

    char mainCls[96] = {0};
    ds_object_class_name(mainPage, mainCls, sizeof(mainCls));
    printf("[DST:LOCK] lock target=%s 0x%llx\n",
           mainCls[0] ? mainCls : "main page", mainPage);
    return r_msg2_main(mainPage, "view", 0, 0, 0, 0);
}

// The Lock Screen page ignores taps on itself and only passes on those on its
// subviews. On iPad the notification list doesn't fill the page, so a tap in a
// corner never reached the page's recognizer. A clear view behind everything
// else takes those taps; as a subview it hands them to that recognizer. The
// refit below gives it its size.
static uint64_t gDSLockPage = 0;   // set by the install, used by its refit

static bool ds_install_lock_page_filler(uint64_t page, uint64_t catcherAssocKey)
{
    if (!ds_is_ipad() || !r_is_objc_ptr(page)) return true;
    if (ds_install_double_tap_catcher(page, 0, 0, catcherAssocKey, 0,
                                      "lockscreen filler", true) == DTLockOutcomeFailed) return false;
    gDSLockPage = page;
    return true;
}

static bool ds_remove_double_tap_from_view(uint64_t view, uint64_t assocKey, const char *tag)
{
    if (!r_is_objc_ptr(view) || !assocKey) return false;

    uint64_t existing = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                     view, assocKey, 0, 0, 0, 0, 0, 0);
    if (!r_is_objc_ptr(existing)) return false;

    r_msg2_main(view, "removeGestureRecognizer:", existing, 0, 0, 0);
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 view, assocKey, 0, 0, 0, 0, 0, 0);
    printf("[DST:LOCK] removed window-level recognizer from %s view=0x%llx\n",
           tag ? tag : "view", view);
    return true;
}

static void ds_remove_catcher_from_list(uint64_t list, uint64_t catcherAssocKey, uint64_t gestureAssocKey,
                                        int *removed)
{
    if (!r_is_objc_ptr(list)) return;
    uint64_t catcher = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                    list, catcherAssocKey, 0, 0, 0, 0, 0, 0);
    if (!r_is_objc_ptr(catcher)) return;
    (void)ds_remove_double_tap_from_view(catcher, gestureAssocKey, "home page catcher");
    r_msg2_main(catcher, "removeFromSuperview", 0, 0, 0, 0);
    // The association held the last reference besides the superview.
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 list, catcherAssocKey, 0, 1, 0, 0, 0, 0);
    (*removed)++;
}

static void ds_remove_page_catchers(uint64_t catcherAssocKey, uint64_t gestureAssocKey, int *removed)
{
    uint64_t clsIC = r_class("SBIconController");
    uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
    uint64_t rootFC = ds_try_msg0(ds_try_msg0(ctrl, "iconManager"), "rootFolderController");
    if (r_is_objc_ptr(rootFC) &&
        r_responds(rootFC, "iconListViewCount") && r_responds(rootFC, "iconListViewAtIndex:")) {
        uint64_t count = r_msg2_main(rootFC, "iconListViewCount", 0, 0, 0, 0);
        if (count > 32) count = 32;
        for (uint64_t i = 0; i < count; i++) {
            uint64_t list = r_msg2_main(rootFC, "iconListViewAtIndex:", i, 0, 0, 0);
            ds_remove_catcher_from_list(list, catcherAssocKey, gestureAssocKey, removed);
        }
    }
    if (r_is_objc_ptr(rootFC) && r_responds(rootFC, "iconListViews")) {
        uint64_t lists = r_msg2_main_retained(rootFC, "iconListViews");
        uint64_t items[48];
        int n = r_array_items_of_class(lists, 0, items, 48);
        for (int i = 0; i < n; i++) {
            ds_remove_catcher_from_list(items[i], catcherAssocKey, gestureAssocKey, removed);
        }
        if (r_is_objc_ptr(lists)) r_release(lists);
    }
}

// ---- Double tap to lock: one gesture for the whole Home Screen ----
//
// A catcher per page is lost when iOS rebuilds the pages, for example after an
// app was installed. So the gesture goes on the Home Screen's own view, which
// stays until a respring. There it also gets the taps on icons and widgets.
// Apple's long press for editing sits on the same view and has a filter that
// leaves those out: -[SBHomeScreenController gestureRecognizer:shouldReceiveTouch:].
// It only filters the gesture in its _longPressToEditGestureRecognizer. So our
// gesture's delegate is a bare object of that class, never initialized, with
// our gesture in that field and the real icon manager and window scene, the
// only fields the filter needs. It is never released, so it never deallocates.
// Read in SpringBoard of iOS 26.3, 27.0.1 and 27.2.1.
static const char *const kDSHomeTapKey = "SamaeTerminusDoubleTapLockHomeScreen";

static uint64_t ds_home_screen_controller(void)
{
    uint64_t scene = r_main_window_scene();
    if (!r_is_objc_ptr(scene) || !r_responds(scene, "homeScreenController")) return 0;
    uint64_t controller = r_msg2_main(scene, "homeScreenController", 0, 0, 0, 0);
    uint64_t cls = r_class("SBHomeScreenController");
    if (!r_is_objc_ptr(controller) || !r_is_objc_ptr(cls)) return 0;
    return r_msg2(controller, "isKindOfClass:", cls, 0, 0, 0) & 0xff ? controller : 0;
}

static uint64_t ds_home_screen_view(uint64_t controller)
{
    if (!r_is_objc_ptr(controller) || !r_responds(controller, "homeScreenViewController")) return 0;
    uint64_t vc = r_msg2_main(controller, "homeScreenViewController", 0, 0, 0, 0);
    return r_is_objc_ptr(vc) ? r_msg2_main(vc, "view", 0, 0, 0, 0) : 0;
}

// The gesture on the Home Screen's view, or 0.
static uint64_t ds_home_tap(uint64_t *viewOut)
{
    uint64_t view = ds_home_screen_view(ds_home_screen_controller());
    uint64_t key = r_sel(kDSHomeTapKey);
    if (viewOut) *viewOut = view;
    if (!r_is_objc_ptr(view) || !key) return 0;
    uint64_t gr = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject", view, key, 0, 0, 0, 0, 0, 0);
    return r_is_objc_ptr(gr) ? gr : 0;
}

static bool ds_set_object_ivar(uint64_t obj, uint64_t cls, const char *name, uint64_t value)
{
    uint64_t str = r_alloc_str(name);
    uint64_t ivar = str ? r_dlsym_call(R_TIMEOUT, "class_getInstanceVariable", cls, str, 0, 0, 0, 0, 0, 0) : 0;
    if (str) r_free(str);
    if (!ivar) return false;
    r_dlsym_call(R_TIMEOUT, "object_setIvar", obj, ivar, value, 0, 0, 0, 0, 0);
    return r_last_call_ok();
}

static bool ds_install_home_tap(uint64_t sb, uint64_t selLock)
{
    uint64_t view = 0;
    if (ds_home_tap(&view)) {
        printf("[DST:LOCK] Home Screen gesture already installed\n");
        return true;
    }
    uint64_t real = ds_home_screen_controller();
    uint64_t cls = r_class("SBHomeScreenController");
    uint64_t key = r_sel(kDSHomeTapKey);
    if (!r_is_objc_ptr(view) || !real || !key ||
        !r_responds(real, "gestureRecognizer:shouldReceiveTouch:") ||
        !r_responds(real, "iconManager") || !r_responds(real, "windowScene")) {
        printf("[DST:LOCK] Home Screen gesture: not available on this build\n");
        return false;
    }
    uint64_t apple = r_ivar_value(real, "_longPressToEditGestureRecognizer");
    uint64_t iconManager = r_msg2_main(real, "iconManager", 0, 0, 0, 0);
    uint64_t scene = r_msg2_main(real, "windowScene", 0, 0, 0, 0);
    // Apple's own gesture must use this filter on this view.
    if (!r_is_objc_ptr(apple) || !r_is_objc_ptr(iconManager) || !r_is_objc_ptr(scene) ||
        r_msg2_main(apple, "delegate", 0, 0, 0, 0) != real ||
        r_msg2_main(apple, "view", 0, 0, 0, 0) != view) {
        printf("[DST:LOCK] Home Screen gesture: Apple's long press isn't set up as expected\n");
        return false;
    }

    uint64_t clsGR = r_class("UITapGestureRecognizer");
    uint64_t gr = r_is_objc_ptr(clsGR) ? r_msg2(clsGR, "alloc", 0, 0, 0, 0) : 0;
    gr = r_is_objc_ptr(gr) ? r_msg2(gr, "initWithTarget:action:", sb, selLock, 0, 0) : 0;
    uint64_t filter = r_dlsym_call(R_TIMEOUT, "class_createInstance", cls, 0, 0, 0, 0, 0, 0, 0);
    // Read back: without the filter, a double tap on an icon would lock.
    if (!r_is_objc_ptr(gr) || !r_is_objc_ptr(filter) ||
        !ds_set_object_ivar(filter, cls, "_iconManager", iconManager) ||
        !ds_set_object_ivar(filter, cls, "_windowScene", scene) ||
        !ds_set_object_ivar(filter, cls, "_longPressToEditGestureRecognizer", gr) ||
        r_ivar_value(filter, "_longPressToEditGestureRecognizer") != gr ||
        r_msg2_main(filter, "iconManager", 0, 0, 0, 0) != iconManager ||
        r_msg2_main(filter, "windowScene", 0, 0, 0, 0) != scene) {
        printf("[DST:LOCK] Home Screen gesture: filter could not be set up\n");
        return false;
    }

    r_msg2(gr, "setNumberOfTapsRequired:", 2, 0, 0, 0);
    r_msg2(gr, "setCancelsTouchesInView:", 0, 0, 0, 0);
    r_msg2(gr, "setDelaysTouchesEnded:", 0, 0, 0, 0);
    r_msg2(gr, "setDelegate:", filter, 0, 0, 0);
    if (r_msg2(gr, "delegate", 0, 0, 0, 0) != filter) {
        printf("[DST:LOCK] Home Screen gesture: filter not accepted\n");
        return false;
    }
    // Recorded first: if the reply is lost, undo still finds it.
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", view, key, gr, 1, 0, 0, 0, 0);
    if (!r_last_call_ok()) return false;
    r_msg2_main(view, "addGestureRecognizer:", gr, 0, 0, 0);
    if (ds_view_has_recognizer(view, gr) != 1) {
        printf("[DST:LOCK] Home Screen gesture: not attached\n");
        r_msg2_main(view, "removeGestureRecognizer:", gr, 0, 0, 0);
        r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", view, key, 0, 1, 0, 0, 0, 0);
        return false;
    }
    printf("[DST:LOCK] Home Screen gesture installed view=0x%llx filter=0x%llx\n", view, filter);
    return true;
}

static bool ds_remove_home_tap(void)
{
    uint64_t view = 0, gr = ds_home_tap(&view);
    if (!gr) return false;
    r_msg2_main(view, "removeGestureRecognizer:", gr, 0, 0, 0);
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", view, r_sel(kDSHomeTapKey), 0, 1, 0, 0, 0, 0);
    printf("[DST:LOCK] Home Screen gesture removed\n");
    return true;
}

bool SamaeTerminusTweakDoubleTapToLockInSession(void)
{
    SamaeTerminusJournalBegin(SamaeTerminusTweakDoubleTapLock);
    printf("[DST:LOCK] installing double-tap to lock\n");

    uint64_t clsSB = r_class("SpringBoard");
    uint64_t sb = r_is_objc_ptr(clsSB) ? r_msg2(clsSB, "sharedApplication", 0, 0, 0, 0) : 0;
    uint64_t selLock = r_sel("_simulateLockButtonPress");
    uint64_t assocKey = r_sel("SamaeTerminusDoubleTapLockGesture");
    uint64_t catcherAssocKey = r_sel("SamaeTerminusDoubleTapLockCatcher");
    if (!r_is_objc_ptr(sb) || !selLock || !assocKey || !catcherAssocKey) {
        printf("[DST:LOCK] SpringBoard target missing\n");
        return false;
    }

    bool ok = false;
    uint64_t clsIC = r_class("SBIconController");
    uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
    uint64_t mgr = ds_try_msg0(ctrl, "iconManager");
    uint64_t rootFC = ds_try_msg0(mgr, "rootFolderController");
    uint64_t homeView = ds_try_msg0(rootFC, "view");
    if (r_is_objc_ptr(homeView)) {
        // Remove the legacy recognizer attached to the entire root view. It
        // receives taps that bubble up from icons, so an accidental second
        // tap after launching an app could lock the device.
        (void)ds_remove_double_tap_from_view(
            homeView, assocKey, "legacy homescreen root");
    }
    if (ds_install_home_tap(sb, selLock)) {
        ok = true;
        // From an earlier version: both would press the lock button twice.
        int old = 0;
        ds_remove_page_catchers(catcherAssocKey, assocKey, &old);
        if (old) printf("[DST:LOCK] removed %d page catcher(s)\n", old);
    } else {
        int homeCatchers = ds_install_home_page_catchers(
            rootFC, sb, selLock, catcherAssocKey, assocKey);
        ok |= homeCatchers > 0;
        printf("[DST:LOCK] homescreen empty-area catchers=%d\n", homeCatchers);
    }

    // Older builds installed the recognizer on every SpringBoard window.
    // That also covered the passcode window, so a double tap while entering a
    // passcode invoked the lock action again. Remove those broad recognizers
    // before installing on the two intended surfaces only. The same pass finds
    // the cover sheet window. Only -windows itself is read on the main thread;
    // the retained snapshot is walked on the worker thread (1-2 round trips per
    // window instead of two ~23-round-trip main hops).
    uint64_t UIApplication = r_class("UIApplication");
    uint64_t app = r_is_objc_ptr(UIApplication) ?
        r_msg2_main(UIApplication, "sharedApplication", 0, 0, 0, 0) : 0;
    uint64_t windows = r_is_objc_ptr(app) ? r_msg2_main_retained(app, "windows") : 0;
    uint64_t windowList[80];
    int windowCount = r_array_items_of_class(windows, 0, windowList, 80);
    uint64_t coverWindowClass = r_class("SBCoverSheetWindow");
    uint64_t selKind = r_sel("isKindOfClass:");
    uint64_t coverWindow = 0;
    int removed = 0;
    for (int i = 0; i < windowCount; i++) {
        uint64_t window = windowList[i];
        if (ds_remove_double_tap_from_view(window, assocKey, "legacy window")) {
            removed++;
        }
        if (!coverWindow && r_is_objc_ptr(coverWindowClass) &&
            r_msg(window, selKind, coverWindowClass, 0, 0, 0)) {
            coverWindow = window;
            printf("[DST:LOCK] cover sheet window[%d]=0x%llx\n", i, window);
        }
    }

    uint64_t lockView = ds_cover_sheet_main_page_view(coverWindow);
    bool lockScreenInstalled = r_is_objc_ptr(lockView) &&
        ds_install_double_tap_on_view(
            lockView, sb, selLock, assocKey,
            "lockscreen main page", true) != DTLockOutcomeFailed;
    ok |= lockScreenInstalled;
    if (lockScreenInstalled && !ds_install_lock_page_filler(lockView, catcherAssocKey))
        printf("[DST:LOCK] lockscreen filler failed: taps in the corners won't lock\n");
    r_release(windows);
    printf("[DST:LOCK] legacyRemoved=%d lockscreen=%d passcodeExcluded=1\n",
           removed, lockScreenInstalled);
    if (ok) ds_journal_record(@"x", 1, 0, 0, 0, 0, 0);

    printf("[DST:LOCK] result=%d\n", ok);
    return ok;
}

static bool ds_read_rect(uint64_t view, const char *sel, DSTCGRect *out)
{
    return r_msg2_main_struct_ret(view, sel, out, sizeof(*out),
                                  NULL, 0, NULL, 0, NULL, 0, NULL, 0);
}

static bool ds_rect_near(const DSTCGRect *a, const DSTCGRect *b)
{
    return fabs(a->x - b->x) < 1.0 && fabs(a->y - b->y) < 1.0 &&
           fabs(a->width - b->width) < 1.0 && fabs(a->height - b->height) < 1.0;
}

// One attempt to give the catcher the page's size. The read-back decides, not
// the setter's reply.
static bool ds_size_catcher(uint64_t catcher, const DSTCGRect *bounds, bool byCenter, DSTCGRect *now)
{
    if (byCenter) {
        DSTCGRect size = { 0, 0, bounds->width, bounds->height };
        double center[2] = { bounds->x + bounds->width / 2, bounds->y + bounds->height / 2 };
        r_msg2_main_raw(catcher, "setBounds:", &size, sizeof(size),
                        NULL, 0, NULL, 0, NULL, 0);
        r_msg2_main_raw(catcher, "setCenter:", center, sizeof(center),
                        NULL, 0, NULL, 0, NULL, 0);
    } else {
        r_msg2_main_raw(catcher, "setFrame:", bounds, sizeof(*bounds),
                        NULL, 0, NULL, 0, NULL, 0);
    }
    return ds_read_rect(catcher, "frame", now) && ds_rect_near(now, bounds);
}

// iOS 27 usually ignores a new size while Terminus holds SpringBoard's main
// thread. The only one seen to stick came right after its run loop had run
// (log of 2026-12-27 14:23:31), so run it before each attempt. Returns the
// method that worked, or NULL. *start: the first method to try, kept between
// pages so later ones begin with what worked.
static const char *ds_size_catcher_verified(uint64_t catcher, const DSTCGRect *bounds,
                                            int *start, DSTCGRect *now)
{
    static const struct { const char *name; unsigned loopMS; bool byCenter; } methods[] = {
        { "short pause",          250,  false },
        { "short pause, center",  250,  true  },
        { "long pause",           1500, false },
    };
    const int count = (int)(sizeof(methods) / sizeof(methods[0]));
    if (!remote_call_duo_session_active())
        return ds_size_catcher(catcher, bounds, false, now) ? "direct" : NULL;
    for (int n = 0; n < count; n++) {
        int m = (*start + n) % count;
        if (remote_call_duo_session_lost(NULL)) return NULL;
        bool ran = remote_call_run_main_loop(methods[m].loopMS);
        if (ds_size_catcher(catcher, bounds, methods[m].byCenter, now)) {
            *start = m;
            return ran ? methods[m].name : "no pause";
        }
    }
    return NULL;
}

static bool ds_lock_hit(uint64_t view, DSTCGPoint p, uint64_t *hit, char *out, size_t outLen);

// Sizes the Lock Screen filler and logs what a tap in the corner reaches. The
// page has no size while the Lock Screen is away; a filler that follows it
// shrank to 0 points wide (iPad log of 2026-12-29 14:20:56). So it keeps a
// fixed size that covers both orientations.
static bool ds_size_lock_page_filler(uint64_t catcherAssocKey)
{
    uint64_t page = gDSLockPage;
    gDSLockPage = 0;
    if (!r_is_objc_ptr(page)) return true;
    uint64_t filler = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                   page, catcherAssocKey, 0, 0, 0, 0, 0, 0);
    DSTCGRect bounds = {0}, was = {0}, now = {0};
    if (!r_is_objc_ptr(filler) || !ds_read_rect(page, "bounds", &bounds) ||
        !ds_read_rect(filler, "frame", &was) || bounds.width < 1.0 || bounds.height < 1.0) {
        printf("[DST:LOCK] lockscreen filler: size not readable\n");
        return false;
    }
    DSTCGPoint corner = { bounds.x + bounds.width - 40.0, bounds.y + bounds.height - 40.0 };
    bounds = ds_catcher_rect(bounds);
    r_msg2_main(filler, "setAutoresizingMask:", 0, 0, 0, 0);
    int method = 0;
    const char *how = ds_rect_near(&was, &bounds) ? "fine" :
        ds_size_catcher_verified(filler, &bounds, &method, &now);
    uint64_t hit = 0;
    char name[96];
    ds_lock_hit(page, corner, &hit, name, sizeof(name));
    printf("[DST:LOCK] lockscreen filler: was %.0fx%.0f, wanted %.0fx%.0f (%s), corner tap: %s\n",
           was.width, was.height, bounds.width, bounds.height, how ?: "NOT verified",
           hit == filler ? "filler" : name);
    return how != NULL;
}

// Give every Home Screen catcher its page's size again. On iOS 27 they were
// all 0x0 after the layout steps, so no tap could reach them. Run this last.
// Returns true when every catcher found covers its page, the iPad's Lock
// Screen included.
bool SamaeTerminusTweakDoubleTapRefitInSession(void)
{
    uint64_t catcherAssocKey = r_sel("SamaeTerminusDoubleTapLockCatcher");
    bool lockOK = !catcherAssocKey || ds_size_lock_page_filler(catcherAssocKey);
    if (ds_home_tap(NULL)) return lockOK;
    uint64_t clsIC = r_class("SBIconController");
    uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
    uint64_t rootFC = ds_try_msg0(ds_try_msg0(ctrl, "iconManager"), "rootFolderController");
    if (!catcherAssocKey || !r_is_objc_ptr(rootFC) ||
        !r_responds(rootFC, "iconListViewCount") || !r_responds(rootFC, "iconListViewAtIndex:")) {
        printf("[DST:LOCK] refit: Home Screen pages not reachable\n");
        return false;
    }
    uint64_t count = r_msg2_main(rootFC, "iconListViewCount", 0, 0, 0, 0);
    if (!r_last_main_ok()) {
        printf("[DST:LOCK] refit: page count not readable\n");
        return false;
    }
    if (count > 32) count = 32;

    int fine = 0, refitted = 0, failed = 0, method = 0;
    for (uint64_t i = 0; i < count; i++) {
        uint64_t list = r_msg2_main(rootFC, "iconListViewAtIndex:", i, 0, 0, 0);
        if (!r_is_objc_ptr(list)) continue;
        uint64_t catcher = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                        list, catcherAssocKey, 0, 0, 0, 0, 0, 0);
        if (!r_is_objc_ptr(catcher)) continue;

        DSTCGRect bounds = {0}, was = {0}, now = {0};
        if (!ds_read_rect(list, "bounds", &bounds) || !ds_read_rect(catcher, "frame", &was)) {
            printf("[DST:LOCK] refit page[%llu]: size not readable\n", i);
            failed++;
            continue;
        }
        bounds = ds_catcher_rect(bounds);
        if (ds_rect_near(&was, &bounds)) { fine++; continue; }
        const char *how = ds_size_catcher_verified(catcher, &bounds, &method, &now);
        bool ok = how != NULL;
        printf("[DST:LOCK] refit page[%llu]: %.0fx%.0f -> %.0fx%.0f of %.0fx%.0f (%s)\n", i,
               was.width, was.height, now.width, now.height, bounds.width, bounds.height,
               ok ? how : "NOT verified");
        if (ok) refitted++; else failed++;
    }
    printf("[DST:LOCK] refit: fine=%d refitted=%d failed=%d\n", fine, refitted, failed);
    return lockOK && failed == 0 && fine + refitted > 0;
}

// ---- Double tap to lock: read-only check ----


// The view that would get a touch at p (in view's coordinates), named in out.
// False when the call failed; "nothing" is a real answer.
static bool ds_lock_hit(uint64_t view, DSTCGPoint p, uint64_t *hit, char *out, size_t outLen)
{
    uint64_t noEvent = 0;
    *hit = r_msg2_main_raw(view, "hitTest:withEvent:", &p, sizeof(p),
                           &noEvent, sizeof(noEvent), NULL, 0, NULL, 0);
    snprintf(out, outLen, "?");
    if (!r_last_main_ok()) return false;
    if (!*hit) snprintf(out, outLen, "nothing");
    else if (!ds_object_class_name(*hit, out, outLen)) snprintf(out, outLen, "0x%llx", *hit);
    return true;
}

// iPad: logs which view in each SpringBoard window would get a tap in the
// bottom right corner. The Dock and other windows above the Home Screen don't
// show up in a check that starts at the page.
static void ds_lock_check_corner(uint64_t list, uint64_t catcher, const DSTCGRect *bounds)
{
    DSTCGPoint corner = { bounds->x + bounds->width - 40.0, bounds->y + bounds->height - 40.0 };
    uint64_t hit = 0, window = 0;
    char name[96];
    ds_lock_hit(list, corner, &hit, name, sizeof(name));
    printf("[LOCKCHECK]   corner %.0f,%.0f in page: %s\n", corner.x, corner.y,
           hit == catcher ? "catcher" : name);

    uint64_t UIApplication = r_class("UIApplication");
    uint64_t app = r_is_objc_ptr(UIApplication) ?
        r_msg2_main(UIApplication, "sharedApplication", 0, 0, 0, 0) : 0;
    uint64_t windows = r_is_objc_ptr(app) ? r_msg2_main_retained(app, "windows") : 0;
    uint64_t items[40];
    int count = r_array_items_of_class(windows, 0, items, 40);
    for (int i = 0; i < count; i++) {
        window = items[i];
        DSTCGPoint p = {0};
        uint64_t none = 0;
        if (!r_msg2_main_struct_ret(list, "convertPoint:toView:", &p, sizeof(p),
                                    &corner, sizeof(corner), &none, sizeof(none),
                                    NULL, 0, NULL, 0)) break;
        if (!ds_lock_hit(window, p, &hit, name, sizeof(name)) || !hit) continue;
        char cls[96] = {0};
        ds_object_class_name(window, cls, sizeof(cls));
        printf("[LOCKCHECK]   corner in window[%d] %s: %s\n", i, cls[0] ? cls : "?",
               hit == catcher ? "catcher" : name);
    }
    r_release(windows);
}

// Logs, for the current Home Screen page, whether its tap catcher is still
// attached and whether a tap on an empty spot reaches it. Changes nothing. One
// page only: each takes about a second of SpringBoard's main thread, and the
// refit above already verifies the size on all of them.
void SamaeTerminusTweakDoubleTapCheckInSession(const char *when)
{
    uint64_t homeView = 0, homeTap = ds_home_tap(&homeView);
    if (homeTap) {
        uint64_t filter = r_msg2(homeTap, "delegate", 0, 0, 0, 0);
        printf("[LOCKCHECK] %s: Home Screen gesture attached=%d enabled=%d filter=%d\n", when,
               ds_view_has_recognizer(homeView, homeTap),
               (int)(r_msg2(homeTap, "isEnabled", 0, 0, 0, 0) & 0xff),
               r_is_objc_ptr(filter) && r_ivar_value(filter, "_longPressToEditGestureRecognizer") == homeTap);
        return;
    }
    uint64_t assocKey = r_sel("SamaeTerminusDoubleTapLockGesture");
    uint64_t catcherAssocKey = r_sel("SamaeTerminusDoubleTapLockCatcher");
    uint64_t clsIC = r_class("SBIconController");
    uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
    uint64_t rootFC = ds_try_msg0(ds_try_msg0(ctrl, "iconManager"), "rootFolderController");
    if (!assocKey || !catcherAssocKey || !r_is_objc_ptr(rootFC) ||
        !r_responds(rootFC, "iconListViewCount") || !r_responds(rootFC, "iconListViewAtIndex:")) {
        printf("[LOCKCHECK] %s: Home Screen pages not reachable\n", when);
        return;
    }
    uint64_t rootView = r_msg2_main(rootFC, "view", 0, 0, 0, 0);
    uint64_t current = r_responds(rootFC, "currentIconListView")
        ? r_msg2_main(rootFC, "currentIconListView", 0, 0, 0, 0) : 0;
    uint64_t count = r_msg2_main(rootFC, "iconListViewCount", 0, 0, 0, 0);
    if (!r_last_main_ok()) {
        printf("[LOCKCHECK] %s: page count not readable\n", when);
        return;
    }
    if (count > 32) count = 32;
    printf("[LOCKCHECK] %s: %llu page(s)\n", when, count);

    int reachable = 0, covered = 0, broken = 0, unknown = 0;
    for (uint64_t i = 0; i < count; i++) {
        uint64_t list = r_msg2_main(rootFC, "iconListViewAtIndex:", i, 0, 0, 0);
        if (current ? list != current : i > 0) continue;
        if (!r_is_objc_ptr(list)) { unknown++; continue; }
        const char *mark = list == current ? " (current)" : "";
        uint64_t catcher = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                        list, catcherAssocKey, 0, 0, 0, 0, 0, 0);
        if (!r_last_call_ok()) { unknown++; continue; }
        if (!r_is_objc_ptr(catcher)) {
            printf("[LOCKCHECK] page[%llu]%s list=0x%llx NO CATCHER\n", i, mark, list);
            broken++;
            continue;
        }
        int attached = ds_view_in_parent(catcher, list);
        uint64_t gr = r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                                   catcher, assocKey, 0, 0, 0, 0, 0, 0);
        int gesture = r_is_objc_ptr(gr) ? ds_view_has_recognizer(catcher, gr) : 0;
        int enabled = r_is_objc_ptr(gr) ? (int)(r_msg2(gr, "isEnabled", 0, 0, 0, 0) & 0xff) : 0;
        DSTCGRect bounds = {0}, frame = {0};
        bool sized = r_msg2_main_struct_ret(list, "bounds", &bounds, sizeof(bounds),
                                            NULL, 0, NULL, 0, NULL, 0, NULL, 0) &&
                     r_msg2_main_struct_ret(catcher, "frame", &frame, sizeof(frame),
                                            NULL, 0, NULL, 0, NULL, 0, NULL, 0);
        if (!sized) { printf("[LOCKCHECK] page[%llu]%s size not readable\n", i, mark); unknown++; continue; }

        // Below the icons, and in the left margin. A full page or a widget can
        // own the first one, so one spot reaching the catcher is enough.
        DSTCGPoint spots[2] = {
            { bounds.x + bounds.width * 0.5, bounds.y + bounds.height * 0.68 },
            { bounds.x + 6.0,                bounds.y + bounds.height * 0.4 },
        };
        bool hitOK = false, hitRead = true;
        char names[2][96];
        for (int s = 0; s < 2; s++) {
            uint64_t hit = 0;
            hitRead = ds_lock_hit(list, spots[s], &hit, names[s], sizeof(names[s])) && hitRead;
            if (hit == catcher) { hitOK = true; snprintf(names[s], sizeof(names[s]), "catcher"); }
        }
        printf("[LOCKCHECK] page[%llu]%s list=0x%llx attached=%d gesture=%d enabled=%d "
               "frame=%.0f,%.0f %.0fx%.0f of %.0fx%.0f below=%s margin=%s\n",
               i, mark, list, attached, gesture, enabled, frame.x, frame.y, frame.width, frame.height,
               bounds.width, bounds.height, names[0], names[1]);
        if (attached == 0 || gesture == 0 || !enabled) broken++;
        else if (hitOK) reachable++;
        else if (hitRead) covered++;
        else unknown++;

        if (ds_is_ipad()) ds_lock_check_corner(list, catcher, &bounds);

        // The same spots from the top of the Home Screen: shows a view outside
        // the page that takes the tap first.
        if (list != current || !r_is_objc_ptr(rootView)) continue;
        for (int s = 0; s < 2; s++) {
            DSTCGPoint p = {0};
            uint64_t hit = 0;
            char name[96];
            if (!r_msg2_main_struct_ret(list, "convertPoint:toView:", &p, sizeof(p),
                                        &spots[s], sizeof(spots[s]), &rootView, sizeof(rootView),
                                        NULL, 0, NULL, 0)) continue;
            ds_lock_hit(rootView, p, &hit, name, sizeof(name));
            printf("[LOCKCHECK]   from root view at %.0f,%.0f: %s\n", p.x, p.y,
                   hit == catcher ? "catcher" : name);
        }
    }
    printf("[LOCKCHECK] %s: reachable=%d covered=%d broken=%d unknown=%d\n",
           when, reachable, covered, broken, unknown);
}

// Extend Lock Screen Duration.
//
// The lock screen's dim-then-sleep floor is the SpringBoard preference
// `SBMinimumLockscreenIdleTime` (domain com.apple.springboard), read by
// SBIdleTimerGlobalStateMonitor; -[SBIdleTimerDescriptorFactory
// sanitizeDescriptorForLockscreenDefaults:] then floors every lock-screen
// interval with max(interval, minimumLockscreenIdleTime). Setting this
// preference gives an EXACT seconds value (not the coarse idleTimerDuration
// enum buckets) and PERSISTS across respring and reboot.
//
// Because this runs inside SpringBoard via RemoteCall, writing SpringBoard's own
// defaults domain is permitted, so NSUserDefaults here IS com.apple.springboard.
// The monitor reads the preference when it initializes, so this takes effect on
// the next respring (confirmed on device: 30 -> exactly 30s). We do NOT poke the
// monitor ivar (its getter is a block; overwriting it crashes SpringBoard).
bool SamaeTerminusTweakExtendLockscreenDurationInSession(long long seconds)
{
    if (seconds < 1) seconds = 1;
    printf("[DST:LSD] setting SBMinimumLockscreenIdleTime=%llds in com.apple.springboard\n",
           seconds);

    uint64_t NSUserDefaults = r_class("NSUserDefaults");
    uint64_t ud = r_is_objc_ptr(NSUserDefaults)
        ? r_msg2_main(NSUserDefaults, "standardUserDefaults", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(ud)) {
        printf("[DST:LSD] standardUserDefaults unavailable\n");
        return false;
    }

    uint64_t key = r_cfstr("SBMinimumLockscreenIdleTime");
    if (!key) {
        printf("[DST:LSD] key string alloc failed\n");
        return false;
    }

    // -[NSUserDefaults setDouble:forKey:] — signature v@:d@, so the double is a
    // real fp argument; marshal it via the raw (NSInvocation-backed) call.
    double val = (double)seconds;
    r_msg2_main_raw(ud, "setDouble:forKey:", &val, sizeof(val),
                    &key, sizeof(key), NULL, 0, NULL, 0);
    r_msg2_main(ud, "synchronize", 0, 0, 0, 0);

    // Read back for the log (integerValue returns in x0, easy to print).
    uint64_t num = r_msg2_main(ud, "objectForKey:", key, 0, 0, 0);
    long long got = r_is_objc_ptr(num)
        ? (long long)r_msg2_main(num, "integerValue", 0, 0, 0, 0) : -1;
    printf("[DST:LSD] wrote pref; readback=%lld (respring to apply; persists)\n", got);
    return got == seconds;
}

// Read the currently-configured lock-screen floor. Because this runs inside
// SpringBoard, NSUserDefaults here IS com.apple.springboard, so we read back
// exactly what the write side stored. Returns the seconds value, 0 when the key
// is unset (stock timing), or -1 on failure.
long long SamaeTerminusTweakReadLockscreenDurationInSession(void)
{
    uint64_t NSUserDefaults = r_class("NSUserDefaults");
    uint64_t ud = r_is_objc_ptr(NSUserDefaults)
        ? r_msg2_main(NSUserDefaults, "standardUserDefaults", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(ud)) {
        printf("[DST:LSD] standardUserDefaults unavailable\n");
        return -1;
    }

    uint64_t key = r_cfstr("SBMinimumLockscreenIdleTime");
    if (!key) {
        printf("[DST:LSD] key string alloc failed\n");
        return -1;
    }

    uint64_t num = r_msg2_main(ud, "objectForKey:", key, 0, 0, 0);
    if (!r_is_objc_ptr(num)) {
        printf("[DST:LSD] SBMinimumLockscreenIdleTime not set (stock)\n");
        return 0;
    }

    long long got = (long long)r_msg2_main(num, "integerValue", 0, 0, 0, 0);
    printf("[DST:LSD] current SBMinimumLockscreenIdleTime=%lld\n", got);
    return got;
}

bool SamaeTerminusOneShotTweaksApplyInSession(bool disableAppLibrary,
                                       bool disableIconFlyIn,
                                       bool zeroWakeAnimation,
                                       bool zeroBacklightFade,
                                       bool doubleTapToLock)
{
    printf("[DST] apply appLib=%d flyIn=%d wake=%d backlight=%d dblTap=%d\n",
           disableAppLibrary, disableIconFlyIn, zeroWakeAnimation,
           zeroBacklightFade, doubleTapToLock);

    bool any = false;
    bool ok = true;
    if (disableAppLibrary) {
        any = true;
        ok &= SamaeTerminusTweakDisableAppLibraryInSession();
    }
    if (disableIconFlyIn) {
        any = true;
        ok &= SamaeTerminusTweakDisableIconFlyInInSession();
    }
    if (zeroWakeAnimation) {
        any = true;
        ok &= SamaeTerminusTweakZeroWakeAnimationInSession();
    }
    if (zeroBacklightFade) {
        any = true;
        ok &= SamaeTerminusTweakZeroBacklightFadeInSession();
    }
    if (doubleTapToLock) {
        any = true;
        ok &= SamaeTerminusTweakDoubleTapToLockInSession();
    }

    return any ? ok : true;
}

#pragma mark - Undo

// Is obj still an object of class cls? 1 yes, 0 no, -1 could not be read.
static int ds_isa_matches(uint64_t obj, uint64_t cls)
{
    if (!obj || !cls) return 1;
    uint64_t isa = 0;
    if (!remote_read(obj, &isa, sizeof(isa))) return -1;
    return isa == cls ||
           (isa & 0x0000000ffffffff8ULL) == cls ||
           (isa & 0x007ffffffffffff8ULL) == cls;
}

// Another tweak still journaled at the same place keeps it changed.
static bool ds_journal_shared(NSDictionary *journal, NSString *me, NSString *type, NSString *addr)
{
    NSDictionary *tweaks = journal[@"tweaks"];
    for (NSString *name in tweaks) {
        if ([name isEqualToString:me]) continue;
        for (NSDictionary *e in tweaks[name]) {
            if ([e[@"t"] isEqual:type] && [e[@"a"] isEqual:addr]) return true;
        }
    }
    return false;
}

static int ds_remove_double_tap_to_lock(void)
{
    uint64_t gestureAssocKey = r_sel("SamaeTerminusDoubleTapLockGesture");
    uint64_t catcherAssocKey = r_sel("SamaeTerminusDoubleTapLockCatcher");
    if (!gestureAssocKey || !catcherAssocKey) return 0;
    int removed = ds_remove_home_tap() ? 1 : 0;
    ds_remove_page_catchers(catcherAssocKey, gestureAssocKey, &removed);

    uint64_t UIApplication = r_class("UIApplication");
    uint64_t app = r_is_objc_ptr(UIApplication) ?
        r_msg2_main(UIApplication, "sharedApplication", 0, 0, 0, 0) : 0;
    uint64_t windows = r_is_objc_ptr(app) ? r_msg2_main_retained(app, "windows") : 0;
    uint64_t windowList[80];
    int windowCount = r_array_items_of_class(windows, 0, windowList, 80);
    uint64_t coverWindowClass = r_class("SBCoverSheetWindow");
    uint64_t selKind = r_sel("isKindOfClass:");
    for (int i = 0; i < windowCount; i++) {
        if (ds_remove_double_tap_from_view(windowList[i], gestureAssocKey, "legacy window")) removed++;
        if (r_is_objc_ptr(coverWindowClass) && r_msg(windowList[i], selKind, coverWindowClass, 0, 0, 0)) {
            uint64_t lockView = ds_cover_sheet_main_page_view(windowList[i]);
            if (ds_remove_double_tap_from_view(lockView, gestureAssocKey, "lockscreen main page")) removed++;
            ds_remove_catcher_from_list(lockView, catcherAssocKey, gestureAssocKey, &removed);
        }
    }
    if (r_is_objc_ptr(windows)) r_release(windows);
    printf("[DST:UNDO] double-tap to lock: removed %d recognizer(s)\n", removed);
    return removed;
}

bool SamaeTerminusTweakUndoInSession(SamaeTerminusTweak tweak)
{
    if (tweak < 0 || tweak >= SamaeTerminusTweakCount) return false;
    int pid = remote_call_current_pid();
    if (pid <= 0) return false;
    NSString *me = kSamaeTerminusTweakNames[tweak];

    NSMutableDictionary *journal = nil;
    NSArray *entries = nil;
    @synchronized (kSamaeTerminusJournalKey) {
        journal = ds_journal_load();
        if (!ds_journal_is_for(journal, pid)) {
            // Journaled for an earlier SpringBoard: those changes are gone.
            if (journal) [NSUserDefaults.standardUserDefaults removeObjectForKey:kSamaeTerminusJournalKey];
            printf("[DST:UNDO] %s: nothing to put back in this SpringBoard\n", me.UTF8String);
            return true;
        }
        entries = [journal[@"tweaks"][me] copy] ?: @[];
    }

    int restored = 0, kept = 0, changed = 0, lost = 0;
    for (NSDictionary *e in entries.reverseObjectEnumerator) {
        NSString *type = e[@"t"];
        if ([type isEqualToString:@"x"]) continue;
        if (ds_journal_shared(journal, me, type, e[@"a"])) { kept++; continue; }
        uint64_t addr = ds_unhex(e[@"a"]);
        uint64_t orig = ds_unhex(e[@"o"]);
        uint64_t patched = ds_unhex(e[@"p"]);
        if ([type isEqualToString:@"m"]) {
            uint64_t current = r_dlsym_call(R_TIMEOUT, "method_getImplementation",
                                            addr, 0, 0, 0, 0, 0, 0, 0);
            if (!r_last_call_ok()) { lost++; continue; }
            if (current != patched || !orig) { changed++; continue; }
            r_dlsym_call(R_TIMEOUT, "method_setImplementation", addr, orig, 0, 0, 0, 0, 0, 0);
            if (r_last_call_ok()) restored++; else lost++;
            continue;
        }
        int size = [e[@"n"] intValue];
        if (size != 1 && size != 4 && size != 8) continue;
        int same = ds_isa_matches(ds_unhex(e[@"obj"]), ds_unhex(e[@"cls"]));
        if (same < 0) { lost++; continue; }
        if (!same) { changed++; continue; }
        uint64_t current = 0;
        // Something else has written it since: leave its value.
        if (!remote_read(addr, &current, (uint64_t)size)) { lost++; continue; }
        if (current != patched) { changed++; continue; }
        if (remote_write(addr, &orig, (uint64_t)size)) restored++; else lost++;
    }

    if (tweak == SamaeTerminusTweakDoubleTapLock) {
        ds_remove_double_tap_to_lock();
    } else if (tweak == SamaeTerminusTweakDockBackground && entries.count) {
        // Stays in the journal: the next apply, or a respring, clears it.
        if (!ds_set_dock_background_hidden(false)) return false;
    } else if (tweak == SamaeTerminusTweakPageDots && entries.count) {
        if (!ds_set_page_dots_hidden(false)) return false;
        ds_release_page_slider();
    } else if (tweak == SamaeTerminusTweakTodayView && entries.count) {
        if (!ds_set_today_view_hidden(false)) return false;
        ds_update_dot_count();
    } else if (tweak == SamaeTerminusTweakAppLibrary && restored > 0) {
        uint64_t clsIC = r_class("SBIconController");
        uint64_t ctrl = r_is_objc_ptr(clsIC) ? r_msg2(clsIC, "sharedInstance", 0, 0, 0, 0) : 0;
        uint64_t rootFC = ds_try_msg0(ds_try_msg0(ctrl, "iconManager"), "rootFolderController");
        ds_refresh_root_folder_after_app_library_change(rootFC, ds_try_msg0(rootFC, "rootFolderView"));
    }

    // Out of reach: the tweak is still on, and stays in the journal to be tried
    // again. What is back already counts as changed then.
    if (lost > 0) {
        printf("[DST:UNDO] %s: %d change(s) could not be put back (restored=%d)\n", me.UTF8String, lost, restored);
        return false;
    }

    @synchronized (kSamaeTerminusJournalKey) {
        NSMutableDictionary *now = ds_journal_load();
        if (ds_journal_is_for(now, pid)) {
            [now[@"tweaks"] removeObjectForKey:me];
            ds_journal_save(now);
        }
    }
    printf("[DST:UNDO] %s: restored=%d kept-for-other-tweak=%d changed-since=%d\n",
           me.UTF8String, restored, kept, changed);
    return true;
}
