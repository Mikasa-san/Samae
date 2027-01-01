// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontWoff2.swift
//  Samae
//
//  Fits a replacement font into an existing system font file. Fonts larger than
//  the sealed target are encoded as WOFF2 with Apple's Brotli encoder, using
//  null table transforms, then padded to the original file size. Ported from
//  F0nt by YangJiiii (GPL-3.0).
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import Compression
import Foundation
/// Compresses a raw TrueType/OpenType font into a WOFF2 file at runtime using
/// null table transforms and the system Brotli encoder. This lets fonts that
/// are larger than the target system font still fit into its page cache.
enum SamaeWoff2Encoder {
    private struct Table {
        let tag: UInt32
        var data: Data
    }

    private static let knownTagMap: [UInt32: Int] = {
        let tags = [
            "cmap", "head", "hhea", "hmtx", "maxp", "name", "OS/2", "post",
            "cvt ", "fpgm", "glyf", "loca", "prep", "CFF ", "VORG", "EBDT",
            "EBLC", "gasp", "hdmx", "kern", "LTSH", "PCLT", "VDMX", "vhea",
            "vmtx", "BASE", "GDEF", "GPOS", "GSUB", "EBSC", "JSTF", "MATH",
            "CBDT", "CBLC", "COLR", "CPAL", "SVG ", "sbix", "acnt", "avar",
            "bdat", "bloc", "bsln", "cvar", "fdsc", "feat", "fmtx", "fvar",
            "gvar", "hsty", "just", "lcar", "mort", "morx", "opbd", "prop",
            "trak", "Zapf", "Silf", "Glat", "Gloc", "Feat", "Sill",
        ]
        var map = [UInt32: Int]()
        for (index, tag) in tags.enumerated() {
            let bytes = Array(tag.utf8)
            guard bytes.count == 4 else { continue }
            let value = (UInt32(bytes[0]) << 24) | (UInt32(bytes[1]) << 16)
                | (UInt32(bytes[2]) << 8) | UInt32(bytes[3])
            map[value] = index
        }
        return map
    }()

    private static func readBE32(_ data: Data, _ offset: Int) -> UInt32 {
        return (UInt32(data[offset]) << 24) | (UInt32(data[offset + 1]) << 16)
            | (UInt32(data[offset + 2]) << 8) | UInt32(data[offset + 3])
    }

    private static func readBE16(_ data: Data, _ offset: Int) -> UInt16 {
        return (UInt16(data[offset]) << 8) | UInt16(data[offset + 1])
    }

    private static func appendBE32(_ value: UInt32, to data: inout Data) {
        var bigEndian = value.bigEndian
        withUnsafeBytes(of: &bigEndian) { data.append(contentsOf: $0) }
    }

    private static func appendBE16(_ value: UInt16, to data: inout Data) {
        var bigEndian = value.bigEndian
        withUnsafeBytes(of: &bigEndian) { data.append(contentsOf: $0) }
    }

    private static func checksum(_ data: Data) -> UInt32 {
        var sum: UInt32 = 0
        data.withUnsafeBytes { (raw: UnsafeRawBufferPointer) in
            let bytes = raw.bindMemory(to: UInt8.self)
            let count = bytes.count
            var i = 0
            while i + 4 <= count {
                let word = (UInt32(bytes[i]) << 24)
                    | (UInt32(bytes[i + 1]) << 16)
                    | (UInt32(bytes[i + 2]) << 8)
                    | UInt32(bytes[i + 3])
                sum = sum &+ word
                i += 4
            }
            if i < count {
                var word: UInt32 = 0
                var shift: UInt32 = 24
                while i < count {
                    word |= UInt32(bytes[i]) << shift
                    if shift >= 8 { shift -= 8 }
                    i += 1
                }
                sum = sum &+ word
            }
        }
        return sum
    }

    private static func base128(_ value: Int) -> [UInt8] {
        var remaining = value
        var bytes: [UInt8] = []
        repeat {
            bytes.insert(UInt8(remaining & 0x7f), at: 0)
            remaining >>= 7
        } while remaining > 0
        if bytes.count > 1 {
            for i in 0..<(bytes.count - 1) {
                bytes[i] |= 0x80
            }
        }
        return bytes
    }

    private static func brotliCompress(_ input: Data) -> Data? {
        guard !input.isEmpty else { return nil }
        var capacity = max(input.count + input.count / 8 + 65536, 4096)
        for _ in 0..<5 {
            var output = Data(count: capacity)
            let written: Int = output.withUnsafeMutableBytes { dstRaw in
                input.withUnsafeBytes { srcRaw in
                    guard let dst = dstRaw.bindMemory(to: UInt8.self).baseAddress,
                          let src = srcRaw.bindMemory(to: UInt8.self).baseAddress else {
                        return 0
                    }
                    return compression_encode_buffer(
                        dst, capacity, src, input.count, nil, COMPRESSION_BROTLI)
                }
            }
            if written > 0 {
                output.removeSubrange(written..<output.count)
                return output
            }
            capacity *= 2
        }
        return nil
    }

    /// Returns a WOFF2 representation of `data`, or nil if `data` is not a
    /// single sfnt font or compression fails.
    static func compressFont(_ data: Data) -> Data? {
        guard data.count >= 12 else { return nil }
        let flavor = readBE32(data, 0)
        guard flavor == 0x00010000 || flavor == 0x4F54544F || flavor == 0x74727565 else {
            return nil
        }
        let numTables = Int(readBE16(data, 4))
        guard numTables > 0, numTables <= 4095,
              data.count >= 12 + numTables * 16 else {
            return nil
        }

        var tables: [Table] = []
        for i in 0..<numTables {
            let p = 12 + i * 16
            let tag = readBE32(data, p)
            let offset = Int(readBE32(data, p + 8))
            let length = Int(readBE32(data, p + 12))
            guard offset >= 0, length >= 0,
                  offset <= data.count, length <= data.count - offset else {
                return nil
            }
            if tag == 0x44534947 { continue } // DSIG: invalid after any change
            tables.append(Table(tag: tag, data: Data(data[offset..<(offset + length)])))
        }
        guard !tables.isEmpty else { return nil }
        tables.sort { $0.tag < $1.tag }

        guard let headIndex = tables.firstIndex(where: { $0.tag == 0x68656164 }),
              tables[headIndex].data.count >= 20 else {
            return nil
        }
        var head = tables[headIndex].data
        // Set "lossless modified" flag in head, clear checkSumAdjustment.
        let flags = readBE16(head, 16) | UInt16(0x0800)
        head[16] = UInt8(flags >> 8)
        head[17] = UInt8(flags & 0xff)
        for i in 8..<12 { head[i] = 0 }
        tables[headIndex].data = head

        let count = tables.count
        var tableChecksums = [UInt32](repeating: 0, count: count)
        var tableOffsets = [Int](repeating: 0, count: count)
        var cursor = 12 + 16 * count
        for (i, table) in tables.enumerated() {
            tableChecksums[i] = checksum(table.data)
            tableOffsets[i] = cursor
            let padded = (table.data.count + 3) & ~3
            guard cursor <= Int(UInt32.max), padded <= Int(UInt32.max) - cursor else {
                return nil
            }
            cursor += padded
        }
        guard cursor <= Int(UInt32.max) else { return nil }
        let totalSfntSize = cursor

        var entrySelector = 0
        while (1 << (entrySelector + 1)) <= count { entrySelector += 1 }
        let searchRange = (1 << entrySelector) * 16
        let rangeShift = count * 16 - searchRange
        guard searchRange <= Int(UInt16.max), rangeShift <= Int(UInt16.max) else {
            return nil
        }

        var checkDirectory = Data()
        appendBE32(flavor, to: &checkDirectory)
        appendBE16(UInt16(count), to: &checkDirectory)
        appendBE16(UInt16(searchRange), to: &checkDirectory)
        appendBE16(UInt16(entrySelector), to: &checkDirectory)
        appendBE16(UInt16(rangeShift), to: &checkDirectory)
        for i in 0..<count {
            appendBE32(tables[i].tag, to: &checkDirectory)
            appendBE32(tableChecksums[i], to: &checkDirectory)
            appendBE32(UInt32(tableOffsets[i]), to: &checkDirectory)
            appendBE32(UInt32(tables[i].data.count), to: &checkDirectory)
        }
        var fontChecksum = checksum(checkDirectory)
        for value in tableChecksums { fontChecksum = fontChecksum &+ value }
        let adjustment = UInt32(0xB1B0AFBA) &- fontChecksum
        tables[headIndex].data[8] = UInt8(adjustment >> 24)
        tables[headIndex].data[9] = UInt8((adjustment >> 16) & 0xff)
        tables[headIndex].data[10] = UInt8((adjustment >> 8) & 0xff)
        tables[headIndex].data[11] = UInt8(adjustment & 0xff)

        var woffDirectory = Data()
        var uncompressedStream = Data()
        for table in tables {
            let index = knownTagMap[table.tag] ?? 63
            var flagByte = UInt8(index & 0x3f)
            if table.tag == 0x676C7966 || table.tag == 0x6C6F6361 {
                // glyf/loca: transform version 3 == null transform.
                flagByte |= 0xC0
            }
            woffDirectory.append(flagByte)
            if index == 63 {
                appendBE32(table.tag, to: &woffDirectory)
            }
            woffDirectory.append(contentsOf: base128(table.data.count))
            uncompressedStream.append(table.data)
        }

        guard let compressed = brotliCompress(uncompressedStream) else {
            return nil
        }
        let major = readBE16(tables[headIndex].data, 4)
        let minor = readBE16(tables[headIndex].data, 6)
        let unpaddedLength = 48 + woffDirectory.count + compressed.count
        let padding = (4 - (unpaddedLength % 4)) % 4
        let totalLength = unpaddedLength + padding
        guard totalLength <= Int(UInt32.max),
              compressed.count <= Int(UInt32.max) else {
            return nil
        }

        var output = Data()
        appendBE32(0x774F4632, to: &output) // 'wOF2'
        appendBE32(flavor, to: &output)
        appendBE32(UInt32(totalLength), to: &output)
        appendBE16(UInt16(count), to: &output)
        appendBE16(0, to: &output) // reserved
        appendBE32(UInt32(totalSfntSize), to: &output)
        appendBE32(UInt32(compressed.count), to: &output)
        appendBE16(major, to: &output)
        appendBE16(minor, to: &output)
        appendBE32(0, to: &output) // metaOffset
        appendBE32(0, to: &output) // metaLength
        appendBE32(0, to: &output) // metaOrigLength
        appendBE32(0, to: &output) // privOffset
        appendBE32(0, to: &output) // privLength
        output.append(woffDirectory)
        output.append(compressed)
        if padding > 0 { output.append(Data(count: padding)) }
        return output
    }

    /// WOFF2 for any input: single sfnt fonts and TrueType collections
    /// (.ttc). Returns nil for data that is already WOFF2/unknown, or when
    /// compression fails.
    static func compress(_ input: Data) -> Data? {
        let data = Data(input)
        guard data.count >= 12 else { return nil }
        if readBE32(data, 0) == 0x74746366 { // 'ttcf'
            return compressCollection(data)
        }
        return compressFont(data)
    }

    private static func read255UShortBytes(_ value: Int) -> [UInt8] {
        // https://www.w3.org/TR/WOFF2/#DataTypes
        if value < 253 { return [UInt8(value)] }
        if value < 506 { return [255, UInt8(value - 253)] }
        if value < 762 { return [254, UInt8(value - 506)] }
        return [253, UInt8(value >> 8), UInt8(value & 0xff)]
    }

    /// TrueType collection -> WOFF2 collection, null transforms. Tables
    /// shared between fonts are stored once; each glyf is directly followed
    /// by its loca as the WOFF2 decoder requires.
    static func compressCollection(_ data: Data) -> Data? {
        guard data.count >= 12, readBE32(data, 0) == 0x74746366 else { return nil }
        let numFonts = Int(readBE32(data, 8))
        guard numFonts > 0, numFonts <= 4096, data.count >= 12 + numFonts * 4 else { return nil }

        struct Entry { let tag: UInt32; let offset: Int; let length: Int }
        var tables: [Table] = []
        var keyToIndex: [String: Int] = [:]
        var fonts: [(flavor: UInt32, indices: [Int])] = []

        func add(_ e: Entry) -> Int {
            let key = "\(e.tag):\(e.offset):\(e.length)"
            if let existing = keyToIndex[key] { return existing }
            var bytes = Data(data[e.offset..<(e.offset + e.length)])
            if e.tag == 0x68656164, bytes.count >= 20 { // head
                let flags = readBE16(bytes, 16) | UInt16(0x0800)
                bytes[16] = UInt8(flags >> 8)
                bytes[17] = UInt8(flags & 0xff)
                for i in 8..<12 { bytes[i] = 0 } // decoder recomputes checkSumAdjustment
            }
            tables.append(Table(tag: e.tag, data: bytes))
            keyToIndex[key] = tables.count - 1
            return tables.count - 1
        }

        for f in 0..<numFonts {
            let base = Int(readBE32(data, 12 + f * 4))
            guard base >= 0, base + 12 <= data.count else { return nil }
            let flavor = readBE32(data, base)
            guard flavor == 0x00010000 || flavor == 0x4F54544F || flavor == 0x74727565 else {
                return nil
            }
            let n = Int(readBE16(data, base + 4))
            guard n > 0, base + 12 + n * 16 <= data.count else { return nil }
            var entries: [Entry] = []
            for i in 0..<n {
                let p = base + 12 + i * 16
                let tag = readBE32(data, p)
                let offset = Int(readBE32(data, p + 8))
                let length = Int(readBE32(data, p + 12))
                guard offset <= data.count, length <= data.count - offset else { return nil }
                if tag == 0x44534947 { continue } // DSIG
                entries.append(Entry(tag: tag, offset: offset, length: length))
            }
            entries.sort { $0.tag < $1.tag }
            let glyf = entries.first { $0.tag == 0x676C7966 }
            let loca = entries.first { $0.tag == 0x6C6F6361 }
            guard (glyf == nil) == (loca == nil) else { return nil }
            var indices: [Int] = []
            for e in entries {
                if e.tag == 0x6C6F6361, glyf != nil { continue } // added right after glyf
                let index = add(e)
                indices.append(index)
                if e.tag == 0x676C7966, let loca {
                    let locaIndex = add(loca)
                    guard locaIndex == index + 1 else { return nil }
                    indices.append(locaIndex)
                }
            }
            // sfnt directories are tag-ordered
            indices.sort { tables[$0].tag < tables[$1].tag }
            fonts.append((flavor, indices))
        }

        // Size of the TTC the decoder rebuilds (version 1 header).
        var totalSfntSize = 12 + 4 * numFonts
        for font in fonts { totalSfntSize += 12 + 16 * font.indices.count }
        for table in tables { totalSfntSize += (table.data.count + 3) & ~3 }
        guard totalSfntSize <= Int(UInt32.max), tables.count <= Int(UInt16.max) else { return nil }

        var directory = Data()
        var stream = Data()
        for table in tables {
            let index = knownTagMap[table.tag] ?? 63
            var flagByte = UInt8(index & 0x3f)
            if table.tag == 0x676C7966 || table.tag == 0x6C6F6361 {
                flagByte |= 0xC0 // null transform
            }
            directory.append(flagByte)
            if index == 63 { appendBE32(table.tag, to: &directory) }
            directory.append(contentsOf: base128(table.data.count))
            stream.append(table.data)
        }
        var collection = Data()
        appendBE32(0x00010000, to: &collection)
        collection.append(contentsOf: read255UShortBytes(numFonts))
        for font in fonts {
            collection.append(contentsOf: read255UShortBytes(font.indices.count))
            appendBE32(font.flavor, to: &collection)
            for index in font.indices {
                collection.append(contentsOf: read255UShortBytes(index))
            }
        }

        guard let compressed = brotliCompress(stream) else { return nil }
        let headTable = tables.first { $0.tag == 0x68656164 }
        let major = headTable.map { readBE16($0.data, 4) } ?? 1
        let minor = headTable.map { readBE16($0.data, 6) } ?? 0
        let unpadded = 48 + directory.count + collection.count + compressed.count
        let padding = (4 - unpadded % 4) % 4
        let total = unpadded + padding
        guard total <= Int(UInt32.max) else { return nil }

        var output = Data()
        appendBE32(0x774F4632, to: &output) // 'wOF2'
        appendBE32(0x74746366, to: &output) // flavor 'ttcf'
        appendBE32(UInt32(total), to: &output)
        appendBE16(UInt16(tables.count), to: &output)
        appendBE16(0, to: &output)
        appendBE32(UInt32(totalSfntSize), to: &output)
        appendBE32(UInt32(compressed.count), to: &output)
        appendBE16(major, to: &output)
        appendBE16(minor, to: &output)
        for _ in 0..<5 { appendBE32(0, to: &output) } // meta/priv
        output.append(directory)
        output.append(collection)
        output.append(compressed)
        if padding > 0 { output.append(Data(count: padding)) }
        return output
    }
}


/// Makes replacement font bytes fit an existing system font file. The sealed
/// system volume cannot be grown or shrunk: the page cache only takes writes
/// inside the original file size, and the bytes after what we write stay the
/// original font's tail.
enum SamaeFontFitter {
    enum Result {
        /// Write these bytes from offset 0; `compressed` when the input was
        /// converted to WOFF2 to fit.
        case fits(Data, compressed: Bool)
        case tooLarge(size: Int, target: Int)
    }

    private static func be32(_ d: Data, _ o: Int) -> Int {
        let i = d.startIndex + o
        return (Int(d[i]) << 24) | (Int(d[i + 1]) << 16) | (Int(d[i + 2]) << 8) | Int(d[i + 3])
    }

    private static func put32(_ v: Int, _ d: inout Data, _ o: Int) {
        let i = d.startIndex + o
        d[i] = UInt8((v >> 24) & 0xff); d[i + 1] = UInt8((v >> 16) & 0xff)
        d[i + 2] = UInt8((v >> 8) & 0xff); d[i + 3] = UInt8(v & 0xff)
    }

    static func isWoff2(_ d: Data) -> Bool {
        d.count >= 48 && be32(d, 0) == 0x774F4632
    }

    /// CoreText rejects a WOFF2 whose header length differs from the file
    /// size, so declare the leftover tail of the original font as the WOFF2
    /// private data block (which decoders ignore) and set length to the full
    /// file size. Returns only the bytes that must be written.
    static func woff2CoveringFile(_ input: Data, fileSize: Int) -> Data? {
        var d = Data(input)
        guard isWoff2(d) else { return nil }
        let declared = be32(d, 8)
        let privOffset = be32(d, 40)
        let privLength = be32(d, 44)
        var used = min(declared > 0 ? declared : d.count, d.count)
        if privLength > 0 && privOffset > 0 {
            used = min(used, privOffset) // drop the old private block
        }
        used = (used + 3) & ~3
        guard used <= fileSize else { return nil }
        if d.count > used { d.removeSubrange(used..<d.count) }
        if d.count < used { d.append(Data(count: used - d.count)) }
        if fileSize > used {
            put32(fileSize, &d, 8)
            put32(used, &d, 40)
            put32(fileSize - used, &d, 44)
        } else {
            put32(used, &d, 8)
            put32(0, &d, 40)
            put32(0, &d, 44)
        }
        return d
    }

    static func fit(_ font: Data, targetSize: Int) -> Result {
        if isWoff2(font) {
            guard let fitted = woff2CoveringFile(font, fileSize: targetSize) else {
                return .tooLarge(size: font.count, target: targetSize)
            }
            return .fits(fitted, compressed: false)
        }
        // TTF/OTF/TTC are read through their table offsets, so the original
        // tail after a smaller replacement is harmless.
        if font.count <= targetSize {
            return .fits(font, compressed: false)
        }
        guard let woff = SamaeWoff2Encoder.compress(font) else {
            return .tooLarge(size: font.count, target: targetSize)
        }
        guard let fitted = woff2CoveringFile(woff, fileSize: targetSize) else {
            return .tooLarge(size: woff.count, target: targetSize)
        }
        return .fits(fitted, compressed: true)
    }
}
