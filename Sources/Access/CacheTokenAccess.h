// SPDX-License-Identifier: GPL-3.0-only
//
//  CacheTokenAccess.h
//  Splork
//
//  Unified MobileGestalt cache token acquisition adapted for Samae.
//
//  iOS <= 27.2: legacy class-7 Caches-symlink route.
//  iOS 27.3+: crash-recoverable, LiveContainer-protected App Group race.
//
//  Samae only needs the acquired, process-wide type3 token over
//  .../systemgroup.com.apple.mobilegestaltcache/Library/Caches. The standalone
//  Splork read/test/write/restore PoC helpers are not compiled into Samae.

#ifndef CacheTokenAccess_h
#define CacheTokenAccess_h

#import <Foundation/Foundation.h>

/// Acquires and consumes the MobileGestalt Caches scope. Returns @{ @"ok",
/// @"handle", @"mode", @"os", @"group", @"lines" }. The handle stays consumed
/// for the process lifetime; the caller must not release it.
NSDictionary<NSString *, id> *hd_cache_acquire(void);

#endif /* CacheTokenAccess_h */
