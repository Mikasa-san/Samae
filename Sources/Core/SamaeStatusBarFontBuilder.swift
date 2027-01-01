// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeStatusBarFontBuilder.swift
//  Samae
//
//  Builds UIKitCore's SFProRoundedStatusBar.ttf from the SFUI being applied,
//  including the light/bold weight axis used for the battery percentage.
//  Ported from F0nt by YangJiiii (GPL-3.0).
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import Foundation
// MARK: - Status-bar (battery) font

/// Builds the status-bar font (UIKitCore's SFProRoundedStatusBar.ttf, used for
/// the battery percentage) from the SFUI being applied.
///
/// The stock file is small (~86 KB) and the sealed volume cannot grow, so the
/// SFUI is cut down to the characters the status bar draws (ASCII), its glyphs
/// renumbered, hinting dropped, and wrapped in the original font's identity
/// tables (name, fvar, avar, STAT) so UIKit still finds it under its own name.
/// Outlines, metrics, cmap and units-per-em come from the SFUI. A gvar table
/// gives the battery its weights: the SFUI's own weight/width variations when
/// it has them, a synthesized weight axis otherwise (without gvar every weight
/// UIKit asks for drew the same outline). The result is zero-padded to the
/// original length; when it does not fit, the variations are dropped first.
enum SamaeStatusBarFontBuilder {
    static let targetPath =
        "/System/Library/PrivateFrameworks/UIKitCore.framework/SFProRoundedStatusBar.ttf"

    enum BuildError: Error, CustomStringConvertible {
        case unreadableSource, notTrueType, unreadableTemplate, missingGlyphs, tooLarge(Int, Int)
        var description: String {
            switch self {
            case .unreadableSource: return "SFUI is not a readable TrueType/OpenType font"
            case .notTrueType: return "SFUI has no TrueType outlines (glyf); CFF fonts are not supported"
            case .unreadableTemplate: return "the original status-bar font could not be read"
            case .missingGlyphs: return "SFUI has no digits"
            case .tooLarge(let size, let limit): return "battery font is \(size) bytes, the original only has \(limit)"
            }
        }
    }

    private static var fullCharacters: [UInt32] {
        Array(0x20...0x7E).map(UInt32.init) + [0xA0, 0x2007, 0x2009, 0x202F, 0x2026]
    }
    private static let digitCharacters: [UInt32] = Array("0123456789%:.,-/ ".unicodeScalars).map(\.value)

    static func build(sfui: Data, template: Data, length: Int) -> Result<Data, BuildError> {
        let src = [UInt8](sfui)
        let tpl = [UInt8](template)
        guard let s = sfntTables(src) else { return .failure(.unreadableSource) }
        guard s["glyf"] != nil, s["loca"] != nil else { return .failure(.notTrueType) }
        guard let t = sfntTables(tpl), t["name"] != nil else { return .failure(.unreadableTemplate) }

        var last: BuildError = .missingGlyphs
        let attempts = [(fullCharacters, true), (digitCharacters, true), (fullCharacters, false), (digitCharacters, false)]
        for (set, variations) in attempts {
            switch assemble(source: s, template: t, characters: set, variations: variations) {
            case .success(let font):
                guard font.count <= length else { last = .tooLarge(font.count, length); continue }
                var padded = font
                padded.append(Data(count: length - font.count))
                return .success(padded)
            case .failure(let error):
                last = error
            }
        }
        return .failure(last)
    }

    // MARK: Byte helpers

    private static func u16(_ b: [UInt8], _ o: Int) -> Int {
        guard o >= 0, o + 2 <= b.count else { return 0 }
        return Int(b[o]) << 8 | Int(b[o + 1])
    }
    private static func i16(_ b: [UInt8], _ o: Int) -> Int {
        let v = u16(b, o); return v >= 0x8000 ? v - 0x10000 : v
    }
    private static func u32(_ b: [UInt8], _ o: Int) -> Int {
        guard o >= 0, o + 4 <= b.count else { return 0 }
        return Int(b[o]) << 24 | Int(b[o + 1]) << 16 | Int(b[o + 2]) << 8 | Int(b[o + 3])
    }
    private static func put16(_ b: inout [UInt8], _ o: Int, _ v: Int) {
        b[o] = UInt8((v >> 8) & 0xff); b[o + 1] = UInt8(v & 0xff)
    }
    private static func put32(_ b: inout [UInt8], _ o: Int, _ v: Int) {
        b[o] = UInt8((v >> 24) & 0xff); b[o + 1] = UInt8((v >> 16) & 0xff)
        b[o + 2] = UInt8((v >> 8) & 0xff); b[o + 3] = UInt8(v & 0xff)
    }
    private static func app16(_ b: inout [UInt8], _ v: Int) {
        b.append(UInt8((v >> 8) & 0xff)); b.append(UInt8(v & 0xff))
    }
    private static func app32(_ b: inout [UInt8], _ v: Int) {
        app16(&b, (v >> 16) & 0xffff); app16(&b, v & 0xffff)
    }

    /// Tables of a font file, or of the first face of a collection (TTC table
    /// offsets are from the start of the file).
    private static func sfntTables(_ b: [UInt8]) -> [String: [UInt8]]? {
        var base = 0
        if u32(b, 0) == 0x74746366 { // 'ttcf'
            guard u32(b, 8) > 0 else { return nil }
            base = u32(b, 12)
        }
        let version = u32(b, base)
        guard version == 0x00010000 || version == 0x74727565 || version == 0x4F54544F else { return nil }
        let count = u16(b, base + 4)
        guard count > 0, base + 12 + count * 16 <= b.count else { return nil }
        var out: [String: [UInt8]] = [:]
        for i in 0..<count {
            let r = base + 12 + i * 16
            let tag = String(bytes: b[r..<(r + 4)], encoding: .ascii) ?? ""
            let offset = u32(b, r + 8), length = u32(b, r + 12)
            guard offset >= 0, length >= 0, offset + length <= b.count else { return nil }
            out[tag] = Array(b[offset..<(offset + length)])
        }
        return out
    }

    // MARK: cmap lookup

    private static func cmapLookup(_ cmap: [UInt8], _ characters: [UInt32]) -> [(UInt32, Int)] {
        var format12: [Int] = []
        var format4: [Int] = []
        let count = u16(cmap, 2)
        for i in 0..<count {
            let r = 4 + i * 8
            let platform = u16(cmap, r), encoding = u16(cmap, r + 2), offset = u32(cmap, r + 4)
            let unicode = platform == 0 || (platform == 3 && (encoding == 1 || encoding == 10))
            guard unicode, offset < cmap.count else { continue }
            switch u16(cmap, offset) {
            case 12: format12.append(offset)
            case 4: format4.append(offset)
            default: break
            }
        }
        func lookup4(_ s: Int, _ cp: Int) -> Int {
            guard cp <= 0xFFFF else { return 0 }
            let segX2 = u16(cmap, s + 6)
            let ends = s + 14, starts = ends + segX2 + 2
            let deltas = starts + segX2, ranges = deltas + segX2
            for seg in 0..<(segX2 / 2) {
                let end = u16(cmap, ends + seg * 2)
                guard end >= cp else { continue }
                let start = u16(cmap, starts + seg * 2)
                guard start <= cp else { return 0 }
                let delta = u16(cmap, deltas + seg * 2)
                let rangePos = ranges + seg * 2
                let range = u16(cmap, rangePos)
                if range == 0 { return (cp + delta) & 0xFFFF }
                let glyph = u16(cmap, rangePos + range + (cp - start) * 2)
                return glyph == 0 ? 0 : (glyph + delta) & 0xFFFF
            }
            return 0
        }
        func lookup12(_ s: Int, _ cp: Int) -> Int {
            let groups = u32(cmap, s + 12)
            for g in 0..<groups {
                let r = s + 16 + g * 12
                guard r + 12 <= cmap.count else { break }
                let start = u32(cmap, r), end = u32(cmap, r + 4)
                if cp >= start && cp <= end { return u32(cmap, r + 8) + (cp - start) }
            }
            return 0
        }
        var out: [(UInt32, Int)] = []
        for cp in characters {
            var gid = 0
            for s in format12 where gid == 0 { gid = lookup12(s, Int(cp)) }
            for s in format4 where gid == 0 { gid = lookup4(s, Int(cp)) }
            if gid > 0 { out.append((cp, gid)) }
        }
        return out
    }

    // MARK: Glyphs

    private static func glyphBytes(_ glyf: [UInt8], _ loca: [UInt8], longLoca: Bool, _ gid: Int) -> [UInt8] {
        let start = longLoca ? u32(loca, gid * 4) : u16(loca, gid * 2) * 2
        let end = longLoca ? u32(loca, gid * 4 + 4) : u16(loca, gid * 2 + 2) * 2
        guard start < end, end <= glyf.count else { return [] }
        return Array(glyf[start..<end])
    }

    /// Component glyph ids and the byte offset of each id inside a composite.
    private static func components(_ g: [UInt8]) -> [(gid: Int, at: Int, flagsAt: Int)]? {
        guard g.count >= 10, i16(g, 0) < 0 else { return nil }
        var out: [(Int, Int, Int)] = []
        var p = 10
        while p + 4 <= g.count {
            let flags = u16(g, p)
            out.append((u16(g, p + 2), p + 2, p))
            p += 4 + ((flags & 0x0001) != 0 ? 4 : 2)
            if flags & 0x0008 != 0 { p += 2 }
            else if flags & 0x0040 != 0 { p += 4 }
            else if flags & 0x0080 != 0 { p += 8 }
            if flags & 0x0020 == 0 { break }
        }
        return out
    }

    /// The glyph without its TrueType instructions, composite ids remapped.
    private static func strippedGlyph(_ g: [UInt8], remap: [Int: Int]) -> [UInt8] {
        guard g.count >= 10 else { return [] }
        let contours = i16(g, 0)
        var out: [UInt8]
        if contours >= 0 {
            let instrAt = 10 + contours * 2
            guard instrAt + 2 <= g.count else { return [] }
            let instrLength = u16(g, instrAt)
            let rest = instrAt + 2 + instrLength
            guard rest <= g.count else { return [] }
            out = Array(g[0..<instrAt]) + [0, 0] + Array(g[rest...])
        } else {
            guard let parts = components(g), let lastPart = parts.last else { return [] }
            var end = lastPart.at + 2
            let lastFlags = u16(g, lastPart.flagsAt)
            end += (lastFlags & 0x0001) != 0 ? 4 : 2
            if lastFlags & 0x0008 != 0 { end += 2 }
            else if lastFlags & 0x0040 != 0 { end += 4 }
            else if lastFlags & 0x0080 != 0 { end += 8 }
            guard end <= g.count else { return [] }
            out = Array(g[0..<end])
            for part in parts {
                put16(&out, part.flagsAt, u16(out, part.flagsAt) & ~0x0100)
                put16(&out, part.at, remap[part.gid] ?? 0)
            }
        }
        while out.count % 4 != 0 { out.append(0) }
        return out
    }

    // MARK: Assembly

    private static func assemble(source s: [String: [UInt8]], template t: [String: [UInt8]],
                                 characters: [UInt32], variations: Bool) -> Result<Data, BuildError> {
        guard let head = s["head"], head.count >= 54, let hhea = s["hhea"], hhea.count >= 36,
              let maxp = s["maxp"], maxp.count >= 6, let hmtx = s["hmtx"], let cmap = s["cmap"],
              let glyf = s["glyf"], let loca = s["loca"] else { return .failure(.unreadableSource) }
        let longLoca = i16(head, 50) != 0
        let numGlyphs = u16(maxp, 4)
        let metricsCount = max(1, u16(hhea, 34))

        let mapped = cmapLookup(cmap, characters).filter { $0.1 < numGlyphs }
        guard mapped.contains(where: { $0.0 >= 0x30 && $0.0 <= 0x39 }) else { return .failure(.missingGlyphs) }

        // Old glyph ids to keep: .notdef, the mapped glyphs and their components.
        var order: [Int] = [0]
        var remap: [Int: Int] = [0: 0]
        var queue = mapped.map(\.1)
        while let gid = queue.first {
            queue.removeFirst()
            guard remap[gid] == nil, gid < numGlyphs else { continue }
            remap[gid] = order.count
            order.append(gid)
            if let parts = components(glyphBytes(glyf, loca, longLoca: longLoca, gid)) {
                queue.append(contentsOf: parts.map(\.gid))
            }
        }
        for part in components(glyphBytes(glyf, loca, longLoca: longLoca, 0)) ?? [] where remap[part.gid] == nil {
            remap[part.gid] = order.count
            order.append(part.gid)
        }

        var newGlyf: [UInt8] = []
        var newLoca: [UInt8] = []
        var newHmtx: [UInt8] = []
        for old in order {
            app32(&newLoca, newGlyf.count)
            newGlyf += strippedGlyph(glyphBytes(glyf, loca, longLoca: longLoca, old), remap: remap)
            let advance = old < metricsCount ? u16(hmtx, old * 4) : u16(hmtx, (metricsCount - 1) * 4)
            let lsb = old < metricsCount ? u16(hmtx, old * 4 + 2)
                                          : u16(hmtx, metricsCount * 4 + (old - metricsCount) * 2)
            app16(&newHmtx, advance); app16(&newHmtx, lsb)
        }
        app32(&newLoca, newGlyf.count)

        var newHead = Array(head[0..<54])
        put32(&newHead, 8, 0)
        put16(&newHead, 50, 1)
        var newHhea = Array(hhea[0..<36])
        put16(&newHhea, 34, order.count)
        var newMaxp = maxp
        put16(&newMaxp, 4, order.count)
        if newMaxp.count >= 32 {
            put16(&newMaxp, 26, 0) // maxSizeOfInstructions: hinting dropped
        }
        var tables: [String: [UInt8]] = [
            "head": newHead, "hhea": newHhea, "maxp": newMaxp, "hmtx": newHmtx,
            "loca": newLoca, "glyf": newGlyf, "cmap": formatFourCmap(mapped, remap: remap),
            "post": postTable(s["post"]),
        ]
        if var os2 = s["OS/2"] ?? t["OS/2"], os2.count >= 10 {
            put16(&os2, 8, 0) // fsType: installable
            tables["OS/2"] = os2
        }
        // Identity of the original status-bar font: its names, and the
        // variation axes UIKit asks for.
        for tag in ["name", "fvar", "avar", "STAT"] {
            if let table = t[tag] { tables[tag] = table }
        }
        let axes = SamaeFontAxis.parse(fvar: t["fvar"])
        if variations, !axes.isEmpty {
            tables["gvar"] = glyphVariations(order: order, source: s, glyf: glyf, loca: loca,
                                             longLoca: longLoca, axes: axes, upm: Double(max(16, u16(head, 18))))
        }
        if let trak = t["trak"], let tHead = t["head"], u16(tHead, 18) == u16(head, 18) {
            tables["trak"] = trak // tracking is in font units, keep only at the same UPM
        }
        return .success(sfnt(tables))
    }

    /// gvar for the kept glyphs (`order`: new id -> old id) on the template's axes.
    private static func glyphVariations(order: [Int], source s: [String: [UInt8]], glyf: [UInt8], loca: [UInt8],
                                        longLoca: Bool, axes: [SamaeFontAxis], upm: Double) -> [UInt8] {
        let sourceAxes = SamaeFontAxis.parse(fvar: s["fvar"])
        let sourceGvar = sourceAxes.isEmpty ? nil : SamaeGvarTable.parse(s["gvar"])
        let bytes = { (gid: Int) in glyphBytes(glyf, loca, longLoca: longLoca, gid) }
        var reference: SamaeGlyphOutline?
        if let cmap = s["cmap"], let zero = cmapLookup(cmap, [0x30]).first?.1 {
            reference = SamaeGlyphCodec.flatten(bytes, zero)
        }
        var blobs: [[UInt8]] = []
        for old in order {
            let g = bytes(old)
            let composite = g.count >= 10 && i16(g, 0) < 0
            var sourceTuples: [SamaeGlyphTupleVariation]?
            if let sv = sourceGvar, old < sv.blobs.count {
                sourceTuples = SamaeGlyphVariations.decode(sv.blobs[old], axisCount: sv.axisCount, shared: sv.sharedTuples,
                                                      pointCount: SamaeGlyphCodec.variationPointCount(g))
            }
            let tuples = SamaeGlyphVariations.variations(
                forSource: g, sourceTuples: sourceTuples, srcAxes: sourceAxes, dst: axes, scale: 1,
                outline: composite ? nil : (SamaeGlyphCodec.parseSimple(g) ?? SamaeGlyphOutline()),
                components: SamaeGlyphCodec.componentCount(g), targetUPM: upm, reference: reference)
            blobs.append(SamaeGlyphVariations.encode(tuples, axisCount: axes.count))
        }
        return SamaeGvarTable(axisCount: axes.count, sharedTuples: [], blobs: blobs).serialize()
    }

    private static func postTable(_ source: [UInt8]?) -> [UInt8] {
        var post = [UInt8](repeating: 0, count: 32)
        if let source, source.count >= 32 { post = Array(source[0..<32]) }
        put32(&post, 0, 0x00030000)
        return post
    }

    private static func formatFourCmap(_ mapped: [(UInt32, Int)], remap: [Int: Int]) -> [UInt8] {
        var pairs: [(Int, Int)] = []
        var seen = Set<Int>()
        for (cp, old) in mapped where cp < 0xFFFF && !seen.contains(Int(cp)) {
            seen.insert(Int(cp))
            pairs.append((Int(cp), remap[old] ?? 0))
        }
        pairs.sort { $0.0 < $1.0 }
        let segments = pairs.count + 1
        var power = 1, log = 0
        while power * 2 <= segments { power *= 2; log += 1 }
        var sub: [UInt8] = []
        app16(&sub, 4); app16(&sub, 16 + segments * 8); app16(&sub, 0)
        app16(&sub, segments * 2); app16(&sub, power * 2); app16(&sub, log); app16(&sub, segments * 2 - power * 2)
        for (cp, _) in pairs { app16(&sub, cp) }
        app16(&sub, 0xFFFF)
        app16(&sub, 0)
        for (cp, _) in pairs { app16(&sub, cp) }
        app16(&sub, 0xFFFF)
        for (cp, gid) in pairs { app16(&sub, (gid - cp) & 0xFFFF) }
        app16(&sub, 1)
        for _ in 0..<segments { app16(&sub, 0) }

        var cmap: [UInt8] = []
        app16(&cmap, 0); app16(&cmap, 2)
        app16(&cmap, 0); app16(&cmap, 3); app32(&cmap, 20)
        app16(&cmap, 3); app16(&cmap, 1); app32(&cmap, 20)
        return cmap + sub
    }

    private static func checksum(_ b: [UInt8]) -> Int {
        var sum: UInt32 = 0
        var i = 0
        while i < b.count {
            var word: UInt32 = 0
            for k in 0..<4 { word = word << 8 | UInt32(i + k < b.count ? b[i + k] : 0) }
            sum = sum &+ word
            i += 4
        }
        return Int(sum)
    }

    private static func sfnt(_ tables: [String: [UInt8]]) -> Data {
        let tags = tables.keys.sorted { Array($0.utf8).lexicographicallyPrecedes(Array($1.utf8)) }
        var power = 1, log = 0
        while power * 2 <= tags.count { power *= 2; log += 1 }
        var out: [UInt8] = []
        app32(&out, 0x00010000)
        app16(&out, tags.count); app16(&out, power * 16); app16(&out, log); app16(&out, tags.count * 16 - power * 16)
        var offset = 12 + tags.count * 16
        var body: [UInt8] = []
        var headOffset = 0
        for tag in tags {
            let table = tables[tag]!
            out += Array(tag.utf8)
            app32(&out, checksum(table)); app32(&out, offset); app32(&out, table.count)
            if tag == "head" { headOffset = offset }
            body += table
            while body.count % 4 != 0 { body.append(0) }
            offset = 12 + tags.count * 16 + body.count
        }
        out += body
        put32(&out, headOffset + 8, (0xB1B0AFBA - checksum(out)) & 0xFFFFFFFF)
        return Data(out)
    }
}

