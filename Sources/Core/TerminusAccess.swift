// SPDX-License-Identifier: GPL-3.0-only
//
//  TerminusAccess.swift
//  Samae
//
//  iOS 27.0–27.2.1 file-access route (builds 24A/24B). Terminus uses ANE
//  kernel read/write to issue sandbox tokens for "/" and "/private/var"; this
//  covers Samae's system paths and the MobileGestalt cache. The tokens are
//  adopted as Hotd0g roots so all existing direct-I/O fast paths work without
//  the carrier/hotd0g XPC route.
//
//  iOS 27.3+ and iOS 26 keep the Splork/hotd0g routes in MCMExploit/Hotd0g.
//

import Foundation

enum TerminusAccess {
    private static let condition = NSCondition()
    private static var running = false
    private static var active = false
    private static var attempted = false
    private static var status = ""
    private static var roots: [String] = []

    /// True on builds 24Axxx/24Bxxx (iOS 27.0 through 27.2.1).
    static var isSupported: Bool { terminus_os_supported() }

    static var isActive: Bool {
        condition.lock(); defer { condition.unlock() }
        return active
    }

    static var statusText: String {
        condition.lock(); defer { condition.unlock() }
        return status
    }

    static var consumedRoots: [String] {
        condition.lock(); defer { condition.unlock() }
        return roots
    }

    /// Run cached-token consumption, then Terminus itself if needed. The full
    /// exploit can take seconds and may download the exact kernelcache, so call
    /// this off the main actor. Serialized: concurrent callers wait for one run.
    ///
    /// `retry` is for an explicit Test Access / user gesture; the automatic
    /// launch path tries once per process.
    @discardableResult
    static func ensureAccess(retry: Bool = false) -> Bool {
        guard isSupported else { return false }
        // Freeze the TrollStore/no-sandbox probe before Terminus grants broad
        // tokens, otherwise it would look like an unsandboxed binary.
        if Hotd0g.isUnsandboxed {
            condition.lock()
            active = true
            status = "Unsandboxed build; Terminus not needed"
            condition.unlock()
            return true
        }

        condition.lock()
        while true {
            if active {
                condition.unlock()
                return true
            }
            if running {
                condition.wait()
                continue
            }
            if attempted && !retry {
                condition.unlock()
                return false
            }
            running = true
            attempted = true
            condition.unlock()

            let result = perform()

            condition.lock()
            running = false
            active = result
            condition.broadcast()
            condition.unlock()
            return result
        }
    }

    private static func perform() -> Bool {
        let cached = terminus_consume_cached_tokens()
        var ok = cached
        if !ok {
            ok = terminus_sandbox_escape() == 0
        }
        let consumed = (terminus_consumed_paths() as? [String]) ?? []
        var text = (terminus_last_status() as? String) ?? ""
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
