// SPDX-License-Identifier: AGPL-3.0-only
//
//  SamaeTerminusRemoteCallShim.m
//  Samae

#import "SamaeTerminusRemoteCallShim.h"
#import "SamaeTerminusRemoteObjC.h"
#import "../Kernel/terminus_duo_selftest.h"

@implementation RemoteCall {
    RemoteCallSession *_session;
    BOOL _usesDuoSession;
}

+ (instancetype)duoSessionCall {
    RemoteCall *call = [[self alloc] init];
    if (!call) return nil;
    call->_usesDuoSession = YES;
    return call;
}

- (instancetype)initWithWrappedSession:(RemoteCallSession *)session {
    self = [super init];
    if (!self) return nil;
    _usesDuoSession = NO;
    _session = session;
    return self;
}

- (instancetype)initWithProcess:(NSString *)process
              useMigFilterBypass:(BOOL)useMigFilterBypass {
    self = [super init];
    if (!self) return nil;
    _usesDuoSession = NO;
    _session = [[RemoteCallSession alloc] initWithProcess:process
                                       useMigFilterBypass:useMigFilterBypass];
    if (!_session) return nil;
    return self;
}

- (RemoteCallSession *)session { return _session; }
- (BOOL)usesDuoSession { return _usesDuoSession; }

- (int)destroyRemoteCall {
    // A Duo session holds SpringBoard's main thread between calls. This wrapper
    // exists for one SpringBoard action, so release the session when the action
    // finishes; leaving it open freezes SpringBoard shortly after the tweak.
    if (_usesDuoSession) {
        TerminusDuoGeneralSessionStop();
        _usesDuoSession = NO;
        return 0;
    }
    int result = _session ? [_session destroyRemoteCall] : 0;
    _session = nil;
    return result;
}

- (NSUInteger)doRemoteCallStableWithTimeout:(int)timeout
                               functionName:(char *)name
                            functionPointer:(void *)ptr
                                      args:(uint64_t *)args
                                  argCount:(NSUInteger)argCount {
    uint64_t a[8] = {0};
    NSUInteger count = MIN(argCount, (NSUInteger)8);
    for (NSUInteger i = 0; i < count; i++) a[i] = args[i];
    if (_session) {
        return (NSUInteger)[_session doRemoteCallStableWithTimeout:timeout
                                                   functionAddress:(uint64_t)(uintptr_t)ptr
                                                      functionName:name
                                                                x0:a[0] x1:a[1]
                                                                x2:a[2] x3:a[3]
                                                                x4:a[4] x5:a[5]
                                                                x6:a[6] x7:a[7]];
    }
    if (_usesDuoSession) {
        return (NSUInteger)do_remote_call_stable(timeout, name,
            a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]);
    }
    return 0;
}
@end

uint64_t remote_sel(RemoteCall *proc, const char *name) {
    if (proc.session) return r_session_sel(proc.session, name);
    return proc.usesDuoSession ? r_sel(name) : 0;
}

uint64_t remote_getClass(RemoteCall *proc, const char *name) {
    if (proc.session) return r_session_class(proc.session, name);
    return proc.usesDuoSession ? r_class(name) : 0;
}

uint64_t remote_msg(RemoteCall *proc, uint64_t obj, uint64_t sel,
                    uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3) {
    if (proc.session)
        return r_session_msg(proc.session, obj, sel, a0, a1, a2, a3);
    return proc.usesDuoSession ? r_msg(obj, sel, a0, a1, a2, a3) : 0;
}

uint64_t remote_NSString(RemoteCall *proc, const char *str) {
    if (proc.session) return r_session_nsstr_retained(proc.session, str);
    return proc.usesDuoSession ? r_nsstr_retained(str) : 0;
}
