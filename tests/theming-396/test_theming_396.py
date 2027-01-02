#!/usr/bin/env python3
"""Samae 3.9.6: SpringBoard theming, Fonts Apply All, Hide Airplane Mode and the
direct-data status-bar publisher, plus the A13 one-session gate."""
import json
import pathlib
import plistlib
import re
import subprocess
import tempfile
import textwrap

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


THEMER = SRC / "Access/Terminus/Tweaks/SamaeTerminusIconThemer.m"
THEMER_H = SRC / "Access/Terminus/Tweaks/SamaeTerminusIconThemer.h"
MAP = SRC / "Access/Terminus/Tweaks/SamaeTerminusIconThemeMap.m"
MAP_H = SRC / "Access/Terminus/Tweaks/SamaeTerminusIconThemeMap.h"
SNOW = SRC / "Access/Terminus/UI/SnowBoardThemeTool.swift"
TWEAKS = SRC / "Access/Terminus/SamaeTerminusTweaks.m"
TWEAKS_H = SRC / "Access/Terminus/SamaeTerminusTweaks.h"
SHIM = SRC / "Access/Terminus/Tweaks/SamaeTerminusRemoteCallShim.m"
SHIM_H = SRC / "Access/Terminus/Tweaks/SamaeTerminusRemoteCallShim.h"
A13 = SRC / "Access/Terminus/Kernel/terminus_a13_legacy.m"
A13_H = SRC / "Access/Terminus/Kernel/terminus_a13_legacy.h"
RC = SRC / "Access/Terminus/TaskRop/RemoteCall.m"
STORE = SRC / "Core/StatusBarStore.swift"
ARCHIVE = SRC / "Core/StatusBarArchive.swift"
FONT = SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"
TOOL = SRC / "App/StatusBarTool.swift"
PORT = SRC / "Core/PortableSettings.swift"
ICON_STORE = SRC / "Core/IconThemeStore.swift"
CAR_ICON = SRC / "Core/SamaeTerminusCarIcon.m"

# --- SnowBoard Lite themer: Phone, Settings, aliases and cleanup ------------
themer = text(THEMER)
themer_h = text(THEMER_H)
map_m = text(MAP)
map_h = text(MAP_H)
snow = text(SNOW)
tweaks = text(TWEAKS)
tweaks_h = text(TWEAKS_H)
shim = text(SHIM)
shim_h = text(SHIM_H)

check(THEMER.is_file() and THEMER_H.is_file() and MAP.is_file() and MAP_H.is_file(),
      "the SpringBoard icon themer and bundle-ID alias map are present")
check("SamaeTerminusThemerApplyInSession" in themer_h
      and "SamaeTerminusThemerApplyDataInSession" in themer_h
      and "SamaeTerminusThemerRestoreStockInSession" in themer_h
      and "SamaeTerminusThemerApplyInSession" in themer
      and "SamaeTerminusThemerRestoreStockInSession" in themer,
      "the themer exports apply, data apply and restore stock operations")
check("SAMAETERMINUS_THEMER_MAX_ICON_BYTES" in themer_h
      and "themer_prepared_png" in themer
      and "themer_image_file_passes_preflight" in themer,
      "the themer keeps its PNG size and image preflight guards")
check("SamaeTerminusMappedIconBundleIDs" in map_h
      and "SamaeTerminusMappedIconBundleID" in map_m
      and "SamaeTerminusMappedIconBundleIDs" in map_m,
      "the alias map resolves one and many bundle IDs")
check('@"settings": @"com.apple.Preferences"' in map_m
      and '@"phone": @"com.apple.mobilephone"' in map_m
      and '@"preferences": @"com.apple.Preferences"' in map_m,
      "Settings and Phone display names and prefs aliases resolve to system bundle IDs")
check("SamaeTerminusMappedIconBundleIDs" in themer
      and "com.apple.mobilephone" in themer
      and "com.apple.preferences" in themer,
      "the themer resolves aliases and diagnoses Phone/Settings results")
check('"leafIcons", "applicationIcons", "allIcons", "icons"' in themer
      and "seenIcons" in themer
      and "imageMethodUsable" in themer
      and "if (clock || result.themed > 0) themer_renew_image_views();" in themer,
      "the themer merges every icon collection, accepts partial image-method support and renews visible icon views")
check("SamaeTerminusApplySnowBoardTheme" in tweaks
      and "SamaeTerminusRestoreStockIcons" in tweaks
      and "SamaeTerminusRestoreStockIcons" in tweaks_h,
      "the SpringBoard C API wraps apply and restore")

check("NSString *folderPath, BOOL hideLabels," in tweaks_h
      and "SamaeTerminusApplySnowBoardTheme(NSString *folderPath, BOOL hideLabels,"
      in tweaks,
      "the theme apply API takes the theme's HideLabels option")
check("RunSpringBoardSessionWithProc" in tweaks
      and "initWithWrappedSession:" in shim
      and "initWithWrappedSession:(RemoteCallSession *)session" in shim_h
      and "[RemoteCall duoSessionCall]" in tweaks,
      "one SpringBoard session shares its RemoteCall with HideLabels on both Duo and A13")
check("SamaeTerminusSpringBoardHideIconLabels(proc) <= 0" in tweaks
      and "if (!SamaeTerminusThemerApplyInSession(folder.fileSystemRepresentation))" in tweaks,
      "HideLabels runs in the same session after the theme apply")
check("[RemoteCall duoSessionCall]" in tweaks
      and "if (TerminusDuoRemoteCallSupported())" in tweaks
      and "TerminusDuoGeneralSessionStop();" in tweaks,
      "the shared-session helper keeps Duo's session ownership in the caller")

check("themerFolder: URL" in snow and "stagingDirectory: URL?" in snow
      and "stageThemerIcons" in snow
      and "cleanupStaging()" in snow
      and ".onDisappear { cleanupStaging() }" in snow,
      "SnowBoard Lite stages all theme PNGs and removes staging on close or replace")
check("SamaeTerminusApplySnowBoardTheme(folder, hideLabels, &error)" in snow
      and "let hideLabels = theme.hideLabels ?? false" in snow,
      "the UI passes the theme's HideLabels value to the SpringBoard themer")
check("iconTheme.applyBatch" not in snow,
      "SnowBoard Lite no longer rebuilds app icons through the old batch engine")
check("canonical" in snow and "SamaeTerminusMappedIconBundleIDs" in snow
      and 'chosen[target + ".png"]' in snow,
      "SnowBoard staging also writes canonical bundle IDs for Settings and Phone aliases")
check("Restore Stock Icons" in snow and "Phone and Settings" in snow
      and "HideLabels" in snow,
      "the UI exposes Restore Stock Icons and explains Phone/Settings and HideLabels coverage")
check(not re.search(r"\b(Cyanide|DarkSword|Facet)\b", snow, re.I),
      "SnowBoard Lite UI strings carry no legacy vendor branding")
check("SamaeTerminusIconThemeMap.h" in text(SRC / "Access/CardFace-Bridging-Header.h"),
      "the Swift importer can call the shared alias map")

# --- Issue 71: real-icon dark appearance and system app list ----------------
icon_store = text(ICON_STORE)
car_icon = text(CAR_ICON)
check("light: cgImage, dark: cgImage" in icon_store,
      "Icon Themes real-icon apply supplies the theme image for dark appearance")
check("CarIconApplicationBundles(CarIconApplicationRoots())" in car_icon
      and "SamaeTerminusCarIconListApps" in car_icon,
      "the real-icon app list searches app containers plus /Applications and /System/Applications")
check("seen containsObject:bid" in car_icon,
      "the real-icon app list deduplicates system and container bundle IDs")

# --- A13 one-session gate (issue 75 safety) ---------------------------------
a13 = text(A13)
a13_h = text(A13_H)
rc = text(RC)
check("static BOOL gTerminusLegacyUsed;" in a13
      and "bool TerminusA13LegacySessionUsed(void)" in a13
      and "TerminusA13LegacySessionUsed" in a13_h,
      "the A13 Legacy engine records and exports its one-session latch")
check("if (gTerminusLegacyUsed) {" in a13
      and "This A13 build allows one Legacy RemoteCall session per Samae launch"
      in a13
      and "gTerminusLegacyUsed = YES;" in a13,
      "A13 refuses a second Legacy session before resolving the target")
check("RemoteCallInitFailureSessionUsed" in rc
      and "the A13 Legacy session was already used; reopen Samae" in rc
      and "TerminusA13LegacySessionUsed()" in rc,
      "RemoteCall reports the A13 session-used failure before touching the kernel")
check("BOOL SamaeTerminusSessionReuseSupported(void)" in tweaks_h
      and "BOOL SamaeTerminusSessionReuseSupported(void)" in tweaks
      and "!TerminusA13LegacySessionActive() &&" in tweaks
      and "!TerminusA13LegacySessionUsed();" in tweaks
      and "if (TerminusDuoRemoteCallSupported()) return !TerminusDuoSessionUsedUp();" in tweaks,
      "session reuse is true for Duo while A13 reports its unused slot")
check("static BOOL SessionSlotAvailable(NSString **error)" in tweaks
      and tweaks.count("SessionSlotAvailable(") >= 7
      and "if (TerminusA13LegacyDevice() && TerminusA13LegacySessionUsed())" in tweaks,
      "every SpringBoard entry point checks the A13 slot")
check("SamaeTerminusSessionReuseSupported()" in text(SRC / "Access/Terminus/UI/SamaeTerminusOneShotTool.swift")
      and "SamaeTerminusSessionReuseSupported()" in text(SRC / "Access/Terminus/UI/SamaeTerminusDeviceTweaksTool.swift")
      and "SamaeTerminusSessionReuseSupported()" in text(SRC / "Access/Terminus/UI/SamaeTerminusCylinderTool.swift")
      and "SamaeTerminusSessionReuseSupported()" in snow,
      "the affected UI tools explain the A13 one-session rule and Duo reuse")

# --- Fonts Apply All --------------------------------------------------------
font = text(FONT)
check("@State private var applyToAllTargets = false" in font,
      "Font Overwrite has an Apply All state")
check('Toggle(L("Apply to all text targets"), isOn: $applyToAllTargets)' in font
      and "if target == .emoji { applyToAllTargets = false }" in font,
      "local fonts show Apply All and emoji clears it")
check("if applyToAllTargets && target != .emoji {" in font
      and "targets = (hasCJK == true) ? [.regular, .chinese] : [.regular]" in font,
      "Apply All enables rows using the regular and Chinese targets")
check("if allTargets && selectedTarget != .emoji {" in font
      and "targets.append(.mono)" in font
      and "targets.append(.italic)" in font
      and "if hasCJK { targets.append(.chinese) }" in font,
      "Apply All resolves Regular, optional Chinese, Mono and Italic")
check("allTargets: applyToAllTargets && forcedTarget == nil && selectedTarget != .emoji" in font,
      "single-font and forced-target applies do not use Apply All")
check("Emoji stays unchanged" in font,
      "the Apply All footer states that Emoji is unchanged")

# --- Hide Airplane Mode (issue 72) -----------------------------------------
store = text(STORE)
archive = text(ARCHIVE)
tool = text(TOOL)
portable = text(PORT)
check("var hideAirplane = false" in store
      and "hideAirplane = try c.decodeIfPresent(Bool.self, forKey: .hideAirplane) ?? false" in store
      and "hideTethering || hideAirplane" in store,
      "StatusBarConfig stores, decodes and counts Hide Airplane Mode")
check('"airplaneModeEntry": "STStatusBarDataEntry"' in archive
      and "if config.hideAirplane {" in archive
      and 'dataPairs.append(("airplaneModeEntry", .uid(addDisabledEntry())))' in archive,
      "the archive writer emits a disabled airplaneModeEntry")
check('Toggle(L("Hide Airplane Mode"), isOn: $model.config.hideAirplane)' in tool,
      "the status bar Hide Icons section has a Hide Airplane Mode switch")
check('("Hide Airplane Mode", \\.hideAirplane)' in portable
      and "value.hideAirplane = false" in portable,
      "portable settings include and reset Hide Airplane Mode")

# A real archive build: compile the app's Swift archive code for macOS, decode
# its own strict checks, then inspect the generated plist.
swift_main = textwrap.dedent("""
    import Foundation
    import Darwin

    struct StatusBarConfig {
        var carrierOn = false
        var carrier = ""
        var cellularType = 10
        var secondaryCarrierOn = false
        var secondaryCarrier = ""
        var timeOn = false
        var time = ""
        var batteryOn = false
        var battery = 100
        var gsmOn = false
        var gsmBars = 4
        var secondaryGsmOn = false
        var secondaryGsmBars = 4
        var wifiOn = false
        var wifiBars = 3
        var breadcrumbOn = false
        var breadcrumb = ""
        var hideVPN = false
        var hideLocation = false
        var hideRotationLock = false
        var hideAlarm = false
        var hideRingerSilence = false
        var hideQuietMode = false
        var hideBluetooth = false
        var hideWiFi = false
        var hideCellular = false
        var hideBattery = false
        var hideClock = false
        var hideTethering = false
        var hideAirplane = false
        init() {}
    }

    guard CommandLine.arguments.count >= 3 else {
        fputs("usage: builder with.archive without.archive\\n", stderr)
        exit(2)
    }
    var cfg = StatusBarConfig()
    cfg.carrierOn = true
    cfg.carrier = "SamaeTest"
    cfg.hideAirplane = true
    guard let data = StatusBarArchive.data(from: cfg) else {
        fputs("archive builder returned nil\\n", stderr)
        exit(3)
    }
    if let problem = StatusBarArchive.validateForSystem(data) {
        fputs("validation failed: \\(problem)\\n", stderr)
        exit(4)
    }
    try data.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
    var plain = StatusBarConfig()
    plain.carrierOn = true
    plain.carrier = "NoAirplane"
    guard let plainData = StatusBarArchive.data(from: plain),
          StatusBarArchive.validateForSystem(plainData) == nil else {
        fputs("plain archive failed\\n", stderr)
        exit(5)
    }
    try plainData.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
    print("archive-build-ok bytes=\\(data.count)")
""")

with tempfile.TemporaryDirectory(prefix="samae-archive-396-") as directory:
    directory = pathlib.Path(directory)
    main = directory / "main.swift"
    binary = directory / "archive-builder"
    with_archive = directory / "with-airplane.archive"
    without_archive = directory / "without-airplane.archive"
    main.write_text(swift_main)
    build = subprocess.run([
        "xcrun", "swiftc", "-O", str(SRC / "Core/BinaryPlist.swift"),
        str(ARCHIVE), str(main), "-o", str(binary),
    ], capture_output=True, text=True, timeout=300)
    check(build.returncode == 0,
          "the status-bar archive builder compiles for the macOS test")
    if build.returncode != 0:
        print(build.stderr[-2500:])
    else:
        result = subprocess.run([str(binary), str(with_archive), str(without_archive)],
                                capture_output=True, text=True, timeout=60)
        output = result.stdout + result.stderr
        check(result.returncode == 0 and "archive-build-ok" in output,
              "the real archive builder and strict preflight accept the generated archive")
        if result.returncode != 0:
            print(output[-2500:])
        else:
            plain = plistlib.loads(with_archive.read_bytes())
            objects = plain["$objects"]
            bars = [o for o in objects
                    if isinstance(o, dict) and "airplaneModeEntry" in o]
            check(len(bars) == 1, "the built archive has one STStatusBarData dictionary")
            if bars:
                air = bars[0]["airplaneModeEntry"]
                check(isinstance(air, plistlib.UID), "airplaneModeEntry is an object reference")
                entry = objects[air.data]
                air_class = objects[entry["$class"].data]
                check(entry.get("enabled") is False,
                      "the airplaneModeEntry is disabled")
                check(air_class.get("$classname") == "STStatusBarDataEntry"
                      and air_class.get("$classes") ==
                      ["STStatusBarDataEntry", "NSObject"],
                      "airplaneModeEntry uses the exact STStatusBarDataEntry class chain")
            check(any(isinstance(o, str) and o == "SamaeTest" for o in objects),
                  "the carrier text survives in the archive graph")
            plain_without = plistlib.loads(without_archive.read_bytes())
            objects_without = plain_without["$objects"]
            check(not any(isinstance(o, dict) and "airplaneModeEntry" in o
                          for o in objects_without),
                  "turning Hide Airplane Mode off omits the entry")
            check(any(isinstance(o, str) and o == "NoAirplane" for o in objects_without),
                  "the archive without Hide Airplane Mode still carries its carrier")
            check(with_archive.read_bytes().startswith(b"bplist00")
                  and without_archive.read_bytes().startswith(b"bplist00"),
                  "both archives use the binary plist format SpringBoard expects")

# --- Issue 73: live status-bar publisher gets owned archive bytes -----------
check("SamaeTerminusPublishStatusBarLiveArchiveData" in tweaks_h
      and "NSData *archiveData" in tweaks_h
      and "BOOL SamaeTerminusPublishStatusBarLiveArchiveData(NSData *archiveData"
      in tweaks,
      "the direct-data live publisher is exported and implemented")
check("static BOOL PublishStatusBarLiveArchiveData(NSData *archiveData" in tweaks
      and 'remote_sel(proc, "dataWithContentsOfFile:")' not in tweaks,
      "SpringBoard no longer reads StatusBarOverrides.archive from disk")
check('uint64_t mutableDataClass = remote_getClass(proc, "NSMutableData")' in tweaks
      and 'remote_sel(proc, "initWithLength:")' in tweaks
      and 'remote_sel(proc, "mutableBytes")' in tweaks
      and "remote_write(bytes, payloadData.bytes, payloadData.length)" in tweaks,
      "Samae copies the archive into an owned SpringBoard buffer")
check("uint64_t retainedRecord = remote_msg(" in tweaks
      and 'remote_sel(proc, "retain")' in tweaks
      and "remote_msg(proc, retainedRecord, releaseSelector, 0, 0, 0, 0);" in tweaks
      and "remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);" in tweaks,
      "the decoded record and domain data are retained across calls and released")
check("NSData *data = [NSData dataWithContentsOfFile:archivePath];" in tweaks
      and "return PublishStatusBarLiveArchiveData(data, error);" in tweaks,
      "the path-based compatibility entry reads on Samae's side before publishing")
check("archiveData: data, log: log" in store
      and "SamaeTerminusPublishStatusBarLiveArchiveData(archiveData, &terminusError)" in store
      and "SamaeTerminusPublishStatusBarLiveArchive(archivePath, &terminusError)" in store,
      "StatusBarStore sends the exact built data on apply and keeps the clear path")

# --- Release metadata and attribution ---------------------------------------
project = text(ROOT / "project.yml")
readme = text(ROOT / "README.md")
changelog = text(ROOT / "CHANGELOG.md")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
latest = versions[0]
check('MARKETING_VERSION: "3.9.11"' in project
      and 'CURRENT_PROJECT_VERSION: "46"' in project,
      "project version is 3.9.11 (46)")
check("source-3.9.11-blue" in readme
      and "## What’s new in 3.9.11" in readme
      and "## What’s new in 3.9.7" in readme
      and "## What’s new in 3.9.6" in readme
      and "SnowBoard Lite themes through SpringBoard" in readme,
      "README carries the current 3.9.11 release and keeps the 3.9.7 Sources and 3.9.6 SnowBoard notes")
check("## 3.9.6 (" in changelog
      and "SnowBoard Lite theming through SpringBoard" in changelog
      and "Status bar live update (issue #73)" in changelog,
      "CHANGELOG records the 3.9.6 theming and status-bar fixes")
release_396 = next(v for v in versions if v["version"] == "3.9.6")
check(release_396["version"] == "3.9.6"
      and "SnowBoard Lite" in release_396["notes"]
      and "Hide Airplane Mode" in release_396["notes"]
      and "3.9.6 (41)" in release_396["notes"],
      "in-app release notes describe 3.9.6")
check(not re.search(r"\b(Cyanide|DarkSword|Facet)\b",
                    release_396["notes"] + json.dumps(release_396["items"]), re.I),
      "in-app 3.9.6 notes carry no legacy vendor branding")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
check("SamaeTerminusIconThemer" in notices
      and "SamaeTerminusIconThemeMap" in notices,
      "third-party notices credit the adapted themer and alias map")
support = text(ROOT / "docs/terminus-device-support.md")
check("SnowBoard Lite themer" in support
      and "direct-data path" in support
      and "one SpringBoard or target-process session per Samae launch" in support,
      "device support notes describe theming, the A13 gate and the #73 validation")

raise SystemExit(0 if ok else 1)
