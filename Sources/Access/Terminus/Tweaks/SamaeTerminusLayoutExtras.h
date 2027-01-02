//
//  SamaeTerminusLayoutExtras.h
//  Ported from the upstream one-shot tweak implementation
//    - dock_and_home_spacing.m
//    - dock_and_homescreen_scaling.m
//  Patches SpringBoard's SBIconController layout config so the home grid
//  and dock can take extra padding and per-icon scaling.
//

#ifndef SamaeTerminusLayoutExtrasH
#define SamaeTerminusLayoutExtrasH

#import <stdbool.h>

// Adds extra padding to SBIconController's root layout insets. Defaults are
// top=60 left=27 bottom=100 right=27; these arguments are *additional* deltas
// (negative is allowed but won't go below the layout's hard minimums).
bool SamaeTerminusLayoutExtrasHomeSpacingInSession(double extraLeft,
                                              double extraRight,
                                              double extraTop,
                                              double extraBottom);

// Adds extra left/right inset to the dock layout. Default left/right = 16.
bool SamaeTerminusLayoutExtrasDockSpacingInSession(double extraLeft, double extraRight);

// Sets per-icon image info (width/height/cornerRadius) at scale * 60pt.
// scale must be in (0, 2].
bool SamaeTerminusLayoutExtrasHomeScaleInSession(double scale);
bool SamaeTerminusLayoutExtrasDockScaleInSession(double scale);

// Progress of the home-screen icon resize (iOS 18 path), called on the
// applying thread: once with pagesDone=0 after the pages are found, then after
// each page. iconsDone/iconsTotal count icon views.
typedef void (^SamaeTerminusLayoutProgressHandler)(int pagesDone, int pagesTotal,
                                        int iconsDone, int iconsTotal);
void SamaeTerminusLayoutExtrasSetProgressHandler(SamaeTerminusLayoutProgressHandler handler);

// Reads the device type and screen scale for icon sizing. Call once on the
// main thread at launch; the icon resize itself runs off-main.
void SamaeTerminusLayoutExtrasPrepareDeviceInfo(void);

// Convenience: applies all four if their values are meaningful. scale<=0
// means "leave alone". Badges have a scale of their own (iOS 26 and later);
// 0 gives them the scale of their icons.
bool SamaeTerminusLayoutExtrasApplyInSession(double extraLeft,
                                       double extraRight,
                                       double extraTop,
                                       double extraBottom,
                                       double extraDockLeft,
                                       double extraDockRight,
                                       double homeScale,
                                       double dockScale,
                                       double homeBadgeScale,
                                       double dockBadgeScale);

// Restores the live layout state owned by Layout Extras to SpringBoard's
// native/default configuration. This does not change the user's saved slider
// values; the caller clears only the applied-state marker after success.
bool SamaeTerminusLayoutExtrasRestoreInSession(void);

#endif
