#!/usr/bin/env python3
"""Samae 3.6: device tweaks, live mode, sources/queue and Cylinder wiring."""
import json
import pathlib
import re
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# Device tweaks and their C engines.
for base in ("CarPlaySiri", "Powercuff", "FastLockX", "CarrierAlias"):
    check((SRC / f"Access/Terminus/Tweaks/SamaeTerminus{base}.m").is_file(),
          f"exists: SamaeTerminus{base}.m")
check((SRC / "Access/Terminus/Tweaks/SamaeTerminusCarrierAliasRules.h").is_file(),
      "Carrier Alias matching rules are vendored")

facade = text(SRC / "Access/Terminus/SamaeTerminusTweaks.h")
for symbol in ("SamaeTerminusApplyCarPlayWithoutSiri", "SamaeTerminusApplyPowercuff",
               "SamaeTerminusApplyCarrierAlias", "SamaeTerminusEnableFastLockX",
               "SamaeTerminusDisableFastLockX", "SamaeTerminusTestFastLockX",
               "SamaeTerminusNamedProcessSessionsSupported"):
    check(symbol in facade, f"facade exposes {symbol}")

# Named-process engine support.
duo_h = text(SRC / "Access/Terminus/Engine/Sources/KRW/duo_milestone.h")
duo_m = text(SRC / "Access/Terminus/Engine/Sources/KRW/duo_milestone.m")
rc_layout = text(SRC / "Access/Terminus/Engine/Sources/KRW/rc_layout.m")
rc = text(SRC / "Access/Terminus/TaskRop/RemoteCall.m")
a13 = text(SRC / "Access/Terminus/Kernel/terminus_a13_legacy.m")
selftest = text(SRC / "Access/Terminus/Kernel/terminus_duo_selftest.m")
check("krw_duo_general_session_start_for_process" in duo_h
      and "krw_duo_general_session_start_for_process" in duo_m,
      "Duo engine can open named target sessions")
check("krw_duo_general_pump_supported" in duo_h and "krw_duo_general_set_live_pump" in duo_h,
      "Duo engine has the live main-run-loop pump")
check("RCDuoLivePumpNextSlice" in duo_m and "livePump" in duo_m,
      "Duo pump grows its idle slice and runs between calls")
check("newer processes" in rc_layout and "le_prev" in rc_layout,
      "process-name lookup walks newer processes as well")
check("TerminusA13LegacySessionStartForProcess" in a13 and "TerminusA13LegacySessionStartForProcess" in rc,
      "A13 legacy path accepts a named target on the guarded CarPlay route")
check("can't be reached this way on iOS 27" in rc,
      "RemoteCall refuses unsupported non-SpringBoard Terminus targets")
check("TerminusDuoGeneralSessionStartForProcessWithLogger" in selftest
      and "Named target sessions are not available through the helper" in selftest,
      "named sessions fail closed when the helper is attached")
check("TerminusDuoLiveSessionSupported" in selftest,
      "live session capability checks helper and pump support")

# Live mode, keep-alive, and lifecycle.
live_swift = text(SRC / "Access/Terminus/SamaeTerminusLiveMode.swift")
lifecycle = text(SRC / "Access/Terminus/SamaeTerminusLifecycle.swift")
app_model = text(SRC / "App/AppModel.swift")
host_compat = text(SRC / "Access/Terminus/SamaeTerminusHostCompat.m")
info = text(ROOT / "Info.plist")
check("AVAudioSession" in live_swift and "samae_live_silence.wav" in live_swift,
      "Live Tweaks has a silent-audio background keep-alive")
check("<key>UIBackgroundModes</key>" in info and "<string>audio</string>" in info,
      "Info.plist declares background audio")
check("ensureKeepAliveForBackground" in lifecycle and "syncWithNative" in lifecycle
      and "applicationWillTerminate" in live_swift,
      "lifecycle coordinates background, foreground and termination with live mode")
check("SamaeTerminusLiveMode.shared.stop()" in app_model,
      "respring stops Live Tweaks before kernel cleanup")
check("SamaeTerminusLiveTweaksActive()" in host_compat,
      "KRW idle detach is blocked while live mode runs")
check("SamaeTerminusLiveTweaks" in facade and "SamaeTerminusStartLiveTweaks" in facade,
      "facade exposes the live session")
live_tool = text(SRC / "Access/Terminus/UI/SamaeTerminusLiveTweaksTool.swift")
check("Start Live Tweaks" in live_tool
      and "Run downloaded JavaScript tweaks" not in live_tool
      and "Samae Native Runtime" in live_tool,
      "Live Tweaks keeps built-in overlays and points downloaded JS at the native runtime")
check("force-quitting" in live_tool.lower() or "Force-quitting" in live_tool,
      "Live Tweaks UI warns about force-quitting")

# Cylinder engine, resources and UI.
cyl = SRC / "Access/Terminus/Tweaks"
check((cyl / "SamaeTerminusCylinder.m").is_file()
      and (cyl / "SamaeTerminusCylinderRecorder.m").is_file()
      and (cyl / "SamaeTerminusCylinderEffects.h").is_file(),
      "Cylinder engine and recorder are present")
check((cyl / "Cylinder/LICENSE-Cylinder").is_file()
      and (cyl / "Cylinder/LICENSE-Lua").is_file(),
      "Cylinder and Lua license notices are bundled")
lua_count = len(list((cyl / "Cylinder/Lua").iterdir()))
check(lua_count == 52, f"Cylinder vendors the 52 Lua runtime files ({lua_count})")
scripts_json = json.loads(text(cyl / "CylinderScripts.json"))
top = sum(1 for key in scripts_json["scripts"] if len(key.split("/")) == 2)
check(top == 62, f"Cylinder scripts JSON has the 62 playable scripts ({top})")
cyl_m = text(cyl / "SamaeTerminusCylinder.m")
check("SamaeTerminusCylinderApplyInSession" in cyl_m and "SamaeTerminusCylinderStopInSession" in cyl_m,
      "Cylinder exposes one-shot apply and stop")
check("RunCylinderSession" in facade or "RunCylinderSession" in text(SRC / "Access/Terminus/SamaeTerminusTweaks.m"),
      "Cylinder has a session wrapper")
tweak_m = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
check("const BOOL canPump = TerminusDuoLiveSessionSupported();" in tweak_m,
      "Cylinder gates the pump on live-session support")
cyl_tool = text(SRC / "Access/Terminus/UI/SamaeTerminusCylinderTool.swift")
check("SamaeTerminusApplyCylinder" in cyl_tool and "Combine effects" in cyl_tool
      and "Apply Cylinder Effect" in cyl_tool,
      "Cylinder UI supports single and combined effects")

# Sources now use the native source manager and JavaScript runtime.
native_runtime = SRC / "Access/SamaeNative/runtime"
native_sources = text(native_runtime / "Sources.m")
native_script = text(native_runtime / "Script.m")
native_sources_h = text(native_runtime / "Sources.h")
check("NSString *sources_add(" in native_sources_h
      and "void sources_install(" in native_sources_h
      and "sources_available_package" in native_sources_h
      and "void sources_refresh(" in native_sources_h,
      "the native source manager adds, refreshes and installs packages")
check("script_start_all" in native_script and "script_start(" in native_script
      and "rl_hook_generic" in native_script and "rl_hook_orig" in native_script,
      "installed JavaScript uses the native hook bridge")
check((SRC / "Access/Terminus/Tweaks/SamaeTerminusRepoTweaks.m").exists() is False
      and (SRC / "Access/Terminus/UI/SamaeTerminusTweakSourcesTool.swift").exists() is False,
      "the old Samae RepoTweaks source engine is removed")
check((ROOT / "source_template/source.json").is_file()
      and (ROOT / "source_template/tweaks/Hello/package.json").is_file()
      and (ROOT / "source_template/tweaks/Hello/tweak.js").is_file()
      and (ROOT / "source/source.json").is_file()
      and (ROOT / "tools/make_source.py").is_file(),
      "Samae ships source_template, its built-in source and the source builder")
sources_tool = text(SRC / "App/SamaeNativeSourcesTool.swift")
check("SamaeNativeRuntimeCreateSourcesBrowserViewController" in sources_tool
      and "Browsing-only" in sources_tool,
      "the native source screen is a read-only browser of the unified source list")

# Tools are registered.
tools = text(SRC / "App/ToolsView.swift")
springboard_hub = text(SRC / "App/SpringBoardHubView.swift")
for name in ("SamaeTerminusDeviceTweaksTool", "SamaeTerminusLiveTweaksTool",
             "SamaeTerminusCylinderTool"):
    check(name + "()" in springboard_hub, f"SpringBoard hub lists {name}")

# Carrier Alias matching rules, compiled and run on the host.
with tempfile.TemporaryDirectory() as td:
    binary = pathlib.Path(td) / "rules"
    built = subprocess.run(
        ["clang", "-Wall", "-Wextra", "-Werror", str(ROOT / "tests/carrier-alias/test_rules.c"),
         "-o", str(binary)], capture_output=True, text=True)
    check(built.returncode == 0, "Carrier Alias rule test compiles")
    if built.returncode == 0:
        ran = subprocess.run([str(binary)], capture_output=True, text=True)
        check(ran.returncode == 0 and "all tests passed" in ran.stdout,
              "Carrier Alias matching/merge rules pass")

# No legacy project branding in the new feature UI and in-app release notes.
brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
ui_files = [SRC / "Access/Terminus/UI/SamaeTerminusDeviceTweaksTool.swift",
            SRC / "Access/Terminus/UI/SamaeTerminusLiveTweaksTool.swift",
            SRC / "Access/Terminus/UI/SamaeTerminusCylinderTool.swift",
            SRC / "App/SamaeNativeSourcesTool.swift"]
hits = [p.name for p in ui_files if brand.search(text(p))]
check(not hits, "new UI files carry no legacy vendor branding" + (f" ({', '.join(hits)})" if hits else ""))

project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.11"' in project and 'CURRENT_PROJECT_VERSION: "46"' in project,
      "project version is 3.9.11 (46)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.6 (" in changelog, "CHANGELOG has the 3.6 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.6"), None)
check(notes is not None and "Version **3.6 (20)**" in notes["notes"],
      "in-app release history has the 3.6 build")
check(notes is not None and not brand.search(notes["notes"]), "in-app 3.6 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
