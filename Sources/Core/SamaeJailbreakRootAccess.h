// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeJailbreakRootAccess.h
//  One-shot root helper used only by the Samae JB target.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT BOOL SamaeJailbreakRootHelperPresent(void);
FOUNDATION_EXPORT BOOL SamaeJailbreakRootProbe(NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeJailbreakRootWrite(NSString *path, NSData *data,
                                               BOOL create,
                                               NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeJailbreakRootRemove(NSString *path,
                                                NSString * _Nullable * _Nullable error);

NS_ASSUME_NONNULL_END
