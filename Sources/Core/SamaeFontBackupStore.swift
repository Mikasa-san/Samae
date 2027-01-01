// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontBackupStore.swift
//  Samae
//
//  Per-build originals for every system font Samae overwrites, plus the exact
//  bytes written last so the keyboard and other evicted page-cache fonts can be
//  put back without re-importing. The storage layout and re-apply idea follow
//  F0nt (GPL-3.0), but every write goes through Samae's Terminus file backend,
//  and the backup locations are migrated with SamaePersistentBackups so they
//  survive deleting the app.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import Darwin
import Foundation

enum SamaeFontBackupStore {
    static var rootURL: URL {
        #if DEBUG
        if let testRootURL {
            return testRootURL.appendingPathComponent("FontBackup", isDirectory: true)
        }
        #endif
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return base.appendingPathComponent("FontBackup", isDirectory: true)
    }

    #if DEBUG
    static var testRootURL: URL?
    static var testBuildOverride: String?
    static var testDocumentsURL: URL?
    static var testApplicationSupportURL: URL?
    #endif

    static var build: String {
        #if DEBUG
        if let testBuildOverride { return testBuildOverride }
        #endif
        let raw = sysctlString("kern.osversion")
        return raw.isEmpty ? "unknown" : raw
    }

    static var directory: URL {
        rootURL.appendingPathComponent(build, isDirectory: true)
    }

    static func backupURL(for path: String) -> URL {
        let name = path.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? path
        return directory.appendingPathComponent(name)
    }

    static func originalPath(forBackup url: URL) -> String? {
        url.lastPathComponent.removingPercentEncoding
    }

    /// The legacy per-tool originals Samae saved before this shared store
    /// existed. Reusing them avoids treating an already-rendered page-cache
    /// font as the stock original after an update.
    private static func legacyBackup(for path: String) -> Data? {
        let fm = FileManager.default
        let docs: URL
        let support: URL
        #if DEBUG
        if let testDocumentsURL, let testApplicationSupportURL {
            docs = testDocumentsURL
            support = testApplicationSupportURL
        } else {
            docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        }
        #else
        docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        #endif

        if path == "/System/Library/Fonts/Core/SFUI.ttf" {
            let url = docs.appendingPathComponent("SFUI-original.ttf")
            if let data = try? Data(contentsOf: url), !data.isEmpty { return data }
        }
        if path == "/System/Library/Fonts/CoreUI/PingFang.ttc"
            || path == "/System/Library/PrivateFrameworks/FontServices.framework/CorePrivate/PingFangUI.ttc" {
            let url = docs.appendingPathComponent("PingFangUI-original.ttc")
            if let data = try? Data(contentsOf: url), !data.isEmpty { return data }
        }
        if SamaeClockFontBuilder.candidatePaths.contains(path) {
            let url = support.appendingPathComponent("SamaeTerminusClockFontOriginals")
                .appendingPathComponent("ADTNumeric.ttc.bak")
            if let data = try? Data(contentsOf: url), !data.isEmpty { return data }
        }
        return nil
    }

    /// Captures `path` once per iOS build. Returns true only when a non-empty
    /// original backup is available; callers refuse to overwrite otherwise.
    @discardableResult
    static func ensureBackup(of path: String) -> Bool {
        let fm = FileManager.default
        let target = backupURL(for: path)
        if let existing = try? Data(contentsOf: target), !existing.isEmpty { return true }
        do {
            try fm.createDirectory(at: directory, withIntermediateDirectories: true)
            let data: Data
            if let legacy = legacyBackup(for: path), !legacy.isEmpty {
                data = legacy
            } else {
                guard let current = try? Data(contentsOf: URL(fileURLWithPath: path)),
                      !current.isEmpty else { return false }
                data = current
            }
            let temp = target.appendingPathExtension("part")
            try? fm.removeItem(at: temp)
            try data.write(to: temp, options: .atomic)
            try? fm.removeItem(at: target)
            try fm.moveItem(at: temp, to: target)
            var values = URLResourceValues()
            values.isExcludedFromBackup = true
            var mutableTarget = target
            try? mutableTarget.setResourceValues(values)
            return true
        } catch {
            SamaeLog.shared.append("[fonts] backup of \(path) failed: \(error.localizedDescription)")
            return false
        }
    }

    static func original(of path: String) -> Data? {
        let url = backupURL(for: path)
        guard let data = try? Data(contentsOf: url), !data.isEmpty else { return nil }
        return data
    }

    /// Brings the per-tool originals from older Samae builds into the shared
    /// per-build store without overwriting anything already backed up. This
    /// lets the new pack screen restore fonts changed before it existed.
    static func migrateLegacyBackups() {
        let fm = FileManager.default
        let docs: URL
        let support: URL
        #if DEBUG
        if let testDocumentsURL = testDocumentsURL,
           let testApplicationSupportURL = testApplicationSupportURL {
            docs = testDocumentsURL
            support = testApplicationSupportURL
        } else {
            docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        }
        #else
        docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        #endif

        func migrateIfNeeded(path: String, legacy: URL) {
            guard fm.fileExists(atPath: legacy.path),
                  fm.fileExists(atPath: path),
                  original(of: path) == nil else { return }
            _ = ensureBackup(of: path)
        }
        migrateIfNeeded(path: "/System/Library/Fonts/Core/SFUI.ttf",
                        legacy: docs.appendingPathComponent("SFUI-original.ttf"))
        for path in [
            "/System/Library/Fonts/CoreUI/PingFang.ttc",
            "/System/Library/PrivateFrameworks/FontServices.framework/CorePrivate/PingFangUI.ttc",
        ] {
            migrateIfNeeded(path: path,
                            legacy: docs.appendingPathComponent("PingFangUI-original.ttc"))
        }
        for path in SamaeClockFontBuilder.candidatePaths {
            migrateIfNeeded(
                path: path,
                legacy: support.appendingPathComponent("SamaeTerminusClockFontOriginals")
                    .appendingPathComponent("ADTNumeric.ttc.bak"))
        }
    }

    static func allBackups() -> [(path: String, backup: URL)] {
        let fm = FileManager.default
        guard let items = try? fm.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil) else {
            return []
        }
        return items.compactMap { url in
            guard url.pathExtension != "part",
                  let path = originalPath(forBackup: url), path.hasPrefix("/") else { return nil }
            return (path, url)
        }.sorted { $0.path < $1.path }
    }

    private static func differs(_ path: String, from backup: URL) -> Bool {
        let fm = FileManager.default
        guard let a = try? fm.attributesOfItem(atPath: path)[.size] as? NSNumber,
              let b = try? fm.attributesOfItem(atPath: backup.path)[.size] as? NSNumber else {
            return false
        }
        if a != b { return true }
        guard let current = try? Data(contentsOf: URL(fileURLWithPath: path), options: .alwaysMapped),
              let original = try? Data(contentsOf: backup, options: .alwaysMapped) else {
            return false
        }
        return current != original
    }

    /// System fonts that currently differ from their saved original.
    static func modifiedFonts() -> [String] {
        allBackups().filter { differs($0.path, from: $0.backup) }.map(\.path)
    }

    static var backupCount: Int { allBackups().count }

    /// Writes every changed original back through the same page-cache writer.
    static func restoreAll() async -> (restored: Int, failures: [String]) {
        let jobs = allBackups().filter { differs($0.path, from: $0.backup) }
        guard !jobs.isEmpty else {
            SamaeAppliedFontStore.clear()
            return (0, [])
        }
        guard SamaeTerminusAccess.ensureAccess() else {
            return (0, [SamaeTerminusAccess.statusText.isEmpty
                        ? "Terminus is not active." : SamaeTerminusAccess.statusText])
        }
        // Back to defaults: nothing is left for Re-apply to put back.
        SamaeAppliedFontStore.clear()

        var restored = 0
        var failures: [String] = []
        for (index, job) in jobs.enumerated() {
            let name = (job.path as NSString).lastPathComponent
            SamaeLog.shared.append(
                "[fonts] restoring \(name) (\(index + 1)/\(jobs.count))")
            guard let data = try? Data(contentsOf: job.backup, options: .alwaysMapped),
                  !data.isEmpty else {
                failures.append("\(name): can't read the backup")
                continue
            }
            let result = await SamaeTerminusFileBackend.shared.stageOrWriteAsync(
                data: data, targetPath: job.path, label: "font-restore")
            if result.ok {
                restored += 1
            } else {
                failures.append("\(name): \(result.message)")
            }
        }
        return (restored, failures)
    }

    static func sysctlString(_ name: String) -> String {
        var size = 0
        guard sysctlbyname(name, nil, &size, nil, 0) == 0, size > 1 else { return "" }
        var buffer = [CChar](repeating: 0, count: size + 1)
        guard sysctlbyname(name, &buffer, &size, nil, 0) == 0 else { return "" }
        return String(cString: buffer).trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

enum SamaeAppliedFontStore {
    static var rootURL: URL {
        #if DEBUG
        if let testRootURL = SamaeFontBackupStore.testRootURL {
            return testRootURL.appendingPathComponent("AppliedFonts", isDirectory: true)
        }
        #endif
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return base.appendingPathComponent("AppliedFonts", isDirectory: true)
    }

    static var directory: URL {
        rootURL.appendingPathComponent(SamaeFontBackupStore.build, isDirectory: true)
    }

    static func url(for path: String) -> URL {
        let name = path.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? path
        return directory.appendingPathComponent(name)
    }

    static func isKeyboardFont(_ path: String) -> Bool {
        let name = (path as NSString).lastPathComponent.lowercased()
        return name.hasPrefix("keycaps") || name.hasPrefix("phonekeycaps")
            || name.hasPrefix("phonepad")
    }

    @discardableResult
    static func remember(path: String, data: Data) -> Bool {
        let fm = FileManager.default
        do {
            try fm.createDirectory(at: directory, withIntermediateDirectories: true)
            var target = url(for: path)
            try data.write(to: target, options: .atomic)
            var values = URLResourceValues()
            values.isExcludedFromBackup = true
            try? target.setResourceValues(values)
            return true
        } catch {
            SamaeLog.shared.append("[fonts] could not remember \(path): \(error.localizedDescription)")
            return false
        }
    }

    static func clear() {
        try? FileManager.default.removeItem(at: directory)
    }

    static func entries() -> [(path: String, saved: URL)] {
        guard let items = try? FileManager.default.contentsOfDirectory(
            at: directory, includingPropertiesForKeys: nil) else { return [] }
        return items.compactMap { item in
            guard item.pathExtension != "part",
                  let path = item.lastPathComponent.removingPercentEncoding,
                  path.hasPrefix("/"), FileManager.default.fileExists(atPath: path) else { return nil }
            return (path, item)
        }.sorted { $0.path < $1.path }
    }

    static func isReverted(_ path: String, saved: URL) -> Bool {
        guard let written = try? Data(contentsOf: saved, options: .alwaysMapped),
              !written.isEmpty,
              let current = try? Data(contentsOf: URL(fileURLWithPath: path), options: .alwaysMapped) else {
            return false
        }
        guard current.count >= written.count else { return true }
        return current.prefix(written.count) != written
    }

    static func revertedFonts() -> [String] {
        entries().filter { isReverted($0.path, saved: $0.saved) }.map(\.path)
    }

    static var hasKeyboardFonts: Bool {
        entries().contains { isKeyboardFont($0.path) }
    }

    static var savedCount: Int { entries().count }

    /// Clears the keyboard's pre-rendered cache, then writes the remembered
    /// keyboard fonts and any other font iOS has already evicted. No respring.
    static func reapply() async -> (rewritten: Int, keyboard: Int, failures: [String]) {
        let jobs = entries().filter { isKeyboardFont($0.path) || isReverted($0.path, saved: $0.saved) }
        guard !jobs.isEmpty else { return (0, 0, []) }
        guard SamaeTerminusAccess.ensureAccess() else {
            return (0, 0, [SamaeTerminusAccess.statusText.isEmpty
                           ? "Terminus is not active." : SamaeTerminusAccess.statusText])
        }
        var rewritten = 0
        var keyboard = 0
        var failures: [String] = []
        if jobs.contains(where: { isKeyboardFont($0.path) }) {
            _ = await SamaeFontKeyboardCache.clear()
        }
        for (index, job) in jobs.enumerated() {
            let name = (job.path as NSString).lastPathComponent
            SamaeLog.shared.append("[fonts] re-applying \(name) (\(index + 1)/\(jobs.count))")
            guard let data = try? Data(contentsOf: job.saved), !data.isEmpty else {
                failures.append("\(name): can't read the saved copy")
                continue
            }
            let result = await SamaeTerminusFileBackend.shared.stageOrWriteAsync(
                data: data, targetPath: job.path, label: "font-reapply")
            if result.ok && !isReverted(job.path, saved: job.saved) {
                rewritten += 1
                if isKeyboardFont(job.path) { keyboard += 1 }
            } else {
                failures.append("\(name): " + (result.ok
                    ? "written but reads back different" : result.message))
            }
        }
        return (rewritten, keyboard, failures)
    }
}

/// Deletes the pre-rendered keyboard images through Samae's existing Terminus
/// path grant, then drops UIKit's in-process copy.
enum SamaeFontKeyboardCache {
    static let directory = "/private/var/mobile/Library/Caches/com.apple.keyboards"

    static func clear() async -> (ok: Bool, removed: Int, error: String) {
        var grantError: NSString?
        let granted = SamaeTerminusGrantPath(directory, &grantError)
        let fm = FileManager.default
        var isDirectory: ObjCBool = false
        guard fm.fileExists(atPath: directory, isDirectory: &isDirectory), isDirectory.boolValue else {
            return (true, 0, "")
        }
        guard granted || fm.isWritableFile(atPath: directory) else {
            return (false, 0, (grantError as String?) ?? "could not grant access to the keyboard cache")
        }
        do {
            let items = try fm.contentsOfDirectory(atPath: directory)
            var removed = 0
            var firstError: String?
            for item in items {
                do {
                    try fm.removeItem(atPath: (directory as NSString).appendingPathComponent(item))
                    removed += 1
                } catch {
                    if firstError == nil { firstError = error.localizedDescription }
                }
            }
            if removed == 0, !items.isEmpty, let firstError {
                return (false, 0, firstError)
            }
            await MainActor.run {
                if let cls = NSClassFromString("_UIKeyboardCache") as? NSObject.Type {
                    let selector = NSSelectorFromString("purge")
                    if cls.responds(to: selector) {
                        _ = cls.perform(selector)
                    }
                }
            }
            return (true, removed, "")
        } catch {
            return (false, 0, error.localizedDescription)
        }
    }
}
