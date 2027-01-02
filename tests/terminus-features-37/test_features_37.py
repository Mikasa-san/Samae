#!/usr/bin/env python3
"""Samae 3.7: Process Viewer, Daemon Manager and App Decrypt."""
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# ---------------------------------------------------------------------------
# Process Viewer (userspace telemetry, no kernel access)
# ---------------------------------------------------------------------------
telemetry_h = SRC / "Access/Terminus/Utils/SamaeTerminusProcessTelemetry.h"
telemetry_m = SRC / "Access/Terminus/Utils/SamaeTerminusProcessTelemetry.m"
check(telemetry_h.is_file() and telemetry_m.is_file(), "userspace telemetry engine exists")
telemetry = text(telemetry_m)
check("SamaeTerminusProcessTelemetry" in text(SRC / "Access/CardFace-Bridging-Header.h"),
      "telemetry is exposed to the Swift viewer")
check("MXMiOSProcessList" in telemetry and "MetricMeasurement" in telemetry,
      "Process Viewer captures Apple's MetricMeasurement process trace")
check("no kernel memory is read or written by this file" in telemetry,
      "telemetry engine documents its userspace boundary")
check("abooodix0" in telemetry and "SysMetricMeasurement" in telemetry,
      "SysMetricMeasurement research credit is preserved")
check("krw_" not in telemetry and "vm_map_" not in telemetry and "kexploit" not in telemetry,
      "telemetry engine has no kernel read/write dependency")
pv_model = text(SRC / "App/SamaeProcessViewerModel.swift")
pv_tool = text(SRC / "App/SamaeProcessViewerTool.swift")
check("SamaeTerminusProcessTelemetry.captureSnapshot" in pv_model,
      "viewer uses the telemetry snapshot entry point")
check("usageQueue" in pv_model and "sampler.sample()" in pv_model,
      "system RAM/CPU sampling runs on a serial background queue")
check("pendingCapture" in pv_model and "CPU use is the delta between two snapshots" in pv_model,
      "captures coalesce and CPU is a snapshot delta")
check("SamaeProcessScope" in pv_model and "SamaeProcessScope" in pv_tool,
      "viewer offers process-kind filtering")
check("if phase == .active { model.capture() }" not in pv_tool
      and "model.setActive(phase == .active)" in pv_tool,
      "scene changes do not capture while the viewer is off-screen")
check("firstSnapshot" in pv_model and "self.visible" in pv_model,
      "the first-snapshot follow-up is visibility-aware")
check("SamaeProcessDetailView" in pv_tool and "sampleLiveMetrics(forPID:" in pv_tool,
      "per-process detail screen and live metrics are wired")

# ---------------------------------------------------------------------------
# Daemon Manager (kernel-gated, atomic XML write)
# ---------------------------------------------------------------------------
daemon_store = text(SRC / "Core/SamaeDaemonStore.swift")
daemon_ui = text(SRC / "App/SamaeDaemonManagerTool.swift")
daemon_catalog_h = SRC / "Access/Terminus/Tweaks/SamaeTerminusDaemonCatalog.h"
check((SRC / "Access/Terminus/Tweaks/SamaeTerminusDaemonCatalog.m").is_file()
      and daemon_catalog_h.is_file(),
      "vetted launchd daemon catalog exists")
check("SamaeTerminusKernelSessionActive()" in daemon_store,
      "Daemon Manager gates saving on a live Terminus kernel session")
check("SamaeTerminusWriteDaemonPlist" in daemon_store,
      "Daemon Manager uses the atomic launchd writer")
check("readPlistData()" in daemon_store and "writeSnapshot(changes: changes)" in daemon_store,
      "saving re-reads disabled.plist instead of trusting a stale snapshot")
check("stageOrWrite" not in daemon_store and "format: .binary" not in daemon_store,
      "the old in-place binary writer is gone")
check("DaemonBackups" in daemon_store,
      "the original disabled.plist is backed up before writing")
check("samaeTerminusDaemonCatalog_change_is_allowed" in daemon_store
      and "samaeTerminusDaemonCatalog_change_is_allowed" in text(SRC / "Access/Terminus/Tweaks/SamaeTerminusDaemonCatalog.m"),
      "only catalog-approved labels can be changed")

tweaks_m = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
writer = tweaks_m
check("SamaeTerminusWriteDaemonPlist" in writer and "NSPropertyListXMLFormat_v1_0" in writer,
      "launchd's list is encoded as XML")
check("clonefile(" in writer and "rename(" in writer,
      "launchd's list is replaced by a cloned new inode, not written in place")
check("UF_IMMUTABLE" in writer and "SamaeSetDaemonDirRestoreRecord(YES" in writer,
      "the writer refuses locked files and journals the launchd folder mode")
check("SamaeTerminusDaemonDirRestorePending" in writer
      and "SamaeTerminusRetryPendingDaemonDirRestore" in writer,
      "a crash-interrupted folder-mode restore is journaled and retried")
check("SamaeDaemonGroupDetail" in daemon_ui and "SamaeDaemonRiskSheet" in daemon_ui,
      "the UI has per-service detail and a first-use safety sheet")
check("kernelReady" in daemon_ui and "accessDetail" in daemon_ui,
      "the UI explains the kernel-session requirement instead of failing silently")

# ---------------------------------------------------------------------------
# App Decrypt (process-backed only, session-owned wrapper)
# ---------------------------------------------------------------------------
decrypt_h = SRC / "Access/Terminus/Tweaks/SamaeTerminusAppDecrypt.h"
decrypt_m = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusAppDecrypt.m")
check(decrypt_h.is_file(), "App Decrypt header exists")
check("SamaeTerminusAppDecryptMakeIPA" in decrypt_m and "SamaeTerminusDecryptApp" in text(decrypt_h),
      "App Decrypt exposes the core and session-owned entry points")
check("SamaeTerminusAppDecryptStoreApps" in decrypt_m and "SC_Info" in decrypt_m,
      "only FairPlay App Store bundles are listed")
check("kexploit_krw_ready()" in decrypt_m,
      "App Decrypt uses Samae's kernel readiness check")
check("proc_find(proc.pid)" in decrypt_m and "procmgr_identity_for_pid" not in decrypt_m,
      "target process lookup no longer depends on the missing procmgr implementation")
check("mremap_encrypted" not in decrypt_m and "useSpringBoard" not in decrypt_m,
      "the unsupported direct mremap path is not used on Samae's iOS 26+ floor")
check("vm_map_object_range" in decrypt_m,
      "App Decrypt reads the target's FairPlay-backed pages read-only")
check("kernel_session_ready()" not in decrypt_m
      and "settings_springboard_tool_set_run_loop" not in decrypt_m
      and "FBAppContainers" not in decrypt_m,
      "Cyanide-only session/UI dependencies are gone")
check("warningOut" in decrypt_m and "Left out" in decrypt_m,
      "omitted extensions/Watch apps are reported as warnings, not errors")
check("SamaeTerminusAppDecryptPhasePrepare" in decrypt_h.read_text(),
      "the progress phase enum is Samae-owned")

wrapper = tweaks_m[tweaks_m.find("SamaeTerminusDecryptApp("):]
check("EnsureDuoSpringBoardSession" in wrapper and "TerminusDuoGeneralSessionStop()" in wrapper,
      "the decrypt wrapper owns and closes the SpringBoard session")
check("remote_call_set_live_main_loop_pump(YES, 25)" in wrapper
      and "remote_call_set_live_main_loop_pump(NO, 0)" in wrapper,
      "the Duo main-run-loop pump runs for the whole decrypt")
check("RemoteCallSession" in wrapper and "remote_call_with_session" in wrapper,
      "the A13 route uses a scoped legacy RemoteCall session")

decrypt_model = text(SRC / "Core/SamaeAppDecryptStore.swift")
decrypt_ui = text(SRC / "App/SamaeAppDecryptTool.swift")
check("beginOperationKeepAlive" in decrypt_model and "isIdleTimerDisabled" in decrypt_model,
      "App Decrypt holds a background keep-alive and disables auto-lock")
check("cleanupStaleArtifacts" in decrypt_model and "Decrypted" in decrypt_model,
      "the IPA library and stale temporary artifacts are managed")
check("ShareLink(item:" in decrypt_ui and "interactiveDismissDisabled(model.busy)" in decrypt_ui,
      "the result can be shared and the progress sheet is non-dismissible")
check("SamaeTerminusAppDecryptAvailable" in decrypt_model,
      "availability and its reason are surfaced in the UI")
check("can't be cancelled once started" in decrypt_ui,
      "the UI states the cooperative-cancel limitation")

# ---------------------------------------------------------------------------
# VM hardening prerequisite
# ---------------------------------------------------------------------------
vm = text(SRC / "Access/Terminus/TaskRop/VM.m")
check("bool capToObject, vm_prot_t prot)" in vm.split("static struct VMShmem vm_create_shmem_with_object_len")[1][:400],
      "the VM shmem helper carries a protection argument")
check("vm_create_shmem_with_object_len(&o, len, true, VM_PROT_READ)" in vm,
      "object-range mappings are read-only")
check("TerminusA13LegacyDevice" in vm and "krw_op_error_count" in vm,
      "the iOS 27 VM entry/refcount guard is present")

# ---------------------------------------------------------------------------
# Tool placement and branding
# ---------------------------------------------------------------------------
tools = text(SRC / "App/ToolsView.swift")
springboard_hub = text(SRC / "App/SpringBoardHubView.swift")
maintenance_start = tools.index('ToolGroup(title: "Maintenance"')
maintenance_end = tools.index('ToolGroup(title: "Utilities"', maintenance_start)
app_start = tools.index('let appGroup = ToolGroup(title: "App Tweaks"')
app_end = tools.index('        return all', app_start)
check("SamaeProcessViewerTool()" in tools[maintenance_start:maintenance_end],
      "Process Viewer is available on every supported iOS version")
check("SamaeDaemonManagerTool()" in springboard_hub,
      "Daemon Manager is hidden until Terminus is active and lives in the SpringBoard hub")
check("SamaeAppDecryptTool()" in tools[app_start:app_end],
      "App Decrypt lives in the Terminus App Tweaks section")

brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
ui_files = [
    SRC / "App/SamaeProcessViewerTool.swift",
    SRC / "App/SamaeDaemonManagerTool.swift",
    SRC / "App/SamaeAppDecryptTool.swift",
    SRC / "Core/SamaeDaemonStore.swift",
    SRC / "Core/SamaeAppDecryptStore.swift",
]
hits = [p.name for p in ui_files if brand.search(text(p))]
check(not hits, "new UI/model files carry no legacy vendor branding"
      + (f" ({', '.join(hits)})" if hits else ""))
check("Samae" in decrypt_h.read_text() and "AGPL-3.0-only" in decrypt_h.read_text(),
      "App Decrypt keeps its AGPL provenance")
check("AGPL-3.0-only" in text(telemetry_h) and "AGPL-3.0-only" in text(SRC / "Access/Terminus/Tweaks/SamaeTerminusDaemonCatalog.h"),
      "the adapted telemetry and daemon catalog keep their AGPL license")

# ---------------------------------------------------------------------------
# Release metadata
# ---------------------------------------------------------------------------
project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.13"' in project and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.7 (" in changelog, "CHANGELOG has the 3.7 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.7"), None)
check(notes is not None and "Version **3.7 (21)**" in notes["notes"],
      "in-app release history has the 3.7 build")
check(notes is not None and not brand.search(notes["notes"]), "in-app 3.7 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
