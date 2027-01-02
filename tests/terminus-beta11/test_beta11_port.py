#!/usr/bin/env python3
"""Samae 3.9.5: Cyanide-terminus beta-10/beta-11 port."""
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
TERM = SRC / "Access/Terminus"
ENG = TERM / "Engine/Sources"
KERNEL = TERM / "Kernel"
TW = TERM / "Tweaks"
UI = TERM / "UI"

ok = True

def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

def text(path):
    return pathlib.Path(path).read_text(errors="ignore")

# ---------------------------------------------------------------------------
# Device database and engine
# ---------------------------------------------------------------------------
profiles = [p for p in (ROOT / "tools/terminus/device_profiles").glob("*.json")
            if p.name != "allproc-anchors.json"]
check(len(profiles) == 897, "the Terminus profile database has 897 device/build profiles")
manifest = text(ENG / "KRW/kernel_manifest.h")
check('{ "ipad17,3-24A5390f"' in manifest
      and any("ipad17,3-24a5390f.json" == p.name for p in profiles)
      and manifest.count('{ "') == 897,
      "the kernel manifest covers the profile database and the iPad17,3 24A5390f profile exists")
matrix = text(ROOT / "SUPPORT-MATRIX.md")
check("| Supported | 162 |" in matrix and "| Experimental | 323 |" in matrix
      and "iPad Pro 13-inch Wi-Fi (M5)" in matrix,
      "the support matrix reflects the expanded profile database")
backend = text(KERNEL / "terminus_backend.m")
check("iPad17,3" in backend and "24A5390f" in backend
      and "gTerminusBuildNotReady" in backend and "has no confirmed plan" in backend,
      "iPad17,3 24A5390f and the build-not-ready state are in the backend")
header = text(ENG / "KASLR/kernel_layout.h")
layout = text(ENG / "KASLR/kernel_layout.c")
check("ipDefaultTTL" in header and "KRWFindSysctlGlobals" in layout
      and "KRWFindSysctlGlobal" in layout and "layout->ipDefaultTTL = ttl;" in layout
      and "layout->ip6DefaultHopLimit = hlim;" in layout,
      "the hotspot TTL globals are resolved from the exact kernelcache's sysctl table")
check("KRWFindSysctlGlobals" in layout and "sysctl name %s has %zu cstring hits" in layout
      and "oid_arg1" in layout.lower() or "chained" in layout.lower(),
      "the sysctl resolver checks unique nodes, their parent chains and fixups")
target = text(ENG / "KRW/target.m")
check("A13 redirect geometry" in target and "configured.writeMaxCompletes = YES;" in target
      and "configured.cloneArchitecture = \"h12\";" in target
      and "configured.zeroMapCount = 1;" in target
      and "configured.exactCallerProcedureLowPlane = 163;" in target,
      "the hardware-validated iPhone 11 A13 redirect plan is preserved")
check("H13 read graph supplies 237/238" not in target
      and "read = redirectGeometry ? &kReadH13 : &kReadH12;" not in target,
      "the unverified A13 H13 redirect candidate is not used")
check("configured.socketCompatible =" in target
      and "!(hwxCPUSubtype == 3 && redirectGeometry)" not in target,
      "the A13 redirect target keeps the hardware-validated socket carrier")
check("configured.ipDefaultTTL = layout->ipDefaultTTL;" in target
      and "configured.ip6DefaultHopLimit = layout->ip6DefaultHopLimit;" in target,
      "the hotspot TTL addresses reach the configured target")
krw = text(ENG / "KRW/krw.m")
check('@"schema": @5' in krw and "@\"ip_default_ttl\"" in krw
      and "@\"ip6_default_hop_limit\"" in krw and "@5" in krw,
      "the kernel layout cache records the TTL addresses at schema 5")
api = text(ENG / "KRW/krw_api.m")
check("info.ipDefaultTTL = ttl;" in api and "__builtin_add_overflow(ttl, gContext.slide" in api,
      "krw_info adds the slide to the TTL addresses and rejects overflow")
check("uint64_t ipDefaultTTL;" in text(ENG / "KRW/target.h")
      and "uint64_t ip6DefaultHopLimit;" in text(ENG / "KRW/target.h")
      and "uint64_t ipDefaultTTL;" in text(ENG / "KRW/krw.h"),
      "the new layout fields are carried through the target and KRW info")
check("ip_default_ttl" in text(ENG / "KRW/krw.m")
      and text(ENG / "KRW/krw.m").count("KernelLayoutValue(record, @\"ip_default_ttl\"") == 1,
      "the kernel layout cache reads and writes the TTL fields")

# ---------------------------------------------------------------------------
# Sequential Duo SpringBoard sessions
# ---------------------------------------------------------------------------
worker = text(ENG / "KRW/duo_worker_io.m")
check("BOOL RCDuoWorkerIOServerExited(void)" in worker
      and "if (gRCDuoLocalTokenEnabled && RCDuoWorkerIOServerExited())" in worker
      and "worker_server_exited=1" in worker,
      "the Duo worker reports when it has exited and connect fails fast instead of retrying")
selftest = text(KERNEL / "terminus_duo_selftest.m")
check("krw_duo_worker_io_quarantined()" in selftest
      and "gTerminusDuoWorkerUsed && RCDuoWorkerIOServerExited()" in selftest,
      "a quarantined or exited worker uses up the session while a running one does not")
check("TerminusDuoCleanupReopenSuffices() || TerminusDuoSessionUsedUp()" in backend,
      "the backend gate accepts a retained handler that only needs a reopen")
check("TerminusDuoCleanupReopenSuffices" in text(ENG / "KRW/duo_milestone.m"),
      "the Duo cleanup distinguishes a reopen from a restart")
check("The SpringBoard worker has exited" in text(TERM / "SamaeTerminusTweaks.m")
      and "close and reopen Samae" not in text(TERM / "SamaeTerminusTweaks.h"),
      "tweak errors now only ask for a reopening when the worker actually exited")

# ---------------------------------------------------------------------------
# Hotspot TTL / Hop Limit tool
# ---------------------------------------------------------------------------
tweaks_h = text(TERM / "SamaeTerminusTweaks.h")
tweaks_m = text(TERM / "SamaeTerminusTweaks.m")
check("SamaeTerminusApplyHotspotTTL" in tweaks_h and "SamaeTerminusHotspotTTLRead" in tweaks_h
      and "SamaeTerminusHotspotTTLResolved" in tweaks_h
      and "SamaeTerminusApplyHotspotTTL" in tweaks_m,
      "the C API exports the hotspot TTL/read/resolved functions")
check("terminus_backend_ip_defttl_address()" in tweaks_m
      and "terminus_backend_ip6_defhlim_address()" in tweaks_m
      and "ttl != target || hop != target" in tweaks_m,
      "the tool writes both globals and verifies both read-backs")
dev_ui = text(UI / "SamaeTerminusDeviceTweaksTool.swift")
check("Hotspot TTL / Hop Limit" in dev_ui and "Set Both to 63" in dev_ui
      and "Restore Both to 64" in dev_ui and "SamaeTerminusApplyHotspotTTL" in dev_ui
      and "refreshHotspotTTL" in dev_ui,
      "Device Tweaks exposes the Hotspot TTL / Hop Limit section")
check("terminus_backend_ip_defttl_address" in text(KERNEL / "terminus_backend.m")
      and "TerminusHelperOpNetworkSysctl" in text(KERNEL / "terminus_backend.m")
      and "terminus_backend_ip_defttl_address" in text(KERNEL / "terminus_backend.h"),
      "the backend exposes the TTL globals and the helper protocol op")
# ---------------------------------------------------------------------------
# One-shot and Home Screen additions
# ---------------------------------------------------------------------------
one_h = text(TW / "SamaeTerminusOneShotTweaks.h")
one_m = text(TW / "SamaeTerminusOneShotTweaks.m")
check("bool SamaeTerminusTweakHidePageDotsInSession(bool showSlider);" in one_h
      and "SamaeTerminusTweakDisableTodayViewInSession" in one_h
      and "SamaeTerminusTweakTodayViewMovedPages" in one_h
      and "@\"todayview\"" in one_m,
      "the one-shot module has the page-slider option and Disable Today View")
check("ds_own_method" in one_m and "ds_page_slider(" in one_m
      and "ds_release_page_slider()" in one_m and "ds_set_today_view_hidden" in one_m,
      "the one-shot module owns its hooks and handles the page slider and Today View")
check("hidePageDotsEmpty" in tweaks_h and "disableTodayView" in tweaks_h
      and "circleIconsEnabled" in tweaks_h and "circleIconsRoundness" in tweaks_h,
      "ApplyOneShotTweaks takes the new options")
check((TW / "SamaeTerminusCircleIcons.m").is_file()
      and "SamaeTerminusCircleIconsApplyInSession" in text(TW / "SamaeTerminusCircleIcons.h")
      and "SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN = 60" in text(TW / "SamaeTerminusCircleIcons.h"),
      "Circle Icons is a separate in-session module with a 60-100 roundness range")
one_ui = text(UI / "SamaeTerminusOneShotTool.swift")
check("Circle Icons" in one_ui and "Disable Today View" in one_ui
      and "Keep the empty page slider" in one_ui and "circleIconsRoundness" in one_ui,
      "the One-Shot tool exposes Circle Icons, Disable Today View and the slider option")

# ---------------------------------------------------------------------------
# Icon Layout Backup, Dock Recents, iPad Dock
# ---------------------------------------------------------------------------
backup = text(TW / "SamaeTerminusIconLayoutBackup.m")
check((TW / "SamaeTerminusIconLayoutBackup.h").is_file()
      and "SamaeIconLayout.plist" in backup
      and "SamaeIconLayoutBeforeRestore.plist" in backup
      and "samaeIconLayoutBackup" in backup,
      "Icon Layout Backup uses Samae-named files and its own observer key")
check("SamaeTerminusIconLayoutBackupSaveAndWatch" in tweaks_h
      and "SamaeTerminusIconLayoutBackupRestorePrevious" in tweaks_h
      and "Save Layout and Keep Saving" in one_ui
      and "Restore Layout From Before the Last Restore" in one_ui
      and "confirmIconLayoutRestore" in one_ui,
      "Icon Layout Backup is wired into the One-Shot tool with a restore confirmation")
recents = text(TW / "SamaeTerminusDockRecents.m")
check((TW / "SamaeTerminusDockRecents.h").is_file()
      and "SamaeTerminusDockRecentsApplyInSession" in recents
      and "SamaeDockRecentsSwitchesBefore" in recents
      and "SAMAETERMINUS_DOCK_RECENTS_MIN" in recents,
      "Dock Recents is ported with Samae naming and default keys")
check("SamaeTerminusApplyFloatingDockWithOptions" in tweaks_h
      and "SamaeTerminusApplyDockRecents" in tweaks_h
      and "SamaeTerminusStopDockRecents" in tweaks_h
      and "SamaeTerminusDockRecentsHasState()" in tweaks_m,
      "the iPad Dock applies and stops its recent-apps options")
extras_ui = text(UI / "SamaeTerminusExtrasTool.swift")
check("Recent apps in the Dock" in extras_ui and "Show recent apps" in extras_ui
      and "Show the App Library button" in extras_ui and "Apply iPad Dock Options" in extras_ui,
      "Terminus Extras exposes the iPad Dock options")

# ---------------------------------------------------------------------------
# Duo fixes
# ---------------------------------------------------------------------------
check("patch_other_screens_grid" in text(TW / "SamaeTerminusSBCustomizer.m")
      and "const bool othersOK = patch_other_screens_grid(" in text(TW / "SamaeTerminusSBCustomizer.m"),
      "SBCustomizer sets the grid on the iPhone Duo's other screen too")
check("side > 0 && side < 600" not in one_m
      and "ds_move_dock_off_platter(dock, platter, glass, icons)" in one_m
      and "return ok && kept;" in one_m,
      "Hide Dock Background hooks the platter glass before swapping views and has no size gate")
check("SamaeTerminusCylinderFitTurnedInSession" in text(TW / "SamaeTerminusCylinder.m")
      and "SamaeTerminusCylinderMayTurn" in text(TW / "SamaeTerminusCylinder.m")
      and "SamaeTerminusCylinderFitTurnedInSession" in text(TW / "SamaeTerminusCylinder.h"),
      "Cylinder has the turned-screen fit helpers")
check("static int cyl_read_layout" in text(TW / "SamaeTerminusCylinder.m")
      or "cyl_read_layout(" in text(TW / "SamaeTerminusCylinder.m"),
      "the new Cylinder layout reader is present")

# ---------------------------------------------------------------------------
# Status bar, overlays and small fixes
# ---------------------------------------------------------------------------
nbl = text(TW / "SamaeTerminusNiceBarLite.m")
nbl_h = text(TW / "SamaeTerminusNiceBarLite.h")
check("kNBLDynamicIslandTopArea" in nbl and "nbl_corner_side_margin" in nbl
      and "nbl_display_corner_radius" in nbl and "backgroundOpacity" in nbl
      and "backgroundOpacity" in nbl_h and "xOffset" in nbl_h and "yOffset" in nbl_h,
      "NiceBar Lite has the Dynamic Island, corner, offset and opacity geometry")
nsbar = text(TW / "SamaeTerminusNSBar.m")
check("bool transparent" in nsbar and "SamaeTerminusNSBarApplyBackground" in nsbar
      and "clearColor" in nsbar and "setShadowOpacity:" in nsbar
      and "bool SamaeTerminusNSBarApplyInSession(NSBarPosition position, bool transparent)"
          in text(TW / "SamaeTerminusNSBar.h"),
      "NSBar has the transparent text-only mode")
check("BOOLEAN transparent" not in text(TERM / "SamaeTerminusTweaks.h")
      and "BOOL transparent" in text(TERM / "SamaeTerminusTweaks.h")
      and "nsBarTransparent" in extras_ui
      and "Transparent background" in extras_ui,
      "the NSBar transparent option is wired through the C API and Extras tool")
live_ui = text(UI / "SamaeTerminusLiveTweaksTool.swift")
check("nsBarTransparent" in live_ui and "Transparent NSBar background" in live_ui,
      "Live Tweaks carries the NSBar transparent option")
check('@"COLR", @"CPAL"' in text(SRC / "Core/SamaeTerminusFontPatcher.m"),
      "Font Overwrite keeps color font COLR/CPAL tables")
fast = text(TW / "SamaeTerminusFastLockX.m")
check("_flxArmed" in fast and "return 'cover-sheet-user';" in fast
      and "if (!authed) _flxArmed = true;" in fast,
      "FastLockX Lite arms only on a fresh authentication transition")
remote = text(TW / "SamaeTerminusRemoteObjC.m")
check("uint64_t r_symbol(" in text(TW / "SamaeTerminusRemoteObjC.h")
      and "CFBundleGetDataPointerForName" in remote
      and "CFBundleGetFunctionPointerForName" in remote
      and "r_symbol(\"__BBServerQueue\"" in text(TW / "SamaeTerminusLockedPreviews.m"),
      "RemoteObjC and Locked App Previews fall back to CoreFoundation symbols")
check("CFBundleGetDataPointerForName" in remote
      and "gSettleSleptResetUS" in remote,
      "remote_objc has the symbol fallback and settle accounting fix")

# ---------------------------------------------------------------------------
# Release metadata
# ---------------------------------------------------------------------------
project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.13"' in project and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.9.5" in changelog and "Hotspot TTL" in changelog
      and "Sequential SpringBoard sessions" in changelog,
      "CHANGELOG records the beta-11 port")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
entry = next(v for v in versions if v["version"] == "3.9.5")
check(entry["version"] == "3.9.5"
      and "upstream Terminus" in json.dumps(entry, ensure_ascii=False)
      and "Hotspot TTL" in json.dumps(entry, ensure_ascii=False)
      and "3.9.5 (40)" in entry["notes"],
      "the in-app release notes list the 3.9.5 Terminus port")

sys.exit(0 if ok else 1)
