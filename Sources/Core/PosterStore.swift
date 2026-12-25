// SPDX-License-Identifier: GPL-3.0-only
//
//  PosterStore.swift
//  PosterBoard (.tendies) wallpaper engine.
//
//  Ported from ruter's "mond" PosterBoard helper, but every write to a
//  protected location goes through Samae's Hotd0g access transport instead of
//  a raw FileManager write, so it works through the same carrier/blobswap
//  grant the rest of the app uses. Unzipping relies on ZIPFoundation.
//

import Foundation
import ZIPFoundation
import CryptoKit
import Darwin
import UIKit
import ImageIO

// MARK: - Errors

enum PosterError: LocalizedError {
    case containerNotFound
    case notArchive(URL)
    case invalidArchive(URL, String)
    case noDescriptors(URL)

    var errorDescription: String? {
        switch self {
        case .containerNotFound:
            return L("Could not find the PosterBoard container. Set up access first.")
        case .notArchive(let url):
            return String(format: L("%@ is not a valid .tendies archive."), url.lastPathComponent)
        case .invalidArchive(let url, let reason):
            return String(format: L("%@ is an invalid .tendies archive: %@"), url.lastPathComponent, reason)
        case .noDescriptors(let url):
            return String(format: L("No wallpaper descriptors were found in %@."), url.lastPathComponent)
        }
    }
}

// MARK: - Engine

/// Applies `.tendies` wallpaper packs to the on-device PosterBoard descriptor
/// store. One shared instance; all protected I/O is funneled through Hotd0g.
enum PosterStore {
    struct Report { let written: Int }

    /// One wallpaper descriptor this app installed, tracked in a JSON manifest
    /// in the app's own Documents so the user can delete them individually.
    struct InstalledWallpaper: Identifiable, Codable, Equatable {
        let id: String      // descriptor folder name (a UUID)
        let ext: String     // PosterBoard provider extension bundle id
        var name: String    // friendly label (from the .tendies file name)
        var date: Date
    }

    private static var manifestURL: URL {
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("Samae", isDirectory: true)
                   .appendingPathComponent("poster-installed.json")
    }

    /// The wallpapers recorded as installed, newest first.
    static func installedWallpapers() -> [InstalledWallpaper] {
        guard let data = try? Data(contentsOf: manifestURL),
              let list = try? JSONDecoder().decode([InstalledWallpaper].self, from: data)
        else { return [] }
        return list.sorted { $0.date > $1.date }
    }

    private static func saveManifest(_ list: [InstalledWallpaper]) {
        let dir = manifestURL.deletingLastPathComponent()
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        if let data = try? JSONEncoder().encode(list) { try? data.write(to: manifestURL) }
    }

    private static func recordInstalled(_ entries: [InstalledWallpaper]) {
        guard !entries.isEmpty else { return }
        var list = installedWallpapers()
        for e in entries {
            list.removeAll { $0.id == e.id }   // re-applied pack: keep one entry
            list.append(e)
        }
        saveManifest(list)
    }

    private static let fm = FileManager.default

    // PosterBoard provider extensions.
    static let collectionsExt = "com.apple.WallpaperKit.CollectionsPoster"
    // Modern (iOS 26+) Posters app collections provider. Collections descriptors
    // are installed here too so wallpapers also appear under the new Posters app.
    static let collectionsModernExt = "com.apple.Posters.CollectionsPosterApp"
    static let photosExt = "com.apple.PhotosUIPrivate.PhotosPosterProvider"
    static let mercuryExt = "com.apple.MercuryPoster"
    static let extVersion = "61"

    private static let containerRoots = [
        "/private/var/mobile/Containers/Data/Application",
        "/private/var/mobile/Containers/Data/InternalDaemon",
        "/private/var/mobile/Containers/Data/PluginKitPlugin",
    ]

    private static func extensionsRoot(container: URL) -> URL {
        container
            .appendingPathComponent("Library")
            .appendingPathComponent("Application Support")
            .appendingPathComponent("PRBPosterExtensionDataStore")
            .appendingPathComponent(extVersion)
            .appendingPathComponent("Extensions")
    }

    private static func descriptorsURL(container: URL, ext: String) -> URL {
        extensionsRoot(container: container)
            .appendingPathComponent(ext)
            .appendingPathComponent("descriptors")
    }

    /// Locates the PosterBoard data container. Each root is granted through
    /// Hotd0g first so the subsequent directory reads see it.
    static func findContainer(log: (String) -> Void = { _ in }) throws -> URL {
        for root in containerRoots {
            try? Hotd0g.grant(root)
            let rootURL = URL(fileURLWithPath: root, isDirectory: true)
            guard let children = try? fm.contentsOfDirectory(
                at: rootURL, includingPropertiesForKeys: [.isDirectoryKey], options: []
            ) else { continue }

            for child in children {
                guard (try? child.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
                else { continue }
                let extensions = extensionsRoot(container: child)
                try? Hotd0g.grant(child.path)
                var isDir = ObjCBool(false)
                if fm.fileExists(atPath: extensions.path, isDirectory: &isDir), isDir.boolValue {
                    log("found PosterBoard container: \(child.lastPathComponent)")
                    return child
                }
            }
        }
        throw PosterError.containerNotFound
    }

    /// Applies each `.tendies` pack, returning how many descriptors were written.
    @discardableResult
    static func apply(at urls: [URL], log: (String) -> Void = { _ in }) throws -> Report {
        let container = try findContainer(log: log)
        var written = 0
        var records: [InstalledWallpaper] = []

        for url in urls {
            let packName = url.deletingPathExtension().lastPathComponent
            let unzipDir = try unzip(url, log: log)
            defer { try? fm.removeItem(at: unzipDir) }

            let descriptors = try findDescriptors(in: unzipDir)
            guard !descriptors.isEmpty else { throw PosterError.noDescriptors(url) }

            for (ext, folders) in descriptors {
                for folder in folders where !isJunk(folder) && isDirectory(folder) {
                    // Stable, content-derived folder name so applying the SAME
                    // pack again overwrites its descriptor instead of adding a
                    // duplicate wallpaper. Computed before the id is randomized.
                    let name = ext == mercuryExt ? folder.lastPathComponent : stableName(for: folder)
                    if ext != mercuryExt { randomizeID(in: folder) }
                    if ext == collectionsExt { normalizeCollectionsDescriptor(in: folder) }
                    // Collections wallpapers go to EXACTLY ONE provider: the
                    // active one, identified by a ProviderInfo.plist in its
                    // extension folder. Writing the same UUID to both the legacy
                    // and the modern Posters extension makes PosterBoard trap in
                    // +[PFPosterCollection postersByUUID:] and never open.
                    let target = ext == collectionsExt
                        ? collectionsTarget(container: container, log: log)
                        : ext
                    try writeDescriptor(at: folder, container: container, ext: target, name: name)
                    log("wrote descriptor from \(folder.lastPathComponent) → \(target) [\(name)]")
                    written += 1
                    let used = records.filter { $0.name.hasPrefix(packName) }.count
                    let label = used == 0 ? packName : "\(packName) (\(used + 1))"
                    records.append(InstalledWallpaper(id: name, ext: target, name: label, date: Date()))
                }
            }
        }
        recordInstalled(records)
        return Report(written: written)
    }

    /// Deletes one installed wallpaper: its descriptor folder and its manifest
    /// entry. Removing a folder PosterBoard no longer lists is harmless.
    static func remove(_ item: InstalledWallpaper, log: (String) -> Void = { _ in }) throws {
        let container = try findContainer(log: log)
        let dir = descriptorsURL(container: container, ext: item.ext).appendingPathComponent(item.id)
        try? Hotd0g.grant(dir.path)
        if fm.fileExists(atPath: dir.path) { try removeTree(at: dir) }
        var list = installedWallpapers()
        list.removeAll { $0.id == item.id }
        saveManifest(list)
        log("removed wallpaper \(item.name) [\(item.id)]")
    }

    /// Installs a descriptor folder that was built locally (e.g. a generated
    /// video wallpaper) into PosterBoard, reusing the same dedupe, id
    /// randomization, write path and manifest tracking as pack imports.
    /// Returns the installed descriptor id (UUID folder name).
    @discardableResult
    static func installLocalDescriptor(at folder: URL, ext: String, label: String,
                                       log: (String) -> Void = { _ in }) throws -> String {
        let container = try findContainer(log: log)
        // Collections wallpapers must target the single active provider (the one
        // with ProviderInfo.plist); writing both crashes PosterBoard.
        let target = ext == collectionsExt
            ? collectionsTarget(container: container, log: log)
            : ext
        let name = stableName(for: folder)
        randomizeID(in: folder)
        try writeDescriptor(at: folder, container: container, ext: target, name: name)
        recordInstalled([InstalledWallpaper(id: name, ext: target, name: label, date: Date())])
        log("installed local descriptor \(label) → \(target) [\(name)]")
        return name
    }

    /// Clears every installed descriptor. Each removal is granted by Hotd0g.
    static func reset(log: (String) -> Void = { _ in }) throws {
        let container = try findContainer(log: log)
        let root = extensionsRoot(container: container)
        try? Hotd0g.grant(root.path)
        guard fm.fileExists(atPath: root.path) else { return }

        for ext in (try? fm.contentsOfDirectory(atPath: root.path)) ?? [] {
            let desc = root.appendingPathComponent(ext).appendingPathComponent("descriptors")
            try? Hotd0g.grant(desc.path)
            guard fm.fileExists(atPath: desc.path) else { continue }
            for item in (try? fm.contentsOfDirectory(atPath: desc.path)) ?? [] {
                try? removeTree(at: desc.appendingPathComponent(item))
                log("removed descriptor \(item)")
            }
        }
        clearRenderStaging(container: container, log: log)
        saveManifest([])
    }

    /// Empties PosterBoard's render-staging folders. When a descriptor can't be
    /// rendered, PosterBoard retries and leaves thousands of stub dirs under
    /// com.apple.PosterKit/temp; that backlog keeps it looping and can stop it
    /// opening even after the bad descriptor is gone. Safe to wipe — it is
    /// transient staging that PosterBoard rebuilds on demand.
    private static func clearRenderStaging(container: URL, log: (String) -> Void = { _ in }) {
        let support = container
            .appendingPathComponent("Library")
            .appendingPathComponent("Application Support")
            .appendingPathComponent("com.apple.PosterKit")
        for sub in ["temp", "trash"] {
            let dir = support.appendingPathComponent(sub)
            try? Hotd0g.grant(dir.path)
            guard fm.fileExists(atPath: dir.path) else { continue }
            let items = (try? fm.contentsOfDirectory(atPath: dir.path)) ?? []
            for item in items { try? removeTree(at: dir.appendingPathComponent(item)) }
            if !items.isEmpty { log("cleared \(items.count) item(s) from com.apple.PosterKit/\(sub)") }
        }
    }

    // MARK: - Installed scan (whole PosterBoard, Samae-compatible)
    //
    // Reads every poster the live PosterBoard container holds — not just
    // Samae's manifest. isSamaeOrigin is true when Samae installed it: a
    // .samae_origin marker inside the bundle, or a matching manifest id.

    struct SystemPoster: Identifiable, Equatable {
        let id: String
        let uuid: String
        let title: String
        let providerID: String
        let section: String
        let symbol: String
        let numericTag: String?
        let bundlePath: String
        let slot: String
        let isSamaeOrigin: Bool
        let date: Date
        let previewJPEG: Data?
    }

    static let originMarkerFilename = ".samae_origin"

    private static func providerSection(_ provider: String) -> String {
        let map: [(String, String)] = [
            ("CollectionsPoster", "Collections"), ("CollectionsPosterApp", "Collections"),
            ("PhotosPosterProvider", "Photos"), ("PhotosAmbientPosterProvider", "Photos (Ambient)"),
            ("MercuryPoster", "Astronomy"), ("KaleidoscopePoster", "Kaleidoscope"),
            ("WeatherPoster", "Weather"), ("EmojiPoster", "Emoji"), ("GradientPoster", "Gradient"),
            ("ColorPoster", "Color"), ("PridePoster", "Pride"), ("Unity", "Unity"),
            ("ClockPoster", "Clock"), ("ImagePlaygroundPoster", "Image Playground"),
        ]
        for (token, title) in map where provider.localizedCaseInsensitiveContains(token) { return title }
        let cleaned = provider
            .replacingOccurrences(of: "com.apple.Posters.", with: "")
            .replacingOccurrences(of: "com.apple.WallpaperKit.", with: "")
            .replacingOccurrences(of: "com.apple.", with: "")
        return cleaned.components(separatedBy: ".").last ?? provider
    }

    private static func providerSymbol(_ provider: String) -> String {
        let map: [(String, String)] = [
            ("CollectionsPoster", "rectangle.stack.fill"), ("PhotosPoster", "photo.stack.fill"),
            ("MercuryPoster", "moon.stars.fill"), ("KaleidoscopePoster", "sparkles.rectangle.stack"),
            ("WeatherPoster", "cloud.sun.fill"), ("EmojiPoster", "face.smiling.fill"),
            ("GradientPoster", "paintpalette.fill"), ("ColorPoster", "circle.hexagongrid.fill"),
            ("PridePoster", "rainbow"), ("ClockPoster", "clock.fill"),
        ]
        for (token, sym) in map where provider.localizedCaseInsensitiveContains(token) { return sym }
        return "photo.artframe"
    }

    /// Scan every provider's descriptors/configurations for installed posters.
    static func scanInstalled(log: (String) -> Void = { _ in }) -> [SystemPoster] {
        guard let container = try? findContainer(log: log) else { return [] }
        let root = extensionsRoot(container: container)
        try? Hotd0g.grant(root.path)
        guard let providers = try? fm.contentsOfDirectory(
            at: root, includingPropertiesForKeys: [.isDirectoryKey], options: [.skipsHiddenFiles]
        ) else { return [] }
        let trackedIDs = Set(installedWallpapers().map { $0.id.uppercased() })
        var out: [SystemPoster] = []
        for provider in providers {
            guard (try? provider.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true else { continue }
            let providerID = provider.lastPathComponent
            for slot in ["descriptors", "configurations"] {
                let slotDir = provider.appendingPathComponent(slot, isDirectory: true)
                guard fm.fileExists(atPath: slotDir.path) else { continue }
                try? Hotd0g.grant(slotDir.path)
                guard let bundles = try? fm.contentsOfDirectory(
                    at: slotDir, includingPropertiesForKeys: [.isDirectoryKey, .contentModificationDateKey],
                    options: [.skipsHiddenFiles]
                ) else { continue }
                for bundle in bundles {
                    let vals = try? bundle.resourceValues(forKeys: [.isDirectoryKey, .contentModificationDateKey])
                    guard vals?.isDirectory == true else { continue }
                    let uuid = bundle.lastPathComponent
                    guard !uuid.isEmpty, uuid != "__MACOSX" else { continue }
                    let marker = fm.fileExists(atPath: bundle.appendingPathComponent(originMarkerFilename).path)
                    let isSamae = marker || trackedIDs.contains(uuid.uppercased())
                    let date = vals?.contentModificationDate ?? .distantPast
                    out.append(SystemPoster(
                        id: "\(slot)::\(providerID)::\(uuid)",
                        uuid: uuid,
                        title: readPosterTitle(in: bundle) ?? providerSection(providerID),
                        providerID: providerID,
                        section: providerSection(providerID),
                        symbol: providerSymbol(providerID),
                        numericTag: readNumericTag(in: bundle),
                        bundlePath: bundle.path,
                        slot: slot,
                        isSamaeOrigin: isSamae,
                        date: date,
                        previewJPEG: posterThumbnail(in: bundle)
                    ))
                }
            }
        }
        out.sort { a, b in a.isSamaeOrigin != b.isSamaeOrigin ? a.isSamaeOrigin : a.date > b.date }
        return out
    }

    /// Delete installed posters' descriptor folders from the container.
    @discardableResult
    static func removeInstalled(_ posters: [SystemPoster], log: (String) -> Void = { _ in }) -> Int {
        var removed = 0
        var uuids = Set<String>()
        // Safety: never delete a wallpaper Samae did not install (system or
        // user-made posters are protected — removing them can break the Lock
        // Screen). Callers also gate this in the UI; this is the hard backstop.
        for p in posters where p.isSamaeOrigin {
            let url = URL(fileURLWithPath: p.bundlePath, isDirectory: true)
            try? Hotd0g.grant(url.deletingLastPathComponent().path)
            try? Hotd0g.grant(p.bundlePath)
            guard fm.fileExists(atPath: p.bundlePath) else { continue }
            do { try removeTree(at: url); removed += 1; uuids.insert(p.uuid) }
            catch { log("remove failed \(p.uuid): \(error.localizedDescription)") }
        }
        if !uuids.isEmpty {
            let kept = installedWallpapers().filter { !uuids.contains($0.id) }
            saveManifest(kept)
        }
        return removed
    }

    private static func readNumericTag(in bundle: URL) -> String? {
        let idFile = bundle.appendingPathComponent("com.apple.posterkit.provider.descriptor.identifier")
        if let raw = try? String(contentsOf: idFile, encoding: .utf8) {
            let t = raw.trimmingCharacters(in: .whitespacesAndNewlines)
            if !t.isEmpty, t.count <= 24 { return t }
        }
        return nil
    }

    private static func readPosterTitle(in bundle: URL) -> String? {
        guard let en = fm.enumerator(at: bundle, includingPropertiesForKeys: [.isRegularFileKey], options: []) else { return nil }
        for case let f as URL in en where f.lastPathComponent == "Wallpaper.plist" {
            if let data = fm.contents(atPath: f.path),
               let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) as? [String: Any] {
                for key in ["displayName", "localizedTitle", "title", "name", "family"] {
                    if let v = (dict[key] as? String)?.trimmingCharacters(in: .whitespacesAndNewlines), !v.isEmpty { return v }
                }
            }
        }
        return nil
    }

    private static func posterThumbnail(in bundle: URL) -> Data? {
        let allowed: Set<String> = ["png", "jpg", "jpeg", "heic", "heif", "webp"]
        guard let en = fm.enumerator(at: bundle, includingPropertiesForKeys: [.isRegularFileKey, .fileSizeKey], options: []) else { return nil }
        var bestScore = Int.min, bestSize = -1
        var bestURL: URL?
        for case let f as URL in en {
            guard allowed.contains(f.pathExtension.lowercased()),
                  let v = try? f.resourceValues(forKeys: [.isRegularFileKey, .fileSizeKey]), v.isRegularFile == true else { continue }
            let size = v.fileSize ?? 0
            guard size >= 4096 else { continue }
            let p = f.path.lowercased()
            var score = 10
            if p.contains("background") || p.contains("lock") { score += 40 }
            if p.contains("hero") || p.contains("poster") || p.contains("frame_0") { score += 25 }
            if p.contains("floating") || p.contains("emitter") || p.contains("particle") { score -= 30 }
            if p.contains("thumbnail") { score += 15 }
            if score > bestScore || (score == bestScore && size > bestSize) {
                bestScore = score; bestSize = size; bestURL = f
            }
        }
        guard let src = bestURL,
              let source = CGImageSourceCreateWithURL(src as CFURL, [kCGImageSourceShouldCache: false] as CFDictionary) else { return nil }
        let opts: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: false,
            kCGImageSourceThumbnailMaxPixelSize: 520,
        ]
        guard let cg = CGImageSourceCreateThumbnailAtIndex(source, 0, opts as CFDictionary) else { return nil }
        return UIImage(cgImage: cg).jpegData(compressionQuality: 0.78)
    }

    // MARK: - Archive handling (app-sandbox temp dir — no Hotd0g needed)

    private static func unzip(_ url: URL, log: (String) -> Void) throws -> URL {
        guard let data = try? Data(contentsOf: url), data.count >= 4,
              data[0] == 0x50, data[1] == 0x4B else {
            throw PosterError.notArchive(url)
        }
        let dest = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: dest, withIntermediateDirectories: true)
        do { try fm.unzipItem(at: url, to: dest) }
        catch { throw PosterError.invalidArchive(url, String(describing: error)) }
        let removed = purgeJunk(in: dest)
        log("unpacked \(url.lastPathComponent) (\(data.count) bytes)"
            + (removed > 0 ? ", removed \(removed) junk file(s)" : ""))
        return dest
    }

    /// Files that archivers on macOS/Windows add and that are never part of a
    /// wallpaper: Finder metadata, AppleDouble resource forks, thumbnails.
    static func isJunk(_ url: URL) -> Bool {
        let name = url.lastPathComponent
        switch name.lowercased() {
        case ".ds_store", "__macosx", ".localized", "thumbs.db", "desktop.ini",
             ".spotlight-v100", ".trashes", ".fseventsd", ".apdisk":
            return true
        default:
            return name.hasPrefix("._")
        }
    }

    private static func isDirectory(_ url: URL) -> Bool {
        (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
    }

    /// Deletes junk from the unpacked archive (app sandbox temp dir, so a plain
    /// FileManager removal is fine). Returns how many items were removed.
    @discardableResult
    private static func purgeJunk(in root: URL) -> Int {
        var junk: [URL] = []
        if let walker = fm.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey], options: []) {
            for case let item as URL in walker where isJunk(item) {
                junk.append(item)
                if isDirectory(item) { walker.skipDescendants() }
            }
        }
        var removed = 0
        for item in junk where (try? fm.removeItem(at: item)) != nil { removed += 1 }
        return removed
    }

    /// Some packs wrap everything in one extra folder (e.g. "iPhone 18 Pro/Container/…").
    /// Step into such single-folder wrappers until something recognizable appears.
    private static func unwrap(_ root: URL) -> URL {
        var current = root
        for _ in 0..<4 {
            let items = ((try? fm.contentsOfDirectory(at: current, includingPropertiesForKeys: [.isDirectoryKey], options: [])) ?? [])
                .filter { !isJunk($0) }
            guard items.count == 1, let only = items.first, isDirectory(only) else { break }
            let name = only.lastPathComponent.lowercased()
            if name == "container" || isDescriptorContainer(only) { break }
            current = only
        }
        return current
    }

    private static func findDescriptors(in unpacked: URL) throws -> [String: [URL]] {
        var result: [String: [URL]] = [:]
        let root = unwrap(unpacked)
        let top = try fm.contentsOfDirectory(at: root, includingPropertiesForKeys: [.isDirectoryKey], options: [])
            .filter { !isJunk($0) }

        // Packs that ship a full "container" tree.
        if let container = top.first(where: { $0.lastPathComponent.lowercased() == "container" }) {
            let extDir = extensionsRoot(container: container)
            if fm.fileExists(atPath: extDir.path) {
                for ext in (try? fm.contentsOfDirectory(at: extDir, includingPropertiesForKeys: [.isDirectoryKey], options: [])) ?? []
                where !isJunk(ext) && isDirectory(ext) {
                    let d = ext.appendingPathComponent("descriptors")
                    if fm.fileExists(atPath: d.path) {
                        result[ext.lastPathComponent, default: []].append(contentsOf: descriptorFolders(in: d))
                    }
                }
                return result
            }
        }

        // Packs that ship bare descriptor folders by well-known name.
        for dir in top {
            switch dir.lastPathComponent.lowercased() {
            case "video-descriptor", "video-descriptors":
                result[photosExt, default: []].append(contentsOf: descriptorFolders(in: dir))
            case "mercury", "mercury-descriptor", "mercury-descriptors":
                result[mercuryExt, default: []].append(contentsOf: descriptorFolders(in: dir))
            case "descriptor", "descriptors", "ordered-descriptor", "ordered-descriptors":
                result[collectionsExt, default: []].append(contentsOf: descriptorFolders(in: dir))
            default:
                continue
            }
        }
        if !result.isEmpty { return result }

        // Fallback: walk the tree looking for descriptor markers.
        if let enumerator = fm.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey],
                                          options: [.skipsHiddenFiles, .skipsPackageDescendants]) {
            for case let dir as URL in enumerator {
                guard !isJunk(dir),
                      (try? dir.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true else { continue }
                if isDescriptorContainer(dir) {
                    result[posterExtension(for: dir), default: []].append(contentsOf: descriptorFolders(in: dir))
                    enumerator.skipDescendants()
                } else if isDescriptor(dir) {
                    result[posterExtension(for: dir), default: []].append(dir)
                }
            }
        }
        return result
    }

    private static func descriptorFolders(in dir: URL) -> [URL] {
        ((try? fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: [.isDirectoryKey], options: [])) ?? [])
            .filter { !isJunk($0) && isDirectory($0) }
    }

    private static func isDescriptorContainer(_ dir: URL) -> Bool {
        switch dir.lastPathComponent.lowercased() {
        case "descriptor", "descriptors", "ordered-descriptor", "ordered-descriptors",
             "video-descriptor", "video-descriptors",
             "mercury", "mercury-descriptor", "mercury-descriptors":
            return true
        default:
            return false
        }
    }

    private static func isDescriptor(_ dir: URL) -> Bool {
        ((try? fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil, options: [])) ?? [])
            .contains { $0.lastPathComponent == "com.apple.posterkit.provider.descriptor.identifier" }
    }

    private static func posterExtension(for dir: URL) -> String {
        // ".../Extensions/<provider id>/descriptors" — trust the real provider id.
        let parent = dir.deletingLastPathComponent().lastPathComponent
        if dir.lastPathComponent.lowercased() == "descriptors", parent.hasPrefix("com.apple.") {
            return parent
        }
        let name = dir.lastPathComponent.lowercased()
        if name.hasPrefix("video") { return photosExt }
        if name.hasPrefix("mercury") { return mercuryExt }
        return collectionsExt
    }

    // MARK: - Writing (protected location — all through Hotd0g)

    /// Copies one descriptor folder into the container, writing every file via
    /// Hotd0g.writeCreating so the protected store accepts it.
    private static let providerInfoName = "ProviderInfo.plist"

    private static func hasProviderInfo(_ extDir: URL) -> Bool {
        fm.fileExists(atPath: extDir.appendingPathComponent(providerInfoName).path)
    }

    /// Collections wallpapers must target exactly ONE provider extension — the
    /// active one, whose extension folder carries ProviderInfo.plist. Writing
    /// the same descriptor UUID to both the legacy WallpaperKit provider and the
    /// modern Posters app provider makes PosterBoard trap in
    /// +[PFPosterCollection postersByUUID:] while it loads its data store, so the
    /// wallpaper picker never opens. Prefer the legacy provider when it has
    /// ProviderInfo.plist; otherwise use the modern provider, ensuring it has one.
    private static func collectionsTarget(container: URL, log: (String) -> Void) -> String {
        let root = extensionsRoot(container: container)
        let legacyDir = root.appendingPathComponent(collectionsExt)
        try? Hotd0g.grant(legacyDir.path)
        if hasProviderInfo(legacyDir) {
            log("collections provider: \(collectionsExt) (has ProviderInfo.plist)")
            return collectionsExt
        }
        let modernDir = root.appendingPathComponent(collectionsModernExt)
        try? Hotd0g.grant(modernDir.path)
        if !hasProviderInfo(modernDir) {
            ensureProviderInfo(at: modernDir, copyingFrom: legacyDir, log: log)
        }
        log("collections provider: \(collectionsModernExt)")
        return collectionsModernExt
    }

    /// Makes sure `extDir` has a ProviderInfo.plist: copies the legacy provider's
    /// when present, otherwise writes a minimal valid keyed archive PosterBoard
    /// repopulates on its next refresh.
    private static func ensureProviderInfo(at extDir: URL, copyingFrom legacyDir: URL, log: (String) -> Void) {
        let dest = extDir.appendingPathComponent(providerInfoName)
        let legacy = legacyDir.appendingPathComponent(providerInfoName)
        if let data = (try? Hotd0g.readOptional(legacy.path)) ?? nil, !data.isEmpty {
            try? Hotd0g.writeCreating(dest.path, data)
            log("copied ProviderInfo.plist into \(extDir.lastPathComponent)")
            return
        }
        if let data = try? NSKeyedArchiver.archivedData(withRootObject: [String: String](), requiringSecureCoding: false) {
            try? Hotd0g.writeCreating(dest.path, data)
            log("created ProviderInfo.plist in \(extDir.lastPathComponent)")
        }
    }

    /// The descriptor schema version the active Collections provider uses on
    /// THIS device — the `versions/<N>` folder PosterBoard reads. Detected from
    /// the existing (stock) descriptors so a generated wallpaper matches the
    /// device instead of a hard-coded number. Falls back to 2 (iOS 26+).
    static func activeCollectionsVersion(log: (String) -> Void = { _ in }) -> Int {
        guard let container = try? findContainer(log: log) else { return 2 }
        let target = collectionsTarget(container: container, log: log)
        let dir = descriptorsURL(container: container, ext: target)
        try? Hotd0g.grant(dir.path)
        var best = 0
        for d in (try? fm.contentsOfDirectory(atPath: dir.path)) ?? [] {
            let vdir = dir.appendingPathComponent(d).appendingPathComponent("versions")
            try? Hotd0g.grant(vdir.path)
            for v in (try? fm.contentsOfDirectory(atPath: vdir.path)) ?? [] {
                if let n = Int(v) { best = max(best, n) }
            }
        }
        if best > 0 { log("active Collections descriptor version: \(best)") }
        return best > 0 ? best : 2
    }

    private static func writeDescriptor(at src: URL, container: URL, ext: String, name: String) throws {
        let destDir = descriptorsURL(container: container, ext: ext)
        let dest = destDir.appendingPathComponent(name)

        // Replace any existing descriptor of the same name (the dedupe step).
        try? Hotd0g.grant(dest.path)
        if fm.fileExists(atPath: dest.path) { try removeTree(at: dest) }
        try? Data("samae".utf8).write(to: src.appendingPathComponent(originMarkerFilename))
        try copyTree(from: src, to: dest)
    }

    /// A stable id for a descriptor folder, hashed from its file tree so the
    /// same wallpaper pack always maps to the same installed folder name.
    private static func stableName(for folder: URL) -> String {
        var hasher = SHA256()
        let base = folder.path
        var files: [(rel: String, url: URL)] = []
        if let en = fm.enumerator(at: folder, includingPropertiesForKeys: [.isRegularFileKey],
                                  options: [.skipsHiddenFiles, .skipsPackageDescendants]) {
            for case let f as URL in en where (try? f.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile) == true {
                let rel = f.path.hasPrefix(base) ? String(f.path.dropFirst(base.count)) : f.lastPathComponent
                files.append((rel, f))
            }
        }
        for entry in files.sorted(by: { $0.rel < $1.rel }) {
            hasher.update(data: Data(entry.rel.utf8))
            if let data = try? Data(contentsOf: entry.url) { hasher.update(data: data) }
        }
        // PosterBoard keys each descriptor by its folder name, which must be a
        // UUID string. Format the first 16 hash bytes as an uppercase UUID so
        // the name is both a valid UUID *and* stable per pack content (dedupe).
        let bytes = Array(hasher.finalize().prefix(16))
        let h = bytes.map { String(format: "%02X", $0) }.joined()
        func seg(_ a: Int, _ b: Int) -> Substring {
            h[h.index(h.startIndex, offsetBy: a)..<h.index(h.startIndex, offsetBy: b)]
        }
        return "\(seg(0, 8))-\(seg(8, 12))-\(seg(12, 16))-\(seg(16, 20))-\(seg(20, 32))"
    }

    /// Recursively writes a directory tree into a protected location.
    private static func copyTree(from src: URL, to dest: URL) throws {
        try ensureDirectory(dest)
        let items = try fm.contentsOfDirectory(at: src, includingPropertiesForKeys: [.isDirectoryKey], options: [])
        for item in items where !isJunk(item) {
            let target = dest.appendingPathComponent(item.lastPathComponent)
            if isDirectory(item) {
                try copyTree(from: item, to: target)
            } else {
                let data = try Data(contentsOf: item)
                try Hotd0g.writeCreating(target.path, data)
            }
        }
    }

    private static func removeTree(at url: URL) throws {
        try? Hotd0g.grant(url.path)
        let path = url.path
        var isDir: ObjCBool = false
        guard fm.fileExists(atPath: path, isDirectory: &isDir) else { return }
        if isDir.boolValue {
            for child in (try? fm.contentsOfDirectory(at: url, includingPropertiesForKeys: nil, options: [])) ?? [] {
                try removeTree(at: child)
            }
            // A directory needs rmdir once empty; Hotd0g.remove/FileManager
            // can't drop it. Fall back to Hotd0g only if the syscall is denied.
            if rmdir(path) != 0 { try? Hotd0g.remove(path) }
        } else {
            if unlink(path) != 0 { try? Hotd0g.remove(path) }
        }
    }

    /// Creates a directory inside a protected location by granting its parent.
    private static func ensureDirectory(_ url: URL) throws {
        if fm.fileExists(atPath: url.path) { return }
        try? Hotd0g.grant(url.deletingLastPathComponent().path)
        try? Hotd0g.grant(url.path)
        try fm.createDirectory(at: url, withIntermediateDirectories: true)
    }

    /// Re-randomizes the descriptor identifier so re-imports don't collide.
    private static func randomizeID(in url: URL) {
        // Packs that ship suggestion metadata cross-reference ONE numeric
        // identifier across suggestionMetadata ⇄ descriptor.identifier ⇄
        // Wallpaper.plist. Two community packs built from the same source carry
        // the SAME identifier (e.g. both "7400"); installed together they
        // collide in PosterBoard — PosterBoard keys a wallpaper by that
        // identifier, so only one renders, the other is shadowed, and their
        // shared gallery snapshot shows black until tapped. We used to skip
        // renumbering these (to avoid desyncing the suggestion lookup the
        // modern Posters app loops on) — but that skip is exactly what leaves
        // the identifier duplicated. A custom wallpaper does not need Apple's
        // suggested-gallery entry, so drop it; the renumber below then makes
        // every import a unique identity with its own snapshot.
        let suggestionMeta = url.appendingPathComponent(
            "com.apple.posterkit.provider.identifierURL.suggestionMetadata.plist")
        if fm.fileExists(atPath: suggestionMeta.path) {
            try? fm.removeItem(at: suggestionMeta)
        }

        let id = Int.random(in: 9999...99999)
        guard let enumerator = fm.enumerator(at: url, includingPropertiesForKeys: [.isRegularFileKey],
                                             options: [.skipsHiddenFiles, .skipsPackageDescendants]) else { return }
        for case let file as URL in enumerator {
            let fileName = file.lastPathComponent
            if fileName == "com.apple.posterkit.provider.descriptor.identifier" {
                // Only numeric identifiers may be randomized. Mercury, Unity and
                // Kaleidoscope use symbolic string ids (e.g. "v6x.colorA") that
                // must stay intact or the extension can't resolve the descriptor.
                if let content = try? String(contentsOf: file, encoding: .utf8),
                   Int(content.trimmingCharacters(in: .whitespacesAndNewlines)) != nil {
                    try? String(id).data(using: .utf8)?.write(to: file)
                }
            } else if fileName == "com.apple.posterkit.provider.contents.userInfo" {
                // Only update when the key already exists, so we never graft an
                // identifier onto a descriptor that didn't reference one.
                setPlistValue(key: "wallpaperRepresentingIdentifier", value: id, at: file, onlyIfPresent: true)
            } else if fileName.hasSuffix("Wallpaper.plist") {
                // Match prefixed names too (e.g. "<id>.Wallpaper.plist"), not
                // just the bare "Wallpaper.plist", so the identifier stays in
                // sync with descriptor.identifier.
                setPlistValue(key: "identifier", value: id, at: file)
            }
        }
    }

    /// Prepares a CollectionsPoster descriptor so PosterBoard renders it
    /// natively on this device — the difference between a flat wallpaper and one
    /// that keeps its floating / depth layer in front of the clock.
    ///
    /// Tendies often ship a pre-baked gallery/runtime snapshot (`.atx`) from the
    /// device they were captured on (e.g. an iPad frame inside an iPhone
    /// descriptor). PosterBoard will display that stale flat snapshot instead of
    /// compositing the live LayeredAnimation, so the floating/depth layer is
    /// lost. Deleting the snapshots forces a fresh native render. We also drop
    /// hardware `productTypes` locks and heal a wildcard `logicalScreenClass`,
    /// which would otherwise make the poster fall back to a non-layered render.
    private static func normalizeCollectionsDescriptor(in root: URL) {
        guard let en = fm.enumerator(at: root, includingPropertiesForKeys: [.isRegularFileKey],
                                     options: [.skipsHiddenFiles]) else { return }
        var snapshots: [URL] = []
        var wallpaperPlists: [URL] = []
        for case let f as URL in en {
            if f.pathExtension.lowercased() == "atx" {
                snapshots.append(f)
            } else {
                let name = f.lastPathComponent
                if name == "Wallpaper.plist" || name.hasSuffix(".Wallpaper.plist") {
                    wallpaperPlists.append(f)
                }
            }
        }
        for f in snapshots { try? fm.removeItem(at: f) }
        for f in wallpaperPlists {
            var fmt = PropertyListSerialization.PropertyListFormat.binary
            guard let data = fm.contents(atPath: f.path),
                  var plist = (try? PropertyListSerialization.propertyList(
                        from: data, options: [], format: &fmt)) as? [String: Any]
            else { continue }
            var changed = false
            if plist["productTypes"] != nil { plist.removeValue(forKey: "productTypes"); changed = true }
            if (plist["logicalScreenClass"] as? String) == "any" {
                let isMotion = (plist["wantsDeviceMotion"] as? Bool) == true
                let isMarble = (plist["family"] as? String) == "Marble"
                if !isMotion && !isMarble {
                    let parent = f.deletingLastPathComponent().lastPathComponent
                    plist["logicalScreenClass"] = parent.localizedCaseInsensitiveContains("~ipad")
                        ? "810w-1080h@2x~ipad" : "390w-844h@3x~iphone"
                    changed = true
                }
            }
            if changed, let out = try? PropertyListSerialization.data(
                fromPropertyList: plist, format: fmt, options: 0) {
                try? out.write(to: f)
            }
        }
        applyClockDepthWhitelist(in: root)
    }

    // MARK: - Clock-Depth Whitelist (Samae-compatible)
    //
    // PosterBoard only turns on Lock Screen Clock depth occlusion (the subject
    // floating in front of the clock) for wallpapers whose floating .ca bundle
    // and .wallpaper directory names carry a recognized token from Apple's WWDC
    // 2022 "Clownfish" depth demo. Renaming the floating bundles to include that
    // token is what makes depth render instead of a flat snapshot — this mirrors
    // how Samae installs depth wallpapers. Runs on the writable staging copy.

    private static func insertClownfishToken(into bundleName: String) -> String {
        if bundleName.localizedStandardContains("Clownfish") { return bundleName }
        if let dash = bundleName.firstIndex(of: "-") {
            var c = bundleName; c.insert(contentsOf: "_Clownfish", at: dash); return c
        }
        if let dot = bundleName.lastIndex(of: ".") {
            var c = bundleName; c.insert(contentsOf: "_Clownfish", at: dot); return c
        }
        return "\(bundleName)_Clownfish"
    }

    private static func caBundleHasFloatingCutout(at caURL: URL) -> Bool {
        let camlURL = caURL.appendingPathComponent("main.caml")
        if let xml = try? String(contentsOf: camlURL, encoding: .utf8) {
            if xml.contains("id=\"float_lock\"")
                || xml.contains("id=\"float_unlock\"")
                || xml.contains("cutout_")
                || xml.range(of: "<view\\s+type=\"string\"\\s+value=\"Floating\"\\s*/>",
                             options: [.regularExpression, .caseInsensitive]) != nil {
                return true
            }
            if let regex = try? NSRegularExpression(pattern: "<CA[A-Za-z]*Layer\\b"),
               regex.numberOfMatches(in: xml, range: NSRange(location: 0, length: (xml as NSString).length)) > 2,
               caURL.lastPathComponent.lowercased().contains("floating") {
                return true
            }
        }
        let assetsDir = caURL.appendingPathComponent("assets", isDirectory: true)
        if let files = try? fm.contentsOfDirectory(atPath: assetsDir.path),
           files.contains(where: { $0.localizedCaseInsensitiveContains("cutout") }) {
            return true
        }
        return false
    }

    private static func updatePlistDict(at url: URL, mutate: (inout [String: Any]) -> Void) {
        var fmt = PropertyListSerialization.PropertyListFormat.binary
        guard let data = fm.contents(atPath: url.path),
              var dict = (try? PropertyListSerialization.propertyList(
                    from: data, options: [], format: &fmt)) as? [String: Any]
        else { return }
        mutate(&dict)
        if let out = try? PropertyListSerialization.data(fromPropertyList: dict, format: fmt, options: 0) {
            try? out.write(to: url)
        }
    }

    /// Every contents dir (a parent of one or more *.wallpaper bundles) in the
    /// descriptor tree gets its floating bundles whitelisted for clock-depth.
    private static func applyClockDepthWhitelist(in root: URL) {
        guard let en = fm.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey],
                                     options: [.skipsHiddenFiles]) else { return }
        var contentsDirs = Set<URL>()
        for case let d as URL in en where d.pathExtension.lowercased() == "wallpaper" {
            if (try? d.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true {
                contentsDirs.insert(d.deletingLastPathComponent())
            }
        }
        for dir in contentsDirs { migrateClockDepthBundleNames(in: dir) }
    }

    private static func migrateClockDepthBundleNames(in contentsDir: URL) {
        guard let children = try? fm.contentsOfDirectory(
            at: contentsDir, includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]) else { return }
        let wpDirs = children.filter { url in
            url.pathExtension.lowercased() == "wallpaper"
                && (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
        }
        for wpDir in wpDirs {
            var hasParameterizedFloating = false
            let plistURL = wpDir.appendingPathComponent("Wallpaper.plist")
            if fm.fileExists(atPath: plistURL.path) {
                updatePlistDict(at: plistURL) { dict in
                    guard var assets = dict["assets"] as? [String: Any],
                          var lockAndHome = assets["lockAndHome"] as? [String: Any] else { return }
                    var mutated = false
                    for key in ["default", "dark"] {
                        guard var entry = lockAndHome[key] as? [String: Any] else { continue }
                        let type = (entry["type"] as? String) ?? ""
                        if type == "ParameterizedCA" || entry["assetFileName"] != nil {
                            if let assetName = entry["assetFileName"] as? String {
                                let caURL = wpDir.appendingPathComponent(assetName, isDirectory: true)
                                if caBundleHasFloatingCutout(at: caURL) { hasParameterizedFloating = true }
                            }
                            continue
                        }
                        if key == "default",
                           let bgFile = entry["backgroundAnimationFileName"] as? String,
                           bgFile.hasPrefix("7400.") {
                            if (entry["identifier"] as? Int) != 7400 { entry["identifier"] = 7400; mutated = true }
                        } else if key == "dark",
                                  let darkBG = entry["backgroundAnimationFileName"] as? String,
                                  darkBG.hasPrefix("7401.") {
                            if (entry["identifier"] as? Int) != 7401 { entry["identifier"] = 7401; mutated = true }
                        }
                        let rawFloating = (entry["floatingAnimationFileNameKey"] as? String)
                            ?? (entry["floatingAnimationFileName"] as? String)
                        if let flName = rawFloating, !flName.localizedStandardContains("Clownfish") {
                            let oldFLURL = wpDir.appendingPathComponent(flName, isDirectory: true)
                            let isLegacySamaeName = flName.hasPrefix("7400.WWDC_2022_Floating")
                                || flName.hasPrefix("7401.WWDC_2022_Dark_Floating")
                            if fm.fileExists(atPath: oldFLURL.path),
                               isLegacySamaeName || caBundleHasFloatingCutout(at: oldFLURL) {
                                let newFlName: String
                                if flName.hasPrefix("7400.WWDC_2022_Floating") {
                                    newFlName = flName.replacingOccurrences(of: "7400.WWDC_2022_Floating", with: "7400.WWDC_2022_Clownfish_Floating")
                                } else if flName.hasPrefix("7401.WWDC_2022_Dark_Floating") {
                                    newFlName = flName.replacingOccurrences(of: "7401.WWDC_2022_Dark_Floating", with: "7401.WWDC_2022_Dark_Clownfish_Floating")
                                } else {
                                    newFlName = insertClownfishToken(into: flName)
                                }
                                let newFLURL = wpDir.appendingPathComponent(newFlName, isDirectory: true)
                                if newFLURL.path != oldFLURL.path {
                                    if fm.fileExists(atPath: newFLURL.path) { try? fm.removeItem(at: newFLURL) }
                                    try? fm.moveItem(at: oldFLURL, to: newFLURL)
                                }
                                entry["floatingAnimationFileNameKey"] = newFlName
                                if entry["floatingAnimationFileName"] != nil { entry["floatingAnimationFileName"] = newFlName }
                                mutated = true
                            }
                        }
                        lockAndHome[key] = entry
                    }
                    if mutated {
                        assets["lockAndHome"] = lockAndHome
                        dict["assets"] = assets
                    }
                }
            }
            let wpName = wpDir.lastPathComponent
            let newWPName: String?
            if wpName == "7920.Samae_3D-390w-844h@3x~iphone.wallpaper" {
                newWPName = "7920.Samae_Clownfish_3D-390w-844h@3x~iphone.wallpaper"
            } else if wpName == "7400.WWDC_2022-390w-844h@3x~iphone.wallpaper" {
                newWPName = "7400.Clownfish_WWDC_2022-390w-844h@3x~iphone.wallpaper"
            } else if hasParameterizedFloating && !wpName.localizedStandardContains("Clownfish") {
                newWPName = insertClownfishToken(into: wpName)
            } else {
                newWPName = nil
            }
            if let targetName = newWPName, targetName != wpName {
                let targetDir = contentsDir.appendingPathComponent(targetName, isDirectory: true)
                if fm.fileExists(atPath: targetDir.path) { try? fm.removeItem(at: targetDir) }
                if (try? fm.moveItem(at: wpDir, to: targetDir)) != nil {
                    let userInfoURL = contentsDir.appendingPathComponent("com.apple.posterkit.provider.contents.userInfo")
                    if fm.fileExists(atPath: userInfoURL.path) {
                        updatePlistDict(at: userInfoURL) { dict in
                            let current = (dict["wallpaperRepresentingFileName"] as? String) ?? ""
                            if current == wpName || current.isEmpty || wpDirs.count == 1 {
                                dict["wallpaperRepresentingFileName"] = targetName
                            }
                        }
                    }
                }
            }
        }
    }

    private static func setPlistValue(key: String, value: Any, at file: URL, onlyIfPresent: Bool = false) {
        guard let data = fm.contents(atPath: file.path),
              var plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any]
        else { return }
        if onlyIfPresent && plist[key] == nil { return }
        plist[key] = value
        guard let updated = try? PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
        else { return }
        try? updated.write(to: file)
    }
}
