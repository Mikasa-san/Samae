#!/usr/bin/env python3
"""Terminus icon routing and access labels.

Terminus tokens can write ordinary system paths, but Apple's WebClips storage
class also needs its own signed entitlement. When that is unavailable, Icon
Themes must use the Terminus-native real-app-icon engine instead of calling
the hotd0g XPC helper that fails under a mismatched signing profile.
"""
import pathlib
import plistlib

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
wallet = text(SRC / "Core/CardStore.swift")
tone = text(SRC / "Core/ToneStore.swift")
status = text(SRC / "Core/StatusBarStore.swift")
plist = text(SRC / "Core/PlistStore.swift")
tool = text(SRC / "App/IconThemeTool.swift")
batch = text(SRC / "App/IconBatchView.swift")
entitlements = plistlib.loads((ROOT / "Samae.entitlements").read_bytes())

# The signed app keeps the WebClips capabilities in its own IPA. A signer that
# preserves them lets the ordinary direct route work; one that strips them gets
# the Terminus real-icon engine instead of a hotd0g XPC failure.
check(entitlements.get("com.apple.private.WebClips.read-write") is True,
      "the app declares the WebClips read-write entitlement")
check(entitlements.get("com.apple.private.security.storage.WebClips") is True,
      "the app declares the WebClips storage-class entitlement")
check("com.apple.private.WebClips.read-write" in hotd0g
      and "com.apple.private.security.storage.WebClips" in hotd0g,
      "runtime entitlement checks cover both WebClips keys")
check("static var canUseWebClipsDirectly" in hotd0g
      and "!canUseWebClipsDirectly" in hotd0g,
      "storage-class grants skip hotd0g when WebClips is directly authorized")
check("if canUseWebClipsDirectly { return \"direct (WebClips access)\" }" in hotd0g,
      "direct WebClips grants do not enter the helper service")

# Diagnostics must stop calling every token read and write hotd0g.
check("static var accessRouteDescription" in hotd0g
      and "Terminus sandbox" in hotd0g,
      "the access route reports Terminus when its tokens are active")
check("accessMethod = Hotd0g.accessRouteDescription" in wallet
      and "let accessMethod = \"hotd0g" not in wallet,
      "Wallet reports the effective route")
check("var accessMethod: String { Hotd0g.accessRouteDescription }" in tone
      and "var accessMethod: String { Hotd0g.accessRouteDescription }" in status
      and "var accessMethod: String { Hotd0g.accessRouteDescription }" in plist,
      "Call Tones, status bar and preferences report the effective route")

# The persisted record must remain compatible with old WebClip records.
check("enum ThemedIconEngine: String, Codable" in icons
      and "case terminusRealIcon" in icons,
      "icon records can distinguish a Terminus real icon from a WebClip")
check("var engine: ThemedIconEngine? = nil" in icons
      and "var usesTerminusRealIcon: Bool { engine == .terminusRealIcon }" in icons,
      "old records without an engine field still decode as WebClips")
check("terminusRealIconOptionAvailable" in icons
      and "!Hotd0g.canUseWebClipsDirectly" in icons,
      "Terminus icon mode is offered only when WebClips is not directly authorized")
check("static var prefersTerminusRealIcons" in icons
      and "defaults.object(forKey: terminusRealIconDefaultsKey) != nil" in icons,
      "Terminus real icons are the default for WebClips-limited builds")

apply_pos = icons.index("func apply(bundleID: String")
real_branch_pos = icons.index("if Self.prefersTerminusRealIcons {", apply_pos)
webclip_grant_pos = icons.index("try Hotd0g.grantForIconTheme(libraryRoot)", apply_pos)
check(real_branch_pos < webclip_grant_pos,
      "Terminus real-icon mode is chosen before any WebClips/hotd0g grant")
real_method = icons[icons.index("private func applyTerminusRealIcon"):icons.index("private static func feedbackMessage")]
check("SamaeTerminusAppIconApply.apply(" in real_method
      and "Hotd0g." not in real_method,
      "the Terminus path uses the existing real-app-icon engine without hotd0g")
check("feedback.kind == .success" in real_method,
      "the Terminus icon path requires a verified success result")
check("Restore the existing WebClip icon" in real_method,
      "a WebClip record is not silently replaced by a real icon")

restore_pos = icons.index("func restore(_ record: ThemedIconRecord")
restore_body = icons[restore_pos:icons.index("func restoreAll", restore_pos)]
check("if record.usesTerminusRealIcon {" in restore_body
      and "SamaeTerminusAppIconApply.restore(" in restore_body,
      "restoring a Terminus real icon uses the real-icon restore path")
check("if record.usesTerminusRealIcon {" in restore_body
      and restore_body.index("if record.usesTerminusRealIcon {") < restore_body.index("try Hotd0g.grantForIconTheme(libraryRoot)"),
      "Terminus icon restore does not require the WebClips route")
check("let webClipRecords = records.filter { !$0.usesTerminusRealIcon }" in icons
      and "let realIconRecords = records.filter { $0.usesTerminusRealIcon }" in icons,
      "restore-all separates WebClips from real app icons")

# UI must make the mode visible and disable features that do not apply.
check("Use real app icons through Terminus" in tool
      and "IconThemeStore.terminusRealIconDefaultsKey" in tool,
      "Icon Themes exposes the Terminus real-icon switch")
check(".disabled(model.usesTerminusRealIcons)" in tool
      and "cannot hide that app" in tool,
      "Hide labels is disabled when real icons are selected")
check("Replace each app’s real icon through Terminus" in batch
      and ".disabled(model.usesTerminusRealIcons)" in batch,
      "batch apply explains and disables the WebClip hide-original option")

# Existing status-bar/audio entitlements stay declared.
check(entitlements.get("com.apple.systemstatus.domains") == ["status-bar-overrides"]
      and entitlements.get("com.apple.UIKit.status-bar-override-allow") is True,
      "the existing private status-bar entitlements remain declared")

raise SystemExit(0 if ok else 1)
