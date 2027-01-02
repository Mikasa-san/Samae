// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusAccess.swift
//  Samae
//
//  iOS 27.0–27.2.1 file-access route (builds 24A/24B). Terminus uses ANE
//  kernel read/write to issue sandbox tokens for "/" and "/private/var"; this
//  covers Samae's system paths and the MobileGestalt cache. The tokens are
//  adopted as Hotd0g roots so all existing direct-I/O fast paths work without
//  the carrier/hotd0g XPC route.
//
//  If Terminus cannot open on these builds, `hasFailed` latches and the rest
//  of the app automatically uses the hotd0g/blobswap + Splork routes from
//  iOS 27.3+ and iOS 26. A fresh process retries Terminus on devices where
//  that is safe; A18/A18 Pro/M4 require an explicit Run Terminus action.
//

import Foundation

enum SamaeTerminusAccess {
    private static let condition = NSCondition()
    private static var running = false
    private static var active = false
    private static var attempted = false
    private static var hasFailed = false
    private static var nativeHookMode = false
    private static var status = ""
    private static var roots: [String] = []

    /// True on builds 24Axxx/24Bxxx (iOS 27.0 through 27.2.1). The jailbreak
    /// edition uses direct filesystem access and never starts the Terminus
    /// kernel/ANE chain, even on a supported iOS build.
    static var isSupported: Bool {
        #if SAMAESP_JAILBREAK
        return false
        #else
        return terminus_os_supported()
        #endif
    }

    /// A18, A18 Pro and M4 require a user-started fresh chain. Terminus treats
    /// these as about a 50/50 panic risk, so the app must not start them while
    /// simply launching or opening a tool.
    static var requiresManualStart: Bool { terminus_requires_manual_start() }

    /// True when this device has a manifest profile with a supported ANE plan
    /// but is not on the default safety allowlist yet.
    static var experimentalAvailable: Bool { terminus_experimental_available() }

    static var experimentalEnabled: Bool { terminus_experimental_enabled() }

    static var experimentalIdentifier: String {
        terminus_experimental_identifier() ?? ""
    }

    /// Persist the user's opt-in. An attempt that was latched as failed before
    /// the opt-in must be allowed to run once now.
    static func setExperimentalEnabled(_ enabled: Bool) {
        terminus_set_experimental_enabled(enabled)
        condition.lock()
        attempted = false
        hasFailed = false
        condition.unlock()
    }

    static var isActive: Bool {
        condition.lock(); defer { condition.unlock() }
        return active && !nativeHookMode
    }

    /// True while the Terminus kernel/ANE socket carrier or its SpringBoard
    /// session is live in this process. File-access tokens can outlive this
    /// state after the app background cleanup.
    static var kernelSessionActive: Bool { SamaeTerminusKernelSessionActive() }

    /// True after a Terminus run failed in this process. A successful retry
    /// clears it and restores Terminus as the preferred route.
    static var isFallbackActive: Bool {
        condition.lock(); defer { condition.unlock() }
        return hasFailed
    }

    /// The effective route for access checks. Terminus is preferred while it
    /// is working; once a run fails, all callers must use hotd0g/Splork instead.
    static var shouldUseTerminus: Bool {
        guard isSupported else { return false }
        condition.lock(); defer { condition.unlock() }
        return !nativeHookMode && !hasFailed
    }

    /// True while the opt-in JinSB native SpringBoard runtime owns this run.
    /// Samae's own Terminus engine must not start or open a SpringBoard session
    /// at the same time.
    static var isNativeHookMode: Bool {
        condition.lock(); defer { condition.unlock() }
        return nativeHookMode
    }

    static func setNativeHookMode(_ enabled: Bool) {
        condition.lock()
        nativeHookMode = enabled
        condition.broadcast()
        condition.unlock()
    }

    static var statusText: String {
        condition.lock(); defer { condition.unlock() }
        return status
    }

    static var consumedRoots: [String] {
        condition.lock(); defer { condition.unlock() }
        return roots
    }

    /// Clear the unfinished-run guard after an explicit user retry.
    static func resetUnfinishedAttempts() {
        terminus_reset_unfinished_attempts()
    }

    /// Run cached-token consumption, then Terminus itself if needed. The full
    /// exploit can take seconds and may download the exact kernelcache, so call
    /// this off the main actor. Serialized: concurrent callers wait for one run.
    ///
    /// `retry` retries a failed attempt in this process. `userInitiated` means
    /// an explicit Test Access / Run Terminus gesture and is required for a
    /// fresh A18/M4 chain.
    @discardableResult
    static func ensureAccess(retry: Bool = false, userInitiated: Bool = false) -> Bool {
        guard isSupported else { return false }

        condition.lock()
        if nativeHookMode {
            condition.unlock()
            return false
        }
        while true {
            if active {
                // Cached tokens keep file access working after a background
                // cleanup, but they do not satisfy an explicit Run Terminus on
                // A18/M4. Let that gesture start a fresh, confirmed backend.
                let needsExplicitBackend = userInitiated && requiresManualStart &&
                    !kernelSessionActive
                if !needsExplicitBackend {
                    condition.unlock()
                    return true
                }
            }
            if running {
                condition.wait()
                continue
            }
            if attempted && !retry && !userInitiated {
                condition.unlock()
                return false
            }
            running = true
            attempted = true
            condition.unlock()

            let result = perform(userInitiated: userInitiated)

            condition.lock()
            running = false
            active = result
            if result {
                hasFailed = false
            } else {
                hasFailed = true
            }
            condition.broadcast()
            condition.unlock()
            if !result {
                SamaeLog.shared.append("[access] Terminus unavailable; switching to hotd0g/Splork")
            }
            return result
        }
    }

    private static func perform(userInitiated: Bool) -> Bool {
        // An explicit Run Terminus / Test Access on A18/M4 is the user's
        // confirmation to start a fresh kernel chain. Do not let previously
        // cached sandbox tokens short-circuit that run: file access would be
        // active while the kernel backend that SpringBoard tools need was
        // never authorized in this process.
        let freshManualChain = userInitiated && requiresManualStart
        var ok = freshManualChain ? false : terminus_consume_cached_tokens()
        let manualOnly = !ok && requiresManualStart && !userInitiated
        if !ok && !manualOnly {
            // Terminus's Terminus core downloads/caches the exact kernelcache
            // and derives the target from the live kernel and ANE geometry.
            ok = terminus_sandbox_escape() == 0
        }
        let consumed = (terminus_consumed_paths() as? [String]) ?? []
        var text = manualOnly
            ? "A18/M4 requires a manual start. Open Settings → Access → Run Terminus."
            : ((terminus_last_status() as? String) ?? "")
        if text.isEmpty {
            text = ok ? "OK: Terminus access active" : "Terminus failed"
        }
        if ok && consumed.isEmpty {
            ok = false
            text = "Terminus escaped but reported no covered roots"
        }
        if ok {
            for root in consumed {
                Hotd0g.adoptTokenRoot(root)
            }
        }
        condition.lock()
        roots = consumed
        status = text
        condition.unlock()
        SamaeLog.shared.append("[terminus] " + text)
        return ok
    }
}
