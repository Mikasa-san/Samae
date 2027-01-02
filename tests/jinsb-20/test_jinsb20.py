#!/usr/bin/env python3
"""Samae 3.9.0: JinSB 2.0 app-target runtime, safety fixes and Terminus UI gate."""
import json
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
NATIVE = SRC / "Access/SamaeNative"
RUNTIME = NATIVE / "runtime"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# ---------------------------------------------------------------------------
# JinSB 2.0 runtime
# ---------------------------------------------------------------------------
check('#define SAMAENATIVE_RUNTIME_VERSION @"2.6.0"' in text(RUNTIME / "SamaeNativeBundle.h"),
      "the native runtime identifies as JinSB 2.6.0")
hook = text(RUNTIME / "Hook.m")
inject = text(RUNTIME / "Inject.m")
pump = text(RUNTIME / "Pump.m")
script = text(RUNTIME / "Script.m")
controller = text(RUNTIME / "ViewController.m")
check("RL_APP_ENGINE" in hook and "RL_EP" in hook
      and "rl_hook_filter(" in hook and "static int filter_step(" in hook
      and "main_stack();" in hook and "foreign()" in hook,
      "hooks support isolated app engines, filters and foreign-thread calls")
check("OPT_IDLE" in inject and "swapDepth" in inject and "slice_ok()" in inject
      and "inj_state_flags(" in inject and "inject_app_channel(" in inject
      and "inject_set_target(" in inject and "inj_target_alive(" in inject
      and "g_ncand < 3" in inject,
      "injection holds the lock safely, checks the slice and supports app targets")
check("if (now - t0 > 1000000000ull)" in pump and "inj_target_alive()" in pump,
      "the app pump waits for a sleeping app and exits when it ends")
check("function always(" in script and "function filter(" in script
      and "__always" in script and "__filter" in script and "for_this_target(" in script
      and "inj_target_bundle()" in script,
      "scripts provide always/filter and run only in their package's target")
check("LOG_MAX 4000000" in controller and "samae_native_log_old.txt" in controller
      and "gLog.length > 1500000" in controller and "samae_native_log.txt" in controller,
      "the native log rotates at 4 MB and the in-memory log is capped")

appinject = text(RUNTIME / "AppInject.m")
appsui = text(RUNTIME / "AppsUI.m")
check("SamaeNativeKernel.h" in appinject and '"Kernel.h"' not in appinject
      and "This run of Samae" in appinject,
      "app injection uses Samae's single kernel adapter and Samae naming")
check("samae.icons" in appsui and "Keep Samae open in the background." in appsui
      and "jinsb" not in appsui and "jinsb" not in appinject,
      "the Apps tab uses Samae naming")
runtime = text(NATIVE / "SamaeNativeRuntime.m")
check('AppInject.h' in runtime and "AppsViewController" in runtime
      and "tabs.viewControllers = @[log, tweaks, apps, sources]" in runtime,
      "the native runtime exposes Log, Tweaks, Apps and Sources")

engine = RUNTIME / "AppEngine"
check((engine / "AppEngine1.h").is_file() and (engine / "AE1_Inject.m").is_file()
      and (engine / "AppEngine2.h").is_file() and (engine / "AE2_Hook.m").is_file()
      and (engine / "AppEngine3.h").is_file() and (engine / "AE3_Script.m").is_file()
      and len(list(engine.glob("AE?_*.m"))) == 18,
      "three isolated app engines are generated from the six runtime sources")
header = text(engine / "AppEngine1.h")
check("#define RL_APP_ENGINE 1" in header and '#define RL_EP "ae1_"' in header
      and "#define rl_start ae1_rl_start" in header
      and "#define inject_set_target ae1_inject_set_target" in header
      and "#define rl_hook_filter ae1_rl_hook_filter" in header,
      "app-engine symbols are prefixed and isolated")
check("AppEngine1.h" in text(engine / "AE1_Inject.m")
      and '#include "../Inject.m"' in text(engine / "AE1_Inject.m"),
      "an app engine compiles the same runtime source under its prefix")
check("python3 tools/make_app_engine.py" in text(ROOT / "scripts/build-ipa.sh")
      and (ROOT / "tools/make_app_engine.py").is_file(),
      "the build regenerates the app engines before compiling")

# ---------------------------------------------------------------------------
# Built-in app tweaks and source format
# ---------------------------------------------------------------------------
apps = {
    "FacebookPlusLite": ("com.hitori.samae.fbpluslite", "com.facebook.Facebook"),
    "YouTubeLite": ("com.hitori.samae.youtubelite", "com.google.ios.youtube"),
    "XLite": ("com.hitori.samae.xlite", "com.atebits.Tweetie2"),
    "TikTokLite": ("com.hitori.samae.tiktoklite", "com.ss.iphone.ugc.Ame"),
}
for folder, (identifier, bundle) in apps.items():
    d = ROOT / "source/tweaks" / folder
    package_path = d / "package.json"
    if not package_path.is_file() or not (d / "tweak.js").is_file():
        check(False, f"{folder} has package.json and tweak.js")
        continue
    package = json.loads(text(package_path))
    check(package.get("id") == identifier and package.get("app") == bundle
          and "JinSB" in package.get("author", ""),
          f"{folder} is an app-target package with a Samae id and JinSB credit")

builtin = json.loads(text(RUNTIME / "default_source.json"))
by_id = {p["id"]: p for p in builtin["packages"]}
check(len(builtin["packages"]) == 8
      and all(identifier in by_id for identifier, _ in apps.values())
      and all(by_id[identifier].get("app") == bundle
              for identifier, bundle in apps.values()),
      "the bundled source carries all four app tweaks, with their app bundle ids")
facebook = by_id["com.hitori.samae.fbpluslite"]["script"]
check("always(" in facebook and "filter(" in facebook and "hook(" in facebook,
      "Facebook Plus Lite exercises always(), filter() and hook()")
check("'app'" in text(ROOT / "tools/make_source.py")
      and "is the bundle identifier of the app the tweak runs in" in text(ROOT / "tools/make_source.py"),
      "make_source.py validates and carries the app field")
template = text(ROOT / "source_template/README.md")
check("## A tweak for an app" in template and "always(" in template and "filter(" in template,
      "source_template documents app tweaks and the new script API")
sources = text(RUNTIME / "Sources.m")
check("ready_made" in sources and "tweak_script_set_active" in sources
      and "com.hitori.samae." in sources,
      "app packages are installed from the Samae default source on first use")
check('!p[@"app"]' in text(RUNTIME / "PrefsUI.m"),
      "the SpringBoard tweak list excludes app-only packages")

# ---------------------------------------------------------------------------
# Terminus and native-runtime UI hard gate
# ---------------------------------------------------------------------------
tools = text(SRC / "App/ToolsView.swift")
supported = tools.find("if SamaeTerminusAccess.isSupported {")
native_group = tools.find('let nativeGroup = ToolGroup(title: "Native Tweaks"')
terminus_user = tools.find("if model.isTerminusUser {")
first_terminus_tool = tools.find("SpringBoardHubView()")
check(supported != -1 and native_group != -1
      and tools.count('ToolGroup(title: "Native Tweaks"') == 1
      and supported < native_group,
      "Samae Native Runtime is only built inside the iOS 27.0–27.2.1 gate")
check(tools.count("SamaeNativeTool()") == 1
      and "SamaeNativeSourcesTool()" not in tools
      and tools.find("SamaeNativeTool()") > supported
      and tools.find("SamaeNativeTool()") > supported,
      "the native runtime is gated and source management moved to Settings > Sources")
springboard_hub = text(SRC / "App/SpringBoardHubView.swift")
check(terminus_user != -1 and first_terminus_tool > terminus_user
      and "SpringBoardHubView()" in tools
      and "SamaeTerminusSpringBoardTweakTool(kind: .fiveAppDock)" in springboard_hub
      and "SamaeTerminusSpringBoardTweakTool(kind: .hideLabels)" in springboard_hub,
      "every Terminus tool group remains gated on active Terminus access")
access = text(SRC / "Access/Terminus/SamaeTerminusAccess.swift")
check("static var isSupported: Bool {" in access
      and "#if SAMAESP_JAILBREAK" in access
      and "return terminus_os_supported()" in access
      and "guard isSupported else { return false }" in access,
      "the Terminus route and file access share the strict support predicate")
gate = text(SRC / "Access/Terminus/Kernel/os_version_gate.h")
check("part[0] != 27 || part[1] > 2" in gate and "part[2] > 1" in gate
      and 'strncmp(build, "24A", 3) == 0 || strncmp(build, "24B", 3) == 0' in gate,
      "the hard C gate admits only iOS 27.0 through 27.2.1")
check("terminus_os_supported" in text(SRC / "Access/Terminus/SamaeTerminusBridge.m")
      and "terminus_backend_target_supported()" in text(SRC / "Access/Terminus/SamaeTerminusBridge.m"),
      "the UI predicate follows the Terminus target gate")
icon = text(SRC / "Core/IconThemeStore.swift")
check("guard terminusRealIconOptionAvailable else { return false }" in icon
      and "SamaeTerminusAccess.shouldUseTerminus && !Hotd0g.canUseWebClipsDirectly" in icon,
      "Terminus real-icon mode is hidden outside the supported range")

# ---------------------------------------------------------------------------
# Release metadata and documentation
# ---------------------------------------------------------------------------
readme = text(ROOT / "README.md")
changelog = text(ROOT / "CHANGELOG.md")
check("JinSB 2.0" in readme and "27.0–27.2.1" in readme
      and "Facebook Plus Lite" in readme,
      "README describes the JinSB 2.0 update and the UI gate")
check("## 3.9.0" in changelog and "JinSB 2.0" in changelog
      and "27.0–27.2.1" in changelog and "Facebook Plus Lite" in changelog,
      "CHANGELOG has the 3.9.0 JinSB 2.0 and gating entry")
notice = text(NATIVE / "NOTICE-JinSB.txt")
check("Runtime version: 2.6.0" in notice
      and "d3cc88e297a71fb51b4ffc5b0598dc52fc951335" in notice
      and "Prior baseline: tag 2.0 (83559cc1d66def7ddd465d0cb57798d9bd9bd337)" in notice
      and "AppEngine" in notice and "Facebook Plus Lite" in notice,
      "the JinSB notice records the prior baselines and the 2.6.0 runtime")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
check(("version **2.3.2**" in notices or "version **2.6.0**" in notices) and "Facebook Plus" in notices
      and "NeoFreeBird" in notices and "YouTube-X" in notices,
      "third-party notices credit JinSB and the app tweak upstreams")
doc = text(ROOT / "docs/jinsb-review.md")
check("JinSB 2.0 app targets and injector safety" in doc
      and "RL_APP_ENGINE" in doc and "TH_OPT_IDLE" in doc,
      "the integration audit documents the 2.0 app engine and safety changes")

raise SystemExit(0 if ok else 1)
