// SelfTest.m - a few bridge calls whose results go to the log (launch arguments "local" or "inject selftest").
#import <UIKit/UIKit.h>
#import "Bridge.h"
#import "Inject.h"
#include <pthread.h>

// ---- loopback hook test: a class of this app plays the part of a SpringBoard class ----
@interface RLTestObj : NSObject
- (NSString *)greet:(NSString *)name times:(NSInteger)n;
- (CGRect)grow:(CGRect)r by:(double)d;
- (id)pass:(id)view;
@end
@implementation RLTestObj
- (NSString *)greet:(NSString *)name times:(NSInteger)n { NSMutableString *s = [NSMutableString string]; for (NSInteger i = 0; i < n; i++) [s appendFormat:@"hi %@ ", name]; return s; }
- (CGRect)grow:(CGRect)r by:(double)d { return CGRectInset(r, -d, -d); }
- (id)pass:(id)view { return view; }
@end
// ---- a class that plays a SpringBoard class for the tweak-style self test (tools/selftest/Tweak.x) ----
@interface RLTestTarget : NSObject
@property (nonatomic, copy) NSString *name;
@property (nonatomic) int total;
@end
@implementation RLTestTarget
+ (NSInteger)twice:(NSInteger)x { return 2 * x; }
- (instancetype)initWithName:(NSString *)name { if ((self = [super init])) _name = [name copy]; return self; }
- (void)run:(void (^)(NSString *word, BOOL *stop))block count:(int)n { BOOL stop = NO; for (int i = 0; i < n && !stop; i++) block([NSString stringWithFormat:@"w%d", i], &stop); }
- (BOOL)fill:(NSError **)error rect:(CGRect *)rect { if (error) *error = [NSError errorWithDomain:@"st" code:7 userInfo:nil]; if (rect) *rect = CGRectMake(1, 2, 3, 4); return YES; }
- (void (^)(int))adder { return ^(int x) { self.total += x; }; }
@end
extern int st_run(void);
extern void MSHookMessageEx(Class cls, SEL sel, IMP imp, IMP *result);
static NSString *(*orig_greet)(id, SEL, NSString *, NSInteger); static CGRect (*orig_grow)(id, SEL, CGRect, double); static id (*orig_pass)(id, SEL, id);
static NSString *hook_greet(id self, SEL _cmd, NSString *name, NSInteger n) {
    NSString *o = orig_greet(self, _cmd, [name uppercaseString], n + 1);
    return [NSString stringWithFormat:@"[hooked %@ on main=%d] %@", NSStringFromClass([name class]), (int)pthread_main_np(), o];
}
static CGRect hook_grow(id self, SEL _cmd, CGRect r, double d) { CGRect o = orig_grow(self, _cmd, r, d * 2); o.origin.x += 1000; return o; }
static id hook_pass(id self, SEL _cmd, id view) { [(UILabel *)view setText:[[(UILabel *)view text] stringByAppendingString:@"+hook"]]; return orig_pass(self, _cmd, view); }
static void hook_test(void) {
    MSHookMessageEx(RLTestObj.class, @selector(greet:times:), (IMP)hook_greet, (IMP *)&orig_greet);
    MSHookMessageEx(RLTestObj.class, @selector(grow:by:), (IMP)hook_grow, (IMP *)&orig_grow);
    MSHookMessageEx(RLTestObj.class, @selector(pass:), (IMP)hook_pass, (IMP *)&orig_pass);
    __block NSString *g = nil; __block CGRect r = CGRectZero; __block NSString *lt = nil; __block BOOL same = NO; __block double ms = 0;
    dispatch_sync(dispatch_get_main_queue(), ^{ RLTestObj *o = [RLTestObj new]; UILabel *l = [UILabel new]; l.text = @"label";
        double t0 = CFAbsoluteTimeGetCurrent(); g = [o greet:@"ipad" times:1]; ms = (CFAbsoluteTimeGetCurrent() - t0) * 1000;
        r = [o grow:CGRectMake(10, 20, 30, 40) by:1.5]; same = [o pass:l] == l; lt = l.text; });
    rl_log(@"[TEST] hooked greet: \"%@\" (%.1f ms)", g, ms);
    rl_log(@"[TEST] hooked grow: {%.1f, %.1f, %.1f, %.1f} (expected {1007.0, 17.0, 36.0, 46.0})", r.origin.x, r.origin.y, r.size.width, r.size.height);
    rl_log(@"[TEST] hooked pass: same object %d, label text \"%@\"", same, lt);
}

// views come and go on the main thread while they are searched (#99: SpringBoard ended on an index past the end)
@interface RLRaceView : UIView
@end
@implementation RLRaceView
@end
static void race_test(void) {
    __block UIView *box; __block NSTimer *timer; NSMutableArray<UIView *> *all = [NSMutableArray array];
    dispatch_sync(dispatch_get_main_queue(), ^{
        UIWindow *w = nil; for (UIWindowScene *sc in UIApplication.sharedApplication.connectedScenes) if ([sc isKindOfClass:UIWindowScene.class]) w = w ?: sc.windows.firstObject;
        box = [UIView new]; box.hidden = YES; [w addSubview:box]; for (int i = 0; i < 12; i++) { UIView *v = [RLRaceView new]; [all addObject:v]; [box addSubview:v]; }
        timer = [NSTimer timerWithTimeInterval:0.001 repeats:YES block:^(NSTimer *t) {
            UIView *v = all[arc4random_uniform((uint32_t)all.count)], *o = all[arc4random_uniform((uint32_t)all.count)]; NSInteger n = box.subviews.count;
            switch (arc4random_uniform(8)) {
                case 0: [box insertSubview:v atIndex:0]; break;
                case 1: if (v.superview == box) [box bringSubviewToFront:v]; break;
                case 2: if (v.superview == box) [box sendSubviewToBack:v]; break;
                case 3: if (n > 1) [box exchangeSubviewAtIndex:0 withSubviewAtIndex:n - 1]; break;
                case 4: @autoreleasepool { UIView *in = [UIView new]; [box addSubview:in]; [in addSubview:v]; if (o != v) [in addSubview:o]; } break;      // into a view of its own
                case 5: @autoreleasepool { for (UIView *in in box.subviews) if (![in isKindOfClass:RLRaceView.class]) { [in removeFromSuperview]; break; } } break;     // that view goes, with what is in it
                default: if (v.superview) [v removeFromSuperview]; else [box addSubview:v]; } }];
        [NSRunLoop.mainRunLoop addTimer:timer forMode:NSRunLoopCommonModes]; });
    double t0 = CFAbsoluteTimeGetCurrent(); int turns = 0; unsigned long most = 0, least = 99;
    while (CFAbsoluteTimeGetCurrent() - t0 < 5) @autoreleasepool { unsigned long n = rl_find_views("RLRaceView").count; most = MAX(most, n); least = MIN(least, n); turns++; }
    dispatch_sync(dispatch_get_main_queue(), ^{ [timer invalidate]; [box removeFromSuperview]; });
    rl_log(@"[TEST] ok   views searched %d times while they come and go: %lu to %lu found, %.1f ms each", turns, least, most, (CFAbsoluteTimeGetCurrent() - t0) * 1000 / MAX(1, turns));
}

void rl_selftest(void) {
    if (g_inj_local) { extern int inj_signer_selftest(void); inj_signer_selftest(); hook_test(); race_test(); }
    @autoreleasepool {
        double t0 = CFAbsoluteTimeGetCurrent(); for (int i = 0; i < 200; i++) rl_c("getpid", 0);
        rl_log(@"[TEST] 200 calls on the main queue: %.1f ms each", (CFAbsoluteTimeGetCurrent() - t0) * 5);
        id app = [(id)rl_getClass("UIApplication") sharedApplication];
        rl_log(@"[TEST] process %llu, app object %@", rl_c("getpid", 0), app);
        NSString *bid = [[(id)rl_getClass("NSBundle") mainBundle] bundleIdentifier]; rl_log(@"[TEST] bundle id: %@", bid);
        CGRect b = [[(id)rl_getClass("UIScreen") mainScreen] bounds]; CGFloat sc = [[(id)rl_getClass("UIScreen") mainScreen] scale];
        rl_log(@"[TEST] screen %.0f x %.0f @%.0fx", b.size.width, b.size.height, sc);
        id font = [(id)rl_getClass("UIFont") systemFontOfSize:17 weight:UIFontWeightSemibold]; rl_log(@"[TEST] remote font: %@ pointSize %.1f", font, [(UIFont *)font pointSize]);
        NSAttributedString *as = [[NSAttributedString alloc] initWithString:@"h\u00e9llo" attributes:@{ NSFontAttributeName: [UIFont systemFontOfSize:9] }];
        id lbl = [[(id)rl_getClass("UILabel") alloc] init]; [(UILabel *)lbl setAttributedText:as]; [(UILabel *)lbl setNumberOfLines:2];
        rl_log(@"[TEST] label made there: text \"%@\" lines %ld alignment %ld", [(UILabel *)lbl text], (long)[(UILabel *)lbl numberOfLines], (long)[(UILabel *)lbl textAlignment]);
    }
    {   // a block of a tweak that lets an exception out must not end this app (rl_guard, RLTweak.h)
        extern dispatch_block_t rl_guard(dispatch_block_t block); __block int ran = 0;
        rl_guard(^{ ran = 1; [NSException raise:@"RLSelfTest" format:@"thrown on purpose"]; ran = 2; })();
        rl_log(@"[TEST] %s guarded block: the exception stayed inside (ran %d, expected 1)", ran == 1 ? "ok  " : "FAIL", ran); }
    if (g_inj_local) {      // what one hook costs the target: a hooked class method that calls %orig (one call back), timed on the target's main thread
        __block double per = 0; __block NSInteger sum = 0; int N = 2000;
        dispatch_sync(dispatch_get_main_queue(), ^{ uint64_t t0 = clock_gettime_nsec_np(CLOCK_UPTIME_RAW); for (int i = 0; i < N; i++) sum += [RLTestTarget twice:i]; per = (clock_gettime_nsec_np(CLOCK_UPTIME_RAW) - t0) / 1e3 / N; });
        rl_log(@"[TEST] %s hook round trip: %d hooked calls with %%orig, %.0f us each on the target's side (sum %ld)", sum == (NSInteger)N * (N - 1) + N ? "ok  " : "FAIL", N, per, (long)sum);
    }
    if (g_inj_local) {      // this app "dies" while a hooked call comes in: the target must carry on with its own code by itself
        extern void rl_test_freeze(int on); extern void rl_test_dump(void); __block NSInteger v1 = 0, v2 = 0; __block int finished = 0; rl_test_freeze(1); double tf = CFAbsoluteTimeGetCurrent();
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 9 * NSEC_PER_SEC), dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{ if (!finished) { rl_log(@"[TEST] FAIL dead-man switch: the waiting call was not resumed within 9 s"); rl_test_dump(); } });
        dispatch_sync(dispatch_get_main_queue(), ^{ v1 = [RLTestTarget twice:20]; }); double waited = CFAbsoluteTimeGetCurrent() - tf; finished = 1;
        rl_test_freeze(0); sleep(3); dispatch_sync(dispatch_get_main_queue(), ^{ v2 = [RLTestTarget twice:20]; });
        rl_log(@"[TEST] %s dead-man switch: the call that was waiting got the original after %.1f s (%ld, expected 40); back alive the hook answers again (%ld, expected 41)", v1 == 40 && v2 == 41 ? "ok  " : "FAIL", waited, (long)v1, (long)v2);
    }
    if (g_inj_local || [NSProcessInfo.processInfo.arguments containsObject:@"pumpcount"]) {      // does the target run every pump turn exactly once?
        for (int which = 0; which < 2; which++) { Pump *p = which ? &g_pumpB : &g_pumpA; uint64_t fn = pump_sym("OSAtomicIncrement32") ? pump_fn("OSAtomicIncrement32") : 0, t; if (!fn) { rl_log(@"[TEST] pump turn count: OSAtomicIncrement32 not found"); break; }
            // (the background pump is shared with the exception server, a turn there can wait a second: fewer turns)
            volatile int32_t *c = pump_scratch(p, 16, &t); *c = 0; int N = which ? 30 : g_inj_local ? 40000 : 20000;
            for (int i = 0; i < N; i++) { uint64_t a[8] = { t }; pump_callv(p, fn, a, 0); if (i % 3 == 0) usleep(i % 7 * 300); }
            int32_t at_end = *c; volatile uint8_t *dirty = (volatile uint8_t *)c + 8;
            for (int i = 0; i < 80; i++) { *dirty = (uint8_t)i; usleep(100000); }       // 8 s without a trigger while the mapping is written
            int32_t later = *c;
            rl_log(@"[TEST] %s pump %s: %d turns sent, the target ran %d (%d more during 8 s without a trigger)", later == N ? "ok  " : "FAIL", p->name, N, at_end, later - at_end); }
    }
    if (0 && g_inj_local) {      // (disabled: thread_abort of the waiting thread ends in SIGBUS at the fake return address - the kernel
        // passes an aborted exception on to the UNIX signal path, it does not raise it again)
        // the kernel gives up an exception exchange (here: thread_abort of the waiting thread) while the hook code
        // runs: the reply is refused, the thread runs into the same fault again and must get the same answer
        extern int g_test_abort_next; extern int rl_test_resent(void); __block NSInteger v = 0; int before = rl_test_resent(); g_test_abort_next = 1;
        dispatch_sync(dispatch_get_main_queue(), ^{ v = [RLTestTarget twice:20]; });
        rl_log(@"[TEST] %s aborted exchange: the hooked call returned %ld (expected 41), replies sent again: %d", v == 41 && rl_test_resent() > before ? "ok  " : v == 41 ? "note" : "FAIL", (long)v, rl_test_resent() - before);
    }
    if (!rl_hooks_available()) { rl_log(@"[TEST] no gate: the tweak-style self test is skipped"); return; }
    double t0 = CFAbsoluteTimeGetCurrent(); int bad = st_run(); rl_log(@"[TEST] tweak-style self test: %d failed checks, %.2f s", bad, CFAbsoluteTimeGetCurrent() - t0);
}
