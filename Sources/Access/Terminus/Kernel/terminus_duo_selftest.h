#import <Foundation/Foundation.h>
#import <sys/types.h>

NS_ASSUME_NONNULL_BEGIN

BOOL TerminusDuoRemoteCallSupported(void);
/// YES when a SpringBoard session can stay open for live tweaks: Duo is
/// available, the session is local (not proxied to the helper), and the target
/// can give its main run loop back between commands.
BOOL TerminusDuoLiveSessionSupported(void);
BOOL TerminusDuoRemoteCallSelfTest(pid_t * _Nullable remotePidOut,
                                   NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoFiveIconDemo(NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoMemoryProbe(NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoGeneralSessionActive(void);
// YES when the next session needs a new Samae process: the worker has
// exited, or the worker is quarantined. False while a session is open.
BOOL TerminusDuoSessionUsedUp(void);
BOOL TerminusDuoGeneralSessionStart(NSString * _Nullable * _Nullable errorOut);
/// Same, but passes the session's progress lines to `logger`. It is called on
/// the session thread while SpringBoard may be parked, so it must not block.
BOOL TerminusDuoGeneralSessionStartWithLogger(
    void (^_Nullable logger)(NSString *line),
    NSString * _Nullable * _Nullable errorOut);
/// Same, targeting `processName` (for example CarPlay or thermalmonitord).
BOOL TerminusDuoGeneralSessionStartForProcessWithLogger(
    NSString *processName,
    void (^_Nullable logger)(NSString *line),
    NSString * _Nullable * _Nullable errorOut);
void TerminusDuoGeneralSessionStop(void);
/// Stop the target session because SpringBoard itself is about to restart.
/// Ordinary app close detaches only; this path also stops the helper's target
/// session so it cannot retain a handler on a dead SpringBoard.
void TerminusDuoGeneralSessionStopForSpringBoardRestart(void);
BOOL TerminusDuoGeneralSelfTest(NSString * _Nullable * _Nullable errorOut);
/// Resolves and reports the live process/task/thread/IPC RemoteCall layout
/// without installing an exception handler or dispatching target code.
BOOL TerminusDynamicLayoutSelfTest(NSString * _Nullable * _Nullable errorOut);

NS_ASSUME_NONNULL_END
