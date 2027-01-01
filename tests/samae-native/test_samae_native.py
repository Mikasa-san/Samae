#!/usr/bin/env python3
"""Samae Native Runtime: one Terminus engine, Samae naming and native sources."""
import json
import pathlib
import subprocess
import sys
import tempfile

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


project = text(ROOT / "project.yml")
build_script = text(ROOT / "scripts/build-ipa.sh")
bridge = text(SRC / "Access/CardFace-Bridging-Header.h")
delegate = text(SRC / "App/SamaeAppDelegate.swift")
model = text(SRC / "App/AppModel.swift")
tool = text(SRC / "App/SamaeNativeTool.swift")
sources_tool = text(SRC / "App/SamaeNativeSourcesTool.swift")
tools = text(SRC / "App/ToolsView.swift")
settings = text(SRC / "App/SettingsView.swift")
about = text(SRC / "App/AboutView.swift")
access = text(SRC / "Access/Terminus/SamaeTerminusAccess.swift")
live_tool = text(SRC / "Access/Terminus/UI/SamaeTerminusLiveTweaksTool.swift")
live_mode = text(SRC / "Access/Terminus/SamaeTerminusLiveMode.swift")
tweak_h = text(SRC / "Access/Terminus/SamaeTerminusTweaks.h")
tweak_m = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
doc = text(ROOT / "docs/jinsb-review.md")
notice = text(NATIVE / "NOTICE-JinSB.txt")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
readme = text(ROOT / "README.md")
facade_h = text(NATIVE / "SamaeNativeRuntime.h")
facade_m = text(NATIVE / "SamaeNativeRuntime.m")
kernel = text(RUNTIME / "SamaeNativeKernel.m")
bundle = text(RUNTIME / "SamaeNativeBundle.m")
sources_m = text(RUNTIME / "Sources.m")
sources_h = text(RUNTIME / "Sources.h")
script_m = text(RUNTIME / "Script.m")


# One Terminus engine, one app binary.
check("JinSBNative" not in project
      and "SamaeNative.framework" not in project
      and "JinSBNative: all" not in project,
      "project.yml has no embedded native framework target or dependency")
check("Sources/Access/SamaeNative/runtime/Tweaks" in project
      and "Access/SamaeNative/runtime/Tweaks/**" in project
      and "runtime/Tweaks/Atria/LICENSE" in project,
      "the app compiles the native tweak assembly and bundles Atria's licence")
check("python3 tools/make_source.py source --inline" in build_script
      and "Sources/Access/SamaeNative/runtime/default_source.json" in build_script
      and "JinSBNative" not in build_script
      and "Frameworks/SamaeNative.framework" not in build_script,
      "the IPA build regenerates the bundled source and has no framework-signing step")
check(not (RUNTIME / "terminus").exists()
      and not (RUNTIME / "Cylinder").exists()
      and not (RUNTIME / "Tweaks/Cylinder").exists()
      and not (SRC / "Access/Terminus/Inject.m").exists()
      and not (SRC / "Access/Terminus/Hook.m").exists(),
      "JinSB's duplicate Terminus, native Cylinder/Lua and hook runtime are not in Samae's Terminus tree")
engine_headers = list(SRC.rglob("*.h")) + list(SRC.rglob("*.m")) + list(SRC.rglob("*.c"))
all_engine_text = "\n".join(text(p) for p in engine_headers)
check(all_engine_text.count("@interface KRWContext : NSObject") == 1
      and not list(SRC.rglob("krw_ext.m"))
      and not list(SRC.rglob("krw_ext.h")),
      "there is exactly one KRWContext engine and no JinSB KRW extension fork")
check(not list(SRC.rglob("*.orig")) and not list(SRC.rglob("*.rej")),
      "no patch backup or reject files remain in the sources")

for symbol in ("terminus_warm_kernel_backend()", "terminus_sbx_escape(",
               "krw_kreadbuf", "krw_kwritebuf", "krw_kwrite64_exact",
               "krw_kmax64", "proc_self()", "task_self()",
               "kutils_decode_kernel_ptr", "SamaeTerminusReleaseKernelSession()"):
    check(symbol in kernel, "kernel adapter uses " + symbol)
check("krw_ext.h" not in kernel and "sandbox_token.h" not in kernel
      and "krw_init(" not in kernel and "krw_deinit(" not in kernel,
      "kernel adapter no longer opens its own Terminus session")
hook_m = text(RUNTIME / "Hook.m")
inject_m = text(RUNTIME / "Inject.m")
pump_m = text(RUNTIME / "Pump.m")
check('#define SAMAENATIVE_RUNTIME_VERSION @"2.3.2"' in text(RUNTIME / "SamaeNativeBundle.h")
      and "DM_HELD" in hook_m and "gate_returns();" in hook_m
      and "char cname[64], sel[768], types[224]" in hook_m
      and "g_lost" in hook_m and "SpringBoard ran on by itself during a call" in hook_m
      and "RL_APP_ENGINE" in hook_m and "RL_EP" in hook_m
      and "rl_hook_filter(" in hook_m and "rl_filter_set(" in hook_m,
      "JinSB 2.0's held-exception hook fix, app-engine mode and filters are ported")
check("OPT_IDLE" in inject_m and "swapDepth" in inject_m
      and "slice_ok()" in inject_m and "g_ncand < 3" in inject_m
      and "usleep(3000)" in inject_m and "the lock was held for" in inject_m
      and "inj_state_flags(" in inject_m and "inj_target_alive(" in inject_m
      and "if (now - t0 > 1000000000ull)" in pump_m,
      "JinSB 2.0's shorter injection lock, CPU-time fix, slice check and app pump liveness are ported")
for name in ("AppInject.h", "AppInject.m", "AppsUI.m"):
    check((RUNTIME / name).is_file(), "JinSB 2.0 app-target runtime file exists: " + name)
app_engine = RUNTIME / "AppEngine"
check((app_engine / "AppEngine1.h").is_file()
      and (app_engine / "AE1_Inject.m").is_file()
      and (app_engine / "AppEngine2.h").is_file()
      and (app_engine / "AE2_Hook.m").is_file()
      and (app_engine / "AppEngine3.h").is_file()
      and (app_engine / "AE3_Script.m").is_file(),
      "three isolated copies of the native engine are compiled for app targets")
check('extern int ae##n##_inject_bootstrap' in text(RUNTIME / "AppInject.m")
      and "rl_app_icon" in text(RUNTIME / "Bridge.m")
      and "inject_app_channel" in text(RUNTIME / "Inject.m")
      and "if (now - t0 > 1000000000ull)" in pump_m,
      "app targets use their own engine state, channel and liveness checks")
check("samaeNativeResourceBundle()" in sources_m
      and "samaeNativeResourceBundle()" in text(RUNTIME / "Respring.m")
      and "samaeNativeOwnHeader()" in text(RUNTIME / "TweakRT.m")
      and "samaeNativeOwnHeader()" in text(RUNTIME / "Bridge.m")
      and "samaeNativeOwnHeader()" in text(RUNTIME / "Inject.m"),
      "runtime sections and resources come from the Samae app image/bundle")
check(text(RUNTIME / "ViewController.m").find("JinSB") == -1
      and "samae_native_log.txt" in text(RUNTIME / "ViewController.m")
      and 'self.title = @"Samae Native";' in text(RUNTIME / "ViewController.m"),
      "runtime log/title use Samae naming")

# Runtime files and facade.
for name in ("SamaeNativeRuntime.h", "SamaeNativeRuntime.m",
             "runtime/SamaeNativeKernel.h", "runtime/SamaeNativeKernel.m",
             "runtime/SamaeNativeBundle.h", "runtime/SamaeNativeBundle.m",
             "runtime/Sources.m", "runtime/Script.m", "runtime/SourcesUI.m",
             "runtime/default_source.json", "NOTICE-JinSB.txt"):
    check((NATIVE / name).is_file(), "native runtime file exists: " + name)
check(not (NATIVE / "SamaeJinSBNative.h").exists()
      and not (NATIVE / "SamaeJinSBNative.m").exists()
      and not (NATIVE / "runtime/JinSBFramework.h").exists()
      and not (NATIVE / "runtime/JinSBFramework.m").exists(),
      "old JinSB file names are removed")
for symbol in ("SamaeNativeRuntimeCreateViewController",
               "SamaeNativeRuntimeCreateSourcesBrowserViewController",
               "SamaeNativeRuntimeReady", "SamaeNativeRuntimePrepare",
               "SamaeNativeRuntimeApplicationWillTerminate"):
    check(symbol + "(" in facade_h and symbol in facade_m,
          "facade exports " + symbol)
check("SamaeNativeRuntimeRuntimeReady" not in facade_h
      and "SamaeNativeRuntimeRuntimeReady" not in facade_m,
      "the ready function has no doubled Runtime name")
check("UIAction actionWithTitle" in facade_m
      and "sources.navigationItem.leftBarButtonItem" in facade_m,
      "the standalone source screen has a working Close button")
check("g_rl_ready" in facade_m and "rl_hooks_remove_all()" in facade_m
      and "SamaeJinSBNativeInstallTerminationWatch" not in facade_m
      and "SamaeTerminusKernelSessionActive()" in facade_m
      and "SamaeTerminusReleaseKernelSession()" in facade_m,
      "termination removes hooks and releases any open Terminus session")
check("SamaeNativeRuntimeCreateViewController" in tool
      and "SamaeNativeRuntimeCreateSourcesBrowserViewController" in sources_tool,
      "the Swift tools call the renamed facade")
check("#import \"SamaeNative/SamaeNativeRuntime.h\"" in bridge,
      "Swift sees the renamed facade through the bridging header")
check("SamaeNativeRuntimeApplicationWillTerminate()" in delegate
      and delegate.index("SamaeNativeRuntimeApplicationWillTerminate()")
      < delegate.index("SamaeTerminusLifecycle.shared.applicationWillTerminate()"),
      "app termination removes native hooks before Samae's own cleanup")

# Mutual exclusion and UI.
check("private static var nativeHookMode = false" in access
      and "return active && !nativeHookMode" in access
      and "return !nativeHookMode && !hasFailed" in access
      and "if nativeHookMode" in access,
      "Samae Terminus access is blocked while native mode owns the run")
check("SamaeTerminusAccess.setNativeHookMode(true)" in model
      and "SamaeTerminusLiveMode.shared.stop()" in model
      and "SamaeTerminusReleaseKernelSession()" in model
      and "!isSamaeNativeMode && SamaeTerminusAccess.shouldUseTerminus" in model
      and "guard isSamaeNativeMode, !SamaeNativeRuntimeReady() else { return }" in model
      and "SamaeTerminusAccess.setNativeHookMode(false)" in model,
      "starting native mode releases Terminus and closing before injection restores it")
check('title: L("Samae Native Runtime")' in tools
      and "AnyView(SamaeNativeTool())" in tools
      and "JinSB Native Runtime" not in tools,
      "Tools lists Samae Native Runtime")
check("JinSB Native" not in tool
      and "Native runtime and tweaks from JinSB by 34306" in tool
      and "Cylinder" not in tool
      and "Start Native Hook Runtime" in tool
      and "Start Samae Native mode?" in tool
      and "can freeze or restart SpringBoard" in tool
      and "arm64e" in tool and "iOS 27.0–27.2.1" in tool,
      "the native screen is Samae-branded and warns about risk and requirements")
check("await model.enterSamaeNativeMode()" in tool
      and "model.leaveSamaeNativeModeIfIdle()" in tool,
      "the UI releases Terminus before presenting the runtime")
check("if !model.isSamaeNativeMode && SamaeTerminusAccess.isSupported" in settings
      and ".disabled(model.isSamaeNativeMode)" in settings
      and "Samae Native mode owns this run" in settings,
      "Settings hides Run Terminus and explains the native route")

# Tweak Sources migrated to the native source manager.
check(not (SRC / "Access/Terminus/Tweaks/SamaeTerminusRepoTweaks.m").exists()
      and not (SRC / "Access/Terminus/Tweaks/SamaeTerminusRepoTweaks.h").exists()
      and not (SRC / "Access/Terminus/UI/SamaeTerminusTweakSourcesTool.swift").exists()
      and not (SRC / "Access/Terminus/UI/SamaeTerminusTweakSourcesModel.swift").exists(),
      "the old Samae RepoTweaks source engine and UI are removed")
check("sources_add(" in sources_h and "sources_install(" in sources_h
      and "sources_available_package" in sources_h and "sources_refresh(" in sources_h
      and "sources_add(" in sources_m and "sources_install(" in sources_m,
      "the native source manager adds, refreshes and installs packages")
check("script_start_all" in script_m and "script_start(" in script_m
      and "rl_hook_generic" in script_m and "rl_hook_orig" in script_m,
      "installed JavaScript runs through the native hook bridge")
check("SamaeNativeRuntimeCreateSourcesBrowserViewController" in sources_tool
      and "Browsing-only" in sources_tool,
      "the native source screen is a read-only browser of the unified source list")
check("Run downloaded JavaScript tweaks" not in live_tool
      and "Run downloaded JavaScript tweaks" not in model
      and "Samae Native Runtime" in live_tool,
      "Live Tweaks no longer runs the old downloaded-JavaScript engine")
check("repoTweaks" not in tweak_h and "repoTweaks" not in tweak_m
      and "samaeTerminusRepo" not in tweak_m
      and "SamaeTerminusRepo" not in tweak_h
      and "repoTweaks" not in live_mode,
      "the old RepoTweaks hooks were removed from the Terminus C/Swift API")
for gone in ("SamaeTerminusRepoAddSource", "SamaeTerminusRepoRefreshSource",
             "SamaeTerminusRepoInstallTweak", "SamaeTerminusRepoInstalledCount"):
    check(gone not in tweak_h and gone not in tweak_m,
          "removed source API symbol is gone: " + gone)

# Built-in source, template and builder.
builtin = json.loads(text(RUNTIME / "default_source.json"))
check(builtin["name"] == "Samae"
      and "JinSB" in builtin["description"]
      and builtin["packages"]
      and all(pkg["id"].startswith("com.hitori.samae.") for pkg in builtin["packages"])
      and all("JinSB" in pkg.get("author", "") for pkg in builtin["packages"]
              if pkg["id"] != "com.hitori.samae.cameraclick"),
      "the bundled source uses Samae names and IDs while crediting JinSB")
check('kDefaultSourceURL = @"samae://default"' in sources_m
      and '@"name": @"Samae"' in sources_m
      and "not a Samae source" in sources_m,
      "the source engine's built-in source URL and name are Samae's")
check("migrate_old_default_source" in sources_m
      and "com.34306." in sources_m and "com.hitori.samae." in sources_m
      and 'cache_path(@"jinsb://default")' in sources_m,
      "the bundled JavaScript packages migrate from the old JinSB ids to Samae ids")
check('![url.scheme isEqualToString:@"https"]' in sources_m
      and '![u.scheme isEqualToString:@"https"]' in sources_m
      and "Sources must use HTTPS." in sources_m,
      "user-added sources require HTTPS")
check((ROOT / "source/source.json").is_file()
      and (ROOT / "source/tweaks/ClearDock/package.json").is_file()
      and (ROOT / "source/tweaks/LabelFade/package.json").is_file()
      and (ROOT / "source/tweaks/NoPageDots/package.json").is_file()
      and (ROOT / "source_template/source.json").is_file()
      and (ROOT / "source_template/tweaks/Hello/package.json").is_file()
      and (ROOT / "source_template/tweaks/Hello/tweak.js").is_file()
      and (ROOT / "tools/make_source.py").is_file(),
      "Samae ships its built-in source folder, source_template and source builder")
check("A source for Samae" in text(ROOT / "source_template/README.md")
      and "JinSB" in text(ROOT / "source_template/README.md")
      and "Adapted from JinSB" in text(ROOT / "tools/make_source.py"),
      "the source template and builder keep the JinSB credit")
with tempfile.TemporaryDirectory() as td:
    inline = pathlib.Path(td) / "source.json"
    made = subprocess.run([sys.executable, str(ROOT / "tools/make_source.py"),
                           str(ROOT / "source"), "--inline", str(inline)],
                          capture_output=True, text=True)
    check(made.returncode == 0
          and inline.read_bytes() == (RUNTIME / "default_source.json").read_bytes(),
          "the bundled source JSON is generated from source/ by tools/make_source.py")
    template_out = pathlib.Path(td) / "template.json"
    made_template = subprocess.run([sys.executable, str(ROOT / "tools/make_source.py"),
                                    str(ROOT / "source_template"), "--inline", str(template_out)],
                                   capture_output=True, text=True)
    check(made_template.returncode == 0,
          "source_template builds with the Samae source tool")

# Attribution.
check("Runtime version: 2.3.2" in notice
      and "d3cc88e297a71fb51b4ffc5b0598dc52fc951335" in notice
      and "e5b08a5b7e52368f196d3ebe6562ae5fcfd608a0" in notice
      and "Prior baseline: tag 2.0 (83559cc" in notice
      and "Samae's single, newer Terminus engine" in notice
      and "Not copied from JinSB" in notice
      and "not a claim that those parts are GPL" in notice
      and "Atria: GPL-3.0" in notice
      and "Facebook Plus Lite" in notice
      and "SamaeNativeRuntime" in notice,
      "the JinSB notice records the 2.3.2 single-engine integration and permission")
check("JinSB native runtime, source format and tweaks" in notices
      and "Sources/Access/SamaeNative" in notices
      and "not copied" in notices
      and "Atria is **GPL-3.0**" in notices,
      "third-party notices credit the native runtime and source format")
check("34306 — jinsb" in readme and "source_template" in readme
      and "JinSB native runtime, source format & tweaks" in about,
      "README and in-app credits include the native runtime and sources")
check("No second Terminus" in doc and "SamaeNativeKernel" in doc
      and "source_template" in doc and "not device-validated" in doc.lower()
      and "JinSB 1.0.14" in doc,
      "the integration audit documents the single-engine native runtime and sources")

# Release metadata.
changelog = json.loads(text(SRC / "Resources/changelog.json"))
release_393 = next(v for v in changelog["versions"] if v["version"] == "3.9.3")
check(release_393["version"] == "3.9.3"
      and "RealActionButton" in json.dumps(release_393, ensure_ascii=False)
      and "ClipLog" in json.dumps(release_393, ensure_ascii=False)
      and "Themes" in json.dumps(release_393, ensure_ascii=False)
      and "27.0.1" in json.dumps(release_393, ensure_ascii=False)
      and "model" in json.dumps(release_393, ensure_ascii=False).lower()
      and release_393["items"],
      "in-app release notes list 3.9.3's JinSB 2.1.2 tweaks and runtime fixes")
check("# Samae 3.9.3" in release_393["notes"] and "3.9.3 (38)" in release_393["notes"],
      "3.9.3 notes carry the build number")
prior = next(v for v in changelog["versions"] if v["version"] == "3.9.2")
check("com.apple.Preferences" in json.dumps(prior, ensure_ascii=False)
      and "Assets.car" in json.dumps(prior, ensure_ascii=False)
      and "batch" in json.dumps(prior, ensure_ascii=False).lower(),
      "3.9.2 still lists its Settings and batch fixes")
prior = next(v for v in changelog["versions"] if v["version"] == "3.9.1")
check("Real App Icon" in json.dumps(prior, ensure_ascii=False)
      and "3 App Bypass" in json.dumps(prior, ensure_ascii=False),
      "3.9.1 still lists its row-identity fix")
prior = next(v for v in changelog["versions"] if v["version"] == "3.9.0")
check("JinSB 2.0" in json.dumps(prior, ensure_ascii=False)
      and "Apps" in json.dumps(prior, ensure_ascii=False)
      and "Facebook Plus Lite" in json.dumps(prior, ensure_ascii=False)
      and "27.0–27.2.1" in json.dumps(prior, ensure_ascii=False),
      "3.9.0 still lists its JinSB 2.0 app tweaks and UI gate")
prior = next(v for v in changelog["versions"] if v["version"] == "3.8.9")
check("Cylinder-Reborn" in json.dumps(prior, ensure_ascii=False)
      and "MTLumaDodgePillSettings" in json.dumps(prior, ensure_ascii=False),
      "3.8.9 still lists its Cyanide-terminus fixes")
prior = next(v for v in changelog["versions"] if v["version"] == "3.8.8")
check("JinSB 1.0.14" in json.dumps(prior, ensure_ascii=False)
      and "Samae Native Runtime" in json.dumps(prior, ensure_ascii=False),
      "3.8.8 still lists its JinSB 1.0.14 runtime fix")
check("## 3.9.8" in text(ROOT / "CHANGELOG.md")
      and "source-3.9.8-blue" in readme
      and "What’s new in 3.9.8" in readme
      and 'MARKETING_VERSION: "3.9.8"' in project
      and 'CURRENT_PROJECT_VERSION: "43"' in project,
      "source version is 3.9.8 (43)")

raise SystemExit(0 if ok else 1)
