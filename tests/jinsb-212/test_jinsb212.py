#!/usr/bin/env python3
"""Samae 3.9.3: JinSB 2.0.1-2.1.2 runtime, tweaks and ANE model cleanup."""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
NATIVE = SRC / "Access/SamaeNative"
RUNTIME = NATIVE / "runtime"
TWEAKS = RUNTIME / "Tweaks"
KRW = SRC / "Access/Terminus/Engine/Sources/KRW"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# ---------------------------------------------------------------------------
# Runtime: shared-cache relocation, injection lock and liveness
# ---------------------------------------------------------------------------
check('SAMAENATIVE_RUNTIME_VERSION @"2.6.0"' in text(RUNTIME / "SamaeNativeBundle.h"),
      "the native runtime identifies as JinSB 2.6.0")
bridge = text(RUNTIME / "Bridge.m")
pump = text(RUNTIME / "Pump.m")
hook = text(RUNTIME / "Hook.m")
inject = text(RUNTIME / "Inject.m")
check("inj_there((uint64_t)(void *)s)" in bridge
      and "inj_here(rs)" in bridge
      and "inj_here(r)" in bridge
      and "grantWithResistance" in bridge and "grantWithBand" in bridge
      and "all[512]" in bridge,
      "bridge relocates shared-cache pointers and asks for stronger background protection")
check("int64_t inj_delta" in pump
      and "uint64_t inj_there(uint64_t own)" in pump
      and "uint64_t inj_here(uint64_t theirs)" in pump
      and "uint64_t pump_own(const char *name)" in pump
      and "os_sync_wake_by_address_all" in pump
      and "os_sync_wait_on_address_with_timeout" in pump
      and "g_nowake" in pump
      and "pump_fn(\"os_sync_wake_by_address_all\")" in pump,
      "the pump translates shared-cache addresses and sleeps until woken")
check("pump_own(\"getpid\")" in hook and "inj_there((uint64_t)(p + i)" in hook
      and "all[512]" in bridge,
      "hook trampolines and block objects use the target's shared-cache addresses")
check("__ulock_wake" in inject
      and "mov x16, #515" in inject
      and "0x39e8" in inject
      and "double g_inj_latest" in inject
      and "_dyld_get_shared_cache_range" in inject
      and "system libraries of the target" in inject
      and "_dyld_get_image_header(0)" in inject
      and "LiveContainer or similar" in inject,
      "the signer sleeps on an ulock, the 27.0.1 lock depth is tried first, and target shared cache/base is checked")
check("spins left" in inject and "0x10000" in inject
      and "swapDepth" in inject
      and "g_inj_latest" in inject and "open Samae and tap Inject" in inject,
      "the shorter lock hold, remembered depth and background-start deadline are present")
check("inj_there((uint64_t)&mach_task_self_)" in inject
      and "inj_here(g_cur.st.pc" in inject
      and "inj_there((uint64_t)&bootstrap_port)" in inject,
      "injection translates task/bootstrap addresses and reads the target's exception pc safely")

# ---------------------------------------------------------------------------
# Battery: pump wake-up and display-aware timers
# ---------------------------------------------------------------------------
script = text(RUNTIME / "Script.m")
tweakrt = text(RUNTIME / "TweakRT.m")
check("samae_resting" in script and "#ifndef RL_APP_ENGINE" in script,
      "JavaScript periodic timers rest while the display is off")
check("samae_resting" in tweakrt and "samae_timer_handler" in tweakrt
      and "com.apple.iokit.hid.displayStatus" in tweakrt
      and "g_display_off" in tweakrt,
      "the shared timer handler parks tweak timers while the display is off")
compiled = list(TWEAKS.glob("*/*_Tweak.s"))
joined = "\n".join(text(p) for p in compiled)
check("_samae_timer_handler" in joined and "_jinsb_timer_handler" not in joined
      and "dispatch_source_set_event_handler" not in joined,
      "compiled tweaks use Samae's display-aware event handler")
for name in ("2nd/2nd_Tweak.s", "Dock5/Dock5_Tweak.s", "DuoMirror/DuoMirror_Tweak.s",
             "MilkyWay/MilkyWay_MWSceneHelper.s", "MilkyWay/MilkyWay_Tweak.s",
             "NetHUD/NetHUD_Tweak.s"):
    check("_samae_timer_handler" in text(TWEAKS / name), f"{name} uses the Samae timer handler")
check("_jinsb" not in joined
      and all('CydiaSubstrate' not in text(p) for p in compiled),
      "compiled tweaks carry no upstream handler symbol or substrate linker option")

# ---------------------------------------------------------------------------
# Model copies and the early 27.0 beta transport
# ---------------------------------------------------------------------------
transport = text(KRW / "transport.m")
transport_h = text(KRW / "transport.h")
ane_write = text(KRW / "krw_ane_write.m")
check("KRWIsUnkeyedPostStoreReject" in transport
      and '(0x10004)' in transport
      and "KRWIsUnkeyedPostStoreReject" in transport_h
      and "KRWIsUnkeyedPostStoreReject(result.loadError)" in ane_write,
      "the early 27.0 beta post-store reject is accepted in the transport and self-test")
check("KRWExtPurgeLoadedModels" in transport and "KRWExtPurgeLoadedModels" in transport_h
      and "static void KRWRememberModel" in transport
      and "purgeCompiledModel:" in transport
      and "KRWRememberModel(_client, compileModel)" in transport
      and "KRWRememberModel(_client, model)" in transport
      and transport.count("KRWIsUnkeyedPostStoreReject(loadError)") >= 2,
      "models with an ANE statistics mask are remembered and purged after the session")
kernel = text(RUNTIME / "SamaeNativeKernel.m")
check("KRWExtPurgeLoadedModels" in kernel and "purge_models();" in kernel
      and "samae.native.purge" in kernel and "model copies of the session removed" in kernel,
      "Samae's kernel adapter purges session model copies after closing its engine session")
controller = text(RUNTIME / "ViewController.m")
check("clean_old_models" in controller and "com.apple.aned.danglingModelsGC" in controller
      and "@selector(clean)" in controller and "after %d min: %.2f GB free" in controller
      and "copies younger than a day are kept" in controller,
      "the Log tab can ask iOS to clean old ANE copies and reports free space")
cmd = text(RUNTIME / "Cmd.m")
check("clean_old_models" in cmd and "static void finger" in cmd
      and "IOHIDEventSystemClientDispatchEvent" in cmd
      and '"swipe"' in cmd and '"tap"' in cmd and '"panel"' in cmd
      and '"promise"' in cmd and '"wait"' in cmd,
      "the development command channel includes the 2.0.3-2.1.2 touch, cleanup and pasteboard tests")

# ---------------------------------------------------------------------------
# Compiled tweaks and their settings
# ---------------------------------------------------------------------------
for folder, name in (("ClipLog", "ClipLog"), ("RealActionButton", "RealActionButton"), ("Themes", "Themes")):
    path = TWEAKS / folder / f"{name}_Tweak.s"
    content = text(path) if path.exists() else ""
    check(path.is_file() and "l_rl_tweak_name:" in content
          and f'.asciz\t"{name}"' in content
          and "CydiaSubstrate" not in content,
          f"{name} compiled tweak is present with its ctor name")
prefs = text(RUNTIME / "Prefs.m")
check("static NSArray<NSString *> *theme_options" in prefs
      and "DocumentsDirectory" not in prefs  # the folder is built through NSSearchPath, not a stray literal
      and '"Themes"' in prefs and '@"IconBundles"' in prefs
      and "On My iPhone > Samae > Themes" in prefs,
      "Themes discovers folders under Samae's Documents/Themes")
check('@"Atria": @[' in prefs and '@"RealActionButton": @[' in prefs
      and '@"ClipLog": @[' in prefs and '@"Themes": @[' in prefs
      and 'SW(@"showWelcome"' in prefs and 'SW(@"showWeatherIcon"' in prefs
      and 'SW(@"hideLabelsFolders"' in prefs and 'SW(@"hideLabelsAppLibrary"' in prefs
      and 'CH(@"open"' in prefs and 'SL(@"items"' in prefs,
      "Atria, RealActionButton, ClipLog and Themes have Tweaks-tab schemas")
check("Cylinder" not in prefs, "Samae keeps JinSB's duplicate native Cylinder out of the runtime")
atria = text(TWEAKS / "Atria/Atria_ARITweakManager.s")
applib = text(TWEAKS / "Atria/Atria_AppLibrary.s")
check("hideLabelsFolders" in atria and "hideLabelsAppLibrary" in atria
      and "showWelcome" in atria and "showWeatherIcon" in atria
      and "bl\t_rl_pref" in atria,
      "Atria's compiled manager reads its label and welcome switches from rl_pref")
check("listLayoutProvider" in applib and "fixedLayoutForAppLibrary" in applib,
      "Atria's compiled App Library hook can fall back to the stock layout provider")
check("Theme options" in text(ROOT / "README.md") or "Themes" in text(ROOT / "README.md"),
      "README documents the new tweaks")
# ClipLog's later 2.1 commits: pasteboard work must not sit on SpringBoard's main thread.
clip = text(TWEAKS / "ClipLog/ClipLog_Tweak.s")
check("CLPanel" in clip and "UIPasteboard" in clip
      and "NSOperationQueue" in clip and "NSInvocationOperation" in clip
      and "com.apple.pasteboard.notify.changed" in clip,
      "ClipLog reads pasteboard promises through an operation queue instead of SpringBoard's main thread")
# NetHUD's final-colour fix and 2nd's large clock text are compiled into the tweak files.
nethud = text(TWEAKS / "NetHUD/NetHUD_Tweak.s")
second = text(TWEAKS / "2nd/2nd_Tweak.s")
check("applyStyleAttributes" in second and "\\n" in second and "STUIStatusBarStringView" in second,
      "2nd's compiled clock hook retains its two-line text guard")
check("textColor" in nethud and "dispatch_after" in nethud,
      "NetHUD's compiled one-line hook defers the last colour update")

# ---------------------------------------------------------------------------
# App controls and the deliberate app-shell exceptions
# ---------------------------------------------------------------------------
check("SamaeRuntimeSettingsViewController" in controller
      and "Inject when runtime opens" in controller
      and "Return to Home Screen" in controller
      and "UIApplication.sharedApplication.idleTimerDisabled = g_rl_ready && !g_rl_keepalive" in controller,
      "the runtime Settings screen has the adapted injection and Home Screen options")
check("inject_in_background" not in controller and "JinSB" not in controller
      and "jinsb" not in controller,
      "the standalone background Shortcut and upstream app naming are not in Samae's controller")
check("inject_in_background" not in text(SRC / "Access/CardFace-Bridging-Header.h"),
      "Samae does not expose a background-injection bridge it cannot honor")
docs = text(ROOT / "docs/jinsb-review.md")
check("JinSB 2.0.1 through 2.3.2" in docs
      and "RealActionButton" in docs and "model copies" in docs.lower()
      and "not ported" in docs.lower(),
      "the integration audit documents the 2.3.2 port and app-shell exceptions")

# ---------------------------------------------------------------------------
# Credits and release metadata
# ---------------------------------------------------------------------------
notice = text(NATIVE / "NOTICE-JinSB.txt")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
readme = text(ROOT / "README.md")
changelog_text = text(ROOT / "CHANGELOG.md")
changelog = json.loads(text(SRC / "Resources/changelog.json"))
latest = next(v for v in changelog["versions"] if v["version"] == "3.9.3")
check("Runtime version: 2.6.0" in notice
      and "d3cc88e297a71fb51b4ffc5b0598dc52fc951335" in notice
      and "e5b08a5b7e52368f196d3ebe6562ae5fcfd608a0" in notice
      and "RealActionButton" in notice and "ClipLog" in notice and "Themes" in notice,
      "the JinSB notice records the prior tags, reviewed main commit and new tweaks")
check(("version **2.3.2**" in notices or "version **2.6.0**" in notices) and "RealActionButton" in notices
      and "ClipLog" in notices and "Themes" in notices,
      "third-party notices credit JinSB and the new compiled tweaks")
check(("JinSB 2.0.1 through 2.3.2" in readme or "JinSB 2.0.1 through 2.6.0" in readme) and "RealActionButton" in readme
      and "ClipLog" in readme and "Themes" in readme
      and "Not ported" in readme,
      "README describes the native runtime port and its Samae-specific exception")
check(latest["version"] == "3.9.3"
      and "RealActionButton" in json.dumps(latest, ensure_ascii=False)
      and "ClipLog" in json.dumps(latest, ensure_ascii=False)
      and "Themes" in json.dumps(latest, ensure_ascii=False)
      and "3.9.3 (38)" in latest["notes"],
      "in-app release notes list the 3.9.3 JinSB 2.1.2 port")
check("## 3.9.10" in changelog_text and "3.9.4 (39)" in changelog_text
      and "source-3.9.10-blue" in readme and "What’s new in 3.9.10" in readme,
      "source release metadata is 3.9.10 (45)")

raise SystemExit(0 if ok else 1)
