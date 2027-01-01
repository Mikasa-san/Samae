// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontPack.swift
//  Samae
//
//  Reads F0nt-style system font packs. A pack contains font files laid out like
//  /System/Library/Fonts (Core/SFUI.ttf, CoreUI/Keycaps.ttc and so on). Every
//  entry is matched to an existing system font, so a pack can never create or
//  replace an arbitrary path. The ZIP parser supports stored and deflated
//  entries, rejects encrypted/ZIP64 input, path traversal and oversized entries.
//
//  Ported from F0nt's FontPackImporter by YangJiiii (GPL-3.0). The apply and
//  kernel-write path is Samae's own.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import Compression
import Foundation

enum SamaeFontPackError: LocalizedError, Equatable {
    case invalidArchive(String)
    case unsupportedArchive(String)
    case corruptEntry(String)

    var errorDescription: String? {
        switch self {
        case .invalidArchive(let reason): return "Invalid ZIP archive: \(reason)"
        case .unsupportedArchive(let reason): return "Unsupported ZIP archive: \(reason)"
        case .corruptEntry(let reason): return "Corrupt font entry: \(reason)"
        }
    }
}

struct SamaeFontPackEntry: Equatable {
    let name: String
    let method: UInt16
    let crc32: UInt32
    let compressedSize: Int
    let uncompressedSize: Int
    let localHeaderOffset: Int
}

struct SamaeFontPackJob: Equatable {
    let relativeName: String
    let targetPath: String
    let entry: SamaeFontPackEntry
}

struct SamaeFontPackSkipped: Equatable {
    let relativeName: String
    let reason: String
}

struct SamaeFontPackPlan: Equatable {
    let entries: [SamaeFontPackEntry]
    let jobs: [SamaeFontPackJob]
    let skipped: [SamaeFontPackSkipped]
}

enum SamaeFontPack {
    static let fontsRoot = "/System/Library/Fonts"
    /// System fonts outside `fontsRoot`, keyed by their lowercased file name.
    static let externalTargets: [String: String] = [
        "sfproroundedstatusbar.ttf":
            "/System/Library/PrivateFrameworks/UIKitCore.framework/SFProRoundedStatusBar.ttf",
    ]
    static let maxEntrySize = 64 * 1024 * 1024
    static let maxEntryCount = 4096
    static let fontExtensions: Set<String> = ["ttf", "ttc", "otf", "woff2"]

    // MARK: - Pack planning

    /// Parses the archive, validates every structure, then maps each font entry
    /// to an existing system font. `fontsRoot` and `isFile` are injectable so
    /// the mapping can be tested without touching the sealed system volume.
    static func plan(
        archiveData: Data,
        fontsRoot: String = SamaeFontPack.fontsRoot,
        external: [String: String] = SamaeFontPack.externalTargets,
        isFile: (String) -> Bool = { FileManager.default.fileExists(atPath: $0) }
    ) throws -> SamaeFontPackPlan {
        let entries = try parseArchive(archiveData)
        var jobs: [SamaeFontPackJob] = []
        var skipped: [SamaeFontPackSkipped] = []
        var seenTargets = Set<String>()

        for entry in entries where !entry.name.hasSuffix("/") {
            guard let relative = normalizedRelativePath(entry.name) else { continue }
            let ext = (relative as NSString).pathExtension.lowercased()
            guard fontExtensions.contains(ext) else { continue }
            guard let target = resolveTargetPath(
                for: relative, fontsRoot: fontsRoot, external: external, isFile: isFile
            ) else {
                skipped.append(SamaeFontPackSkipped(
                    relativeName: relative,
                    reason: "no matching system font on this device"))
                continue
            }
            guard !seenTargets.contains(target) else { continue }
            seenTargets.insert(target)
            jobs.append(SamaeFontPackJob(relativeName: relative, targetPath: target, entry: entry))
        }
        return SamaeFontPackPlan(entries: entries, jobs: jobs, skipped: skipped)
    }

    /// Rejects absolute paths, traversal, hidden metadata and AppleDouble files.
    static func normalizedRelativePath(_ raw: String) -> String? {
        var path = raw.replacingOccurrences(of: "\\", with: "/")
        while path.hasPrefix("/") { path.removeFirst() }
        path = path.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !path.isEmpty else { return nil }
        let components = path.split(separator: "/").map(String.init)
        guard !components.isEmpty else { return nil }
        if components.contains(where: { $0 == "." || $0 == ".." }) { return nil }
        if components.contains(where: { $0.hasPrefix(".") || $0 == "__MACOSX" }) { return nil }
        return components.joined(separator: "/")
    }

    /// Maps a pack-relative path to an existing system font. The longest
    /// existing suffix under `fontsRoot` wins, so both `Core/SFUI.ttf` and a
    /// pack wrapped in an extra top-level folder are accepted. Flat archives
    /// fall back to finding the file by name in the known font folders.
    static func resolveTargetPath(
        for relative: String,
        fontsRoot: String = SamaeFontPack.fontsRoot,
        external: [String: String] = SamaeFontPack.externalTargets,
        isFile: (String) -> Bool = { FileManager.default.fileExists(atPath: $0) }
    ) -> String? {
        let components = relative.split(separator: "/").map(String.init)
        guard let fileName = components.last else { return nil }
        guard fontExtensions.contains((fileName as NSString).pathExtension.lowercased()) else { return nil }

        if let outside = external[fileName.lowercased()], isFile(outside) { return outside }

        for start in 0..<components.count {
            let suffix = components[start...].joined(separator: "/")
            let candidate = fontsRoot + "/" + suffix
            if isFile(candidate) { return candidate }
        }

        for directory in ["Core", "CoreUI", "CoreAddition"] {
            let candidate = "\(fontsRoot)/\(directory)/\(fileName)"
            if isFile(candidate) { return candidate }
        }
        let rootURL = URL(fileURLWithPath: fontsRoot, isDirectory: true)
        let directories = (try? FileManager.default.contentsOfDirectory(
            at: rootURL, includingPropertiesForKeys: nil, options: [.skipsHiddenFiles])) ?? []
        for directory in directories.sorted(by: { $0.lastPathComponent < $1.lastPathComponent })
        where directory.hasDirectoryPath {
            let candidate = directory.appendingPathComponent(fileName).path
            if isFile(candidate) { return candidate }
        }
        return nil
    }

    // MARK: - ZIP parsing

    static func parseArchive(_ data: Data) throws -> [SamaeFontPackEntry] {
        let count = data.count
        let minimumEOCDSize = 22
        guard count >= minimumEOCDSize else { throw SamaeFontPackError.invalidArchive("file is too small") }

        var eocdOffset: Int?
        let maxBack = min(count - minimumEOCDSize, 65535)
        let lowestOffset = count - minimumEOCDSize - maxBack
        var cursor = count - minimumEOCDSize
        while cursor >= lowestOffset {
            if littleEndianU32(data, cursor) == 0x06054b50 {
                let commentLength = Int(littleEndianU16(data, cursor + 20))
                if cursor + minimumEOCDSize + commentLength == count {
                    eocdOffset = cursor
                    break
                }
            }
            cursor -= 1
        }
        guard let eocd = eocdOffset else {
            throw SamaeFontPackError.invalidArchive("end of central directory not found")
        }

        let entryCount = Int(littleEndianU16(data, eocd + 10))
        let directorySize = Int(littleEndianU32(data, eocd + 12))
        let directoryOffset = Int(littleEndianU32(data, eocd + 16))
        if entryCount == 0xFFFF || directorySize == 0xFFFFFFFF || directoryOffset == 0xFFFFFFFF {
            throw SamaeFontPackError.unsupportedArchive("ZIP64 is not supported")
        }
        guard entryCount > 0, entryCount <= maxEntryCount else {
            throw SamaeFontPackError.invalidArchive("unexpected entry count \(entryCount)")
        }
        guard directoryOffset >= 0, directorySize >= 0,
              directoryOffset + directorySize <= count else {
            throw SamaeFontPackError.invalidArchive("central directory out of range")
        }

        let directoryEnd = directoryOffset + directorySize
        var entries: [SamaeFontPackEntry] = []
        entries.reserveCapacity(entryCount)
        var index = directoryOffset

        for _ in 0..<entryCount {
            guard index + 46 <= directoryEnd,
                  littleEndianU32(data, index) == 0x02014b50 else {
                throw SamaeFontPackError.invalidArchive("bad central directory entry")
            }
            let flags = littleEndianU16(data, index + 8)
            let method = littleEndianU16(data, index + 10)
            let crc = littleEndianU32(data, index + 16)
            let compressedSize = littleEndianU32(data, index + 20)
            let uncompressedSize = littleEndianU32(data, index + 24)
            let nameLength = Int(littleEndianU16(data, index + 28))
            let extraLength = Int(littleEndianU16(data, index + 30))
            let commentLength = Int(littleEndianU16(data, index + 32))
            let localHeaderOffset = littleEndianU32(data, index + 42)

            guard index + 46 + nameLength + extraLength + commentLength <= directoryEnd else {
                throw SamaeFontPackError.invalidArchive("truncated central directory entry")
            }
            if (flags & 0x1) != 0 {
                throw SamaeFontPackError.unsupportedArchive("encrypted entries are not supported")
            }
            if compressedSize == 0xFFFFFFFF || uncompressedSize == 0xFFFFFFFF
                || localHeaderOffset == 0xFFFFFFFF {
                throw SamaeFontPackError.unsupportedArchive("ZIP64 entry is not supported")
            }
            guard Int(uncompressedSize) <= maxEntrySize else {
                throw SamaeFontPackError.unsupportedArchive("entry exceeds \(maxEntrySize) bytes")
            }
            let nameStart = index + 46
            let lower = data.startIndex + nameStart
            let upper = lower + nameLength
            let nameData = data.subdata(in: lower..<upper)
            let name = String(data: nameData, encoding: .utf8)
                ?? String(data: nameData, encoding: .isoLatin1) ?? ""
            entries.append(SamaeFontPackEntry(
                name: name, method: method, crc32: crc,
                compressedSize: Int(compressedSize), uncompressedSize: Int(uncompressedSize),
                localHeaderOffset: Int(localHeaderOffset)))
            index += 46 + nameLength + extraLength + commentLength
        }
        return entries
    }

    static func extract(entry: SamaeFontPackEntry, from data: Data) throws -> Data {
        let localOffset = entry.localHeaderOffset
        guard localOffset >= 0, localOffset + 30 <= data.count,
              littleEndianU32(data, localOffset) == 0x04034b50 else {
            throw SamaeFontPackError.corruptEntry("bad local file header")
        }
        let nameLength = Int(littleEndianU16(data, localOffset + 26))
        let extraLength = Int(littleEndianU16(data, localOffset + 28))
        let dataStart = localOffset + 30 + nameLength + extraLength
        guard dataStart >= 0, entry.compressedSize >= 0,
              dataStart + entry.compressedSize <= data.count else {
            throw SamaeFontPackError.corruptEntry("compressed data out of range")
        }

        let compressedStart = data.startIndex + dataStart
        let compressed = data.subdata(in: compressedStart..<(compressedStart + entry.compressedSize))
        let output: Data
        switch entry.method {
        case 0:
            guard compressed.count == entry.uncompressedSize else {
                throw SamaeFontPackError.corruptEntry("stored size mismatch")
            }
            output = compressed
        case 8:
            if entry.uncompressedSize == 0 {
                output = Data()
            } else {
                var decoded = Data(count: entry.uncompressedSize)
                let decodedCount: Int = compressed.withUnsafeBytes { source in
                    decoded.withUnsafeMutableBytes { destination in
                        guard let sourceBase = source.bindMemory(to: UInt8.self).baseAddress,
                              let destinationBase = destination.bindMemory(to: UInt8.self).baseAddress else {
                            return 0
                        }
                        return compression_decode_buffer(
                            destinationBase, entry.uncompressedSize, sourceBase,
                            compressed.count, nil, COMPRESSION_ZLIB)
                    }
                }
                guard decodedCount == entry.uncompressedSize else {
                    throw SamaeFontPackError.corruptEntry("deflate decode failed")
                }
                output = decoded
            }
        default:
            throw SamaeFontPackError.unsupportedArchive("compression method \(entry.method)")
        }
        if entry.crc32 != 0, crc32(output) != entry.crc32 {
            throw SamaeFontPackError.corruptEntry("CRC mismatch")
        }
        return output
    }

    // MARK: - Byte helpers

    private static func littleEndianU16(_ data: Data, _ offset: Int) -> UInt16 {
        let base = data.startIndex + offset
        return UInt16(data[base]) | (UInt16(data[base + 1]) << 8)
    }

    private static func littleEndianU32(_ data: Data, _ offset: Int) -> UInt32 {
        let base = data.startIndex + offset
        return UInt32(data[base]) | (UInt32(data[base + 1]) << 8)
            | (UInt32(data[base + 2]) << 16) | (UInt32(data[base + 3]) << 24)
    }

    private static let crcTable: [UInt32] = {
        var table = [UInt32](repeating: 0, count: 256)
        for i in 0..<256 {
            var value = UInt32(i)
            for _ in 0..<8 {
                value = (value & 1) != 0 ? (0xEDB88320 ^ (value >> 1)) : (value >> 1)
            }
            table[i] = value
        }
        return table
    }()

    private static func crc32(_ data: Data) -> UInt32 {
        var crc: UInt32 = 0xFFFFFFFF
        data.withUnsafeBytes { raw in
            for byte in raw.bindMemory(to: UInt8.self) {
                crc = crcTable[Int((crc ^ UInt32(byte)) & 0xFF)] ^ (crc >> 8)
            }
        }
        return crc ^ 0xFFFFFFFF
    }
}
