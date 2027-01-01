import Foundation

/// One-time migration of the app's on-disk storage folder from the old
/// "Facet" name (used by the project this app was forked from) to "Samae".
///
/// Every store keeps its data under `<Documents>/Samae/…` now; older builds
/// used `<Documents>/Facet/…`. This moves the whole folder across on first
/// launch so existing backups, imports and theme state carry over instead of
/// being left behind under the old name.
enum StorageMigration {
    private static let doneKey = "Samae.migration.facetToSamae"

    static func run() {
        let defaults = UserDefaults.standard
        guard !defaults.bool(forKey: doneKey) else { return }

        let fm = FileManager.default
        guard let docs = fm.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
        let old = docs.appendingPathComponent("Facet", isDirectory: true)
        let new = docs.appendingPathComponent("Samae", isDirectory: true)

        var isDir: ObjCBool = false
        guard fm.fileExists(atPath: old.path, isDirectory: &isDir), isDir.boolValue else {
            defaults.set(true, forKey: doneKey)
            return
        }

        if !fm.fileExists(atPath: new.path) {
            // Nothing at the new location yet: a straight rename.
            do { try fm.moveItem(at: old, to: new) }
            catch { merge(old: old, into: new, fm: fm) }
        } else {
            // New folder already exists: merge old contents into it.
            merge(old: old, into: new, fm: fm)
        }

        defaults.set(true, forKey: doneKey)
    }

    /// Moves every item from `old` into `new`, keeping existing files in `new`
    /// (newer data wins). Removes `old` afterwards when it ends up empty.
    private static func merge(old: URL, into new: URL, fm: FileManager) {
        try? fm.createDirectory(at: new, withIntermediateDirectories: true)
        let items = (try? fm.contentsOfDirectory(at: old,
                                                 includingPropertiesForKeys: nil)) ?? []
        for item in items {
            let dest = new.appendingPathComponent(item.lastPathComponent)
            if fm.fileExists(atPath: dest.path) { continue }
            try? fm.moveItem(at: item, to: dest)
        }
        if let remaining = try? fm.contentsOfDirectory(at: old,
                                                       includingPropertiesForKeys: nil),
           remaining.isEmpty {
            try? fm.removeItem(at: old)
        }
    }
}

/// Clears Samae-owned storage before the app's stores open on the next launch.
enum AppDataReset: String {
    case everything
    case keepBackups

    static let requestKey = "Samae.reset.pending"
    static let failureKey = "Samae.reset.failed"

    static func applyPending(defaults: UserDefaults = .standard, fm: FileManager = .default) {
        guard let request = defaults.string(forKey: requestKey),
              let mode = Self(rawValue: request) else { return }
        do {
            try mode.clearFiles(
                documents: fm.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false),
                support: fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first,
                caches: fm.urls(for: .cachesDirectory, in: .userDomainMask).first,
                temporary: fm.temporaryDirectory,
                fm: fm
            )
            mode.clearPreferences(defaults)
            defaults.removeObject(forKey: requestKey)
            defaults.removeObject(forKey: failureKey)
        } catch {
            // Keep the request so a later launch can retry after a filesystem error.
            defaults.set(true, forKey: failureKey)
        }
    }

    func clearFiles(documents: URL, support: URL?, caches: URL?, temporary: URL, fm: FileManager) throws {
        let documents = documents.resolvingSymlinksInPath()
        let ownedFolder = documents.appendingPathComponent("Samae", isDirectory: true)
        let backupPaths = [
            "StatusBarBackup", "PreferenceBackups", "ToneBackups", "ResolutionBackup",
            "ProfileBackups", "SystemActionsBackup", "DialerBackups", "CarPlayWallpaperBackups",
            "Badges/Backups", "IconTheme/Backups", "IconTheme/records.json", "PosterBoardBackups",
            "LayoutBackups", "ControlCenterBackups", "DaemonBackups"
        ]
        try remove(ownedFolder, keeping: self == .keepBackups ? backupPaths : [], fm: fm)
        try remove(documents.appendingPathComponent("CardFace"),
                   keeping: self == .keepBackups ? ["Backups", "applied.json"] : [], fm: fm)
        // Imported system-font files and font-store downloads are working
        // copies, not backups. Resetting app data removes them in both modes.
        try remove(documents.appendingPathComponent("SystemFontImports"), keeping: [], fm: fm)
        try remove(documents.appendingPathComponent("SamaeVault"), keeping: [], fm: fm)
        try remove(documents.appendingPathComponent("theme-bg.jpg"), keeping: [], fm: fm)

        let videos = documents.appendingPathComponent("Videos", isDirectory: true)
        if try isRealDirectory(videos) {
            for file in try fm.contentsOfDirectory(at: videos, includingPropertiesForKeys: nil)
            where file.pathExtension.lowercased() == "mp4" && UUID(uuidString: file.deletingPathExtension().lastPathComponent) != nil {
                try remove(file, keeping: [], fm: fm)
            }
        }
        if self == .everything {
            try remove(documents.appendingPathComponent("mobilegestalt-backup.plist"), keeping: [], fm: fm)
        }

        if let support = support?.resolvingSymlinksInPath() {
            try remove(support.appendingPathComponent("Samae"),
                       keeping: self == .keepBackups ? ["AppSounds", "LaunchImages"] : [], fm: fm)
            try remove(support.appendingPathComponent("LockScreenThemes"), keeping: [], fm: fm)
            if self == .everything {
                try remove(support.appendingPathComponent("KeypadArtworkOriginals"), keeping: [], fm: fm)
            }
        }
        if let caches = caches?.resolvingSymlinksInPath() {
            for directory in ["AppIcons", "SamaeRuntime", "FontStore"] {
                try remove(caches.appendingPathComponent(directory), keeping: [], fm: fm)
            }
        }
        try remove(temporary.resolvingSymlinksInPath().appendingPathComponent("SamaeExports"), keeping: [], fm: fm)
        if self == .everything {
            SamaePersistentBackups.removePersistentStore()
        }
        // Re-create the empty persistent backup links after a full reset so
        // the next backup is written outside the app container again.
        _ = SamaePersistentBackups.prepare()
    }

    func clearPreferences(_ defaults: UserDefaults) {
        let preserved = ["Samae.prefs.written.v1", "samae.mg.customApplied"]
        if defaults.string(forKey: "Samae.language")?.isEmpty == false {
            defaults.removeObject(forKey: "AppleLanguages")
        }
        for key in defaults.dictionaryRepresentation().keys {
            let normalized = key.lowercased()
            let owned = normalized.hasPrefix("samae.") || normalized.hasPrefix("samae_")
                || key == "samaeIconMisses" || key == "wallpaperRepoURL"
            guard owned, ![Self.requestKey, Self.failureKey, "Samae.migration.facetToSamae"].contains(key),
                  self == .everything || !preserved.contains(key) else { continue }
            defaults.removeObject(forKey: key)
        }
    }

    /// Keeps exact relative paths and never descends into symbolic links.
    private func remove(_ url: URL, keeping paths: [String], fm: FileManager) throws {
        if paths.isEmpty {
            do { try fm.removeItem(at: url) }
            catch let error as CocoaError where error.code == .fileNoSuchFile || error.code == .fileReadNoSuchFile { }
            return
        }
        guard try isRealDirectory(url) else { return }
        for child in try fm.contentsOfDirectory(at: url, includingPropertiesForKeys: [.isSymbolicLinkKey]) {
            let name = child.lastPathComponent
            guard !paths.contains(name) else { continue }
            let prefix = name + "/"
            let descendants = paths.filter { $0.hasPrefix(prefix) }.map { String($0.dropFirst(prefix.count)) }
            try remove(child, keeping: descendants, fm: fm)
        }
    }

    private func isRealDirectory(_ url: URL) throws -> Bool {
        do {
            let values = try url.resourceValues(forKeys: [.isDirectoryKey, .isSymbolicLinkKey])
            return values.isDirectory == true && values.isSymbolicLink != true
        } catch let error as CocoaError where error.code == .fileNoSuchFile || error.code == .fileReadNoSuchFile {
            return false
        }
    }
}
