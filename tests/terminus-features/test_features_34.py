#!/usr/bin/env python3
"""Samae 3.4 feature wiring: the new tools and their SamaeTerminus engines."""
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


tools = text(SRC / "App/ToolsView.swift")
fonts_hub = text(SRC / "App/FontsHubView.swift")
icon_tool = text(SRC / "App/IconThemeTool.swift")
for tool in ("SamaeTerminusKeyboardSkinTool", "SamaeTerminusSystemFontTool",
             "SamaeTerminusLockScreenClockTool"):
    check(tool + "()" in fonts_hub, f"Fonts hub lists {tool}")
check("SamaeTerminusAppIconTool()" in icon_tool,
      "Icon Themes lists the real app icon engine")

expected_files = [
    "Access/Terminus/UI/SamaeTerminusAppIconTool.swift",
    "Access/Terminus/UI/SamaeTerminusKeyboardSkinTool.swift",
    "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift",
    "Access/Terminus/UI/SamaeTerminusLockScreenClockTool.swift",
    "Access/Terminus/UI/SamaeTerminusFontSupport.swift",
    "Core/SamaeTerminusCarIcon.h",
    "Core/SamaeTerminusCarIcon.m",
    "Core/SamaeTerminusCarIconWriter.h",
    "Core/SamaeTerminusCarIconWriter.m",
    "Core/SamaeTerminusFontPatcher.h",
    "Core/SamaeTerminusFontPatcher.m",
    "Core/SamaeTerminusFontPorter.swift",
    "Core/SamaeTerminusClockFont.swift",
    "Core/SamaeTerminusClockFontEngine.h",
    "Core/SamaeTerminusClockFontEngine.m",
    "Core/SamaeTerminusKeyboardSkinStore.swift",
    "Core/SamaeTerminusIconColorSort.swift",
]
for relative in expected_files:
    check((SRC / relative).is_file(), f"exists: Sources/{relative}")

check(not (SRC / "Access/Terminus/UI/SamaeTerminusHiddenSpringBoardTool.swift").exists()
      and "SamaeTerminusHiddenSpringBoardTool" not in tools,
      "Hidden SpringBoard Settings is removed from the Tools catalog and source tree")

check(not (SRC / "Access/Terminus/UI/FontOverwriteTool.swift").exists(),
      "the older simpler Font Overwrite tool is retired")
check("SamaeTerminusFontPatchAdapt" in text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"),
      "System Font uses the SamaeTerminus font patcher")
check("SamaeTerminusFontPorter" in text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"),
      "System Font uses the SamaeTerminus font porter")
check("customReplacePath" in text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"),
      "System Font exposes custom-path replacement")
check("detectTarget" in text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"),
      "System Font auto-selects the detected target")
check("SamaeTerminusCopyDocumentPicker" in text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"),
      "font import uses the copy-mode picker for fonts from other apps")
check("SamaeTerminusCarIconBuildPatched2" in text(SRC / "Access/Terminus/UI/SamaeTerminusAppIconTool.swift"),
      "Real App Icon calls the CoreUI Assets.car rewriter")
check("lightImage" in text(SRC / "Access/Terminus/UI/SamaeTerminusAppIconTool.swift")
      and "darkImage" in text(SRC / "Access/Terminus/UI/SamaeTerminusAppIconTool.swift"),
      "Real App Icon supports light and dark icons")
check("SamaeTerminusClockFontGenerate" in text(SRC / "Core/SamaeTerminusClockFont.swift"),
      "Lock Screen Clock Font calls the SamaeTerminus clock engine")
check("SamaeTerminusIconColorIndex.less" in text(SRC / "Core/IconLayoutSort.swift"),
      "Layout & Sorting uses the SamaeTerminus color sorter")
check("Sort by icon color" in text(SRC / "App/HomeScreenLayoutTool.swift"),
      "Layout & Sorting exposes the icon-color mode")
check("SamaeTerminusSetStatusBarTimeFormatLive" in
      text(SRC / "Access/Terminus/UI/SamaeTerminusRemoteTweaksTool.swift"),
      "Terminus Remote Tweaks calls the live-seconds clock action")
check('@AppStorage("samae.terminus.liveSeconds") private var liveSeconds = false'
      in text(SRC / "Access/Terminus/UI/SamaeTerminusRemoteTweaksTool.swift"),
      "live status-bar seconds are opt-in and off by default")

new_code = list((SRC / "Core").glob("SamaeTerminus*")) + list(
    (SRC / "Access/Terminus/UI").glob("SamaeTerminus*.swift"))
brand = re.compile(r"\b(Facet|Cyanide|DarkSword)\b", re.I)
hits = []
for path in new_code:
    m = brand.search(text(path))
    if m:
        hits.append(f"{path.name}: {m.group(0)}")
check(not hits, "no legacy brand names in new feature code" + (f" ({', '.join(hits)})" if hits else ""))

project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.10"' in project and 'CURRENT_PROJECT_VERSION: "45"' in project,
      "project version is 3.9.10 (45)")
check("## 3.4 (2026-12-29)" in text(ROOT / "CHANGELOG.md"),
      "CHANGELOG has the 3.4 entry")

raise SystemExit(0 if ok else 1)
