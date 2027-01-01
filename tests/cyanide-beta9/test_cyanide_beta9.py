#!/usr/bin/env python3
"""Samae 3.8.9: Cyanide-terminus fixes after 8301691 through beta-9."""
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


# ---------------------------------------------------------------------------
# RemoteCall: never fall back to the iOS 26 engine on a Terminus target.
# ---------------------------------------------------------------------------
rc = text(SRC / "Access/Terminus/TaskRop/RemoteCall.m")
check("if (terminus_backend_target_supported()) {" in rc
      and "!process || strcmp(process, \"SpringBoard\") != 0" not in rc,
      "the legacy engine refuses every Terminus target, SpringBoard included")
check("SpringBoard tweaks aren't available for this device and build yet" in rc,
      "SpringBoard refusal explains that the target build isn't available")
check('strcmp(process, "CarPlay") == 0 ||' in rc
      and 'strcmp(process, "thermalmonitord") == 0) &&' in rc
      and "TerminusA13LegacySessionStartForProcess(@(process), &legacyError)" in rc
      and "%s session start failed" in rc,
      "the A13 legacy path opens named Legacy sessions for CarPlay and thermalmonitord")

alias = text(SRC / "Access/Terminus/Engine/Sources/KRW/build_alias.h")
check('"iPhone13,1", "iPhone13,2", "iPhone13,3", "iPhone13,4"' in alias
      and "24A435 and 24A437" in alias,
      "iPhone 12 models alias 24A435/24A437 to the 24A446 RemoteCall target")
h13 = text(SRC / "Access/Terminus/Engine/Sources/KRW/offsets_24a94425.h")
check('KRWDuoOffsetsBuildEquals("24A446")' in h13
      and 'KRWDuoSystemValueEquals("hw.machine", "iPhone13,1") && KRWDuoSystemValueEquals("kern.osversion", "24A446")' not in h13,
      "iPhone 12 Duo target selects through the build alias")

# ---------------------------------------------------------------------------
# Hide Home Bar: runtime MTLumaDodgePillSettings instead of an asset respring.
# ---------------------------------------------------------------------------
hb_h = SRC / "Access/Terminus/Tweaks/SamaeTerminusHideHomeBar.h"
hb_m = SRC / "Access/Terminus/Tweaks/SamaeTerminusHideHomeBar.m"
check(hb_h.is_file() and hb_m.is_file(), "Hide Home Bar sources exist")
hb_h_text = text(hb_h)
hb_m_text = text(hb_m)
check("SamaeTerminusHideHomeBarApplyInSession" in hb_h_text
      and "SamaeTerminusHideHomeBarRestoreInSession" in hb_h_text,
      "Hide Home Bar exposes in-session apply and restore")
check("MTLumaDodgePillSettings" in hb_m_text
      and '"phoneHeight", "padHeight"' in hb_m_text
      and '"setPhoneHeight:", "setPadHeight:"' in hb_m_text
      and "setDoubleValue" not in hb_m_text,
      "Hide Home Bar sets the pill's phone and iPad heights at runtime")
check("_layoutHomeAffordance" in hb_m_text and "homeAffordanceView" in hb_m_text
      and "SamaeTerminusHideHomeBarStockHeights" in hb_m_text,
      "Hide Home Bar relayouts the Lock Screen bar and remembers stock heights")
check("zero_system_file_page" not in hb_m_text
      and "kHideHomeBarMaterialKitAssets" not in hb_m_text,
      "the old MaterialKit asset zeroing path is gone")

file_m = text(SRC / "Access/Terminus/Utils/file.m")
file_h = text(SRC / "Access/Terminus/Utils/file.h")
check("zero_system_file_page" not in file_m
      and "buffer_is_all_zero" not in file_m
      and "zero_system_file_page" not in file_h,
      "the unused system-file page zero helper is removed")

tweaks_m = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
hb_wrapper = tweaks_m[tweaks_m.find("BOOL SamaeTerminusApplyHideHomeBar"):
                      tweaks_m.find("BOOL SamaeTerminusApplyCarPlayWithoutSiri")]
check("RunSpringBoardSession" in hb_wrapper
      and "SamaeTerminusHideHomeBarApplyInSession" in hb_wrapper
      and "SamaeTerminusHideHomeBarRestoreInSession" in hb_wrapper
      and "BeginSession" not in hb_wrapper,
      "the facade runs Hide Home Bar through the SpringBoard-session wrapper")

extras = text(SRC / "Access/Terminus/UI/SamaeTerminusExtrasTool.swift")
check("Home bar hidden until the next respring." in extras
      and "The home bar is back." in extras
      and "Hide Home Bar works immediately and lasts until the next respring." in extras,
      "UI text describes the immediate, respring-limited behavior")

# ---------------------------------------------------------------------------
# Home Layout Extras: negative margins clamp to stay on screen.
# ---------------------------------------------------------------------------
layout = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusLayoutExtras.m")
check("static double rc_outward_limited(" in layout
      and "static RC_UIEdgeInsets rc_insets_with_extra(" in layout
      and "native->top * 0.72" in layout
      and "native->bottom >= 100.0 ? native->bottom - 36.0 : native->bottom" in layout,
      "negative Home margins stop before the status bar, screen edge and dock")
check("RC_UIEdgeInsets out = rc_insets_with_extra(&native, extra);" in layout
      and "native->top + extra->top" not in layout,
      "the padding helper routes through the bounded outward logic")
check("icons can't be moved outward this way" in layout
      and "exL = fmax(exL, 0.0)" in layout,
      "the per-page fallback refuses outward movement rather than guessing")

oneshot = text(SRC / "Access/Terminus/UI/SamaeTerminusOneShotTool.swift")
for edge in ("Left", "Right"):
    check(f"Stepper(value: $homeExtra{edge}, in: -40...300)" in oneshot,
          f"Home extra {edge.lower()} allows negative values")
for edge in ("Top", "Bottom"):
    check(f"Stepper(value: $homeExtra{edge}, in: -40...400)" in oneshot,
          f"Home extra {edge.lower()} allows negative values")
check("Negative Home extra values move icons toward the edge" in oneshot,
      "the One-Shot footer explains negative Home extras")

# ---------------------------------------------------------------------------
# A13: Powercuff and CarPlay without Siri on the legacy named-process path.
# ---------------------------------------------------------------------------
a13 = text(SRC / "Access/Terminus/Kernel/terminus_a13_legacy.m")
check('strcmp(wanted, "thermalmonitord") == 0' in a13
      and "thermalmonitord's main thread runs a loop with a 5 s timer" in a13,
      "thermalmonitord targets its main thread instead of a long-sleeping worker")

powercuff = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusPowercuff.m")
check('#import "../Kernel/terminus_a13_legacy.h"' in powercuff
      and "if (!duo && !TerminusA13LegacyDevice()) remote_call_set_next_init_target_threads" in powercuff,
      "Powercuff skips the Duo thread override on the A13 legacy route")

supported = tweaks_m[tweaks_m.find("BOOL SamaeTerminusNamedProcessSessionsSupported"):
                     tweaks_m.find("BOOL SamaeTerminusApplyCarrierAlias")]
check("TerminusDuoRemoteCallSupported() || TerminusA13LegacyDevice()" in supported
      and "!terminus_backend_file_tools_only()" in supported,
      "named-process sessions are advertised for Duo and A13 legacy, except file-only builds")

dev_ui = text(SRC / "Access/Terminus/UI/SamaeTerminusDeviceTweaksTool.swift")
check("named target sessions are not available on the A13 legacy path" not in dev_ui
      and "the A13 legacy path cannot reach thermalmonitord" not in dev_ui
      and dev_ui.count("Requires a named Terminus target session; this route does not provide one.") == 2,
      "Device Tweaks uses route-neutral unavailable messages for both tools")

# ---------------------------------------------------------------------------
# Cylinder: Cylinder-Reborn v1.2.1/Cyanide fixes (tidy, grid, tilts, flick).
# ---------------------------------------------------------------------------
cyl = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinder.m")
rec_h = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinderRecorder.h")
rec_m = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinderRecorder.m")
check("#define CYL_TIDY_DELAY 0.3" in cyl and "#define CYL_SMOOTH_DEPTH 6" in cyl
      and "cyl_roughen(icons)" in cyl,
      "Cylinder defers per-page icon work until after a swipe begins")
check("int cyl_find_homes(CylHome *homes, int cap)" in cyl and "cyl_read_grid(" in cyl
      and "g->firstCell = at[0]" in cyl and "g->cellPitch = pitch" in cyl,
      "Cylinder finds multiple home views and reads the real cell grid")
check("bool perIcon, bool tilts, uint64_t handling)" in cyl
      and "static bool cyl_install(const CylHome *home, NSArray<NSString *> *effects, NSDictionary *table, const SamaeTerminusCylinderLayout *layout," in cyl,
      "Cylinder installs the page-tilt and grid handling around the new link")
check("CGPoint firstCell" in rec_h and "CGSize cellPitch" in rec_h
      and "geometry.cellPitch.width" in rec_m and "geometry.firstCell.x" in rec_m,
      "the recorder maps icons to their grid column and row")
check("BOOL tilts" in rec_h and "recording.tilts" in rec_m,
      "the recording reports whether an effect tilts some edge")
check("cyl_cell_index" in rec_m and "CYL_INVISIBLE" in rec_m,
      "the recorder knows invisible and offset icons in an effect")
check("if (item[S_TIDY]) cyl_roughen(icons);" in cyl,
      "the tidy timer restores edge antialiasing on changed layers")

for symbol in ("SamaeTerminusCylinderEffectSummary", "SamaeTerminusCylinderApplyInSession",
               "SamaeTerminusCylinderStopInSession", "SamaeTerminusCylinderForgetRemoteState"):
    check(symbol in cyl and symbol in text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinder.h"),
          f"Cylinder still exports {symbol}")
check("CylTrack" not in cyl + rec_h + rec_m and "cylinder_apply_in_session" not in cyl
      and "CylRecording" not in cyl + rec_h + rec_m
      and "#ifndef SamaeTerminusCylinderRecorder_h" in rec_h,
      "Cyanide type names are fully mapped to Samae names")

scripts = json.loads(text(SRC / "Access/Terminus/Tweaks/CylinderScripts.json"))
check(scripts.get("commit") == "bb6198e982527037288d5c5e568a5716f2f1343c",
      "Cylinder scripts record the v1.2.1 upstream commit")
suck = scripts["scripts"]["cylgom/Suck"]
rand = scripts["scripts"]["rweichler/include/icon_random"]
check("math.sqrt(math.max(1-fixed, 0))" in suck,
      "the Suck effect clamps before the square root")
check("max > 1 and (1 - mag)/(max - 1) or 0" in rand,
      "icon_random guards a one-icon list before dividing")

print()
print("all checks passed" if ok else "FAILURES PRESENT")
raise SystemExit(0 if ok else 1)
