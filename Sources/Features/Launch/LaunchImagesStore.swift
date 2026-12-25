// SPDX-License-Identifier: GPL-3.0-only
//
//  LaunchImagesStore.swift
//  Replaces an app's launch image — the static snapshot iOS shows while the app
//  starts. It lives in the app's data container at
//  Library/SplashBoard/Snapshots/<bundleID> - {DEFAULT GROUP}/ and is stored as
//  Apple's AAPL/KTX container or a plain PNG/JPEG. Uses Samae's own access:
//  AppCatalog for the app list, Hotd0g for sandbox-escaped reads and writes.
//

import Foundation
import UIKit
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

// MARK: - Model

struct LaunchImageApp: Identifiable, Hashable {
    let bundleID: String
    let name: String
    var id: String { bundleID }
}

struct LaunchImageSlot: Identifiable, Hashable {
    let path: String              // full absolute path to the launch image file
    let fileName: String          // last path component for display
    let width: Int                // pixel size of the original
    let height: Int
    let bytes: Int64
    var id: String { path }
}

enum LaunchImagesError: LocalizedError {
    case noImages, encodeFailed, tooLarge, notFound

    var errorDescription: String? {
        switch self {
        case .noImages:     return L("No launch images found. Open the app once, then come back here.")
        case .encodeFailed: return L("This image could not be used. Choose another image.")
        case .tooLarge:     return L("The image is too large to replace this launch snapshot.")
        case .notFound:     return L("That launch snapshot no longer exists.")
        }
    }
}

// MARK: - Store

enum LaunchImagesStore {

    private static let maxImageBytes = 24 * 1024 * 1024
    private static let imageExtensions: Set<String> = ["ktx", "png", "jpg", "jpeg"]

    private static var backupRoot: URL {
        let base = try? FileManager.default.url(for: .applicationSupportDirectory,
                                                in: .userDomainMask, appropriateFor: nil, create: true)
        let folder = (base ?? URL(fileURLWithPath: NSTemporaryDirectory()))
            .appendingPathComponent("Samae/LaunchImages", isDirectory: true)
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return folder
    }

    // MARK: - App discovery

    struct Match: Identifiable {
        let app: LaunchImageApp
        let slots: [LaunchImageSlot]
        var id: String { app.id }
    }

    struct ScanResult {
        let matches: [Match]
        let unavailableCount: Int
    }

    static func scanInstalled(progress: (Int, Int) -> Void) throws -> ScanResult {
        var seen = Set<String>()
        let apps = AppCatalog.entries().compactMap { entry -> LaunchImageApp? in
            let id = entry.bundleID
            guard id.contains("."), !id.hasPrefix("com.apple."), !id.contains("/"), seen.insert(id).inserted
            else { return nil }
            return LaunchImageApp(bundleID: id, name: entry.name.isEmpty ? id : entry.name)
        }.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }

        progress(0, apps.count)
        let index = try ContainerLookup.readableContainers(at: ContainerLookup.dataRoot,
                                                           knownApps: Set(apps.map(\.bundleID)))
        var matches: [Match] = []
        var unavailable = 0
        for (offset, app) in apps.enumerated() {
            try Task.checkCancellation()
            let containers = index[app.bundleID, default: []]
            var found: [LaunchImageSlot] = []
            var limited = containers.isEmpty
            for container in containers {
                let folder = snapshotPath(in: container, bundleID: app.bundleID)
                let parent = URL(fileURLWithPath: container).resolvingSymlinksInPath().path
                guard URL(fileURLWithPath: folder).resolvingSymlinksInPath().path.hasPrefix(parent + "/") else {
                    limited = true
                    continue
                }
                do {
                    found += try readSlots(in: folder, requestAccess: false)
                } catch {
                    limited = true
                }
            }
            if limited { unavailable += 1 }
            if !found.isEmpty { matches.append(Match(app: app, slots: found)) }
            progress(offset + 1, apps.count)
        }
        return ScanResult(matches: matches, unavailableCount: unavailable)
    }

    static func slots(for app: LaunchImageApp) throws -> [LaunchImageSlot] {
        guard let dir = launchDirectory(for: app.bundleID) else { return [] }
        return try readSlots(in: dir, requestAccess: true)
    }

    private static func snapshotPath(in container: String, bundleID: String) -> String {
        container + "/Library/SplashBoard/Snapshots/\(bundleID) - {DEFAULT GROUP}"
    }

    private static func readSlots(in dir: String, requestAccess: Bool) throws -> [LaunchImageSlot] {
        let fm = FileManager.default
        let names: [String]
        do { names = try fm.contentsOfDirectory(atPath: dir) }
        catch let error as CocoaError where error.code == .fileReadNoSuchFile || error.code == .fileNoSuchFile {
            return []
        }

        var out: [LaunchImageSlot] = []
        for name in names where !name.hasPrefix(".") {
            guard imageExtensions.contains((name as NSString).pathExtension.lowercased()) else { continue }
            let full = dir + "/" + name
            var info = stat()
            guard lstat(full, &info) == 0, (info.st_mode & S_IFMT) == S_IFREG, info.st_size > 0 else { continue }
            let bounds: (Int, Int)
            if requestAccess {
                bounds = (try? dimensions(ofFileAt: full)) ?? (0, 0)
            } else {
                guard let data = try? Data(contentsOf: URL(fileURLWithPath: full), options: .mappedIfSafe) else {
                    continue
                }
                bounds = (try? dimensions(data)) ?? (0, 0)
            }
            out.append(LaunchImageSlot(path: full, fileName: name, width: bounds.0, height: bounds.1,
                                       bytes: Int64(info.st_size)))
        }
        return out.sorted { $0.path < $1.path }
    }

    /// Locates `Library/SplashBoard/Snapshots/<bundleID> - {DEFAULT GROUP}/` by
    /// resolving the app's data container with the shared App Caches lookup
    /// (works even when the container metadata plist is unreadable), then
    /// locating its SplashBoard snapshots folder.
    private static func launchDirectory(for bundleID: String) -> String? {
        guard let container = ContainerLookup.dataContainer(forApp: bundleID) else { return nil }
        let dir = snapshotPath(in: container, bundleID: bundleID)
        try? Hotd0g.grant(dir)
        var st = stat()
        if lstat(dir, &st) == 0, (st.st_mode & S_IFMT) == S_IFDIR { return dir }
        return nil
    }

    /// Reads a launch image for preview. AAPL/KTX files are decoded by UIImage;
    /// PNG/JPEG decode directly.
    static func previewImage(for slot: LaunchImageSlot) -> UIImage? {
        guard let bytes = try? Hotd0g.readOptional(slot.path) else { return nil }
        return UIImage(data: bytes)
    }

    // MARK: - Apply / Restore

    /// Replaces `slot` with `photo`, re-encoded to the original's exact pixel
    /// size as PNG (iOS re-decodes it in place of the AAPL/KTX original). Keeps a
    /// one-time backup of the original under Samae's app support.
    static func apply(_ photo: UIImage, to slot: LaunchImageSlot, in app: LaunchImageApp) throws {
        SamaeLog.shared.append("[launch] store.apply \(app.bundleID) \(slot.fileName) \(slot.width)x\(slot.height)")
        guard slot.width > 0, slot.height > 0 else { throw LaunchImagesError.notFound }
        guard let photoData = photo.pngData() ?? photo.jpegData(compressionQuality: 1) else {
            throw LaunchImagesError.encodeFailed
        }
        let encoded = try render(photoData, width: slot.width, height: slot.height)
        SamaeLog.shared.append("[launch] rendered \(encoded.count) bytes (limit \(maxImageBytes))")
        guard encoded.count <= maxImageBytes else { throw LaunchImagesError.tooLarge }
        try backupIfNeeded(slot: slot, bundleID: app.bundleID)
        try Hotd0g.write(slot.path, encoded)
        SamaeLog.shared.append("[launch] wrote \(encoded.count) bytes to \(slot.path)")
    }

    static func restore(_ slot: LaunchImageSlot, in app: LaunchImageApp) throws {
        let url = backupURL(for: slot, bundleID: app.bundleID)
        guard FileManager.default.fileExists(atPath: url.path) else { return }
        try Hotd0g.write(slot.path, try Data(contentsOf: url))
    }

    static func hasBackup(for slot: LaunchImageSlot, in app: LaunchImageApp) -> Bool {
        FileManager.default.fileExists(atPath: backupURL(for: slot, bundleID: app.bundleID).path)
    }

    static func clearBackup(for slot: LaunchImageSlot, in app: LaunchImageApp) {
        try? FileManager.default.removeItem(at: backupURL(for: slot, bundleID: app.bundleID))
    }

    /// Deletes one launch-snapshot file. iOS recreates it on the app's next
    /// launch. The kept backup for that slot is cleared too.
    static func delete(_ slot: LaunchImageSlot, in app: LaunchImageApp) throws {
        try? Hotd0g.grant((slot.path as NSString).deletingLastPathComponent)
        try Hotd0g.remove(slot.path)
        clearBackup(for: slot, in: app)
    }

    /// Deletes every launch-snapshot file for an app. Returns how many were
    /// removed. iOS recreates them the next time the app launches.
    @discardableResult
    static func deleteAll(for app: LaunchImageApp) throws -> Int {
        let found = try slots(for: app)
        var count = 0
        for slot in found {
            try? Hotd0g.grant((slot.path as NSString).deletingLastPathComponent)
            do { try Hotd0g.remove(slot.path); count += 1 } catch { continue }
            clearBackup(for: slot, in: app)
        }
        return count
    }

    // MARK: - Backups

    private static func backupURL(for slot: LaunchImageSlot, bundleID: String) -> URL {
        let folder = backupRoot.appendingPathComponent(bundleID, isDirectory: true)
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return folder.appendingPathComponent(pathHash(slot.path) + "_" + slot.fileName)
    }

    private static func backupIfNeeded(slot: LaunchImageSlot, bundleID: String) throws {
        let url = backupURL(for: slot, bundleID: bundleID)
        if FileManager.default.fileExists(atPath: url.path) { return }
        guard let original = try Hotd0g.readOptional(slot.path) else { return }
        try original.write(to: url, options: .atomic)
    }

    private static func pathHash(_ s: String) -> String {
        var hash: UInt64 = 1469598103934665603
        for b in s.utf8 { hash = (hash ^ UInt64(b)) &* 1099511628211 }
        return String(hash, radix: 16)
    }

    // MARK: - Image dimensions & rendering (ports GestaltX's AAPL/KTX handling)

    private static func dimensions(ofFileAt path: String) throws -> (Int, Int) {
        guard let raw = try Hotd0g.readOptional(path) else { throw LaunchImagesError.notFound }
        return try dimensions(Data(raw))   // normalize slice indices to 0-based
    }

    /// Pixel size of a launch image. AAPL (Apple's KTX-like launch container)
    /// stores width/height in its HEAD chunk; everything else goes through
    /// ImageIO.
    private static func dimensions(_ data: Data) throws -> (Int, Int) {
        let width: Int, height: Int
        if data.count >= 48, data.prefix(8) == Data([0x41, 0x41, 0x50, 0x4c, 0x0d, 0x0a, 0x1a, 0x0a]) {
            func word(_ offset: Int) -> Int {
                data[offset..<(offset + 4)].enumerated().reduce(0) { $0 | Int($1.element) << ($1.offset * 8) }
            }
            guard data[12..<16] == Data("HEAD".utf8), word(16) == 1 else { throw LaunchImagesError.encodeFailed }
            width = word(40); height = word(44)
        } else {
            guard let src = CGImageSourceCreateWithData(data as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
                  let props = CGImageSourceCopyPropertiesAtIndex(src, 0, nil) as? [CFString: Any],
                  let w = props[kCGImagePropertyPixelWidth] as? Int,
                  let h = props[kCGImagePropertyPixelHeight] as? Int else { throw LaunchImagesError.encodeFailed }
            width = w; height = h
        }
        guard width > 0, height > 0, width <= 4096, height <= 4096 else { throw LaunchImagesError.encodeFailed }
        return (width, height)
    }

    /// Aspect-fills `photo` into `width`×`height` on a black background and
    /// returns PNG bytes.
    private static func render(_ photo: Data, width: Int, height: Int) throws -> Data {
        guard width > 0, height > 0, width <= 4096, height <= 4096,
              let source = CGImageSourceCreateWithData(photo as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, [
                  kCGImageSourceCreateThumbnailFromImageAlways: true,
                  kCGImageSourceCreateThumbnailWithTransform: true,
                  kCGImageSourceThumbnailMaxPixelSize: max(width, height),
                  kCGImageSourceShouldCacheImmediately: true
              ] as CFDictionary),
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                      bytesPerRow: width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            throw LaunchImagesError.encodeFailed
        }
        context.setFillColor(CGColor(gray: 0, alpha: 1))
        context.fill(CGRect(x: 0, y: 0, width: width, height: height))
        let scale = max(CGFloat(width) / CGFloat(image.width), CGFloat(height) / CGFloat(image.height))
        let w = CGFloat(image.width) * scale, h = CGFloat(image.height) * scale
        context.interpolationQuality = .high
        context.draw(image, in: CGRect(x: (CGFloat(width) - w) / 2, y: (CGFloat(height) - h) / 2, width: w, height: h))
        guard let result = context.makeImage() else { throw LaunchImagesError.encodeFailed }
        let out = NSMutableData()
        guard let dest = CGImageDestinationCreateWithData(out, UTType.png.identifier as CFString, 1, nil) else {
            throw LaunchImagesError.encodeFailed
        }
        CGImageDestinationAddImage(dest, result, nil)
        guard CGImageDestinationFinalize(dest) else { throw LaunchImagesError.encodeFailed }
        return out as Data
    }
}
