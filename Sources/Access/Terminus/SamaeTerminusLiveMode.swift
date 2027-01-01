// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusLiveMode.swift
//  Samae
//
//  Owns the opt-in Live Tweaks session, its silent-audio background keep-alive,
//  and the safety stop when the SpringBoard session or audio assertion ends.

import Foundation
import AVFoundation
import UIKit

@MainActor
final class SamaeTerminusLiveMode: ObservableObject {
    static let shared = SamaeTerminusLiveMode()

    @Published private(set) var isActive = false
    @Published private(set) var status = ""

    private var player: AVAudioPlayer?
    private var observerTokens: [NSObjectProtocol] = []
    private var monitorTask: Task<Void, Never>?
    private var installed = false
    private var operationHolds = 0

    private init() {
        installObservers()
    }

    var isNativeSessionActive: Bool { SamaeTerminusLiveTweaksActive() }
    var isNativeSessionHealthy: Bool { SamaeTerminusLiveTweaksHealthy() }
    var isSupported: Bool { SamaeTerminusLiveTweaksSupported() }
    var hasOperationKeepAlive: Bool { operationHolds > 0 }

    /// Starts the background keep-alive first, then opens the persistent
    /// SpringBoard session. Run this from the Live Tweaks screen while the
    /// app is active.
    func start(statBar: Bool, statCelsius: Bool, statNetwork: Bool,
               statCPU: Bool, statLabels: Bool, statNetworkOnly: Bool,
               nsBar: Bool, nsBarPosition: Int, nsBarTransparent: Bool,
               niceBar: Bool) async -> (Bool, String) {
        if isActive { return (true, L("Live Tweaks is already running.")) }
        guard SamaeTerminusLiveTweaksSupported() else {
            return (false, L("Live Tweaks requires the local Duo SpringBoard session and its main-run-loop pump."))
        }
        guard armAudio() else {
            return (false, L("The background audio keep-alive could not start, so Live Tweaks was not opened."))
        }
        let outcome = await Task.detached(priority: .userInitiated) { () -> (Bool, NSString?) in
            var error: NSString?
            let ok = SamaeTerminusStartLiveTweaks(
                statBar, statCelsius, statNetwork, statCPU, statLabels, statNetworkOnly,
                nsBar, nsBarPosition, nsBarTransparent, niceBar, &error)
            return (ok, error)
        }.value
        guard outcome.0 else {
            stopAudio()
            let message = (outcome.1 as String?) ?? L("Live Tweaks could not start.")
            return (false, message)
        }
        isActive = true
        status = L("Live Tweaks is running. Keep Samae running in the background; turn Live Tweaks off before closing it.")
        startMonitor()
        return (true, status)
    }

    /// Stops the session synchronously. Used by the UI, respring and app
    /// termination paths. Safe to call when not active.
    func stop() {
        if SamaeTerminusLiveTweaksActive() {
            SamaeTerminusStopLiveTweaks()
        }
        monitorTask?.cancel()
        monitorTask = nil
        if isActive {
            isActive = false
            status = L("Live Tweaks is off. Reopen Samae before starting it or another Terminus session again.")
        }
        stopAudio()
        // If this stop was caused by an audio interruption while the app was
        // already in the background, do not leave the kernel socket carrier
        // open for iOS to tear down. Foreground stop keeps the backend.
        if UIApplication.shared.applicationState == .background,
           SamaeTerminusKernelSessionActive() {
            SamaeTerminusReleaseKernelSession()
            SamaeLog.shared.append("[live] Kernel session released when background Live Tweaks stopped")
        }
    }

    /// Arms the same silent-audio assertion for a foreground operation that
    /// must not be suspended while it holds a Terminus session (App Decrypt).
    /// Live Tweaks uses its own persistent hold; the two are mutually exclusive.
    func beginOperationKeepAlive() -> Bool {
        guard !isActive else { return false }
        guard armAudio() else { return false }
        operationHolds += 1
        return true
    }

    func endOperationKeepAlive() {
        operationHolds = max(0, operationHolds - 1)
        if operationHolds == 0 && !isActive {
            stopAudio()
        }
    }

    /// Called from the lifecycle before background cleanup is scheduled.
    /// Returns false if the keep-alive failed and the caller should release the
    /// kernel/session immediately instead of waiting for suspension.
    func ensureKeepAliveForBackground() -> Bool {
        guard isActive || operationHolds > 0 else { return true }
        guard armAudio() else {
            SamaeLog.shared.append("[live] background audio keep-alive failed; stopping Live Tweaks")
            if isActive { stop() }
            return false
        }
        return true
    }

    /// Resynchronizes the published state after background expiry or a lost
    /// target session. Called on foreground and by the once-a-second monitor.
    func syncWithNative() {
        if isActive && !SamaeTerminusLiveTweaksHealthy() {
            stop()
            status = L("Live Tweaks stopped because its SpringBoard session or one of its overlays stopped responding.")
            return
        }
        let native = SamaeTerminusLiveTweaksActive()
        if native && !isActive {
            isActive = true
            startMonitor()
            _ = armAudio()
        } else if !native && isActive {
            isActive = false
            monitorTask?.cancel()
            monitorTask = nil
            stopAudio()
            status = L("Live Tweaks stopped because its SpringBoard session ended.")
        }
    }

    /// Synchronous stop for applicationWillTerminate. Does not touch SwiftUI
    /// state beyond the published flag.
    func applicationWillTerminate() {
        stop()
    }

    private func startMonitor() {
        monitorTask?.cancel()
        monitorTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                guard !Task.isCancelled, let self else { return }
                self.syncWithNative()
                if self.isActive { _ = self.armAudio() }
            }
        }
    }

    // MARK: - Keep-alive audio

    private func armAudio() -> Bool {
        if player?.isPlaying == true { return true }
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)
            if player == nil {
                guard let url = Self.silenceURL() else { return false }
                let newPlayer = try AVAudioPlayer(contentsOf: url)
                newPlayer.numberOfLoops = -1
                newPlayer.volume = 0
                newPlayer.prepareToPlay()
                player = newPlayer
            }
            guard let player, player.play() || player.isPlaying else { return false }
            return true
        } catch {
            SamaeLog.shared.append("[live] audio keep-alive failed: \(error.localizedDescription)")
            return false
        }
    }

    private func stopAudio() {
        player?.stop()
        player = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }

    private static func silenceURL() -> URL? {
        let fm = FileManager.default
        guard let caches = fm.urls(for: .cachesDirectory, in: .userDomainMask).first else { return nil }
        let url = caches.appendingPathComponent("samae_live_silence.wav", isDirectory: false)
        if fm.fileExists(atPath: url.path) { return url }
        let sampleRate: UInt32 = 44100
        let channels: UInt16 = 1
        let bits: UInt16 = 16
        let blockAlign = channels * (bits / 8)
        let dataSize = sampleRate * UInt32(blockAlign)
        var wav = Data()
        wav.append(contentsOf: Array("RIFF".utf8))
        appendLE(&wav, UInt32(36) + dataSize)
        wav.append(contentsOf: Array("WAVE".utf8))
        wav.append(contentsOf: Array("fmt ".utf8))
        appendLE(&wav, UInt32(16))
        appendLE(&wav, UInt16(1))
        appendLE(&wav, channels)
        appendLE(&wav, sampleRate)
        appendLE(&wav, sampleRate * UInt32(blockAlign))
        appendLE(&wav, blockAlign)
        appendLE(&wav, bits)
        wav.append(contentsOf: Array("data".utf8))
        appendLE(&wav, dataSize)
        wav.append(Data(count: Int(dataSize)))
        do {
            try wav.write(to: url, options: .atomic)
            return url
        } catch {
            SamaeLog.shared.append("[live] could not create silent keep-alive file: \(error.localizedDescription)")
            return nil
        }
    }

    private static func appendLE<T: FixedWidthInteger>(_ data: inout Data, _ value: T) {
        var little = value.littleEndian
        withUnsafeBytes(of: &little) { raw in
            data.append(contentsOf: raw)
        }
    }

    private func installObservers() {
        guard !installed else { return }
        installed = true
        let center = NotificationCenter.default
        observerTokens.append(center.addObserver(
            forName: AVAudioSession.interruptionNotification, object: nil, queue: .main
        ) { [weak self] note in
            Task { @MainActor in
                guard let self else { return }
                let type = (note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt) ?? 0
                if type == AVAudioSession.InterruptionType.began.rawValue, self.isActive {
                    SamaeLog.shared.append("[live] audio interruption; stopping Live Tweaks to release SpringBoard")
                    self.stopForAudioFailure()
                } else if type == AVAudioSession.InterruptionType.ended.rawValue, self.isActive {
                    _ = self.armAudio()
                }
            }
        })
        observerTokens.append(center.addObserver(
            forName: AVAudioSession.mediaServicesWereResetNotification, object: nil, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                guard let self, self.isActive else { return }
                self.player = nil
                _ = self.armAudio()
            }
        })
        observerTokens.append(center.addObserver(
            forName: AVAudioSession.routeChangeNotification, object: nil, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                guard let self, self.isActive else { return }
                _ = self.armAudio()
            }
        })
        observerTokens.append(center.addObserver(
            forName: UIApplication.didBecomeActiveNotification, object: nil, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in self?.syncWithNative() }
        })
    }

    /// Audio was interrupted while Live Tweaks was holding SpringBoard. Stop
    /// before iOS can suspend this process with the target session open.
    private func stopForAudioFailure() {
        stop()
        status = L("Live Tweaks stopped because its background audio was interrupted.")
    }
}
