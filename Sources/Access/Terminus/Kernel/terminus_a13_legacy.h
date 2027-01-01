//
//  terminus_a13_legacy.h
//  Terminus
//
//  A13 (39-bit) RemoteCall backed by upstream Terminus's Legacy engine.
//

#ifndef SAMAETERMINUS_A13_LEGACY_H
#define SAMAETERMINUS_A13_LEGACY_H

#import <Foundation/Foundation.h>
#import <stdbool.h>
#import <stdint.h>

NS_ASSUME_NONNULL_BEGIN

/// True on an iOS 27 Terminus A13 target (an exact 24B156/24B119 row with a
/// loaded kernelcache), independent of whether KRW is ready yet.
bool TerminusA13LegacyDevice(void);

/// True when KRW is up and the running phone is an A13 Terminus target.
bool TerminusA13LegacySessionSupported(void);

/// Starts a Legacy session against a non-main SpringBoard thread. The
/// argument contains a user-readable failure reason when this returns false.
bool TerminusA13LegacySessionStart(NSString * _Nullable * _Nullable error);
/// Starts a Legacy session against a named process. SpringBoard keeps the
/// non-main thread; other targets use their first available thread.
bool TerminusA13LegacySessionStartForProcess(
    NSString *processName, NSString * _Nullable * _Nullable error);

/// Restores the target thread and clears the exception action installed by
/// this session. Idempotent.
void TerminusA13LegacySessionStop(void);

bool TerminusA13LegacySessionActive(void);
int TerminusA13LegacySessionPID(void);
uint64_t TerminusA13LegacySessionGeneration(void);
uint64_t TerminusA13LegacyTargetVmMap(void);

bool TerminusA13LegacyCallName(const char *name, const uint64_t args[8],
                               uint64_t * _Nullable result);
bool TerminusA13LegacyCallAddress(uint64_t address, const uint64_t args[8],
                                  uint64_t * _Nullable result);
bool TerminusA13LegacyLastCallOK(void);

/// True when teardown was not proven clean and a device restart is required.
bool TerminusA13LegacyNeedsRestart(void);
// A Legacy session has already been installed in this app launch.
bool TerminusA13LegacySessionUsed(void);

NS_ASSUME_NONNULL_END

#endif
