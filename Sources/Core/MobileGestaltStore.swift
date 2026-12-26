// SPDX-License-Identifier: GPL-3.0-only
//
//  MobileGestaltStore.swift
//  Reads and writes the MobileGestalt capability cache through MCMExploit:
//  Terminus file access on iOS 27.0–27.2.1, Splork's unified cache token on
//  the other supported versions.
//  Keeps a persistent backup of CacheExtra on first write
//  so the user can restore the original device-capability flags at any time.
//  Respring after applying or restoring to refresh SpringBoard.
//

import Foundation

enum MobileGestaltError: LocalizedError {
    case notFound, parse, noBackup, access(String), unsupportedCacheData
    var errorDescription: String? {
        switch self {
        case .notFound: return L("MobileGestalt cache not found.")
        case .parse:    return L("MobileGestalt cache could not be parsed.")
        case .noBackup: return L("No MobileGestalt backup found.")
        case .access(let detail): return L("Could not access MobileGestalt: ") + detail
        case .unsupportedCacheData: return L("This device's CacheData layout is not recognized. The iPadOS change was not written.")
        }
    }
}

enum MobileGestaltStore {
    static let path = MCMExploit.defaultTarget + "/" + MCMExploit.defaultRead
    private static let cacheExtraKey = "CacheExtra"

    /// Backup file next to the app's own Documents. Keeps the original
    /// CacheExtra dictionary from before Samae's first write.
    private static var backupURL: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("mobilegestalt-backup.plist")
    }

    private static var cacheDataBackupURL: URL {
        backupURL.deletingLastPathComponent().appendingPathComponent("mobilegestalt-cachedata-backup.bin")
    }

    static var hasBackup: Bool { FileManager.default.fileExists(atPath: backupURL.path) }

    /// The CacheExtra snapshot captured before Samae's first write.
    static func originalCacheExtra() -> [String: Any]? {
        guard let data = try? Data(contentsOf: backupURL),
              let extra = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any] else {
            return nil
        }
        return extra
    }

    private static func readRoot() throws -> [String: Any] {
        guard MCMExploit.acquireAutoToken() else { throw MobileGestaltError.access(MCMExploit.statusDetail) }
        guard let data = try Hotd0g.readOptional(path) else { throw MobileGestaltError.notFound }
        guard let root = try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any] else {
            throw MobileGestaltError.parse
        }
        return root
    }

    /// Read the current cache, preserving access and parsing errors for the caller.
    static func readCacheExtra() throws -> [String: Any] {
        guard let extra = try readRoot()[cacheExtraKey] as? [String: Any] else {
            throw MobileGestaltError.parse
        }
        return extra
    }

    /// Current CacheExtra dictionary (empty if unreadable). Call off the main thread.
    static func cacheExtra() -> [String: Any] {
        ((try? readRoot())?[cacheExtraKey] as? [String: Any]) ?? [:]
    }

    private static func plistEqual(_ a: Any?, _ b: Any?) -> Bool {
        guard let a = a as? NSObject, let b = b as? NSObject else { return a == nil && b == nil }
        return a.isEqual(b)
    }

    /// Erosion's iPadOS toggle also changes a nibble in CacheData. Only
    /// accept the validated layout, since offsets can change across releases.
    static func settingIPadUI(_ enabled: Bool, in data: Data) throws -> Data {
        let start = 1616
        let length = 200
        guard data.count * 2 >= start + length else { throw MobileGestaltError.unsupportedCacheData }
        let hex = Array(data.prefix((start + length) / 2).map { String(format: "%02x", $0) }.joined())
        let slice = String(hex[start..<(start + length)])
        let regex = try NSRegularExpression(pattern: "0+(?:5555)*([0-9a-f]{4})")
        let matches = regex.matches(in: slice, range: NSRange(location: 0, length: length))
        guard let match = matches.first(where: { m in
            let range = m.range(at: 1)
            return range.location != NSNotFound && range.length == 4 &&
                hex[(start + range.location)..<(start + range.location + 4)].filter { $0 != "0" }.count >= 3
        }) else { throw MobileGestaltError.unsupportedCacheData }
        let offset = start + match.range(at: 1).location
        let left = offset - 67, right = offset + 13
        guard left > 0, right + 1 < hex.count else { throw MobileGestaltError.unsupportedCacheData }
        for position in [left, right] {
            guard ["1", "3"].contains(hex[position]), hex[position - 1] == "0",
                  hex[position + 1] == "0" else { throw MobileGestaltError.unsupportedCacheData }
        }
        var result = data
        let index = result.index(result.startIndex, offsetBy: left / 2)
        let byte = result[index]
        let nibble: UInt8 = enabled ? 3 : 1
        result[index] = left.isMultiple(of: 2) ? (byte & 0x0f) | (nibble << 4) : (byte & 0xf0) | nibble
        return result
    }

    /// Snapshot the device's CacheExtra to disk. Never overwrites an existing
    /// backup — the oldest (original) one is what Restore relies on.
    private static func captureBackupIfNeeded(log: (String) -> Void) throws {
        if hasBackup { return }
        let root = try readRoot()
        guard let extra = root[cacheExtraKey] as? [String: Any] else { throw MobileGestaltError.parse }
        let data = try PropertyListSerialization.data(fromPropertyList: extra, format: .binary, options: 0)
        try data.write(to: backupURL, options: .atomic)
        log("backup saved: \(data.count) bytes, \(extra.count) keys")
    }

    /// Writes `set` and deletes `remove` in CacheExtra, then verifies by reading
    /// back. Always captures a backup before the first write. Returns true when
    /// the change persisted on disk, false when the system rejected it
    /// Throws on access/IO failure.
    static func apply(set: [String: Any], remove: Set<String>, ipadUI: Bool? = nil, log: (String) -> Void) throws -> Bool {
        guard MCMExploit.acquireAutoToken() else { throw MobileGestaltError.access(MCMExploit.statusDetail) }
        try captureBackupIfNeeded(log: log)
        var root = try readRoot()
        var extra = root[cacheExtraKey] as? [String: Any] ?? [:]
        for (k, v) in set { extra[k] = v }
        for k in remove { extra.removeValue(forKey: k) }
        root[cacheExtraKey] = extra
        if let ipadUI {
            guard let original = root["CacheData"] as? Data else { throw MobileGestaltError.unsupportedCacheData }
            let updated = try settingIPadUI(ipadUI, in: original)
            if !FileManager.default.fileExists(atPath: cacheDataBackupURL.path) {
                try original.write(to: cacheDataBackupURL, options: .atomic)
            }
            root["CacheData"] = updated
        }
        let out = try PropertyListSerialization.data(fromPropertyList: root, format: .binary, options: 0)
        try Hotd0g.write(path, out)
        log("wrote \(out.count) bytes; +\(set.count) / -\(remove.count) keys")

        guard let back = try Hotd0g.readOptional(path),
              let rroot = try? PropertyListSerialization.propertyList(from: back, format: nil) as? [String: Any],
              let rextra = rroot[cacheExtraKey] as? [String: Any] else {
            log("read-back failed or returned an invalid plist")
            return false
        }
        // Compare the whole document, not just the keys we touched: if the
        // system rewrites or drops unrelated fields, report it instead of
        // claiming the change stuck.
        let missing = set.keys.filter { !plistEqual(rextra[$0], set[$0]) }
        let retained = remove.filter { rextra[$0] != nil }
        if !missing.isEmpty || !retained.isEmpty {
            log("read-back mismatch: set keys \(missing.sorted()); removed keys \(retained.sorted())")
            return false
        }
        guard (rroot as NSDictionary).isEqual(to: root) else {
            log("read-back differs elsewhere in the plist")
            return false
        }
        log("read-back verified")
        return true
    }

    /// Restore the CacheExtra dictionary to the backup captured before the
    /// first write. The backup file is kept so later Restore calls still work.
    static func restore(log: (String) -> Void) throws -> Bool {
        guard hasBackup else { throw MobileGestaltError.noBackup }
        guard MCMExploit.acquireAutoToken() else { throw MobileGestaltError.access(MCMExploit.statusDetail) }
        let backupData = try Data(contentsOf: backupURL)
        guard let originalExtra = try PropertyListSerialization.propertyList(from: backupData, format: nil) as? [String: Any] else {
            throw MobileGestaltError.parse
        }
        var root = try readRoot()
        root[cacheExtraKey] = originalExtra
        if FileManager.default.fileExists(atPath: cacheDataBackupURL.path) {
            root["CacheData"] = try Data(contentsOf: cacheDataBackupURL)
        }
        let out = try PropertyListSerialization.data(fromPropertyList: root, format: .binary, options: 0)
        try Hotd0g.write(path, out)
        log("restored CacheExtra: \(originalExtra.count) keys from backup")

        guard let back = try Hotd0g.readOptional(path),
              let rroot = try? PropertyListSerialization.propertyList(from: back, format: nil) as? [String: Any],
              let _ = rroot[cacheExtraKey] as? [String: Any] else { return false }
        return (rroot as NSDictionary).isEqual(to: root)
    }
}
