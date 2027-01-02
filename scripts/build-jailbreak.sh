#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
#
# Build the separate SamaeJB app and package the same binary for:
#   rootless   /var/jb/Applications, Architecture: iphoneos-arm64
#   roothide   unprefixed Applications/, Architecture: iphoneos-arm64e
#   trollstore Payload/SamaeJB.app in a .tipa
#
# The target is compiled with SAMAESP_JAILBREAK, so it never starts Terminus,
# the hotd0g helper/carrier or Splork. It is signed below with the direct
# jailbreak/TrollStore entitlements.
#
# Usage:
#   ./scripts/build-jailbreak.sh [rootless|roothide|trollstore|all]
#
# Environment overrides:
#   MARKETING_VERSION, JAILBREAK_OUTPUT_DIR, JAILBREAK_DERIVED_DATA_PATH,
#   DERIVED_DATA_PATH

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

FORMATS="${1:-all}"
case "$FORMATS" in
  rootless|roothide|trollstore|all) ;;
  *)
    echo "usage: $0 [rootless|roothide|trollstore|all]" >&2
    exit 64
    ;;
esac

VERSION="${MARKETING_VERSION:-$(grep -m1 'MARKETING_VERSION:' project.yml | awk '{print $2}' | tr -d '"')}"
VERSION="${VERSION:-0.1.0}"
case "$VERSION" in
  *[!0-9A-Za-z.+:~_-]*|'')
    echo "Invalid MARKETING_VERSION: $VERSION" >&2
    exit 64
    ;;
esac

OUTPUT_DIR="${JAILBREAK_OUTPUT_DIR:-$ROOT/build}"
DERIVED_DATA_PATH="${JAILBREAK_DERIVED_DATA_PATH:-${DERIVED_DATA_PATH:-$ROOT/build/JailbreakDerivedData}}"
case "$OUTPUT_DIR" in /*) ;; *) OUTPUT_DIR="$ROOT/$OUTPUT_DIR" ;; esac
case "$DERIVED_DATA_PATH" in /*) ;; *) DERIVED_DATA_PATH="$ROOT/$DERIVED_DATA_PATH" ;; esac

for tool in xcodebuild xcrun ldid dpkg-deb zip python3; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing required tool: $tool" >&2
    exit 69
  fi
done

if command -v xcodegen >/dev/null 2>&1; then
  xcodegen generate >/dev/null
fi

echo "Building Samae JB $VERSION (rootless, RootHide and TrollStore packaging)"

# Keep the generated JavaScript and per-app engines in sync with their source
# files, as the normal IPA build does.
if [ -f tools/make_source.py ] && [ -d source ]; then
  python3 tools/make_source.py source --inline \
    Sources/Access/SamaeNative/runtime/default_source.json >/dev/null
fi
if [ -f tools/make_app_engine.py ]; then
  python3 tools/make_app_engine.py >/dev/null
fi

xcodebuild -project Samae.xcodeproj -scheme SamaeJB \
  -configuration Release -sdk iphoneos ARCHS=arm64e \
  -destination 'generic/platform=iOS' \
  -derivedDataPath "$DERIVED_DATA_PATH" \
  -parallelizeTargets -quiet \
  MARKETING_VERSION="$VERSION" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
  SWIFT_COMPILATION_MODE="${SWIFT_COMPILATION_MODE:-incremental}" \
  COMPILER_INDEX_STORE_ENABLE=NO \
  DEBUG_INFORMATION_FORMAT="${DEBUG_INFORMATION_FORMAT:-dwarf}" \
  build

BUILT_APP="$DERIVED_DATA_PATH/Build/Products/Release-iphoneos/SamaeJB.app"
if [ ! -d "$BUILT_APP" ]; then
  echo "Build produced no app at $BUILT_APP" >&2
  exit 1
fi

plist_value() {
  /usr/libexec/PlistBuddy -c "Print :$2" "$1/Info.plist"
}

if [ "$(plist_value "$BUILT_APP" CFBundleIdentifier)" != "com.hitori.samae.jb" ] \
   || [ "$(plist_value "$BUILT_APP" CFBundleDisplayName)" != "Samae JB" ] \
   || [ "$(plist_value "$BUILT_APP" CFBundleShortVersionString)" != "$VERSION" ]; then
  echo "SamaeJB identity/version verification failed in $BUILT_APP" >&2
  exit 65
fi

BUILT_WIDGET="$BUILT_APP/PlugIns/SamaeJBWidgets.appex"
if [ ! -d "$BUILT_WIDGET" ] \
   || [ "$(plist_value "$BUILT_WIDGET" CFBundleIdentifier)" != "com.hitori.samae.jb.Widgets" ] \
   || [ "$(plist_value "$BUILT_WIDGET" CFBundleDisplayName)" != "Samae JB" ]; then
  echo "Samae JB widget verification failed at $BUILT_WIDGET" >&2
  exit 65
fi

APP_ARCHS="$(lipo -archs "$BUILT_APP/SamaeJB")"
case " $APP_ARCHS " in
  *" arm64e "*) ;;
  *)
  echo "Samae JB executable is not arm64e" >&2
  exit 65
  ;;
esac
if [ ! -f "$BUILT_APP/PingFangUI-names.json" ]; then
  echo "PingFangUI-names.json is missing from the jailbreak app" >&2
  exit 65
fi

WORK="$(mktemp -d "${TMPDIR:-/tmp}/samae-jb.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

# ldid-sign a disposable copy. The original Xcode product remains available for
# inspection; the normal IPA build and the jailbreak packages never share a
# signature.
SIGNED_APP="$WORK/SamaeJB.app"
/usr/bin/ditto "$BUILT_APP" "$SIGNED_APP"
chmod -R u+w "$SIGNED_APP"
rm -rf "$SIGNED_APP/_CodeSignature"
rm -f "$SIGNED_APP/embedded.mobileprovision"
SIGNED_WIDGET="$SIGNED_APP/PlugIns/SamaeJBWidgets.appex"
rm -rf "$SIGNED_WIDGET/_CodeSignature"
rm -f "$SIGNED_WIDGET/embedded.mobileprovision"

# Build the small one-shot root helper outside Xcode. It is used only when a
# direct write fails with EACCES/EPERM on a root-owned data-volume file.
ROOT_HELPER_SOURCE="$ROOT/Jailbreak/RootHelper/main.c"
ROOT_HELPER_ENTITLEMENTS="$ROOT/Jailbreak/RootHelper/SamaeRootHelper.entitlements"
if [ ! -f "$ROOT_HELPER_SOURCE" ] || [ ! -f "$ROOT_HELPER_ENTITLEMENTS" ]; then
  echo "The Samae JB root helper inputs are missing" >&2
  exit 66
fi
xcrun --sdk iphoneos clang \
  -arch arm64e -miphoneos-version-min=26.0 -O2 \
  -Wall -Wextra -Werror \
  -o "$WORK/SamaeRootHelper" "$ROOT_HELPER_SOURCE"
if ! lipo -archs "$WORK/SamaeRootHelper" | grep -qw arm64e; then
  echo "SamaeRootHelper is not arm64e" >&2
  exit 65
fi
mkdir -p "$SIGNED_APP/Helpers"
/usr/bin/ditto "$WORK/SamaeRootHelper" "$SIGNED_APP/Helpers/SamaeRootHelper"
chmod 0755 "$SIGNED_APP/Helpers/SamaeRootHelper"
ldid -S"$ROOT_HELPER_ENTITLEMENTS" -Cadhoc "$SIGNED_APP/Helpers/SamaeRootHelper"

ldid -S"$ROOT/Sources/Widgets/SamaeJBWidgets.entitlements" -Cadhoc \
  "$SIGNED_WIDGET/SamaeJBWidgets"
ldid -S"$ROOT/SamaeJB.entitlements" -Cadhoc "$SIGNED_APP/SamaeJB"

python3 - "$SIGNED_APP/SamaeJB" "$SIGNED_WIDGET/SamaeJBWidgets" \
  "$SIGNED_APP/Helpers/SamaeRootHelper" \
  "$ROOT/SamaeJB.entitlements" "$ROOT/Sources/Widgets/SamaeJBWidgets.entitlements" \
  "$ROOT_HELPER_ENTITLEMENTS" <<'PY'
import plistlib
import subprocess
import sys

def signed_entitlements(path):
    raw = subprocess.check_output(["ldid", "-e", path])
    return plistlib.loads(raw)

app, widget, helper, app_expected, widget_expected, helper_expected = sys.argv[1:7]
app_signed = signed_entitlements(app)
widget_signed = signed_entitlements(widget)
helper_signed = signed_entitlements(helper)
if app_signed != plistlib.load(open(app_expected, "rb")):
    raise SystemExit("SamaeJB signed entitlements differ from SamaeJB.entitlements")
if widget_signed != plistlib.load(open(widget_expected, "rb")):
    raise SystemExit("SamaeJBWidgets signed entitlements differ from its entitlements")
if helper_signed != plistlib.load(open(helper_expected, "rb")):
    raise SystemExit("SamaeRootHelper signed entitlements differ from its entitlements")
for key in ("platform-application", "com.apple.private.security.no-sandbox",
            "com.apple.private.security.storage.AppBundles",
            "com.apple.private.security.storage.AppDataContainers"):
    if app_signed.get(key) is not True:
        raise SystemExit(f"SamaeJB is missing {key}")
    if widget_signed.get(key) is not True:
        raise SystemExit(f"SamaeJBWidgets is missing {key}")
if "com.apple.private.security.no-container" in app_signed:
    raise SystemExit("SamaeJB must keep its app container")
if app_signed.get("com.apple.security.application-groups") != ["group.com.hitori.samae.jb"]:
    raise SystemExit("SamaeJB app group is wrong")
if widget_signed.get("com.apple.security.application-groups") != ["group.com.hitori.samae.jb"]:
    raise SystemExit("SamaeJBWidgets app group is wrong")
if app_signed.get("com.apple.private.persona-mgmt") is not True:
    raise SystemExit("SamaeJB is missing com.apple.private.persona-mgmt")
if "com.apple.private.persona-mgmt" in helper_signed:
    raise SystemExit("SamaeRootHelper must not carry persona management itself")
print("Verified ldid entitlements for SamaeJB, SamaeJBWidgets and SamaeRootHelper")
PY

PACKAGE_ID="com.hitori.samae.jb"
CONTROL_TEMPLATE="$ROOT/Packaging/DEBIAN/control.in"
POSTINST_TEMPLATE="$ROOT/Packaging/DEBIAN/postinst.in"
POSTRM_TEMPLATE="$ROOT/Packaging/DEBIAN/postrm.in"

write_debian_metadata() {
  local stage="$1"
  local flavor="$2"
  local architecture="$3"
  local prefix="$4"
  local app_path="$5"
  local installed_size="$6"
  local debian="$stage/DEBIAN"
  mkdir -p "$debian"
  sed \
    -e "s|@PACKAGE_ID@|$PACKAGE_ID|g" \
    -e "s|@VERSION@|$VERSION|g" \
    -e "s|@ARCHITECTURE@|$architecture|g" \
    -e "s|@FLAVOR@|$flavor|g" \
    -e "s|@INSTALLED_SIZE@|$installed_size|g" \
    "$CONTROL_TEMPLATE" > "$debian/control"
  sed \
    -e "s|@PREFIX@|$prefix|g" \
    -e "s|@APP_PATH@|$app_path|g" \
    "$POSTINST_TEMPLATE" > "$debian/postinst"
  sed -e "s|@PREFIX@|$prefix|g" "$POSTRM_TEMPLATE" > "$debian/postrm"
  chmod 0644 "$debian/control"
  chmod 0755 "$debian/postinst" "$debian/postrm"
  sh -n "$debian/postinst"
  sh -n "$debian/postrm"
}

verify_deb() {
  local deb="$1"
  local architecture="$2"
  local app_path="$3"
  local expected_line="${app_path#/}"
  if [ "$(dpkg-deb -f "$deb" Package)" != "$PACKAGE_ID" ] \
     || [ "$(dpkg-deb -f "$deb" Version)" != "$VERSION" ] \
     || [ "$(dpkg-deb -f "$deb" Architecture)" != "$architecture" ]; then
    echo "Package metadata verification failed for $deb" >&2
    exit 65
  fi
  local listed
  listed="$(dpkg-deb --contents "$deb")"
  if ! printf '%s\n' "$listed" | grep -F "./$expected_line/SamaeJB" >/dev/null; then
    echo "Package payload verification failed for $deb" >&2
    exit 65
  fi
  if ! printf '%s\n' "$listed" | grep -F "SamaeJB.app/PlugIns/SamaeJBWidgets.appex/SamaeJBWidgets" >/dev/null; then
    echo "Widget payload verification failed for $deb" >&2
    exit 65
  fi
  if ! printf '%s\n' "$listed" | grep -F "./$expected_line/Info.plist" >/dev/null; then
    echo "Package Info.plist verification failed for $deb" >&2
    exit 65
  fi
  if ! printf '%s\n' "$listed" | grep -F "./$expected_line/Helpers/SamaeRootHelper" >/dev/null; then
    echo "Root helper payload verification failed for $deb" >&2
    exit 65
  fi
}

package_rootless() {
  local stage="$WORK/stage-rootless"
  mkdir -p "$stage/var/jb/Applications"
  /usr/bin/ditto "$SIGNED_APP" "$stage/var/jb/Applications/SamaeJB.app"
  local size
  size="$(du -sk "$stage" | awk '{print $1}')"
  write_debian_metadata "$stage" "rootless" "iphoneos-arm64" "/var/jb" \
    "/var/jb/Applications/SamaeJB.app" "$size"
  local output="$OUTPUT_DIR/SamaeJB_${VERSION}_rootless_iphoneos-arm64.deb"
  mkdir -p "$OUTPUT_DIR"
  rm -f "$output"
  dpkg-deb --root-owner-group -Zxz -b "$stage" "$output" >/dev/null
  verify_deb "$output" "iphoneos-arm64" "/var/jb/Applications/SamaeJB.app"
  echo "Rootless package: $output"
  shasum -a 256 "$output"
}

package_roothide() {
  local stage="$WORK/stage-roothide"
  local installed="$stage/Applications/SamaeJB.app"
  mkdir -p "$stage/Applications"
  /usr/bin/ditto "$SIGNED_APP" "$installed"
  # RootHide's loader resolves @loader_path/.jbroot to the randomized current
  # bootstrap. Relative links survive a re-jailbreak; RootHide's dpkg normally
  # creates them too, and keeps an existing valid link.
  ln -s ../.. "$installed/.jbroot"
  ln -s ../../../.. "$installed/PlugIns/SamaeJBWidgets.appex/.jbroot"
  ln -s ../../.. "$installed/Helpers/.jbroot"
  local size
  size="$(du -sk "$stage" | awk '{print $1}')"
  write_debian_metadata "$stage" "roothide" "iphoneos-arm64e" "" \
    "/Applications/SamaeJB.app" "$size"
  local output="$OUTPUT_DIR/SamaeJB_${VERSION}_roothide_iphoneos-arm64e.deb"
  mkdir -p "$OUTPUT_DIR"
  rm -f "$output"
  dpkg-deb --root-owner-group -Zxz -b "$stage" "$output" >/dev/null
  verify_deb "$output" "iphoneos-arm64e" "/Applications/SamaeJB.app"
  listed="$(dpkg-deb --contents "$output")"
  if ! printf '%s\n' "$listed" | grep -F "SamaeJB.app/.jbroot -> ../.." >/dev/null; then
    echo "RootHide app loader link verification failed for $output" >&2
    exit 65
  fi
  if ! printf '%s\n' "$listed" | grep -F "SamaeJBWidgets.appex/.jbroot -> ../../../.." >/dev/null; then
    echo "RootHide widget loader link verification failed for $output" >&2
    exit 65
  fi
  if ! printf '%s\n' "$listed" | grep -F "SamaeJB.app/Helpers/.jbroot -> ../../.." >/dev/null; then
    echo "RootHide helper loader link verification failed for $output" >&2
    exit 65
  fi
  echo "RootHide package: $output"
  shasum -a 256 "$output"
}

package_trollstore() {
  local stage="$WORK/stage-trollstore"
  mkdir -p "$stage/Payload"
  /usr/bin/ditto "$SIGNED_APP" "$stage/Payload/SamaeJB.app"
  local output="$OUTPUT_DIR/SamaeJB_${VERSION}_TrollStore.tipa"
  mkdir -p "$OUTPUT_DIR"
  rm -f "$output"
  (cd "$stage" && zip -qry "$output" Payload)
  local listing
  listing="$(unzip -Z1 "$output")"
  if ! printf '%s\n' "$listing" | grep -F "Payload/SamaeJB.app/Info.plist" >/dev/null; then
    echo "TrollStore archive verification failed for $output" >&2
    exit 65
  fi
  echo "TrollStore package: $output"
  shasum -a 256 "$output"
}

if [ "$FORMATS" = "all" ]; then
  package_rootless
  package_roothide
  package_trollstore
else
  "package_$FORMATS"
fi
