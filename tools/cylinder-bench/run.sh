#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Build and run the real Cylinder recorder in a booted iOS Simulator.
# No device is used. Pass a simulator UUID in SIM_DEVICE (default: booted).
set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
TWEAKS="$ROOT/Sources/Access/Terminus/Tweaks"
DEVICE=${SIM_DEVICE:-booted}
SDK_VERSION=$(xcrun --sdk iphonesimulator --show-sdk-version)
SDK=$(xcrun --sdk iphonesimulator --show-sdk-path)

if [ ! -f "$TWEAKS/CylinderScripts.json" ]; then
    echo "CylinderScripts.json is missing" >&2
    exit 1
fi

WORK=$(mktemp -d "${TMPDIR:-/tmp}/cylbench.XXXXXX")
APP="$WORK/CylBench.app"
mkdir -p "$APP"
cp "$TWEAKS/CylinderScripts.json" "$APP/CylinderScripts.json"
cat > "$APP/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>CylBench</string>
<key>CFBundleIdentifier</key><string>com.hitori.cylbench</string>
<key>CFBundleName</key><string>CylBench</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>CFBundleVersion</key><string>1</string>
</dict></plist>
PLIST

# The Lua sources do not contain spaces, so the array split is safe here.
# shellcheck disable=SC2207
LUA=($(find "$TWEAKS/Cylinder/Lua" -maxdepth 1 -name '*.c' | sort))
clang -target "arm64-apple-ios${SDK_VERSION}-simulator" -isysroot "$SDK" \
    -fobjc-arc -O2 -DLUA_USE_IOS ${CYL_CFLAGS:-} \
    -I "$TWEAKS" -I "$TWEAKS/Cylinder/Lua" \
    -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics \
    "$HERE/main.m" "$TWEAKS/SamaeTerminusCylinderRecorder.m" "${LUA[@]}" \
    -o "$APP/CylBench"
codesign -f -s - "$APP" >/dev/null 2>&1

set +e
xcrun simctl spawn "$DEVICE" "$APP/CylBench" | tee "$WORK/result.log"
STATUS=${PIPESTATUS[0]}
set -e
echo "result log: $WORK/result.log"
exit "$STATUS"
