// SPDX-License-Identifier: AGPL-3.0-only
//
//  SamaeTerminusRemoteCallShim.h
//  Samae
//
//  Small compatibility layer that keeps Samae's existing SpringBoard tweak
//  helpers on Terminus's RemoteCallSession. The kernel/session implementation
//  is Terminus's; this only adapts the older helper signatures.

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "../TaskRop/RemoteCall.h"

@interface RemoteCall : NSObject
@property (nonatomic, readonly) RemoteCallSession *session;
/// True for a wrapper around Terminus's Duo SpringBoard session. Such a wrapper
/// has no legacy init_remote_call session, but releasing it stops the shared
/// Duo session so SpringBoard's main thread is handed back.
@property (nonatomic, readonly) BOOL usesDuoSession;
/// Wrap the already-running Duo general session. Call only after
/// TerminusDuoGeneralSessionStart succeeded.
+ (instancetype)duoSessionCall;
/// Wrap an already-open legacy session so helpers that take a RemoteCall can
/// share it. The wrapper does not own the session; the caller still destroys
/// the session it created.
- (instancetype)initWithWrappedSession:(RemoteCallSession *)session;
- (instancetype)initWithProcess:(NSString *)process
              useMigFilterBypass:(BOOL)useMigFilterBypass;
- (int)destroyRemoteCall;
- (NSUInteger)doRemoteCallStableWithTimeout:(int)timeout
                               functionName:(char *)name
                            functionPointer:(void *)ptr
                                      args:(uint64_t *)args
                                  argCount:(NSUInteger)argCount;
@end

uint64_t remote_sel(RemoteCall *proc, const char *name);
uint64_t remote_getClass(RemoteCall *proc, const char *name);
uint64_t remote_msg(RemoteCall *proc, uint64_t obj, uint64_t sel,
                    uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3);
uint64_t remote_NSString(RemoteCall *proc, const char *str);

#define RemoteArbCall(instance, _pc, ...) \
    [instance doRemoteCallStableWithTimeout:5 functionName:(char *)#_pc \
        functionPointer:(void *)(_pc) \
        args:(uint64_t[]){__VA_ARGS__} \
        argCount:sizeof((uint64_t[]){__VA_ARGS__})/sizeof(uint64_t)]
