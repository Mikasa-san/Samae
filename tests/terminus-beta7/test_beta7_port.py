#!/usr/bin/env python3
"""Samae 3.5: applicable Terminus Beta 7 engine and tweak fixes."""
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


offset_source = text(SRC / "Access/Terminus/Kernel/offsets.m")
backend = text(SRC / "Access/Terminus/Kernel/terminus_backend.m")
rc_offsets = text(SRC / "Access/Terminus/Engine/Sources/KRW/offsets_24a94425.h")
anchors = json.loads(
    text(ROOT / "tools/terminus/device_profiles/allproc-anchors.json"))["anchors"]

check("off_proc_ro_p_ucred = 0x30;" in offset_source,
      "iOS 27 p_ucred offset is 0x30")
check("0xfffffff00b364580ULL" in backend and "0xfffffff007d93358ULL" in backend,
      "A17 24A446 allproc and kernproc anchors are updated")
check("offsets.allproc = UINT64_C(0xfffffff00b364580);" in rc_offsets
      and rc_offsets.count("offsets.allproc = UINT64_C(0xfffffff00b3b0640);") >= 2,
      "RemoteCall A17 allproc anchors are updated")
check(anchors["iphone16,1-24A446"]["allproc"] == "0xfffffff00b364580",
      "iPhone 15 Pro/Pro Max 24A446 anchor JSON is updated")
check(anchors["iphone18,3-24B156"]["allproc"] == "0xfffffe000b868940"
      and anchors["iphone18,4-24A437"]["allproc"] == "0xfffffe000b7f8840",
      "iPhone 18 allproc anchors are present")

duo = text(SRC / "Access/Terminus/Engine/Sources/KRW/duo_milestone.m")
check("fallback=no-ptrauth" in duo and "BOOL localPACSigning" in duo,
      "RemoteCall keeps the canonical NO_PTRAUTH path without a local PAC signer")
check("if (localPACSigning) {" in duo,
      "PAC signer preparation is gated on local PAC signing")
check("--rc-worker-getpid-preflight requires local PAC signing" in duo,
      "the local-PAC-only preflight stays guarded")

kutils = text(SRC / "Access/Terminus/Kernel/kutils.m")
check("terminusActive ? kread_ptr(proc + off_proc_p_list_le_next)" in kutils
      and "terminusActive ? kread_ptr(proc + off_proc_p_list_le_prev)" in kutils,
      "Terminus process walks use pointer-aware list decoding")

sbx_h = text(SRC / "Access/Terminus/Kernel/terminus_sbx.h")
sbx = text(SRC / "Access/Terminus/Kernel/terminus_sbx.m")
wrappers_h = text(SRC / "Access/Terminus/SamaeTerminusTweaks.h")
wrappers = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
check("bool terminus_sbx_grant_path" in sbx_h
      and "bool terminus_sbx_grant_path" in sbx
      and "SamaeTerminusGrantPath" in wrappers_h
      and "SamaeTerminusGrantPath" in wrappers,
      "per-path Terminus sandbox grants are exposed")

flags = text(SRC / "Access/Terminus/SamaeTerminusFileFlags.swift")
three_app = text(SRC / "Access/Terminus/UI/ThreeAppBypassTool.swift")
check("UF_IMMUTABLE" in flags and "UF_APPEND" in flags
      and "SamaeTerminusFileFlags" in three_app,
      "3-App Bypass clears and restores immutable/append flags")
check("SamaeTerminusGrantPath" in three_app
      and "SamaeTerminusSetFileOwner" in three_app
      and "SamaeTerminusSetFileMode" in three_app,
      "3-App Bypass uses per-path access and restores owner/mode")

hotd0g = text(SRC / "Core/Hotd0g.swift")
profile_store = text(SRC / "Core/ProfileStore.swift")
check("terminusSystemGroupRoot" in hotd0g and "SamaeTerminusGrantPath" in hotd0g
      and "grantTerminusSystemGroupPath" in hotd0g,
      "SystemGroup paths get a per-path Terminus grant")
check("withFileLocksCleared" in profile_store
      and profile_store.count("withFileLocksCleared([directory") >= 4,
      "configuration-profile and footnote writes clear and restore lock flags")

one_shot = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusOneShotTweaks.m")
check('kDSHomeTapKey = "SamaeTerminusDoubleTapLockHomeScreen"' in one_shot
      and "ds_install_home_tap" in one_shot
      and "ds_remove_page_catchers" in one_shot,
      "Double-Tap to Lock uses the whole-Home-Screen gesture with page fallback")

sb_customizer = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusSBCustomizer.m")
check("resolve_dock_list_view" in sb_customizer
      and "patch_dock_layout_cfg" in sb_customizer
      and "patch_all_scene_floating_docks" in sb_customizer,
      "SBCustomizer includes the iPhone Duo floating-Dock fix")
check(len(re.findall(r'resolve_dock_list_view\(mgr, iconCtrl\)', sb_customizer)) >= 5,
      "Dock actions resolve the Dock through the version-tolerant helper")

project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.13"' in project
      and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
check("## 3.5 (2026-12-30)" in text(ROOT / "CHANGELOG.md"),
      "CHANGELOG has the 3.5 entry")

changelog = json.loads(text(SRC / "Resources/changelog.json"))
release = next((v for v in changelog["versions"] if v["version"] == "3.5"), None)
check(release is not None and "Version **3.5 (19)**" in release["notes"],
      "in-app release history has the 3.5 build")

brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
new_notes = release["notes"] if release else ""
check(not brand.search(new_notes), "in-app 3.5 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
