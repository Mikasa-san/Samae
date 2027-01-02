#import "terminus_duo_selftest.h"
#import "../Engine/Sources/KRW/duo_milestone.h"
#import "../Engine/Sources/KRW/krw_private.h"
#import "../Engine/Sources/KRW/rc_layout.h"
#import "../Engine/Sources/KRW/duo_worker_io.h"
#import "terminus_backend.h"
#import "kexploit_opa334.h"
#import "../TaskRop/RemoteCall.h"
#import <dispatch/dispatch.h>

static dispatch_once_t gTerminusDuoWorkerOnce;
static RCDuoWorkerIO gTerminusDuoGeneralIO = {.fd = -1};
static BOOL gTerminusDuoGeneralActive = NO;
static BOOL gTerminusDuoGeneralAttached = NO;
static NSString * const kTerminusDuoSpringBoardPIDKey =
    @"SamaeTerminusSpringBoardPID";

// The worker now serves sequential sessions for the life of this app process,
// so a clean session end no longer uses up the worker. It is only "used up"
// once it has been started and has exited (for example, because the listener
// could not be created). A worker that is still starting up has not exited.
static BOOL gTerminusDuoWorkerUsed = NO;

static void TerminusDuoWorkerLogSink(const char *line) {
    // printf is mirrored into the shareable log by SamaeTerminusLog.h,
    // whereas the worker's stderr lines never reached it.
    if (line && line[0]) printf("[DUO-WORKER] %s\n", line);
}

// Every remote call writes several of these lines, thousands per run. Without
// Verbose logging only problems and the start/stop waits are worth showing.
static BOOL TerminusDuoSessionLineIsNotable(NSString *line) {
    if ([line hasPrefix:@"RC DUO START "] || [line hasPrefix:@"RC DUO STOP "]) return YES;
    for (NSString *problem in @[ @"fail", @"error=", @" valid=0", @" ok=0", @"timeout=1",
                                 @"quarantin", @"stalled", @"TARGET_GONE" ]) {
        if ([line rangeOfString:problem options:NSCaseInsensitiveSearch].location != NSNotFound) return YES;
    }
    return NO;
}

static krw_log_block_t TerminusDuoSessionLoggerOrDefault(
    void (^logger)(NSString *line)) {
    if (logger) return [logger copy];
    // Verbose off. The last hidden line goes out with the next shown one, so a
    // session that stalls still says where it stopped.
    NSObject *lock = [NSObject new];
    __block NSString *lastHidden = nil;
    return [^(NSString *line) {
        NSString *before = nil;
        @synchronized (lock) {
            if (!TerminusDuoSessionLineIsNotable(line)) { lastHidden = line; return; }
            before = lastHidden;
            lastHidden = nil;
        }
        if (before) printf("%s\n", before.UTF8String);
        printf("%s\n", line.UTF8String);
    } copy];
}

static void TerminusDuoCloseWorkerSocket(BOOL quarantined) {
    if (gTerminusDuoGeneralIO.fd >= 0) {
        if (quarantined) RCDuoWorkerIOAbort(&gTerminusDuoGeneralIO);
        else RCDuoWorkerIOClose(&gTerminusDuoGeneralIO);
    }
    gTerminusDuoGeneralIO.fd = -1;
}

BOOL TerminusDuoSessionUsedUp(void) {
    if (terminus_backend_is_helper_client()) return NO;
    if (TerminusDuoGeneralSessionActive()) return NO;
    // A quarantined worker must not serve another session; the target needs
    // a reboot, not a new connection.
    if (krw_duo_worker_io_quarantined()) return YES;
    // A session thread that timed out starting or stopping may still be
    // unwinding in kernel I/O; do not stack another session onto it.
    if (krw_duo_general_session_start_stalled()) return YES;
    return gTerminusDuoWorkerUsed && RCDuoWorkerIOServerExited();
}

static void TerminusDuoStartWorker(void) {
    gTerminusDuoWorkerUsed = YES;
    RCDuoWorkerIOSetLogSink(TerminusDuoWorkerLogSink);
    dispatch_once(&gTerminusDuoWorkerOnce, ^{
        RCDuoWorkerIOPrepareLocalToken();
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            RCDuoWorkerIOServer();
        });
    });
}

BOOL TerminusDuoRemoteCallSupported(void) {
    if (!terminus_backend_springboard_session_supported()) return NO;
    return krw_duo_remotecall_milestone_is_supported() ? YES : NO;
}

BOOL TerminusDuoLiveSessionSupported(void) {
    if (!TerminusDuoRemoteCallSupported()) return NO;
    // The helper proxies commands but has no way to run the target main run
    // loop on request, so a live tweak can't keep SpringBoard responsive
    // through it.
    if (terminus_backend_is_helper_client()) return NO;
    return krw_duo_general_pump_supported() ? YES : NO;
}

BOOL TerminusDuoGeneralSessionActive(void) {
    if (terminus_backend_is_helper_client())
        return terminus_backend_helper_duo_active();
    return gTerminusDuoGeneralActive && krw_duo_general_session_active();
}

BOOL TerminusDynamicLayoutSelfTest(NSString **errorOut) {
    if (!krw_is_ready()) {
        if (errorOut) *errorOut = @"KRW is not initialized";
        return NO;
    }
    NSString *layoutError = nil;
    if (!RCDemoResolveTarget(&layoutError)) {
        if (errorOut) *errorOut = layoutError ?:
            @"live RemoteCall layout did not resolve";
        printf("[TERMINUS] layout self-test FAIL: %s\n",
               (layoutError ?: @"unknown error").UTF8String);
        return NO;
    }
    const RCDemoLayout *layout = RCDemoCurrentLayout();
    RCDemoTarget target = RCDemoCurrentTarget();
    if (!layout || layout->kernel_va_bits != 39 &&
                    layout->kernel_va_bits != 42) {
        if (errorOut) *errorOut = @"resolved layout has no VA width";
        return NO;
    }
    uint64_t proc = 0, task = 0;
    NSString *resolveError = nil;
    BOOL procOK = RCDemoResolveProcByPID(getpid(), &proc, &resolveError) &&
                  proc == layout->self_proc;
    BOOL taskOK = procOK &&
        RCDemoResolveTaskForProc(layout->self_proc, &task, &resolveError) &&
        task == layout->self_task;
    BOOL shapeOK = layout->pid_hash_descriptor != 0 &&
        layout->thread_ro_exc_actions != 0 &&
        layout->exception_action_size != 0 &&
        layout->tro_lock_return != 0;
    BOOL targetOK = layout->kernel_va_bits == 42
        ? target == RCDemoTargetDuo && krw_uses_socket_carrier()
        : target == RCDemoTargetLegacy;
    printf("[TERMINUS] layout self-test: %s target=%s va=%u proc=%#llx "
           "task=%#llx name_fields=%u ro_exc=%#x action_size=%u "
           "tro_lock=%#llx tro_spill=%d pid_hash=%#llx socket=%d\n",
           procOK && taskOK && shapeOK && targetOK ? "PASS" : "FAIL",
           target == RCDemoTargetDuo ? "duo" :
               (target == RCDemoTargetLegacy ? "legacy" : "unsupported"),
           layout->kernel_va_bits,
           layout->self_proc, layout->self_task,
           layout->proc_name_count, layout->thread_ro_exc_actions,
           layout->exception_action_size, layout->tro_lock_return,
           layout->tro_spill_from_fp, layout->pid_hash_descriptor,
           krw_uses_socket_carrier() ? 1 : 0);
    if (!procOK || !taskOK) {
        if (errorOut) *errorOut = resolveError ?: @"layout round trip failed";
        return NO;
    }
    if (!shapeOK) {
        if (errorOut) *errorOut = @"resolved RemoteCall fields are incomplete";
        return NO;
    }
    if (!targetOK) {
        if (errorOut) *errorOut = layout->kernel_va_bits == 42
            ? @"42-bit layout is not a socket-backed Duo target"
            : @"39-bit layout did not resolve as Legacy";
        return NO;
    }
    return YES;
}

BOOL TerminusDuoGeneralSessionStart(NSString **errorOut) {
    return TerminusDuoGeneralSessionStartWithLogger(nil, errorOut);
}

BOOL TerminusDuoGeneralSessionStartWithLogger(void (^logger)(NSString *line),
                                              NSString **errorOut) {
    // Upstream's Duo engine requires a 42-bit kernel. The 39-bit A13 path
    // reads the wrong address width and has panicked an 11 Pro; fail closed
    // before touching the target rather than relying on every caller's gate.
    if (!terminus_backend_springboard_session_supported()) {
        if (errorOut) *errorOut = @"The SpringBoard session is not supported on this iPhone";
        return NO;
    }
    // First-run handoff: if this is Terminus and the helper does not own the
    // session yet, install it in handoff mode, shut down this process's local
    // KRW chain, and attach. The helper's Duo/SpringBoard target session then
    // owns the remote session from the start, including the first app close.
    if (!terminus_backend_is_helper_process() &&
        !terminus_backend_is_helper_client() &&
        terminus_backend_target_supported() &&
        kexploit_krw_ready()) {
        (void)terminus_backend_transition_to_helper();
    }
    // Persistent helper path: the Duo/SpringBoard target session lives in the
    // helper. Attach to it instead of starting a second target session in this
    // process, so closing the app does not tear the target session down.
    if (!terminus_backend_is_helper_process() &&
        (terminus_backend_is_helper_client() ||
         terminus_backend_helper_available())) {
        if (!terminus_backend_is_helper_client() &&
            !terminus_backend_helper_attach()) {
            if (errorOut) *errorOut = @"Could not attach to the persistent Terminus helper";
            return NO;
        }
        pid_t helperPid = 0;
        uint64_t helperGeneration = 0;
        NSString *helperError = nil;
        if (!terminus_backend_helper_duo_start(&helperPid, &helperGeneration,
                                               &helperError)) {
            if (errorOut) *errorOut = helperError ?:
                @"Could not start the helper's Duo target session";
            return NO;
        }
        remote_call_set_duo_session(helperPid);
        if (helperPid > 1) {
            [[NSUserDefaults standardUserDefaults]
                setInteger:helperPid forKey:kTerminusDuoSpringBoardPIDKey];
        }
        gTerminusDuoGeneralActive = YES;
        gTerminusDuoGeneralAttached = YES;
        return YES;
    }
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (errorOut) *errorOut = @"Duo RemoteCall target unsupported";
        return NO;
    }
    if (TerminusDuoCleanupRequiresReboot()) {
        if (errorOut) *errorOut = TerminusDuoCleanupReopenSuffices()
            ? @"Reopen Samae before the next run"
            : @"A previous Duo session retained SpringBoard's "
              @"exception handler; reboot the iPhone before retrying";
        return NO;
    }
    if (gTerminusDuoGeneralActive && krw_duo_general_session_active())
        return YES;
    if (TerminusDuoSessionUsedUp()) {
        if (errorOut) *errorOut = @"Reopen Samae before the next run";
        return NO;
    }

    // Hint the SpringBoard PID instead of walking ~245 allproc entries (81s on
    // A13). The target session validates the PID's kernel p_comm and falls back
    // to the name walk if the cached/default PID is stale.
    NSUserDefaults *duoDefaults = NSUserDefaults.standardUserDefaults;
    pid_t targetHint = (pid_t)[duoDefaults integerForKey:
        kTerminusDuoSpringBoardPIDKey];
    if (targetHint <= 1) targetHint = 37;   // SpringBoard's usual early PID
    krw_duo_set_target_pid_hint(targetHint);
    krw_kread_bulk_session_end();
    if (gTerminusDuoGeneralIO.fd >= 0)
        RCDuoWorkerIOAbort(&gTerminusDuoGeneralIO);
    TerminusDuoStartWorker();

    NSError *error = nil;
    gTerminusDuoGeneralIO.fd = -1;
    printf("[SESSION] Connecting to Duo worker...\n");
    BOOL connected = RCDuoWorkerIOConnect(&gTerminusDuoGeneralIO, NULL, &error);
    if (connected) {
        printf("[SESSION] Duo worker connected; arming target session...\n");
    } else {
        printf("[SESSION] Duo worker connect failed: %s\n",
               error.localizedDescription.UTF8String ?: "unknown");
    }
    BOOL attached = connected &&
        krw_duo_attach_worker_io(&gTerminusDuoGeneralIO, &error);
    if (!attached) {
        if (connected) {
            printf("[SESSION] Duo worker attach failed: %s\n",
                   error.localizedDescription.UTF8String ?: "unknown");
        }
        krw_duo_detach_worker_io();
        TerminusDuoCloseWorkerSocket(krw_duo_worker_io_quarantined());
        gTerminusDuoGeneralAttached = NO;
        if (errorOut) *errorOut = error.localizedDescription ?:
            @"Duo worker attach failed";
        return NO;
    }

    // Copied by TerminusDuoSessionLoggerOrDefault / krw_duo_general_session_start.
    void (^sessionLogger)(NSString *) = TerminusDuoSessionLoggerOrDefault(logger);
    BOOL started = krw_duo_general_session_start(sessionLogger, &error);
    if (!started) {
        printf("[SESSION] Duo session start failed: %s\n",
               error.localizedDescription.UTF8String ?: "unknown");
        krw_duo_detach_worker_io();
        TerminusDuoCloseWorkerSocket(krw_duo_worker_io_quarantined());
        gTerminusDuoGeneralAttached = NO;
        if (errorOut) *errorOut = error.localizedDescription ?:
            @"Duo general session start failed";
        return NO;
    }

    pid_t pid = krw_duo_general_session_pid();
    remote_call_set_duo_session(pid);
    if (pid > 1) {
        [duoDefaults setInteger:pid forKey:kTerminusDuoSpringBoardPIDKey];
    }
    gTerminusDuoGeneralAttached = YES;
    gTerminusDuoGeneralActive = YES;
    return YES;
}

BOOL TerminusDuoGeneralSessionStartForProcessWithLogger(
    NSString *processName,
    void (^logger)(NSString *line),
    NSString **errorOut) {
    if (!processName.length || [processName isEqualToString:@"SpringBoard"]) {
        return TerminusDuoGeneralSessionStartWithLogger(logger, errorOut);
    }
    // The helper currently proxies only the SpringBoard session. Refuse a
    // named target rather than letting it silently attach to SpringBoard.
    if (terminus_backend_is_helper_client()) {
        if (errorOut) *errorOut = @"Named target sessions are not available through the helper";
        return NO;
    }
    if (!terminus_backend_springboard_session_supported()) {
        if (errorOut) *errorOut = @"The Duo session is not supported on this iPhone";
        return NO;
    }
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (errorOut) *errorOut = @"Duo RemoteCall target unsupported";
        return NO;
    }
    if (TerminusDuoCleanupRequiresReboot()) {
        if (errorOut) *errorOut = TerminusDuoCleanupReopenSuffices()
            ? @"Close Samae and open it again before the next run"
            : @"A previous Duo session retained an exception handler; "
              @"reboot the iPhone before retrying";
        return NO;
    }
    if (gTerminusDuoGeneralActive && krw_duo_general_session_active()) {
        if (errorOut) *errorOut = @"Another Duo session is still active";
        return NO;
    }
    if (TerminusDuoSessionUsedUp()) {
        if (errorOut) *errorOut = @"Close Samae and open it again before the next run";
        return NO;
    }

    krw_duo_set_target_pid_hint(0);
    krw_kread_bulk_session_end();
    if (gTerminusDuoGeneralIO.fd >= 0)
        RCDuoWorkerIOAbort(&gTerminusDuoGeneralIO);
    TerminusDuoStartWorker();

    NSError *error = nil;
    gTerminusDuoGeneralIO.fd = -1;
    printf("[SESSION] Connecting to Duo worker for %s...\n",
           processName.UTF8String);
    BOOL connected = RCDuoWorkerIOConnect(&gTerminusDuoGeneralIO, NULL, &error);
    if (connected) {
        printf("[SESSION] Duo worker connected; arming %s session...\n",
               processName.UTF8String);
    } else {
        printf("[SESSION] Duo worker connect failed: %s\n",
               error.localizedDescription.UTF8String ?: "unknown");
    }
    BOOL attached = connected &&
        krw_duo_attach_worker_io(&gTerminusDuoGeneralIO, &error);
    if (!attached) {
        krw_duo_detach_worker_io();
        TerminusDuoCloseWorkerSocket(krw_duo_worker_io_quarantined());
        gTerminusDuoGeneralAttached = NO;
        if (errorOut) *errorOut = error.localizedDescription ?:
            @"Duo worker attach failed";
        return NO;
    }

    void (^sessionLogger)(NSString *) = TerminusDuoSessionLoggerOrDefault(logger);
    BOOL started = krw_duo_general_session_start_for_process(
        processName.UTF8String, sessionLogger, &error);
    if (!started) {
        printf("[SESSION] Duo session start failed: %s\n",
               error.localizedDescription.UTF8String ?: "unknown");
        krw_duo_detach_worker_io();
        TerminusDuoCloseWorkerSocket(krw_duo_worker_io_quarantined());
        gTerminusDuoGeneralAttached = NO;
        if (errorOut) *errorOut = error.localizedDescription ?:
            @"Duo general session start failed";
        return NO;
    }

    pid_t pid = krw_duo_general_session_pid();
    remote_call_set_duo_session(pid);
    gTerminusDuoGeneralAttached = YES;
    gTerminusDuoGeneralActive = YES;
    return YES;
}

void TerminusDuoGeneralSessionStopForSpringBoardRestart(void) {
    if (terminus_backend_is_helper_client()) {
        // SpringBoard is about to die. The helper's target thread/handler must
        // not be left pointing at the old process.
        (void)terminus_backend_helper_duo_stop();
        remote_call_clear_duo_session();
        gTerminusDuoGeneralActive = NO;
        gTerminusDuoGeneralAttached = NO;
        return;
    }
    TerminusDuoGeneralSessionStop();
}

void TerminusDuoGeneralSessionStop(void) {
    // The helper owns the target session. Detach the app's RemoteCall from it
    // but do not stop the helper's session; that is the point of persistence.
    if (terminus_backend_is_helper_client()) {
        remote_call_clear_duo_session();
        gTerminusDuoGeneralActive = NO;
        gTerminusDuoGeneralAttached = NO;
        return;
    }
    if (!gTerminusDuoGeneralActive && !gTerminusDuoGeneralAttached) {
        if (gTerminusDuoGeneralIO.fd >= 0)
            TerminusDuoCloseWorkerSocket(YES);
        return;
    }
    remote_call_clear_duo_session();
    krw_duo_general_session_stop();
    if (gTerminusDuoGeneralAttached) krw_duo_detach_worker_io();
    // The server already drains the carrier once on connection close; an
    // extra client OpQuiesce before OpClose doubled the time the worker stayed
    // out of accept() between sequential runs. Always close the fd even when
    // quarantined (via raw shutdown+close) so the server never serves a ghost.
    TerminusDuoCloseWorkerSocket(krw_duo_worker_io_quarantined());
    gTerminusDuoGeneralAttached = NO;
    gTerminusDuoGeneralActive = NO;
}

static BOOL TerminusDuoRunRemoteCall(BOOL fiveIcon, BOOL memoryProbe,
                                     pid_t *remotePidOut,
                                     NSString **errorOut) {
    if (!krw_duo_remotecall_milestone_is_supported()) {
        if (errorOut) *errorOut = @"Duo RemoteCall target unsupported";
        return NO;
    }
    if (TerminusDuoSessionUsedUp()) {
        if (errorOut) *errorOut = @"Reopen Samae before the next run";
        return NO;
    }

    // Prefer the cached SpringBoard PID over the allproc name walk.  The
    // one-shot tests are the stable-RemoteCall path; the long walk is wasted
    // work and eats the watchdog budget before the target is even armed.
    NSUserDefaults *duoDefaults = NSUserDefaults.standardUserDefaults;
    pid_t targetHint = (pid_t)[duoDefaults integerForKey:
        kTerminusDuoSpringBoardPIDKey];
    if (targetHint <= 1) targetHint = 37;
    krw_duo_set_target_pid_hint(targetHint);

    // Terminus's kernel self-test leaves its Terminus bulk-read session open.
    // The Duo worker owns that session during a remote call, so close the
    // outer session first or its read-session begin is rejected with -4.
    krw_kread_bulk_session_end();

    TerminusDuoStartWorker();

    RCDuoWorkerIO io = {.fd = -1};
    NSError *error = nil;
    BOOL connected = RCDuoWorkerIOConnect(&io, NULL, &error);
    BOOL attached = connected && krw_duo_attach_worker_io(&io, &error);
    pid_t remotePid = 0;
    BOOL passed = NO;
    if (attached) {
        if (memoryProbe) {
            passed = krw_duo_memory_probe(
                ^(NSString *line) { (void)line; }, &error);
        } else if (fiveIcon) {
            passed = krw_duo_five_icon_demo(
                ^(NSString *line) { (void)line; }, &error);
        } else {
            passed = krw_duo_remotecall_getpid(
                &remotePid, ^(NSString *line) { (void)line; }, &error);
        }
    }

    if (attached) krw_duo_detach_worker_io();
    if (io.fd >= 0) {
        if (krw_duo_worker_io_quarantined()) RCDuoWorkerIOAbort(&io);
        else RCDuoWorkerIOClose(&io);
    }
    if (passed && TerminusDuoCleanupRequiresReboot()) {
        if (errorOut) *errorOut = @"Duo target handler was not cleared; restart the iPhone before retrying";
        return NO;
    }

    if (passed) {
        if (remotePidOut) *remotePidOut = remotePid;
        return YES;
    }
    if (errorOut) *errorOut = error.localizedDescription ?:
        (memoryProbe ? @"Duo memory probe failed" :
         (fiveIcon ? @"Duo five-icon demo failed" : @"Duo RemoteCall failed"));
    return NO;
}

BOOL TerminusDuoRemoteCallSelfTest(pid_t *remotePidOut, NSString **errorOut) {
    return TerminusDuoRunRemoteCall(NO, NO, remotePidOut, errorOut);
}

BOOL TerminusDuoFiveIconDemo(NSString **errorOut) {
    return TerminusDuoRunRemoteCall(YES, NO, NULL, errorOut);
}

BOOL TerminusDuoMemoryProbe(NSString **errorOut) {
    return TerminusDuoRunRemoteCall(NO, YES, NULL, errorOut);
}

BOOL TerminusDuoGeneralSelfTest(NSString **errorOut) {
    NSString *errorMessage = nil;
    if (!TerminusDuoGeneralSessionStart(&errorMessage)) {
        if (errorOut) *errorOut = errorMessage ?: @"Duo general session start failed";
        return NO;
    }

    BOOL passed = NO;
    pid_t sessionPid = krw_duo_general_session_pid();
    uint64_t remotePid = do_remote_call_stable(5, "getpid",
                                               0, 0, 0, 0, 0, 0, 0, 0);
    if (remotePid != (uint64_t)sessionPid || !remotePid) {
        errorMessage = [NSString stringWithFormat:
            @"general getpid mismatch got=%llu expected=%d",
            (unsigned long long)remotePid, (int)sessionPid];
        goto finish;
    }

    uint64_t targetBuffer = do_remote_call_stable(5, "malloc",
                                                  0x40, 0, 0, 0, 0, 0, 0, 0);
    if (!targetBuffer) {
        errorMessage = @"general target malloc returned NULL";
        goto finish;
    }

    uint8_t pattern[0x40];
    uint8_t readback[0x40];
    memset(pattern, 0x5a, sizeof(pattern));
    memset(readback, 0, sizeof(readback));
    if (!remote_write(targetBuffer, pattern, sizeof(pattern))) {
        errorMessage = @"general remote_write failed";
        goto finish;
    }
    if (!remote_read(targetBuffer, readback, sizeof(readback))) {
        errorMessage = @"general remote_read failed";
        goto finish;
    }
    if (memcmp(pattern, readback, sizeof(pattern)) != 0) {
        errorMessage = @"general remote_read/remote_write mismatch";
        goto finish;
    }

    do_remote_call_stable(5, "free", targetBuffer, 0, 0, 0, 0, 0, 0, 0);
    if (remote_call_current_pid() != (int)sessionPid) {
        errorMessage = @"general remote_call_current_pid mismatch";
        goto finish;
    }
    if (!remote_call_current_process_generation()) {
        errorMessage = @"general process generation was zero";
        goto finish;
    }
    if (!remote_call_has_local_state() || !remote_call_current_success()) {
        errorMessage = @"general session state queries did not report active";
        goto finish;
    }
    passed = YES;

finish:
    TerminusDuoGeneralSessionStop();
    if (passed && TerminusDuoCleanupRequiresReboot()) {
        errorMessage = @"Duo target handler was not cleared after the general session";
        passed = NO;
    }
    if (passed) return YES;
    if (errorOut) *errorOut = errorMessage ?: @"Duo general self-test failed";
    return NO;
}
