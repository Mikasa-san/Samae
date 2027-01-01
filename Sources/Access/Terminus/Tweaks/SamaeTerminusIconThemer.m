//
//  themer.m
//  Icon themes, applied once: nothing has to keep running afterwards.
//
//  Since iOS 26 SpringBoard draws an app icon from layers it asks the icon
//  (SBIcon) for. An icon that has no layers is drawn from its image instead, on
//  every page, in the Dock, in folders and in the App Library. So each themed
//  icon gets a subclass that has no layers and answers with the theme's image.
//  No code can be added to SpringBoard, but objc_getAssociatedObject called as
//  a method, (icon, selector), returns what was stored on the icon for that
//  selector, or 0 (NO, nil) if nothing was.
//
//  Clock has an image view of its own with moving hands; its icon is told to
//  use the ordinary one.
//
//  The methods are in SpringBoardHome of iOS 27.0.1 (24A446). Tried in the Home
//  Screen of the iOS 26.3 simulator. A respring brings the usual icons back.
//

#import "SamaeTerminusIconThemer.h"
#import "SamaeTerminusCylinderHome.h"
#import "SamaeTerminusRemoteObjC.h"
#import "SamaeTerminusSpringBoardWalk.h"
#import "SamaeTerminusIconThemeMap.h"
#import "../TaskRop/RemoteCall.h"
#import "../SamaeTerminusLog.h"

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <stdio.h>
#import <string.h>
#import <ImageIO/ImageIO.h>
#import <errno.h>
#import <fcntl.h>
#import <sys/stat.h>
#import <unistd.h>

// Image preflight: a theme icon must be a real image, small enough to ship to
// SpringBoard and with sane dimensions. Kept local so the themer has no
// dependency on the archive extractor.
static const uint64_t kThemerMaxImageFileBytes = 8ull * 1024 * 1024;
static const NSUInteger kThemerMaxImagePixelSide = 4096;

static BOOL themer_image_source_within_pixel_cap(CGImageSourceRef source)
{
    if (!source) return NO;
    CFDictionaryRef props = CGImageSourceCopyPropertiesAtIndex(source, 0, NULL);
    if (!props) return NO;
    NSDictionary *p = (__bridge_transfer NSDictionary *)props;
    NSNumber *w = p[(__bridge NSString *)kCGImagePropertyPixelWidth];
    NSNumber *h = p[(__bridge NSString *)kCGImagePropertyPixelHeight];
    if (![w isKindOfClass:NSNumber.class] || ![h isKindOfClass:NSNumber.class]) return NO;
    return w.unsignedLongLongValue > 0 && h.unsignedLongLongValue > 0 &&
           w.unsignedLongLongValue <= kThemerMaxImagePixelSide &&
           h.unsignedLongLongValue <= kThemerMaxImagePixelSide;
}

static BOOL themer_image_data_passes_preflight(NSData *data)
{
    if (data.length == 0) return NO;
    CGImageSourceRef source = CGImageSourceCreateWithData((__bridge CFDataRef)data, NULL);
    BOOL ok = themer_image_source_within_pixel_cap(source);
    if (source) CFRelease(source);
    return ok;
}

static BOOL themer_image_file_passes_preflight(NSString *path, uint64_t maxBytes, uint64_t *sizeOut)
{
    if (sizeOut) *sizeOut = 0;
    if (path.length == 0 || maxBytes == 0) return NO;
    int fd = open(path.fileSystemRepresentation, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (fd < 0) return NO;
    struct stat st;
    if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) || st.st_size <= 0 ||
        (uint64_t)st.st_size > maxBytes) {
        close(fd);
        return NO;
    }
    NSMutableData *data = [NSMutableData dataWithCapacity:(NSUInteger)st.st_size];
    uint8_t chunk[64 * 1024];
    uint64_t total = 0;
    BOOL tooLarge = NO, readFailed = NO;
    for (;;) {
        ssize_t got = read(fd, chunk, sizeof(chunk));
        if (got < 0 && errno == EINTR) continue;
        if (got < 0) { readFailed = YES; break; }
        if (got == 0) break;
        if (total + (uint64_t)got > maxBytes) { tooLarge = YES; break; }
        [data appendBytes:chunk length:(NSUInteger)got];
        total += (uint64_t)got;
    }
    struct stat after = {0};
    BOOL unchanged = fstat(fd, &after) == 0 && after.st_ino == st.st_ino &&
                     after.st_dev == st.st_dev && after.st_size == st.st_size &&
                     total == (uint64_t)st.st_size;
    close(fd);
    if (readFailed || tooLarge || !unchanged || data.length == 0) return NO;
    CGImageSourceRef source = CGImageSourceCreateWithData((__bridge CFDataRef)data, NULL);
    BOOL ok = themer_image_source_within_pixel_cap(source);
    if (source) CFRelease(source);
    if (ok && sizeOut) *sizeOut = (uint64_t)data.length;
    return ok;
}

#define THEMED_ANY    "SamaeThemed"       // also from earlier versions
#define THEMED_PREFIX "SamaeThemedV8_"
#define THEMER_PIXELS 204.0             // 68 pt at 3x, the largest home screen icon

static const char *const kThemerImageMethods[] = {
    "makeIconImageWithInfo:traitCollection:context:options:",
    "iconImageWithInfo:traitCollection:context:options:",
    "iconImageWithInfo:traitCollection:options:",
};
static const char *const kThemerNoLayers[] = {
    "supportsIconLayers",
    "makeIconLayerWithInfo:traitCollection:context:options:",
};
static const char *const kThemerViewClass = "iconImageViewClassForLocation:";

#pragma mark - Theme files

static NSArray<NSString *> *themer_priority_theme_bundles(void)
{
    static NSArray<NSString *> *bundles = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        bundles = @[
            @"com.apple.AppStore",
            @"com.apple.DocumentsApp",
            @"com.apple.Health",
            @"com.apple.Home",
            @"com.apple.Maps",
            @"com.apple.MobileAddressBook",
            @"com.apple.MobileSMS",
            @"com.apple.Music",
            @"com.apple.Passbook",
            @"com.apple.Preferences",
            @"com.apple.Translate",
            @"com.apple.VoiceMemos",
            @"com.apple.calculator",
            @"com.apple.camera",
            @"com.apple.findmy",
            @"com.apple.freeform",
            @"com.apple.iBooks",
            @"com.apple.mobilecal",
            @"com.apple.mobilemail",
            @"com.apple.mobilenotes",
            @"com.apple.mobilephone",
            @"com.apple.mobilesafari",
            @"com.apple.mobileslideshow",
            @"com.apple.mobiletimer",
            @"com.apple.podcasts",
            @"com.apple.reminders",
            @"com.apple.shortcuts",
            @"com.apple.stocks",
            @"com.apple.weather",
            @"com.alipay.iphoneclient",
            @"com.taobao.taobao4iphone",
            @"com.autonavi.minimap",
            @"com.360buy.jdmobile",
            @"com.jd.jrapp",
            @"com.taobao.fleamarket",
            @"com.tmall.wireless",
            @"com.alibaba.wireless",
            @"com.cainiao.Cainiao4iPhone",
            @"com.hpbr.bosszhipin",
            @"com.xingin.discover",
            @"com.sina.weibo",
            @"com.zhihu.ios",
            @"com.baidu.searchbox",
            @"com.baidu.map",
            @"com.baidu.netdisk",
            @"com.baidu.tieba",
            @"com.xiaojukeji.didi",
            @"ctrip.com",
            @"com.qunar.iphoneclient",
            @"com.meituan.imeituan",
            @"com.meituan.waimai",
            @"com.dianping.dpscope",
            @"me.ele.ios.eleme",
            @"com.netease.cloudmusic",
            @"com.qiyi.iphone",
            @"com.youku.YouKu",
            @"com.tencent.live4iphone",
            @"com.tencent.map",
            @"com.tencent.mttlite",
            @"com.tencent.QQMusic",
            @"com.tencent.qqmail",
            @"com.tencent.karaoke",
            @"com.laiwang.DingTalk",
            @"com.tencent.ww",
            @"com.larksuite.Lark",
            @"com.kingsoft.wpsoffice",
            @"com.xunlei.download",
            @"cmb.pb",
            @"com.icbc.iphoneclient",
            @"com.ccb.ccbMobileBank",
            @"com.abchina.iphone.abchina",
            @"com.bocmbci.bocmbci",
            @"cn.com.spdb.mobilebank.per",
            @"com.ecitic.bank.mobile",
            @"com.pingan.paces.ccms",
            @"com.pingan.pabank",
            @"com.google.ios.youtube",
            @"com.ss.iphone.ugc.Aweme",
            @"com.kuaishou.gifmaker",
            @"tv.danmaku.biliblue",
            @"tv.danmaku.bilianime",
            @"com.tencent.xin",
            @"com.tencent.mqq",
            @"com.xunmeng.pinduoduo",
            @"com.github.stormbreaker.prod",
            @"com.liguangming.Shadowrocket",
            @"com.atebits.Tweetie2",
            @"com.autonavi.amap",
        ];
    });
    return bundles;
}

static NSString *themer_join_strings_for_log(id strings, NSUInteger limit)
{
    if (![strings respondsToSelector:@selector(allObjects)] &&
        ![strings respondsToSelector:@selector(countByEnumeratingWithState:objects:count:)]) {
        return @"";
    }

    NSArray *raw = [strings respondsToSelector:@selector(allObjects)]
        ? [strings allObjects]
        : (NSArray *)strings;
    NSMutableArray<NSString *> *items = [NSMutableArray array];
    for (id obj in raw) {
        if (![obj isKindOfClass:NSString.class] || [obj length] == 0) continue;
        [items addObject:obj];
    }
    [items sortUsingSelector:@selector(compare:)];

    NSUInteger total = items.count;
    if (limit > 0 && items.count > limit) {
        items = [[items subarrayWithRange:NSMakeRange(0, limit)] mutableCopy];
        [items addObject:[NSString stringWithFormat:@"...(+%lu)", (unsigned long)(total - limit)]];
    }
    return [items componentsJoinedByString:@","];
}

static NSString *themer_theme_path_for_bundle(NSDictionary<NSString *, NSString *> *pathByBundle,
                                              NSString *bundle)
{
    if (![bundle isKindOfClass:NSString.class] || bundle.length == 0) return nil;
    NSString *path = pathByBundle[bundle];
    if (!path) path = pathByBundle[bundle.lowercaseString];
    return path;
}

// The theme's image for an app. A sideloaded copy carries its team ID at the
// end (com.app.name.AB12CD34EF) and gets the icon of the original app.
static NSData *themer_theme_data_for_bundle(NSDictionary<NSString *, NSData *> *data, NSString *bundle)
{
    if (!bundle.length) return nil;
    NSData *exact = data[bundle];
    if (exact || bundle.length < 12) return exact;
    NSUInteger dot = bundle.length - 11;
    if ([bundle characterAtIndex:dot] != '.') return nil;
    bool digit = false;
    for (NSUInteger i = dot + 1; i < bundle.length; i++) {
        unichar c = [bundle characterAtIndex:i];
        if (c >= '0' && c <= '9') digit = true;
        else if (c < 'A' || c > 'Z') return nil;
    }
    return digit ? data[[bundle substringToIndex:dot]] : nil;
}

static NSDictionary<NSString *, NSData *> *themer_normalized_theme_data(NSDictionary<NSString *, NSData *> *input)
{
    if (input.count == 0) return @{};

    NSMutableDictionary<NSString *, NSData *> *out = [NSMutableDictionary dictionaryWithCapacity:input.count];
    NSUInteger aliases = 0;
    for (NSString *key in input) {
        NSData *data = input[key];
        if (![key isKindOfClass:NSString.class] ||
            ![data isKindOfClass:NSData.class] ||
            data.length == 0) {
            continue;
        }

        BOOL usedAlias = NO;
        NSArray<NSString *> *mappedTargets = SamaeTerminusMappedIconBundleIDs(key, &usedAlias);
        if (mappedTargets.count == 0) mappedTargets = @[key];
        for (NSString *target in mappedTargets) {
            if (target.length == 0 || out[target]) continue;
            out[target] = data;
            if (usedAlias) aliases++;
        }
    }

    if (aliases > 0 || out.count != input.count) {
        printf("[THEMER] normalized theme data entries=%lu -> %lu aliases=%lu\n",
               (unsigned long)input.count,
               (unsigned long)out.count,
               (unsigned long)aliases);
    }
    return out;
}

// Theme images are used as they are, so they need the shape of an icon and no
// more pixels than are shown. Those with see-through corners have a shape.
static NSData *themer_prepared_png(NSData *bytes)
{
    // A small file can declare a huge canvas: look before decoding.
    if (bytes.length == 0 || !themer_image_data_passes_preflight(bytes)) return nil;
    @autoreleasepool {
        UIImage *image = [UIImage imageWithData:bytes];
        CGImageRef source = image.CGImage;
        if (!source) return nil;
        const double pixels = MIN(THEMER_PIXELS, MAX(CGImageGetWidth(source), CGImageGetHeight(source)));
        if (pixels < 2) return nil;

        uint8_t corner[4] = {0};
        CGColorSpaceRef rgb = CGColorSpaceCreateDeviceRGB();
        CGContextRef dot = CGBitmapContextCreate(corner, 1, 1, 8, 4, rgb, (CGBitmapInfo)kCGImageAlphaPremultipliedLast);
        CGColorSpaceRelease(rgb);
        if (!dot) return nil;
        CGContextDrawImage(dot, CGRectMake(0, 1 - (double)CGImageGetHeight(source),
                                           CGImageGetWidth(source), CGImageGetHeight(source)), source);
        CGContextRelease(dot);
        const bool fills = corner[3] > 128;

        UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat preferredFormat];
        format.scale = 1;
        format.opaque = NO;
        format.preferredRange = UIGraphicsImageRendererFormatRangeStandard;
        const CGRect all = CGRectMake(0, 0, pixels, pixels);
        return [[[UIGraphicsImageRenderer alloc] initWithSize:all.size format:format]
            PNGDataWithActions:^(__unused UIGraphicsImageRendererContext *context) {
                if (fills)
                    [[UIBezierPath bezierPathWithRoundedRect:all cornerRadius:pixels * SAMAETERMINUS_THEMER_CORNER] addClip];
                [image drawInRect:all];
            }];
    }
}

#pragma mark - Remote helpers

static void themer_read_class_object_name(uint64_t cls, char *out, size_t outLen)
{
    if (!out || outLen == 0) return;
    out[0] = '\0';
    if (!r_is_objc_ptr(cls)) return;
    uint64_t name = r_dlsym_call(R_TIMEOUT, "class_getName",
                                 cls, 0, 0, 0, 0, 0, 0, 0);
    if (!name) return;
    uint64_t heap = r_dlsym_call(R_TIMEOUT, "strdup",
                                 name, 0, 0, 0, 0, 0, 0, 0);
    if (!heap) return;
    (void)remote_read_string(heap, out, outLen);
    r_free(heap);
}

static uint64_t themer_lookup_class(const char *name)
{
    if (!name || !name[0]) return 0;
    uint64_t s = r_alloc_str(name);
    if (!s) return 0;
    uint64_t cls = r_dlsym_call(R_TIMEOUT, "objc_lookUpClass",
                                s, 0, 0, 0, 0, 0, 0, 0);
    r_free(s);
    return cls;
}

static bool themer_add_method(uint64_t cls, const char *selName,
                              uint64_t imp, const char *types)
{
    if (!r_is_objc_ptr(cls) || !selName || !imp || !types) return false;
    uint64_t sel = r_sel(selName);
    uint64_t typeStr = r_alloc_str(types);
    if (!sel || !typeStr) {
        if (typeStr) r_free(typeStr);
        return false;
    }
    uint64_t ok = r_dlsym_call(R_TIMEOUT, "class_addMethod",
                               cls, sel, imp, typeStr, 0, 0, 0, 0);
    r_free(typeStr);
    return (ok & 0xff) != 0;
}

static uint64_t themer_remote_symbol_addr(const char *name)
{
    if (!name || !name[0]) return 0;
    return r_symbol(name, "com.apple.Foundation", false);
}

// Ships PNG bytes into SpringBoard and returns a UIImage the caller owns.
static uint64_t themer_build_remote_uiimage_from_data(NSData *bytes, const char *label)
{
    if (!bytes || bytes.length == 0 || bytes.length > (size_t)SAMAETERMINUS_THEMER_MAX_ICON_BYTES) {
        printf("[THEMER] PNG size out of range label=%s size=%lu cap=%zu\n",
               label ?: "?",
               (unsigned long)bytes.length,
               (size_t)SAMAETERMINUS_THEMER_MAX_ICON_BYTES);
        return 0;
    }
    if (!themer_image_data_passes_preflight(bytes)) {
        printf("[THEMER] PNG dimensions rejected label=%s size=%lu\n",
               label ?: "?", (unsigned long)bytes.length);
        return 0;
    }

    uint64_t remoteBuf = r_dlsym_call(R_TIMEOUT, "malloc",
                                      bytes.length, 0, 0, 0, 0, 0, 0, 0);
    if (!remoteBuf) {
        printf("[THEMER] remote malloc(%lu) failed label=%s\n",
               (unsigned long)bytes.length, label ?: "?");
        return 0;
    }
    if (!remote_write(remoteBuf, bytes.bytes, bytes.length)) {
        printf("[THEMER] remote_write failed buf=0x%llx size=%lu label=%s\n",
               (unsigned long long)remoteBuf, (unsigned long)bytes.length, label ?: "?");
        r_free(remoteBuf);
        return 0;
    }

    uint64_t NSDataCls  = r_class("NSData");
    uint64_t UIImageCls = r_class("UIImage");
    if (!r_is_objc_ptr(NSDataCls) || !r_is_objc_ptr(UIImageCls)) {
        printf("[THEMER] missing class NSData=0x%llx UIImage=0x%llx\n",
               (unsigned long long)NSDataCls,
               (unsigned long long)UIImageCls);
        r_free(remoteBuf);
        return 0;
    }

    uint64_t dataAlloc = r_msg2(NSDataCls, "alloc", 0, 0, 0, 0);
    uint64_t nsdata = r_is_objc_ptr(dataAlloc)
        ? r_msg2(dataAlloc, "initWithBytes:length:", remoteBuf, bytes.length, 0, 0)
        : 0;
    r_free(remoteBuf);  // NSData copied the bytes

    if (!r_is_objc_ptr(nsdata)) {
        printf("[THEMER] NSData init failed label=%s\n", label ?: "?");
        return 0;
    }

    uint64_t image = r_msg2(UIImageCls, "imageWithData:", nsdata, 0, 0, 0);
    if (r_is_objc_ptr(image))
        r_msg2(image, "retain", 0, 0, 0, 0);
    r_msg2(nsdata, "release", 0, 0, 0, 0);

    if (!r_is_objc_ptr(image)) {
        printf("[THEMER] UIImage decode failed for %s (PNG malformed?)\n",
               label ?: "?");
        return 0;
    }
    return image;
}

#pragma mark - The icons

typedef struct {
    uint64_t manager;               // SBHIconManager
    uint64_t icons;                 // NSArray of its app icons, owned
    NSArray<NSString *> *bundles;   // of each icon; "<null>" without an app
    NSArray<NSString *> *classes;
} ThemerIcons;

// What each object of the array has at the key path, as text. All in one go:
// asking icon by icon takes seconds.
static NSArray<NSString *> *themer_read_texts(uint64_t array, const char *keyPath, uint64_t count)
{
    uint64_t path = r_nsstr_retained(keyPath), newline = r_nsstr_retained("\n");
    uint64_t values = r_is_objc_ptr(path) ? cyl_send(array, "valueForKeyPath:", path, 0) : 0;
    uint64_t text = r_is_objc_ptr(newline) ? cyl_send(values, "componentsJoinedByString:", newline, 0) : 0;
    uint64_t data = cyl_send(text, "dataUsingEncoding:", NSUTF8StringEncoding, 0);
    uint64_t length = cyl_send(data, "length", 0, 0), bytes = cyl_send(data, "bytes", 0, 0);
    NSString *local = nil;
    if (bytes && length && length < (1u << 20)) {
        NSMutableData *copy = [NSMutableData dataWithLength:length];
        if (remote_read(bytes, copy.mutableBytes, length))
            local = [[NSString alloc] initWithData:copy encoding:NSUTF8StringEncoding];
    }
    if (r_is_objc_ptr(path)) r_release(path);
    if (r_is_objc_ptr(newline)) r_release(newline);
    NSArray<NSString *> *lines = [local componentsSeparatedByString:@"\n"];
    return lines.count == count ? lines : nil;
}

static bool themer_read_icons(uint64_t manager, ThemerIcons *out)
{
    *out = (ThemerIcons){0};
    uint64_t model = r_responds(manager, "iconModel") ? cyl_main(manager, "iconModel", 0, 0) : 0;
    // Calendar and Clock are the second kind only.
    uint64_t appIcon = r_class("SBApplicationIcon"), ownIcon = r_class("SBHApplicationIcon");
    if (!r_is_objc_ptr(appIcon) || !r_responds(model, "leafIcons")) return false;
    if (!r_is_objc_ptr(ownIcon)) ownIcon = appIcon;
    // Bookmarks and widgets are leaf icons too, and have no application.
    uint64_t format = r_nsstr_retained("SELF isKindOfClass: %@ OR SELF isKindOfClass: %@");
    uint64_t arguments = cyl_send(r_class("NSMutableArray"), "new", 0, 0);
    cyl_send(arguments, "addObject:", appIcon, 0);
    cyl_send(arguments, "addObject:", ownIcon, 0);
    uint64_t isApp = r_is_objc_ptr(format) && r_is_objc_ptr(arguments)
        ? cyl_send(r_class("NSPredicate"), "predicateWithFormat:argumentArray:", format, arguments) : 0;
    // Different iOS versions expose different icon collections. `leafIcons`
    // has been enough for most apps but some system icons (notably Settings
    // and Phone) are only reachable through applicationIcons/allIcons on
    // newer builds. Merge every available collection and dedupe by pointer.
    uint64_t icons = isApp && r_is_objc_ptr(model)
        ? cyl_send(r_class("NSMutableArray"), "new", 0, 0) : 0;
    uint64_t seenIcons[4096];
    NSUInteger seenCount = 0;
    const char *const sourceNames[] = {
        "leafIcons", "applicationIcons", "allIcons", "icons",
    };
    if (r_is_objc_ptr(icons)) {
        for (size_t sourceIndex = 0; sourceIndex < sizeof(sourceNames) / sizeof(sourceNames[0]); sourceIndex++) {
            const char *sourceName = sourceNames[sourceIndex];
            if (!r_responds(model, sourceName)) continue;
            uint64_t source = r_msg2_main_retained(model, sourceName);
            if (!r_is_objc_ptr(source)) continue;
            uint64_t sourceArray = r_responds(source, "allObjects")
                ? cyl_send(source, "allObjects", 0, 0) : source;
            uint64_t filtered = r_is_objc_ptr(sourceArray)
                ? cyl_send(sourceArray, "filteredArrayUsingPredicate:", isApp, 0) : 0;
            const uint64_t sourceCount = r_is_objc_ptr(filtered)
                ? cyl_send(filtered, "count", 0, 0) : 0;
            for (uint64_t i = 0; i < sourceCount && seenCount < 4096; i++) {
                uint64_t icon = cyl_send(filtered, "objectAtIndex:", i, 0);
                if (!r_is_objc_ptr(icon)) continue;
                bool duplicate = false;
                for (NSUInteger j = 0; j < seenCount; j++) {
                    if (seenIcons[j] == icon) { duplicate = true; break; }
                }
                if (duplicate) continue;
                seenIcons[seenCount++] = icon;
                cyl_send(icons, "addObject:", icon, 0);
            }
            if (r_is_objc_ptr(source)) r_release(source);
        }
    }
    if (r_is_objc_ptr(arguments)) r_release(arguments);
    if (r_is_objc_ptr(format)) r_release(format);

    const uint64_t count = cyl_send(icons, "count", 0, 0);
    uint64_t first = count ? cyl_send(icons, "objectAtIndex:", 0, 0) : 0;
    if (count && count < 4096 && r_responds(first, "application")) {
        out->bundles = themer_read_texts(icons, "application.bundleIdentifier", count);
        out->classes = themer_read_texts(icons, "class", count);
    }
    if (!out->bundles || !out->classes) {
        if (r_is_objc_ptr(icons)) r_release(icons);
        return false;
    }
    out->manager = manager;
    out->icons = icons;
    return true;
}

static int themer_add_manager(uint64_t controller, uint64_t *managers, int count, int cap)
{
    uint64_t manager = r_responds(controller, "iconManager") ? cyl_main(controller, "iconManager", 0, 0) : 0;
    if (!r_is_objc_ptr(manager) || count >= cap) return count;
    for (int i = 0; i < count; i++) if (managers[i] == manager) return count;
    managers[count] = manager;
    return count + 1;
}

// iPhone Duo has a home screen for each of its displays.
static int themer_find_managers(uint64_t *managers, int cap)
{
    int count = themer_add_manager(cyl_main(r_class("SBIconController"), "sharedInstance", 0, 0), managers, 0, cap);
    uint64_t app = cyl_main(r_class("UIApplication"), "sharedApplication", 0, 0);
    uint64_t set = r_is_objc_ptr(app) ? r_msg2_main_retained(app, "connectedScenes") : 0;
    uint64_t scenes = r_is_objc_ptr(set) ? cyl_send(set, "allObjects", 0, 0) : 0;
    const uint64_t sceneCount = cyl_send(scenes, "count", 0, 0);
    for (uint64_t i = 0; i < sceneCount && i < 16; i++) {
        uint64_t scene = cyl_send(scenes, "objectAtIndex:", i, 0);
        if (r_is_objc_ptr(scene) && r_responds(scene, "homeScreenController"))
            count = themer_add_manager(cyl_main(scene, "homeScreenController", 0, 0), managers, count, cap);
    }
    if (r_is_objc_ptr(set)) r_release(set);
    return count;
}

// The icon's own class, below any of ours.
static uint64_t themer_usual_class(uint64_t icon, char *name, size_t size)
{
    uint64_t cls = r_dlsym_call(R_TIMEOUT, "object_getClass", icon, 0, 0, 0, 0, 0, 0, 0);
    for (int i = 0; i < 4 && r_is_objc_ptr(cls); i++) {
        themer_read_class_object_name(cls, name, size);
        if (!name[0]) return 0;
        if (strncmp(name, THEMED_ANY, strlen(THEMED_ANY)) != 0) return cls;
        cls = r_dlsym_call(R_TIMEOUT, "class_getSuperclass", cls, 0, 0, 0, 0, 0, 0, 0);
    }
    return 0;
}

static uint64_t themer_themed_class(uint64_t usual, const char *usualName)
{
    char name[192];
    snprintf(name, sizeof(name), THEMED_PREFIX "%s", usualName);
    uint64_t cls = themer_lookup_class(name);
    if (r_is_objc_ptr(cls)) return cls;

    // Some system icons (Settings and Phone among them) are subclasses that
    // implement only a subset of the image methods. A missing method that the
    // usual class does not implement would never be called, so require a
    // usable image override but add only the selectors this class actually has.
    uint64_t check = r_sel("instancesRespondToSelector:");
    bool imageMethodUsable[3] = {false, false, false};
    bool hasImageMethod = false;
    for (int i = 0; i < 3; i++) {
        imageMethodUsable[i] = (r_msg(usual, check, r_sel(kThemerImageMethods[i]),
                                      0, 0, 0) & 0xff) != 0;
        if (imageMethodUsable[i]) hasImageMethod = true;
    }
    if (!hasImageMethod) {
        printf("[THEMER] %s has no usable icon image method\n", usualName);
        return 0;
    }

    uint64_t stored = themer_remote_symbol_addr("objc_getAssociatedObject");
    uint64_t text = stored ? r_alloc_str(name) : 0;
    if (!text) return 0;
    cls = r_dlsym_call(R_TIMEOUT, "objc_allocateClassPair", usual, text, 0, 0, 0, 0, 0, 0);
    r_free(text);
    if (!r_is_objc_ptr(cls)) return 0;
    bool ok = true;
    for (int i = 0; i < 3; i++) {
        if (imageMethodUsable[i])
            ok = themer_add_method(cls, kThemerImageMethods[i], stored,
                                   i < 2 ? "@@:@@@Q" : "@@:@@Q") && ok;
    }
    if (r_msg(usual, check, r_sel(kThemerNoLayers[0]), 0, 0, 0) & 0xff)
        ok = themer_add_method(cls, kThemerNoLayers[0], stored, "B@:") && ok;
    if (r_msg(usual, check, r_sel(kThemerNoLayers[1]), 0, 0, 0) & 0xff)
        ok = themer_add_method(cls, kThemerNoLayers[1], stored, "@@:@@@Q") && ok;
    if (r_msg(usual, check, r_sel(kThemerViewClass), 0, 0, 0) & 0xff)
        ok = themer_add_method(cls, kThemerViewClass, stored, "#@:@") && ok;
    if (!ok) {
        // Never registered, so no icon can have it.
        r_dlsym_call(R_TIMEOUT, "objc_disposeClassPair", cls, 0, 0, 0, 0, 0, 0, 0);
        return 0;
    }
    r_dlsym_call(R_TIMEOUT, "objc_registerClassPair", cls, 0, 0, 0, 0, 0, 0, 0);
    return cls;
}

static bool themer_store(uint64_t icon, const char *method, uint64_t value)
{
    uint64_t sel = r_sel(method);
    if (!sel) return false;
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject", icon, sel, value, 1, 0, 0, 0, 0);
    return r_last_call_ok();
}

static bool themer_set_class(uint64_t icon, uint64_t cls)
{
    r_dlsym_call(R_TIMEOUT, "object_setClass", icon, cls, 0, 0, 0, 0, 0, 0);
    return r_last_call_ok() &&
           r_dlsym_call(R_TIMEOUT, "object_getClass", icon, 0, 0, 0, 0, 0, 0, 0) == cls;
}

static bool themer_theme_icon(uint64_t icon, uint64_t image)
{
    char name[160] = {0};
    uint64_t usual = themer_usual_class(icon, name, sizeof(name));
    uint64_t themed = usual ? themer_themed_class(usual, name) : 0;
    uint64_t viewClass = r_class("SBIconImageView");
    if (!themed || !r_is_objc_ptr(viewClass)) return false;
    // The answers first: from the moment it has the class, it is asked for them.
    bool ok = themer_store(icon, kThemerViewClass, viewClass);
    for (int i = 0; ok && i < 3; i++) ok = themer_store(icon, kThemerImageMethods[i], image);
    return ok && themer_set_class(icon, themed);
}

static bool themer_unthem_icon(uint64_t icon)
{
    char name[160] = {0};
    uint64_t usual = themer_usual_class(icon, name, sizeof(name));
    // The class first, or it would answer with nothing for a moment.
    if (!usual || !themer_set_class(icon, usual)) return false;
    themer_store(icon, kThemerViewClass, 0);
    for (int i = 0; i < 3; i++) themer_store(icon, kThemerImageMethods[i], 0);
    return true;
}

// Icon views made for another kind of image view, Clock's, make a new one.
static void themer_renew_image_views(void)
{
    uint64_t viewClass = r_class("SBIconView"), views[64], lists[64];
    if (!r_is_objc_ptr(viewClass)) return;
    int listCount = SamaeTerminusCollectViewsInWindowsMain(r_class("SBIconListView"), lists, 64);
    for (int l = 0; l < listCount; l++) {
        int count = SamaeTerminusCollectViewsMain(lists[l], viewClass, views, 64);
        for (int i = 0; i < count; i++) {
            if (!r_responds(views[i], "expectedIconImageViewClass") || !r_responds(views[i], "_updateIconImageViewAnimated:")) return;
            uint64_t image = cyl_main(views[i], "_iconImageView", 0, 0);
            uint64_t expected = r_is_objc_ptr(image) ? cyl_main(views[i], "expectedIconImageViewClass", 0, 0) : 0;
            if (!r_is_objc_ptr(expected) || (cyl_send(image, "isMemberOfClass:", expected, 0) & 0xff)) continue;
            if (r_responds(views[i], "_destroyIconImageView")) cyl_main(views[i], "_destroyIconImageView", 0, 0);
            cyl_main(views[i], "_updateIconImageViewAnimated:", 0, 0);
        }
    }
}

typedef struct { int themed, failed, restored, left; bool reached; } ThemerResult;

// Gives every app icon the theme has an image for that image, and all others
// their usual one back. Without a theme, that is all of them.
static ThemerResult themer_update_icons(NSDictionary<NSString *, NSData *> *theme)
{
    ThemerResult result = {0};
    const NSTimeInterval start = NSProcessInfo.processInfo.systemUptime;
    const uint32_t settle = r_settle_us(0);
    uint64_t managers[8];
    const int managerCount = themer_find_managers(managers, 8);
    NSMutableDictionary<NSString *, NSNumber *> *images = [NSMutableDictionary dictionary];
    bool clock = false;

    for (int m = 0; m < managerCount; m++) {
        ThemerIcons list;
        if (!themer_read_icons(managers[m], &list)) continue;
        result.reached = true;
        uint64_t changed = cyl_send(r_class("NSMutableArray"), "new", 0, 0);
        for (NSUInteger i = 0; i < list.bundles.count; i++) {
            NSString *bundle = list.bundles[i];
            const bool isThemed = [list.classes[i] hasPrefix:@THEMED_ANY];
            NSData *png = themer_theme_data_for_bundle(theme, bundle);
            if (!png && !isThemed) continue;
            uint64_t icon = cyl_send(list.icons, "objectAtIndex:", i, 0);
            if (!r_is_objc_ptr(icon)) { if (png) result.failed++; else result.left++; continue; }

            bool ok = false;
            if (png) {
                uint64_t image = images[bundle].unsignedLongLongValue;
                if (!image) {
                    image = themer_build_remote_uiimage_from_data(themer_prepared_png(png), bundle.UTF8String);
                    if (image) images[bundle] = @(image);
                }
                ok = image && themer_theme_icon(icon, image);
                if (ok) result.themed++; else result.failed++;
                if (png && ([bundle.lowercaseString isEqualToString:@"com.apple.mobilephone"] ||
                            [bundle.lowercaseString isEqualToString:@"com.apple.preferences"])) {
                    printf("[THEMER] %s %s\n", ok ? "themed" : "FAILED", bundle.UTF8String);
                }
            } else {
                ok = themer_unthem_icon(icon);
                if (ok) result.restored++; else result.left++;
            }
            if (!ok) continue;
            cyl_send(changed, "addObject:", icon, 0);
            if ([list.classes[i] containsString:@"Clock"]) clock = true;
        }
        if (cyl_send(changed, "count", 0, 0) > 0) {
            if (r_responds(managers[m], "resetAllIconImageCaches"))
                cyl_main(managers[m], "resetAllIconImageCaches", 0, 0);
            cyl_main(changed, "makeObjectsPerformSelector:", r_sel("reloadIconImage"), 0);
        }
        if (r_is_objc_ptr(changed)) r_release(changed);
        r_release(list.icons);
    }
    // Always rebuild the visible image views after a theme pass. Settings and
    // Phone keep an image view that otherwise does not pick up a newly themed
    // icon object until the view is recreated.
    if (clock || result.themed > 0) themer_renew_image_views();
    for (NSNumber *image in images.allValues) r_release(image.unsignedLongLongValue);
    r_settle_us(settle);
    if (!r_last_main_ok()) result.reached = false;
    printf("[THEMER] homes=%d themed=%d failed=%d restored=%d left=%d reached=%d in %.1fs\n", managerCount,
           result.themed, result.failed, result.restored, result.left, result.reached,
           NSProcessInfo.processInfo.systemUptime - start);
    return result;
}

#pragma mark - Apply and stop

bool SamaeTerminusThemerApplyDataInSession(NSDictionary<NSString *, NSData *> *imageDataByBundle)
{
    NSDictionary *theme = themer_normalized_theme_data(imageDataByBundle);
    if (theme.count == 0) {
        printf("[THEMER] the theme has no usable icons\n");
        return false;
    }
    ThemerResult result = themer_update_icons(theme);
    if (!result.reached) {
        log_user("[SBL] The Home Screen's icons could not be read.\n");
        return false;
    }
    if (result.themed == 0 && result.failed == 0)
        log_user("[SBL] This theme has no icon for any of your apps.\n");
    else
        log_user("[SBL] %d icons themed%s.\n", result.themed, result.failed ? ", some could not be changed" : "");
    return result.failed == 0;
}

bool SamaeTerminusThemerApplyInSession(const char *themePath)
{
    if (!themePath || !themePath[0]) {
        printf("[THEMER] apply: nil path\n");
        return false;
    }

    NSString *themeDir = @(themePath);
    NSFileManager *fm = [NSFileManager defaultManager];
    BOOL isDir = NO;
    if (![fm fileExistsAtPath:themeDir isDirectory:&isDir] || !isDir) {
        printf("[THEMER] apply: missing dir %s\n", themePath);
        return false;
    }

    NSArray<NSString *> *files = [fm contentsOfDirectoryAtPath:themeDir error:NULL];
    NSMutableDictionary<NSString *, NSString *> *pathByBundle = [NSMutableDictionary dictionary];
    NSMutableSet<NSString *> *explicitFileBundles = [NSMutableSet set];
    NSMutableSet<NSString *> *appleSystemBundles = [NSMutableSet set];
    NSMutableSet<NSString *> *aliasTargetBundles = [NSMutableSet set];
    NSUInteger availableCount = 0;
    NSUInteger aliasKeyCount = 0;
    for (NSString *f in files) {
        if (![f.pathExtension.lowercaseString isEqualToString:@"png"]) continue;
        availableCount++;
        NSString *bundle = f.stringByDeletingPathExtension;
        NSString *path = [themeDir stringByAppendingPathComponent:f];
        pathByBundle[bundle] = path;
        if (bundle.length > 0) [explicitFileBundles addObject:bundle];
        if ([bundle.lowercaseString hasPrefix:@"com.apple."]) {
            [appleSystemBundles addObject:bundle];
        }
        NSString *lower = bundle.lowercaseString;
        if (lower.length > 0 && !pathByBundle[lower]) {
            pathByBundle[lower] = path;
        }
        if ([lower isEqualToString:@"com.autonavi.minimap"] && !pathByBundle[@"com.autonavi.amap"]) {
            pathByBundle[@"com.autonavi.amap"] = path;
            [aliasTargetBundles addObject:@"com.autonavi.amap"];
        }
        BOOL usedAlias = NO;
        NSArray<NSString *> *mappedTargets = SamaeTerminusMappedIconBundleIDs(f, &usedAlias);
        for (NSString *mapped in mappedTargets) {
            if (mapped.length == 0) continue;
            if ([mapped.lowercaseString hasPrefix:@"com.apple."]) {
                [appleSystemBundles addObject:mapped];
            }
            if (!pathByBundle[mapped]) {
                pathByBundle[mapped] = path;
                if (usedAlias) aliasKeyCount++;
            }
            if (usedAlias) {
                [aliasTargetBundles addObject:mapped];
            }
            NSString *mappedLower = mapped.lowercaseString;
            if (mappedLower.length > 0 && !pathByBundle[mappedLower]) {
                pathByBundle[mappedLower] = path;
            }
        }
    }
    printf("[THEMER] apply path=%s available=%lu aliasKeys=%lu\n",
           themePath, (unsigned long)availableCount, (unsigned long)aliasKeyCount);
    if (availableCount == 0) return false;

    printf("[THEMER] explicit file bundles count=%lu list=%s\n",
           (unsigned long)explicitFileBundles.count,
           themer_join_strings_for_log(explicitFileBundles, 200).UTF8String);
    printf("[THEMER] apple-system bundles count=%lu list=%s\n",
           (unsigned long)appleSystemBundles.count,
           themer_join_strings_for_log(appleSystemBundles, 200).UTF8String);
    printf("[THEMER] alias-target bundles count=%lu list=%s\n",
           (unsigned long)aliasTargetBundles.count,
           themer_join_strings_for_log(aliasTargetBundles, 240).UTF8String);
    NSMutableSet<NSString *> *targetBundles = [explicitFileBundles mutableCopy];
    NSUInteger priorityAdded = 0;
    NSUInteger appleAdded = 0;
    NSUInteger aliasAdded = 0;
    for (NSString *bid in appleSystemBundles) {
        if (![bid isKindOfClass:NSString.class] || bid.length == 0) continue;
        if ([targetBundles containsObject:bid]) continue;
        if (themer_theme_path_for_bundle(pathByBundle, bid)) {
            [targetBundles addObject:bid];
            appleAdded++;
        }
    }
    for (NSString *bid in aliasTargetBundles) {
        if (![bid isKindOfClass:NSString.class] || bid.length == 0) continue;
        if ([targetBundles containsObject:bid]) continue;
        if (themer_theme_path_for_bundle(pathByBundle, bid)) {
            [targetBundles addObject:bid];
            aliasAdded++;
        }
    }
    for (NSString *bid in themer_priority_theme_bundles()) {
        if (![bid isKindOfClass:NSString.class] || bid.length == 0) continue;
        if ([targetBundles containsObject:bid]) continue;
        if (themer_theme_path_for_bundle(pathByBundle, bid)) {
            [targetBundles addObject:bid];
            priorityAdded++;
        }
    }
    printf("[THEMER] target bundles count=%lu list=%s\n",
           (unsigned long)targetBundles.count,
           themer_join_strings_for_log(targetBundles, 240).UTF8String);
    NSMutableDictionary<NSString *, NSData *> *dict = [NSMutableDictionary dictionary];
    NSMutableArray<NSString *> *matchedBundles = [NSMutableArray array];
    NSUInteger caseFallbacks = 0;
    for (NSString *bid in targetBundles) {
        NSString *path = themer_theme_path_for_bundle(pathByBundle, bid);
        if (path && !pathByBundle[bid]) {
            caseFallbacks++;
        }
        if (!path) continue;
        // Size/dimension check before the read (review F-12); the same
        // bytes would be refused at upload anyway.
        if (!themer_image_file_passes_preflight(path, (size_t)SAMAETERMINUS_THEMER_MAX_ICON_BYTES, NULL)) {
            printf("[THEMER] skip %s: file fails preflight (size cap=%zu or dimensions)\n",
                   bid.UTF8String, (size_t)SAMAETERMINUS_THEMER_MAX_ICON_BYTES);
            continue;
        }
        NSData *bytes = [NSData dataWithContentsOfFile:path];
        if (bytes.length) {
            dict[bid] = bytes;
            [matchedBundles addObject:bid];
        }
    }
    printf("[THEMER] matched bundles count=%lu list=%s\n",
           (unsigned long)matchedBundles.count,
           themer_join_strings_for_log(matchedBundles, 240).UTF8String);
    printf("[THEMER] apply loaded=%lu matched of %lu target (%lu explicit + %lu apple + %lu alias + %lu priority), %lu available caseFallbacks=%lu\n",
           (unsigned long)dict.count,
           (unsigned long)targetBundles.count,
           (unsigned long)explicitFileBundles.count,
           (unsigned long)appleAdded,
           (unsigned long)aliasAdded,
           (unsigned long)priorityAdded,
           (unsigned long)availableCount,
           (unsigned long)caseFallbacks);
    return SamaeTerminusThemerApplyDataInSession(dict);
}

bool SamaeTerminusThemerRestoreStockInSession(void)
{
    ThemerResult result = themer_update_icons(nil);
    if (result.left)
        log_user("[SBL] Some icons keep their theme until you respring.\n");
    return result.reached && result.left == 0;
}
