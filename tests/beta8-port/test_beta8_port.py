#!/usr/bin/env python3
"""Samae 3.8: applicable Cyanide Beta 8 and Terminus main follow-ups."""
import json
import pathlib
import plistlib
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


duo = text(SRC / "Access/Terminus/Engine/Sources/KRW/duo_milestone.m")
fastlock = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusFastLockX.m")
one_shot = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusOneShotTweaks.m")
carrier = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCarrierAlias.m")
carrier_rules = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCarrierAliasRules.h")
tone_store = text(SRC / "Core/ToneStore.swift")
tone_audio = text(SRC / "Core/SamaeCallToneAudio.m")
tone_header = text(SRC / "Core/SamaeCallToneAudio.h")
mg_tool = text(SRC / "App/MobileGestaltTool.swift")
mg_core = text(SRC / "Core/MobileGestalt.swift")
backend = text(SRC / "Access/Terminus/Kernel/terminus_backend.m")
bridge = text(SRC / "Access/CardFace-Bridging-Header.h")

# Cyanide 0386bdc: the cooperative signer and live-session loop must sleep,
# not spin, and a release which returned early must be retried within the hold
# limit. This is the CPU/restart fix for Live Tweaks.
check("enum { RCDuoCoopIdleMs = 4 };" in duo
      and "RCDuoCoopSleep(RCDuoCoopIdleMs);" in duo
      and "for (;;) RCDuoCoopSleep(10000);" in duo,
      "the cooperative signer sleeps instead of spinning a core")
check("for (;;) __asm__ volatile(\"yield\");" not in duo,
      "the old unconditional yield spin is gone")
check("double retryAt;" in duo and "release->retryAt = served ? 0 : RCDuoHeldSeconds() + 1.0;" in duo
      and "static double RCDuoHoldAllowed(" in duo
      and "RCDuoHoldAllowed(&release)" in duo,
      "live-session releases retry within the hold limit")

# Cyanide f28ebb7: FastLockX auto-dismiss and the awake/locked gate.
check("flx_install_native_auto_unlock_engine" in fastlock
      and "kFastLockXNativeJS" in fastlock
      and "SamaeFLXJSV1Mgr" in fastlock,
      "FastLockX carries the native auto-unlock engine under Samae names")
check("isInScreenOffMode" in fastlock and "isAuthenticated" in fastlock
      and "flx_dismiss_coversheet_directly" in fastlock,
      "FastLockX uses the corrected screen-state and authentication gates")
check("flx_release_remote_object(options)" not in fastlock,
      "the unlock-options over-release is gone")
check("Cyanide" not in fastlock and "cyanide" not in fastlock,
      "FastLockX has no upstream app naming left")

# Cyanide f2e09d5: a carrier name ending in a line break needs an exact raw rule.
check("carrier_alias_find_loose" in carrier_rules
      and "carrier_alias_find_loose(rules, ruleCount, rule.carrier)" in carrier_rules,
      "Carrier Alias matches user rules loosely across line breaks")
check("carrier_alias_find_loose(user, userCount, raw)" in carrier
      and "ca_build_rules_retained(&t," in carrier,
      "Carrier Alias adds the exact raw-name rule for a newline carrier")

# Cyanide f8da330: only an existing RegionInfo key may be changed.
check("static let regionInfo = \"zHeENZu+wbg7PUprwNwBWg\"" in mg_core
      and "regionInfoKeys" in mg_core,
      "MobileGestalt knows both RegionInfo keys")
check("for key in MobileGestalt.regionInfoKeys where extraSnapshot[key] != nil" in mg_tool,
      "MobileGestalt edits only RegionInfo keys already present in the cache")

# Cyanide e0e66d6: generate silence matching the device's tone, verify that the
# written file still decodes silent, and never overwrite a newer original on
# restore.
check("SamaeCallToneDataIsSilent" in tone_store
      and "SamaeCallToneSilenceMatching" in tone_store,
      "ToneStore uses the matching-silence helper")
check('name: "StopDisclosure.caf"' in tone_store
      and 'ext: "caf", optional: false' in tone_store,
      "StopDisclosure.caf is required, matching the three-tone contract")
check("is not silent (probably a newer original); left unchanged" in tone_store,
      "restore leaves a newer iOS tone untouched")
check("the generated silence did not verify" in tone_store
      and "the backup for \\(spec.name) is itself silent; refusing to restore it" in tone_store,
      "silence and restore refuse bad audio")
check("SamaeCallToneSilenceMatching" in tone_audio
      and "SamaeCallToneCAFZeroedPCM" in tone_audio
      and "AVAudioFile" in tone_audio,
      "the audio helper zeroes PCM CAF and renders matched silence")
check("SamaeCallToneAudio.h" in bridge and "SamaeCallTone" in tone_header,
      "the audio helper is available to Swift")
check("AirBeepStartSilence" not in tone_store
      and "AirBeepStopSilence" not in tone_store
      and not (ROOT / "Sources/Resources/SilentTones").exists(),
      "the fixed AirBeep silence assets are gone")

# Cyanide 0e2880f: Hide Dock Background on the Duo's floating docks, one per
# window scene (outer and inner screen). Upstream's associated-object keys are
# renamed so no Cyanide prefix remains.
check("ds_floating_docks(" in one_shot
      and "ds_set_floating_docks_background_hidden(" in one_shot
      and "count = ds_floating_docks(docks, 4);" in one_shot,
      "Hide Dock Background finds all floating docks on the Duo")
check("samaeDockGlass" in one_shot and "samaeDockHost" in one_shot
      and "cyanideDockGlass" not in one_shot and "cyanideDockHost" not in one_shot,
      "the floating-dock views use Samae-associated keys")

# Cyanide a8fe149: iPhone 12 mini and 12 Pro Max on 24A446.
check('machine isEqualToString:@"iPhone13,1"' in backend
      and 'machine isEqualToString:@"iPhone13,4"' in backend
      and '[build isEqualToString:@"24A446"]' in backend,
      "the iPhone 12 mini and 12 Pro Max are admitted on 24A446")
for name in ["iphone13,1-24a446.json", "iphone13,4-24a446.json"]:
    profile = json.loads(text(ROOT / "tools/terminus/device_profiles" / name))
    check(profile.get("runtime_validated") is True,
          f"{name} is marked runtime validated")
profile = json.loads(text(ROOT / "tools/terminus/device_profiles/iphone16,1-24b156.json"))
check(profile.get("runtime_validated") is True,
      "the iPhone 15 Pro 24B156 profile is marked runtime validated")
matrix = text(ROOT / "SUPPORT-MATRIX.md")
check("| Supported | 162 |" in matrix and "| Experimental | 323 |" in matrix,
      "the support matrix reflects the admitted iPhone 12 build pairs")

# Release metadata.
project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.13"' in project
      and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.8.0 (" in changelog,
      "CHANGELOG has the 3.8.0 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.8.0"), None)
check(notes is not None and "Version **3.8.0 (25)**" in notes["notes"],
      "in-app release history has the 3.8.0 build")
check(notes is not None and "Beta 8" in notes["notes"]
      and "FastLockX" in notes["notes"] and "Call Recording" in notes["notes"],
      "in-app 3.8.0 notes cover the Beta 8 ports")
brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
check(notes is not None and not brand.search(notes["notes"]),
      "in-app 3.8.0 notes carry no legacy vendor branding")

# The entitlements added for the status-bar fix remain present in this build.
entitlements = plistlib.loads((ROOT / "Samae.entitlements").read_bytes())
check(entitlements.get("com.apple.systemstatus.publisher.domains") == ["status-bar-overrides"],
      "the status-bar publisher entitlement remains declared")

raise SystemExit(0 if ok else 1)
