//  Fonts.m - fonts for the tweak Fonts: some that iOS has, and the files in Documents/Fonts.
//
//  A file is not installed: its bytes go into SpringBoard's memory and CoreText makes a font of them there. The files may be
//  single fonts or a folder with a family; of a family the regular and the bold one are used.
#import <UIKit/UIKit.h>
#import "Bridge.h"
#import "Pump.h"

static NSDictionary<NSString *, NSArray<NSString *> *> *own(void) {
    return @{ @"American Typewriter": @[ @"AmericanTypewriter", @"AmericanTypewriter-Bold" ], @"Avenir Next": @[ @"AvenirNext-Medium", @"AvenirNext-Bold" ], @"Chalkboard": @[ @"ChalkboardSE-Regular", @"ChalkboardSE-Bold" ],
              @"Futura": @[ @"Futura-Medium", @"Futura-Bold" ], @"Georgia": @[ @"Georgia", @"Georgia-Bold" ], @"Gill Sans": @[ @"GillSans", @"GillSans-Bold" ], @"Helvetica Neue": @[ @"HelveticaNeue", @"HelveticaNeue-Bold" ],
              @"Marker Felt": @[ @"MarkerFelt-Thin", @"MarkerFelt-Wide" ], @"Menlo": @[ @"Menlo-Regular", @"Menlo-Bold" ], @"Noteworthy": @[ @"Noteworthy-Light", @"Noteworthy-Bold" ], @"Rounded": @[ @"ArialRoundedMTBold", @"ArialRoundedMTBold" ] };
}
static NSString *folder(void) {
    NSString *d = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"Fonts"];
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil]; return d;
}
static NSArray<NSString *> *files(NSString *name) {        // the font files of a choice: itself, or those in the folder
    NSString *p = [folder() stringByAppendingPathComponent:name.lastPathComponent]; BOOL dir = NO; NSArray *kinds = @[ @"ttf", @"otf", @"ttc" ];
    if (![NSFileManager.defaultManager fileExistsAtPath:p isDirectory:&dir]) return @[];
    if (!dir) return [kinds containsObject:p.pathExtension.lowercaseString] ? @[ p ] : @[];
    NSMutableArray *a = [NSMutableArray array];
    for (NSString *n in [[NSFileManager.defaultManager contentsOfDirectoryAtPath:p error:nil] sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)])
        if (![n hasPrefix:@"."] && [kinds containsObject:n.pathExtension.lowercaseString]) [a addObject:[p stringByAppendingPathComponent:n]];
    return a;
}
NSArray<NSString *> *jinsb_font_options(void) {
    NSMutableArray *a = [NSMutableArray arrayWithObject:@"None"];
    for (NSString *n in [[NSFileManager.defaultManager contentsOfDirectoryAtPath:folder() error:nil] sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)]) if (![n hasPrefix:@"."] && files(n).count) [a addObject:n];
    for (NSString *n in [own().allKeys sortedArrayUsingSelector:@selector(compare:)]) if (![a containsObject:n]) [a addObject:n];
    return a;
}
static NSString *pick(NSArray<NSString *> *all, BOOL bold) {
    NSString *best = nil; int top = -100;
    for (NSString *p in all) { NSString *n = p.lastPathComponent.lowercaseString; int s = 0;
        if ([n containsString:@"italic"] || [n containsString:@"oblique"]) s -= 20;
        if ([n containsString:@"condensed"]) s -= 5;
        if (bold) s += [n containsString:@"semibold"] || [n containsString:@"demibold"] ? 9 : [n containsString:@"bold"] ? 10 : [n containsString:@"medium"] ? 4 : 0;
        else s += [n containsString:@"regular"] ? 10 : [n containsString:@"medium"] ? 6 : [n containsString:@"bold"] || [n containsString:@"black"] || [n containsString:@"heavy"] || [n containsString:@"light"] || [n containsString:@"thin"] ? -5 : 3;
        if (s > top) { top = s; best = p; } }
    return best;
}
static id descriptor(NSString *path) {      // CTFontDescriptor in SpringBoard, made of the file's bytes
    static NSMutableDictionary *kept; static dispatch_once_t once; dispatch_once(&once, ^{ kept = [NSMutableDictionary dictionary]; });
    @synchronized (kept) {
        if (kept[path]) return kept[path] == NSNull.null ? nil : kept[path]; kept[path] = NSNull.null;
        NSData *d = [NSData dataWithContentsOfFile:path options:NSDataReadingMappedIfSafe error:nil]; if (d.length < 1000 || d.length > 40 << 20) return nil;
        uint64_t all = rl_m_retained(rl_class("NSMutableData"), "dataWithCapacity:", 1, (uint64_t)d.length); if (!all) return nil;
        for (NSUInteger at = 0; at < d.length; at += 0x20000) { @autoreleasepool { NSMutableArray *owned = [NSMutableArray array];
            rl_m(all, "appendData:", 1, rl_export([d subdataWithRange:NSMakeRange(at, MIN(0x20000, d.length - at))], owned)); rl_release_owned(owned); } }
        uint64_t font = rl_m(all, "length", 0) == d.length ? rl_c("CTFontManagerCreateFontDescriptorFromData", 1, all) : 0; rl_release_later(all);
        rl_log(@"[Fonts] %@: %lu KB, %@", path.lastPathComponent, (unsigned long)d.length >> 10, font ? @"read" : @"not a font CoreText can read"); if (!font) return nil;
        return kept[path] = rl_import(font, 1, 1);
    }
}
UIFont *samae_font(NSString *choice, BOOL bold, CGFloat size) {
    if (!choice.length || !g_rl_ready) return nil; id fonts = (id)rl_getClass("UIFont"); NSArray *names = own()[choice], *list = files(choice);
    if (list.count) { id d = descriptor(pick(list, bold)); return d ? [fonts fontWithDescriptor:d size:size] : nil; }
    return names ? [fonts fontWithName:names[bold] size:size] : nil;
}
