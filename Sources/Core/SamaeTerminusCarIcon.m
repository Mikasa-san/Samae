// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusCarIcon.m — 见 SamaeTerminusCarIcon.h。私有 CoreUI，selector 对 iOS 27.2.1 CoreUI
//  二进制逐个核过（/Volumes/DATA/ios2721/.../CoreUI）。[CALIBRATE] = 需真机验证行为。
//
//  读取用非可变 CUIStructuredThemeStore + CUICommonAssetStorage（实测只有它们的
//  -initWithPath: 会绑定存储）。AppIcon 是 MultiSized Image Set，写入链路待在诊断页
//  真机定位到真实位图键后再实现（见 SamaeTerminusCarIconBuildPatched）。
//

#import "SamaeTerminusCarIcon.h"
#import <UIKit/UIKit.h>

// MARK: - 私有 CoreUI 接口（仅声明已确认存在的 selector）

typedef struct { unsigned short identifier; unsigned short value; } SamaeTerminusRenditionKeyToken;

@interface SamaeTerminusCUIThemeRendition : NSObject
- (CGImageRef)unslicedImage;    // 取尺寸用（CUIThemeRendition 无 pixelWidth/Height）
- (CGImageRef)uncroppedImage;
- (double)scale;
- (NSString *)name;
@end

// 读取用非可变 CUIStructuredThemeStore：实测只有它的 -initWithPath: 会真正绑定存储并
// 填充 allImageNames；可变子类 CUIMutableStructuredThemeStore 的 -initWithPath: 不绑定
// （allImageNames 返回 0）。
@interface SamaeTerminusCUIStructuredThemeStore : NSObject
- (instancetype)initWithPath:(NSString *)path;
- (NSArray<NSString *> *)allImageNames;
- (NSArray *)imagesWithName:(NSString *)name;                 // -> [CUIThemeRendition]
@end

// 读取 rendition 名字清单（AppIcon 这类 MultiSized Image Set 也会出现在这里）。
@interface SamaeTerminusCUICommonAssetStorage : NSObject
- (instancetype)initWithPath:(NSString *)path;
- (NSArray<NSString *> *)allRenditionNames;
@end

// 写入：可变结构化 store + 其底层 common storage。真机 iOS 27 行为以设备日志为准。
@interface SamaeTerminusCUIMutableStructuredThemeStore : NSObject
- (instancetype)initWithPath:(NSString *)path;
- (NSArray<NSString *> *)allImageNames;
- (BOOL)insertCGImage:(CGImageRef)image withName:(NSString *)name andDescription:(id)desc;
- (id)store;
@end
@interface SamaeTerminusCUIMutableCommonAssetStorage : NSObject
- (BOOL)writeToDiskAndCompact:(BOOL)compact;
@end

// MARK: - 日志

static SamaeTerminusCarLogBlock gLog = nil;
void SamaeTerminusCarIconSetLog(SamaeTerminusCarLogBlock log) { gLog = [log copy]; }
static void CarLog(NSString *fmt, ...) {
    if (!gLog) return;
    va_list ap; va_start(ap, fmt);
    NSString *s = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    gLog(s);
}
static id Fail(NSString **out, NSString *msg) { if (out) *out = msg; CarLog(@"err: %@", msg); return nil; }

// MARK: - 可用性

static Class StructuredStoreClass(void) { return NSClassFromString(@"CUIStructuredThemeStore"); }
static Class CommonStoreClass(void) { return NSClassFromString(@"CUICommonAssetStorage"); }

BOOL SamaeTerminusCarIconCoreUIAvailable(void) { return StructuredStoreClass() && CommonStoreClass(); }

// MARK: - Installed app bundle roots

// User apps and removable system apps live in the UUID containers. A
// non-removable system app such as Settings (Preferences.app) lives directly
// in /Applications; a few system apps live in /System/Applications. Keep the
// container roots first so an installed or updated copy wins when the same
// bundle also exists in the system folders.
static NSArray<NSString *> *CarIconContainerRoots(void) {
    return @[@"/private/var/containers/Bundle/Application",
             @"/var/containers/Bundle/Application"];
}

static NSArray<NSString *> *CarIconApplicationRoots(void) {
    return [CarIconContainerRoots() arrayByAddingObjectsFromArray:
            @[@"/Applications", @"/System/Applications"]];
}

// Enumerate both a direct .app entry (the /Applications layout) and an app
// inside a UUID container. Missing or unreadable roots are ignored.
static NSArray<NSString *> *CarIconApplicationBundles(NSArray<NSString *> *roots) {
    NSMutableArray<NSString *> *bundles = [NSMutableArray array];
    NSFileManager *fm = NSFileManager.defaultManager;
    for (NSString *root in roots) {
        for (NSString *entry in [fm contentsOfDirectoryAtPath:root error:nil]) {
            NSString *base = [root stringByAppendingPathComponent:entry];
            if ([entry hasSuffix:@".app"]) {
                [bundles addObject:base];
                continue;
            }
            for (NSString *inner in [fm contentsOfDirectoryAtPath:base error:nil]) {
                if ([inner hasSuffix:@".app"])
                    [bundles addObject:[base stringByAppendingPathComponent:inner]];
            }
        }
    }
    return bundles;
}

// MARK: - 取 app 当前图标（私有 UIImage API）

// 找 bundleID 对应的 .app 目录（需 KRW 活跃）。
static NSString *SamaeTerminusAppBundleDir(NSString *bundleID) {
    for (NSString *app in CarIconApplicationBundles(CarIconApplicationRoots())) {
        NSDictionary *info = [NSDictionary dictionaryWithContentsOfFile:
                              [app stringByAppendingPathComponent:@"Info.plist"]];
        if ([info[@"CFBundleIdentifier"] isEqual:bundleID]) return app;
    }
    return nil;
}

UIImage *SamaeTerminusCarIconAppIcon(NSString *bundleID) {
    if (!bundleID.length) return nil;
    // 直接从 app bundle 读散装图标 PNG（KRW 可读 /var/containers）。比私有
    // iconservices XPC API 快，且对第三方 app 同样有效。
    NSString *app = SamaeTerminusAppBundleDir(bundleID);
    if (app) {
        NSMutableArray<NSString *> *bases = [NSMutableArray array];
        NSDictionary *info = [NSDictionary dictionaryWithContentsOfFile:
                              [app stringByAppendingPathComponent:@"Info.plist"]];
        NSArray *primary = info[@"CFBundleIcons"][@"CFBundlePrimaryIcon"][@"CFBundleIconFiles"];
        if ([primary isKindOfClass:NSArray.class]) [bases addObjectsFromArray:primary];
        NSArray *legacy = info[@"CFBundleIconFiles"];
        if ([legacy isKindOfClass:NSArray.class]) [bases addObjectsFromArray:legacy];
        [bases addObjectsFromArray:@[@"AppIcon60x60", @"AppIcon76x76", @"AppIcon", @"Icon"]];
        NSFileManager *fm = NSFileManager.defaultManager;
        // 优先大尺寸/高倍图：对每个 base 依次试 @3x/@2x/普通/~ipad。
        for (NSString *suffix in @[@"@3x.png", @"@2x.png", @".png", @"@2x~ipad.png", @"~ipad@2x.png"]) {
            for (NSString *base in [bases reverseObjectEnumerator]) {  // 列表末项通常最大
                NSString *p = [app stringByAppendingPathComponent:
                               [base stringByAppendingString:suffix]];
                if ([fm fileExistsAtPath:p]) {
                    UIImage *img = [UIImage imageWithContentsOfFile:p];
                    if (img) return img;
                }
            }
        }
    }
    // 回退：私有 iconservices API（系统 app 可用，第三方可能失败）。
    SEL sel = NSSelectorFromString(@"_applicationIconImageForBundleIdentifier:format:scale:");
    if ([UIImage respondsToSelector:sel]) {
        typedef UIImage *(*Fn)(id, SEL, NSString *, int, CGFloat);
        Fn fn = (Fn)[UIImage methodForSelector:sel];
        @try { return fn(UIImage.class, sel, bundleID, 2, UIScreen.mainScreen.scale); }
        @catch (__unused NSException *e) {}
    }
    return nil;
}

// MARK: - 枚举已安装 app

NSArray<NSDictionary *> *SamaeTerminusCarIconListApps(void) {
    NSFileManager *fm = NSFileManager.defaultManager;
    NSMutableArray *out = [NSMutableArray array];
    NSMutableSet *seen = [NSMutableSet set];
    for (NSString *app in CarIconApplicationBundles(CarIconApplicationRoots())) {
        NSDictionary *plist = [NSDictionary dictionaryWithContentsOfFile:
                               [app stringByAppendingPathComponent:@"Info.plist"]];
        NSString *bid = plist[@"CFBundleIdentifier"];
        if (![bid isKindOfClass:NSString.class] || !bid.length || [seen containsObject:bid]) continue;
        [seen addObject:bid];
        NSString *name = plist[@"CFBundleDisplayName"];
        if (![name isKindOfClass:NSString.class] || !name.length) name = plist[@"CFBundleName"];
        if (![name isKindOfClass:NSString.class] || !name.length) name = bid;
        BOOL hasCar = [fm fileExistsAtPath:[app stringByAppendingPathComponent:@"Assets.car"]];
        [out addObject:@{ @"bundleID": bid, @"name": name, @"hasCar": @(hasCar) }];
    }
    CarLog(@"list apps: %lu", (unsigned long)out.count);
    return out;
}

// MARK: - 定位 app 的 .app 目录（散装图标方案用，不要求 CAR）

NSString *SamaeTerminusAppBundlePath(NSString *bundleID) {
    for (NSString *app in CarIconApplicationBundles(CarIconApplicationRoots())) {
        NSDictionary *plist = [NSDictionary dictionaryWithContentsOfFile:
                               [app stringByAppendingPathComponent:@"Info.plist"]];
        NSString *bid = plist[@"CFBundleIdentifier"];
        if ([bid isKindOfClass:NSString.class] && [bid isEqualToString:bundleID]) {
            CarLog(@"bundle path for %@: %@", bundleID, app);
            return app;
        }
    }
    CarLog(@"bundle path for %@: not found", bundleID);
    return nil;
}

// MARK: - 定位 app 的 Assets.car + 图标名

NSString *SamaeTerminusCarIconLocate(NSString *bundleID, NSString **iconNameOut, NSString **failure) {
    NSFileManager *fm = NSFileManager.defaultManager;
    for (NSString *app in CarIconApplicationBundles(CarIconApplicationRoots())) {
        NSDictionary *plist = [NSDictionary dictionaryWithContentsOfFile:
                               [app stringByAppendingPathComponent:@"Info.plist"]];
        if (![plist[@"CFBundleIdentifier"] isEqual:bundleID]) continue;
        NSString *car = [app stringByAppendingPathComponent:@"Assets.car"];
        if (![fm fileExistsAtPath:car]) {
            return Fail(failure, @"The app has no Assets.car (its icon may be a loose PNG).");
        }
        if (iconNameOut) {
            NSString *name = plist[@"CFBundleIcons"][@"CFBundlePrimaryIcon"][@"CFBundleIconName"];
            if (!name.length) name = plist[@"CFBundleIconName"];
            *iconNameOut = name.length ? name : @"AppIcon";
        }
        CarLog(@"located %@ -> %@", bundleID, car);
        return car;
    }
    return Fail(failure, [NSString stringWithFormat:@"No installed app with bundle ID %@ was found.", bundleID]);
}

// MARK: - 读 rendition 概况（每个 scale 一项）

static CGSize RendSize(SamaeTerminusCUIThemeRendition *r) {
    CGImageRef img = [r unslicedImage] ?: [r uncroppedImage];
    return img ? CGSizeMake(CGImageGetWidth(img), CGImageGetHeight(img)) : CGSizeZero;
}

NSArray<NSDictionary *> *SamaeTerminusCarIconInspect(NSString *carPath, NSString *iconName, NSString **failure) {
    if (!SamaeTerminusCarIconCoreUIAvailable()) return Fail(failure, @"CoreUI is unavailable.");
    // 读取用非可变 CUIStructuredThemeStore（见接口注释）。
    SamaeTerminusCUIStructuredThemeStore *store = [[StructuredStoreClass() alloc] initWithPath:carPath];
    SamaeTerminusCUICommonAssetStorage *common = [[CommonStoreClass() alloc] initWithPath:carPath];
    if (!store || !common) return Fail(failure, @"Could not open Assets.car.");

    NSArray *imageNames = [store allImageNames] ?: @[];
    NSArray *rendNames = [common allRenditionNames] ?: @[];
    BOOL hasName = [imageNames containsObject:iconName] || [rendNames containsObject:iconName];

    // AppIcon 等是 MultiSized Image Set，imagesWithName: 常返回空；仍列出能直接取到的
    // 位图 rendition，并汇总清单，便于真机上看清结构。
    NSMutableArray *out = [NSMutableArray array];
    [out addObject:@{ @"summary": [NSString stringWithFormat:
        @"Icon %@: %@ | allImageNames=%lu | allRenditionNames=%lu",
        iconName, hasName ? @"present✓" : @"not in list✗",
        (unsigned long)imageNames.count, (unsigned long)rendNames.count] }];

    int direct = 0;
    for (SamaeTerminusCUIThemeRendition *r in [store imagesWithName:iconName]) {
        CGSize s = RendSize(r);
        [out addObject:@{ @"line": [NSString stringWithFormat:@"  @%.0fx %d×%d",
                                    [r scale], (int)s.width, (int)s.height] }];
        direct++;
    }
    if (direct == 0) {
        // 列出含该名或 icon 字样的 rendition 名，供定位真实位图键。
        NSMutableArray *hints = [NSMutableArray array];
        NSString *needle = iconName.lowercaseString;
        for (NSString *n in rendNames) {
            NSString *low = n.lowercaseString;
            if ([low containsString:needle] || [low containsString:@"appicon"]) {
                [hints addObject:n];
                if (hints.count >= 12) break;
            }
        }
        [out addObject:@{ @"line": [NSString stringWithFormat:
            @"  direct bitmaps 0 (%@ is a MultiSized Image Set). Related rendition names: ", iconName] }];
        for (NSString *n in hints) [out addObject:@{ @"line": [@"    " stringByAppendingString:n] }];
    }
    CarLog(@"inspect %@: images=%lu rends=%lu direct=%d",
           iconName, (unsigned long)imageNames.count, (unsigned long)rendNames.count, direct);
    return out;
}

// MARK: - 产出补丁后的临时 car

static CGImageRef ScaledCGImage(CGImageRef src, size_t w, size_t h) CF_RETURNS_RETAINED {
    if (w == 0 || h == 0) return NULL;
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(NULL, w, h, 8, w * 4, cs,
        kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
    CGColorSpaceRelease(cs);
    if (!ctx) return NULL;
    CGContextSetInterpolationQuality(ctx, kCGInterpolationHigh);
    CGContextClearRect(ctx, CGRectMake(0, 0, w, h));
    CGContextDrawImage(ctx, CGRectMake(0, 0, w, h), src);
    CGImageRef out = CGBitmapContextCreateImage(ctx);
    CGContextRelease(ctx);
    return out;
}

NSString *SamaeTerminusCarIconBuildPatched(NSString *carPath, NSString *iconName, CGImageRef newIcon,
                                   BOOL dark, NSString **failure) {
    if (!SamaeTerminusCarIconCoreUIAvailable()) return Fail(failure, @"CoreUI is unavailable.");
    if (!newIcon) return Fail(failure, @"The new icon is empty.");
    if (dark) {
        // [TODO] 暗色需 key 层写入：appearanceIdentifierForName:@"UIAppearanceDark" 取外观 id，
        //        构带 themeAppearance 的 rendition key，CSIGenerator 编码后 setAsset:forKey:。
        //        待浅色 insertCGImage 在真机跑通后实现。
        return Fail(failure, @"Writing a dark icon is not implemented yet (it needs a key-level UIAppearanceDark appearance write).");
    }
    Class MStore = NSClassFromString(@"CUIMutableStructuredThemeStore");
    if (!MStore) return Fail(failure, @"CUIMutableStructuredThemeStore is missing.");
    NSFileManager *fm = NSFileManager.defaultManager;

    NSString *tmp = [NSTemporaryDirectory() stringByAppendingPathComponent:
                     [NSString stringWithFormat:@"samae-terminus-icon-%@.car", NSUUID.UUID.UUIDString]];
    NSError *cpErr = nil;
    if (![fm copyItemAtPath:carPath toPath:tmp error:&cpErr]) {
        return Fail(failure, [NSString stringWithFormat:@"Could not copy the car: %@", cpErr.localizedDescription]);
    }

    SamaeTerminusCUIMutableStructuredThemeStore *store = [[MStore alloc] initWithPath:tmp];
    CarLog(@"mutable store=%p allImageNames=%lu", store, (unsigned long)[store allImageNames].count);
    if (!store) { [fm removeItemAtPath:tmp error:nil]; return Fail(failure, @"Could not open the car for writing."); }

    // AppIcon 是 1024² 单图（iOS 18+ 单尺寸图标）：把新图重绘成 1024² 再 insert。
    CGImageRef scaled = ScaledCGImage(newIcon, 1024, 1024);
    if (!scaled) { [fm removeItemAtPath:tmp error:nil]; return Fail(failure, @"Could not redraw the icon."); }
    // insertCGImage:withName:andDescription:nil 会给新 rendition 造一个 scale=0 的 key，
    // CoreUI 在 -[CUIMutableThemeRendition initWithCGImage:withDescription:forKey:] 里断言
    // scale!=0（cold.2）直接 abort。而且 AppIcon 是 MultiSized Image Set，这种扁平命名
    // rendition 也不会被当成图标读取——insert-by-name 对 AppIcon 从根上不适用。
    // 这里用 @try 兜住 CoreUI 的 NSException，把它变成干净的失败而不是 SIGABRT。
    BOOL inserted = NO;
    @try {
        inserted = [store insertCGImage:scaled withName:iconName andDescription:nil];
    } @catch (NSException *ex) {
        CGImageRelease(scaled);
        [fm removeItemAtPath:tmp error:nil];
        CarLog(@"insertCGImage threw %@: %@", ex.name, ex.reason);
        return Fail(failure, [NSString stringWithFormat:
            @"CoreUI refused the write (%@). AppIcon is a MultiSized Image Set, so the key-level CSI re-encode is required; "
            @"insert-by-name does not apply.", ex.reason ?: ex.name]);
    }
    CGImageRelease(scaled);
    CarLog(@"insertCGImage %@ -> %@", iconName, inserted ? @"YES" : @"NO");
    if (!inserted) { [fm removeItemAtPath:tmp error:nil]; return Fail(failure, @"insertCGImage returned NO."); }

    id common = [store store];
    CarLog(@"store.store=%p respondsWrite=%d", common,
           [common respondsToSelector:@selector(writeToDiskAndCompact:)]);
    BOOL wrote = [common respondsToSelector:@selector(writeToDiskAndCompact:)] &&
                 [(SamaeTerminusCUIMutableCommonAssetStorage *)common writeToDiskAndCompact:YES];
    CarLog(@"writeToDiskAndCompact -> %@", wrote ? @"YES" : @"NO");
    if (!wrote) { [fm removeItemAtPath:tmp error:nil]; return Fail(failure, @"writeToDiskAndCompact failed (see the Samae Terminus log)."); }

    // 粗校验：产物能否重新被读开且仍含该图标名。
    SamaeTerminusCUIStructuredThemeStore *check = [[StructuredStoreClass() alloc] initWithPath:tmp];
    BOOL ok = [[check allImageNames] containsObject:iconName];
    CarLog(@"verify patched contains %@ -> %@", iconName, ok ? @"YES" : @"NO");
    return tmp;   // 上层：apfs chown 原 car → 原子替换 → chown 回 → 清缓存 → 注销
}

// MARK: - 清 iconservices 缓存

NSInteger SamaeTerminusCarIconBustIconCache(NSString **failure) {
    // [CALIBRATE] 这些目录属 root，普通删除会被拒；真机上应改走 KRW/hotd0g 删除。
    //   此处仅尝试普通删除并如实报告，便于先在设备上确认路径。
    NSArray *dirs = @[@"/private/var/mobile/Library/Caches/com.apple.iconservices.store",
                      @"/private/var/mobile/Library/Caches/com.apple.IconsCache"];
    NSFileManager *fm = NSFileManager.defaultManager;
    NSInteger removed = 0;
    for (NSString *d in dirs) {
        BOOL dir = NO;
        if (![fm fileExistsAtPath:d isDirectory:&dir] || !dir) continue;
        for (NSString *c in [fm contentsOfDirectoryAtPath:d error:nil]) {
            if ([fm removeItemAtPath:[d stringByAppendingPathComponent:c] error:nil]) removed++;
        }
    }
    CarLog(@"icon cache busted: %ld entr(ies)", (long)removed);
    if (removed == 0 && failure) *failure = @"Could not clear the iconservices cache (a KRW delete may be needed).";
    return removed;
}
