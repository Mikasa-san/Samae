// SPDX-License-Identifier: GPL-3.0-only
//
//  Hotd0g.swift
//  Swift wrapper over the AirBeep hotd0g shim (Hotd0gShim.{h,m}).
//
//  The shim reconnects after an interrupted/invalidated XPC connection and
//  writes files in place with open(O_WRONLY|O_TRUNC) instead of Foundation's
//  atomic temp-file + rename, which the granted sandbox extension does not
//  always cover. Samae's status-bar and call-tone tools go through it.
//

import Foundation
import Darwin

enum Hotd0gError: LocalizedError {
    case xpc(String)
    case access(String)
    case io(String)
    case storageClass(String, needsCarrier: Bool)

    /// The jailbreak editions intentionally have no helper/carrier fallback.
    /// If the signed no-sandbox entitlement is missing, say so instead of
    /// sending the user to Terminus or an On My iPhone folder that the build
    /// will never use.
    private var jailbreakAccessHint: String? {
        #if SAMAESP_JAILBREAK
        if !Hotd0g.isUnsandboxed {
            return "\n\n" + L("Samae JB needs the direct filesystem access supplied by its jailbreak or TrollStore signature, but the no-sandbox entitlement is not active. Reinstall the matching Samae JB package. This build never starts Terminus or the hotd0g helper.")
        }
        #endif
        return nil
    }

    var errorDescription: String? {
        switch self {
        case .storageClass(let s, let needsCarrier):
            var message = L("Could not obtain access: ") + s
            if let hint = jailbreakAccessHint { return message + hint }
            if needsCarrier {
                message += "\n\n" + L("Set up a carrier folder under On My iPhone in Tools → Access.")
            }
            if s.contains("XPC connection was interrupted") || s.contains("XPC connection was invalidated") {
                message += "\n\n" + L("The helper connection was interrupted. Open Settings → Access and choose a carrier folder under On My iPhone. If it still fails, re-sign Samae with a profile whose application identifier matches the bundle ID.")
            }
            return message
        case .xpc(let s): return L("Could not reach the helper service: ") + s
        case .access(let s):
            let message = L("Could not obtain access: ") + s
            if let hint = jailbreakAccessHint { return message + hint }
            #if !WIDGET_EXTENSION
            if SamaeTerminusAccess.shouldUseTerminus {
                return message + "\n\n" + L("Terminus hasn't opened file access. Open Settings → Test Access to retry or inspect the status.")
            }
            #endif
            if !Hotd0g.hasCarrier {
                return message + "\n\n" + L("Set up a carrier folder under On My iPhone in Tools → Access.")
            }
            if s.contains("XPC connection was interrupted") || s.contains("XPC connection was invalidated") {
                return message + "\n\n" + L("The helper connection was interrupted. Open Settings → Access and choose a carrier folder under On My iPhone. If it still fails, re-sign Samae with a profile whose application identifier matches the bundle ID.")
            }
            return message
        case .io(let s): return L("Read/write failed: ") + s
        }
    }
}

enum Hotd0g {
    // The Objective-C transport has one pending XPC reply/error slot. All
    // features share it, so a per-feature lock cannot prevent overlapping calls.
    // Recursive locking keeps grant + create/remove sequences together when
    // they call another wrapper method on the same worker thread.
    private static let transportLock = NSRecursiveLock()

    private static func withTransportLock<T>(_ operation: () throws -> T) rethrows -> T {
        transportLock.lock()
        defer { transportLock.unlock() }
        return try operation()
    }

    // MARK: - Dictionary helpers

    private static func dict(_ value: Any?) -> [String: Any] {
        if let d = value as? [String: Any] { return d }
        if let d = value as? NSDictionary {
            var out: [String: Any] = [:]
            for (k, v) in d { if let k = k as? String { out[k] = v } }
            return out
        }
        return [:]
    }

    private static func check(_ result: [String: Any]) throws {
        if result["ok"] as? Bool == true { return }
        let stage = result["stage"] as? String ?? "?"
        let detail = result["detail"] as? String ?? "unknown"
        switch stage {
        case "connect", "interrupted", "timeout": throw Hotd0gError.xpc(detail)
        case "open", "read", "write": throw Hotd0gError.io(detail)
        default: throw Hotd0gError.access(detail)
        }
    }

    // MARK: - Sandbox tokens (blobswap helper)

    /// Persisted sandbox-extension token strings copied from the blobswap
    /// hotd0g helper. Consuming one gives this process direct file access to
    /// the paths it covers, so the app runs under any Bundle ID without the
    /// exact profile App ID — and, where a token covers the path, file I/O
    /// skips the XPC grant dance entirely (the fast path below).
    private static let tokenDefaultsKey = "Samae.sandboxTokens.v1"
    private static let tokenLock = NSLock()
    /// Broad roots covered by imported blobswap tokens (persisted).
    private static var consumedRoots: Set<String> = []
    /// In-process roots minted by the splork token (not persisted).
    private static var adoptedRoots: Set<String> = []

    /// Absolute roots currently covered by any consumed token.
    static var activeTokenPaths: [String] {
        tokenLock.lock(); defer { tokenLock.unlock() }
        return consumedRoots.union(adoptedRoots).sorted()
    }

    /// True when a broad token covers system paths, as opposed to a narrow
    /// MobileGestalt token that only covers its own target. Terminus roots are
    /// adopted as in-process roots and count as broad.
    static var hasBroadToken: Bool {
        tokenLock.lock(); defer { tokenLock.unlock() }
        return !consumedRoots.isEmpty ||
            adoptedRoots.contains("/") ||
            adoptedRoots.contains("/private/var")
    }

    static var savedTokenStrings: [String] {
        UserDefaults.standard.stringArray(forKey: tokenDefaultsKey) ?? []
    }

    /// A blobswap token ends with the absolute path it covers, after `;`.
    private static func extractPath(from token: String) -> String? {
        guard let last = token.split(separator: ";").last else { return nil }
        let path = last.trimmingCharacters(in: .whitespacesAndNewlines)
        return path.hasPrefix("/") ? path : nil
    }

    private static func normalizePath(_ path: String) -> String {
        var p = path
        while p.count > 1 && p.hasSuffix("/") { p.removeLast() }
        if p.hasPrefix("/var/") { p = "/private" + p }
        return p
    }

    /// In the jailbreak edition every I/O operation must be a direct syscall.
    /// Never allow a missing entitlement to fall through to an exploit or XPC.
    private static func requireDirectAccess() throws {
        #if SAMAESP_JAILBREAK
        if !isUnsandboxed {
            throw Hotd0gError.access(L("Direct filesystem access is unavailable."))
        }
        #endif
    }

    /// True when a consumed token (or an unsandboxed build) already covers the
    /// path, so a direct syscall works without any XPC grant.
    static func hasTokenCoverage(for path: String) -> Bool {
        if isUnsandboxed { return true }
        let target = normalizePath(path)
        // App Group container is always reachable from the app's own sandbox —
        // no XPC grant, no token needed.
        if let ag = appGroupRoot, target == ag || target.hasPrefix(ag + "/") {
            return true
        }
        tokenLock.lock(); let roots = consumedRoots.union(adoptedRoots); tokenLock.unlock()
        for root in roots {
            // A token for "/" is a prefix of every absolute path; comparing
            // root + "/" literally would produce "//" and never match.
            if root == "/" { return true }
            if target == root || target.hasPrefix(root + "/") { return true }
        }
        return false
    }

    #if !WIDGET_EXTENSION
    /// Terminus is the preferred route on iOS 27.0–27.2.1, but a failed run
    /// latches the process onto hotd0g/Splork. Wait for the automatic attempt;
    /// if it fails, prepare the automatic carrier and let the caller continue
    /// through the normal hotd0g path. The widget extension keeps its existing
    /// path because Terminus runs in the app process.
    private static func ensureTerminus(for path: String, writable: Bool = false) throws {
        guard SamaeTerminusAccess.shouldUseTerminus else { return }
        if hasTokenCoverage(for: path) { return }
        // Local/app-owned files and already-accessible paths never need the
        // kernel route. Missing paths likewise should not start Terminus.
        if access(path, writable ? W_OK : R_OK) == 0 { return }
        if access(path, F_OK) != 0 { return }
        if !SamaeTerminusAccess.isActive {
            _ = SamaeTerminusAccess.ensureAccess()
        }
        guard SamaeTerminusAccess.shouldUseTerminus else {
            // The run failed and switched to hotd0g. Create/reuse the automatic
            // carrier now; the caller's XPC grant path handles the rest.
            _ = autoDiscoverCarrier()
            return
        }
        if !hasTokenCoverage(for: path) {
            let detail = SamaeTerminusAccess.statusText
            throw Hotd0gError.access(detail.isEmpty ? "Terminus is not active" : detail)
        }
    }
    #else
    private static func ensureTerminus(for path: String, writable: Bool = false) throws {}
    #endif

    /// Consumes any previously saved tokens on launch. Returns the live roots.
    @discardableResult
    static func consumeSavedTokens() -> [String] {
        let saved = savedTokenStrings
        guard !saved.isEmpty else { return [] }
        var okRoots: Set<String> = []
        for raw in saved where hd_consume_token(raw) >= 0 {
            if let p = extractPath(from: raw) { okRoots.insert(normalizePath(p)) }
        }
        tokenLock.lock()
        consumedRoots.formUnion(okRoots)
        let all = consumedRoots.sorted()
        tokenLock.unlock()
        return all
    }

    /// Parses newline-separated tokens, consumes them now, and persists the
    /// valid ones. Returns how many were consumed and the paths they added.
    @discardableResult
    static func importTokens(_ raw: String) -> (consumed: Int, paths: [String]) {
        let candidates = raw.components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        var validTokens = savedTokenStrings
        var consumedCount = 0
        var addedPaths: [String] = []
        for tok in candidates where hd_consume_token(tok) >= 0 {
            consumedCount += 1
            if let p = extractPath(from: tok) {
                let norm = normalizePath(p)
                tokenLock.lock(); consumedRoots.insert(norm); tokenLock.unlock()
                addedPaths.append(norm)
            }
            if !validTokens.contains(tok) { validTokens.append(tok) }
        }
        if consumedCount > 0 {
            UserDefaults.standard.set(validTokens, forKey: tokenDefaultsKey)
        }
        return (consumedCount, addedPaths)
    }

    static func clearImportedTokens() {
        UserDefaults.standard.removeObject(forKey: tokenDefaultsKey)
        tokenLock.lock(); consumedRoots.removeAll(); tokenLock.unlock()
    }

    /// Registers an in-process token (for example the splork extension)
    /// so the direct-I/O fast path covers `path`. Not persisted: these tokens
    /// die with the process and are re-minted on the next launch.
    static func adoptTokenRoot(_ path: String) {
        let norm = normalizePath(path)
        tokenLock.lock()
        adoptedRoots.insert(norm)
        tokenLock.unlock()
    }

    #if !WIDGET_EXTENSION
    /// SystemGroup containers sit under /private/var but the broad root and
    /// /private/var extensions do not cover them on every iOS 27 build. A
    /// per-path extension is needed for the MobileGestalt cache and the
    /// configuration-profile plists. Keep the request narrow: the extension is
    /// issued only for this subtree and only when ordinary access is refused.
    private static let terminusSystemGroupRoot =
        "/private/var/containers/Shared/SystemGroup"
    private static let terminusPathGrantLock = NSLock()
    private static var terminusPathGrants = Set<String>()

    private static func isTerminusSystemGroupPath(_ path: String) -> Bool {
        let target = normalizePath(path)
        return target == terminusSystemGroupRoot ||
            target.hasPrefix(terminusSystemGroupRoot + "/")
    }

    /// Issues and consumes one Terminus read-write extension for `path` when
    /// the existing broad tokens cannot reach it. Returns true only after the
    /// sandbox accepts a real access check for the requested operation.
    @discardableResult
    private static func grantTerminusSystemGroupPath(_ path: String, writable: Bool) -> Bool {
        guard SamaeTerminusAccess.shouldUseTerminus, SamaeTerminusAccess.isActive,
              isTerminusSystemGroupPath(path) else { return false }
        let target = normalizePath(path)
        let required = writable ? W_OK : R_OK
        if access(target, required) == 0 { return true }
        guard access(target, F_OK) == 0 else { return false }

        terminusPathGrantLock.lock()
        let alreadyGranted = terminusPathGrants.contains(target)
        terminusPathGrantLock.unlock()
        if alreadyGranted { return access(target, required) == 0 }

        var error: NSString?
        let granted = SamaeTerminusGrantPath(target, &error)
        terminusPathGrantLock.lock()
        if granted {
            terminusPathGrants.insert(target)
        }
        terminusPathGrantLock.unlock()
        if granted {
            adoptTokenRoot(target)
            SamaeLog.shared.append("[access] Terminus path grant acquired for " + target)
        } else {
            SamaeLog.shared.append("[access] Terminus path grant failed for " + target
                + ": " + ((error as String?) ?? "unknown error"))
        }
        return granted && access(target, required) == 0
    }
    #endif

    // MARK: - Connection

    /// True when the binary carries the TrollStore no-sandbox entitlement, so
    /// every system path is reachable with a plain syscall and the XPC grant
    /// dance is unnecessary. Probed once against a directory no sandboxed app
    /// can open and no token ever covers, so token order can't fool it.
    static let isUnsandboxed: Bool = {
        let fd = open("/private/var/mobile/Media", O_RDONLY | O_DIRECTORY)
        if fd >= 0 { close(fd); return true }
        return false
    }()

    // MARK: - App Group container (always-reachable sandbox area)

    /// Reads one entitlement from our own code signature. SecTask isn't in the
    /// public iOS SDK headers, so it is resolved dynamically; this keeps the
    /// build working on toolchains without a public Security link.
    private static func selfEntitlementValue(_ name: String) -> Any? {
        guard let sec = dlopen("/System/Library/Frameworks/Security.framework/Security", RTLD_NOW),
              let createP = dlsym(sec, "SecTaskCreateFromSelf"),
              let copyP = dlsym(sec, "SecTaskCopyValueForEntitlement") else { return nil }
        typealias CreateFn = @convention(c) (UnsafeMutableRawPointer?) -> UnsafeMutableRawPointer?
        typealias CopyFn = @convention(c) (UnsafeMutableRawPointer?, UnsafeMutableRawPointer?,
                                           UnsafeMutableRawPointer?) -> UnsafeMutableRawPointer?
        let create = unsafeBitCast(createP, to: CreateFn.self)
        let copy = unsafeBitCast(copyP, to: CopyFn.self)
        guard let taskRaw = create(nil) else { return nil }
        let task = Unmanaged<AnyObject>.fromOpaque(taskRaw)
        defer { task.release() }
        let key = name as CFString
        let keyPtr = Unmanaged.passUnretained(key).toOpaque()
        guard let valueRaw = copy(taskRaw, keyPtr, nil) else { return nil }
        return Unmanaged<AnyObject>.fromOpaque(valueRaw).takeRetainedValue()
    }

    private static func entitles(_ name: String) -> Bool {
        guard let value = selfEntitlementValue(name) else { return false }
        if let number = value as? NSNumber { return number.boolValue }
        return value as? Bool ?? false
    }

    /// App Group IDs declared in our own code signature's
    /// `com.apple.security.application-groups` entitlement.
    private static func entitledAppGroups() -> [String] {
        selfEntitlementValue("com.apple.security.application-groups") as? [String] ?? []
    }

    /// WebClips lives in its own sandbox storage class. A Terminus root token
    /// covers its path but still does not open that class; only a signed
    /// WebClips entitlement, an unsandboxed binary, or the helper service can.
    /// Exposed so Icon Themes can choose a Terminus-native engine instead of
    /// calling the helper when these entitlements were stripped at signing.
    static var hasWebClipsEntitlement: Bool {
        entitles("com.apple.private.WebClips.read-write") ||
            entitles("com.apple.private.security.storage.WebClips")
    }

    /// True when ordinary syscalls can write the WebClips storage class.
    static var canUseWebClipsDirectly: Bool {
        isUnsandboxed || hasWebClipsEntitlement
    }

    /// Human-readable route used by diagnostics. Ordinary Terminus token
    /// access must not be reported as hotd0g just because the same wrapper
    /// serves the fallback route.
    static var accessRouteDescription: String {
        if isUnsandboxed { return "direct (no sandbox)" }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.isActive { return "Terminus sandbox" }
        #endif
        if hasBroadToken { return "sandbox token" }
        if hasCarrier { return "hotd0g · AirBeep shim" }
        return "hotd0g"
    }

    /// Absolute path of the first usable app-group container (nil when no
    /// group is entitled or none has a provisioned container). The container
    /// is a normal sandbox location — any file beneath it is readable and
    /// writable without any sandbox-extension token, so it's an always-safe
    /// staging area for stores like MobileGestaltStore and the
    /// OTA/Screen Time helpers.
    static let appGroupRoot: String? = {
        let fm = FileManager.default
        for g in entitledAppGroups() where !g.isEmpty {
            if let url = fm.containerURL(forSecurityApplicationGroupIdentifier: g) {
                return normalizePath(url.path)
            }
        }
        return nil
    }()

    /// Identifier of the first usable app group, for diagnostics.
    static let appGroupIdentifier: String? = {
        let fm = FileManager.default
        for g in entitledAppGroups() where !g.isEmpty {
            if fm.containerURL(forSecurityApplicationGroupIdentifier: g) != nil { return g }
        }
        return nil
    }()

    /// True when a usable app-group container is reachable. Exposed for UI and
    /// for tools (OTA, MobileGestalt) that prefer the app group over carrier.
    static var hasAppGroup: Bool { appGroupRoot != nil }

    /// Build an absolute path under the app's own app-group container. Returns
    /// nil when no app group is entitled or provisioned, so callers can fall
    /// back to another route.
    static func appGroupPath(_ relative: String) -> String? {
        guard let root = appGroupRoot else { return nil }
        if relative.isEmpty { return root }
        let trimmed = relative.hasPrefix("/") ? String(relative.dropFirst()) : relative
        return root + "/" + trimmed
    }

    @discardableResult
    static func connect() -> Bool {
        if isUnsandboxed { return true }
        if hasBroadToken { return true }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.shouldUseTerminus {
            if SamaeTerminusAccess.ensureAccess() { return true }
            _ = autoDiscoverCarrier()
        }
        #endif
        return withTransportLock { dict(hd_connect())["ok"] as? Bool == true }
    }

    static func grant(_ path: String) throws {
        #if SAMAESP_JAILBREAK
        // Direct syscalls need no path grant, carrier or helper connection.
        try requireDirectAccess()
        return
        #endif
        try ensureTerminus(for: path, writable: true)
        #if !WIDGET_EXTENSION
        _ = grantTerminusSystemGroupPath(path, writable: true)
        #endif
        if isUnsandboxed { return }
        if needsStorageClassGrant(path) {
            do {
                try grantStorageClassPath(path)
            } catch {
                // Reads still work through the broad token.
                SamaeLog.shared.append("[access] storage-class grant failed for "
                    + path + ": " + error.localizedDescription)
            }
            return
        }
        if hasTokenCoverage(for: path) { return }
        // Paths this process can already write (its own container, the app
        // group) need no escape — skip the XPC dance for them.
        if access(path, W_OK) == 0 { return }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.shouldUseTerminus, access(path, F_OK) != 0 {
            throw Hotd0gError.io("No such file or directory")
        }
        #endif
        try withTransportLock { try check(dict(hd_grant_path(path))) }
    }

    /// A helper XPC connection can be closed when the cached carrier's
    /// FileProvider identifier stops resolving - for example a carrier bookmark
    /// left over from an earlier install or an iOS update. Icon Themes retries
    /// once with a freshly indexed visible carrier before reporting failure.
    private static func helperInterruption(_ error: Error) -> Bool {
        let text = error.localizedDescription
        return text.contains("XPC connection was interrupted")
            || text.contains("XPC connection was invalidated")
    }

    /// Drop the saved carrier and recreate the visible carrier file so it gets
    /// a new FileProvider identifier. The previous bookmark is put back if no
    /// replacement can be made, so a manual carrier is never silently lost.
    @discardableResult
    static func refreshCarrierForHelper() -> Bool {
        #if WIDGET_EXTENSION
        return false
        #else
        guard !SamaeTerminusAccess.shouldUseTerminus else { return false }
        carrierLock.lock()
        defer { carrierLock.unlock() }
        if let last = lastCarrierRefresh,
           Date().timeIntervalSince(last) < 20 { return false }
        lastCarrierRefresh = Date()
        let defaults = UserDefaults.standard
        let previous = defaults.data(forKey: carrierDefaultsKey)
        defaults.removeObject(forKey: carrierDefaultsKey)
        hd_set_carrier(nil)
        let fm = FileManager.default
        let docs = (NSHomeDirectory() as NSString).appendingPathComponent("Documents")
        let visible = (docs as NSString).appendingPathComponent("Samae.carrier")
        // iOS 27.3 indexes a visible Documents file reliably; a stale file may
        // still carry an old identifier, so remove and recreate it.
        try? fm.removeItem(atPath: visible)
        var found = false
        for attempt in 0..<5 {
            carrierAutoTried = false
            if discoverCarrierLocked() {
                found = true
                break
            }
            if attempt < 4 { Thread.sleep(forTimeInterval: 0.25) }
        }
        if found {
            storageClassLock.lock()
            storageClassGranted.removeAll()
            storageClassRefused.removeAll()
            storageClassNeedsCarrier = false
            storageClassLock.unlock()
            SamaeLog.shared.append("[hotd0g] refreshed the visible carrier after an interrupted helper grant")
            return true
        }
        if let previous {
            defaults.set(previous, forKey: carrierDefaultsKey)
            hd_set_carrier(previous)
        }
        return false
        #endif
    }

    /// Runs an Icon Themes helper grant and retries once after refreshing a
    /// carrier whose FileProvider identifier no longer resolves.
    private static func withCarrierRecovery<T>(_ operation: () throws -> T) throws -> T {
        do {
            return try operation()
        } catch {
            #if WIDGET_EXTENSION
            throw error
            #else
            guard helperInterruption(error), !SamaeTerminusAccess.shouldUseTerminus,
                  refreshCarrierForHelper() else { throw error }
            return try operation()
            #endif
        }
    }

    static func grantForIconTheme(_ path: String) throws {
        try withCarrierRecovery { try grant(path) }
    }

    @discardableResult
    static func grantStorageClassPathForIconTheme(_ path: String, force: Bool = false) throws -> String {
        try withCarrierRecovery { try grantStorageClassPath(path, force: force) }
    }


    // MARK: - Storage-class paths (WebClips)

    /// Sandbox storage-class directories. Terminus tokens cover them by
    /// prefix but writes still fail with EPERM unless the signed app carries
    /// the WebClips entitlement. Without it these go through the helper
    /// service. See docs/webclips-storage-class.md.
    private static let storageClassRoots = ["/private/var/mobile/Library/WebClips"]
    private static var storageClassGranted: Set<String> = []
    private static var storageClassRefused: [String: (at: Date, error: Error)] = [:]
    private static let storageClassLock = NSLock()

    /// Settings shows the folder picker on Terminus when this is set.
    private(set) static var storageClassNeedsCarrier = false

    static func isStorageClassPath(_ path: String) -> Bool {
        let target = normalizePath(path)
        return storageClassRoots.contains { target == $0 || target.hasPrefix($0 + "/") }
    }

    private static func needsStorageClassGrant(_ path: String) -> Bool {
        guard isStorageClassPath(path), !canUseWebClipsDirectly else { return false }
        #if !WIDGET_EXTENSION
        return SamaeTerminusAccess.isActive
        #else
        return false
        #endif
    }

    /// `path`, or its nearest existing ancestor inside the root.
    private static func storageClassGrantTarget(_ path: String) -> String {
        var target = normalizePath(path)
        while !storageClassRoots.contains(target),
              access(target, F_OK) != 0 {
            let parent = (target as NSString).deletingLastPathComponent
            if parent == target || parent.isEmpty || !isStorageClassPath(parent) { break }
            target = parent
        }
        return target
    }

    /// Helper-service grant for a storage-class path, once per path.
    /// `force` asks again after a denied syscall; a refusal is kept for 20 s.
    @discardableResult
    static func grantStorageClassPath(_ path: String, force: Bool = false) throws -> String {
        if canUseWebClipsDirectly { return "direct (WebClips access)" }
        let target = storageClassGrantTarget(path)
        storageClassLock.lock()
        let known = storageClassGranted.contains(target)
        let refused = storageClassRefused[target]
        storageClassLock.unlock()
        if known && !force { return "already granted" }
        if let refused, Date().timeIntervalSince(refused.at) < 20 {
            throw refused.error
        }

        let hasCarrier = discoverCarrierForHelperGrant()
        let result = withTransportLock { dict(hd_grant_path(target)) }
        if result["ok"] as? Bool != true {
            let stage = result["stage"] as? String ?? "?"
            let detail = result["detail"] as? String ?? "unknown"
            let error = Hotd0gError.storageClass(stage + ": " + detail, needsCarrier: !hasCarrier)
            storageClassLock.lock()
            storageClassNeedsCarrier = !hasCarrier
            storageClassRefused[target] = (Date(), error)
            storageClassLock.unlock()
            throw error
        }
        storageClassLock.lock()
        storageClassNeedsCarrier = false
        storageClassRefused[target] = nil
        storageClassGranted.insert(target)
        storageClassLock.unlock()
        let tokenClass = result["tokenClass"] as? String ?? "?"
        return "helper service, token " + tokenClass + (hasCarrier ? "" : ", no carrier")
    }

    private static func prepareStorageClass(for path: String) {
        guard needsStorageClassGrant(path) else { return }
        do {
            try grantStorageClassPath((path as NSString).deletingLastPathComponent)
        } catch {
            SamaeLog.shared.append("[access] storage-class grant failed for "
                + path + ": " + error.localizedDescription)
        }
    }

    // MARK: - Carrier (blobswap route)

    /// UserDefaults key for the carrier folder's security-scoped bookmark.
    static let carrierDefaultsKey = "Samae.carrier.v1"

    /// Stores a carrier bookmark. The shim forges its FileProvider identifier
    /// for every grant, so this is the blobswap route's entry point.
    static func setCarrier(_ bookmark: Data) {
        hd_set_carrier(bookmark)
    }

    static var hasCarrier: Bool { hd_has_carrier() }

    /// Diagnostics for the carrier setup screen and the session log.
    static func carrierStatus() -> [String: Any] { dict(hd_carrier_status()) }

    /// A carrier is only useful when its bookmark carries a FileProvider
    /// identifier; a plain folder bookmark cannot be forged.
    static var carrierHasFpid: Bool {
        carrierStatus()["hasFpid"] as? Bool == true
    }

    /// Restores the saved carrier, if it is still valid. Returns its path.
    @discardableResult
    static func restoreCarrier() -> String? {
        guard let data = UserDefaults.standard.data(forKey: carrierDefaultsKey) else {
            return nil
        }
        var stale = false
        guard let url = try? URL(resolvingBookmarkData: data, options: [],
                                 relativeTo: nil, bookmarkDataIsStale: &stale),
              !stale else {
            UserDefaults.standard.removeObject(forKey: carrierDefaultsKey)
            return nil
        }
        _ = url.startAccessingSecurityScopedResource()
        hd_set_carrier(data)
        guard carrierHasFpid else {
            hd_set_carrier(nil)
            UserDefaults.standard.removeObject(forKey: carrierDefaultsKey)
            return nil
        }
        return url.path
    }

    /// Creates and persists a security-scoped bookmark for `url`, then hands it
    /// to the shim. Returns the folder path.
    @discardableResult
    static func saveCarrier(_ url: URL) throws -> String {
        guard url.startAccessingSecurityScopedResource() else {
            throw Hotd0gError.access(L("The folder could not be opened."))
        }
        let bookmark = try url.bookmarkData(options: [],
                                            includingResourceValuesForKeys: nil,
                                            relativeTo: nil)
        UserDefaults.standard.set(bookmark, forKey: carrierDefaultsKey)
        hd_set_carrier(bookmark)
        storageClassLock.lock()
        storageClassNeedsCarrier = false
        storageClassRefused.removeAll()
        storageClassLock.unlock()
        guard carrierHasFpid else {
            hd_set_carrier(nil)
            UserDefaults.standard.removeObject(forKey: carrierDefaultsKey)
            url.stopAccessingSecurityScopedResource()
            throw Hotd0gError.access(
                L("That folder is not a Files provider folder. Pick a folder under On My iPhone."))
        }
        return url.path
    }

    private static var carrierAutoTried = false
    private static var lastCarrierRefresh: Date?
    private static let carrierLock = NSLock()

    /// Best-effort automatic carrier discovery so the user need not pick a
    /// folder by hand: a direct route (unsandboxed / token) needs none; else
    /// reuse the saved carrier, else probe iCloud / On-My-iPhone locations
    /// whose bookmark carries a FileProvider identifier and keep the first that
    /// works. Returns true when a usable route exists.
    @discardableResult
    static func autoDiscoverCarrier() -> Bool {
        carrierLock.lock()
        defer { carrierLock.unlock() }
        if isUnsandboxed || hasBroadToken { return true }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.shouldUseTerminus, SamaeTerminusAccess.ensureAccess() { return true }
        #endif
        return discoverCarrierLocked()
    }

    /// Carrier discovery without the Terminus and broad-token shortcuts.
    @discardableResult
    static func discoverCarrierForHelperGrant() -> Bool {
        carrierLock.lock()
        defer { carrierLock.unlock() }
        return discoverCarrierLocked()
    }

    /// Caller holds `carrierLock`.
    private static func discoverCarrierLocked() -> Bool {
        if carrierHasFpid { return true }
        if restoreCarrier() != nil, carrierHasFpid { return true }
        if carrierAutoTried { return carrierHasFpid }
        carrierAutoTried = true
        let fm = FileManager.default
        let docs = (NSHomeDirectory() as NSString).appendingPathComponent("Documents")
        // Primary self-carrier: a file in the app's own Documents. With
        // UIFileSharingEnabled + LSSupportsOpeningDocumentsInPlace the app is a
        // Files in-place provider, so this bookmark carries an fp: identifier —
        // no folder picking needed. The other paths are best-effort fallbacks.
        // iOS 27.3: the on-device LocalStorage FileProvider domain does not
        // reliably index a hidden dotfile, so its fp: identifier fails to resolve
        // and the forged hotd0g grant is "interrupted". A *visible* file is
        // indexed and its identifier resolves, matching a manually-picked folder.
        let carrierFile = (docs as NSString).appendingPathComponent("Samae.carrier")
        if !fm.fileExists(atPath: carrierFile) {
            try? Data("samae".utf8).write(to: URL(fileURLWithPath: carrierFile))
        }
        let legacyCarrier = (docs as NSString).appendingPathComponent(".samae-carrier")
        var candidates = [
            carrierFile, docs, legacyCarrier,
            "/private/var/mobile/Library/Mobile Documents",
            "/private/var/mobile/Library/Mobile Documents/com~apple~CloudDocs",
        ]
        if let u = fm.url(forUbiquityContainerIdentifier: nil)?.path { candidates.append(u) }
        for path in candidates {
            guard fm.fileExists(atPath: path),
                  let bm = try? URL(fileURLWithPath: path).bookmarkData(
                      options: [], includingResourceValuesForKeys: nil, relativeTo: nil)
            else { continue }
            hd_set_carrier(bm)
            if carrierHasFpid {
                UserDefaults.standard.set(bm, forKey: carrierDefaultsKey)
                SamaeLog.shared.append("[hotd0g] auto carrier: " + path)
                return true
            }
            hd_set_carrier(nil)
        }
        return false
    }

    // MARK: - File I/O

    /// Reads a whole file, or nil when it does not exist. When a consumed token
    /// covers the path, reads directly with a syscall instead of going over XPC.
    static func readOptional(_ path: String) throws -> Data? {
        #if SAMAESP_JAILBREAK
        try requireDirectAccess()
        #endif
        try ensureTerminus(for: path)
        prepareStorageClass(for: path)
        #if !WIDGET_EXTENSION
        _ = grantTerminusSystemGroupPath(path, writable: false)
        if SamaeTerminusAccess.shouldUseTerminus, !hasTokenCoverage(for: path),
           access(path, R_OK) != 0, access(path, F_OK) != 0 {
            return nil
        }
        let direct = hasTokenCoverage(for: path) ||
            (SamaeTerminusAccess.shouldUseTerminus && access(path, R_OK) == 0)
        #else
        let direct = hasTokenCoverage(for: path)
        #endif
        if direct {
            let fd = open(path, O_RDONLY)
            if fd < 0 {
                if errno == ENOENT { return nil }
                throw Hotd0gError.io(String(cString: strerror(errno)) + " (open)")
            }
            defer { close(fd) }
            var out = Data()
            var buf = [UInt8](repeating: 0, count: 16384)
            while true {
                let n = Darwin.read(fd, &buf, buf.count)
                if n > 0 { out.append(contentsOf: buf[0..<n]) }
                else if n == 0 { break }
                else { throw Hotd0gError.io(String(cString: strerror(errno)) + " (read)") }
            }
            return out
        }
        return try withTransportLock {
            let result = dict(hd_read_file(path))
            if result["ok"] as? Bool == true { return result["data"] as? Data ?? Data() }
            if (result["errnoValue"] as? NSNumber)?.int32Value == ENOENT { return nil }
            try check(result)
            return nil
        }
    }

    /// Writes in place. The file must already exist (open without O_CREAT).
    /// When a consumed token covers the path, writes directly with a syscall.
    static func write(_ path: String, _ data: Data) throws {
        #if SAMAESP_JAILBREAK
        try requireDirectAccess()
        #endif
        try ensureTerminus(for: path, writable: true)
        prepareStorageClass(for: path)
        #if !WIDGET_EXTENSION
        _ = grantTerminusSystemGroupPath(path, writable: true)
        if SamaeTerminusAccess.shouldUseTerminus, !hasTokenCoverage(for: path),
           access(path, W_OK) != 0, access(path, F_OK) != 0 {
            throw Hotd0gError.io("No such file or directory (open)")
        }
        let direct = hasTokenCoverage(for: path) ||
            (SamaeTerminusAccess.shouldUseTerminus && access(path, W_OK) == 0)
        #else
        let direct = hasTokenCoverage(for: path)
        #endif
        if direct {
            let fd = open(path, O_WRONLY | O_TRUNC)
            guard fd >= 0 else {
                let openError = errno
                #if SAMAESP_JAILBREAK && !WIDGET_EXTENSION
                if openError == EACCES || openError == EPERM {
                    var helperError: NSString?
                    if SamaeJailbreakRootWrite(path, data, false, &helperError) { return }
                    throw Hotd0gError.io((helperError as String?)
                        ?? "the root helper could not write \(path)")
                }
                #endif
                throw Hotd0gError.io(String(cString: strerror(openError)) + " (open)")
            }
            defer { close(fd) }
            try writeAll(fd, data)
            return
        }
        try withTransportLock { try check(dict(hd_write_file(path, data))) }
    }

    /// Shared syscall write loop used by the token fast paths.
    private static func writeAll(_ fd: Int32, _ data: Data) throws {
        var ok = true
        data.withUnsafeBytes { raw in
            var remaining = raw.count
            var base = raw.baseAddress
            while remaining > 0 {
                let n = Darwin.write(fd, base, remaining)
                if n <= 0 { ok = false; break }
                remaining -= n
                base = base?.advanced(by: n)
            }
        }
        fsync(fd)
        if !ok { throw Hotd0gError.io(String(cString: strerror(errno)) + " (write)") }
    }

    /// Writes, creating the file if needed: grant the parent directory, then
    /// open with O_CREAT. The consumed sandbox extension is process-wide, so the
    /// Darwin open here sees the same access the shim's own writes do.
    static func writeCreating(_ path: String, _ data: Data) throws {
        try withTransportLock {
            let dir = (path as NSString).deletingLastPathComponent
            #if !WIDGET_EXTENSION
            _ = grantTerminusSystemGroupPath(dir, writable: true)
            #endif
            try grant(dir)
            try openWriteCreate(path, data, regrantDir: dir)
        }
    }

    private static func openWriteCreate(_ path: String, _ data: Data, regrantDir dir: String) throws {
        var fd = open(path, O_CREAT | O_WRONLY | O_TRUNC, 0o644)
        if fd < 0, errno == EACCES || errno == EPERM {
            try grant(dir)
            fd = open(path, O_CREAT | O_WRONLY | O_TRUNC, 0o644)
        }
        guard fd >= 0 else {
            let openError = errno
            #if SAMAESP_JAILBREAK && !WIDGET_EXTENSION
            if openError == EACCES || openError == EPERM {
                var helperError: NSString?
                if SamaeJailbreakRootWrite(path, data, true, &helperError) { return }
                throw Hotd0gError.io((helperError as String?)
                    ?? "the root helper could not create \(path)")
            }
            #endif
            throw Hotd0gError.io(String(cString: strerror(openError)) + " (open)")
        }
        defer { close(fd) }
        try writeAll(fd, data)
    }

    /// Removes a file after granting its parent directory.
    static func remove(_ path: String) throws {
        try withTransportLock {
            let dir = (path as NSString).deletingLastPathComponent
            try grant(dir)
            if unlink(path) != 0, errno != ENOENT {
                let unlinkError = errno
                #if SAMAESP_JAILBREAK && !WIDGET_EXTENSION
                if unlinkError == EACCES || unlinkError == EPERM {
                    var helperError: NSString?
                    if SamaeJailbreakRootRemove(path, &helperError) { return }
                    throw Hotd0gError.io((helperError as String?)
                        ?? "the root helper could not remove \(path)")
                }
                #endif
                throw Hotd0gError.io(String(cString: strerror(unlinkError)) + " (unlink)")
            }
        }
    }

    // MARK: - Immutable flag

    static func isLocked(_ path: String) -> Bool? {
        if isUnsandboxed {
            var st = stat()
            guard lstat(path, &st) == 0 else { return nil }
            return (st.st_flags & UInt32(UF_IMMUTABLE)) != 0
        }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.shouldUseTerminus {
            do { try ensureTerminus(for: path) } catch { return nil }
            guard SamaeTerminusAccess.shouldUseTerminus else {
                return withTransportLock {
                    let result = dict(hd_file_flags(path))
                    guard result["ok"] as? Bool == true else { return nil }
                    return (result["locked"] as? NSNumber)?.boolValue
                }
            }
            var st = stat()
            guard lstat(path, &st) == 0 else { return nil }
            return (st.st_flags & UInt32(UF_IMMUTABLE)) != 0
        }
        #endif
        return withTransportLock {
            let result = dict(hd_file_flags(path))
            guard result["ok"] as? Bool == true else { return nil }
            return (result["locked"] as? NSNumber)?.boolValue
        }
    }

    static func setLocked(_ path: String, _ locked: Bool) throws {
        if isUnsandboxed {
            var st = stat()
            guard lstat(path, &st) == 0 else {
                throw Hotd0gError.io(String(cString: strerror(errno)) + " (lstat)")
            }
            var flags = st.st_flags
            let immutable = UInt32(UF_IMMUTABLE)
            if locked { flags |= immutable } else { flags &= ~immutable }
            if chflags(path, flags) != 0 {
                throw Hotd0gError.io(String(cString: strerror(errno)) + " (chflags)")
            }
            return
        }
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.shouldUseTerminus {
            try ensureTerminus(for: path, writable: true)
            guard SamaeTerminusAccess.shouldUseTerminus else {
                try withTransportLock { try check(dict(hd_set_file_locked(path, locked))) }
                return
            }
            var st = stat()
            guard lstat(path, &st) == 0 else {
                throw Hotd0gError.io(String(cString: strerror(errno)) + " (lstat)")
            }
            var flags = st.st_flags
            let immutable = UInt32(UF_IMMUTABLE)
            if locked { flags |= immutable } else { flags &= ~immutable }
            if chflags(path, flags) != 0 {
                throw Hotd0gError.io(String(cString: strerror(errno)) + " (chflags)")
            }
            return
        }
        #endif
        try withTransportLock { try check(dict(hd_set_file_locked(path, locked))) }
    }

    // MARK: - Diagnostics / logging

    static func signingSummary() -> String {
        withTransportLock { dict(hd_signing_info())["summary"] as? String ?? "unknown" }
    }

    /// The signed application-identifier (e.g. `TEAM.bundle.id`).
    static var signingAppIdentifier: String {
        withTransportLock {
            dict(hd_signing_info())["applicationIdentifier"] as? String ?? ""
        }
    }

    /// True when the signature's application-identifier belongs to another app.
    /// siriactionsd refuses such clients with 4097 on the first message, which
    /// looks like a permission bug but is really a signing-profile mismatch.
    static func bundleMismatch() -> Bool {
        withTransportLock {
            (dict(hd_signing_info())["bundleMismatch"] as? NSNumber)?.boolValue ?? false
        }
    }

    private static var loggerInstalled = false
    static func installLogger() {
        withTransportLock {
            guard !loggerInstalled else { return }
            loggerInstalled = true
            hd_set_logger { _, message in
                // The callback can arrive on an XPC thread while another thread
                // holds transportLock. Keep logging independent of that lock;
                // append enqueues its UI update without waiting for the main actor.
                guard let message else { return }
                SamaeLog.shared.append("[hotd0g] " + String(cString: message))
            }
        }
    }
}
