#!/usr/bin/env python3
"""Samae: resident-free JinSB 2.4.0 through 2.6.0 runtime port."""
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
NATIVE = SRC / "Access/SamaeNative"
RUNTIME = NATIVE / "runtime"
TWEAKS = RUNTIME / "Tweaks"

ok = True

def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

def text(path):
    return pathlib.Path(path).read_text(errors="ignore")

# ---------------------------------------------------------------------------
# Runtime version and the resident-free boundary
# ---------------------------------------------------------------------------
check('SAMAENATIVE_RUNTIME_VERSION @"2.6.0"' in text(RUNTIME / "SamaeNativeBundle.h"),
      "the native runtime identifies as JinSB 2.6.0")
for name in ("KeepRules.h", "KeepRunning.h", "KeepRunning.m", "Resident.h", "Resident.m",
             "resident.js", "stay.json"):
    check(not (RUNTIME / name).exists(), f"resident/keep-running file is not vendored: {name}")
for name in ("AE1_Resident.m", "AE2_Resident.m", "AE3_Resident.m"):
    check(not (RUNTIME / "AppEngine" / name).exists(), f"no Resident app-engine copy: {name}")
joined = "\n".join(text(p) for p in list(RUNTIME.glob("*.m")) + list(RUNTIME.glob("*.h"))
                   + list((RUNTIME / "AppEngine").glob("*.h")))
for symbol in ("rl_resident_", "scriptsResident", "kKeepRunning", "KeepRules.h",
               "keep_launched", "keep_session_events", "rl_tweak_switched",
               "script_adopt", "rl_protect(", "rl_gone_message", "inject_in_background"):
    check(symbol not in joined, f"resident/keep-running symbol is absent: {symbol}")
check("Resident" not in text(ROOT / "tools/make_app_engine.py"),
      "make_app_engine.py keeps FILES without Resident")

# ---------------------------------------------------------------------------
# LastCall and crash attribution
# ---------------------------------------------------------------------------
check((RUNTIME / "LastCall.h").is_file() and (RUNTIME / "LastCall.m").is_file(),
      "the app-side LastCall crash record exists")
pbx = text(ROOT / "Samae.xcodeproj/project.pbxproj")
check("LastCall.m in Sources" in pbx and "MilkyWay_MWKeyboard.s in Sources" in pbx,
      "the new LastCall source and MilkyWay keyboard assembly are in the target")
lastcall_h = text(RUNTIME / "LastCall.h")
lastcall_m = text(RUNTIME / "LastCall.m")
check("last_call_open" in lastcall_h and "last_call_begin" in lastcall_h
      and "last_call_ended" in lastcall_h and "LastCallEnded" in lastcall_h
      and "last_call_stay" not in lastcall_h and "LAST_CALL_PAGE" not in lastcall_h
      and "gStay" not in lastcall_m and "last_call_stay" not in lastcall_m,
      "LastCall contains the app-side record only")
script_m = text(RUNTIME / "Script.m")
controller = text(RUNTIME / "ViewController.m")
check("js_send" in script_m and "last_call_begin" in script_m and "last_call_end" in script_m
      and "LastCallEnded" in script_m and "static JSValue *send(" not in script_m,
      "Script records the active script call and reports a SpringBoard that ended")
check("last_call_open" in controller and "LastCallEnded" in controller
      and "showCrash" in controller and "last_call_stay" not in controller,
      "the Log tab reads the crash record and offers the crash action")
check("SpringBoard has ended" in text(RUNTIME / "Pump.m")
      and 'class_replaceMethod", 4, h->rcls, h->alias' in text(RUNTIME / "Hook.m"),
      "Pump detects a vanished SpringBoard and hooks reclaim their alias")

# ---------------------------------------------------------------------------
# Script APIs and ivar functions
# ---------------------------------------------------------------------------
check("function setPref(key, value)" in script_m and '__setPref' in script_m
      and "prefs_set(identifier, key, value)" in script_m,
      "Script.m exposes setPref for known settings")
check("script_is_loaded" in text(RUNTIME / "Script.h")
      and "BOOL script_is_loaded(NSString *identifier)" in script_m
      and "tweak_script_is_loaded" in text(RUNTIME / "AppInject.h")
      and "BOOL tweak_script_is_loaded(NSString *identifier)" in text(RUNTIME / "AppInject.m"),
      "script_is_loaded and tweak_script_is_loaded are wired")
tweakrt = text(RUNTIME / "TweakRT.m")
check("char name[128], type[1024]" in tweakrt and "rl_setIvarObject" in tweakrt
      and "tl_last = (__bridge void *)p;" in tweakrt
      and "rl_setIvarObject" in text(RUNTIME / "RLTweak.h")
      and "rl_gone_message" not in tweakrt and "rl_resident_" not in tweakrt,
      "TweakRT has the stable ivar lookup and rl_setIvarObject, without Resident")

# ---------------------------------------------------------------------------
# Source manager
# ---------------------------------------------------------------------------
sources_m = text(RUNTIME / "Sources.m")
sources_h = text(RUNTIME / "Sources.h")
for symbol in ("sources_search", "sources_match", "sources_words", "sources_updates",
               "sources_update_all", "sources_waiting", "search_field", "source_menu"):
    check(symbol in sources_h, f"Sources.h declares {symbol}")
check("kMaxIndex = 64 * 1024 * 1024" in sources_m
      and "static BOOL apply_index(NSMutableDictionary *source, NSDictionary *j)" in sources_m
      and "stat(installed_path(identifier).fileSystemRepresentation, &st)" in sources_m
      and "struct stat st" in sources_m
      and "index_url(s[@\"url\"]) isEqual:index_url(url)" in sources_m
      and "tweak_script_is_loaded(identifier)" in sources_m
      and "sources_update_all" in sources_m,
      "Sources.m ports large indexes, parsed fetch, stat cache, normalized duplicates and updates")
check('url.scheme isEqualToString:@"https"' in sources_m
      and 'kDefaultSourceURL = @"samae://default"' in sources_m
      and '@"name": @"Samae"' in sources_m
      and "migrate_old_default_source" in sources_m
      and "jinsb://default" in sources_m,
      "Sources.m keeps Samae HTTPS-only, default source, name and old-ID migration")
check("SourcesViewController.readOnly" not in sources_m
      and "readOnly" in text(RUNTIME / "SourcesUI.m"),
      "the source browser retains its readOnly switch")

# ---------------------------------------------------------------------------
# UI adaptations
# ---------------------------------------------------------------------------
sources_ui = text(RUNTIME / "SourcesUI.m")
check("search_field" in sources_ui and "FoundViewController" in sources_ui
      and "isUpdates:" in sources_ui and "source_menu" in sources_ui
      and "sources_waiting()" in sources_ui and "Close Samae" in sources_ui
      and "Close jinsb" not in sources_ui,
      "SourcesUI has search, updates, waiting notices and copy/share, with Samae wording")
check('if (!self.readOnly)' in sources_ui
      and "!self.readOnly && ![self isUpdates:ip.section]" in sources_ui
      and "if (self.readOnly || [self isUpdates:ip.section]) return nil;" in sources_ui,
      "SourcesUI still hides add/remove for Samae's readOnly browser")
prefs_ui = text(RUNTIME / "PrefsUI.m")
check("search_field" in prefs_ui and "kShowOff" in prefs_ui and "number_text" in prefs_ui
      and "tweak_icon" in prefs_ui and "source_menu" in prefs_ui
      and "rl_resident_wanted" not in prefs_ui and "rl_tweak_switched" not in prefs_ui
      and "Close jinsb" not in prefs_ui,
      "PrefsUI has search and the on/off list, without Resident hooks")
prefs_m = text(RUNTIME / "Prefs.m")
check('SW(@"late"' in prefs_m and 'CH(@"allow"' in prefs_m
      and '"Always allow"' in prefs_m and '"Never allow"' in prefs_m
      and '@"Cylinder": @[' not in prefs_m,
      "ClipLog paste settings exist and Samae's removed Cylinder schema stays gone")

# ---------------------------------------------------------------------------
# App engines and compiled tweaks
# ---------------------------------------------------------------------------
for n in (1, 2, 3):
    header = text(RUNTIME / ("AppEngine/AppEngine%d.h" % n))
    check(("script_is_loaded ae%d_script_is_loaded" % n) in header
          and ("rl_setIvarObject ae%d_rl_setIvarObject" % n) in header
          and ("rl_resident_" not in header) and ("rl_tweak_switched" not in header)
          and ("rl_gone_" not in header) and ("script_adopt" not in header),
          f"AppEngine{n}.h has the new aliases and no Resident aliases")
for rel in ("2nd/2nd_Tweak.s", "Atria/Atria_ARITweakManager.s", "Atria/Atria_IconView.s",
            "Atria/Atria_MainLayout.s", "ClipLog/ClipLog_Tweak.s",
            "MilkyWay/MilkyWay_Tweak.s", "MilkyWay/MilkyWay_MWWindowView.s",
            "MilkyWay/MilkyWay_MWKeyboard.s"):
    check((TWEAKS / rel).is_file(), f"compiled tweak assembly exists: {rel}")
all_s = "\n".join(text(p) for p in TWEAKS.rglob("*.s"))
check("CydiaSubstrate" not in all_s and "_jinsb_timer_handler" not in all_s,
      "compiled tweaks have no CydiaSubstrate and no JinSB timer handler")
for rel in ("2nd/2nd_Tweak.s", "MilkyWay/MilkyWay_Tweak.s"):
    check("_samae_timer_handler" in text(TWEAKS / rel), f"{rel} uses Samae's timer handler")
mw_keyboard = text(TWEAKS / "MilkyWay/MilkyWay_MWKeyboard.s")
check("_mw_keyboard_attach" in mw_keyboard and "_mw_keyboard_detach" in mw_keyboard,
      "MilkyWay's new keyboard helper is compiled in")
for rel in ("2nd/2nd_Tweak.s", "Atria/Atria_ARITweakManager.s", "Atria/Atria_IconView.s",
            "Atria/Atria_MainLayout.s", "ClipLog/ClipLog_Tweak.s",
            "MilkyWay/MilkyWay_Tweak.s", "MilkyWay/MilkyWay_MWWindowView.s",
            "MilkyWay/MilkyWay_MWKeyboard.s"):
    assembly = text(TWEAKS / rel)
    check(not any(s in assembly for s in ("rl_resident", "rl_tweak_switched", "rl_protect",
                                          "rl_gone_message", "script_adopt", "rl_setIvarObject")),
          f"{rel} needs no Resident or new private runtime API")

# ---------------------------------------------------------------------------
# LabelFade and generated source
# ---------------------------------------------------------------------------
label = text(ROOT / "source/tweaks/LabelFade/tweak.js")
check("function targetScale()" in label and "Number.isFinite(pct)" in label
      and "orig(alpha * targetScale())" in label,
      "LabelFade clamps and validates opacity")
builtin = json.loads(text(RUNTIME / "default_source.json"))
ids = [p.get("id") for p in builtin.get("packages", [])]
check(len(ids) == 8 and all(i.startswith("com.hitori.samae.") for i in ids)
      and "com.hitori.samae.labelfade" in ids
      and "targetScale" in next(p["script"] for p in builtin["packages"] if p["id"] == "com.hitori.samae.labelfade"),
      "default_source.json still has the eight Samae packages and the new LabelFade script")

# ---------------------------------------------------------------------------
# Attribution and documentation
# ---------------------------------------------------------------------------
notice = text(NATIVE / "NOTICE-JinSB.txt")
check("Runtime version: 2.6.0" in notice
      and "Tag: 2.6.0 (388ee8c595b944d7ebfc4193faa67a1845eb02a7)" in notice
      and "Reviewed through main: b16602c7676d11844294d4faa86569b48383a4fe" in notice
      and "Prior baseline: tag 2.3.2" in notice
      and "KeepRunning" in notice and "Resident" in notice
      and "process-scoped" in notice,
      "the JinSB notice records 2.6.0 and the deliberately unported persistence")
review = text(ROOT / "docs/jinsb-review.md")
check("JinSB 2.4.0 through 2.6.0" in review and "KeepRunning/KeepRules" in review
      and "Resident" in review and "LastCall" in review and "2.6.0" in review
      and "JinSB 2.0.1 through 2.3.2" in review,
      "the integration audit records the 2.4.0-2.6.0 port and skipped persistence")

sys.exit(0 if ok else 1)
