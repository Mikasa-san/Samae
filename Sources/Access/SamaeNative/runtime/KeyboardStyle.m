//  KeyboardStyle.m - the look of the keyboard in all apps (tweak KeyboardStyle).
//
//  Every app draws its own keys, but not into its own window: InputUI, a process of iOS, shows them in a window of its own that
//  is there for good. What is set on that window counts for the keyboard of every app and stays until InputUI ends, with
//  or without jinsb running. The tree there: window > root > inner > (the app's keys, new with every keyboard).
//    black:    a filter on inner lowers the brightness until the background is black.
//    picture:  a view above inner, drawn only where the keyboard is (sourceAtop), at half strength; the filters on root
//              double the result, which gives keys + picture: white letters stay white.
//  In light mode the keys are inverted first, so that the letters are white there too.
#import <UIKit/UIKit.h>
#import "AppInject.h"
#import "Bridge.h"
#import "Prefs.h"

static NSString *const KS = @"KeyboardStyle";
static NSString *folder(void) {
    NSString *d = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"Keyboard"];
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil]; return d;
}
NSArray<NSString *> *jinsb_keyboard_pictures(void) {
    NSMutableArray *a = [NSMutableArray arrayWithObject:@"None"];
    for (NSString *n in [[NSFileManager.defaultManager contentsOfDirectoryAtPath:folder() error:nil] sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)])
        if (![n hasPrefix:@"."] && [@[ @"png", @"jpg", @"jpeg", @"heic", @"webp" ] containsObject:n.pathExtension.lowercaseString]) [a addObject:n];
    return a;
}
// small enough for one transfer (Bridge.m takes strings up to its scratch area)
static NSString *picture(NSString *name) {
    UIImage *i = [UIImage imageWithContentsOfFile:[folder() stringByAppendingPathComponent:name.lastPathComponent]]; if (!i || i.size.width < 1 || i.size.height < 1) return nil;
    for (CGFloat side = 1400; side > 300; side *= 0.8) {
        CGFloat k = MIN(1, side / MAX(i.size.width, i.size.height)); CGSize s = CGSizeMake(MAX(1, round(i.size.width * k)), MAX(1, round(i.size.height * k)));
        UIGraphicsImageRendererFormat *f = [UIGraphicsImageRendererFormat new]; f.scale = 1; f.opaque = YES;
        NSData *d = [[[UIGraphicsImageRenderer alloc] initWithSize:s format:f] JPEGDataWithCompressionQuality:0.8 actions:^(UIGraphicsImageRendererContext *c) { [i drawInRect:CGRectMake(0, 0, s.width, s.height)]; }];
        if (d.length && d.length < 170000) return [d base64EncodedStringWithOptions:0];
    }
    return nil;
}
static BOOL rgb(NSString *hex, double c[3]) {
    NSString *h = [[hex stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet] stringByReplacingOccurrencesOfString:@"#" withString:@""]; unsigned v = 0;
    NSScanner *s = [NSScanner scannerWithString:h]; if (h.length != 6 || ![s scanHexInt:&v] || !s.atEnd) return NO;
    c[0] = (v >> 16 & 255) / 255.0; c[1] = (v >> 8 & 255) / 255.0; c[2] = (v & 255) / 255.0; return YES;
}

static NSString *const kScript = @"(function (o) {"
    "function flt(n, k, v) { var f = cls('CAFilter').filterWithType_(n); if (k) f.setValue_forKey_(v, k); return f; }"
    "function col(c) { return cls('UIColor').colorWithRed_green_blue_alpha_(c[0], c[1], c[2], 1); }"
    "var ws = cls('UIWindow').allWindowsIncludingInternalWindows_onlyVisibleWindows_(true, false), n = 0, image = null;"
    "if (o.data) { var d = cls('NSData').alloc().initWithBase64EncodedString_options_(o.data, 0); image = d ? cls('UIImage').imageWithData_(d) : null; if (!image) return 'the picture could not be read'; }"
    "for (var i = 0; i < ws.length; i++) {"
    "  if (('' + ws[i].class().description()).indexOf('KeyboardInputRehosting') < 0) continue;"
    "  var root = ws[i].subviews()[0]; if (!root) continue; var old = root.viewWithTag_(0x4a4b); if (old) old.removeFromSuperview();"
    "  var inner = root.subviews()[0]; if (!inner) continue; n++;"
    "  var light = root.traitCollection().userInterfaceStyle() == 1, first = light ? [flt('colorInvert'), flt('colorHueRotate', 'inputAngle', Math.PI)] : [];"
    "  if (o.look == 'off') { inner.layer().setFilters_(null); root.layer().setFilters_(null); continue; }"
    "  if (o.look == 'black') { first.push(flt('colorBrightness', 'inputAmount', light ? -0.18 : -0.14));"
    "    inner.layer().setFilters_(first); root.layer().setFilters_(null); continue; }"
    "  var f = root.bounds(), w = f[2], h = f[3], k = h > w ? 0.46 : 0.6;"        // (tall enough for the row of suggestions)
    "  var box = cls('UIView').alloc().initWithFrame_([0, 0, w, h]); box.setTag_(0x4a4b); box.setUserInteractionEnabled_(false); box.setAutoresizingMask_(18); box.setBackgroundColor_(cls('UIColor').blackColor());"
    "  var p = image ? cls('UIImageView').alloc().initWithImage_(image) : cls('UIView').alloc().init(); p.setFrame_([0, h * (1 - k), w, h * k]); p.setAutoresizingMask_(2 | 8 | 16); p.setContentMode_(2); p.setClipsToBounds_(true);"
    "  if (!image) p.setBackgroundColor_(col(o.color)); p.setAlpha_(1 - o.dim); box.addSubview_(p); root.addSubview_(box);"
    "  box.layer().setAllowsHitTesting_(false); p.layer().setAllowsHitTesting_(false);"       // else iOS gives the touches to InputUI and no key works (#109)
    "  box.layer().setCompositingFilter_('sourceAtop'); box.setAlpha_(0.5); first.push(flt('colorBrightness', 'inputAmount', light ? -0.1 : -0.08)); inner.layer().setFilters_(first);"
    "  root.layer().setFilters_([flt('colorContrast', 'inputAmount', 2), flt('colorBrightness', 'inputAmount', 0.5)]);"
    "} return n + ' window(s)'; })";

static dispatch_queue_t queue(void) { static dispatch_queue_t q; static dispatch_once_t once; dispatch_once(&once, ^{ q = dispatch_queue_create("rl.keyboard", DISPATCH_QUEUE_SERIAL); }); return q; }
void keyboard_style_apply(void) {
    dispatch_async(queue(), ^{ @autoreleasepool {
        if (!app_is_running_tweaks(KeyboardApp)) return;
        NSString *look = prefs_get(KS, @"look"), *name = prefs_get(KS, @"picture"); NSMutableDictionary *o = [NSMutableDictionary dictionary]; double c[3];
        o[@"dim"] = @(MIN(MAX([prefs_get(KS, @"dim") doubleValue] / 100, 0), 1)); o[@"look"] = @"black";
        if ([look isEqualToString:@"As in iOS"]) o[@"look"] = @"off";
        else if ([look isEqualToString:@"Colour"]) { if (rgb(prefs_get(KS, @"color"), c)) { o[@"look"] = @"over"; o[@"color"] = @[ @(c[0]), @(c[1]), @(c[2]) ]; } else rl_log(@"[KEYBOARD] the colour is not six hex digits: black is used"); }
        else if ([look isEqualToString:@"Picture"]) { NSString *d = [name isEqualToString:@"None"] ? nil : picture(name); if (d) { o[@"look"] = @"over"; o[@"data"] = d; } else rl_log(@"[KEYBOARD] no picture chosen, or it cannot be read: black is used"); }
        NSString *json = [[NSString alloc] initWithData:[NSJSONSerialization dataWithJSONObject:o options:0 error:nil] encoding:NSUTF8StringEncoding];
        rl_log(@"[KEYBOARD] %@: %@", o[@"look"], app_eval_in(KeyboardApp, [NSString stringWithFormat:@"%@(%@)", kScript, json]));
    } });
}
// The way in needs a keyboard on the screen for a moment, so this app has to be in front. InputUI may be ended by iOS; it is
// entered again when the app comes to the front, once.
static void go(void) {
    static int tries; static BOOL busy; if (busy || UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
    if (app_is_running_tweaks(KeyboardApp)) { keyboard_style_apply(); return; }
    if (tries >= 2) return; tries++; busy = YES;
    app_inject(KeyboardApp, ^(NSString *error) { busy = NO; if (!error) keyboard_style_apply(); });
}
void keyboard_style_start(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) { go(); }];
        go(); });
}
