// SPDX-License-Identifier: GPL-3.0-only
// Simulator benchmark for SamaeTerminusCylinderRecorder.m.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import "SamaeTerminusCylinderRecorder.h"

static NSArray<NSValue *> *iconsFor(CGSize page) {
    NSMutableArray *a = [NSMutableArray array];
    const double pitchX = 82, pitchY = 98, firstX = 38, firstY = 110;
    for (int row = 0; row < 6; row++) for (int col = 0; col < 4; col++)
        [a addObject:[NSValue valueWithCGRect:CGRectMake(firstX + col * pitchX, firstY + row * pitchY, 62, 62)]];
    return a;
}

static BOOL sameAnimation(CAKeyframeAnimation *a, CAKeyframeAnimation *b) {
    if (a == b) return YES;
    if (!a || !b) return NO;
    if (a.values.count != b.values.count || a.keyTimes.count != b.keyTimes.count) return NO;
    if (a.additive != b.additive) return NO;
    if (![a.values isEqualToArray:b.values]) return NO;
    if (![a.keyTimes isEqualToArray:b.keyTimes]) return NO;
    return YES;
}

static BOOL sameTrack(SamaeTerminusCylinderTrack *a, SamaeTerminusCylinderTrack *b) {
    if (!a || !b) return a == b;
    if (a.move == b.move || a.fade == b.fade) return NO;
    return sameAnimation(a.move, b.move) && sameAnimation(a.fade, b.fade);
}

static BOOL sameRecording(SamaeTerminusCylinderRecording *a, SamaeTerminusCylinderRecording *b) {
    if (a == b || !a || !b) return NO;
    if (a.keyframes != b.keyframes || a.tilts != b.tilts) return NO;
    if (!sameTrack(a.page, b.page)) return NO;
    if (a.icons.count != b.icons.count) return NO;
    for (NSUInteger i = 0; i < a.icons.count; i++)
        if (!sameTrack(a.icons[i], b.icons[i])) return NO;
    return YES;
}

static int failures = 0;
static void expect(BOOL condition, const char *what) {
    if (!condition) { printf("FAIL %s\n", what); failures++; }
}

int main(void) { @autoreleasepool {
    NSArray<NSString *> *effects = SamaeTerminusCylinderAllEffects();
    SamaeTerminusCylinderGeometry g = {0};
    g.page = CGSizeMake(393, 760); g.screen = CGSizeMake(393, 852);
    g.columns = 4; g.rows = 6; g.maxIcons = 24; g.looseness = 1;
    g.firstCell = CGPointMake(38, 110); g.cellPitch = CGSizeMake(82, 98);
    NSArray<NSValue *> *icons = iconsFor(g.page);
    printf("effects=%lu device=%s\n", (unsigned long)effects.count, UIDevice.currentDevice.model.UTF8String);

    // A caller may fold the page into the icon tracks, so each call has to get
    // its own animation objects while the cache stays intact.
    NSString *cacheError = nil;
    NSTimeInterval t0 = CACurrentMediaTime();
    SamaeTerminusCylinderRecording *first = SamaeTerminusCylinderRecord(@[@"Cylinder"], g, icons, NO, &cacheError);
    NSTimeInterval cold = CACurrentMediaTime() - t0;
    expect(first != nil, "Cylinder records");
    expect(first.icons.count == icons.count, "Cylinder records every icon");
    NSTimeInterval t1 = CACurrentMediaTime();
    SamaeTerminusCylinderRecording *second = SamaeTerminusCylinderRecord(@[@"Cylinder"], g, icons, NO, &cacheError);
    NSTimeInterval warm = CACurrentMediaTime() - t1;
    expect(second != nil, "Cylinder records from cache");
    expect(first != second, "cache returns a distinct recording");
    expect(sameRecording(first, second), "cached recording has the same tracks and keyframes");
    expect(second.icons[0].move != first.icons[0].move, "cache returns distinct animation objects");
    // Damage the first result after it was cached. The cache must still hand
    // out the original keyframes.
    first.icons[0].move.values = @[];
    first.icons[0].move.keyTimes = @[];
    SamaeTerminusCylinderRecording *third = SamaeTerminusCylinderRecord(@[@"Cylinder"], g, icons, NO, &cacheError);
    expect(third != nil, "Cylinder records after a caller changed its result");
    expect(sameRecording(second, third), "caller mutation does not corrupt the cache");
    printf("CACHE Cylinder cold=%.6f warm=%.6f keyframes=%lu\n", cold, warm, (unsigned long)first.keyframes);

    NSString *cubeError = nil;
    SamaeTerminusCylinderRecording *cube1 = SamaeTerminusCylinderRecord(@[@"Cube"], g, icons, NO, &cubeError);
    SamaeTerminusCylinderRecording *cube2 = SamaeTerminusCylinderRecord(@[@"Cube"], g, icons, NO, &cubeError);
    expect(cube1.page != nil && cube1.icons == nil, "Cube is a page effect");
    expect(sameRecording(cube1, cube2), "cached page recording is identical");
    expect(cube2.page.move != cube1.page.move, "cached page animation is a distinct object");

    // Geometry and onIcons are part of the key.
    SamaeTerminusCylinderGeometry other = g;
    other.firstCell.x += 1;
    SamaeTerminusCylinderRecording *moved = SamaeTerminusCylinderRecord(@[@"Cube"], other, icons, NO, &cubeError);
    expect(moved != nil && moved != cube1, "geometry is part of the cache key");
    SamaeTerminusCylinderRecording *forced = SamaeTerminusCylinderRecord(@[@"Cube"], g, icons, YES, &cubeError);
    expect(forced != nil && forced.icons.count == icons.count && forced.page == nil,
           "onIcons is part of the cache key and forces icon tracks");
    SamaeTerminusCylinderRecording *plain = SamaeTerminusCylinderRecord(@[@"Cube"], g, icons, NO, &cubeError);
    expect(plain.page != nil && plain.icons == nil, "page and icon recordings do not share a cache entry");

    // Cold timings for all effects. This is what a first apply pays.
    double total = 0;
    int recordFailures = 0;
    for (NSString *effect in effects) {
        @autoreleasepool {
            NSString *error = nil;
            NSTimeInterval t = CACurrentMediaTime();
            SamaeTerminusCylinderRecording *r = SamaeTerminusCylinderRecord(@[effect], g, icons, NO, &error);
            double dt = CACurrentMediaTime() - t;
            total += dt;
            if (!r) { recordFailures++; printf("ERROR %s: %s\n", effect.UTF8String, error.UTF8String ?: "failed"); }
            else printf("REC %s\t%.6f\t%lu\t%s\n", effect.UTF8String, dt, (unsigned long)r.keyframes, r.icons ? "icons" : "page");
        }
    }
    printf("TOTAL %.6f failures=%d record_failures=%d cache_failures=%d\n", total, recordFailures, failures, failures);
    return (failures || recordFailures) ? 1 : 0;
} return 0; }
