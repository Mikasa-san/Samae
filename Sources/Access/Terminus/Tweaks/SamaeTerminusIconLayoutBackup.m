//
//  icon_layout_backup.m
//  Samae
//
//  See icon_layout_backup.h.
//
//  With no code of ours in SpringBoard. The icon model can write itself to any
//  store and read itself from one:
//
//      store = [[SBIconModelPropertyListFileStore alloc]
//                  initWithIconStateURL:<our file> desiredIconStateURL:nil];
//      [model saveIconStateToStore:store];
//      [model importIconStateFromStore:store error:NULL];
//
//  That is the format and the code of SpringBoard's own IconState.plist, with
//  folders, widgets and gaps. The file is written in one piece (a failed save
//  leaves the old one).
//
//  For the later saves, an NSInvocation of
//
//      [model performSelectorOnMainThread:@selector(saveIconStateToStore:)
//                              withObject:store waitUntilDone:NO]
//
//  observes SBLockScreenUIDidLockNotification and
//  SBFrontmostDisplayChangedNotification, which -[SpringBoard
//  noteSceneLayoutDidUpdateOnDisplayWithIdentity:] posts when an app opens and
//  when the home screen is back. The second is for icons that are moved right
//  before a respring, without a lock in between. (There is an
//  SBIconDidFinishDroppingNotification, but nothing posts it.) It is kept in the main thread's
//  threadDictionary, where it is found again after Samae restarts and goes
//  away with SpringBoard.
//
//  An import ends in -[SBHIconModel layout]: SpringBoard makes a new root folder
//  and new pages, with the grid of the root layout configuration at that time.
//
//  Checked against SpringBoardHome of iOS 27.0.1 (24A446).
//

#import "SamaeTerminusIconLayoutBackup.h"
#import "SamaeTerminusIconLayoutFile.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../SamaeTerminusTweaks.h"
#import "../SamaeTerminusLog.h"
#import "../TaskRop/RemoteCall.h"

#import <stdio.h>
#import <unistd.h>

#define IL_STORE_CLASS "SBIconModelPropertyListFileStore"
static const char *const kILSaveEvents[] = { "SBLockScreenUIDidLockNotification", "SBFrontmostDisplayChangedNotification" };
#define IL_OBSERVER_KEY "samaeIconLayoutBackup"
// Next to SpringBoard's own IconState.plist.
#define IL_SAVED "/var/mobile/Library/SpringBoard/SamaeIconLayout.plist"
#define IL_BEFORE_RESTORE "/var/mobile/Library/SpringBoard/SamaeIconLayoutBeforeRestore.plist"

static uint64_t il_manager(void)
{
    uint64_t controller = r_msg2_main(r_class("SBIconController"), "sharedInstance", 0, 0, 0, 0);
    if (!r_is_objc_ptr(controller) || !r_responds(controller, "iconManager")) return 0;
    uint64_t manager = r_msg2_main(controller, "iconManager", 0, 0, 0, 0);
    return r_is_objc_ptr(manager) ? manager : 0;
}

static uint64_t il_model(void)
{
    uint64_t manager = il_manager();
    uint64_t model = manager && r_responds(manager, "iconModel")
        ? r_msg2_main(manager, "iconModel", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(model) || !r_responds(model, "saveIconStateToStore:") ||
        !r_responds(model, "importIconStateFromStore:error:")) return 0;
    return model;
}

// Retained, 0 on failure.
static uint64_t il_store(const char *path)
{
    uint64_t cls = r_class(IL_STORE_CLASS);
    uint64_t string = r_is_objc_ptr(cls) ? r_nsstr_retained(path) : 0;
    if (!r_is_objc_ptr(string)) return 0;
    uint64_t store = 0;
    uint64_t url = r_msg2(r_class("NSURL"), "fileURLWithPath:", string, 0, 0, 0);
    uint64_t made = r_is_objc_ptr(url) ? r_msg2(cls, "alloc", 0, 0, 0, 0) : 0;
    if (r_is_objc_ptr(made) && r_responds(made, "initWithIconStateURL:desiredIconStateURL:"))
        store = r_msg2(made, "initWithIconStateURL:desiredIconStateURL:", url, 0, 0, 0);
    r_release(string);
    return r_is_objc_ptr(store) ? store : 0;
}

static bool il_exists(const char *path)
{
    uint64_t string = r_nsstr_retained(path);
    if (!r_is_objc_ptr(string)) return false;
    uint64_t files = r_msg2(r_class("NSFileManager"), "defaultManager", 0, 0, 0, 0);
    bool exists = r_is_objc_ptr(files) &&
                  (r_msg2(files, "fileExistsAtPath:", string, 0, 0, 0) & 0xff) != 0 && r_last_call_ok();
    r_release(string);
    return exists;
}

static bool il_save(uint64_t model, uint64_t store)
{
    uint64_t saved = r_msg2_main(model, "saveIconStateToStore:", store, 0, 0, 0);
    return r_last_main_ok() && (saved & 0xff) != 0;
}

static uint64_t il_thread_dictionary(void)
{
    uint64_t thread = r_msg2(r_class("NSThread"), "mainThread", 0, 0, 0, 0);
    uint64_t dictionary = r_is_objc_ptr(thread) ? r_msg2_main(thread, "threadDictionary", 0, 0, 0, 0) : 0;
    return r_is_objc_ptr(dictionary) ? dictionary : 0;
}

static uint64_t il_center(void)
{
    uint64_t center = r_msg2(r_class("NSNotificationCenter"), "defaultCenter", 0, 0, 0, 0);
    return r_is_objc_ptr(center) ? center : 0;
}

// False only when an observer is there and may still be.
static bool il_unwatch(void)
{
    uint64_t dictionary = il_thread_dictionary();
    uint64_t key = dictionary ? r_nsstr_retained(IL_OBSERVER_KEY) : 0;
    if (!r_is_objc_ptr(key)) return false;
    uint64_t observer = r_msg2_main(dictionary, "objectForKey:", key, 0, 0, 0);
    bool ok = r_last_main_ok();
    if (ok && r_is_objc_ptr(observer)) {
        uint64_t center = il_center();
        ok = center != 0;
        if (ok) {
            r_msg2_main(center, "removeObserver:", observer, 0, 0, 0);
            ok = r_last_main_ok();
        }
        // Only then: the center doesn't retain it.
        if (ok) r_msg2_main(dictionary, "removeObjectForKey:", key, 0, 0, 0);
    }
    r_release(key);
    return ok;
}

static bool il_argument(uint64_t invocation, const void *value, size_t size, uint64_t index)
{
    uint64_t memory = r_dlsym_call(R_TIMEOUT, "calloc", 1, 8, 0, 0, 0, 0, 0, 0);
    if (!memory) return false;
    bool ok = remote_write(memory, value, size);
    if (ok) {
        r_msg2(invocation, "setArgument:atIndex:", memory, index, 0, 0);
        ok = r_last_call_ok();
    }
    r_free(memory);   // NSInvocation copies the bytes
    return ok;
}

// Retained, 0 on failure.
static uint64_t il_save_invocation(uint64_t model, uint64_t store)
{
    uint64_t perform = r_sel("performSelectorOnMainThread:withObject:waitUntilDone:");
    uint64_t save = r_sel("saveIconStateToStore:");
    uint64_t signature = perform ? r_msg2(model, "methodSignatureForSelector:", perform, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(signature) || !save) return 0;
    uint64_t invocation = r_msg2(r_class("NSInvocation"), "invocationWithMethodSignature:", signature, 0, 0, 0);
    if (!r_is_objc_ptr(invocation)) return 0;
    r_msg2(invocation, "retain", 0, 0, 0, 0);
    if (!r_last_call_ok()) return 0;

    uint8_t wait = 0;
    r_msg2(invocation, "setTarget:", model, 0, 0, 0);
    bool ok = r_last_call_ok();
    if (ok) { r_msg2(invocation, "setSelector:", perform, 0, 0, 0); ok = r_last_call_ok(); }
    ok = ok && il_argument(invocation, &save, sizeof(save), 2);
    ok = ok && il_argument(invocation, &store, sizeof(store), 3);
    ok = ok && il_argument(invocation, &wait, sizeof(wait), 4);
    if (ok) { r_msg2(invocation, "retainArguments", 0, 0, 0, 0); ok = r_last_call_ok(); }
    if (ok) return invocation;
    r_release(invocation);
    return 0;
}

static bool il_watch(uint64_t model, uint64_t store)
{
    uint64_t dictionary = il_thread_dictionary();
    uint64_t center = il_center();
    uint64_t invocation = dictionary && center ? il_save_invocation(model, store) : 0;
    if (!invocation) return false;
    uint64_t key = r_nsstr_retained(IL_OBSERVER_KEY);
    uint64_t invoke = r_sel("invoke");
    bool ok = r_is_objc_ptr(key) && invoke;
    if (ok) {
        // First what keeps it alive, then what calls it.
        r_msg2_main(dictionary, "setObject:forKey:", invocation, key, 0, 0);
        ok = r_last_main_ok();
    }
    for (size_t i = 0; ok && i < sizeof(kILSaveEvents) / sizeof(kILSaveEvents[0]); i++) {
        uint64_t name = r_nsstr_retained(kILSaveEvents[i]);
        ok = r_is_objc_ptr(name);
        if (ok) {
            r_msg2_main(center, "addObserver:selector:name:object:", invocation, invoke, name, 0);
            ok = r_last_main_ok();
            r_release(name);
        }
        if (!ok) il_unwatch();   // removes it for all of them
    }
    if (r_is_objc_ptr(key)) r_release(key);
    // If a reply was lost, the dictionary may have it or not: it has its own
    // reference in the first case.
    r_release(invocation);
    return ok;
}

// The pages are there again after an import.
static bool il_wait_for_pages(void)
{
    for (int i = 0; i < 30; i++) {
        uint64_t manager = il_manager();
        uint64_t root = manager ? r_msg2_main(manager, "rootFolderController", 0, 0, 0, 0) : 0;
        if (r_is_objc_ptr(root) && r_responds(root, "iconListViewCount") &&
            r_msg2_main(root, "iconListViewCount", 0, 0, 0, 0) > 0 && r_last_main_ok()) return true;
        usleep(100000);
    }
    return false;
}

bool SamaeTerminusIconLayoutBackupHasBackupInSession(void)
{
    return il_exists(IL_SAVED);
}

static bool il_restore_path(const char *path, bool saveBefore, const char *successMessage)
{
    uint64_t model = il_model();
    if (!model) {
        log_user("[ICONS] The icon layout could not be reached on this iOS build. Nothing changed.\n");
        return false;
    }
    if (!il_exists(path)) {
        log_user("[ICONS] There is no saved icon layout. Nothing changed.\n");
        return false;
    }
    // A leftover from an earlier run would save over it.
    if (!il_unwatch()) {
        log_user("[ICONS] Saving could not be paused. Nothing changed.\n");
        return false;
    }

    bool ok = true;
    if (saveBefore) {
        uint64_t before = il_store(IL_BEFORE_RESTORE);
        ok = before && il_save(model, before);
        if (before) r_release(before);
        if (!ok) {
            log_user("[ICONS] The current icon layout could not be saved first. Nothing changed.\n");
            return false;
        }
    }

    uint64_t store = il_store(path);
    if (!store) {
        log_user("[ICONS] The saved icon layout could not be opened. Nothing changed.\n");
        return false;
    }
    uint64_t imported = r_msg2_main(model, "importIconStateFromStore:error:", store, 0, 0, 0);
    bool answered = r_last_main_ok();
    r_release(store);
    if (!answered) {
        log_user("[ICONS] SpringBoard did not confirm the restored icon layout.\n");
        return false;
    }
    if ((imported & 0xff) == 0) {
        // It fails before anything is laid out.
        log_user("[ICONS] SpringBoard could not read the saved icon layout. Nothing changed.\n");
        return false;
    }
    if (!il_wait_for_pages()) {
        log_user("[ICONS] The home screen did not come back after restoring the icon layout.\n");
        return false;
    }
    // Into SpringBoard's own file too, or the next respring brings the old one back.
    if (r_responds(model, "markIconStateDirty") && r_responds(model, "saveIconStateIfNeeded")) {
        r_msg2_main(model, "markIconStateDirty", 0, 0, 0, 0);
        r_msg2_main(model, "saveIconStateIfNeeded", 0, 0, 0, 0);
    }
    log_user("[ICONS] %s\n", successMessage);
    return true;
}

bool SamaeTerminusIconLayoutBackupRestoreInSession(bool undo)
{
    return il_restore_path(undo ? IL_BEFORE_RESTORE : IL_SAVED, !undo,
                           undo ? "Icon layout from before the last restore is back."
                                : "Saved icon layout restored.");
}

bool SamaeTerminusIconLayoutBackupRestoreImportedInSession(void)
{
    return il_restore_path(SAMAETERMINUS_ICONLAYOUT_IMPORTED, true,
                           "Imported icon layout restored.");
}

#define SAMAETERMINUS_ICONLAYOUT_ROOT "/private"
#define SAMAETERMINUS_ICONLAYOUT_MAX_BYTES (8u << 20)

static NSString *il_file(const char *path)
{
    return [@SAMAETERMINUS_ICONLAYOUT_ROOT stringByAppendingString:@(path)];
}

static BOOL il_accessible(void)
{
    NSString *folder = il_file(SAMAETERMINUS_ICONLAYOUT_SAVED).stringByDeletingLastPathComponent;
    return access(folder.fileSystemRepresentation, R_OK | W_OK) == 0;
}

BOOL SamaeTerminusIconLayoutFileReady(void)
{
    if (il_accessible()) return YES;
    NSString *problem = nil;
    if (SamaeTerminusGrantPath(@"/private/var/mobile/Library/SpringBoard", &problem))
        return il_accessible();
    return NO;
}

// A page, the Dock or a folder's page: app names, and dictionaries for widgets,
// gaps and folders. Counts the entries; -1 for anything else.
static NSInteger il_count(id list, int depth)
{
    if (![list isKindOfClass:NSArray.class] || depth > 8) return -1;
    NSInteger count = 0;
    for (id item in list) {
        if ([item isKindOfClass:NSString.class]) { count++; continue; }
        if (![item isKindOfClass:NSDictionary.class]) return -1;
        count++;
        id pages = item[@"iconLists"];
        if (!pages) continue;
        if (![pages isKindOfClass:NSArray.class]) return -1;
        for (id page in pages) {
            NSInteger inside = il_count(page, depth + 1);
            if (inside < 0) return -1;
            count += inside;
        }
    }
    return count;
}

NSString *SamaeTerminusIconLayoutDataProblem(NSData *data)
{
    NSString *wrong = @"This file is not an icon layout.";
    if (!data.length || data.length > SAMAETERMINUS_ICONLAYOUT_MAX_BYTES) return wrong;
    NSDictionary *layout = [NSPropertyListSerialization propertyListWithData:data options:0 format:NULL error:NULL];
    if (![layout isKindOfClass:NSDictionary.class]) return wrong;
    NSArray *pages = layout[@"iconLists"];
    if (![pages isKindOfClass:NSArray.class] || !pages.count) return wrong;
    NSInteger count = layout[@"buttonBar"] ? il_count(layout[@"buttonBar"], 0) : 0;
    if (count < 0) return wrong;
    for (id page in pages) {
        NSInteger inside = il_count(page, 0);
        if (inside < 0) return wrong;
        count += inside;
    }
    return count ? nil : wrong;
}

NSData *SamaeTerminusIconLayoutFileRead(NSString **problem)
{
    NSString *path = il_file(SAMAETERMINUS_ICONLAYOUT_SAVED);
    NSError *error = nil;
    NSData *data = [NSData dataWithContentsOfFile:path options:0 error:&error];
    if (!data) {
        printf("[ICONS] export: %s\n", error.localizedDescription.UTF8String ?: "unknown");
        BOOL missing = [error.domain isEqual:NSCocoaErrorDomain] &&
                       error.code == NSFileReadNoSuchFileError;
        *problem = missing ? @"There is no saved icon layout yet. Turn on Icon Layout Backup and run Samae first."
                           : @"The file could not be read.";
        return nil;
    }
    if (SamaeTerminusIconLayoutDataProblem(data)) {
        *problem = @"The saved icon layout is damaged.";
        return nil;
    }
    return data;
}

BOOL SamaeTerminusIconLayoutFileImport(NSData *data, NSString **problem)
{
    NSString *wrong = SamaeTerminusIconLayoutDataProblem(data);
    if (wrong) { *problem = wrong; return NO; }
    NSError *error = nil;
    // SpringBoard has to read it after a restart too.
    BOOL ok = [data writeToFile:il_file(SAMAETERMINUS_ICONLAYOUT_IMPORTED)
                        options:NSDataWritingAtomic | NSDataWritingFileProtectionCompleteUntilFirstUserAuthentication
                          error:&error];
    printf("[ICONS] import %lu bytes: %s\n", (unsigned long)data.length,
           ok ? "ok" : error.localizedDescription.UTF8String ?: "unknown");
    if (!ok) *problem = @"The file could not be written.";
    return ok;
}

bool SamaeTerminusIconLayoutBackupSaveAndWatchInSession(void)
{
    uint64_t model = il_model();
    uint64_t store = model ? il_store(IL_SAVED) : 0;
    if (!store) {
        log_user("[ICONS] The icon layout could not be reached on this iOS build. Nothing changed.\n");
        return false;
    }
    bool unwatched = il_unwatch();
    bool saved = unwatched && il_save(model, store);
    bool watching = saved && il_watch(model, store);
    r_release(store);
    printf("[ICONS] unwatched=%d saved=%d watching=%d\n", unwatched, saved, watching);
    log_user("[ICONS] %s\n", watching ? "Icon layout saved. It is saved again each time you open an app or lock the device."
                           : saved    ? "Icon layout saved, but it won't be saved again until the next run."
                                      : "The icon layout could not be saved.");
    return watching;
}

bool SamaeTerminusIconLayoutBackupStopInSession(void)
{
    bool ok = il_unwatch();
    printf("[ICONS] stopped=%d\n", ok);
    return ok;
}
