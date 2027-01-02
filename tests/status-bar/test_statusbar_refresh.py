#!/usr/bin/env python3
"""Samae 3.7.3: status bar apply clears the live override domain, not just the file."""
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


store = text(SRC / "Core/StatusBarStore.swift")
archive = text(SRC / "Core/StatusBarArchive.swift")
tool = text(SRC / "App/StatusBarTool.swift")
live = text(SRC / "Core/SamaeStatusBarLive.m")
live_header = text(SRC / "Core/SamaeStatusBarLive.h")
terminus = text(SRC / "Access/Terminus/SamaeTerminusTweaks.m")
terminus_header = text(SRC / "Access/Terminus/SamaeTerminusTweaks.h")
bridge = text(SRC / "Access/CardFace-Bridging-Header.h")

# iOS 26 and 27 both use the archive. The old 27-only gate meant iOS 26
# devices wrote a blob SpringBoard no longer read, and it hid Hide Icons.
check("OperatingSystemVersion(majorVersion: 26, minorVersion: 0, patchVersion: 0)"
      in store, "StatusBarStore uses the archive route starting with iOS 26")
check("OperatingSystemVersion(majorVersion: 27" not in store,
      "StatusBarStore has no iOS 27-only archive gate left")
check("StatusBarOverrides.archive (iOS 26+)" in store,
      "status bar diagnostics report the iOS 26+ archive route")
check('if model.usesArchive {' in tool and 'Section(L("Hide Icons"))' in tool,
      "Hide Icons remains exposed through the archive capability")
check('config.hideBattery' in archive and 'mainBatteryEntry' in archive,
      "the archive writer still encodes the hidden battery entry")

# Cleanup has to replace the live domain. Deleting the archive alone cannot
# remove the old record systemstatusd holds in memory.
check("func apply(_ config: StatusBarConfig, log: (String) -> Void) throws -> Bool"
      in store, "StatusBarStore.apply returns whether the live domain synced")
check("func restore(log: (String) -> Void) throws -> Bool" in store
      and "func resetOverrides(log: (String) -> Void) throws -> Bool" in store,
      "restore and reset also return the live-sync result")
check("private func syncLiveOverride(archivePath: String?, archiveData: Data? = nil,\n                                  log:" in store,
      "a single live-domain sync helper serves apply, restore and reset")
check("SamaeStatusBarPublishLiveArchive(archivePath, &inAppError)" in store,
      "the store publishes the live override from inside Samae")
check("SamaeTerminusPublishStatusBarLiveArchive(archivePath, &terminusError)" in store
      and "SamaeTerminusAccess.shouldUseTerminus" in store,
      "the store falls back to SpringBoard's publisher through Terminus")
check("syncLiveOverride(archivePath: nil, log: log)" in store
      and "if !config.hasAnyArchiveOverride {" in store,
      "turning the last hide off clears the live domain")
check("flushStatusBarCaches(log: log)" in store
      and ".springboard, .globalPreferences, .uiKit, .systemStatus, .systemStatusUI" in store,
      "related cfprefsd domains are flushed after a status bar change")
check("live status-bar cache was not refreshed; a reboot is required" in store,
      "a failed live sync is reported instead of hidden")
check("reboot required; do not respring" not in store,
      "restore logging no longer says respringing is forbidden after a successful live sync")

# The model must not offer a respring when the old live hide can still win.
check("case .success(let liveSynced):" in store,
      "the UI consumes the live-sync result")
check("guard liveSynced else {" in store and "offerRespring = false" in store,
      "a failed live sync suppresses the Restart SpringBoard offer")
check("Status bar overrides written. Restart SpringBoard to apply." in store,
      "successful apply says Restart SpringBoard")
check("Original status bar restored. Restart SpringBoard to apply." in store,
      "clearing the last hide says Restart SpringBoard")
check("Status bar archive removed. Restart SpringBoard to apply." in store,
      "restore says Restart SpringBoard")
check("Status bar override deleted. Restart SpringBoard to apply." in store,
      "reset says Restart SpringBoard")
check("could not be refreshed. Reboot your device to apply." in store,
      "a route without a publisher gets a truthful reboot instruction")

for old in [
    "Original status bar restored. Restart your device without refreshing SpringBoard.",
    "Status bar archive removed. Reboot your device immediately without respringing",
    "Status bar override deleted. Reboot your device without respringing to apply.",
    "Status bar overrides written. Refresh SpringBoard to apply. When restoring later, reboot immediately without respringing.",
]:
    check(old not in store, "old reboot-only status bar copy is gone")

check('Button(L("Restart SpringBoard"))' in tool,
      "the status bar alert button says Restart SpringBoard")
check("preferences.suggestRespring" in tool,
      "preference applies on the status bar page use the same restart prompt")

# In-app publisher: decode the archive into the real STStatusBarData, then
# publish it as a whole domain value instead of applying a partial overlay.
check('#import "../Core/SamaeStatusBarLive.h"' in bridge,
      "the Swift store can call the live publisher helper")
check("STStatusBarOverridesStatusDomainPublisher" in live
      and "STStatusBarOverridesStatusDomainData" in live,
      "the helper uses SystemStatus's status-bar-overrides classes")
check("STStatusBarData" in live and "initWithCustomOverrides:" in live,
      "the helper replaces customOverrides with the decoded archive data")
check("@interface SamaeStatusBarLiveArchiveRecord" in live
      and "forClassName:@\"_SBSystemStatusStatusBarOverridesArchiveRecord\"" in live,
      "the helper maps the SpringBoard-only archive wrapper for decoding")
check("setData:completion:" in live and "dispatch_semaphore_wait" in live
      and "3 * NSEC_PER_SEC" in live,
      "the helper waits for the SystemStatus publisher acknowledgement")
check("static id gSamaeStatusBarPublisher" in live and "@synchronized(publisherClass)" in live,
      "the publisher stays alive for the app process so the live data cannot disappear")
check("com.apple.systemstatus.publisher.domains" in live
      and "com.apple.systemstatus.publisher.domains" in live_header,
      "the helper documents the required publisher entitlement")
check("NSKeyedUnarchiver" in live and "requiresSecureCoding = YES" in live,
      "the helper decodes with secure coding enabled")

# Terminus fallback talks to the existing archiver's own publisher, so it
# shares SpringBoard's entitlement and never creates a competing publisher.
check("SamaeTerminusPublishStatusBarLiveArchive" in terminus_header
      and "SamaeTerminusPublishStatusBarLiveArchive" in terminus,
      "the Terminus fallback is exported and implemented")
check("statusBarOverridesObserver" in terminus and "overridesPublisher" in terminus,
      "the fallback reuses SpringBoard's existing override publisher")
check("_sbApplySystemStatusStatusBarOverridesArchiveRecord:" in terminus
      and "setData:" in terminus,
      "the fallback replaces SpringBoard's live override data")

entitlements_path = ROOT / "Samae.entitlements"
entitlements = plistlib.loads(entitlements_path.read_bytes())
expected = ["status-bar-overrides"]
check(entitlements.get("com.apple.systemstatus.domains") == expected
      and entitlements.get("com.apple.systemstatus.publisher.domains") == expected,
      "the signing entitlements include both status-bar-overrides domains")
check(entitlements.get("com.apple.UIKit.status-bar-override-allow") is True,
      "the signing entitlements permit status bar overrides in UIKit")

# Release metadata and the in-app What's New entry.
project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.10"' in project
      and 'CURRENT_PROJECT_VERSION: "45"' in project,
      "project version is 3.9.10 (45)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.7.3 (" in changelog,
      "CHANGELOG has the 3.7.3 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.7.3"), None)
check(notes is not None and "Version **3.7.3 (24)**" in notes["notes"],
      "in-app release history has the 3.7.3 build")
check(notes is not None and "Restart SpringBoard" in notes["notes"]
      and "iOS 26" in notes["notes"],
      "in-app 3.7.3 notes cover the restart and iOS 26 fixes")
brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
check(notes is not None and not brand.search(notes["notes"]),
      "in-app 3.7.3 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
