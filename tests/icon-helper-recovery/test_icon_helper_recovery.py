#!/usr/bin/env python3
"""Icon Themes on iOS 26 and 27.3+: recover from an interrupted helper carrier.

The Terminus Assets.car engine is unavailable there, so Icon Themes uses the
WebClips helper route. A stale carrier bookmark can leave the helper XPC
interrupted; the app refreshes the visible carrier once before failing.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


hotd0g = text(SRC / "Core/Hotd0g.swift")
icons = text(SRC / "Core/IconThemeStore.swift")
tool = text(SRC / "App/IconThemeTool.swift")
batch = text(SRC / "App/IconBatchView.swift")

check("private static func helperInterruption" in hotd0g
      and 'text.contains("XPC connection was interrupted")' in hotd0g
      and 'text.contains("XPC connection was invalidated")' in hotd0g,
      "helper grants recognise both interrupted and invalidated XPC connections")

recover_start = hotd0g.index("static func refreshCarrierForHelper()")
recover = hotd0g[recover_start:hotd0g.index("private static func withCarrierRecovery")]
check("guard !SamaeTerminusAccess.shouldUseTerminus else { return false }" in recover
      and "carrierLock.lock()" in recover,
      "carrier refresh is serialized and never changes a Terminus route")
check("Date().timeIntervalSince(last) < 20" in recover
      and "lastCarrierRefresh = Date()" in recover,
      "a failed helper refresh is cooled down so a batch does not repeat it per icon")
check("let previous = defaults.data(forKey: carrierDefaultsKey)" in recover
      and "defaults.removeObject(forKey: carrierDefaultsKey)" in recover
      and "hd_set_carrier(nil)" in recover,
      "the saved carrier is temporarily forgotten before rediscovery")
check('let visible = (docs as NSString).appendingPathComponent("Samae.carrier")' in recover
      and "try? fm.removeItem(atPath: visible)" in recover
      and "for attempt in 0..<5" in recover
      and "carrierAutoTried = false" in recover
      and "discoverCarrierLocked()" in recover
      and "Thread.sleep(forTimeInterval: 0.25)" in recover,
      "the visible Documents carrier is recreated and retried while iOS indexes it")
check("storageClassGranted.removeAll()" in recover
      and "storageClassRefused.removeAll()" in recover
      and "storageClassNeedsCarrier = false" in recover,
      "a successful refresh clears the storage-class refusal cache")
check("if let previous {" in recover
      and "defaults.set(previous, forKey: carrierDefaultsKey)" in recover
      and "hd_set_carrier(previous)" in recover,
      "the original carrier is restored when every refresh attempt fails")

check("withCarrierRecovery" in hotd0g
      and "guard helperInterruption(error), !SamaeTerminusAccess.shouldUseTerminus" in hotd0g
      and "refreshCarrierForHelper() else { throw error }" in hotd0g
      and "return try operation()" in hotd0g,
      "an interrupted grant retries exactly once with the refreshed carrier")
check("static func grantForIconTheme" in hotd0g
      and "static func grantStorageClassPathForIconTheme" in hotd0g,
      "both Library/WebClips grants use the recovery wrapper")
check("The helper connection was interrupted. Open Settings → Access and choose a carrier folder under On My iPhone." in hotd0g
      and "re-sign Samae with a profile whose application identifier matches the bundle ID" in hotd0g,
      "an unrecovered XPC failure explains the carrier and signing fixes")

check("try Hotd0g.grant(libraryRoot)" not in icons
      and "try Hotd0g.grant(webClipsDir)" not in icons
      and icons.count("Hotd0g.grantForIconTheme(") >= 10
      and icons.count("Hotd0g.grantStorageClassPathForIconTheme(") >= 2,
      "Icon Theme file grants and storage-class grants all use recovery")
apply_start = icons.index("func apply(bundleID: String")
check("if Self.prefersTerminusRealIcons {" in icons
      and icons.index("if Self.prefersTerminusRealIcons {", apply_start) <
      icons.index("try Hotd0g.grantForIconTheme(libraryRoot)", apply_start),
      "the unavailable real-icon engine is still skipped before the WebClips grant")
check("static func isGlobalAccessFailure" in icons
      and "case .access, .storageClass, .xpc: return true" in icons
      and "if completed == 0, IconThemeStore.isGlobalAccessFailure(error) {" in icons
      and "break" in icons,
      "a global helper failure stops the batch instead of retrying every icon")

check("if SamaeTerminusAccess.isSupported {" in tool
      and "SamaeTerminusAppIconTool()" in tool
      and tool.index("if SamaeTerminusAccess.isSupported {") < tool.index("SamaeTerminusAppIconTool()"),
      "Real App Icon is shown only on an iOS version where Terminus can run")
check("On this iOS, Icon Themes creates WebClips through the hotd0g helper and does not modify Assets.car." in tool
      and "If the helper connection is interrupted, choose a carrier folder in Settings → Access." in tool,
      "non-Terminus Icon Themes explains that it uses WebClips, not Assets.car")
check("if model.usesTerminusRealIcons {" in batch
      and batch.index("if model.usesTerminusRealIcons {") < batch.index("Assets.car"),
      "the batch view's Assets.car explanation is shown only in the real-icon branch")

sys.exit(0 if ok else 1)
