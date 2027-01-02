//  ViewController.m - the "Log" tab: a log view and two actions. (The tweaks and their settings: PrefsUI.m.)
//  Launch arguments for unattended runs: "inject", "ktest" (kernel read/write self test), "respring".
#include <stdatomic.h>
#include <sys/mount.h>
#import "SamaeNativeBundle.h"
#import "ViewController.h"
#import "Prefs.h"
#import "Sources.h"

#import "SamaeNativeKernel.h"
#import "Inject.h"
#import "Bridge.h"
#import "LastCall.h"
#include <fcntl.h>
#include <mach/mach.h>
#include <objc/message.h>
extern int g_inj_local; extern int inject_local(void); extern int g_inj_ready; extern void rl_selftest(void);
static void inject_hook(void) { int r = inject_bootstrap(); app_log(r == 2 ? "[INJ] RESULT: target threads armed" : r ? "[INJ] RESULT: bootstrap failed" : "[INJ] RESULT: SpringBoard call channel ready"); }

#include <pthread.h>
#include <sys/stat.h>
#include <sys/sysctl.h>
#define LOG_MAX 4000000
NSString *const AppLogDidChange = @"AppLogDidChange";
static NSMutableString *gLog; static FILE *gLogFile;
static NSString *Docs(void) { return NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject; }
void app_log(const char *line) {
    static dispatch_once_t once; dispatch_once(&once, ^{ gLog = [NSMutableString string]; });
    static pthread_mutex_t fl = PTHREAD_MUTEX_INITIALIZER; pthread_mutex_lock(&fl);
    if (gLogFile && ftell(gLogFile) > LOG_MAX) { fclose(gLogFile); gLogFile = NULL; }
    if (!gLogFile) {        // a log that has grown too large becomes samae_native_log_old.txt, in place of the one before it
        NSString *f = [Docs() stringByAppendingPathComponent:@"samae_native_log.txt"]; struct stat st;
        if (!stat(f.fileSystemRepresentation, &st) && st.st_size > LOG_MAX) rename(f.fileSystemRepresentation, [Docs() stringByAppendingPathComponent:@"samae_native_log_old.txt"].fileSystemRepresentation);
        gLogFile = fopen(f.fileSystemRepresentation, "a"); if (gLogFile) fseek(gLogFile, 0, SEEK_END); }
    // lines of the injection are forced to disk: after a kernel panic they are the only record of how far it got
    if (gLogFile) {         // the time, once a minute, on a line of its own
        time_t now = time(NULL); static _Atomic long last; long m = now / 60;
        if (atomic_exchange(&last, m) != m) { struct tm tm; localtime_r(&now, &tm); char t[48]; strftime(t, sizeof t, "[TIME] %Y-%m-%d %H:%M", &tm); fprintf(gLogFile, "%s\n", t); } }
    if (gLogFile) { fprintf(gLogFile, "%s\n", line); fflush(gLogFile); if (!strncmp(line, "[INJ]", 5) || !strncmp(line, "[HOOK]", 6) || !strncmp(line, "[K]", 3) || !strncmp(line, "===", 3)) fcntl(fileno(gLogFile), F_FULLFSYNC); }
    pthread_mutex_unlock(&fl);
    NSLog(@"[samae-native] %s", line);
    NSString *s = [NSString stringWithUTF8String:line] ?: @"(non-utf8 line)";
    @synchronized (gLog) { [gLog appendFormat:@"%@\n", s]; if (gLog.length > 1500000) [gLog deleteCharactersInRange:NSMakeRange(0, 500000)]; }
    dispatch_async(dispatch_get_main_queue(), ^{ [NSNotificationCenter.defaultCenter postNotificationName:AppLogDidChange object:nil]; });
}
NSString *app_log_text(void) { if (!gLog) return @""; @synchronized (gLog) { return [gLog copy]; } }

// The copies of models that sessions of earlier versions left in the ANE service's storage (#68): no app may open that
// folder, but iOS has a daily job that deletes every copy whose original is gone, and SpringBoard may start it at any
// time. The job looks at everything first and deletes after that: minutes, when there is a lot.
NSString *clean_old_models(void) {        // nil: started
    if (!g_rl_ready) return T(@"Tap Inject first: SpringBoard starts the cleanup.");
    @try { id cls = (id)rl_getClass("_DASScheduler"); SEL shared = NSSelectorFromString(@"sharedScheduler"), run = NSSelectorFromString(@"forceRunActivities:");
        id das = [cls respondsToSelector:shared] ? ((id (*)(id, SEL))objc_msgSend)(cls, shared) : nil;
        if (![das respondsToSelector:run]) return T(@"This iOS version has no such cleanup.");
        ((void (*)(id, SEL, id))objc_msgSend)(das, run, @[@"com.apple.aned.danglingModelsGC"]);
    } @catch (id e) { return [e description]; }
    app_log("[CLEAN] iOS was asked to delete the old model copies. It does that by itself in the background and says nothing; copies younger than a day are kept.");
    // what can be seen from here: the free space
    struct statfs f; statfs(NSHomeDirectory().fileSystemRepresentation, &f); int64_t before = (int64_t)f.f_bavail * f.f_bsize;
    for (NSNumber *m in @[@1, @3, @5, @10]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, m.intValue * 60 * NSEC_PER_SEC), dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
        struct statfs n; statfs(NSHomeDirectory().fileSystemRepresentation, &n); int64_t now = (int64_t)n.f_bavail * n.f_bsize;
        rl_log(@"[CLEAN] after %d min: %.2f GB free, %+.2f GB since the start", m.intValue, now / 1e9, (now - before) / 1e9); });
    return nil;
}

@implementation ViewController
@end

// Two options the user can turn on in the native runtime: inject when its log screen opens, and go to the Home Screen once the tweaks are in.
static NSString *const kInjectOnLaunch = @"injectOnLaunch";
static NSString *const kReturnHome = @"returnToHomeScreen";
// Set while an injection is in flight and for a minute after it; a relaunch that still sees it was a respring or a crash,
// so inject-on-launch waits for the user instead of walking into the same failure again.
static NSString *const kUnsettled = @"injectUnsettled";
static BOOL pref_on(NSString *key) { return [NSUserDefaults.standardUserDefaults boolForKey:key]; }
static void set_pref(NSString *key, BOOL on) { [NSUserDefaults.standardUserDefaults setBool:on forKey:key]; CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication); }

// What a report needs and people forget to say: the device, its iOS build, the tweaks from sources with their versions.
static void log_device(void) {
    char model[32] = {0}, build[32] = {0}; size_t n = sizeof model - 1; sysctlbyname("hw.machine", model, &n, NULL, 0); n = sizeof build - 1; sysctlbyname("kern.osversion", build, &n, NULL, 0);
    NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *p in sources_installed()) [a addObject:[NSString stringWithFormat:@"%@ %@%@", p[@"id"], p[@"version"] ?: @"?", rl_tweak_on(p[@"id"]) ? @"" : @" (off)"]];
    rl_log(@"[INFO] %s, iOS %@ (%s)", model, UIDevice.currentDevice.systemVersion, build);
    rl_log(@"[INFO] from sources: %@", a.count ? [a componentsJoinedByString:@", "] : @"none");
}

@interface MainViewController () <UITextViewDelegate>
@property (nonatomic, assign) BOOL reading;         // the user has scrolled up in the log: it stays where it is
@end
@interface SamaeRuntimeSettingsViewController : UITableViewController
@end
@implementation SamaeRuntimeSettingsViewController
- (instancetype)init { return [super initWithStyle:UITableViewStyleInsetGrouped]; }
- (void)viewDidLoad { [super viewDidLoad]; self.title = T(@"Settings"); }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return 1; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return 2; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s { return T(@"These options apply after you start Samae Native mode. Inject when runtime opens starts the injection without another tap. If SpringBoard crashes during an injection or within a minute after it, Samae waits for you to tap Inject."); }
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    NSString *key = ip.row == 0 ? kInjectOnLaunch : kReturnHome; cell.textLabel.text = ip.row == 0 ? T(@"Inject when runtime opens") : T(@"Return to Home Screen");
    cell.selectionStyle = UITableViewCellSelectionStyleNone; UISwitch *sw = [UISwitch new]; sw.on = pref_on(key); sw.accessibilityLabel = cell.textLabel.text;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { set_pref(key, ((UISwitch *)a.sender).on); }] forControlEvents:UIControlEventValueChanged]; cell.accessoryView = sw; return cell;
}
@end

@implementation MainViewController { UITextView *_tv; BOOL _busy; NSString *_crashed, *_crashCall; BOOL _ended; }
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = @"Samae Native"; self.view.backgroundColor = UIColor.systemBackgroundColor;
    _tv = [[UITextView alloc] initWithFrame:self.view.bounds]; _tv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _tv.editable = NO; _tv.delegate = self; _tv.font = [UIFont monospacedSystemFontOfSize:10 weight:UIFontWeightRegular]; [self.view addSubview:_tv];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"gearshape"] style:UIBarButtonItemStylePlain target:self action:@selector(openSettings)];
    self.navigationItem.leftBarButtonItem.accessibilityLabel = T(@"Settings");
    self.navigationItem.rightBarButtonItems = @[
        [[UIBarButtonItem alloc] initWithTitle:T(@"Inject") style:UIBarButtonItemStyleDone target:self action:@selector(inject)],
        [[UIBarButtonItem alloc] initWithTitle:T(@"Respring") style:UIBarButtonItemStylePlain target:self action:@selector(respring)],
        [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"square.and.arrow.up"] style:UIBarButtonItemStylePlain target:self action:@selector(shareLog:)],
        [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"trash"] style:UIBarButtonItemStylePlain target:self action:@selector(clean)] ];
    self.navigationItem.rightBarButtonItems[2].accessibilityLabel = T(@"Share the log"); self.navigationItem.rightBarButtonItems[3].accessibilityLabel = T(@"Clean up");
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(refresh) name:AppLogDidChange object:nil];
    // A suspended app cannot answer hooks and SpringBoard's main thread would hang in the next hooked call: without a
    // keep-alive assertion the hooks leave when the app goes to the background and come back with it.
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        if (g_rl_ready && !g_rl_keepalive && !g_inj_local) { app_log("[HOOK] going to the background without keep-alive: hooks removed until the app is opened again"); rl_hooks_remove_all(); } }];
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        if (g_rl_ready && !g_rl_keepalive && !g_inj_local) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ rl_hooks_install_pending(); }); }];
    NSArray *args = NSProcessInfo.processInfo.arguments;
    { extern const void *_dyld_get_shared_cache_range(size_t *length); size_t len = 0; const void *b = _dyld_get_shared_cache_range(&len);
      rl_log(@"[INJ] Samae Native %@, this app's shared cache: 0x%llx (slide 0x%llx, %zu MB)", SAMAENATIVE_RUNTIME_VERSION, (uint64_t)b, (uint64_t)b - 0x180000000ull, len >> 20); }
    log_device();
    { extern int g_local_handoff; g_local_handoff = [args containsObject:@"handoff"]; }
    { extern int g_pump_loop; g_pump_loop = [args containsObject:@"pumploop"]; }
    if ([args containsObject:@"local"]) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{      // loopback: everything inside this app
        if (!inject_local() && !rl_start()) { rl_selftest(); app_log("=== ready ===");
            if ([args containsObject:@"cmd"]) { extern void rl_cmd_loop(void); rl_cmd_loop(); }       // the command channel against this app itself: new helpers run here before they run inside SpringBoard
        } else app_log("=== done ==="); });
    if ([args containsObject:@"inject"]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self inject]; });
    if ([args containsObject:@"ktest"]) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ kernel_selftest(); app_log("=== done ==="); });
    if ([args containsObject:@"respring"]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self respring]; });
    // Inject on launch: only when the user asked for it, the app was opened normally (not by a launch argument), and the
    // last run did not end during or right after an injection - otherwise a tweak that takes SpringBoard down would do it
    // again before the user can turn it off.
    NSString *who = nil, *what = nil;
    if (last_call_open([NSSearchPathForDirectoriesInDomains(NSLibraryDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"last_call"], &who, &what)) {
        rl_log(@"[JS %@] SpringBoard ended in the last run while this tweak was calling %@", who, what); _crashed = who; _crashCall = what; }
    // (when this app outlives SpringBoard: the next time it is opened)
    [NSNotificationCenter.defaultCenter addObserverForName:LastCallEnded object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        self->_ended = YES; self->_crashed = n.userInfo[@"who"]; self->_crashCall = n.userInfo[@"what"]; [self showCrash]; }];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(showCrash) name:UIApplicationDidBecomeActiveNotification object:nil];
    BOOL byArgs = [args containsObject:@"inject"] || [args containsObject:@"local"] || [args containsObject:@"ktest"] || [args containsObject:@"respring"];
    if (!g_rl_ready && pref_on(kInjectOnLaunch) && !byArgs) {
        if (_crashed) app_log("[INJ] inject on launch skipped: SpringBoard ended during a call of a tweak");
        else if (pref_on(kUnsettled)) app_log("[INJ] inject on launch skipped: the last run ended during or just after an injection");
        else dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self inject]; });
    }
}
- (void)viewDidAppear:(BOOL)animated { [super viewDidAppear:animated]; [self showCrash]; }
- (void)showCrash {         // once, when the user looks at this page
    NSString *identifier = _crashed; if (!identifier || !self.view.window || self.presentedViewController || UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
    _crashed = nil; if (_ended) { _ended = NO; last_call_clear(); }
    NSDictionary *p = sources_installed_package(identifier); NSString *name = [p[@"name"] isKindOfClass:NSString.class] ? p[@"name"] : identifier;
    [self alert:T(@"SpringBoard crashed") text:[NSString stringWithFormat:T(@"It happened while %@ was calling “%@”. That tweak may be the cause."), name, _crashCall]
         action:rl_tweak_on(identifier) ? [UIAlertAction actionWithTitle:T(@"Turn off this tweak") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { rl_tweak_set(identifier, NO); }] : nil];
}
- (void)openSettings { [self.navigationController pushViewController:[SamaeRuntimeSettingsViewController new] animated:YES]; }
- (void)scrollViewWillBeginDragging:(UIScrollView *)v { self.reading = YES; }
- (void)scrollViewDidScrollToTop:(UIScrollView *)v { self.reading = YES; }
- (void)scrollViewDidEndDragging:(UIScrollView *)v willDecelerate:(BOOL)more { if (!more) [self scrollViewDidEndDecelerating:v]; }
- (void)scrollViewDidEndDecelerating:(UIScrollView *)v {        // back at the end: new lines show again
    if (v.contentOffset.y + v.bounds.size.height - v.adjustedContentInset.bottom < v.contentSize.height - 30) return; self.reading = NO; [self refresh]; }
- (void)viewDidDisappear:(BOOL)animated { [super viewDidDisappear:animated]; self.reading = NO; [self refresh]; }
- (void)refresh { if (self.reading) return; NSString *t = app_log_text(); if (t.length > 60000) t = [t substringFromIndex:t.length - 60000]; _tv.text = t; [_tv scrollRangeToVisible:NSMakeRange(_tv.text.length, 0)]; }
// (the respring can take the app down before the system has written a setting changed a moment ago)
- (void)respring { set_pref(kUnsettled, NO); last_call_stop((int)g_inj_sbpid); respring_present(self); }
- (void)alert:(NSString *)title text:(NSString *)text action:(UIAlertAction *)action {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:title message:text preferredStyle:UIAlertControllerStyleAlert];
    if (action) [a addAction:action]; [a addAction:[UIAlertAction actionWithTitle:action ? T(@"Cancel") : T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (void)clean {
    if (!g_rl_ready) { [self alert:T(@"Clean up") text:T(@"Tap Inject first: SpringBoard starts the cleanup.") action:nil]; return; }
    [self alert:T(@"Clean up") text:T(@"iOS deletes the files that earlier injections left in System Data. This can take several minutes.") action:[UIAlertAction actionWithTitle:T(@"Clean up") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) {
        dispatch_async(rl_tweak_queue(), ^{ NSString *why = clean_old_models(); if (why) dispatch_async(dispatch_get_main_queue(), ^{ [self alert:T(@"Clean up") text:why action:nil]; }); }); }]];
}
// The log file holds the earlier runs too: after a freeze or a restart it is the only record of the run that failed.
- (void)shareLog:(UIBarButtonItem *)item {
    NSURL *file = [NSURL fileURLWithPath:[Docs() stringByAppendingPathComponent:@"samae_native_log.txt"]];
    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[file] applicationActivities:nil];
    share.popoverPresentationController.barButtonItem = item; [self presentViewController:share animated:YES completion:nil];
}
- (void)inject {
    // A second injection into a SpringBoard whose main thread already waits on this app's hooks borrows that very
    // thread again and stops it for good: the phone freezes. Once per run of the app is all it takes.
    if (g_rl_ready && !inj_target_alive()) { [self alert:T(@"Inject") text:T(@"SpringBoard has restarted, so the tweaks have stopped. Close this app, open it again and tap Inject.") action:nil]; return; }
    if (g_rl_ready) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Already injected") message:T(@"The tweaks are running. To start other tweaks, close this app, open it again and tap Inject.") preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil]; return;
    }
    if (_busy) return; _busy = YES; set_pref(kUnsettled, YES); UIApplication.sharedApplication.idleTimerDisabled = YES;      // (the display stays on while it injects)
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        kernel_run(inject_hook);
        { extern int g_inj_armed, inject_target_phase2(void); if (g_inj_armed) inject_target_phase2(); }       // target mode (an ordinary app), see Inject.m
        // hooks go in only after the kernel session has been closed
        NSArray *args = NSProcessInfo.processInfo.arguments;
        if (g_inj_ready && !rl_start()) {
            rl_keepalive(); if ([args containsObject:@"selftest"]) rl_selftest(); app_log("=== ready ===");
            rl_log(@"%@", T(@"Keep this app open in the background: closing it or a respring removes the tweaks."));
            if ([args containsObject:@"home"]) dispatch_async(dispatch_get_main_queue(), ^{ [UIApplication.sharedApplication performSelector:NSSelectorFromString(@"suspend")]; });
            if ([args containsObject:@"cmd"]) { extern void rl_cmd_loop(void); static dispatch_once_t once; dispatch_once(&once, ^{ dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ rl_cmd_loop(); }); }); }      // development: commands from the Mac (Cmd.m)
            if ([args containsObject:@"mwpress"]) @autoreleasepool { @try {        // test aid: the long-press action MilkyWay attaches to the app switcher's cards, sent to every card as the gesture would send it
                sleep(6);
                // the action only looks at [gesture state]: any object whose -state is 1 (UIGestureRecognizerStateBegan) will do - a paused property animator is "active" = 1
                id fake = [[(id)rl_getClass("UIViewPropertyAnimator") alloc] initWithDuration:600 curve:0 animations:nil]; [fake pauseAnimation];
                for (NSString *cn in @[@"SBAppSwitcherPageView", @"SBFluidSwitcherItemContainer"]) { NSArray *cards = rl_find_views(cn.UTF8String);
                    rl_log(@"[WATCH] %lu %@ in SpringBoard's windows; stand-in gesture state %ld", (unsigned long)cards.count, cn, (long)[(UIGestureRecognizer *)fake state]);
                    for (id card in cards) { if (rl_find_views("MWWindowView").count >= 2) break; ((void (*)(id, SEL, id))objc_msgSend)(card, NSSelectorFromString(@"mw_longPressAction:"), fake); sleep(1); }
                    if (cards.count) break; }
                sleep(6); rl_dump_views("MWWindowView"); rl_screenshot([Docs() stringByAppendingPathComponent:@"mwp.png"]);
            } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } }
            for (NSString *a in args) if ([a hasPrefix:@"mwtest="]) {       // test aid: MilkyWay's own window function for that app (which must be running), as the long-press in the app switcher would call it
                extern void mw_createWindowForApp(NSString *bundleID, NSString *sceneID) __attribute__((weak_import)); NSString *bid = [a substringFromIndex:7];
                sleep(25); rl_log(@"[WATCH] MilkyWay: window for %@", bid);
                if (&mw_createWindowForApp) dispatch_async(rl_tweak_queue(), ^{ @try { mw_createWindowForApp(bid, nil); } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } });
                sleep(10); rl_log(@"[WATCH] hook calls %@", rl_hook_stats()); rl_dump_views("MWWindowView"); rl_screenshot([Docs() stringByAppendingPathComponent:@"mw1.png"]);
                @try { id app = [(id)rl_getClass("UIApplication") sharedApplication]; SEL home = NSSelectorFromString(@"_simulateHomeButtonPress");          // to the home screen: the window must stay, with the app live in it
                    if ([app respondsToSelector:home]) { ((void (*)(id, SEL))objc_msgSend)(app, home); sleep(4); rl_screenshot([Docs() stringByAppendingPathComponent:@"mw2.png"]); } else rl_log(@"[WATCH] no _simulateHomeButtonPress here");
                } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); }
            }
            if ([args containsObject:@"mwbuttons"] || [args containsObject:@"mwclose"]) @autoreleasepool { @try {      // test aid: the buttons of MilkyWay's window, pressed the way UIKit does it (SpringBoard sends the action)
                uint64_t v = rl_find_view("MWWindowView"); id wv = v ? rl_import(v, 1, 0) : nil; if (!wv) rl_log(@"[WATCH] no MWWindowView on screen");
                int k = 0; for (NSString *name in !wv ? @[] : [args containsObject:@"mwclose"] ? @[@"closeButton"] : @[@"maxButton", @"minButton", @"minButton", @"closeButton"]) {
                    UIControl *btn = ((id (*)(id, SEL))objc_msgSend)(wv, NSSelectorFromString(name)); [btn sendActionsForControlEvents:UIControlEventTouchUpInside]; sleep(2);
                    CGRect fr = [(UIView *)wv frame]; rl_log(@"[WATCH] %@ pressed: window frame {%.0f,%.0f,%.0f,%.0f} in a window: %d", name, fr.origin.x, fr.origin.y, fr.size.width, fr.size.height, [(UIView *)wv window] != nil);
                    rl_screenshot([Docs() stringByAppendingPathComponent:[NSString stringWithFormat:@"mwb%d.png", ++k]]); }
            } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } }
            if ([args containsObject:@"watch"]) for (int i = 1; i <= 9; i++) {         // test aid: progress while the app sits in the background
                sleep(10); rl_log(@"[WATCH] %d s after ready: hook calls %@", i * 10, rl_hook_stats());
                if (i == 1) rl_poke_views("STUIStatusBarStringView");
                if (i == 2 || i == 8) { rl_dump_views("STUIStatusBarStringView"); rl_screenshot([Docs() stringByAppendingPathComponent:[NSString stringWithFormat:@"shot%d.png", i]]); }
            }
        } else app_log("=== done ===");
        dispatch_async(dispatch_get_main_queue(), ^{ self->_busy = NO; UIApplication.sharedApplication.idleTimerDisabled = g_rl_ready && !g_rl_keepalive;
            if (!g_rl_ready) { set_pref(kUnsettled, NO); return; }       // nothing is holding SpringBoard, so there is nothing to walk back into
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ set_pref(kUnsettled, NO); });       // past this, a relaunch is an ordinary one
            if (g_rl_keepalive && pref_on(kReturnHome) && UIApplication.sharedApplication.applicationState == UIApplicationStateActive)
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [UIApplication.sharedApplication performSelector:NSSelectorFromString(@"suspend")]; });
        });
    });
}
@end
