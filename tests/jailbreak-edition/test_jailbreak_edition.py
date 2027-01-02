#!/usr/bin/env python3
"""Static checks for the separate SamaeJB jailbreak edition.

The edition is a different app target (not just a differently-named IPA) so
rootless jailbreaks, RootHide and TrollStore can install it alongside normal
Samae and use direct filesystem access instead of Terminus/hotd0g/Splork.
No device operations are part of this suite.
"""

import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


project = text(ROOT / "project.yml")
info = text(ROOT / "Info.plist")
widget_info = text(SRC / "Widgets/Info.plist")
entitlements = text(ROOT / "SamaeJB.entitlements")
widget_entitlements = text(SRC / "Widgets/SamaeJBWidgets.entitlements")
helper_source = text(ROOT / "Jailbreak/RootHelper/main.c")
helper_entitlements = text(ROOT / "Jailbreak/RootHelper/SamaeRootHelper.entitlements")
helper_access = text(SRC / "Core/SamaeJailbreakRootAccess.m")
model = text(SRC / "App/AppModel.swift")
access = text(SRC / "Access/Terminus/SamaeTerminusAccess.swift")
hotd0g = text(SRC / "Core/Hotd0g.swift")
mcm = text(SRC / "Core/MCMExploit.swift")
settings = text(SRC / "App/SettingsView.swift")
icons = text(SRC / "App/IconThemeTool.swift")
liquid = text(SRC / "App/LiquidGlassTool.swift")
terminus_notice = text(SRC / "Access/Terminus/UI/SamaeTerminusSpringBoardTweaksTools.swift")
font_store = text(SRC / "Access/Terminus/UI/SamaeFontStoreView.swift")
source_manager = text(SRC / "SamaeStudio/Helpers/AppSourceManager.swift")
widgets = text(SRC / "Widgets/SamaeWidgets.swift")
builder = text(ROOT / "scripts/build-jailbreak.sh")
control = text(ROOT / "Packaging/DEBIAN/control.in")
postinst = text(ROOT / "Packaging/DEBIAN/postinst.in")
postrm = text(ROOT / "Packaging/DEBIAN/postrm.in")
readme = text(ROOT / "README.md")
changelog = text(ROOT / "CHANGELOG.md")
workflow = text(ROOT / ".github/workflows/build.yml")
release_notes = json.loads(text(SRC / "Resources/changelog.json"))

# ---------------------------------------------------------------------------
# Separate target and identity
# ---------------------------------------------------------------------------
jb_target = project[project.index("  SamaeJB:"):project.index("  SamaeWidgets:", project.index("  SamaeJB:"))]
jb_widget = project[project.index("  SamaeJBWidgets:"):project.index("schemes:", project.index("  SamaeJBWidgets:"))]
schemes = project[project.index("schemes:"):]
check("PRODUCT_NAME: SamaeJB" in jb_target
      and "PRODUCT_BUNDLE_IDENTIFIER: com.hitori.samae.jb" in jb_target
      and "INFOPLIST_FILE: Info.plist" in jb_target
      and "CODE_SIGN_ENTITLEMENTS: SamaeJB.entitlements" in jb_target
      and 'SAMAESP_DISPLAY_NAME: "Samae JB"' in jb_target
      and "SWIFT_ACTIVE_COMPILATION_CONDITIONS: SAMAESP_JAILBREAK" in jb_target
      and "PRODUCT_MODULE_NAME: Samae" in jb_target,
      "SamaeJB is a separate Samae JB bundle/display target with its own jailbreak condition")
check("- target: SamaeJBWidgets" in jb_target
      and "PRODUCT_NAME: SamaeJBWidgets" in jb_widget
      and "PRODUCT_BUNDLE_IDENTIFIER: com.hitori.samae.jb.Widgets" in jb_widget
      and 'SAMAESP_DISPLAY_NAME: "Samae JB"' in jb_widget
      and "SWIFT_ACTIVE_COMPILATION_CONDITIONS: WIDGET_EXTENSION SAMAESP_JAILBREAK" in jb_widget
      and "CODE_SIGN_ENTITLEMENTS: Sources/Widgets/SamaeJBWidgets.entitlements" in jb_widget,
      "the jailbreak widget has its own bundle ID, display name and direct-access signature")
check("  SamaeJB:\n    build:" in schemes
      and "SamaeJB: all" in schemes and "SamaeJBWidgets: all" in schemes,
      "the SamaeJB scheme builds and embeds both targets")
check("<string>$(SAMAESP_DISPLAY_NAME)</string>" in info
      and "<string>$(SAMAESP_DISPLAY_NAME)</string>" in widget_info
      and "SAMAESP_DISPLAY_NAME: Samae" in project,
      "display names come from a build setting so the normal IPA keeps the name Samae")
check("SamaeJailbreak.isJailbreakEdition ? \"Samae JB\" : \"Samae\"" in text(SRC / "App/Brand.swift"),
      "in-app branding follows the jailbreak edition")

# ---------------------------------------------------------------------------
# Direct access entitlements and no exploit fallback
# ---------------------------------------------------------------------------
for key in ("platform-application", "com.apple.private.security.storage.AppBundles",
            "com.apple.private.security.storage.AppDataContainers",
            "com.apple.private.security.no-sandbox"):
    check(f"<key>{key}</key>\n\t<true/>" in entitlements
          and f"<key>{key}</key>\n\t<true/>" in widget_entitlements,
          f"both jailbreak binaries declare {key}")
check("com.apple.private.security.no-container" not in entitlements
      and "com.apple.private.security.no-container" not in widget_entitlements
      and "SamaeJB must keep its app container" in builder,
      "the jailbreak edition keeps normal app containers")
check("group.com.hitori.samae.jb" in entitlements
      and "group.com.hitori.samae.jb" in widget_entitlements
      and "group.com.hitori.samae.jb" in builder,
      "the separate edition and widget use their own App Group")
check("H11ANEInDirectPathClient" not in entitlements
      and "jb.pmap_cs_custom_trust" not in entitlements,
      "the edition does not request Terminus-only ANE/jailbreak-trust capabilities")
check("com.apple.private.persona-mgmt" in entitlements
      and "com.apple.private.persona-mgmt" not in widget_entitlements
      and "com.apple.private.persona-mgmt" not in helper_entitlements
      and "com.apple.private.persona-mgmt" in builder,
      "only the app gets persona management; the widget and helper do not")
access_is_supported = access[access.index("static var isSupported: Bool {"):access.index("static var requiresManualStart")]
check("#if SAMAESP_JAILBREAK" in access_is_supported
      and "return false" in access_is_supported
      and "return terminus_os_supported()" in access_is_supported,
      "the jailbreak target always reports Terminus unavailable")
check("static func forceEstablishAccess() -> Bool {" in model
      and model.index("#if SAMAESP_JAILBREAK", model.index("static func forceEstablishAccess")) <
      model.index("return Hotd0g.isUnsandboxed", model.index("static func forceEstablishAccess")),
      "jailbreak access establishment is direct-only")
check("Samae JB uses direct filesystem access; Terminus, hotd0g and Splork are disabled" in model
      and "await prepareHotd0gAccess()" in model
      and model.index("Samae JB uses direct filesystem access") <
      model.index("await prepareHotd0gAccess()", model.index("Samae JB uses direct filesystem access")),
      "launch handles the jailbreak edition before the Terminus/hotd0g branches")
direct_test = model[model.index("private func testJailbreakAccess()"):model.index("/// Grants a few representative paths")]
check("Hotd0g.connect" not in direct_test
      and "Hotd0g.grant" not in direct_test
      and "Hotd0g.carrier" not in direct_test
      and "MCMExploit.acquireAutoToken" not in direct_test
      and "SamaeTerminusAccess.ensureAccess" not in direct_test
      and "prepareHotd0gAccess" not in direct_test,
      "the jailbreak Test Access path never starts the helper, carrier, Terminus or Splork")
check("private func testJailbreakAccess()" in model
      and "Access method: direct filesystem access (jailbreak or TrollStore)." in model
      and "MCMExploit.readMobileGestalt()" in model
      and "SamaeJailbreakRootProbe(&helperError)" in model
      and 'check(L("Root helper")' in model,
      "Test Access reports both direct access and the one-shot root helper")
check("Samae JB needs direct filesystem access; no-sandbox is not active" in mcm
      and "return false" in mcm[mcm.index("#if SAMAESP_JAILBREAK"):mcm.index("#endif", mcm.index("#if SAMAESP_JAILBREAK"))],
      "MobileGestalt fails closed instead of running Splork when no-sandbox is missing")
require = hotd0g[hotd0g.index("private static func requireDirectAccess()"):hotd0g.index("static func hasTokenCoverage")]
check("private static func requireDirectAccess()" in hotd0g
      and "#if SAMAESP_JAILBREAK" in require
      and "throw Hotd0gError.access" in require,
      "the helper wrapper enforces direct access in jailbreak builds")
grant = hotd0g[hotd0g.index("static func grant(_ path: String)"):hotd0g.index("private static func helperInterruption")]
check("try requireDirectAccess()" in grant and "return" in grant
      and "ensureTerminus(for: path" not in grant[grant.index("#if SAMAESP_JAILBREAK"):grant.index("#endif")],
      "file grants take the direct fast path and never call Terminus in the jailbreak target")
check("if isUnsandboxed { return true }" in hotd0g[hotd0g.index("static func connect()"):hotd0g.index("static func grant(")],
      "direct access reports a connected route without XPC")
check("SamaeJailbreakRootWrite(path, data, false" in hotd0g
      and "SamaeJailbreakRootWrite(path, data, true" in hotd0g
      and "SamaeJailbreakRootRemove(path" in hotd0g
      and hotd0g.count("openError == EACCES || openError == EPERM") >= 2,
      "protected direct writes and removals fall back to the bundled one-shot root helper")

# ---------------------------------------------------------------------------
# UI and identity consistency
# ---------------------------------------------------------------------------
check("if SamaeJailbreak.isJailbreakEdition {" in settings
      and "Direct Access Unavailable" in settings
      and "never starts Terminus, the hotd0g helper or Splork" in settings
      and "if !SamaeJailbreak.isJailbreakEdition {" in settings,
      "Settings shows a direct-access row and hides helper-only controls")
check("if SamaeTerminusAccess.isSupported, experimentalAvailable {" in settings,
      "Experimental Terminus is also gated by the Terminus support predicate")
check("SamaeJailbreak.isJailbreakEdition" in icons
      and "does not use the hotd0g helper" in icons
      and "SamaeJailbreak.accessUnavailableMessage" in liquid,
      "icon and other access errors use jailbreak-specific guidance")
check("Unavailable in Samae JB" in terminus_notice
      and "SamaeJailbreak.terminusOnlyFeatureMessage" in terminus_notice
      and "Unavailable in Samae JB" in font_store
      and "SamaeJailbreak.terminusOnlyFeatureShortMessage" in font_store
      and "Start Terminus on iOS 27.0–27.2.1 before applying a font" in font_store,
      "Terminus-only font and SnowBoard screens stay clearly marked unavailable instead of offering a start button")
check("if SamaeJailbreak.isJailbreakEdition {" in source_manager
      and "Update Samae JB from your package manager or TrollStore." in source_manager,
      "the separate edition does not offer the normal IPA as its updater")
check('identifier.hasSuffix(".Widgets")' in widgets
      and "samaeControlKindPrefix + \".ClearBadgesAndRespringControl\"" in widgets
      and "samaeControlKindPrefix + \".ClearBadgesControl\"" in widgets
      and "samaeControlKindPrefix + \".RefreshSpringBoardControl\"" in widgets,
      "control widget kinds are namespaced by bundle ID so both apps can coexist")

# ---------------------------------------------------------------------------
# Rootless, RootHide and TrollStore packaging
# ---------------------------------------------------------------------------
check("FORMATS=\"${1:-all}\"" in builder
      and "package_rootless" in builder
      and "package_roothide" in builder
      and "package_trollstore" in builder
      and 'if [ "$FORMATS" = "all" ]' in builder,
      "the builder produces all three formats from one SamaeJB build")
check("-scheme SamaeJB" in builder
      and "ARCHS=arm64e" in builder
      and "SamaeJBWidgets" in builder
      and "PingFangUI-names.json" in builder,
      "the builder compiles the arm64e app and embeds/validates the widget and font resource")
check("ldid -S\"$ROOT/Sources/Widgets/SamaeJBWidgets.entitlements\" -Cadhoc" in builder
      and "ldid -S\"$ROOT/SamaeJB.entitlements\" -Cadhoc" in builder
      and builder.index("SamaeJBWidgets.entitlements") < builder.index("SamaeJB.entitlements"),
      "ldid signs the nested widget before the app with the jailbreak entitlements")
check("com.apple.private.security.no-sandbox" in builder
      and "com.apple.private.security.no-container" in builder
      and "ldid\", \"-e\"" in builder.replace("\\", ""),
      "packaging verifies the signed no-sandbox entitlements and container behavior")
check('PACKAGE_ID="com.hitori.samae.jb"' in builder
      and 'Package: @PACKAGE_ID@' in control
      and "Name: Samae JB" in control
      and "Version: @VERSION@" in control
      and "Architecture: @ARCHITECTURE@" in control
      and "Depends: firmware (>= 26.0), uikittools" in control,
      "Debian metadata uses the Samae JB package id, version and firmware/uikittools dependencies")
check('write_debian_metadata "$stage" "rootless" "iphoneos-arm64" "/var/jb"' in builder
      and '"$stage/var/jb/Applications"' in builder
      and '"/var/jb/Applications/SamaeJB.app"' in builder,
      "the rootless payload is /var/jb/Applications/SamaeJB.app with iphoneos-arm64")
check('write_debian_metadata "$stage" "roothide" "iphoneos-arm64e" ""' in builder
      and 'local installed="$stage/Applications/SamaeJB.app"' in builder
      and '"/Applications/SamaeJB.app"' in builder
      and 'ln -s ../.. "$installed/.jbroot"' in builder
      and 'ln -s ../../../.. "$installed/PlugIns/SamaeJBWidgets.appex/.jbroot"' in builder
      and 'ln -s ../../.. "$installed/Helpers/.jbroot"' in builder,
      "the RootHide payload is unprefixed with iphoneos-arm64e and loader links")
check("dpkg-deb --root-owner-group -Zxz -b" in builder
      and "verify_deb" in builder
      and "grep -F \"SamaeJB.app/.jbroot -> ../..\"" in builder
      and "unzip -Z1" in builder,
      "the builder validates both Debian layouts and the TrollStore archive")
check('"$stage/Payload"' in builder
      and 'Payload/SamaeJB.app/Info.plist' in builder
      and 'output="$OUTPUT_DIR/SamaeJB_${VERSION}_TrollStore.tipa"' in builder,
      "TrollStore output is a .tipa containing Payload/SamaeJB.app")
check('"$UICACHE" -p "$APP_PATH"' in postinst
      and '"$UICACHE" -u com.hitori.samae.jb' in postrm
      and "@APP_PATH@" in postinst
      and "@PREFIX@" in postinst,
      "maintainer scripts use the installed path to register and unregister the app")

# ---------------------------------------------------------------------------
# One-shot root helper for root-owned data-volume files
# ---------------------------------------------------------------------------
check("parentIsSamaeJB" in helper_source
      and "KERN_PROCARGS2" in helper_source
      and "geteuid() != 0" in helper_source
      and "ROOT_HELPER_PARENT" in helper_source
      and "ROOT_HELPER_NOT_ROOT" in helper_source
      and "O_NOFOLLOW" in helper_source
      and "UF_IMMUTABLE" in helper_source
      and "maxInput" in helper_source
      and "Helpers/SamaeRootHelper" in helper_source
      and "/SamaeJB" in helper_source,
      "the root helper is parent-authenticated, root-only, bounded and preserves file flags")
check("SamaeRunRootHelperWithFallback" in helper_access
      and "posix_spawnattr_set_persona_np" in helper_access
      and "posix_spawnattr_set_persona_uid_np" in helper_access
      and "posix_spawnattr_set_persona_gid_np" in helper_access
      and "SamaeJailbreakRootWrite" in helper_access
      and "SamaeJailbreakRootRemove" in helper_access
      and "SamaeJailbreakRootProbe" in helper_access
      and "SIGPIPE" in helper_access,
      "the app launches the helper through the root persona with a setuid fallback")
check("Jailbreak/RootHelper/main.c" in builder
      and "xcrun --sdk iphoneos clang" in builder
      and "-arch arm64e" in builder
      and "-Wall -Wextra -Werror" in builder
      and "ldid -S\"$ROOT_HELPER_ENTITLEMENTS\" -Cadhoc" in builder
      and "Helpers/SamaeRootHelper" in builder
      and "persona-mgmt" in builder,
      "the jailbreak builder compiles, signs and verifies the one-shot helper")
check("chown 0:0 \"$APP_PATH/Helpers/SamaeRootHelper\"" in postinst
      and "chmod 4755 \"$APP_PATH/Helpers/SamaeRootHelper\"" in postinst,
      "the Debian configure step installs the setuid fallback without starting a daemon")

# ---------------------------------------------------------------------------
# Documentation, release notes and CI
# ---------------------------------------------------------------------------
check("## Jailbreak edition" in readme
      and "SamaeJB_3.9.13_rootless_iphoneos-arm64.deb" in readme
      and "SamaeJB_3.9.13_roothide_iphoneos-arm64e.deb" in readme
      and "SamaeJB_3.9.13_TrollStore.tipa" in readme
      and "One-shot root helper" in readme
      and "Helpers/SamaeRootHelper" in readme
      and "com.apple.private.persona-mgmt" in readme
      and "setuid-root" in readme,
      "README documents all three formats, their install locations and the one-shot root helper")
check("## 3.9.13 (2027-01-02)" in changelog
      and "Configuration Profiles" in changelog
      and "Root helper" in changelog
      and "setuid-root" in changelog
      and "Version **3.9.13 (48)**" in changelog,
      "CHANGELOG describes the 3.9.13 Profiles/root-helper fix and its build")
latest_notes = release_notes["versions"][0]
check(latest_notes["version"] == "3.9.13"
      and "Configuration Profiles" in latest_notes["notes"]
      and "root helper" in latest_notes["notes"]
      and "SamaeRootHelper" in latest_notes["notes"]
      and "persona-mgmt" in latest_notes["notes"]
      and latest_notes["items"],
      "in-app release notes cover the 3.9.13 Profiles/root-helper fix")
check("command -v dpkg-deb" in workflow
      and "command -v ldid" in workflow
      and "./scripts/build-jailbreak.sh all" in workflow
      and "Upload jailbreak package artifacts" in workflow
      and 'gh release upload "$TAG" "$IPA" "$ROOTLESS_DEB" "$ROOTHIDE_DEB" "$TIPA"' in workflow
      and "${{ steps.jailbreak.outputs.roothide }}" in workflow,
      "CI builds, uploads and publishes the IPA and all three jailbreak assets")
check("JAILBREAK_OUTPUT_DIR" in readme
      and "JAILBREAK_DERIVED_DATA_PATH" in readme
      and "./scripts/build-jailbreak.sh all" in readme
      and "compiles the arm64e helper" in readme
      and "requires `ldid` and `dpkg-deb`" in readme,
      "README documents local jailbreak builds and their overrides")

print("jailbreak edition checks passed" if ok else "jailbreak edition checks failed")
sys.exit(0 if ok else 1)
