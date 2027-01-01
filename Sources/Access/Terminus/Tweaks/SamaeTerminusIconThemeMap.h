//
//  SamaeTerminusIconThemeMap.h
//  Samae
//
//  Maps SnowBoard/IconBundles icon file names, common aliases and Android
//  package names to iOS bundle identifiers. Adapted from Cyanide-terminus
//  (AGPL-3.0), itself adapted from d1y/cyanide-ios.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Resolves one icon file name to a bundle identifier. Returns nil when the
// name cannot be resolved.
NSString *_Nullable SamaeTerminusMappedIconBundleID(NSString *name,
                                                     BOOL *_Nullable usedAlias);

// Every bundle identifier a single theme image should be applied to.
NSArray<NSString *> *SamaeTerminusMappedIconBundleIDs(NSString *name,
                                                      BOOL *_Nullable usedAlias);

NS_ASSUME_NONNULL_END
