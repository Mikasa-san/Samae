#!/usr/bin/env python3
"""Samae's one-shot SpringBoard tweaks stay wired to the upstream Beta 6 code."""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
TWEAKS = ROOT / "Sources/Access/Terminus/SamaeTerminusTweaks.m"
TWEAKS_H = ROOT / "Sources/Access/Terminus/SamaeTerminusTweaks.h"
TOOL = ROOT / "Sources/Access/Terminus/UI/SamaeTerminusOneShotTool.swift"
TOOLS_VIEW = ROOT / "Sources/App/ToolsView.swift"
FILES = ROOT / "Sources/Access/Terminus/Tweaks"

ok = True

def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

source = TWEAKS.read_text()
header = TWEAKS_H.read_text()
tool = TOOL.read_text()

for name in ("SamaeTerminusApplyOneShotTweaks", "SamaeTerminusUndoOneShotTweaks",
             "SamaeTerminusApplyLayoutExtras", "SamaeTerminusRestoreLayoutExtras",
             "SamaeTerminusPrepareLayoutExtras"):
    check(name in header, f"header exports {name}")

for name in ("SamaeTerminusTweakDisableAppLibraryInSession",
             "SamaeTerminusTweakDisableIconFlyInInSession",
             "SamaeTerminusTweakHideNewAppDotsInSession",
             "SamaeTerminusTweakZeroWakeAnimationInSession",
             "SamaeTerminusTweakZeroBacklightFadeInSession",
             "SamaeTerminusTweakDoubleTapToLockInSession",
             "SamaeTerminusTweakHideDockBackgroundInSession",
             "SamaeTerminusTweakHidePageDotsInSession",
             "SamaeTerminusDragCoefficientApply",
             "SamaeTerminusLayoutExtrasApplyInSession",
             "SamaeTerminusLayoutExtrasRestoreInSession",
             "SamaeTerminusLayoutExtrasPrepareDeviceInfo"):
    check(name in source, f"wrapper calls {name}")

check("SamaeTerminusOneShotTool()" in (ROOT / "Sources/App/SpringBoardHubView.swift").read_text(),
      "SpringBoard hub lists One-Shot Tweaks")
for label in ("Disable App Library", "Disable Icon Fly-In", "Hide New App Dots",
              "Hide Dock Background", "Hide Page Dots", "Zero Wake Animation",
              "Zero Backlight Fade", "Double-Tap to Lock", "Drag Coefficient",
              "Home Layout Extras"):
    check(label in tool, f"UI exposes {label}")
check("SamaeTerminusApplyOneShotTweaks(" in tool, "UI calls the one-shot wrapper")
check("SamaeTerminusApplyLayoutExtras(" in tool, "UI calls the layout wrapper")
check("SamaeTerminusPrepareLayoutExtras()" in tool, "layout preparation runs on the main actor")

# Floating Dock must use the iOS 27 controller-creation path, not the old refusal.
floating = (FILES / "SamaeTerminusIPadDock.m").read_text()
check("iOS 27's factory checks" not in floating, "old iPad Dock iOS 27 refusal is gone")
check("created the controller directly (iOS 27)" in floating, "iPad Dock creates the controller directly on iOS 27")

# SBCustomizer must carry the landscape-grid API.
sbc = (FILES / "SamaeTerminusSBCustomizer.h").read_text()
check("landscapeCols" in sbc and "landscapeRows" in sbc, "SBCustomizer accepts a separate landscape grid")

# The legacy RemoteCall helper must use the shared scene lookup on iOS 27.
actions = (FILES / "SamaeTerminusSpringBoardActions.m").read_text()
check('"mainWindowScene"' not in actions, "SpringBoardActions no longer hardcodes the removed scene selector")
check("r_main_window_scene()" in actions, "SpringBoardActions uses the shared scene helper")

# App-visible labels must stay Samae-branded.
brand_hits = []
for p in (ROOT / "Sources/Resources").glob("*.lproj/Localizable.strings"):
    if "Cyanide" in p.read_text(errors="ignore"):
        brand_hits.append(str(p))
for p in [ROOT / "Sources/Resources/changelog.json"]:
    if "Cyanide" in p.read_text(errors="ignore"):
        brand_hits.append(str(p))
check(not brand_hits, "no legacy vendor branding in localized strings or in-app release history")

ui_brand = []
literal = re.compile(r'"((?:[^"\\]|\\.)*)"')
for base in (ROOT / "Sources/App", ROOT / "Sources/Access/Terminus/UI"):
    for p in base.rglob("*.swift"):
        text = p.read_text(errors="ignore")
        for i, line in enumerate(text.splitlines(), 1):
            if line.lstrip().startswith("//"):
                continue
            for m in literal.finditer(line):
                if re.search(r"cyanide|lara[\s-]+f2", m.group(1), re.I):
                    ui_brand.append(f"{p}:{i}")
check(not ui_brand, "no legacy vendor names in app UI string literals")

sys.exit(not ok)
