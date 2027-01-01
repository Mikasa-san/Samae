#import "SamaeNativeRuntime.h"
#import "runtime/ViewController.h"
#import "runtime/AppInject.h"
#import "runtime/Prefs.h"
#import "runtime/Sources.h"
#import "runtime/Bridge.h"
#import "SamaeTerminusTweaks.h"
#include <signal.h>
#include <stdlib.h>

// The upstream JinSB app installs this from didFinishLaunching. The hooks
// point into this process, so SpringBoard must not keep calling them after it
// is killed by SIGTERM. Install it only when native mode is being entered.
static void SamaeNativeRuntimeInstallTerminationWatch(void) {
    static dispatch_source_t term;
    signal(SIGTERM, SIG_IGN);
    term = dispatch_source_create(
        DISPATCH_SOURCE_TYPE_SIGNAL, SIGTERM, 0,
        dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0));
    dispatch_source_set_event_handler(term, ^{
        if (g_rl_ready) rl_hooks_remove_all();
        if (SamaeTerminusKernelSessionActive()) SamaeTerminusReleaseKernelSession();
        exit(0);
    });
    dispatch_resume(term);
}

static void SamaeNativeRuntimeLoadOnce(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        prefs_keep_copy();
        SamaeNativeRuntimeInstallTerminationWatch();
    });
}

UIViewController *SamaeNativeRuntimeCreateViewController(void) {
    SamaeNativeRuntimeLoadOnce();

    UINavigationController *log = [[UINavigationController alloc]
        initWithRootViewController:[MainViewController new]];
    log.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Log")
        image:[UIImage systemImageNamed:@"text.alignleft"] tag:0];

    UINavigationController *tweaks = [[UINavigationController alloc]
        initWithRootViewController:[TweaksViewController new]];
    tweaks.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Tweaks")
        image:[UIImage systemImageNamed:@"slider.horizontal.3"] tag:1];

    UINavigationController *apps = [[UINavigationController alloc]
        initWithRootViewController:[AppsViewController new]];
    apps.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Apps")
        image:[UIImage systemImageNamed:@"app.badge.checkmark"] tag:2];

    UINavigationController *sources = [[UINavigationController alloc]
        initWithRootViewController:[SourcesViewController new]];
    sources.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Sources")
        image:[UIImage systemImageNamed:@"shippingbox"] tag:3];

    UITabBarController *tabs = [UITabBarController new];
    tabs.viewControllers = @[log, tweaks, apps, sources];
    [log.viewControllers.firstObject loadViewIfNeeded];
    return tabs;
}

UIViewController *SamaeNativeRuntimeCreateSourcesBrowserViewController(void (^onClose)(void)) {
    SamaeNativeRuntimeLoadOnce();
    SourcesViewController *sources = [SourcesViewController new];
    sources.readOnly = YES;
    UINavigationController *navigation = [[UINavigationController alloc]
        initWithRootViewController:sources];
    if (onClose) {
        UIAction *action = [UIAction actionWithTitle:T(@"Close") image:nil
                                          identifier:nil handler:^(__kindof UIAction *a) {
            onClose();
        }];
        sources.navigationItem.leftBarButtonItem =
            [[UIBarButtonItem alloc] initWithPrimaryAction:action];
    }
    return navigation;
}

BOOL SamaeNativeRuntimeReady(void) {
    return g_rl_ready != 0;
}

void SamaeNativeRuntimePrepare(void) {
    SamaeNativeRuntimeLoadOnce();
}

void SamaeNativeRuntimeApplicationWillTerminate(void) {
    if (g_rl_ready) rl_hooks_remove_all();
}
