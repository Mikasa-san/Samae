#!/usr/bin/env python3
"""CameraClick (PR #74), its bundled source entry and elixss credit."""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


package_dir = ROOT / "source/tweaks/CameraClick"
package = json.loads(text(package_dir / "package.json"))
script = text(package_dir / "tweak.js")
generated = json.loads(text(SRC / "Access/SamaeNative/runtime/default_source.json"))
builtin = {item["id"]: item for item in generated["packages"]}
package_id = "com.hitori.samae.cameraclick"
bundled = builtin.get(package_id, {})

check(package.get("id") == package_id
      and package.get("name") == "CameraClick"
      and package.get("version") == "1.0"
      and package.get("author") == "elixss"
      and package.get("section") == "Buttons"
      and "app" not in package,
      "CameraClick is a Camera Control package authored by elixss, not an app-target tweak")
prefs = {item.get("key"): item for item in package.get("prefs", []) if item.get("key")}
check(set(prefs) == {"one", "two", "three", "wait"}
      and prefs["one"]["default"] == "Action Button"
      and prefs["two"]["default"] == "Flashlight"
      and prefs["three"]["default"] == "Nothing"
      and all(prefs[key]["options"] ==
              ["Nothing", "Action Button", "Flashlight", "Camera", "Silent Mode"]
              for key in ("one", "two", "three"))
      and prefs["wait"]["kind"] == "slider"
      and prefs["wait"]["default"] == 350
      and prefs["wait"]["min"] == 200 and prefs["wait"]["max"] == 600
      and prefs["wait"]["step"] == 25,
      "one/two/three-click choices and the click wait slider are configured")
check("SBCaptureHardwareButton" in script
      and "_captureButtonGestureRecognizerAction:" in script
      and "SBCaptureHardwareButton" in script
      and "simulateClickActivationLaunchForBundleIdentifier:completion:" in script
      and "com.apple.camera" in script
      and "actionHardwareButton" in script
      and "flashlightActivityManager" in script
      and "setRingerMuted:withFeedback:reason:clientType:" in script,
      "the script hooks Camera Control and implements Action Button, flashlight, camera and Silent Mode")
check('device.duo' in script
      and 'always("SBSystemActionPreviewAssertion", "isProminent", 0)' in script
      and "SLOTS" in script and "const last =" in script
      and "after(Number(pref(\"wait\")) / 1000, act)" in script,
      "the script keeps the Duo preview fix, click sequencing and the configured wait")
check(len(generated["packages"]) == 8
      and generated["packages"][0]["id"] == package_id
      and bundled.get("author") == "elixss"
      and bundled.get("name") == "CameraClick"
      and bundled.get("description") == package.get("description")
      and bundled.get("prefs") == package.get("prefs")
      and bundled.get("script") == script
      and str(bundled.get("iconData", "")).startswith("iVBOR"),
      "default_source.json is rebuilt with CameraClick first and the other seven packages kept")
icon = (package_dir / "icon.png").read_bytes()
check(icon.startswith(b"\x89PNG\r\n\x1a\n")
      and icon[16:24] == b"\x00\x00\x00\xb4\x00\x00\x00\xb4",
      "the CameraClick icon is the PR's 180x180 PNG")

source_readme = text(ROOT / "source/README.md")
readme = text(ROOT / "README.md")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
about = text(SRC / "App/AboutView.swift")
sources_json = json.loads(text(SRC / "Resources/BuiltInSources.json"))["sources"]
jinb = next(item for item in sources_json if item["id"] == "jinsb-native")
check("- CameraClick" in source_readme
      and "[elixss](https://github.com/elixss/CameraClick)" in source_readme
      and "GPL-3.0" in source_readme,
      "the source README lists CameraClick and its elixss/GPL-3.0 credit")
check("| **CameraClick** |" in readme
      and "Camera Control" in readme
      and "elixss — CameraClick" in readme
      and "**CameraClick**" in notices and "elixss" in notices
      and "CameraClick" in jinb.get("description", ""),
      "README, third-party notices and the Sources description surface CameraClick")
check('.init(login: "elixss", name: "elixss", projects: [' in about
      and '.init(name: "CameraClick (built-in source)", license: "GPL-3.0"' in about
      and "https://github.com/elixss/CameraClick" in about,
      "elixss remains in the app's Contributors / Credits list")
check('check(len(builtin["packages"]) == 8' in text(ROOT / "tests/jinsb-20/test_jinsb20.py")
      and 'if pkg["id"] != "com.hitori.samae.cameraclick"' in
      text(ROOT / "tests/samae-native/test_samae_native.py"),
      "the upstream test updates for eight packages and the non-JinSB author are applied")

raise SystemExit(0 if ok else 1)
