// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaePersistentBackups.swift
//
//  Backups used to live under the app container and disappeared when Samae was
//  deleted. They now live under /private/var/mobile/Media/Samae/Backups, which
//  survives reinstalling the app. Each backup path in the container is replaced
//  with a symlink to its persistent counterpart, so every existing store keeps
//  using the same path and survives an app deletion.
//

import Foundation

enum SamaePersistentBackups {
    enum Base: String {
        case documents
        case applicationSupport
    }

    struct Item {
        let base: Base
        let relativePath: String
        let isDirectory: Bool
    }

    /// Persistent backup root. It is outside every app container, so deleting
    /// Samae removes only the symlinks in the old container.
    static var rootURL: URL {
        #if DEBUG
        if let testRootURL { return testRootURL }
        #endif
        return URL(fileURLWithPath: "/private/var/mobile/Media/Samae/Backups",
                   isDirectory: true)
    }

    #if DEBUG
    /// Host-side migration tests inject temporary paths. Release builds have no
    /// way to redirect the persistent root or the container bases.
    static var testRootURL: URL?
    static var testDocumentsURL: URL?
    static var testApplicationSupportURL: URL?
    #endif

    /// Every backup location Samae writes. The paths are intentionally the
    /// same ones the stores already use; the old location becomes a symlink.
    static let items: [Item] = [
        // Documents/Bundle container
        Item(base: .documents, relativePath: "Samae/StatusBarBackup", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/PreferenceBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/ToneBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/ResolutionBackup", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/ProfileBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/SystemActionsBackup", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/DialerBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/CarPlayWallpaperBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/Badges/Backups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/IconTheme/Backups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/IconTheme/records.json", isDirectory: false),
        Item(base: .documents, relativePath: "Samae/PosterBoardBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/LayoutBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/ControlCenterBackups", isDirectory: true),
        Item(base: .documents, relativePath: "Samae/DaemonBackups", isDirectory: true),
        Item(base: .documents, relativePath: "CardFace/Backups", isDirectory: true),
        Item(base: .documents, relativePath: "CardFace/applied.json", isDirectory: false),
        Item(base: .documents, relativePath: "mobilegestalt-backup.plist", isDirectory: false),
        Item(base: .documents, relativePath: "SFUI-original.ttf", isDirectory: false),
        Item(base: .documents, relativePath: "PingFangUI-original.ttc", isDirectory: false),
        // Application Support/versioned container
        Item(base: .applicationSupport, relativePath: "ShortcutOptionsBackups", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "FontBackup", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "AppliedFonts", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "SamaeTerminusClockFontOriginals", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "SamaeTerminusKeyboardSkinOriginals", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "KeypadArtworkOriginals", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "Samae/AppSounds", isDirectory: true),
        Item(base: .applicationSupport, relativePath: "Samae/LaunchImages", isDirectory: true),
    ]

    private static let lock = NSRecursiveLock()
    private static var available = false

    /// True once the persistent root is writable in this process.
    static var isPersistent: Bool {
        lock.lock()
        defer { lock.unlock() }
        return available
    }

    /// Creates the persistent root and points every backup location at it.
    /// Safe to call repeatedly, including after an app update or reinstall.
    @discardableResult
    static func prepare() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        let fm = FileManager.default
        guard ensureRoot(fm) else {
            available = false
            return false
        }
        available = true
        for item in items {
            migrate(item, fm: fm)
        }
        return true
    }

    /// Deletes the persistent copy. Only "Reset Everything Including Backups"
    /// should call this; the normal reset keeps backups.
    static func removePersistentStore() {
        lock.lock()
        defer { lock.unlock() }
        try? FileManager.default.removeItem(at: rootURL)
        available = false
    }

    private static func ensureRoot(_ fm: FileManager) -> Bool {
        do {
            try fm.createDirectory(at: rootURL, withIntermediateDirectories: true)
            let probe = rootURL.appendingPathComponent(".write-test-\(UUID().uuidString)")
            try Data([0x53]).write(to: probe, options: .atomic)
            try? fm.removeItem(at: probe)
            return true
        } catch {
            return false
        }
    }

    private static func localURL(for item: Item, fm: FileManager) -> URL {
        #if DEBUG
        if let override = item.base == .documents ? testDocumentsURL : testApplicationSupportURL {
            return override.appendingPathComponent(item.relativePath)
        }
        #endif
        let search: FileManager.SearchPathDirectory = item.base == .documents
            ? .documentDirectory : .applicationSupportDirectory
        let base = fm.urls(for: search, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        return base.appendingPathComponent(item.relativePath)
    }

    private static func remoteURL(for item: Item) -> URL {
        rootURL
            .appendingPathComponent(item.base == .documents
                                    ? "Documents" : "ApplicationSupport", isDirectory: true)
            .appendingPathComponent(item.relativePath)
    }

    private static func migrate(_ item: Item, fm: FileManager) {
        let local = localURL(for: item, fm: fm)
        let remote = remoteURL(for: item)

        if let destination = try? fm.destinationOfSymbolicLink(atPath: local.path) {
            if URL(fileURLWithPath: destination).standardizedFileURL.path
                == remote.standardizedFileURL.path {
                if item.isDirectory {
                    try? fm.createDirectory(at: remote, withIntermediateDirectories: true)
                }
            }
            return
        }

        let localExists = fm.fileExists(atPath: local.path)
        let remoteExists = fm.fileExists(atPath: remote.path)

        if localExists && remoteExists {
            if item.isDirectory {
                _ = mergeDirectory(local, into: remote, fm: fm)
            } else {
                mergeFile(local, into: remote, fm: fm)
            }
        } else if localExists {
            do {
                try fm.createDirectory(at: remote.deletingLastPathComponent(),
                                       withIntermediateDirectories: true)
                try fm.moveItem(at: local, to: remote)
            } catch {
                // A move can fail across a mount boundary; a copy still keeps
                // the backup alive. Only remove the old copy on success.
                if (try? fm.copyItem(at: local, to: remote)) != nil {
                    try? fm.removeItem(at: local)
                }
            }
        } else if remoteExists && item.isDirectory {
            try? fm.createDirectory(at: remote, withIntermediateDirectories: true)
        } else if item.isDirectory {
            try? fm.createDirectory(at: remote, withIntermediateDirectories: true)
        }

        if item.isDirectory && !fm.fileExists(atPath: remote.path) { return }
        if !item.isDirectory && !remoteExists && fm.fileExists(atPath: local.path) {
            // A failed move must not be hidden behind a broken symlink.
            return
        }

        guard !fm.fileExists(atPath: local.path) else { return }
        do {
            try fm.createDirectory(at: local.deletingLastPathComponent(),
                                   withIntermediateDirectories: true)
            try fm.createSymbolicLink(at: local, withDestinationURL: remote)
        } catch {
            // Leave the existing local backup in place if the link cannot be made.
        }
    }

    /// Moves unique files from an old backup directory into the persistent one.
    /// If both copies exist and differ, the old local copy is preserved beside
    /// the persistent one with a `.local-backup` suffix.
    @discardableResult
    private static func mergeDirectory(_ from: URL, into to: URL, fm: FileManager) -> Bool {
        var ok = true
        try? fm.createDirectory(at: to, withIntermediateDirectories: true)
        let children = (try? fm.contentsOfDirectory(at: from, includingPropertiesForKeys: [.isDirectoryKey],
                                                    options: [])) ?? []
        for child in children {
            let dest = to.appendingPathComponent(child.lastPathComponent)
            let childIsDirectory = (try? child.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
            if fm.fileExists(atPath: dest.path) {
                let destIsDirectory = (try? dest.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
                if childIsDirectory && destIsDirectory {
                    ok = mergeDirectory(child, into: dest, fm: fm) && ok
                } else if childIsDirectory || destIsDirectory {
                    _ = moveToConflict(child, beside: dest, fm: fm)
                } else {
                    mergeFile(child, into: dest, fm: fm)
                }
            } else {
                do { try fm.moveItem(at: child, to: dest) }
                catch {
                    if (try? fm.copyItem(at: child, to: dest)) != nil {
                        try? fm.removeItem(at: child)
                    } else { ok = false }
                }
            }
        }
        if ok { try? fm.removeItem(at: from) }
        return ok
    }

    private static func mergeFile(_ from: URL, into to: URL, fm: FileManager) {
        let a = try? Data(contentsOf: from)
        let b = try? Data(contentsOf: to)
        if a != nil, a == b {
            try? fm.removeItem(at: from)
            return
        }
        _ = moveToConflict(from, beside: to, fm: fm)
    }

    @discardableResult
    private static func moveToConflict(_ from: URL, beside to: URL, fm: FileManager) -> Bool {
        let stem = to.deletingPathExtension().lastPathComponent
        let ext = to.pathExtension
        var destination = to.deletingLastPathComponent()
            .appendingPathComponent(stem + ".local-backup" + (ext.isEmpty ? "" : "." + ext))
        if fm.fileExists(atPath: destination.path) {
            destination = destination.deletingLastPathComponent()
                .appendingPathComponent(stem + ".local-backup-\(UUID().uuidString)"
                                        + (ext.isEmpty ? "" : "." + ext))
        }
        do {
            try fm.moveItem(at: from, to: destination)
            return true
        } catch {
            if (try? fm.copyItem(at: from, to: destination)) != nil {
                try? fm.removeItem(at: from)
                return true
            }
            return false
        }
    }
}
