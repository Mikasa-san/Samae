//
//  dock_recents.m
//  Samae
//
//  See dock_recents.h.
//
//  With no code of ours in SpringBoard. The number of recent apps is read once,
//  from SBMedusaDomain's settings, when SpringBoard makes the Dock, and is then
//  kept in four places:
//
//      SBFloatingDockSuggestionsModel          _maxSuggestions
//      SBFloatingDockSuggestionsViewController _numberOfRecents
//      its suggestionsIconListModel            the grid (places for icons)
//      SBRecentDisplayItemsController          _maxDisplayItems
//
//  The order matters. -[SBFloatingDockSuggestionsModel _moveOrAddRecentThenCull:]
//  drops one app at most and asserts when the list is two or more over the
//  maximum, so a maximum below the current list would crash SpringBoard at the
//  next app launch. Going down, the list is shortened first and the maximum
//  follows; going up, the room is made first.
//
//  A longer list that SpringBoard has saved is safe after a respring:
//  _reloadRecentsAndSuggestions takes no more than _maxSuggestions from it.
//
//  The switches are SpringBoard's own preferences (Settings has them on iPad).
//  The Dock observes both.
//
//  Checked against SpringBoard of iOS 27.0.1 (24A446, iPhone).
//

#import "SamaeTerminusDockRecents.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../SamaeTerminusLog.h"
#import "../TaskRop/RemoteCall.h"

#import <Foundation/Foundation.h>
#import <stdio.h>

// What the switches were before us: { "recentsEnabled": BOOL, "appLibraryEnabled": BOOL }.
static NSString * const kDRSwitchesBefore = @"SamaeDockRecentsSwitchesBefore";

enum { DR_MAX_DOCKS = 4, DR_SANE_COUNT = 64, DR_TIMEOUT = 5 };

typedef struct {
    uint64_t view;      // SBFloatingDockSuggestionsViewController
    uint64_t model;     // SBFloatingDockSuggestionsModel
    uint64_t recents;   // SBRecentDisplayItemsController
    uint64_t icons;     // SBIconListModel
} DRDock;

static uint64_t dr_get(uint64_t object, const char *selector)
{
    if (!r_is_objc_ptr(object) || !r_responds(object, selector)) return 0;
    uint64_t value = r_msg2_main(object, selector, 0, 0, 0, 0);
    return r_last_main_ok() && r_is_objc_ptr(value) ? value : 0;
}

static bool dr_dock(uint64_t controller, DRDock *dock)
{
    uint64_t dockView = dr_get(controller, "floatingDockViewController");
    if (!dockView) dockView = dr_get(controller, "viewController");
    dock->view = dr_get(dockView, "suggestionsViewController");
    dock->model = dr_get(dock->view, "suggestionsModel");
    dock->recents = dr_get(dock->model, "recentsController");
    dock->icons = dr_get(dock->view, "suggestionsIconListModel");
    return dock->view && dock->model && dock->recents && dock->icons &&
           r_responds(dock->model, "_reloadRecentsAndSuggestions") &&
           r_responds(dock->model, "maxSuggestions") &&
           r_responds(dock->recents, "recentDisplayItems") &&
           r_responds(dock->recents, "setRecentDisplayItems:") &&
           r_responds(dock->icons, "gridSize") && r_responds(dock->icons, "setGridSize:");
}

// Every window scene has its own Dock. -1 when one is there but isn't as expected.
static int dr_docks(DRDock docks[DR_MAX_DOCKS])
{
    uint64_t application = dr_get(r_class("UIApplication"), "sharedApplication");
    uint64_t set = application ? r_msg2_main_retained(application, "connectedScenes") : 0;
    uint64_t scenes = r_is_objc_ptr(set) ? r_msg2_main_retained(set, "allObjects") : 0;
    uint64_t count = r_is_objc_ptr(scenes) ? r_msg2_main(scenes, "count", 0, 0, 0, 0) : 0;
    int found = 0;
    bool unknown = false;
    for (uint64_t i = 0; i < count && i < 16 && found < DR_MAX_DOCKS; i++) {
        uint64_t controller = dr_get(r_msg2_main(scenes, "objectAtIndex:", i, 0, 0, 0), "floatingDockController");
        if (!controller) continue;
        DRDock dock = { 0 };
        if (!dr_dock(controller, &dock)) { unknown = true; continue; }
        bool known = false;
        for (int j = 0; j < found; j++) known = known || docks[j].model == dock.model;
        if (!known) docks[found++] = dock;
    }
    if (r_is_objc_ptr(scenes)) r_release(scenes);
    if (r_is_objc_ptr(set)) r_release(set);
    return unknown ? -1 : found;
}

// SpringBoard's own number, which our writes don't touch. 0 when unknown.
static long dr_stock_count(void)
{
    uint64_t settings = dr_get(r_class("SBMedusaDomain"), "rootSettings");
    if (!settings || !r_responds(settings, "numberOfRecents")) return 0;
    uint64_t key = r_nsstr_retained("numberOfRecents");
    if (!r_is_objc_ptr(key)) return 0;
    uint64_t number = r_msg2_main(settings, "valueForKey:", key, 0, 0, 0);   // a double
    long count = r_last_main_ok() && r_is_objc_ptr(number)
        ? (long)r_msg2_main(number, "integerValue", 0, 0, 0, 0) : 0;
    r_release(key);
    return count > 0 && count <= DR_SANE_COUNT ? count : 0;
}

static uint64_t dr_ivar_address(uint64_t object, const char *name)
{
    uint64_t cls = r_dlsym_call(DR_TIMEOUT, "object_getClass", object, 0, 0, 0, 0, 0, 0, 0);
    uint64_t string = cls ? r_alloc_str(name) : 0;
    if (!string) return 0;
    uint64_t ivar = r_dlsym_call(DR_TIMEOUT, "class_getInstanceVariable", cls, string, 0, 0, 0, 0, 0, 0);
    r_free(string);
    uint64_t offset = ivar ? r_dlsym_call(DR_TIMEOUT, "ivar_getOffset", ivar, 0, 0, 0, 0, 0, 0, 0) : 0;
    return offset >= 8 && offset < 0x4000 && (offset & 7) == 0 ? object + offset : 0;
}

typedef struct { uint64_t model, view, recents; } DRFields;

static bool dr_fields(const DRDock *dock, DRFields *fields)
{
    fields->model = dr_ivar_address(dock->model, "_maxSuggestions");
    fields->view = dr_ivar_address(dock->view, "_numberOfRecents");
    fields->recents = dr_ivar_address(dock->recents, "_maxDisplayItems");
    if (!fields->model || !fields->view || !fields->recents) return false;
    // Only a field that holds what its getter says is the field we mean.
    uint64_t maximum = r_msg2_main(dock->model, "maxSuggestions", 0, 0, 0, 0);
    return r_last_main_ok() && maximum <= DR_SANE_COUNT && remote_read64(fields->model) == maximum &&
           remote_read64(fields->view) <= DR_SANE_COUNT && remote_read64(fields->recents) <= DR_SANE_COUNT;
}

static bool dr_write(uint64_t address, uint64_t value)
{
    return remote_read64(address) == value ||
           (remote_write64(address, value) && remote_read64(address) == value);
}

static bool dr_reload(const DRDock *dock)
{
    r_msg2_main(dock->model, "_reloadRecentsAndSuggestions", 0, 0, 0, 0);
    return r_last_main_ok();
}

// The list the assertion counts. -1 when it can't be read.
static long dr_listed(const DRDock *dock)
{
    uint64_t list = r_ivar_value(dock->model, "_currentRecentDisplayItemsSortedByRecency");
    if (!r_is_objc_ptr(list)) return -1;
    uint64_t count = r_msg2_main(list, "count", 0, 0, 0, 0);
    return r_last_main_ok() && count <= 1024 ? (long)count : -1;
}

// Keeps the newest apps, which come first.
static bool dr_shorten(const DRDock *dock, uint64_t count)
{
    uint64_t live = r_msg2_main_retained(dock->recents, "recentDisplayItems");
    uint64_t items = r_is_objc_ptr(live) ? r_msg2_main(live, "copy", 0, 0, 0, 0) : 0;
    bool ok = r_last_main_ok() && r_is_objc_ptr(items);
    if (r_is_objc_ptr(live)) r_release(live);
    if (!ok) return false;
    uint64_t have = r_msg2(items, "count", 0, 0, 0, 0);
    ok = r_last_call_ok();
    if (ok && have > count) {
        uint64_t made = r_msg2(r_class("NSOrderedSet"), "alloc", 0, 0, 0, 0);
        // The range is passed as two registers.
        uint64_t newest = r_is_objc_ptr(made)
            ? r_msg2(made, "initWithOrderedSet:range:copyItems:", items, 0, count, 0) : 0;
        ok = r_last_call_ok() && r_is_objc_ptr(newest);
        if (ok) {
            r_msg2_main(dock->recents, "setRecentDisplayItems:", newest, 0, 0, 0);
            ok = r_last_main_ok();
            r_release(newest);
        }
    }
    r_release(items);
    return ok && dr_reload(dock);
}

static bool dr_set_places(const DRDock *dock, uint16_t count)
{
    uint16_t grid[2] = { 0, 0 };   // columns, rows
    if (!r_msg2_main_struct_ret(dock->icons, "gridSize", grid, sizeof(grid), NULL, 0, NULL, 0, NULL, 0, NULL, 0)) return false;
    uint16_t wanted[2] = { count, 1 };
    if (grid[0] == 1 && grid[1] > 1) { wanted[0] = 1; wanted[1] = count; }
    if (grid[0] == wanted[0] && grid[1] == wanted[1]) return true;
    r_msg2_main_raw(dock->icons, "setGridSize:", wanted, sizeof(wanted), NULL, 0, NULL, 0, NULL, 0);
    if (!r_last_main_ok()) return false;
    uint16_t now[2] = { 0, 0 };
    bool read = r_msg2_main_struct_ret(dock->icons, "gridSize", now, sizeof(now), NULL, 0, NULL, 0, NULL, 0, NULL, 0);
    printf("[DOCK-RECENTS] places %ux%u -> %ux%u\n", grid[0], grid[1], now[0], now[1]);
    return read && now[0] == wanted[0] && now[1] == wanted[1];
}

static bool dr_raise(const DRDock *dock, const DRFields *fields, uint64_t count)
{
    return dr_set_places(dock, (uint16_t)count) &&
           dr_write(fields->view, count) &&
           dr_write(fields->model, count) &&
           dr_write(fields->recents, count) &&
           dr_reload(dock);
}

static bool dr_lower(const DRDock *dock, const DRFields *fields, uint64_t count)
{
    if (!dr_write(fields->recents, count) || !dr_shorten(dock, count)) return false;
    long listed = dr_listed(dock);
    if (listed < 0 || listed > (long)count) {
        printf("[DOCK-RECENTS] %ld apps are still listed; the maximum stays\n", listed);
        return false;
    }
    if (!dr_write(fields->model, count)) return false;
    // Again, for an app that was opened in between: with the new maximum in
    // place this takes no more than that.
    if (!dr_reload(dock)) return false;
    return dr_write(fields->view, count) && dr_set_places(dock, (uint16_t)count);
}

static bool dr_set_count(const DRDock *dock, long count)
{
    DRFields fields = { 0 };
    if (!dr_fields(dock, &fields)) {
        printf("[DOCK-RECENTS] the recent apps list is not laid out as expected\n");
        return false;
    }
    uint64_t before = remote_read64(fields.model);
    bool ok = (uint64_t)count < before ? dr_lower(dock, &fields, (uint64_t)count)
                                       : dr_raise(dock, &fields, (uint64_t)count);
    printf("[DOCK-RECENTS] maximum %llu -> %llu, listed %ld, result=%d\n",
           before, remote_read64(fields.model), dr_listed(dock), ok);
    return ok;
}

#pragma mark - Switches

static NSDictionary *dr_switches_before(void)
{
    return [NSUserDefaults.standardUserDefaults dictionaryForKey:kDRSwitchesBefore] ?: @{};
}

static void dr_remember_switch(NSString *name, NSNumber *value)
{
    NSMutableDictionary *before = [dr_switches_before() mutableCopy];
    before[name] = value;
    if (before.count) [NSUserDefaults.standardUserDefaults setObject:before forKey:kDRSwitchesBefore];
    else [NSUserDefaults.standardUserDefaults removeObjectForKey:kDRSwitchesBefore];
}

bool SamaeTerminusDockRecentsHasState(void)
{
    return dr_switches_before().count > 0;
}

static bool dr_set_switch(const DRDock *dock, NSString *name, const char *setter, bool on)
{
    uint64_t defaults = dr_get(dock->model, "floatingDockDefaults");
    const char *getter = name.UTF8String;
    if (!defaults || !r_responds(defaults, getter) || !r_responds(defaults, setter)) return false;
    bool before = (r_msg2_main(defaults, getter, 0, 0, 0, 0) & 0xff) != 0;
    if (!r_last_main_ok()) return false;
    if (before == on) return true;
    // Before the change, so that a lost reply can't make us forget it.
    if (!dr_switches_before()[name]) dr_remember_switch(name, @(before));
    r_msg2_main(defaults, setter, on, 0, 0, 0);
    bool now = (r_msg2_main(defaults, getter, 0, 0, 0, 0) & 0xff) != 0;
    bool ok = r_last_main_ok() && now == on;
    printf("[DOCK-RECENTS] %s %d -> %d\n", getter, before, now);
    return ok;
}

static bool dr_restore_switch(const DRDock *dock, NSString *name, const char *setter)
{
    NSNumber *before = dr_switches_before()[name];
    if (!before) return true;
    if (!dr_set_switch(dock, name, setter, before.boolValue)) return false;
    dr_remember_switch(name, nil);
    return true;
}

// The iPad Dock is gone and took its preferences object with it.
// The App Library one belongs to that tweak, which has turned it off itself.
static bool dr_restore_without_dock(void)
{
    NSNumber *recents = dr_switches_before()[@"recentsEnabled"];
    if (recents) {
        uint64_t defaults = dr_get(r_class("NSUserDefaults"), "standardUserDefaults");
        uint64_t key = defaults ? r_nsstr_retained("SBRecentsEnabled") : 0;
        if (!r_is_objc_ptr(key)) return false;
        r_msg2_main(defaults, "setBool:forKey:", recents.boolValue, key, 0, 0);
        bool ok = r_last_main_ok();
        r_release(key);
        if (!ok) return false;
    }
    [NSUserDefaults.standardUserDefaults removeObjectForKey:kDRSwitchesBefore];
    return true;
}

#pragma mark - Entry points

bool SamaeTerminusDockRecentsApplyInSession(long count, bool showRecents, bool showLibrary)
{
    count = MAX((long)SAMAETERMINUS_DOCK_RECENTS_MIN, MIN((long)SAMAETERMINUS_DOCK_RECENTS_MAX, count));
    DRDock docks[DR_MAX_DOCKS];
    int found = dr_docks(docks);
    if (found == 0) {
        log_user("[DOCK] The iPad Dock is not there, so its options were not applied.\n");
        return false;
    }
    if (found < 0) {
        log_user("[DOCK] This iOS version's Dock is different; nothing was changed.\n");
        return false;
    }
    bool ok = true;
    for (int i = 0; i < found; i++) {
        ok = dr_set_switch(&docks[i], @"recentsEnabled", "setRecentsEnabled:", showRecents) && ok;
        ok = dr_set_switch(&docks[i], @"appLibraryEnabled", "setAppLibraryEnabled:", showLibrary) && ok;
        ok = dr_set_count(&docks[i], count) && ok;
    }
    if (!ok) log_user("[DOCK] The Dock did not take every change.\n");
    else if (showRecents) log_user("[DOCK] The Dock shows up to %ld recent apps. New places fill as you open apps.\n", count);
    else log_user("[DOCK] The Dock shows no recent apps.\n");
    return ok;
}

bool SamaeTerminusDockRecentsStopInSession(void)
{
    DRDock docks[DR_MAX_DOCKS];
    int found = dr_docks(docks);
    if (found < 0) return false;
    if (found == 0) return dr_restore_without_dock();
    long stock = dr_stock_count();
    bool ok = stock > 0;
    if (!ok) printf("[DOCK-RECENTS] SpringBoard's own number is unknown; a respring brings it back\n");
    for (int i = 0; i < found; i++) {
        ok = dr_restore_switch(&docks[i], @"recentsEnabled", "setRecentsEnabled:") && ok;
        ok = dr_restore_switch(&docks[i], @"appLibraryEnabled", "setAppLibraryEnabled:") && ok;
        if (stock > 0) ok = dr_set_count(&docks[i], stock) && ok;
    }
    printf("[DOCK-RECENTS] back to %ld result=%d\n", stock, ok);
    return ok;
}
