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
    /// True while Terminus releases its kernel session before NeoSpring starts.
    @Published private(set) var isPreparingRespring = false
    /// True when no carrier folder has been chosen yet (blobswap route).
    @Published var needsCarrier = false
    @Published var carrierPath: String?
    @Published var accessTestResult: AccessCheckReport?
    @Published private(set) var isTestingAccess = false
    @Published var carrierError: String?
    @Published var terminusActive = false
    @Published var terminusStatus = ""
    @Published var isStartingTerminus = false
    /// True while the opt-in native SpringBoard runtime owns the hooks.
    @Published private(set) var isSamaeNativeMode = false
    private var isEstablishingAccess = false
    private var isPreparingFallback = false
    private var isResumingTerminusAfterRespring = false
    private var isWarmingTerminusKernel = false
    private var terminusWarmTask: Task<Bool, Never>?
    private var terminusWarmGeneration = 0
    private var lastTerminusWarmFailure: Date?
    private static let terminusWarmFailureCooldown: TimeInterval = 30
    /// Set by the explicit Stop Terminus action. It suppresses automatic
    /// re-warming until Run Terminus, Test Access or a fresh app process.
    @Published private(set) var isTerminusStopped = false
    @Published private(set) var isStoppingTerminus = false
    private static let terminusResumeBootKey = "Samae.terminus.resumeBoot"
    /// True once the selected iOS-version route has finished the same full
    /// setup Test Access performs: connect the helper, grant the paths the
    /// system tools use, and open the Terminus backend where applicable.
    @Published private(set) var accessEstablished = false

    /// Present the WebKit-based NeoSpring respring (ported from GestaltX).
    func respring() {
        guard !isRespringing, !isPreparingRespring else { return }
        // A warm-up started by the cached-token path can still be bringing the
        // ANE carrier up. Waiting for it to finish means the normal cleanup
        // below sees the resulting session and releases it, instead of the
        // respring racing a fresh acquisition.
        if let warm = terminusWarmTask {
            isPreparingRespring = true
            Task { [weak self] in
                _ = await warm.value
                guard let self else { return }
                self.terminusWarmTask = nil
                self.isWarmingTerminusKernel = false
                self.isPreparingRespring = false
                self.respring()
            }
            return
        }
        SamaeLog.shared.append("[springboard] respring requested (NeoSpring)")
        if SamaeTerminusAccess.isSupported, SamaeTerminusAccess.shouldUseTerminus,
           !SamaeTerminusAccess.requiresManualStart, !isSamaeNativeMode,
           !isTerminusStopped {
            noteTerminusResumeAfterRespring()
        }
        // A live session owns SpringBoard's target thread. Stop its loops and
        // clean up the live overlays before releasing the kernel for respring.
        SamaeTerminusLiveMode.shared.stop()
        // A respring can end this process before the background cleanup runs.
        // Release the Terminus kernel/socket carrier first, as Terminus does
        // before its own respring; otherwise the kernel can panic in sbflush
        // and reboot the device instead of merely restarting SpringBoard.
        guard SamaeTerminusKernelSessionActive() else {
            isRespringing = true
            return
        }
        isPreparingRespring = true
        Task { [weak self] in
            let released = await Task.detached(priority: .userInitiated) { () -> Bool in
                guard SamaeTerminusKernelSessionActive() else { return false }
                SamaeTerminusReleaseKernelSession()
                return true
            }.value
            guard let self else { return }
            if released {
                SamaeLog.shared.append("[terminus] Kernel session released before respring")
            }
            self.isPreparingRespring = false
            self.isRespringing = true
        }
    }

    // MARK: - Terminus resume after respring

    private static var bootSessionIdentifier: String {
        var buffer = [CChar](repeating: 0, count: 64)
        var size = buffer.count
        guard sysctlbyname("kern.bootsessionuuid", &buffer, &size, nil, 0) == 0 else { return "" }
        return String(cString: buffer)
    }

    /// One background kernel warm-up at a time. File-access tokens can be live
    /// while the ANE/kernel session is not, so this also runs after a launch
    /// that reused cached tokens. The C backend has its own ready fast path.
    private func warmTerminusKernelInBackground() {
        // Opening another tool must not retry a failed ANE chain on every tap.
        // A tool action still asks EnsureBackend directly, and an explicit
        // Test Access / Run Terminus clears this cooldown.
        if let failure = lastTerminusWarmFailure,
           Date().timeIntervalSince(failure) < Self.terminusWarmFailureCooldown { return }
        guard !isRespringing,
              !isPreparingRespring,
              !isWarmingTerminusKernel,
              !isTerminusStopped,
              !isSamaeNativeMode,
              SamaeTerminusAccess.isSupported,
              SamaeTerminusAccess.isActive,
              !SamaeTerminusAccess.requiresManualStart,
              !SamaeTerminusKernelSessionActive() else { return }
        isWarmingTerminusKernel = true
        terminusWarmGeneration += 1
        let generation = terminusWarmGeneration
        SamaeLog.shared.append("[access] warming Terminus kernel session")
        let warm = Task.detached(priority: .userInitiated) {
            terminus_warm_kernel_backend()
        }
        terminusWarmTask = warm
        Task { [weak self] in
            let warmed = await warm.value
            guard let self else { return }
            // A Stop Terminus action (or a newer warm-up) supersedes this one;
            // that owner has already reset the flags and set the final status.
            guard generation == self.terminusWarmGeneration else { return }
            self.isWarmingTerminusKernel = false
            self.terminusWarmTask = nil
            self.terminusActive = SamaeTerminusAccess.isActive
            self.terminusStatus = SamaeTerminusAccess.statusText
            if warmed {
                self.lastTerminusWarmFailure = nil
                SamaeLog.shared.append("[access] Terminus kernel session ready")
            } else {
                self.lastTerminusWarmFailure = Date()
                SamaeLog.shared.append("[access] Terminus kernel warm-up did not finish")
            }
        }
    }

    /// Release Terminus's kernel/ANE and SpringBoard session right now while
    /// keeping the boot's file-access tokens. This is the safe-exit action
    /// requested in issue #80: a user who is about to quit Samae no longer has
    /// to wait for the ten-second background cleanup before closing the app.
    /// Run Terminus starts a fresh session again.
    func stopTerminus() {
        guard SamaeTerminusAccess.isSupported, !isSamaeNativeMode,
              !isStoppingTerminus else { return }
        isTerminusStopped = true
        isStoppingTerminus = true
        terminusStatus = L("Stopping Terminus…")
        // A running warm-up belongs to the old session. Invalidate its
        // completion so it cannot put "ready" back after the release.
        terminusWarmGeneration += 1
        SamaeLog.shared.append("[access] stopping the Terminus kernel session")
        Task { [weak self] in
            guard let self else { return }
            if let warm = self.terminusWarmTask {
                _ = await warm.value
            }
            self.terminusWarmTask = nil
            self.isWarmingTerminusKernel = false
            // Stop the audio keep-alive and its SpringBoard session while the
            // kernel is still available; the C release below parks the carrier.
            SamaeTerminusLiveMode.shared.stop()
            let released = await Task.detached(priority: .userInitiated) { () -> Bool in
                guard SamaeTerminusKernelSessionActive() else { return false }
                SamaeTerminusReleaseKernelSession()
                return true
            }.value
            self.isStoppingTerminus = false
            self.terminusActive = SamaeTerminusAccess.isActive
            self.terminusStatus = released
                ? L("Terminus stopped. File access stays on until Samae quits.")
                : L("Terminus is already stopped.")
            SamaeLog.shared.append(released
                ? "[access] Terminus kernel session stopped by the user"
                : "[access] Terminus kernel session was already stopped")
        }
    }

    /// A kernel/ANE session cannot be kept alive across a SpringBoard restart:
    /// the socket carrier must be restored first or iOS can panic in sbflush.
    /// The boot-scoped sandbox tokens can survive, so note the respring and
    /// re-consume them plus warm the kernel backend automatically on return.
    private func noteTerminusResumeAfterRespring() {
        let boot = Self.bootSessionIdentifier
        guard !boot.isEmpty else { return }
        let defaults = UserDefaults.standard
        defaults.set(boot, forKey: Self.terminusResumeBootKey)
        defaults.synchronize()
    }

    /// Called when the app becomes active again. It does nothing unless Samae's
    /// own respring path marked this boot for an automatic resume.
    func resumeTerminusAfterRespring() {
        guard !isSamaeNativeMode,
              SamaeTerminusAccess.isSupported,
              SamaeTerminusAccess.shouldUseTerminus,
              !SamaeTerminusAccess.requiresManualStart,
              !isTerminusStopped,
              !isResumingTerminusAfterRespring else { return }
        let defaults = UserDefaults.standard
        guard let savedBoot = defaults.string(forKey: Self.terminusResumeBootKey) else { return }
        guard !savedBoot.isEmpty, savedBoot == Self.bootSessionIdentifier else {
            defaults.removeObject(forKey: Self.terminusResumeBootKey)
            return
        }
        defaults.removeObject(forKey: Self.terminusResumeBootKey)
        defaults.synchronize()
        isResumingTerminusAfterRespring = true
        lastTerminusWarmFailure = nil
        SamaeLog.shared.append("[access] respring finished; restoring Terminus automatically")
        Task { [weak self] in
            guard let self else { return }
            let ready = await self.ensureAccessReady()
            if ready { self.warmTerminusKernelInBackground() }
            self.isResumingTerminusAfterRespring = false
            self.terminusActive = SamaeTerminusAccess.isActive
            self.terminusStatus = SamaeTerminusAccess.statusText
            if ready {
                SamaeLog.shared.append("[access] Terminus access restored after respring")
            }
        }
    }

    var cardsRoot: String? { CardStore.shared.cardsRoot }
    var accessMethod: String { CardStore.shared.accessMethod }
    var hasCarrier: Bool { carrierPath != nil }
    /// The effective route. This flips to false after Terminus fails, so the
    /// Settings screen offers the hotd0g fallback instead of another dead end.
    var isTerminusMode: Bool {
        !isSamaeNativeMode && SamaeTerminusAccess.shouldUseTerminus
    }
    /// Terminus-only tools are shown only while Terminus access is actually
    /// active, not merely because the device is on a Terminus-capable build.
    var isTerminusUser: Bool {
        isTerminusMode && (terminusActive || SamaeTerminusAccess.isActive)
    }

    /// Releases Samae's Terminus engine before the native runtime's own kernel engine is
    /// allowed to start. The two SpringBoard exception channels cannot own the
    /// main thread at the same time.
    @MainActor
    func enterSamaeNativeMode() async {
        guard !isSamaeNativeMode else {
            SamaeNativeRuntimePrepare()
            return
        }
        isSamaeNativeMode = true
        SamaeTerminusAccess.setNativeHookMode(true)
        SamaeTerminusLiveMode.shared.stop()
        if SamaeTerminusKernelSessionActive() {
            await Task.detached(priority: .userInitiated) {
                SamaeTerminusReleaseKernelSession()
            }.value
        }
        SamaeLog.shared.append("[samae-native] Native mode selected; Samae Terminus released")
        SamaeNativeRuntimePrepare()
    }

    /// Called when the native screen closes. Once the runtime has installed hooks,
    /// its exception channel lives until this process exits; in that case
    /// Samae's Terminus engine stays disabled for the rest of this run.
    @MainActor
    func leaveSamaeNativeModeIfIdle() {
        guard isSamaeNativeMode, !SamaeNativeRuntimeReady() else { return }
        SamaeTerminusAccess.setNativeHookMode(false)
        isSamaeNativeMode = false
        SamaeLog.shared.append("[samae-native] Native runtime closed before injection; Samae Terminus route restored")
    }
    /// Whether file access actually works now — Terminus, a carrier, an
    /// imported token, or an unsandboxed build all count. A failed Terminus run
    /// uses the same hotd0g/carrier readiness checks as the other versions.
    var accessReady: Bool {
        if Hotd0g.isUnsandboxed { return true }
        guard accessEstablished else { return false }
        if SamaeTerminusAccess.shouldUseTerminus {
            return terminusActive || SamaeTerminusAccess.isActive || Hotd0g.hasBroadToken
        }
        return carrierPath != nil || Hotd0g.hasBroadToken || Hotd0g.carrierHasFpid
    }
    var carrierDetail: String {
        if Hotd0g.isUnsandboxed { return L("Full access — no sandbox") }
        if SamaeJailbreak.isJailbreakEdition {
            return L("Direct access unavailable — reinstall the matching Samae JB package")
        }
        if SamaeTerminusAccess.shouldUseTerminus {
            if terminusActive || SamaeTerminusAccess.isActive {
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

    /// Waits briefly until file access is usable, kicking the access route if it
    /// hasn't started yet. Tools that scan system paths when they appear call
    /// this first so they don't run before the exploit/token is ready — which is
    /// what made a first scan come back empty until Test Access was pressed.
    /// Actually opens full file access — the same establishment Test Access
    /// performs (a Terminus retry, then the hotd0g carrier + XPC broad token +
    /// MobileGestalt token). Runs off the main thread. Returns once access is
    /// usable. Tools that read system paths on appear call this first; it does
    /// the work rather than polling a flag that the launch warm-up never flips.
    @discardableResult
    func ensureAccessReady() async -> Bool {
        // Let an in-flight launch Terminus attempt finish before starting our own.
        while isStartingTerminus || isPreparingFallback {
            try? await Task.sleep(nanoseconds: 100_000_000)
        }
        if accessEstablished {
            warmTerminusKernelInBackground()
            return true
        }
        if isEstablishingAccess {
            while isEstablishingAccess && !accessEstablished {
                try? await Task.sleep(nanoseconds: 100_000_000)
            }
            return accessEstablished
        }
        isEstablishingAccess = true
        defer { isEstablishingAccess = false }
        let ok = await Task.detached(priority: .userInitiated) {
            AppModel.forceEstablishAccess()
        }.value
        // Reflect the resulting state on the main actor.
        terminusActive = SamaeTerminusAccess.isActive
        if SamaeTerminusAccess.shouldUseTerminus { terminusStatus = SamaeTerminusAccess.statusText }
        if !SamaeJailbreak.isJailbreakEdition, carrierPath == nil {
            carrierPath = Hotd0g.restoreCarrier()
        }
        if ok { accessEstablished = true }
        if ok && !SamaePersistentBackups.isPersistent {
            // The app-container probe may fail before the access route is
            // ready. Retry once access works, before a tool can create backups.
            _ = await Task.detached(priority: .utility) {
                SamaePersistentBackups.prepare()
            }.value
        }
        needsCarrier = !SamaeJailbreak.isJailbreakEdition
            && !accessEstablished && !Hotd0g.isUnsandboxed && !Hotd0g.hasBroadToken
        if SamaeTerminusAccess.isActive && !SamaeTerminusAccess.requiresManualStart {
            // Load the ANE/kernel backend in the background so the first
            // Terminus tweak does not have to wait for it.
            warmTerminusKernelInBackground()
        }
        return accessEstablished
    }

    /// The access-establishment work, off the main thread. This is the same
    /// route Test Access uses: retry Terminus when the build supports it,
    /// otherwise open the hotd0g carrier, connect the helper and grant every
    /// root the system tools scan (Library, FrontBoard, app containers, shared
    /// groups, SplashBoard and Caches). MobileGestalt is warmed separately so
    /// file access is not held up by its App Group race.
    nonisolated static func forceEstablishAccess() -> Bool {
        #if SAMAESP_JAILBREAK
        // Never try Terminus, the hotd0g helper or a carrier in this edition.
        return Hotd0g.isUnsandboxed
        #else
        if Hotd0g.isUnsandboxed { return true }
        // Retry once even after a fallback latch. The launch path is allowed
        // only one attempt; a transient kernelcache/ANE failure should not make
        // the user press Test Access to try again.
        if SamaeTerminusAccess.isSupported,
           SamaeTerminusAccess.ensureAccess(retry: true, userInitiated: false) { return true }
        _ = Hotd0g.autoDiscoverCarrier()
        _ = Hotd0g.connect()

        let paths = [
            "/private/var/mobile/Library",
            "/private/var/mobile/Library/FrontBoard",
            "/private/var/mobile/Library/Caches",
            "/private/var/mobile/Library/SplashBoard/Snapshots",
            "/private/var/mobile/Library/CallServices/Greetings/default",
            "/private/var/mobile/Containers/Data/Application",
            ContainerLookup.appGroupRoot,
            ContainerLookup.bundleRoot,
        ]
        var granted = 0
        for path in Set(paths) {
            do {
                try Hotd0g.grant(path)
                granted += 1
            } catch {
                SamaeLog.shared.append("[access] prepare grant failed for \(path): \(error.localizedDescription)")
            }
        }
        return granted > 0 || SamaeTerminusAccess.isActive || Hotd0g.isUnsandboxed
        #endif
    }

    func bootstrap() async {
        guard cards.isEmpty else { return }
        Hotd0g.installLogger()
        SamaeLog.shared.append("[app] Samae \(Brand.version) (\(Brand.build)) · iOS \(UIDevice.current.systemVersion) · \(DeviceIdentity.displayName)")
        SamaeLog.shared.append("[app] signing: " + Hotd0g.signingSummary())
        if SamaeJailbreak.isJailbreakEdition {
            SamaeLog.shared.append("[access] Samae JB uses direct filesystem access; Terminus, hotd0g and Splork are disabled")
            needsCarrier = false
            carrierPath = nil
            carrierError = nil
            if !Hotd0g.isUnsandboxed {
                alertMessage = SamaeJailbreak.accessUnavailableMessage
            }
        } else if SamaeTerminusAccess.shouldUseTerminus {
            SamaeLog.shared.append("[access] Terminus preferred (iOS 27.0–27.2.1, build 24A/24B); automatic hotd0g/Splork fallback is enabled")
            needsCarrier = false
            carrierError = nil
            startTerminus()
        } else {
            await prepareHotd0gAccess()
            reportSigningMismatchIfNeeded()
        }
        // Establish the full route immediately, in the background. A carrier
        // or Terminus token alone is not enough: the hotd0g path also needs
        // its XPC connection and the per-path grants that System Caches, App
        // Launch Images, App Sounds and Call Tones use.
        Task { [weak self] in
            _ = await self?.ensureAccessReady()
        }
        await rescan(showSpinner: cards.isEmpty)
        await runSelfTestIfNeeded()
        await runSamaeSelfTestIfNeeded()
        if ProcessInfo.processInfo.environment["FACET_RESPRING"] != nil {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            respring()
        }
    }

    /// Restores/auto-discovers the carrier before the MobileGestalt token:
    /// Splork's 27.3+ App Group race gets its parent grant through the
    /// carrier/Photos route. This is also the automatic route after Terminus
    /// fails on iOS 27.0–27.2.1.
    private func prepareHotd0gAccess() async {
        carrierPath = Hotd0g.restoreCarrier()
        if carrierPath == nil {
            let found = await Task.detached { Hotd0g.autoDiscoverCarrier() }.value
            if found, Hotd0g.carrierHasFpid {
                carrierPath = Hotd0g.restoreCarrier() ?? L("Automatic (On My iPhone)")
            }
        }
        SamaeLog.shared.append("[access] carrier status: \(Hotd0g.carrierStatus())")
        if let carrierPath {
            SamaeLog.shared.append("[access] carrier folder: \(carrierPath)")
        } else {
            SamaeLog.shared.append("[access] no carrier folder yet; choose one under On My iPhone")
        }
        // MobileGestalt token: latest Splork (legacy Caches symlink on <= 27.2,
        // LiveContainer-protected App Group race on 27.3+). Tokens die with the
        // process, so this runs on every launch and after a Terminus fallback.
        // The 27.3+ race can take seconds and is not needed for launch or plain
        // file access, so warm it after the UI is up instead of blocking startup.
        SamaeLog.shared.append("[access] Splork token warm-up queued in the background")
        prewarmSplorkToken()
        needsCarrier = carrierPath == nil && !Hotd0g.isUnsandboxed && !Hotd0g.hasBroadToken
    }

    /// Starts the Splork/MobileGestalt token race after launch. MobileGestalt
    /// reads still acquire on demand; this only makes the token ready sooner.
    private func prewarmSplorkToken() {
        Task.detached(priority: .utility) {
            let acquired = MCMExploit.acquireAutoToken()
            SamaeLog.shared.append("[access] MobileGestalt: \(MCMExploit.statusDetail)")
            if acquired {
                SamaeLog.shared.append("[access] MobileGestalt token active for \(MCMExploit.defaultTarget)")
            }
        }
    }

    private func reportSigningMismatchIfNeeded() {
        guard !SamaeJailbreak.isJailbreakEdition else { return }
        guard Hotd0g.bundleMismatch() else { return }
        let appID = Hotd0g.signingAppIdentifier
        let bundleID = Bundle.main.bundleIdentifier ?? "?"
        SamaeLog.shared.append("[app] the signature application-identifier \(appID) does not match bundle \(bundleID); siriactionsd will refuse XPC (4097)")
        alertMessage = L("This build's signature uses application-identifier ") + appID
            + L(", but the bundle ID is ") + bundleID
            + L(". The helper service refuses that mismatch (4097). Re-sign with a provisioning profile whose App ID matches the bundle ID (or a wildcard). The MobileGestalt token only covers the MobileGestalt cache; Library tools need the matching signature.")
    }

    /// Starts the automatic Terminus route. The full run can download the
    /// exact kernelcache and take seconds, so it never blocks the UI. If it
    /// fails on iOS 27.0–27.2.1, the same process immediately switches to the
    /// automatic hotd0g carrier + Splork fallback. Explicit retries use
    /// `retry: true`; the launch path tries once per process. `userInitiated`
    /// is required for a fresh A18/M4 chain, matching Terminus's safety gate.
    func startTerminus(retry: Bool = false, userInitiated: Bool = false) {
        guard SamaeTerminusAccess.isSupported else { return }
        if isStartingTerminus { return }
        if retry || userInitiated {
            isTerminusStopped = false
            lastTerminusWarmFailure = nil
        }
        if retry { SamaeTerminusAccess.resetUnfinishedAttempts() }
        if SamaeTerminusAccess.isActive && !retry {
            terminusActive = true
            terminusStatus = SamaeTerminusAccess.statusText
            // Cached boot tokens make access active without a live kernel
            // session. Start its warm-up now instead of waiting for the first
            // tool to ask for it.
            warmTerminusKernelInBackground()
            return
        }
        isStartingTerminus = true
        terminusStatus = L("Starting Terminus…")
        Task { [weak self] in
            let outcome = await Task.detached(priority: .userInitiated) {
                let ok = SamaeTerminusAccess.ensureAccess(retry: retry,
                                                     userInitiated: userInitiated)
                return (ok, SamaeTerminusAccess.statusText)
            }.value
            guard let self else { return }
            self.isStartingTerminus = false
            self.terminusActive = outcome.0
            self.terminusStatus = outcome.1
            SamaeLog.shared.append("[access] Terminus: \(outcome.1)")
            if outcome.0 {
                self.needsCarrier = false
                self.accessEstablished = true
                self.terminusStatus = outcome.1
                self.warmTerminusKernelInBackground()
            } else if SamaeTerminusAccess.isFallbackActive {
                self.accessEstablished = false
                self.isPreparingFallback = true
                await self.prepareHotd0gAccess()
                self.reportSigningMismatchIfNeeded()
                self.isPreparingFallback = false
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
            accessEstablished = false
            SamaeLog.shared.append("[access] carrier folder: \(carrierPath ?? "?")")
            SamaeLog.shared.append("[access] carrier status: \(Hotd0g.carrierStatus())")
            Task { [weak self] in
                _ = await self?.ensureAccessReady()
            }
        } catch {
            needsCarrier = true
            carrierError = L("The carrier folder could not be saved: ") + error.localizedDescription
            SamaeLog.shared.append("[access] carrier failed: \(error.localizedDescription)")
        }
    }

    /// Jailbreak/TrollStore access check. This deliberately touches only
    /// syscalls and local code-signing information: it must never connect the
    /// hotd0g shim, start Terminus or mint a Splork token.
    private func testJailbreakAccess() {
        Task.detached(priority: .userInitiated) {
            var checks: [AccessCheckReport.Check] = []
            var sections: [String] = []
            var checkedPaths = 0
            var readablePaths = 0
            let direct = Hotd0g.isUnsandboxed

            func check(_ title: String, _ status: AccessCheckReport.Status, _ detail: String = "") {
                checks.append(.init(title: title, status: status, detail: detail))
            }

            let signing = Hotd0g.signingSummary()
            sections.append("\u{1F527} " + L("Signing"))
            sections.append("   " + signing)

            check(L("Direct filesystem access"), direct ? .works : .unavailable,
                  direct ? L("No sandbox") : L("No-sandbox entitlement is not active"))
            sections.append("")
            sections.append("\u{1F513} " + L("Direct access"))
            sections.append("   " + (direct ? "\u{2705}" : "\u{274C}") + " " + L("No sandbox"))

            var helperError: NSString?
            let helperReady = direct && SamaeJailbreakRootProbe(&helperError)
            check(L("Root helper"), helperReady ? .works : .unavailable,
                  helperReady ? L("One-shot root write for protected data-volume files")
                              : ((helperError as String?) ?? L("Root helper is unavailable.")))
            sections.append("")
            sections.append("\u{1F510} " + L("Root helper"))
            sections.append("   " + (helperReady ? "\u{2705}" : "\u{274C}") + " "
                + (helperReady ? L("One-shot root write ready")
                               : ((helperError as String?) ?? L("Unavailable"))))

            let hasGroup = Hotd0g.hasAppGroup
            let groupID = Hotd0g.appGroupIdentifier ?? "-"
            let groupReadable = Hotd0g.appGroupRoot.map {
                FileManager.default.isReadableFile(atPath: $0)
            } ?? false
            check(L("App Groups"), groupReadable ? .works : (hasGroup ? .limited : .unavailable),
                  hasGroup ? groupID : L("No available App Group container."))
            sections.append("")
            sections.append("\u{1F4E6} " + L("App Group"))
            sections.append("   " + (groupReadable ? "\u{2705}" : "\u{274C}") + " " + groupID)

            sections.append("")
            sections.append("\u{1F4C2} " + L("Representative paths"))
            var paths: [(String, String)] = [
                (L("Applications"), "/Applications"),
                (L("System Library"), "/private/var/mobile/Library"),
                ("FrontBoard", "/private/var/mobile/Library/FrontBoard"),
                (L("App Data"), "/private/var/mobile/Containers/Data/Application"),
            ]
            if let groupRoot = Hotd0g.appGroupRoot {
                paths.append((L("Shared App Groups"), groupRoot))
            }
            for (short, path) in paths {
                checkedPaths += 1
                let readable = FileManager.default.isReadableFile(atPath: path)
                if readable { readablePaths += 1 }
                check(short, readable ? .works : .unavailable, path)
                sections.append("   " + (readable ? "\u{2705}" : "\u{274C}")
                    + " " + short + "  (" + path + ")")
            }

            sections.append("")
            sections.append("\u{1F4BE} " + L("MobileGestalt cache"))
            let cache = direct ? MCMExploit.readMobileGestalt() : nil
            check(L("MobileGestalt cache"), cache == nil ? .unavailable : .works,
                  cache.map { String(format: L("Readable (%@)"),
                                     String(format: "%.1f KB", Double($0.count) / 1024.0)) }
                      ?? L("Unreadable"))
            if let data = cache {
                let kb = String(format: "%.1f KB", Double(data.count) / 1024.0)
                sections.append("   \u{2705} " + String(format: L("Readable (%@)"), kb))
            } else {
                sections.append("   \u{274C} " + L("Unreadable"))
            }

            let accessSummary: String
            if !direct {
                accessSummary = L("Samae JB could not open the direct access route. Reinstall the matching Samae JB package; this build never falls back to Terminus or the hotd0g helper.")
            } else if readablePaths == checkedPaths {
                accessSummary = L("Samae JB has direct filesystem access and could read all the system locations it checked.")
            } else if readablePaths > 0 {
                accessSummary = String(format: L("Samae JB has direct filesystem access but could read only %d of %d system locations."),
                                       readablePaths, checkedPaths)
            } else {
                accessSummary = L("Samae JB has direct filesystem access but couldn’t read the checked system locations.")
            }

            let text = sections.joined(separator: "\n")
            NSLog("[Samae] access-test\n%@", text)
            SamaeLog.shared.append("[access] " + text)
            await MainActor.run {
                self.terminusActive = false
                self.terminusStatus = ""
                self.carrierPath = nil
                self.needsCarrier = false
                self.accessEstablished = direct
                self.isTestingAccess = false
                self.accessTestResult = AccessCheckReport(
                    checks: checks,
                    summary: [L("Access method: direct filesystem access (jailbreak or TrollStore)."),
                              accessSummary].joined(separator: "\n"),
                    signing: signing)
            }
        }
    }

    /// Grants a few representative paths and reports each stage. Runs off the
    /// main thread because the shim blocks on XPC replies.
    func testAccess() {
        guard !isTestingAccess else { return }
        isTestingAccess = true
        if SamaeJailbreak.isJailbreakEdition {
            testJailbreakAccess()
            return
        }
        Task.detached(priority: .userInitiated) {
            func badge(_ ok: Bool) -> String { ok ? "\u{2705}" : "\u{274C}" }
            let terminusBuild = SamaeTerminusAccess.isSupported
            var terminusOK = false
            var terminusStatus = ""
            if terminusBuild {
                SamaeTerminusAccess.resetUnfinishedAttempts()
                terminusOK = SamaeTerminusAccess.ensureAccess(retry: true,
                                                         userInitiated: true)
                terminusStatus = SamaeTerminusAccess.statusText
            }
            // If that failed on 27.0–27.2.1, prepare the same automatic
            // hotd0g/Splork fallback used by the launch path before probing it.
            if SamaeTerminusAccess.isFallbackActive {
                _ = Hotd0g.autoDiscoverCarrier()
                _ = MCMExploit.acquireAutoToken()
            }
            let terminusMode = SamaeTerminusAccess.shouldUseTerminus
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
                let roots = SamaeTerminusAccess.consumedRoots
                if !roots.isEmpty {
                    sections.append("   " + L("Covered roots: ") + roots.joined(separator: ", "))
                }
            } else {
                if terminusBuild {
                    check(L("Terminus access"), .unavailable, terminusStatus)
                    sections.append("")
                    sections.append("\u{1F9E0} " + L("Terminus (iOS 27.0–27.2.1)"))
                    sections.append("   " + badge(false) + " " + L("Kernel read/write and sandbox tokens"))
                    if !terminusStatus.isEmpty { sections.append("   " + terminusStatus) }
                }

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
            let carrierAtEnd = terminusMode ? nil : Hotd0g.restoreCarrier()
            let needsCarrier = !terminusMode && carrierAtEnd == nil
                && !Hotd0g.isUnsandboxed && !Hotd0g.hasBroadToken
            await MainActor.run {
                self.terminusActive = terminusOK
                self.terminusStatus = terminusStatus
                if SamaeTerminusKernelSessionActive() {
                    self.isTerminusStopped = false
                }
                self.carrierPath = carrierAtEnd
                self.needsCarrier = needsCarrier
                self.accessEstablished = terminusMode
                    ? (terminusOK && readablePaths > 0)
                    : (readablePaths > 0 || Hotd0g.isUnsandboxed)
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
                    _ = try StatusBarStore.shared.apply(cfg) { NSLog("[Samae] %@", $0) }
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
                    _ = try StatusBarStore.shared.restore { NSLog("[Samae] %@", $0) }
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

    /// The persistent backup links may be created after the first scan (for
    /// example after the access route becomes ready). Refresh the Wallet
    /// backup list without running a full Wallet scan.
    func reloadBackups() {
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
