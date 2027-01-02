// Part of Terminus, https://github.com/Revealer-team/Terminus
// Copyright (C) 2026 Terminus contributors. License: GPL-3.0.
// Modified for Terminus since 2026-12-26. See PROVENANCE.txt and
// LICENSE-Terminus-GPL-3.0.txt in Terminus/terminus.

#import <Foundation/Foundation.h>

#import "krw.h"
#import "duo_worker_io.h"

NS_ASSUME_NONNULL_BEGIN

/// True only for exact, statically verified arm64e.x1 layouts.
FOUNDATION_EXPORT BOOL krw_duo_remotecall_milestone_is_supported(void);

/// Optional SpringBoard PID hint for the RemoteCall target. The target session
/// validates the PID's kernel p_comm and falls back to the allproc name walk if
/// the hint is stale, so this only avoids the 81s A13 process-name scan.
FOUNDATION_EXPORT void krw_duo_set_target_pid_hint(pid_t pid);

/// Layout-correct pointer helpers for the worker-side TRO script.
FOUNDATION_EXPORT BOOL RCDuoWorkerIsKernelPointer(uint64_t value);
FOUNDATION_EXPORT uint64_t RCDuoWorkerCanonicalizePointer(uint64_t raw);

/// Checks that PACIA signs a pointer in this app process without kernel I/O.
FOUNDATION_EXPORT BOOL krw_duo_pac_self_test(
    uint64_t * _Nullable signedValue, NSError **error);

/// Read-only check of the target's thread control port and its kobject.
FOUNDATION_EXPORT BOOL krw_duo_port_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Read-only comparison of a kernel IPC entry signature with this process's
/// PACDA output for the same port pointer and storage modifier.
FOUNDATION_EXPORT BOOL krw_duo_ipc_pac_compare(
    krw_log_block_t _Nullable logger, NSError **error);

/// Routes this module's mapped I/O through the authenticated foreground
/// worker. A failed RPC never falls back to controller-local ANE I/O.
FOUNDATION_EXPORT BOOL krw_duo_attach_worker_io(
    RCDuoWorkerIO *io, NSError **error);
FOUNDATION_EXPORT void krw_duo_detach_worker_io(void);

/// Contained TRO handoff proof using only threads created by this process.
FOUNDATION_EXPORT BOOL krw_duo_owned_helper_probe(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired,
    krw_log_block_t _Nullable logger, NSError **error);
/// Installs one DEFAULT exception action on a prevalidated SpringBoard thread,
/// injects one EXC_GUARD, retains the task-control right carried by the Mach
/// exception message, restores all temporary kernel fields, and retains the
/// one EXC_GUARD action without touching the retired threads_ro allocation.
FOUNDATION_EXPORT BOOL krw_duo_acquire_springboard_task_port(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t targetPID,
    mach_port_t *taskPort, krw_log_block_t _Nullable logger,
    NSError **error);
/// Acquires the same genuine task-control right, but validates only its task,
/// PID, and thread identity. Remote VM operations are deliberately deferred
/// to a platform-signed helper, because AMFI denies them to this app even when
/// the right itself is a valid type-17 task-control port.
FOUNDATION_EXPORT BOOL
krw_duo_acquire_springboard_task_port_for_platform_helper(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired, pid_t targetPID,
    mach_port_t *taskPort, krw_log_block_t _Nullable logger,
    NSError **error);
/// Acquires the host-launched, start-suspended RemoteInjectionAgent task,
/// keeps its exception thread stopped across the reply, registers the native
/// DTX check-in port in that task, and only then resumes it.  The kernel proc
/// name is deliberately matched as "RemoteInjectionA", the exact 16-byte
/// p_comm truncation of RemoteInjectionAgent on this build.
FOUNDATION_EXPORT BOOL krw_duo_prepare_remote_injection_agent(
    RCDuoWorkerIO *io, const _Atomic BOOL * _Nullable expired,
    pid_t agentPID,
    mach_port_t checkinPort, mach_port_t *taskPort,
    krw_log_block_t _Nullable logger, NSError **error);
/// Proves DEFAULT exception delivery plus a direct, verified update of an
/// app-owned thread's internal ARM_SAVED_STATE64 through the worker.
FOUNDATION_EXPORT BOOL krw_duo_owned_saved_state_probe(
    RCDuoWorkerIO *io, const _Atomic BOOL *expired,
    krw_log_block_t _Nullable logger, NSError **error);
FOUNDATION_EXPORT BOOL krw_duo_worker_io_quarantined(void);

/// Exercises the cooperative PAC signer with own or read-only target keys.
FOUNDATION_EXPORT BOOL krw_duo_pac_signer_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Discovers the exact live proc signal-action layout using two temporary
/// handlers in this process, verifies the pointer-auth storage convention,
/// and performs only a permission check against SpringBoard.
FOUNDATION_EXPORT BOOL krw_duo_signal_layout_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Discovers the live thread-to-uu_siglist offset on a disposable blocked
/// pthread, then proves direct pending-signal plus AST_BSD delivery against a
/// second app-owned pthread.  This never modifies another process.
FOUNDATION_EXPORT BOOL krw_duo_signal_injection_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Installs temporary PAC-authenticated SIGUSR1/SIGUSR2 actions in
/// SpringBoard, waits for host-triggered park/kick signals, proves that the
/// selected thread entered and left pause(2), then exact-restores every qword.
FOUNDATION_EXPORT BOOL krw_duo_signal_park_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Resolves and logs the exact local signal trampoline image, bytes, dyld
/// slide, translated target address, and live PID identity without writing
/// any SpringBoard state.
FOUNDATION_EXPORT BOOL krw_duo_signal_address_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Applies the same five direct signal-field writes to this app, delivers one
/// SIGUSR2 through the exact libsystem_platform trampoline, and restores all
/// fields.  No other process is modified.
FOUNDATION_EXPORT BOOL krw_duo_signal_self_call_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Proves the PAC-authenticated catcher -> direct setcontext transition in
/// this app before the same signal-frame transport is used in SpringBoard.
FOUNDATION_EXPORT BOOL krw_duo_signal_setcontext_self_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Temporarily presents an unsandboxed same-UID credential through the exact
/// current-thread credential field consumed by task_for_pid, then
/// exact-restores that field.  No SpringBoard field is modified.
FOUNDATION_EXPORT BOOL krw_duo_task_for_pid_policy_probe(
    mach_port_t *taskPort, krw_log_block_t _Nullable logger,
    NSError **error);

/// Queues one app-owned complex Mach message and read-only locates its kernel
/// port descriptor, plus SpringBoard's cached task-control port.  No kernel
/// state is modified; this is the bounded preflight for the kmsg port bridge.
FOUNDATION_EXPORT BOOL krw_duo_kmsg_port_bridge_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Arms SIGUSR2 so the kernel enters target pause(2) directly, without a
/// PAC-authenticated handler branch.  The action is intentionally retained;
/// callers must verify the PID externally and restart SpringBoard afterward.
FOUNDATION_EXPORT BOOL krw_duo_signal_direct_pause_probe(
    krw_log_block_t _Nullable logger, NSError **error);
/// Read-only bounded lookup of the one thread parked by the direct-pause
/// probe, including its saved signal ucontext and token registers.
FOUNDATION_EXPORT BOOL krw_duo_signal_direct_pause_inspect(
    krw_log_block_t _Nullable logger, NSError **error);

/// Parks one SpringBoard thread through the normal signal ABI, redirects its
/// exact ARM_SAVED_STATE64 to getpid with a target-key JOP hash, verifies the
/// return after a host kick, then restores and releases the original frame.
FOUNDATION_EXPORT BOOL krw_duo_signal_saved_state_getpid_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Retired fail-closed entry point.  SPTM gives each pmap a distinct PAPT, so
/// there is no safe global physical-to-kernel alias conversion for this path.
FOUNDATION_EXPORT BOOL krw_duo_pmap_alias_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Validates the PACIA0 signal-pointer convention locally, forces the signer
/// through a target-key context switch, arms one returning SIGUSR2 -> getpid
/// call for a short host window, and never reads a target after arming.
FOUNDATION_EXPORT BOOL krw_duo_signal_call_probe(
    krw_log_block_t _Nullable logger, NSError **error);

/// Experimental RemoteCall milestone. Its worker session and target exception
/// action require explicit lifetime management after a target run.
FOUNDATION_EXPORT BOOL krw_duo_remotecall_getpid(
    pid_t * _Nullable remotePID,
    krw_log_block_t _Nullable logger,
    NSError **error);

/// Runs ForceQuit's three-phase SpringBoard overlay through the exact Duo
/// target-key PAC session. Progress values 0...3 match rc_run().
FOUNDATION_EXPORT BOOL krw_duo_remote_call(
    void (^ _Nullable progress)(NSInteger stage),
    krw_log_block_t _Nullable logger,
    NSError **error);

/// RemoteCall demo: resolves SBIconController inside SpringBoard and sets
/// the home-screen grid and dock layout to five columns.
FOUNDATION_EXPORT BOOL krw_duo_five_icon_demo(
    krw_log_block_t _Nullable logger,
    NSError **error);

/// Diagnostic: targets a non-main SpringBoard thread, calls target malloc,
/// memset, and a shared-cache load gadget to verify target-side memory
/// read/write. This is the carrier probe for the static tweak RemoteCall
/// layer; it performs no kernel VM-map or page-mapping operation.
FOUNDATION_EXPORT BOOL krw_duo_memory_probe(
    krw_log_block_t _Nullable logger,
    NSError **error);

/// Persistent target-side Duo session used by the existing static SpringBoard
/// RemoteCall layer. The session thread owns the parked non-main target thread
/// and serves target function calls and target-memory reads/writes; no kernel
/// VM-map/page-mapping path is used.
FOUNDATION_EXPORT BOOL krw_duo_general_session_start(
    krw_log_block_t _Nullable logger, NSError **error);
/// Same, targeting any named process. SpringBoard keeps its existing static
/// RemoteCall target; CarPlay and thermalmonitord use their own session.
FOUNDATION_EXPORT BOOL krw_duo_general_session_start_for_process(
    const char * _Nullable processName,
    krw_log_block_t _Nullable logger, NSError **error);
/// YES after a Duo session retained SpringBoard's target exception handler
/// (threads_ro rotated). A SpringBoard/device reboot is required before the
/// next session; the target thread cannot be safely re-armed in this boot.
FOUNDATION_EXPORT BOOL TerminusDuoCleanupRequiresReboot(void);
/// YES when that session ended cleanly otherwise: a new Terminus process can
/// open the next one, so closing and reopening the app is enough.
FOUNDATION_EXPORT BOOL TerminusDuoCleanupReopenSuffices(void);
FOUNDATION_EXPORT void krw_duo_general_session_stop(void);
FOUNDATION_EXPORT BOOL krw_duo_general_session_active(void);
/// YES after a general-session start timed out waiting for ready; the session
/// thread may still be unwinding, so this process must be reopened first.
FOUNDATION_EXPORT BOOL krw_duo_general_session_start_stalled(void);
/// Why a general session ended by itself; None while it runs and after a
/// normal stop. Reset when the next session starts.
typedef NS_ENUM(int, KRWDuoSessionLoss) {
    KRWDuoSessionLossNone = 0,
    /// The SpringBoard that owned the held thread exited.
    KRWDuoSessionLossRestarted = 1,
    /// SpringBoard's main thread had to be given back before the watchdog.
    KRWDuoSessionLossHeldTooLong = 2,
    /// A remote call never came back.
    KRWDuoSessionLossNoReturn = 3,
};
FOUNDATION_EXPORT KRWDuoSessionLoss krw_duo_general_session_loss(void);
FOUNDATION_EXPORT pid_t krw_duo_general_session_pid(void);
FOUNDATION_EXPORT uint64_t krw_duo_general_session_generation(void);
FOUNDATION_EXPORT BOOL krw_duo_general_call_name(
    const char *name, const uint64_t * _Nullable args,
    uint64_t * _Nullable result, NSError **error);
/// Lets SpringBoard's main run loop run for about milliseconds (at most 4000).
/// NO when this device or session can't do that; the session goes on.
FOUNDATION_EXPORT BOOL krw_duo_general_run_loop(unsigned milliseconds,
                                                NSError **error);
/// YES when the session can let the target main run loop run and take it back
/// between short slices. NO on the A15 target where a nested run loop does not
/// refresh the watchdog (iPhone14,2 on 24A446).
FOUNDATION_EXPORT BOOL krw_duo_general_pump_supported(void);
/// While enabled, runs the target main run loop between commands instead of
/// holding it. `sliceMs` is clamped to 5...200. Off by default, so one-shot
/// tweak runs keep their existing hold/release behaviour.
FOUNDATION_EXPORT void krw_duo_general_set_live_pump(BOOL enabled,
                                                     unsigned sliceMs);
FOUNDATION_EXPORT BOOL krw_duo_general_call_address(
    uint64_t address, const uint64_t * _Nullable args,
    uint64_t * _Nullable result, NSError **error);
FOUNDATION_EXPORT BOOL krw_duo_general_read(
    uint64_t address, void *buffer, size_t size, NSError **error);
FOUNDATION_EXPORT BOOL krw_duo_general_write(
    uint64_t address, const void *buffer, size_t size, NSError **error);

NS_ASSUME_NONNULL_END
