//
//  SamaeTerminusIconThemer.h
//  Samae
//
//  SnowBoard-style icon themes applied once to SpringBoard's icons in memory.
//  Adapted from Cyanide-terminus' themer (AGPL-3.0), itself adapted from
//  d1y/cyanide-ios. No assets on disk are changed; a respring restores stock.
//

#ifndef SamaeTerminusIconThemer_h
#define SamaeTerminusIconThemer_h

#import <Foundation/Foundation.h>
#import <stdbool.h>

// Largest PNG the apply path accepts. Keep in step with the theme importer.
#define SAMAETERMINUS_THEMER_MAX_ICON_BYTES (1u << 18)   // 256 KB

// Corner radius of iOS 26/27 icons as a fraction of their width.
#define SAMAETERMINUS_THEMER_CORNER 0.26

// Applies a theme from a folder of `<bundleID>.png` files (alias names are
// resolved). Runs under a SpringBoard RemoteCall session.
bool SamaeTerminusThemerApplyInSession(const char *themePath);

// Applies PNG data keyed by icon file name or bundle identifier.
bool SamaeTerminusThemerApplyDataInSession(NSDictionary<NSString *, NSData *> *imageDataByKey);

// Gives every icon its usual image back.
bool SamaeTerminusThemerRestoreStockInSession(void);

#endif /* SamaeTerminusIconThemer_h */
