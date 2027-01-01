// SPDX-License-Identifier: GPL-3.0-only
//
//  StatusBarStore.swift
//  Status bar overrides via hotd0g.
//
//  iOS 26+ SpringBoard reads /var/mobile/Library/SpringBoard/StatusBarOverrides.archive
//  and reconciles it with systemstatusd's live status-bar-overrides domain. The
//  archive is not a cfprefs domain, so this writes the file directly and then
//  publishes the same record to the live domain before restarting SpringBoard.
//

import Foundation

enum StatusBarPreferenceCatalog {
    static let group = "Status Bar"

    static let appearance: [SBTweak] = [
        SBTweak(key: "UIStatusBarShowBuildVersion", domain: .globalPreferences, group: group,
                titleKey: "Show build number in the status bar",
                detailKey: "Replaces the status-bar clock area with the system build number."),
        SBTweak(key: "SBShowRSSI", domain: .globalPreferences, group: group,
                titleKey: "Show signal RSSI",
                detailKey: "Replaces the signal bars with the numeric RSSI (dBm) value in the status bar."),
        SBTweak(key: "STUIStatusBarShowsCellularTypeWithWiFi", domain: .systemStatusUI, group: group,
                titleKey: "Show cellular type with Wi-Fi",
                detailKey: "Shows the cellular type in the status bar while on Wi-Fi."),
        SBTweak(key: "STUIStatusBarAlwaysShowRegulatoryBluetoothIndicator", domain: .systemStatusUI, group: group,
                titleKey: "Always show Bluetooth indicator",
                detailKey: "Always shows the regulatory Bluetooth status indicator."),
        SBTweak(key: "SBShowRingerState", domain: .globalPreferences, group: group,
                titleKey: "Show ringer state",
                detailKey: "Shows the silent/ringer state in the status bar."),
        SBTweak(key: "SBShouldSupportVerticalBars", domain: .globalPreferences, group: group,
                titleKey: "Support vertical bars",
                detailKey: "Enables the vertical status-bar layout where supported."),
    ]

    static let behavior: [SBTweak] = [
        SBTweak(key: "SBStatusBarSingleTapOpensControlCenter", domain: .globalPreferences, group: group,
                titleKey: "Single-tap status bar opens Control Center",
                detailKey: "Opens Control Center with a single tap on the status bar instead of a swipe."),
        SBTweak(key: "SBShowStatusBarOverridesForRecording", domain: .globalPreferences, group: group,
                titleKey: "Show recording status bar override",
                detailKey: "Shows the status bar override indicator while the screen is being recorded."),
        SBTweak(key: "SBSuppressScreenSharingStatusBarOverridePreferenceKey", domain: .globalPreferences, group: group,
                titleKey: "Hide screen-sharing status bar override",
                detailKey: "Suppresses the status bar override that appears on this device during screen sharing."),
    ]

    static let advanced: [SBTweak] = [
        SBTweak(key: "STEnableInternalBundles", domain: .systemStatus, group: group,
                titleKey: "Status bar: internal bundles",
                detailKey: "Enables internal status-bar item bundles."),
        SBTweak(key: "STEnableUnknownBundles", domain: .systemStatus, group: group,
                titleKey: "Status bar: unknown bundles",
                detailKey: "Enables unknown status-bar item bundles."),
        SBTweak(key: "STEnableUnknownBackgroundActivities", domain: .systemStatus, group: group,
                titleKey: "Status bar: unknown background activities",
                detailKey: "Shows unknown background-activity status items."),
        SBTweak(key: "STEnableUnknownStatusItems", domain: .systemStatus, group: group,
                titleKey: "Status bar: unknown items",
                detailKey: "Shows unknown status-bar items."),
        SBTweak(key: "SBIconVisibilityPerformanceTrace", prefKey: "SBIconVisibility",
                domain: .ccPerformanceTrace, group: group,
                titleKey: "Performance-trace status icon",
                detailKey: "Shows the Control Center performance-trace indicator in the status bar.",
                onValue: NSNumber(value: 1)),
    ]

    static let appAppearance: [SBTweak] = [
        SBTweak(key: "UIKitStatusBarShowBuildVersion", prefKey: "UIStatusBarShowBuildVersion", domain: .uiKit, group: group,
                titleKey: "Show build number in UIKit apps",
                detailKey: "Shows the iOS build number in the status bar of UIKit apps."),
        SBTweak(key: "StatusBarHidesDate", domain: .uiKit, group: group,
                titleKey: "Hide date in status bar (iPad)",
                detailKey: "Hides the date in the iPad status bar of UIKit apps."),
        SBTweak(key: "StatusBarHidesAMPM", domain: .uiKit, group: group,
                titleKey: "Hide AM/PM in status bar (iPad)",
                detailKey: "Hides the AM/PM suffix in the iPad status bar of UIKit apps."),
    ]

    static let tweaks = appearance + behavior + advanced + appAppearance
}

enum StatusBarStoreError: LocalizedError {
    case lease(String)
    case io(String)

    var errorDescription: String? {
        switch self {
        case .lease(let s): return L("Could not obtain access: ") + s
        case .io(let s): return L("Read/write failed: ") + s
        }
    }
}

/// The user-facing override set. Each `…On` flag gates its value.
struct StatusBarConfig: Equatable, Codable {
    var carrierOn = false
    var carrier = ""
    var cellularType = 10
    var secondaryCarrierOn = false
    var secondaryCarrier = ""
    var timeOn = false
    var time = ""
    var batteryOn = false
    var battery = 100
    var gsmOn = false
    var gsmBars = 4
    var secondaryGsmOn = false
    var secondaryGsmBars = 4
    var wifiOn = false
    var wifiBars = 3
    var breadcrumbOn = false
    var breadcrumb = ""
    var hideVPN = false
    var hideLocation = false
    var hideRotationLock = false
    var hideAlarm = false
    var hideRingerSilence = false
    var hideQuietMode = false
    var hideBluetooth = false
    var hideWiFi = false
    var hideCellular = false
    var hideBattery = false
    var hideClock = false
    var hideTethering = false
    var hideAirplane = false

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        carrierOn = try c.decodeIfPresent(Bool.self, forKey: .carrierOn) ?? false
        carrier = try c.decodeIfPresent(String.self, forKey: .carrier) ?? ""
        cellularType = try c.decodeIfPresent(Int.self, forKey: .cellularType) ?? 10
        secondaryCarrierOn = try c.decodeIfPresent(Bool.self, forKey: .secondaryCarrierOn) ?? false
        secondaryCarrier = try c.decodeIfPresent(String.self, forKey: .secondaryCarrier) ?? ""
        timeOn = try c.decodeIfPresent(Bool.self, forKey: .timeOn) ?? false
        time = try c.decodeIfPresent(String.self, forKey: .time) ?? ""
        batteryOn = try c.decodeIfPresent(Bool.self, forKey: .batteryOn) ?? false
        battery = try c.decodeIfPresent(Int.self, forKey: .battery) ?? 100
        gsmOn = try c.decodeIfPresent(Bool.self, forKey: .gsmOn) ?? false
        gsmBars = try c.decodeIfPresent(Int.self, forKey: .gsmBars) ?? 4
        secondaryGsmOn = try c.decodeIfPresent(Bool.self, forKey: .secondaryGsmOn) ?? false
        secondaryGsmBars = try c.decodeIfPresent(Int.self, forKey: .secondaryGsmBars) ?? 4
        wifiOn = try c.decodeIfPresent(Bool.self, forKey: .wifiOn) ?? false
        wifiBars = try c.decodeIfPresent(Int.self, forKey: .wifiBars) ?? 3
        breadcrumbOn = try c.decodeIfPresent(Bool.self, forKey: .breadcrumbOn) ?? false
        breadcrumb = try c.decodeIfPresent(String.self, forKey: .breadcrumb) ?? ""
        hideVPN = try c.decodeIfPresent(Bool.self, forKey: .hideVPN) ?? false
        hideLocation = try c.decodeIfPresent(Bool.self, forKey: .hideLocation) ?? false
        hideRotationLock = try c.decodeIfPresent(Bool.self, forKey: .hideRotationLock) ?? false
        hideAlarm = try c.decodeIfPresent(Bool.self, forKey: .hideAlarm) ?? false
        hideRingerSilence = try c.decodeIfPresent(Bool.self, forKey: .hideRingerSilence) ?? false
        hideQuietMode = try c.decodeIfPresent(Bool.self, forKey: .hideQuietMode) ?? false
        hideBluetooth = try c.decodeIfPresent(Bool.self, forKey: .hideBluetooth) ?? false
        hideWiFi = try c.decodeIfPresent(Bool.self, forKey: .hideWiFi) ?? false
        hideCellular = try c.decodeIfPresent(Bool.self, forKey: .hideCellular) ?? false
        hideBattery = try c.decodeIfPresent(Bool.self, forKey: .hideBattery) ?? false
        hideClock = try c.decodeIfPresent(Bool.self, forKey: .hideClock) ?? false
        hideTethering = try c.decodeIfPresent(Bool.self, forKey: .hideTethering) ?? false
        hideAirplane = try c.decodeIfPresent(Bool.self, forKey: .hideAirplane) ?? false
    }

    var isEmpty: Bool { self == StatusBarConfig() }

    var hasHiddenIcons: Bool {
        hideVPN || hideLocation || hideRotationLock || hideAlarm || hideRingerSilence || hideQuietMode || hideBluetooth || hideWiFi || hideCellular || hideBattery || hideClock || hideTethering || hideAirplane
    }

    var hasCarrierName: Bool {
        (carrierOn && !carrier.isEmpty) || (secondaryCarrierOn && !secondaryCarrier.isEmpty)
    }

    var hasAnyArchiveOverride: Bool {
        hasCarrierName
            || (timeOn && !time.isEmpty)
            || batteryOn
            || gsmOn
            || secondaryGsmOn
            || wifiOn
            || (breadcrumbOn && !breadcrumb.isEmpty)
            || hasHiddenIcons
    }

    /// Only undo a previously applied override. Incomplete text fields must still
    /// go through validation instead of triggering a restore.
    func removesLastOverride(from previous: StatusBarConfig) -> Bool {
        previous.hasAnyArchiveOverride && !hasAnyArchiveOverride
            && !carrierOn && !secondaryCarrierOn && !timeOn && !breadcrumbOn
    }

    func toNative() -> SamaeStatusBarConfig {
        var c = SamaeStatusBarConfig()
        c.overrideCarrier = carrierOn ? 1 : 0
        c.overrideSecondaryCarrier = secondaryCarrierOn ? 1 : 0
        c.overrideTime = timeOn ? 1 : 0
        c.overrideBattery = batteryOn ? 1 : 0
        c.batteryCapacity = Int32(battery)
        c.overrideGSMBars = gsmOn ? 1 : 0
        c.gsmBars = Int32(gsmBars)
        c.overrideSecondaryGSMBars = secondaryGsmOn ? 1 : 0
        c.secondaryGsmBars = Int32(secondaryGsmBars)
        c.overrideWiFiBars = wifiOn ? 1 : 0
        c.wifiBars = Int32(wifiBars)
        c.overrideBreadcrumb = breadcrumbOn ? 1 : 0
        setCString(carrier, into: &c.carrier)
        setCString(secondaryCarrier, into: &c.secondaryCarrier)
        setCString(time, into: &c.timeText)
        setCString(breadcrumb, into: &c.breadcrumb)
        return c
    }
}

/// Copies a Swift string into a fixed C char array tuple, truncating to fit.
private func setCString<T>(_ s: String, into dest: inout T) {
    withUnsafeMutableBytes(of: &dest) { raw in
        guard let base = raw.baseAddress else { return }
        let cap = raw.count
        memset(base, 0, cap)
        let bytes = Array(s.utf8.prefix(cap - 1))
        bytes.withUnsafeBytes { src in
            if let s = src.baseAddress { memcpy(base, s, bytes.count) }
        }
    }
}

final class StatusBarStore {
    static let shared = StatusBarStore()

    private let fm = FileManager.default
    private let file = "/private/var/mobile/Library/SpringBoard/statusBarOverrides"
    private let archiveFile = StatusBarArchive.path

    /// iOS 26+ reads StatusBarOverrides.archive instead of the classic struct.
    /// The archive archiver and SystemStatus publisher exist from iOS 26.0.
    var usesArchive: Bool {
        ProcessInfo.processInfo.isOperatingSystemAtLeast(
            OperatingSystemVersion(majorVersion: 26, minorVersion: 0, patchVersion: 0))
    }
    var accessMethod: String { Hotd0g.accessRouteDescription }

    private var backupURL: URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/StatusBarBackup/statusBarOverrides")
    }

    private var archiveBackupURL: URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/StatusBarBackup/StatusBarOverrides.archive")
    }

    var hasBackup: Bool {
        fm.fileExists(atPath: (usesArchive ? archiveBackupURL : backupURL).path)
    }

    /// Snapshots the current override file (via the shim) before the first write.
    private func backupOriginalIfNeeded(_ log: (String) -> Void) throws {
        try fm.createDirectory(at: backupURL.deletingLastPathComponent(),
                               withIntermediateDirectories: true)
        if !fm.fileExists(atPath: backupURL.path) {
            if let data = try Hotd0g.readOptional(file) {
                try data.write(to: backupURL, options: .atomic)
                log("backed up original statusBarOverrides (\(data.count)B)")
            } else {
                try Data().write(to: backupURL, options: .atomic)
                log("no original statusBarOverrides; recorded empty backup")
            }
        }
        if !fm.fileExists(atPath: archiveBackupURL.path) {
            if let data = try Hotd0g.readOptional(archiveFile) {
                try data.write(to: archiveBackupURL, options: .atomic)
                log("backed up original StatusBarOverrides.archive (\(data.count)B)")
            } else {
                try Data().write(to: archiveBackupURL, options: .atomic)
                log("no original StatusBarOverrides.archive; recorded empty backup")
            }
        }
    }

    /// Returns whether the live status-bar domain was refreshed. A false
    /// result still leaves the on-disk override correct, but SpringBoard needs
    /// a full device reboot rather than a respring to pick it up.
    func apply(_ config: StatusBarConfig, log: (String) -> Void) throws -> Bool {
        try backupOriginalIfNeeded(log)

        if usesArchive {
            if !config.hasAnyArchiveOverride {
                try Hotd0g.remove(archiveFile)
                guard try Hotd0g.readOptional(archiveFile) == nil else {
                    throw StatusBarStoreError.io(L("verification failed: StatusBarOverrides.archive"))
                }
                try? fm.removeItem(at: archiveBackupURL)
                log("removed and verified StatusBarOverrides.archive")
                let synced = syncLiveOverride(archivePath: nil, log: log)
                flushStatusBarCaches(log: log)
                return synced
            }
            guard let data = StatusBarArchive.data(from: config) else {
                throw StatusBarStoreError.io(L("could not build StatusBarOverrides.archive"))
            }
            // Pre-flight: never hand SpringBoard a malformed / wrong-subclass
            // archive — it can crash-loop the status bar. Block the write first.
            if let problem = StatusBarArchive.validateForSystem(data) {
                throw StatusBarStoreError.io(L("status bar archive failed validation: ") + problem)
            }
            try Hotd0g.writeCreating(archiveFile, data)
            if let readback = try Hotd0g.readOptional(archiveFile), readback == data {
                log("wrote + verified StatusBarOverrides.archive (\(data.count)B)")
            } else {
                throw StatusBarStoreError.io(L("verification failed: StatusBarOverrides.archive"))
            }
            let synced = syncLiveOverride(archivePath: archiveFile,
                                          archiveData: data, log: log)
            flushStatusBarCaches(log: log)
            return synced
        }

        guard config.hasAnyArchiveOverride else {
            throw StatusBarStoreError.io(L("Enable at least one status bar override before applying."))
        }
        let data = SamaeStatusBarOverrideData(config.toNative())
        try Hotd0g.writeCreating(file, data)
        // Read back to confirm SpringBoard will see our bytes.
        if let readback = try Hotd0g.readOptional(file), readback == data {
            log("wrote + verified statusBarOverrides (\(data.count)B)")
        } else {
            throw StatusBarStoreError.io(L("verification failed: statusBarOverrides"))
        }
        flushStatusBarCaches(log: log)
        return true
    }

    func restore(log: (String) -> Void) throws -> Bool {
        // Stock iOS has neither statusBarOverrides nor StatusBarOverrides.archive.
        // Removing both directly avoids writing back a stale/modified backup
        // captured after a reinstall or bundle-ID change.
        try Hotd0g.remove(file)
        log("removed statusBarOverrides")
        try Hotd0g.remove(archiveFile)
        log("removed StatusBarOverrides.archive")

        let activePath = usesArchive ? archiveFile : file
        if try Hotd0g.readOptional(activePath) != nil {
            let name = usesArchive ? "StatusBarOverrides.archive" : "statusBarOverrides"
            throw StatusBarStoreError.io(L("verification failed: ") + name)
        }
        try? fm.removeItem(at: backupURL)
        try? fm.removeItem(at: archiveBackupURL)
        let synced = usesArchive ? syncLiveOverride(archivePath: nil, log: log) : true
        flushStatusBarCaches(log: log)
        return synced
    }

    /// Force-deletes the status bar override files (both formats) so
    /// SpringBoard falls back to the real status bar. Unlike `restore`, this
    /// ignores any saved backup — it is the explicit "reset" action.
    func resetOverrides(log: (String) -> Void) throws -> Bool {
        try? Hotd0g.remove(file)
        try? Hotd0g.remove(archiveFile)
        log("deleted status bar override files")
        let activePath = usesArchive ? archiveFile : file
        if try Hotd0g.readOptional(activePath) != nil {
            let name = (activePath as NSString).lastPathComponent
            throw StatusBarStoreError.io(L("could not delete ") + name)
        }
        let synced = usesArchive ? syncLiveOverride(archivePath: nil, log: log) : true
        flushStatusBarCaches(log: log)
        return synced
    }

    /// Match full restore without touching the inactive format or replaying stale backups.
    func restoreActiveOverride(log: (String) -> Void) throws {
        let destination = usesArchive ? archiveFile : file
        let name = (destination as NSString).lastPathComponent
        try Hotd0g.remove(destination)
        guard try Hotd0g.readOptional(destination) == nil else {
            throw StatusBarStoreError.io(L("verification failed: ") + name)
        }
        try? fm.removeItem(at: usesArchive ? archiveBackupURL : backupURL)
        log("removed and verified \(name)")
    }

    /// Replaces the live override domain with the on-disk archive (or empty
    /// data), instead of merely removing the archive. Otherwise systemstatusd's
    /// old live hide wins the next startup merge and the status bar never
    /// returns to the native layout after an unhide.
    private func syncLiveOverride(archivePath: String?, archiveData: Data? = nil,
                                  log: (String) -> Void) -> Bool {
        var inAppError: NSError?
        if SamaeStatusBarPublishLiveArchive(archivePath, &inAppError) {
            log(archivePath == nil
                ? "cleared the live status-bar-override domain"
                : "published StatusBarOverrides.archive to the live override domain")
            return true
        }
        if let inAppError {
            log("in-process live update unavailable: \(inAppError.localizedDescription)")
        }

        if SamaeTerminusAccess.shouldUseTerminus {
            var terminusError: NSString?
            let published: Bool
            if let archiveData {
                published = SamaeTerminusPublishStatusBarLiveArchiveData(archiveData, &terminusError)
            } else {
                published = SamaeTerminusPublishStatusBarLiveArchive(archivePath, &terminusError)
            }
            if published {
                log(archivePath == nil
                    ? "cleared the live status-bar-override domain through SpringBoard"
                    : "published StatusBarOverrides.archive through SpringBoard")
                return true
            }
            if let terminusError {
                log("SpringBoard live update failed: \(terminusError as String)")
            }
        }

        log("live status-bar cache was not refreshed; a reboot is required")
        return false
    }

    /// Flush the preference domains SpringBoard, UIKit and SystemStatus read
    /// while assembling the status bar. The override itself is a file/domain
    /// update, not a cfprefs preference; these flushes make the update visible
    /// to the same processes without leaving a stale cached preference behind.
    private func flushStatusBarCaches(log: (String) -> Void) {
        let domains: [PlistDomain] = [
            .springboard, .globalPreferences, .uiKit, .systemStatus, .systemStatusUI,
        ]
        for domain in domains {
            PlistStore.shared.flushPreferencesDaemon(for: domain)
        }
        log("flushed cfprefsd caches for SpringBoard, UIKit and SystemStatus")
    }

    func diagnostics() -> String {
        var lines: [String] = ["signing: " + Hotd0g.signingSummary()]
        lines.append("connect: " + (Hotd0g.connect() ? "ok" : "failed"))
        lines.append("route: \(usesArchive ? "StatusBarOverrides.archive (iOS 26+)" : "classic struct")")
        do {
            let current = try Hotd0g.readOptional(file)
            lines.append("statusBarOverrides: \(current.map { "\($0.count)B" } ?? "absent") (struct \(SamaeStatusBarOverrideDataSize())B)")
        } catch {
            lines.append("statusBarOverrides: read failed (\(error.localizedDescription))")
        }
        do {
            let archive = try Hotd0g.readOptional(archiveFile)
            if let archive {
                let summary: String
                if let names = StatusBarArchive.carrierNames(from: archive) {
                    summary = "carrier=\(names.primary ?? "-")/\(names.secondary ?? "-")"
                } else {
                    summary = "carrier decode failed"
                }
                lines.append("StatusBarOverrides.archive: \(archive.count)B \(summary)")
            } else {
                lines.append("StatusBarOverrides.archive: absent")
            }
        } catch {
            lines.append("StatusBarOverrides.archive: read failed (\(error.localizedDescription))")
        }
        lines.append("backup: \(hasBackup)")
        return lines.joined(separator: "\n")
    }
}

@MainActor
final class StatusBarModel: ObservableObject {
    @Published var config = StatusBarConfig()
    @Published var busy = false
    @Published var busyTitle = ""
    @Published var log: [String] = []
    @Published var alertMessage: String?
    @Published var diagnostics = ""
    /// Controls whether the alert offers NeoSpring respring. It stays false
    /// when the live override domain could not be refreshed, because a
    /// respring would then restore systemstatusd's cached override again.
    @Published var offerRespring = false

    private var applied = StatusBarConfig()
    @Published private(set) var presets: [StatusPreset] = []
    @Published private(set) var presetError: String?

    private var presetsURL: URL {
        configURL.deletingLastPathComponent().appendingPathComponent("status-presets.json")
    }

    /// Publish only after the atomic save. A corrupt existing file must not
    /// silently become an empty preset list on the next edit.
    func replacePresets(_ values: [StatusPreset]) throws {
        guard presetError == nil else {
            throw CocoaError(.fileReadCorruptFile)
        }
        let checked = try PortableSettings.validated(values, archive: usesArchive)
        let data = try JSONEncoder().encode(checked)
        guard data.count <= PortableSettings.byteLimit else {
            throw CocoaError(.fileWriteOutOfSpace)
        }
        try FileManager.default.createDirectory(at: presetsURL.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try data.write(to: presetsURL, options: .atomic)
        presets = checked
    }

    /// Persisted as a file instead of UserDefaults: a respring right after
    /// Apply can drop an unsynchronised defaults write, which made the toggles
    /// come back off even though the override had applied.
    private var configURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/statusBar-config.json")
    }

    private func loadConfig() -> StatusBarConfig? {
        guard let data = try? Data(contentsOf: configURL),
              let saved = try? JSONDecoder().decode(StatusBarConfig.self, from: data) else { return nil }
        return saved
    }

    private func saveConfig(_ config: StatusBarConfig) {
        try? FileManager.default.createDirectory(at: configURL.deletingLastPathComponent(),
                                                 withIntermediateDirectories: true)
        if let data = try? JSONEncoder().encode(config) {
            try? data.write(to: configURL, options: .atomic)
        }
    }

    var accessMethod: String { StatusBarStore.shared.accessMethod }
    var usesArchive: Bool { StatusBarStore.shared.usesArchive }
    var hasBackup: Bool { StatusBarStore.shared.hasBackup }

    // Saved preferences can outlive the archive or come from a previous encoder.
    var canApply: Bool {
        config != applied || (usesArchive && config.hasCarrierName)
    }

    init() {
        do {
            if let data = try StoredFile.readIfPresent(presetsURL) {
                let saved = try JSONDecoder().decode([StatusPreset].self, from: data)
                presets = try PortableSettings.validated(saved, archive: usesArchive)
            }
        } catch {
            presetError = error.localizedDescription
        }
        if let saved = loadConfig() {
            config = saved
            applied = saved
        }
    }

    func apply() async {
        guard !busy else { return }
        let desired = config
        let restoringLast = desired.removesLastOverride(from: applied)
        busy = true
        busyTitle = restoringLast ? L("Restoring…") : L("Applying changes…")
        log = []
        let collector = LineCollector()
        let result: Result<Bool, Error> = await Task.detached(priority: .userInitiated) {
            do {
                let store = StatusBarStore.shared
                if restoringLast && !store.usesArchive {
                    try store.restoreActiveOverride(log: { collector.add($0) })
                    return .success(true)
                } else {
                    return .success(try store.apply(desired, log: { collector.add($0) }))
                }
            } catch {
                collector.add("❌ \(error.localizedDescription)")
                return .failure(error)
            }
        }.value
        busy = false
        log = collector.snapshot
        switch result {
        case .success(let liveSynced):
            applied = desired
            saveConfig(desired)
            guard liveSynced else {
                offerRespring = false
                if usesArchive && !desired.hasAnyArchiveOverride {
                    alertMessage = L("Status bar override removed, but the live status-bar cache could not be refreshed. Reboot your device to apply.")
                } else {
                    alertMessage = L("Status bar overrides written, but the live status-bar cache could not be refreshed. Reboot your device to apply.")
                }
                return
            }
            offerRespring = true
            if usesArchive && !desired.hasAnyArchiveOverride {
                alertMessage = L("Original status bar restored. Restart SpringBoard to apply.")
            } else {
                alertMessage = L("Status bar overrides written. Restart SpringBoard to apply.")
            }
        case .failure(let error):
            offerRespring = false
            alertMessage = L("Failed: ") + error.localizedDescription
        }
    }

    func restoreOriginal() async {
        guard !busy else { return }
        busy = true; busyTitle = L("Restoring…"); log = []
        let collector = LineCollector()
        let result: Result<Bool, Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try StatusBarStore.shared.restore(log: { collector.add($0) })) }
            catch { collector.add("❌ \(error.localizedDescription)"); return .failure(error) }
        }.value
        busy = false
        log = collector.snapshot
        switch result {
        case .success(let liveSynced):
            config = StatusBarConfig()
            applied = config
            try? FileManager.default.removeItem(at: configURL)
            if !liveSynced {
                offerRespring = false
                alertMessage = L("Status bar archive removed, but the live status-bar cache could not be refreshed. Reboot your device to apply.")
            } else {
                offerRespring = true
                alertMessage = StatusBarStore.shared.usesArchive
                    ? L("Status bar archive removed. Restart SpringBoard to apply.")
                    : L("Status bar restored. Restart SpringBoard to apply.")
            }
        case .failure(let error):
            offerRespring = false
            alertMessage = L("Failed: ") + error.localizedDescription
        }
    }

    func resetArchive() async {
        guard !busy else { return }
        busy = true; busyTitle = L("Resetting\u{2026}"); log = []
        let collector = LineCollector()
        let result: Result<Bool, Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try StatusBarStore.shared.resetOverrides(log: { collector.add($0) })) }
            catch { collector.add("\u{274C} \(error.localizedDescription)"); return .failure(error) }
        }.value
        busy = false
        log = collector.snapshot
        switch result {
        case .success(let liveSynced):
            config = StatusBarConfig()
            applied = config
            if !liveSynced {
                offerRespring = false
                alertMessage = L("Status bar override deleted, but the live status-bar cache could not be refreshed. Reboot your device to apply.")
            } else {
                offerRespring = true
                alertMessage = L("Status bar override deleted. Restart SpringBoard to apply.")
            }
        case .failure(let error):
            offerRespring = false
            alertMessage = L("Failed: ") + error.localizedDescription
        }
    }

    func runDiagnostics() async {
        guard !busy else { return }
        busy = true; busyTitle = L("Running diagnostics…")
        diagnostics = await Task.detached { StatusBarStore.shared.diagnostics() }.value
        busy = false
    }
}
