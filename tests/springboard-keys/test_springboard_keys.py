#!/usr/bin/env python3
"""Samae 3.7.2: no duplicate SpringBoard identifiers or hidden quick-switch overlap."""
import collections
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


# Every literal SBTweak identifier, plus the Control Center visibility IDs that
# are built by a helper instead of an inline SBTweak(key: "...") literal.
keys = collections.defaultdict(list)
for p in SRC.rglob("*.swift"):
    body = p.read_text(errors="ignore")
    rel = str(p.relative_to(SRC))
    for m in re.finditer(r'SBTweak\(key:\s*"([^"]+)"', body):
        keys[m.group(1)].append(rel)
    if p.name == "ControlCenterStore.swift":
        for m in re.finditer(r'visibility\("([^"]+)"', body):
            keys[m.group(1)].append(rel)

duplicates = {k: v for k, v in keys.items() if len(v) > 1}
check(not duplicates, "SpringBoard SBTweak identifiers are unique"
      + (f" ({', '.join(sorted(duplicates))})" if duplicates else ""))

software = text(SRC / "Core/SoftwareUpdateCatalog.swift")
statusbar = text(SRC / "Core/StatusBarStore.swift")
check('SBTweak(key: "SBIconVisibilityFeedbackAssistant", prefKey: "SBIconVisibility"' in software
      and "domain: .feedbackAssistant" in software,
      "Feedback Assistant uses a unique ID and keeps the real SBIconVisibility key")
check('SBTweak(key: "SBIconVisibilityPerformanceTrace", prefKey: "SBIconVisibility"' in statusbar
      and "domain: .ccPerformanceTrace" in statusbar,
      "Performance Trace uses a unique ID and keeps the real SBIconVisibility key")
check('SBTweak(key: "SBIconVisibility"' not in software
      and 'SBTweak(key: "SBIconVisibility"' not in statusbar,
      "no SpringBoard entry still uses the old shared plain identifier")

# The Hidden SpringBoard Settings page must not repeat keys the central catalog
# already exposes. These two are the unique remainder.
hidden_path = SRC / "Access/Terminus/UI/SamaeTerminusHiddenSpringBoardTool.swift"
hidden = text(hidden_path)
hidden_keys = re.findall(r'key: "([^"]+)"', hidden)
check(hidden_keys == ["DebugModeEnabled", "ReduceMotionEnabled"],
      "Hidden SpringBoard Settings only contains the non-catalog quick switches")
check(not (set(hidden_keys) & set(keys)),
      "hidden quick switches do not overlap the central SpringBoard catalog")

removed = [
    "BKDigitizerVisualizeTouches", "UIStatusBarShowBuildVersion", "MetalForceHudEnabled",
    "SBHideLowPowerAlerts", "SBNeverBreadcrumb", "SBDontLockAfterCrash",
    "PlaySoundOnPaste", "AnnounceAllPastes", "debugGestureEnabled",
]
for key in removed:
    check(key in keys, f"{key} remains available in the central System Tweaks catalog")
    check(f'"{key}"' not in hidden, f"{key} is not repeated in Hidden SpringBoard Settings")

# Release metadata.
project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.4"' in project and 'CURRENT_PROJECT_VERSION: "39"' in project,
      "project version is 3.9.4 (39)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.7.2 (" in changelog, "CHANGELOG has the 3.7.2 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.7.1"), None)
check(notes is not None and "Version **3.7.1 (22)**" in notes["notes"],
      "in-app release history has the 3.7.1 build")
brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
check(notes is not None and not brand.search(notes["notes"]),
      "in-app 3.7.1 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
