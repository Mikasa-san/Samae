#!/usr/bin/env python3
"""Cyanide-terminus Beta 12: Samae's conservative engine and tweak port.

The port keeps Samae's admission rules, one engine, helper client, store
timing, VM statistics, OS gate and A13/manual-start safety. Beta 12 dynamic
device admission and the new experimental tools are intentionally not here.
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
TERM = ROOT / "Sources/Access/Terminus"
ENG = TERM / "Engine/Sources"
KRW = ENG / "KRW"
KERNEL = TERM / "Kernel"
TW = TERM / "Tweaks"
UI = TERM / "UI"

ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# --- Engine: H18 guard, 24A5390f, A14 clone fallback ----------------------
duo = text(KRW / "duo_milestone.m")
target = text(KRW / "target.m")
check("static BOOL RCGuardPrepareSnapshot(" in duo,
      "H18 guard snapshot helper is present")
check(duo.count("guardSnapshotReady = RCGuardPrepareSnapshot(") == 2,
      "both RemoteCall guard sites use the snapshot helper")
check("RC DUO TASK_PORT GUARD_SNAPSHOT" in duo and "RC DUO GUARD_SNAPSHOT" in duo,
      "guard snapshot diagnostics are logged")
check("restoreMachInfo" in duo and "restoreCode" in duo,
      "exact-carrier guard restore uses the quiescent-zero snapshot")

check('strcmp(osBuild, "24A5390f") == 0' in target
      and "configured.zeroMapCount = 1;" in target
      and "configured.acceptsCompletedLoad = YES;" in target,
      "all two-map zero plans on 24A5390f use the generic one-map carrier")
check("A14 legacy on 24B119 / 24B156" in target
      and "if (redirectGeometry)" in target,
      "A14 legacy H13 clone fallback is present")
check("KRWIsIPad17_3Beta" in target, "Samae's existing 24A5390f handling is kept")
case3 = target[target.index("case 3:"):target.index("case 4:")]
check('configured.cloneArchitecture = "h12";' in case3
      and "configured.writeMaxCompletes = YES;" in case3
      and "configured.exactCallerProcedureLowPlane = 163;" in target,
      "Samae's hardware-validated A13 redirect plan is preserved")
check("24A5355q" in text(KRW / "krw.m") and "24A5370h" in text(KRW / "krw.m"),
      "the iOS 27.0 beta-1/2 early rejection is preserved")
check("hwxCPUSubtype == 4 ||" not in target,
      "A14/A16 beta-hybrid target candidates are not added in this pass")

# --- Engine: Duo session bounds, worker listener, stale fds --------------
check("kRCDuoGeneralStartTimeoutSeconds = 90" in duo
      and "kRCDuoGeneralStopTimeoutSeconds = 20" in duo,
      "Duo general-session ready/stop waits are bounded")
check("krw_duo_general_session_start_stalled" in duo
      and "krw_duo_general_session_start_stalled" in text(KRW / "duo_milestone.h"),
      "stalled-session state is exported")
check("pthread_cond_timedwait(&gRCDuoGeneral.cond" in duo,
      "session waits use timed condition waits")
stop_body = duo[duo.index("void krw_duo_general_session_stop"):
                duo.index("BOOL krw_duo_general_session_active")]
check("pthread_join" not in stop_body,
      "the normal stop path no longer joins an unbounded stalled thread")

worker = text(KRW / "duo_worker_io.m")
check("kRCDuoWorkerListenerMaxRetries = 5" in worker
      and "RCIOOpenListener" in worker
      and "SO_REUSEADDR" in worker,
      "Duo worker recreates its listener with SO_REUSEADDR and a retry limit")
check("RCDuoWorkerIOAbort" in worker and "RCDuoWorkerIOAbort" in text(KRW / "duo_worker_io.h"),
      "worker abort closes the socket without protocol I/O")
check("gRCDuoWorkerLogSink" in worker and "RCIOLifecycleLog" in worker,
      "worker lifecycle events reach a log sink")
selftest = text(KERNEL / "terminus_duo_selftest.m")
check("TerminusDuoWorkerLogSink" in selftest
      and "RCDuoWorkerIOSetLogSink" in selftest
      and "TerminusDuoCloseWorkerSocket" in selftest,
      "Samae selftest wires the worker sink and closes stale sockets")
check("krw_duo_general_session_start_stalled()" in selftest,
      "a stalled session marks Samae's worker used up")
check("TerminusDuoSessionLoggerOrDefault" in selftest,
      "the default session logger shows waits and problems")

# --- Engine: batched live resolver and sparse kstack proof ---------------
rc = text(KRW / "rc_layout.m")
check("static BOOL RCSnapPointer(" in rc,
      "snapshot pointer decoding is present")
check("uint8_t threadBuf[0x600]" in rc and "uint8_t troBuf[0x30]" in rc,
      "thread and thread_ro windows are read once")
check("for (uint32_t threadTRO = 0x3d0; threadTRO <= 0x448;" in rc,
      "the thread_ro scan covers the wider TRO range")
check("static BOOL RCResolveKstackPtrOffset(" in rc
      and "live thread kstackptr frame proof was not unique" in rc,
      "sparse-thread kstackptr proof is present")
check("RCSlideScanStart = 0x480" in rc and "RCSlideScanEnd = 0x880" in rc
      and "pageRemaining" in rc,
      "the shared-cache slide scan is widened and MTE page-bounded")
check("fileOffsetsReady" not in rc and "proc_p_textvp" not in rc,
      "the removed candidate file/vnode proof is not resurrected")

# --- Engine: dynamic admission and new-identity code are not here --------
backend = text(KERNEL / "terminus_backend.m")
for forbidden in ("TerminusDynamicFileToolsOnly", "TerminusTryVerifyDynamicTweaksNow",
                  "terminus_backend_force_dynamic_offsets",
                  "terminus_backend_dynamic_tweaks_promoted",
                  "CyanideTerminusForceDynamicOffsets"):
    check(forbidden not in backend, f"dynamic admission is absent: {forbidden}")
check(not (KRW / "kernel_identity.h").exists(),
      "the kernel identity catalog is not added in this pass")
check('"iPad15,3"' not in backend,
      "no new device profile/allowlist entry is added")
check("SamaeTerminusOffsetsSupported" in backend
      and "TerminusExperimentalEntry" in backend,
      "Samae's original allowlist/experimental admission remains")

# --- Tweak fixes ----------------------------------------------------------
locked = text(TW / "SamaeTerminusLockedPreviews.m")
check("lp_locked_predicate" in locked and "isLocked == YES" in locked
      and "lp_may_be_object" in locked,
      "Locked App Previews uses the iOS 27 isLocked predicate and tag-aware scan")
oneshot = text(TW / "SamaeTerminusOneShotTweaks.m")
check("ds_fix_dots_without_today_view" in oneshot
      and "_countOfLeadingCustomViewsThatShouldNotBeIndicatedInPageControl" in oneshot
      and "ds_update_dot_count" in oneshot,
      "Disable Today View corrects the page-dot count and its undo")
check("SamaeTerminusTweakNoSpotlightReturnInSession" in oneshot
      and "_returnToSpotlightPolicy" in oneshot
      and "_reactivationWindowDuration" in oneshot,
      "Spotlight Dismiss is ported as a one-shot tweak")
check("SamaeTerminusTweakColorDockInSession" in oneshot
      and "ds_color_view" in oneshot and "samaeDockHost" in oneshot,
      "Hide Dock Background can apply a color to normal and floating docks")
check("SamaeTerminusTweakSpotlightReturn" in text(TW / "SamaeTerminusOneShotTweaks.h"),
      "the new tweak has its own journal id")

carplay = text(TW / "SamaeTerminusCarPlaySiri.m")
check("cps_keep_running" in carplay and "os_transaction_create" in carplay
      and "com.hitori.samae.carplay" in carplay,
      "CarPlay keeps its patched process alive across disconnects")

dock = text(TW / "SamaeTerminusIPadDock.m") + text(TW / "SamaeTerminusIPadDock.h")
check("SamaeTerminusIPadDockSetDistanceInSession" in dock
      and "requestedVerticalMargin" in dock
      and "SAMAETERMINUS_IPAD_DOCK_DISTANCE_MIN = 8" in dock
      and "SAMAETERMINUS_IPAD_DOCK_DISTANCE_MAX = 30" in dock
      and "SAMAETERMINUS_IPAD_DOCK_DISTANCE_DEFAULT = 16" in dock,
      "iPad Dock distance is 8-30 pt with a 16 pt default")

circle_h = text(TW / "SamaeTerminusCircleIcons.h")
circle = text(TW / "SamaeTerminusCircleIcons.m")
for name in ("HOME", "DOCK", "FOLDERS", "LIBRARY"):
    check(f"SAMAETERMINUS_CIRCLE_ICONS_{name}" in circle_h,
          f"Circle Icons exports the {name} place mask")
check("circleicons_apply_in_session" not in circle
      and "SamaeTerminusCircleIconsApplyInSession(long roundness, unsigned places)" in circle
      and "circle_new_icons" in circle,
      "Circle Icons uses the per-place implementation and Samae symbols")

layout = text(TW / "SamaeTerminusLayoutExtras.m")
check("typedef struct { double width, height, fontSize, x, y; } RC_Badge;" in layout
      and "ds_layout26_scale_badges" in layout
      and "homeBadgeScale" in layout and "dockBadgeScale" in layout,
      "Home Layout Extras scales badges with separate Home/Dock controls")

backup = text(TW / "SamaeTerminusIconLayoutBackup.m")
check("SamaeTerminusIconLayoutFileRead" in backup
      and "SamaeTerminusIconLayoutFileImport" in backup
      and "SamaeTerminusIconLayoutDataProblem" in backup,
      "Icon Layout export/import validates and writes the imported plist")
check("SamaeTerminusIconLayoutBackupRestoreImportedInSession" in backup,
      "Icon Layout has a separate imported-layout restore")

# --- Wiring and UI: no duplicate top-level rows --------------------------
tweaks_h = text(TERM / "SamaeTerminusTweaks.h")
tweaks_m = text(TERM / "SamaeTerminusTweaks.m")
for name in ("SamaeTerminusSetIPadDockDistance",
             "SamaeTerminusIconLayoutBackupRestoreImported",
             "SamaeTerminusIconLayoutBackupRead",
             "SamaeTerminusIconLayoutBackupImport"):
    check(name in tweaks_h and name in tweaks_m, f"wrapper exports/defines {name}")
check("dockColorEnabled" in tweaks_m and "spotlightDismiss" in tweaks_m
      and "circleIconsPlaces" in tweaks_m,
      "one-shot wrapper carries dock color, Spotlight and Circle place masks")
check("homeBadgeScale, double dockBadgeScale" in tweaks_m,
      "layout wrapper carries badge scales")

one_ui = text(UI / "SamaeTerminusOneShotTool.swift")
for label in ("Use a Dock color", "Don't Return to Spotlight", "Open folders",
              "App Library", "Badges match icon scale", "Export Saved Layout",
              "Import Icon Layout", "Restore Imported Layout", "Home Screen", "Dock"):
    check(label in one_ui, f"One-Shot UI exposes {label}")
check("circleIconsPlaces: circleIconsPlaces" in one_ui
      and "dockColorEnabled: dockColorEnabled" in one_ui
      and "spotlightDismiss: spotlightDismiss" in one_ui,
      "One-Shot UI passes the new selections to the wrapper")
check("homeBadgeScalePercent" in one_ui and "dockBadgeScalePercent" in one_ui,
      "One-Shot UI passes badge scales")

extras_ui = text(UI / "SamaeTerminusExtrasTool.swift")
check("Dock distance from bottom" in extras_ui
      and "SamaeTerminusSetIPadDockDistance" in extras_ui,
      "iPad Dock distance uses the existing Extras iPad Dock section")
car_ui = text(UI / "SamaeTerminusDeviceTweaksTool.swift")
check("stay running after the car disconnects" in car_ui,
      "CarPlay help text reflects the persistent process")
check("SamaeTerminusOneShotTool()" in text(ROOT / "Sources/App/SpringBoardHubView.swift"),
      "new options stay inside the existing hub tool")
top_tools = text(ROOT / "Sources/App/ToolsView.swift")
check("SamaeTerminusOneShotTool" not in top_tools
      and "SamaeTerminusExtrasTool" not in top_tools,
      "no new top-level tool rows were added")

# --- Explicitly skipped Beta 12 features ---------------------------------
for name in ("SamaeTerminusForce120.m", "SamaeTerminusClearBackgrounds.m",
             "SamaeTerminusLandscapeLock.m", "SamaeTerminusCCListener.m",
             "SamaeTerminusFoldFX.m"):
    check(not (TW / name).exists(), f"skipped feature is not present: {name}")

raise SystemExit(0 if ok else 1)
