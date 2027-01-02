#!/usr/bin/env python3
"""Samae 3.9.5: JinSB 2.2 through 2.3.2 runtime, Fonts and KeyboardStyle."""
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
# Version and the two new compiled tweaks
# ---------------------------------------------------------------------------
check('SAMAENATIVE_RUNTIME_VERSION @"2.6.0"' in text(RUNTIME / "SamaeNativeBundle.h"),
      "the native runtime identifies as JinSB 2.6.0")
for name in ("Fonts.m", "KeyboardStyle.m"):
    check((RUNTIME / name).is_file(), f"JinSB 2.3.0 runtime file exists: {name}")
for name in ("Fonts/Fonts_Tweak.s", "KeyboardStyle/KeyboardStyle_Tweak.s"):
    check((TWEAKS / name).is_file(), f"compiled tweak assembly exists: {name}")

fonts_s = text(TWEAKS / "Fonts/Fonts_Tweak.s")
keyboard_s = text(TWEAKS / "KeyboardStyle/KeyboardStyle_Tweak.s")
check("_samae_font" in fonts_s and "_jinsb_font" not in fonts_s,
      "the Fonts assembly calls the Samae-named runtime helper")
check("_keyboard_style_start" in keyboard_s and "_keyboard_style_apply" in keyboard_s,
      "KeyboardStyle's assembly starts the tweak and applies it on preference changes")
check(all("CydiaSubstrate" not in text(p) for p in TWEAKS.rglob("*_Tweak.s")),
      "no compiled tweak links CydiaSubstrate")

# ---------------------------------------------------------------------------
# Preference schemas and the Fonts/KeyboardStyle runtime
# ---------------------------------------------------------------------------
prefs = text(RUNTIME / "Prefs.m")
check('@"Fonts": @[' in prefs and "jinsb_font_options()" in prefs
      and "On My iPhone > Samae > Fonts" in prefs,
      "the Fonts schema reads On My iPhone > Samae > Fonts")
check('@"KeyboardStyle": @[' in prefs and "jinsb_keyboard_pictures()" in prefs
      and "On My iPhone > Samae > Keyboard" in prefs,
      "the KeyboardStyle schema reads On My iPhone > Samae > Keyboard")
check("samae_font(NSString *choice, BOOL bold, CGFloat size)" in text(RUNTIME / "Fonts.m"),
      "Fonts.m exports the renamed font helper")
keyboard_m = text(RUNTIME / "KeyboardStyle.m")
check("void keyboard_style_start(void)" in keyboard_m
      and "app_inject(" in keyboard_m and "keyboard_style_apply" in keyboard_m,
      "KeyboardStyle injects InputUI and applies the keyboard look")

# ---------------------------------------------------------------------------
# JinSB 2.2 fixes
# ---------------------------------------------------------------------------
bridge = text(RUNTIME / "Bridge.m")
check("uint64_t all[512]; } walk_t;" in bridge and "g_all[512]" not in bridge,
      "SpringBoard's view lists are read from a copy taken in one turn")
check("rl_refused" in text(RUNTIME / "Bridge.h") and "rl_refused" in bridge
      and "rl_refused" in text(RUNTIME / "Script.m")
      and all("#define rl_refused ae%d_rl_refused" % i
              in text(RUNTIME / ("AppEngine/AppEngine%d.h" % i)) for i in (1, 2, 3)),
      "layout constraints iOS would refuse are left out and reported as refused")

# The kernelcache refetch belongs to the standalone app.
check("Kernel.m" not in bridge and (RUNTIME / "SamaeNativeKernel.m").is_file(),
      "the runtime keeps using Samae's single Terminus engine instead of a second one")

# ---------------------------------------------------------------------------
# Notices, docs and release metadata
# ---------------------------------------------------------------------------
notice = text(NATIVE / "NOTICE-JinSB.txt")
check("Runtime version: 2.6.0" in notice
      and "Tag: 2.6.0 (388ee8c595b944d7ebfc4193faa67a1845eb02a7)" in notice
      and "Reviewed through main: b16602c7676d11844294d4faa86569b48383a4fe" in notice
      and "Prior baseline: tag 2.3.2 (f1e25e5ee4fb78f3885a9bccd2a8663400762269)" in notice
      and "Prior baseline: tag 2.1.2 (d3cc88e297a71fb51b4ffc5b0598dc52fc951335)" in notice
      and "Prior baseline: tag 2.0 (83559cc1d66def7ddd465d0cb57798d9bd9bd337)" in notice,
      "the JinSB notice records 2.6.0 and the prior baselines")
check("Fonts" in notice and "KeyboardStyle" in notice
      and "samae_font" in notice and "On My iPhone > Samae > Fonts" in notice,
      "the JinSB notice lists Fonts and KeyboardStyle and their Samae changes")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")
check(("version **2.3.2**" in notices or "version **2.6.0**" in notices) and "Fonts" in notices and "KeyboardStyle" in notices,
      "third-party notices credit JinSB and the new tweaks")
review = text(ROOT / "docs/jinsb-review.md")
check("JinSB 2.0.1 through 2.3.2" in review and "2.2.2" in review
      and "KeyboardStyle" in review and "samae_font" in review,
      "the integration audit documents the 2.2 through 2.3.2 port")
readme = text(ROOT / "README.md")
check(("JinSB 2.0.1 through 2.3.2" in readme or "JinSB 2.0.1 through 2.6.0" in readme) and "KeyboardStyle" in readme,
      "README describes the JinSB port")
check('MARKETING_VERSION: "3.9.11"' in text(ROOT / "project.yml")
      and "## 3.9.11" in text(ROOT / "CHANGELOG.md")
      and "## 3.9.5" in text(ROOT / "CHANGELOG.md"),
      "release metadata is 3.9.11 and keeps the 3.9.5 entry")

sys.exit(0 if ok else 1)
