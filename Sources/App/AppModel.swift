// SPDX-License-Identifier: GPL-3.0-only
//
//  AppModel.swift
//

import Foundation
import SwiftUI
import UIKit

struct AccessCheckReport: Identifiable {
    enum Status {
        case works, limited, unavailable

        var emoji: String {
            switch self {
            case .works: return "✅"
            case .limited: return "⚠️"
            case .unavailable: return "❌"
            }
        }

        var label: String {
            switch self {
            case .works: return L("Works")
            case .limited: return L("Limited")
            case .unavailable: return L("Unavailable")
            }
        }
    }

    struct Check: Identifiable {
        let id = UUID()
        let title: String
        let status: Status
        let detail: String
    }

    let id = UUID()
    let checks: [Check]
    let summary: String
    let signing: String
}

final class LineCollector: @unchecked Sendable {
    private let lock = NSLock()
    private var lines: [String] = []
    private let tag: String

    init(tag: String = "samae") { self.tag = tag }

    func add(_ line: String) {
        lock.lock(); lines.append(line); lock.unlock()
        NSLog("[Samae] %@", line)
        SamaeLog.shared.append("[\(tag)] \(line)")
    }

    var snapshot: [String] {
        lock.lock(); defer { lock.unlock() }
        return lines
    }
}

@MainActor
final class AppModel: ObservableObject {
    @Published var cards: [WalletCard] = []
    @Published var backups: [BackupEntry] = []
    @Published var errorText: String?
    @Published var alertMessage: String?
    @Published var log: [String] = []
    @Published var busy = false
    @Published var busyTitle = ""
    @Published var diagnostics = ""
    @Published var isRespringing = false
    /// True when no carrier folder has been chosen yet (blobswap route).
    @Published var needsCarrier = false
    @Published var carrierPath: String?
    @Published var accessTestResult: AccessCheckReport?
    @Published private(set) var isTestingAccess = false
    @Published var carrierError: String?
    @Published var terminusActive = false
    @Published var terminusStatus = ""
    @Published var isStartingTerminus = false

    /// Present the WebKit-based NeoSpring respring (ported from GestaltX).
    func respring() {
        guard !isRespringing else { return }
        SamaeLog.shared.append("[springboard] respring requested (NeoSpring)")
        isRespringing = true
    }

    var cardsRoot: String? { CardStore.shared.cardsRoot }
    var accessMethod: String { CardStore.shared.accessMethod }
    var hasCarrier: Bool { carrierPath != nil }
    var isTerminusMode: Bool { TerminusAccess.isSupported }
    /// Whether file access actually works now — Terminus, a carrier, an
    /// imported token, or an unsandboxed build all count.
    var accessReady: Bool {
        if Hotd0g.isUnsandboxed { return true }
        if TerminusAccess.isSupported {
            return terminusActive || TerminusAccess.isActive || Hotd0g.hasBroadToken
        }
        return carrierPath != nil || Hotd0g.hasBroadToken || Hotd0g.carrierHasFpid
    }
    var carrierDetail: String {
        if Hotd0g.isUnsandboxed { return L("Full access — no sandbox") }
        if TerminusAccess.isSupported {
            if terminusActive || TerminusAccess.isActive {
                return L("Terminus kernel access")
            }
            if Hotd0g.hasBroadToken { return L("Connected via sandbox token") }
            if isStartingTerminus { return L("Starting Terminus…") }
            if !terminusStatus.isEmpty { return terminusStatus }
            return L("Terminus (iOS 27.0–27.2.1)")
        }
        if Hotd0g.hasBroadToken { return L("Connected via sandbox token") }
        if let carrierPath { return carrierPath }
        if Hotd0g.carrierHasFpid { return L("Connected automatically") }
        if MCMExploit.isActive { return L("MobileGestalt token active") }
        return L("Pick any folder under On My iPhone")
    }

    func bootstrap() async {
        guard cards.isEmpty else { return }
        Hotd0g.installLogger()
        SamaeLog.shared.append("[app] Samae \(Brand.version) (\(Brand.build)) · iOS \(UIDevice.current.systemVersion) · \(UIDevice.current.model)")
        SamaeLog.shared.append("[app] signing: " + Hotd0g.signingSummary())
        // Freeze the "no sandbox" probe before Terminus grants broad tokens.
        let unsandboxed = Hotd0g.isUnsandboxed
        if TerminusAccess.isSupported {
            SamaeLog.shared.append("[access] Terminus mode (iOS 27.0–27.2.1, build 24A/24B); hotd0g/Splork is reserved for 27.3+")
            needsCarrier = false
            carrierError = nil
            startTerminus()
        } else {
            // Restore/auto-discover the carrier before the MobileGestalt token:
            // Splork's 27.3+ App Group race gets its parent grant through the
            // carrier/Photos route.
            carrierPath = Hotd0g.restoreCarrier()
            if carrierPath == nil {
                let found = await Task.detached { Hotd0g.autoDiscoverCarrier() }.value
                if found, Hotd0g.carrierHasFpid {
                    carrierPath = Hotd0g.restoreCarrier() ?? L("Automatic (On My iPhone)")
                }
            }
            SamaeLog.shared.append("[access] carrier status: \(Hotd0g.carrierStatus())")
            if let carrierPath = carrierPath {
                SamaeLog.shared.append("[access] carrier folder: \(carrierPath)")
            } else {
                SamaeLog.shared.append("[access] no carrier folder yet; choose one under On My iPhone")
            }
            // MobileGestalt token: latest Splork (legacy Caches symlink on <= 27.2,
            // LiveContainer-protected App Group race on 27.3+). Tokens die with
            // the process, so this runs on every launch.
            let mcmToken = await Task.detached(priority: .userInitiated) {
                MCMExploit.acquireAutoToken()
            }.value
            SamaeLog.shared.append("[access] MobileGestalt: \(MCMExploit.statusDetail)")
            if mcmToken {
                SamaeLog.shared.append("[access] MobileGestalt token active for \(MCMExploit.defaultTarget)")
            }
            needsCarrier = carrierPath == nil && !unsandboxed && !Hotd0g.hasBroadToken
            if Hotd0g.bundleMismatch() {
                let appID = Hotd0g.signingAppIdentifier
                let bundleID = Bundle.main.bundleIdentifier ?? "?"
                SamaeLog.shared.append("[app] the signature application-identifier \(appID) does not match bundle \(bundleID); siriactionsd will refuse XPC (4097)")
                alertMessage = L("This build's signature uses application-identifier ") + appID
                    + L(", but the bundle ID is ") + bundleID
                    + L(". The helper service refuses that mismatch (4097). Re-sign with a provisioning profile whose App ID matches the bundle ID (or a wildcard). The MobileGestalt token only covers the MobileGestalt cache; Library tools need the matching signature.")
            }
        }
        await rescan(showSpinner: cards.isEmpty)
        await runSelfTestIfNeeded()
        await runSamaeSelfTestIfNeeded()
        if ProcessInfo.processInfo.environment["FACET_RESPRING"] != nil {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            respring()
        }
    }

    /// Starts the automatic Terminus route. The full run can download the
    /// exact kernelcache and take seconds, so it never blocks the UI. Explicit
    /// user retries use `retry: true`; the launch path tries once per process.
    func startTerminus(retry: Bool = false) {
        guard TerminusAccess.isSupported else { return }
        if isStartingTerminus { return }
        if TerminusAccess.isActive && !retry {
            terminusActive = true
            terminusStatus = TerminusAccess.statusText
            return
        }
        isStartingTerminus = true
        terminusStatus = L("Starting Terminus…")
        Task.detached(priority: .userInitiated) {
            let ok = TerminusAccess.ensureAccess(retry: retry)
            let status = TerminusAccess.statusText
            await MainActor.run {
                self.isStartingTerminus = false
                self.terminusActive = ok
                self.terminusStatus = status
                self.needsCarrier = false
                SamaeLog.shared.append("[access] Terminus: \(status)")
            }
        }
    }

    /// Persists the folder the user picked under "On My iPhone" and activates
    /// blobswap's carrier route for every later grant.
    func setCarrier(_ url: URL) {
        do {
            carrierPath = try Hotd0g.saveCarrier(url)
            needsCarrier = false
            carrierError = nil
            SamaeLog.shared.append("[access] carrier folder: \(carrierPath ?? "?")")
            SamaeLog.shared.append("[access] carrier status: \(Hotd0g.carrierStatus())")
        } catch {
            needsCarrier = true
            carrierError = L("The carrier folder could not be saved: ") + error.localizedDescription
            SamaeLog.shared.append("[access] carrier failed: \(error.localizedDescription)")
        }
    }

    /// Grants a few representative paths and reports each stage. Runs off the
    /// main thread because the shim blocks on XPC replies.
    func testAccess() {
        guard !isTestingAccess else { return }
        isTestingAccess = true
        Task.detached(priority: .userInitiated) {
            func badge(_ ok: Bool) -> String { ok ? "\u{2705}" : "\u{274C}" }
            let terminusMode = TerminusAccess.isSupported
            var terminusOK = false
            var terminusStatus = ""
            if terminusMode {
                terminusOK = TerminusAccess.ensureAccess(retry: true)
                terminusStatus = TerminusAccess.statusText
            }
            var sections: [String] = []
            var checks: [AccessCheckReport.Check] = []
            func check(_ title: String, _ status: AccessCheckReport.Status, _ detail: String = "") {
                checks.append(.init(title: title, status: status, detail: detail))
            }

            // --- Signing & process context ---
            let signing = Hotd0g.signingSummary()
            sections.append("\u{1F527} " + L("Signing"))
            sections.append("   " + signing)

            if terminusMode {
                check(L("Terminus access"), terminusOK ? .works : .unavailable, terminusStatus)
                // --- Terminus (27.0–27.2.1) ---
                sections.append("")
                sections.append("\u{1F9E0} " + L("Terminus (iOS 27.0–27.2.1)"))
                sections.append("   " + badge(terminusOK) + " " + L("Kernel read/write and sandbox tokens"))
                if !terminusStatus.isEmpty { sections.append("   " + terminusStatus) }
                let roots = TerminusAccess.consumedRoots
                if !roots.isEmpty {
                    sections.append("   " + L("Covered roots: ") + roots.joined(separator: ", "))
                }
            } else {
                // --- Carrier (blobswap) ---
                let carrier = Hotd0g.carrierStatus()
                let carrierSet = (carrier["set"] as? NSNumber)?.boolValue ?? false
                let hasFpid = Hotd0g.carrierHasFpid
                check(L("Carrier bookmark"), carrierSet ? .works : .unavailable)
                check(L("FileProvider identifier"), hasFpid ? .works : .unavailable)
                sections.append("")
                sections.append("\u{1F4C1} " + L("Carrier (blobswap)"))
                sections.append("   " + badge(carrierSet) + " " + L("Bookmark saved"))
                sections.append("   " + badge(hasFpid) + " " + L("FileProvider identifier present"))

                // --- MobileGestalt token (Splork) ---
                let mcmActive = MCMExploit.isActive
                let mcmDetail = MCMExploit.statusDetail
                check(L("MobileGestalt token"), mcmActive ? .works : .unavailable, mcmDetail)
                sections.append("")
                sections.append("\u{1F511} " + L("MobileGestalt token (splork)"))
                sections.append("   " + badge(mcmActive) + " " + L("Token minted and consumed"))
                if !mcmDetail.isEmpty { sections.append("   " + mcmDetail) }
            }

            // --- App Group ---
            let hasGroup = Hotd0g.hasAppGroup
            let groupID = Hotd0g.appGroupIdentifier ?? "-"
            let groupReadable = Hotd0g.appGroupRoot.map {
                (try? FileManager.default.contentsOfDirectory(atPath: $0)) != nil
            } ?? false
            check(L("App Groups"), groupReadable ? .works : (hasGroup ? .limited : .unavailable),
                  hasGroup ? groupID : L("No available App Group container."))
            sections.append("")
            sections.append("\u{1F4E6} " + L("App Group"))
            sections.append("   " + badge(groupReadable) + " " + groupID)

            if !terminusMode {
                // --- XPC connect ---
                let connected = Hotd0g.connect()
                check(L("XPC connection"), connected ? .works : .unavailable)
                sections.append("")
                sections.append("\u{1F517} " + L("XPC connect"))
                sections.append("   " + badge(connected) + " " + (connected ? L("Ready") : L("Refused")))
            }

            // --- Representative path grants ---
            sections.append("")
            sections.append("\u{1F4C2} " + L("Representative paths"))
            var checkedPaths = 0
            var readablePaths = 0
            let library = (L("System Library"), "/private/var/mobile/Library")
            let paths = (terminusMode
                ? [(L("Applications"), "/Applications"), library]
                : [library, ("FrontBoard", "/private/var/mobile/Library/FrontBoard")])
                + [(L("App Data"), "/private/var/mobile/Containers/Data/Application"),
                   (L("Shared App Groups"), ContainerLookup.appGroupRoot)]
            for (short, path) in paths {
                checkedPaths += 1
                if terminusMode {
                    let readable = FileManager.default.isReadableFile(atPath: path)
                    check(short, readable ? .works : .unavailable, path)
                    if readable { readablePaths += 1 }
                    sections.append("   " + badge(readable) + " " + short + "  (" + path + ")")
                } else {
                    do {
                        try Hotd0g.grant(path)
                        let readable = FileManager.default.isReadableFile(atPath: path)
                        check(short, readable ? .works : .unavailable, path)
                        if readable { readablePaths += 1 }
                        sections.append("   " + badge(readable) + " " + short + "  (" + path + ")")
                    } catch {
                        check(short, .unavailable, path + "\n" + error.localizedDescription)
                        sections.append("   \u{274C} " + short + "  \u{2014}  " + error.localizedDescription)
                    }
                }
            }

            // --- MobileGestalt cache read ---
            sections.append("")
            sections.append("\u{1F4BE} " + L("MobileGestalt cache"))
            let cache = MCMExploit.readMobileGestalt()
            check(L("MobileGestalt cache"), cache == nil ? .unavailable : .works,
                  cache.map { String(format: L("Readable (%@)"), String(format: "%.1f KB", Double($0.count) / 1024.0)) } ?? L("Unreadable"))
            if let data = cache {
                let kb = String(format: "%.1f KB", Double(data.count) / 1024.0)
                sections.append("   \u{2705} " + String(format: L("Readable (%@)"), kb))
            } else {
                sections.append("   \u{274C} " + L("Unreadable"))
            }

            let text = sections.joined(separator: "\n")
            NSLog("[Samae] access-test\n%@", text)
            SamaeLog.shared.append("[access] " + text)
            let routeSummary = terminusMode
                ? L("Access method: Terminus (iOS 27.0–27.2.1).")
                : L("Access method: hotd0g / Splork.")
            let accessSummary: String
            if terminusMode {
                if !terminusOK {
                    if readablePaths == checkedPaths && cache != nil {
                        accessSummary = L("Terminus did not open, but a sandbox token covers the checked locations.")
                    } else {
                        accessSummary = L("Terminus could not open access. Check the details in Session Log and try Test Access again.")
                    }
                } else if readablePaths == checkedPaths {
                    accessSummary = L("Samae has Terminus kernel access and could read all the system locations it checked.")
                } else if readablePaths > 0 {
                    accessSummary = String(format: L("Samae has Terminus access but could read only %d of %d system locations."), readablePaths, checkedPaths)
                } else {
                    accessSummary = L("Terminus is active but Samae couldn’t read the checked system locations.")
                }
            } else if readablePaths == checkedPaths {
                accessSummary = L("Samae could read all the system locations it checked.")
            } else if readablePaths > 0 {
                accessSummary = String(format: L("Samae could read %d of %d system locations. Some tools may be limited."), readablePaths, checkedPaths)
            } else {
                accessSummary = L("Samae couldn’t read the system locations it checked. Check Set Up Access and try again.")
            }
            await MainActor.run {
                self.terminusActive = terminusOK
                self.terminusStatus = terminusStatus
                self.accessTestResult = AccessCheckReport(checks: checks, summary: [routeSummary, accessSummary].joined(separator: "\n"), signing: signing)
                self.isTestingAccess = false
            }
        }
    }

    /// 命令行自检：-e '{"FACET_SELFTEST":"statusbar"}'。
    /// statusbar / tone / all 打印对应通道诊断。
    private func runSamaeSelfTestIfNeeded() async {
        let env = ProcessInfo.processInfo.environment
        guard let mode = env["FACET_SELFTEST"], !mode.isEmpty else { return }
        NSLog("[Samae] selftest mode=%@", mode)

        if mode == "statusbar" || mode == "all" {
            let diag: String = await Task.detached { StatusBarStore.shared.diagnostics() }.value
            NSLog("[Samae] statusBar diagnostics:\n%@", diag)
            SamaeLog.shared.append("[selftest] statusbar:\n\(diag)")
        }
        if mode == "statuswrite" {
            var cfg = StatusBarConfig()
            cfg.carrierOn = true
            cfg.carrier = "FACET"
            cfg.batteryOn = true
            cfg.battery = 42
            let result: String = await Task.detached(priority: .userInitiated) {
                do {
                    try StatusBarStore.shared.apply(cfg) { NSLog("[Samae] %@", $0) }
                    return "ok"
                } catch {
                    return "failed: \(error.localizedDescription)"
                }
            }.value
            NSLog("[Samae] statuswrite %@", result)
            SamaeLog.shared.append("[selftest] statuswrite \(result)")
        }
        if mode == "statusread" {
            let desc: String = await Task.detached(priority: .userInitiated) {
                let classic = "/private/var/mobile/Library/SpringBoard/statusBarOverrides"
                var parts: [String] = []
                if let data = (try? Hotd0g.readOptional(classic)) ?? nil {
                    parts.append("classic=\(SamaeStatusBarDescribe(data))")
                } else {
                    parts.append("classic=absent")
                }
                if let archive = (try? Hotd0g.readOptional(StatusBarArchive.path)) ?? nil {
                    try? archive.write(to: URL(fileURLWithPath: NSHomeDirectory() + "/Documents/StatusBarOverrides.archive"))
                    let names = StatusBarArchive.carrierNames(from: archive)
                    let utf8 = archive.range(of: Data("FACET".utf8)) != nil
                    let utf16le = archive.range(of: Data([0x46,0x00,0x41,0x00,0x43,0x00,0x45,0x00,0x54,0x00])) != nil
                    let utf16be = archive.range(of: Data([0x00,0x46,0x00,0x41,0x00,0x43,0x00,0x45,0x00,0x54])) != nil
                    let head = archive.prefix(8).map { String(format: "%02x", $0) }.joined()
                    parts.append("archive=\(archive.count)B carrier=\(names?.primary ?? "-")/\(names?.secondary ?? "-") samae=\(utf8 || utf16le || utf16be) head=\(head)")
                } else {
                    parts.append("archive=absent")
                }
                return parts.joined(separator: " | ")
            }.value
            NSLog("[Samae] statusread %@", desc)
            SamaeLog.shared.append("[selftest] statusread \(desc)")
        }
        if mode == "statusrestore" {
            let result: String = await Task.detached(priority: .userInitiated) {
                do {
                    try StatusBarStore.shared.restore { NSLog("[Samae] %@", $0) }
                    let cfg = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                        .appendingPathComponent("Samae/statusBar-config.json")
                    try? FileManager.default.removeItem(at: cfg)
                    return "restored"
                } catch {
                    return "failed: \(error.localizedDescription)"
                }
            }.value
            NSLog("[Samae] statusrestore %@", result)
            SamaeLog.shared.append("[selftest] statusrestore \(result)")
        }
        if mode == "statusbars" {
            let bars = Int(env["FACET_BARS"] ?? "4") ?? 4
            let result: String = await Task.detached(priority: .userInitiated) {
                guard let data = StatusBarArchive.data(primaryCarrier: "FACET",
                                                       secondaryCarrier: nil,
                                                       primaryBars: bars,
                                                       secondaryBars: nil) else {
                    return "build failed"
                }
                do {
                    try Hotd0g.writeCreating(StatusBarArchive.path, data)
                    let readback = (try? Hotd0g.readOptional(StatusBarArchive.path)) ?? nil
                    return "wrote bars=\(bars) \(data.count)B readback=\(readback?.count ?? 0)B"
                } catch {
                    return "failed: \(error.localizedDescription)"
                }
            }.value
            NSLog("[Samae] statusbars %@", result)
            SamaeLog.shared.append("[selftest] statusbars \(result)")
        }
        if mode == "statuscopy" {
            let result: String = await Task.detached(priority: .userInitiated) {
                let src = URL(fileURLWithPath: NSHomeDirectory() + "/Documents/test.archive")
                guard let data = try? Data(contentsOf: src) else { return "no test.archive" }
                do {
                    try Hotd0g.writeCreating(StatusBarArchive.path, data)
                    let readback = (try? Hotd0g.readOptional(StatusBarArchive.path)) ?? nil
                    return "copied \(data.count)B readback=\(readback?.count ?? 0)B"
                } catch {
                    return "failed: \(error.localizedDescription)"
                }
            }.value
            NSLog("[Samae] statuscopy %@", result)
            SamaeLog.shared.append("[selftest] statuscopy \(result)")
        }
        if mode == "tone" || mode == "all" {
            let diag: String = await Task.detached { ToneStore.shared.diagnostics() }.value
            NSLog("[Samae] tone diagnostics:\n%@", diag)
        }
        if mode == "all" {
            let diag: String = await Task.detached { CardStore.shared.diagnostics() }.value
            NSLog("[Samae] card diagnostics:\n%@", diag)
        }
    }

    /// 命令行自检：-e '{"CARDFACE_SELFTEST":"apply"}' 启动后直接把测试图写进一张卡，
    /// 方便用 devicectl --console 做无人值守验证；"restore" 则还原最近一次备份。
    private func runSelfTestIfNeeded() async {
        let env = ProcessInfo.processInfo.environment
        guard let mode = env["CARDFACE_SELFTEST"], !mode.isEmpty else { return }
        NSLog("[CardFace] selftest mode=%@", mode)
        guard let root = CardStore.shared.cardsRoot else {
            NSLog("[CardFace] selftest: no cards root")
            return
        }
        let wanted = env["CARDFACE_CARD"] ?? ""
        var card = cards.first { !wanted.isEmpty && $0.id.localizedCaseInsensitiveContains(wanted) }
        if card == nil {
            card = cards.first { $0.artworkHash != "-" && !$0.organization.contains("Apple") }
        }
        if card == nil { card = cards.first }
        guard let target = card else {
            NSLog("[CardFace] selftest: no cards")
            return
        }
        let dir = root + "/" + target.id + ".pkpass"
        let names = ((try? FileManager.default.contentsOfDirectory(atPath: dir)) ?? []).sorted()
        NSLog("[CardFace] selftest card=%@ org=%@ files=%@", target.id, target.organization,
              names.joined(separator: ","))

        if mode == "restore" {
            if let backup = backups.first(where: { $0.cardID == target.id }) {
                await restore(backup)
                NSLog("[CardFace] selftest restored %@", backup.id)
            } else {
                NSLog("[CardFace] selftest: no backup for %@", target.id)
            }
            return
        }

        let image = Skins.testImage(label: "SELFTEST \(target.id.prefix(8))")
        guard let png = Skins.png(from: Skins.normalize(image), size: Skins.cardSize) else {
            NSLog("[CardFace] selftest: png failed")
            return
        }
        await apply(pngData: png, to: target)
        NSLog("[CardFace] selftest done alert=%@", alertMessage ?? "-")
        let files = ((try? FileManager.default.contentsOfDirectory(atPath: dir)) ?? []).sorted()
        NSLog("[CardFace] selftest after files=%@", files.joined(separator: ","))
    }

    func rescan(showSpinner: Bool = true) async {
        if showSpinner { busy = true; busyTitle = L("Scanning Wallet…") }
        defer { busy = false }
        let store = CardStore.shared
        let result: Result<[WalletCard], Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try store.scan()) } catch { return .failure(error) }
        }.value
        switch result {
        case .success(let cards):
            self.cards = cards
            self.errorText = nil
            SamaeLog.shared.append("[wallet] scan: \(cards.count) cards via \(store.accessMethod)")
        case .failure(let error):
            self.errorText = error.localizedDescription
            SamaeLog.shared.append("[wallet] scan failed: \(error.localizedDescription)")
        }
        backups = await Task.detached { store.backups() }.value
    }

    func apply(pngData: Data, to card: WalletCard) async {
        guard !busy else { return }
        busy = true
        busyTitle = L("Writing") + " \(card.displayName)…"
        log = []
        let collector = LineCollector(tag: "wallet")
        let store = CardStore.shared
        let result: Result<CardStore.ApplyResult, Error> = await Task.detached(priority: .userInitiated) {
            do {
                return .success(try store.apply(pngData: pngData, to: card, log: { collector.add($0) }))
            } catch {
                collector.add("❌ \(error.localizedDescription)")
                return .failure(error)
            }
        }.value
        busy = false
        log = collector.snapshot
        switch result {
        case .success(let applied):
            alertMessage = String(format: L("Wrote %d files (sha256 %@…). Force-quit Wallet and reopen it to refresh the artwork."), applied.written, String(applied.artworkHash.prefix(12)))
        case .failure(let error):
            alertMessage = L("Failed: ") + error.localizedDescription
        }
        await rescan(showSpinner: false)
    }

    func applyBulk(_ jobs: [(card: WalletCard, png: Data)], title: String) async {
        guard !busy, !jobs.isEmpty else { return }
        busy = true
        busyTitle = title
        log = []
        let collector = LineCollector(tag: "wallet")
        let store = CardStore.shared
        let results: [String] = await Task.detached(priority: .userInitiated) {
            var lines: [String] = []
            for job in jobs {
                do {
                    let applied = try store.apply(pngData: job.png, to: job.card, log: { collector.add($0) })
                    lines.append("\u{2713} \(job.card.displayName): wrote \(applied.written) files")
                } catch {
                    collector.add("\u{274C} \(job.card.displayName): \(error.localizedDescription)")
                    lines.append("\u{2717} \(job.card.displayName): \(error.localizedDescription)")
                }
            }
            return lines
        }.value
        busy = false
        log = collector.snapshot
        alertMessage = results.joined(separator: "\n")
            + "\n" + L("Force-quit Wallet and reopen it to refresh the artwork.")
        await rescan(showSpinner: false)
    }

    func restore(_ entry: BackupEntry) async {
        guard !busy else { return }
        busy = true
        busyTitle = L("Restoring") + " \(entry.cardName)…"
        log = []
        let collector = LineCollector(tag: "backups")
        let store = CardStore.shared
        let result: Result<Int, Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try store.restore(backupID: entry.id, log: { collector.add($0) })) }
            catch {
                collector.add("❌ \(error.localizedDescription)")
                return .failure(error)
            }
        }.value
        busy = false
        log = collector.snapshot
        switch result {
        case .success(let count):
            alertMessage = String(format: L("Restored %d files. Force-quit Wallet and reopen it to apply."), count)
        case .failure(let error):
            alertMessage = L("Restore failed: ") + error.localizedDescription
        }
        await rescan(showSpinner: false)
    }

    func deleteBackup(_ entry: BackupEntry) {
        CardStore.shared.deleteBackup(backupID: entry.id)
        backups = CardStore.shared.backups()
    }

    func runDiagnostics() async {
        guard !busy else { return }
        busy = true
        busyTitle = L("Running diagnostics…")
        let text = await Task.detached(priority: .userInitiated) {
            CardStore.shared.diagnostics()
        }.value
        diagnostics = text
        busy = false
    }

}
