// SPDX-License-Identifier: GPL-3.0-only
import Foundation

/// Edits existing WebClips. Each option keeps its own original plist so the
/// two changes can be restored independently without replacing unrelated keys.
struct ShortcutOptionsStore {
    enum Option: String, CaseIterable {
        case banners, appClips

        var key: String { self == .banners ? "ShortcutIdentifier" : "IsAppClip" }

        func edit(_ plist: [String: Any]) -> [String: Any]? {
            var result = plist
            switch self {
            case .banners:
                guard let app = plist["ApplicationBundleIdentifier"] as? String,
                      !app.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                      plist[key] != nil else { return nil }
                result.removeValue(forKey: key)
            case .appClips:
                if let flag = plist[key] as? NSNumber, flag.boolValue { return nil }
                result[key] = true
            }
            return result
        }
    }

    struct Report {
        var changed = 0
        var unchanged = 0
        var failures: [String] = []
    }

    var root = URL(fileURLWithPath: "/private/var/mobile/Library/WebClips", isDirectory: true)
    var backups = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        .appendingPathComponent("ShortcutOptionsBackups", isDirectory: true)

    private func backupDirectory(_ option: Option) -> URL {
        backups.appendingPathComponent(option.rawValue, isDirectory: true)
    }

    private func validName(_ name: String) -> Bool {
        name.hasSuffix(".webclip") && name != ".webclip" && !name.contains("/") && !name.hasPrefix(".")
    }

    private func clips() throws -> [String] {
        try Hotd0g.grant(root.path)
        return try FileManager.default.contentsOfDirectory(at: root, includingPropertiesForKeys: [.isDirectoryKey, .isSymbolicLinkKey])
            .filter { url in
                guard validName(url.lastPathComponent),
                      let values = try? url.resourceValues(forKeys: [.isDirectoryKey, .isSymbolicLinkKey])
                else { return false }
                return values.isDirectory == true && values.isSymbolicLink != true
            }.map(\.lastPathComponent).sorted()
    }

    private func decode(_ data: Data) throws -> [String: Any] {
        guard let plist = try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else { throw CocoaError(.fileReadCorruptFile) }
        return plist
    }

    private func plistPath(for name: String) throws -> String {
        guard validName(name) else { throw CocoaError(.fileReadInvalidFileName) }
        let url = root.appendingPathComponent(name, isDirectory: true).appendingPathComponent("Info.plist")
        let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
        guard attributes[.type] as? FileAttributeType == .typeRegular else {
            throw CocoaError(.fileReadNoPermission)
        }
        return url.path
    }

    private func writeVerified(_ data: Data, to path: String, original: Data) throws {
        do {
            try Hotd0g.write(path, data)
            guard let readback = try Hotd0g.readOptional(path),
                  (try decode(readback) as NSDictionary).isEqual(try decode(data) as NSDictionary)
            else { throw CocoaError(.fileWriteUnknown) }
        } catch {
            // A failed in-place write may have truncated the file.
            try? Hotd0g.write(path, original)
            throw error
        }
    }

    func webClipCount() throws -> Int { try clips().count }

    func backupCount(_ option: Option) -> Int {
        let files = (try? FileManager.default.contentsOfDirectory(at: backupDirectory(option), includingPropertiesForKeys: nil)) ?? []
        return files.filter { $0.pathExtension == "plist" && validName($0.deletingPathExtension().lastPathComponent) }.count
    }

    func apply(_ option: Option) throws -> Report {
        let names = try clips()
        let dir = backupDirectory(option)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        var report = Report()
        for name in names {
            do {
                let path = try plistPath(for: name)
                guard let original = try Hotd0g.readOptional(path) else { report.unchanged += 1; continue }
                let plist = try decode(original)
                guard let edited = option.edit(plist) else { report.unchanged += 1; continue }
                let data = try PropertyListSerialization.data(fromPropertyList: edited, format: .binary, options: 0)
                let backup = dir.appendingPathComponent(name).appendingPathExtension("plist")
                if !FileManager.default.fileExists(atPath: backup.path) {
                    try original.write(to: backup, options: .atomic)
                }
                try writeVerified(data, to: path, original: original)
                report.changed += 1
            } catch {
                report.failures.append(name + ": " + error.localizedDescription)
            }
        }
        return report
    }

    func restore(_ option: Option) throws -> Report {
        let names = Set(try clips())
        let dir = backupDirectory(option)
        guard FileManager.default.fileExists(atPath: dir.path) else { return Report() }
        let files = try FileManager.default.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)
        var report = Report()
        for backup in files where backup.pathExtension == "plist" {
            let name = backup.deletingPathExtension().lastPathComponent
            guard validName(name) else { continue }
            guard names.contains(name) else {
                report.failures.append(name + ": WebClip is no longer present.")
                continue
            }
            do {
                let path = try plistPath(for: name)
                let original = try decode(Data(contentsOf: backup))
                guard let currentData = try Hotd0g.readOptional(path) else { throw CocoaError(.fileReadNoSuchFile) }
                var current = try decode(currentData)
                if let value = original[option.key] { current[option.key] = value }
                else { current.removeValue(forKey: option.key) }
                let data = try PropertyListSerialization.data(fromPropertyList: current, format: .binary, options: 0)
                try writeVerified(data, to: path, original: currentData)
                try FileManager.default.removeItem(at: backup)
                report.changed += 1
            } catch {
                report.failures.append(name + ": " + error.localizedDescription)
            }
        }
        return report
    }
}
