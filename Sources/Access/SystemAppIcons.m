// SPDX-License-Identifier: GPL-3.0-only
#import "SystemAppIcons.h"

UIImage * _Nullable SamaeSystemAppIcon(NSString *bundleID) {
    if (bundleID.length == 0) return nil;
    Class cls = NSClassFromString(@"UIImage");
    SEL sel = NSSelectorFromString(@"_applicationIconImageForBundleIdentifier:format:scale:");
    if (!cls || ![cls respondsToSelector:sel]) return nil;
    NSMethodSignature *sig = [cls methodSignatureForSelector:sel];
    if (!sig) return nil;
    @try {
        NSInvocation *inv = [NSInvocation invocationWithMethodSignature:sig];
        inv.target = (id)cls;
        inv.selector = sel;
        int format = 2; // home-screen size
        CGFloat scale = UIScreen.mainScreen.scale;
        [inv setArgument:&bundleID atIndex:2];
        [inv setArgument:&format atIndex:3];
        [inv setArgument:&scale atIndex:4];
        [inv invoke];
        UIImage * __unsafe_unretained ret = nil;
        [inv getReturnValue:&ret];
        UIImage *img = ret;
        if (img && img.size.width >= 20 && img.size.height >= 20) return img;
    } @catch (__unused NSException *e) {}
    return nil;
}
