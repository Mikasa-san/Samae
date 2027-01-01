// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontSynthesis.swift
//  Samae
//
//  TrueType glyph/variation tables and the status-bar and Lock Screen clock
//  font builders. Ported from F0nt by YangJiiii (GPL-3.0). The kernel engine is
//  not copied: Samae applies the generated fonts through its own Terminus
//  page-cache file writer.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//
//
//  FontSynthesis.swift
//  WDBFontOverwrite
//
//  Pure-Foundation font building blocks shared by the generated system fonts
//  (battery: SFProRoundedStatusBar.ttf, lock-screen clock: ADTNumeric.ttc):
//
//  - TrueType glyph decoding / encoding (simple glyphs, composite flattening)
//  - gvar parsing and writing
//  - carrying a source font's real glyph variations (wght / wdth / GRAD) over
//    to a target font whose axes may be ordered differently
//  - synthesizing a weight axis (embolden / thin along the outline normals)
//    when the source font has no variations of its own
//
//  Without gvar every weight of a variable target font renders the same
//  outline, which is why the battery font showed no bold / light.
//

import Foundation

// MARK: - Bytes

enum SamaeFontBytes {
    static func u16(_ b: [UInt8], _ o: Int) -> Int {
        guard o >= 0, o + 2 <= b.count else { return 0 }
        return Int(b[o]) << 8 | Int(b[o + 1])
    }
    static func i16(_ b: [UInt8], _ o: Int) -> Int {
        let v = u16(b, o); return v >= 0x8000 ? v - 0x10000 : v
    }
    static func u32(_ b: [UInt8], _ o: Int) -> Int {
        guard o >= 0, o + 4 <= b.count else { return 0 }
        return Int(b[o]) << 24 | Int(b[o + 1]) << 16 | Int(b[o + 2]) << 8 | Int(b[o + 3])
    }
    static func f2dot14(_ b: [UInt8], _ o: Int) -> Double { Double(i16(b, o)) / 16384.0 }
    static func fixed(_ b: [UInt8], _ o: Int) -> Double {
        let v = u32(b, o); return Double(v >= 0x8000_0000 ? v - 0x1_0000_0000 : v) / 65536.0
    }
    static func put16(_ b: inout [UInt8], _ o: Int, _ v: Int) {
        b[o] = UInt8((v >> 8) & 0xff); b[o + 1] = UInt8(v & 0xff)
    }
    static func put32(_ b: inout [UInt8], _ o: Int, _ v: Int) {
        b[o] = UInt8((v >> 24) & 0xff); b[o + 1] = UInt8((v >> 16) & 0xff)
        b[o + 2] = UInt8((v >> 8) & 0xff); b[o + 3] = UInt8(v & 0xff)
    }
    static func app16(_ b: inout [UInt8], _ v: Int) {
        b.append(UInt8((v >> 8) & 0xff)); b.append(UInt8(v & 0xff))
    }
    static func app32(_ b: inout [UInt8], _ v: Int) {
        app16(&b, (v >> 16) & 0xffff); app16(&b, v & 0xffff)
    }
    static func appF2(_ b: inout [UInt8], _ v: Double) {
        app16(&b, max(-32768, min(32767, Int((v * 16384).rounded()))))
    }

    static func checksum(_ b: [UInt8]) -> Int {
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

    /// Table records of the face whose offset table starts at `base`.
    static func directory(_ b: [UInt8], base: Int) -> [(tag: String, offset: Int, length: Int)]? {
        let version = u32(b, base)
        guard version == 0x00010000 || version == 0x74727565 || version == 0x4F54544F else { return nil }
        let count = u16(b, base + 4)
        guard count > 0, base + 12 + count * 16 <= b.count else { return nil }
        var out: [(String, Int, Int)] = []
        for i in 0..<count {
            let r = base + 12 + i * 16
            let tag = String(bytes: b[r..<(r + 4)], encoding: .ascii) ?? ""
            let offset = u32(b, r + 8), length = u32(b, r + 12)
            guard offset >= 0, length >= 0, offset + length <= b.count else { return nil }
            out.append((tag, offset, length))
        }
        return out
    }

    /// Tables of a font file, or of the first face of a collection.
    static func tables(_ b: [UInt8]) -> [String: [UInt8]]? {
        var base = 0
        if u32(b, 0) == 0x74746366 { // 'ttcf'
            guard u32(b, 8) > 0 else { return nil }
            base = u32(b, 12)
        }
        guard let records = directory(b, base: base) else { return nil }
        var out: [String: [UInt8]] = [:]
        for r in records { out[r.tag] = Array(b[r.offset..<(r.offset + r.length)]) }
        return out
    }

    /// (code point, glyph id) for every character the cmap maps (formats 4/12).
    static func cmapLookup(_ cmap: [UInt8], _ characters: [UInt32]) -> [(UInt32, Int)] {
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
}

// MARK: - Axes

struct SamaeFontAxis {
    let tag: String
    let min: Double
    let def: Double
    let max: Double

    static func parse(fvar: [UInt8]?) -> [SamaeFontAxis] {
        guard let f = fvar, f.count >= 16 else { return [] }
        let arrayOffset = SamaeFontBytes.u16(f, 4)
        let count = SamaeFontBytes.u16(f, 8)
        let size = SamaeFontBytes.u16(f, 10)
        guard size >= 20, arrayOffset + count * size <= f.count else { return [] }
        return (0..<count).map { i in
            let r = arrayOffset + i * size
            return SamaeFontAxis(
                tag: String(bytes: f[r..<(r + 4)], encoding: .ascii) ?? "",
                min: SamaeFontBytes.fixed(f, r + 4),
                def: SamaeFontBytes.fixed(f, r + 8),
                max: SamaeFontBytes.fixed(f, r + 12)
            )
        }
    }
}

// MARK: - Glyph outlines

struct SamaeGlyphOutline {
    var xs: [Double] = []
    var ys: [Double] = []
    var on: [Bool] = []
    var endPts: [Int] = []

    var count: Int { xs.count }
    var yMax: Double { ys.max() ?? 0 }
    var yMin: Double { ys.min() ?? 0 }
    var xMin: Double { xs.min() ?? 0 }

    func scaled(_ s: Double) -> SamaeGlyphOutline {
        var o = self
        o.xs = xs.map { ($0 * s).rounded() }
        o.ys = ys.map { ($0 * s).rounded() }
        return o
    }
}

enum SamaeGlyphCodec {
    /// Outline of a simple glyph (nil for composites or malformed data).
    static func parseSimple(_ g: [UInt8]) -> SamaeGlyphOutline? {
        if g.isEmpty { return SamaeGlyphOutline() }
        guard g.count >= 10 else { return nil }
        let contours = SamaeFontBytes.i16(g, 0)
        guard contours >= 0 else { return nil }
        if contours == 0 { return SamaeGlyphOutline() }
        var o = SamaeGlyphOutline()
        var last = -1
        for i in 0..<contours {
            let e = SamaeFontBytes.u16(g, 10 + i * 2)
            guard e > last else { return nil }
            o.endPts.append(e)
            last = e
        }
        let pointCount = last + 1
        let instrAt = 10 + contours * 2
        var p = instrAt + 2 + SamaeFontBytes.u16(g, instrAt)
        guard p <= g.count else { return nil }
        var flags: [UInt8] = []
        flags.reserveCapacity(pointCount)
        while flags.count < pointCount {
            guard p < g.count else { return nil }
            let f = g[p]; p += 1
            flags.append(f)
            if f & 0x08 != 0 {
                guard p < g.count else { return nil }
                let repeats = Int(g[p]); p += 1
                for _ in 0..<repeats { flags.append(f) }
            }
        }
        flags = Array(flags.prefix(pointCount))
        var x = 0
        for f in flags {
            if f & 0x02 != 0 {
                guard p < g.count else { return nil }
                let d = Int(g[p]); p += 1
                x += (f & 0x10) != 0 ? d : -d
            } else if f & 0x10 == 0 {
                guard p + 2 <= g.count else { return nil }
                x += SamaeFontBytes.i16(g, p); p += 2
            }
            o.xs.append(Double(x))
        }
        var y = 0
        for f in flags {
            if f & 0x04 != 0 {
                guard p < g.count else { return nil }
                let d = Int(g[p]); p += 1
                y += (f & 0x20) != 0 ? d : -d
            } else if f & 0x20 == 0 {
                guard p + 2 <= g.count else { return nil }
                y += SamaeFontBytes.i16(g, p); p += 2
            }
            o.ys.append(Double(y))
            o.on.append(f & 0x01 != 0)
        }
        return o
    }

    /// Number of components of a composite glyph (0 for simple glyphs).
    static func componentCount(_ g: [UInt8]) -> Int {
        guard g.count >= 10, SamaeFontBytes.i16(g, 0) < 0 else { return 0 }
        var n = 0
        var p = 10
        while p + 4 <= g.count {
            let flags = SamaeFontBytes.u16(g, p)
            n += 1
            p += 4 + ((flags & 0x0001) != 0 ? 4 : 2)
            if flags & 0x0008 != 0 { p += 2 } else if flags & 0x0040 != 0 { p += 4 } else if flags & 0x0080 != 0 { p += 8 }
            if flags & 0x0020 == 0 { break }
        }
        return n
    }

    /// Points a gvar entry for this glyph covers, phantom points included.
    static func variationPointCount(_ g: [UInt8]) -> Int {
        guard g.count >= 10 else { return 4 }
        let contours = SamaeFontBytes.i16(g, 0)
        if contours < 0 { return componentCount(g) + 4 }
        if contours == 0 { return 4 }
        return SamaeFontBytes.u16(g, 10 + (contours - 1) * 2) + 1 + 4
    }

    /// Outline of any glyph, composites resolved recursively into contours.
    static func flatten(_ glyph: (Int) -> [UInt8], _ gid: Int, depth: Int = 0) -> SamaeGlyphOutline? {
        let g = glyph(gid)
        if g.isEmpty { return SamaeGlyphOutline() }
        guard g.count >= 10 else { return nil }
        if SamaeFontBytes.i16(g, 0) >= 0 { return parseSimple(g) }
        guard depth < 8 else { return nil }
        var acc = SamaeGlyphOutline()
        var p = 10
        while p + 4 <= g.count {
            let flags = SamaeFontBytes.u16(g, p)
            let child = SamaeFontBytes.u16(g, p + 2)
            p += 4
            var arg1 = 0, arg2 = 0
            let xy = flags & 0x0002 != 0
            if flags & 0x0001 != 0 {
                guard p + 4 <= g.count else { return nil }
                arg1 = xy ? SamaeFontBytes.i16(g, p) : SamaeFontBytes.u16(g, p)
                arg2 = xy ? SamaeFontBytes.i16(g, p + 2) : SamaeFontBytes.u16(g, p + 2)
                p += 4
            } else {
                guard p + 2 <= g.count else { return nil }
                arg1 = xy ? Int(Int8(bitPattern: g[p])) : Int(g[p])
                arg2 = xy ? Int(Int8(bitPattern: g[p + 1])) : Int(g[p + 1])
                p += 2
            }
            var a = 1.0, b = 0.0, c = 0.0, d = 1.0
            if flags & 0x0008 != 0 {
                a = SamaeFontBytes.f2dot14(g, p); d = a; p += 2
            } else if flags & 0x0040 != 0 {
                a = SamaeFontBytes.f2dot14(g, p); d = SamaeFontBytes.f2dot14(g, p + 2); p += 4
            } else if flags & 0x0080 != 0 {
                a = SamaeFontBytes.f2dot14(g, p); b = SamaeFontBytes.f2dot14(g, p + 2)
                c = SamaeFontBytes.f2dot14(g, p + 4); d = SamaeFontBytes.f2dot14(g, p + 6); p += 8
            }
            guard var part = flatten(glyph, child, depth: depth + 1) else { return nil }
            for i in 0..<part.count {
                let x = part.xs[i], y = part.ys[i]
                part.xs[i] = a * x + c * y
                part.ys[i] = b * x + d * y
            }
            var dx = 0.0, dy = 0.0
            if xy {
                dx = Double(arg1); dy = Double(arg2)
            } else if arg1 < acc.count && arg2 < part.count {
                dx = acc.xs[arg1] - part.xs[arg2]
                dy = acc.ys[arg1] - part.ys[arg2]
            }
            let base = acc.count
            acc.xs += part.xs.map { $0 + dx }
            acc.ys += part.ys.map { $0 + dy }
            acc.on += part.on
            acc.endPts += part.endPts.map { $0 + base }
            if flags & 0x0020 == 0 { break }
        }
        return acc
    }

    /// A simple glyph without instructions, 4-byte padded ([] for no contours).
    static func encode(_ o: SamaeGlyphOutline) -> [UInt8] {
        let n = o.count
        guard n > 0, !o.endPts.isEmpty, o.endPts.last == n - 1 else { return [] }
        let clamp = { (v: Double) in max(-32768, min(32767, Int(v.rounded()))) }
        let xs = o.xs.map(clamp), ys = o.ys.map(clamp)
        var out: [UInt8] = []
        SamaeFontBytes.app16(&out, o.endPts.count)
        SamaeFontBytes.app16(&out, xs.min()!); SamaeFontBytes.app16(&out, ys.min()!)
        SamaeFontBytes.app16(&out, xs.max()!); SamaeFontBytes.app16(&out, ys.max()!)
        for e in o.endPts { SamaeFontBytes.app16(&out, e) }
        SamaeFontBytes.app16(&out, 0) // no instructions
        var flags: [UInt8] = []
        var xb: [UInt8] = [], yb: [UInt8] = []
        var px = 0, py = 0
        for i in 0..<n {
            var f: UInt8 = o.on[i] ? 0x01 : 0
            let dx = xs[i] - px, dy = ys[i] - py
            px = xs[i]; py = ys[i]
            if dx == 0 { f |= 0x10 } else if abs(dx) <= 255 {
                f |= 0x02; if dx > 0 { f |= 0x10 }; xb.append(UInt8(abs(dx)))
            } else { SamaeFontBytes.app16(&xb, dx) }
            if dy == 0 { f |= 0x20 } else if abs(dy) <= 255 {
                f |= 0x04; if dy > 0 { f |= 0x20 }; yb.append(UInt8(abs(dy)))
            } else { SamaeFontBytes.app16(&yb, dy) }
            flags.append(f)
        }
        var i = 0
        while i < flags.count {
            var run = 1
            while i + run < flags.count && flags[i + run] == flags[i] && run < 256 { run += 1 }
            if run > 1 {
                out.append(flags[i] | 0x08); out.append(UInt8(run - 1))
            } else {
                out.append(flags[i])
            }
            i += run
        }
        out += xb
        out += yb
        while out.count % 4 != 0 { out.append(0) }
        return out
    }
}

// MARK: - Glyph variations (gvar)

struct SamaeGlyphTupleVariation {
    var peak: [Double]
    var start: [Double]?
    var end: [Double]?
    /// Point indices the deltas apply to; nil = every point (incl. phantoms).
    var points: [Int]?
    var dx: [Int]
    var dy: [Int]

    func involves(_ axis: Int) -> Bool { axis < peak.count && peak[axis] != 0 }

    func scaled(_ s: Double) -> SamaeGlyphTupleVariation {
        var t = self
        t.dx = dx.map { Int((Double($0) * s).rounded()) }
        t.dy = dy.map { Int((Double($0) * s).rounded()) }
        return t
    }
}

struct SamaeGvarTable {
    var axisCount: Int
    var sharedTuples: [[Double]]
    var blobs: [[UInt8]]

    static func parse(_ t: [UInt8]?) -> SamaeGvarTable? {
        guard let t, t.count >= 20, SamaeFontBytes.u16(t, 0) == 1 else { return nil }
        let axisCount = SamaeFontBytes.u16(t, 4)
        let sharedCount = SamaeFontBytes.u16(t, 6)
        let sharedOffset = SamaeFontBytes.u32(t, 8)
        let glyphCount = SamaeFontBytes.u16(t, 12)
        let longOffsets = SamaeFontBytes.u16(t, 14) & 1 != 0
        let dataOffset = SamaeFontBytes.u32(t, 16)
        guard 20 + (glyphCount + 1) * (longOffsets ? 4 : 2) <= t.count,
              sharedOffset + sharedCount * axisCount * 2 <= t.count else { return nil }
        let offsets = (0...glyphCount).map { i in
            longOffsets ? SamaeFontBytes.u32(t, 20 + i * 4) : SamaeFontBytes.u16(t, 20 + i * 2) * 2
        }
        var blobs: [[UInt8]] = []
        blobs.reserveCapacity(glyphCount)
        for g in 0..<glyphCount {
            let a = dataOffset + offsets[g], b = dataOffset + offsets[g + 1]
            guard a <= b, b <= t.count else { return nil }
            blobs.append(Array(t[a..<b]))
        }
        let shared = (0..<sharedCount).map { k in
            (0..<axisCount).map { SamaeFontBytes.f2dot14(t, sharedOffset + (k * axisCount + $0) * 2) }
        }
        return SamaeGvarTable(axisCount: axisCount, sharedTuples: shared, blobs: blobs)
    }

    func serialize() -> [UInt8] {
        var shared: [UInt8] = []
        for tuple in sharedTuples { for v in tuple { SamaeFontBytes.appF2(&shared, v) } }
        let glyphCount = blobs.count
        let sharedOffset = 20 + (glyphCount + 1) * 4
        var dataOffset = sharedOffset + shared.count
        while dataOffset % 4 != 0 { dataOffset += 1 }
        var out: [UInt8] = []
        SamaeFontBytes.app16(&out, 1); SamaeFontBytes.app16(&out, 0)
        SamaeFontBytes.app16(&out, axisCount); SamaeFontBytes.app16(&out, sharedTuples.count)
        SamaeFontBytes.app32(&out, sharedOffset)
        SamaeFontBytes.app16(&out, glyphCount); SamaeFontBytes.app16(&out, 1) // long offsets
        SamaeFontBytes.app32(&out, dataOffset)
        var data: [UInt8] = []
        for blob in blobs {
            SamaeFontBytes.app32(&out, data.count)
            data += blob
            if data.count % 2 != 0 { data.append(0) }
        }
        SamaeFontBytes.app32(&out, data.count)
        out += shared
        while out.count < dataOffset { out.append(0) }
        return out + data
    }
}

enum SamaeGlyphVariations {
    /// Axes whose meaning is shared by SF-style fonts, so their deltas can be
    /// carried from one font to another.
    static let transferableAxes: Set<String> = ["wght", "wdth", "GRAD"]

    // MARK: Decode

    static func decode(_ b: [UInt8], axisCount: Int, shared: [[Double]], pointCount: Int) -> [SamaeGlyphTupleVariation]? {
        if b.count < 4 { return [] }
        let countField = SamaeFontBytes.u16(b, 0)
        let count = countField & 0x0FFF
        var header = 4
        var data = SamaeFontBytes.u16(b, 2)
        var sharedPoints: [Int]? = nil
        if countField & 0x8000 != 0 {
            guard let (pts, next) = readPoints(b, data) else { return nil }
            sharedPoints = pts
            data = next
        }
        var out: [SamaeGlyphTupleVariation] = []
        for _ in 0..<count {
            guard header + 4 <= b.count else { return nil }
            let size = SamaeFontBytes.u16(b, header)
            let index = SamaeFontBytes.u16(b, header + 2)
            header += 4
            var peak: [Double]
            if index & 0x8000 != 0 {
                guard header + axisCount * 2 <= b.count else { return nil }
                peak = (0..<axisCount).map { SamaeFontBytes.f2dot14(b, header + $0 * 2) }
                header += axisCount * 2
            } else {
                let k = index & 0x0FFF
                guard k < shared.count else { return nil }
                peak = shared[k]
            }
            var start: [Double]?, end: [Double]?
            if index & 0x4000 != 0 {
                guard header + axisCount * 4 <= b.count else { return nil }
                start = (0..<axisCount).map { SamaeFontBytes.f2dot14(b, header + $0 * 2) }
                header += axisCount * 2
                end = (0..<axisCount).map { SamaeFontBytes.f2dot14(b, header + $0 * 2) }
                header += axisCount * 2
            }
            let tupleEnd = data + size
            guard tupleEnd <= b.count else { return nil }
            var p = data
            var points = sharedPoints
            if index & 0x2000 != 0 {
                guard let (pts, next) = readPoints(b, p) else { return nil }
                points = pts
                p = next
            }
            let n = points?.count ?? pointCount
            guard let (dx, p2) = readDeltas(b, p, n), let (dy, p3) = readDeltas(b, p2, n), p3 <= tupleEnd else {
                return nil
            }
            if let pts = points, pts.contains(where: { $0 >= pointCount }) { return nil }
            out.append(SamaeGlyphTupleVariation(peak: peak, start: start, end: end, points: points, dx: dx, dy: dy))
            data = tupleEnd
        }
        return out
    }

    private static func readPoints(_ b: [UInt8], _ start: Int) -> ([Int]?, Int)? {
        var p = start
        guard p < b.count else { return nil }
        var count = Int(b[p]); p += 1
        if count == 0 { return (nil, p) }
        if count & 0x80 != 0 {
            guard p < b.count else { return nil }
            count = ((count & 0x7F) << 8) | Int(b[p]); p += 1
        }
        var points: [Int] = []
        var last = 0
        while points.count < count {
            guard p < b.count else { return nil }
            let control = Int(b[p]); p += 1
            let run = (control & 0x7F) + 1
            let words = control & 0x80 != 0
            for _ in 0..<run {
                if words {
                    guard p + 2 <= b.count else { return nil }
                    last += SamaeFontBytes.u16(b, p); p += 2
                } else {
                    guard p < b.count else { return nil }
                    last += Int(b[p]); p += 1
                }
                points.append(last)
            }
        }
        return (Array(points.prefix(count)), p)
    }

    private static func readDeltas(_ b: [UInt8], _ start: Int, _ count: Int) -> ([Int], Int)? {
        var p = start
        var out: [Int] = []
        out.reserveCapacity(count)
        while out.count < count {
            guard p < b.count else { return nil }
            let control = Int(b[p]); p += 1
            let run = (control & 0x3F) + 1
            if control & 0x80 != 0 {
                out += [Int](repeating: 0, count: run)
            } else if control & 0x40 != 0 {
                guard p + run * 2 <= b.count else { return nil }
                for k in 0..<run { out.append(SamaeFontBytes.i16(b, p + k * 2)) }
                p += run * 2
            } else {
                guard p + run <= b.count else { return nil }
                for k in 0..<run { out.append(Int(Int8(bitPattern: b[p + k]))) }
                p += run
            }
        }
        return (Array(out.prefix(count)), p)
    }

    // MARK: Encode

    /// GlyphVariationData for `tuples` (embedded peaks, private point numbers).
    static func encode(_ tuples: [SamaeGlyphTupleVariation], axisCount: Int) -> [UInt8] {
        let kept = tuples.filter { !$0.dx.isEmpty && $0.peak.count == axisCount }
        guard !kept.isEmpty else { return [] }
        var headers: [UInt8] = []
        var serialized: [UInt8] = []
        for t in kept {
            var body = packPoints(t.points)
            body += packDeltas(t.dx)
            body += packDeltas(t.dy)
            var index = 0x8000 | 0x2000
            if t.start != nil && t.end != nil { index |= 0x4000 }
            SamaeFontBytes.app16(&headers, body.count)
            SamaeFontBytes.app16(&headers, index)
            for v in t.peak { SamaeFontBytes.appF2(&headers, v) }
            if let s = t.start, let e = t.end {
                for v in s { SamaeFontBytes.appF2(&headers, v) }
                for v in e { SamaeFontBytes.appF2(&headers, v) }
            }
            serialized += body
        }
        var out: [UInt8] = []
        SamaeFontBytes.app16(&out, kept.count)
        SamaeFontBytes.app16(&out, 4 + headers.count)
        out += headers
        out += serialized
        if out.count % 2 != 0 { out.append(0) }
        return out
    }

    private static func packPoints(_ points: [Int]?) -> [UInt8] {
        guard let points, !points.isEmpty else { return [0] }
        var out: [UInt8] = []
        if points.count < 0x80 {
            out.append(UInt8(points.count))
        } else {
            out.append(UInt8(0x80 | (points.count >> 8))); out.append(UInt8(points.count & 0xFF))
        }
        var deltas: [Int] = []
        var last = 0
        for p in points { deltas.append(p - last); last = p }
        var i = 0
        while i < deltas.count {
            let words = deltas[i] > 255
            var run = 1
            while i + run < deltas.count && run < 128 && (deltas[i + run] > 255) == words { run += 1 }
            out.append(UInt8((words ? 0x80 : 0) | (run - 1)))
            for k in i..<(i + run) {
                if words { SamaeFontBytes.app16(&out, deltas[k]) } else { out.append(UInt8(deltas[k])) }
            }
            i += run
        }
        return out
    }

    private static func packDeltas(_ values: [Int]) -> [UInt8] {
        var out: [UInt8] = []
        var i = 0
        let fitsByte = { (v: Int) in v >= -128 && v <= 127 }
        while i < values.count {
            var run = 1
            if values[i] == 0 {
                while i + run < values.count && run < 64 && values[i + run] == 0 { run += 1 }
                out.append(UInt8(0x80 | (run - 1)))
            } else if fitsByte(values[i]) {
                while i + run < values.count && run < 64 && values[i + run] != 0 && fitsByte(values[i + run]) { run += 1 }
                out.append(UInt8(run - 1))
                for k in i..<(i + run) { out.append(UInt8(bitPattern: Int8(values[k]))) }
            } else {
                while i + run < values.count && run < 64 && !fitsByte(values[i + run]) { run += 1 }
                out.append(UInt8(0x40 | (run - 1)))
                for k in i..<(i + run) { SamaeFontBytes.app16(&out, max(-32768, min(32767, values[k]))) }
            }
            i += run
        }
        return out
    }

    // MARK: Transfer

    /// Re-express `tuples` (from a font with `src` axes) for a font with `dst`
    /// axes. Tuples on axes the target lacks, or outside the target's range,
    /// are dropped (that equals evaluating them at the axis default).
    static func remap(_ tuples: [SamaeGlyphTupleVariation], from src: [SamaeFontAxis], to dst: [SamaeFontAxis],
                      allowed: Set<String> = transferableAxes) -> [SamaeGlyphTupleVariation] {
        var out: [SamaeGlyphTupleVariation] = []
        tupleLoop: for t in tuples {
            var peak = [Double](repeating: 0, count: dst.count)
            var start = peak, end = peak
            var participates = false
            for (i, axis) in src.enumerated() where i < t.peak.count {
                let p = t.peak[i]
                if p == 0 { continue }
                guard allowed.contains(axis.tag), let j = dst.firstIndex(where: { $0.tag == axis.tag }) else {
                    continue tupleLoop
                }
                if p > 0 && dst[j].max <= dst[j].def { continue tupleLoop }
                if p < 0 && dst[j].min >= dst[j].def { continue tupleLoop }
                peak[j] = p
                if let s = t.start, let e = t.end, i < s.count, i < e.count {
                    start[j] = s[i]; end[j] = e[i]
                } else {
                    start[j] = min(0, p); end[j] = max(0, p)
                }
                participates = true
            }
            guard participates else { continue }
            out.append(SamaeGlyphTupleVariation(peak: peak, start: t.start == nil ? nil : start,
                                      end: t.end == nil ? nil : end,
                                      points: t.points, dx: t.dx, dy: t.dy))
        }
        return out
    }

    // MARK: Weight synthesis

    /// Per-side outline offset (font units) at the wght axis extremes.
    /// `reference` (the font's "0" as written) limits the bold side so the
    /// counters stay open, and the light side so stems keep some ink.
    static func weightRamp(_ axis: SamaeFontAxis, upm: Double, reference: SamaeGlyphOutline? = nil) -> (bold: Double, thin: Double) {
        let span = axis.max - axis.min
        guard span > 0 else { return (0, 0) }
        let unit = span >= 100 ? 1.0 : 999.0 / span // non-CSS axes (e.g. 0...2)
        var bold = min(0.045 * upm, (axis.max - axis.def) * unit * 0.00008 * upm)
        var thin = min(0.025 * upm, (axis.def - axis.min) * unit * 0.00007 * upm)
        if let r = reference, let profile = strokeProfile(r) {
            // Heavy fonts get less: stems end near 0.21 em (about SF Black).
            bold = min(bold, max(0.008 * upm, (0.21 * upm - profile.stem) / 2))
            if let counter = profile.counter { bold = min(bold, 0.2 * counter) }
            thin = min(thin, 0.3 * profile.stem)
        }
        return (max(0, bold), max(0, thin))
    }

    /// Stem and counter widths where a horizontal line through the middle of
    /// the outline crosses it (curves sampled, so off-curve points count right).
    static func strokeProfile(_ o: SamaeGlyphOutline) -> (stem: Double, counter: Double?)? {
        guard o.count > 2 else { return nil }
        let midY = (o.yMin + o.yMax) / 2 + 0.5
        var crossings: [Double] = []
        var start = 0
        for e in o.endPts {
            guard e >= start, e < o.count else { break }
            let n = e - start + 1
            defer { start = e + 1 }
            guard n >= 2 else { continue }
            // Walk the contour as on-curve points and quadratic controls.
            var poly: [(Double, Double)] = []
            let first = (0..<n).first { o.on[start + $0] } ?? 0
            func pt(_ k: Int) -> (Double, Double, Bool) {
                let i = start + (first + k) % n
                return (o.xs[i], o.ys[i], o.on[i])
            }
            var cur: (Double, Double)
            let p0 = pt(0)
            cur = p0.2 ? (p0.0, p0.1) : ((p0.0 + pt(n - 1).0) / 2, (p0.1 + pt(n - 1).1) / 2)
            poly.append(cur)
            var k = 1
            while k <= n {
                let p = pt(k)
                if p.2 {
                    cur = (p.0, p.1); poly.append(cur); k += 1
                } else {
                    let q = pt(k + 1)
                    let end = q.2 ? (q.0, q.1) : ((p.0 + q.0) / 2, (p.1 + q.1) / 2)
                    for step in 1...8 {
                        let t = Double(step) / 8, u = 1 - t
                        poly.append((u * u * cur.0 + 2 * u * t * p.0 + t * t * end.0,
                                     u * u * cur.1 + 2 * u * t * p.1 + t * t * end.1))
                    }
                    cur = end
                    k += q.2 ? 2 : 1
                }
            }
            for i in 0..<(poly.count - 1) {
                let (x1, y1) = poly[i], (x2, y2) = poly[i + 1]
                if (y1 < midY) != (y2 < midY) {
                    crossings.append(x1 + (midY - y1) * (x2 - x1) / (y2 - y1))
                }
            }
        }
        crossings.sort()
        guard crossings.count >= 2 else { return nil }
        if crossings.count >= 4 {
            return (min(crossings[1] - crossings[0], crossings[3] - crossings[2]), crossings[2] - crossings[1])
        }
        return (crossings[1] - crossings[0], nil)
    }

    /// Deltas that move every outline point `amount` units away from the ink
    /// (positive = bolder), keep the left side bearing and widen the advance.
    static func emboldenDeltas(_ o: SamaeGlyphOutline, amount: Double) -> (dx: [Int], dy: [Int]) {
        let n = o.count
        var area = 0.0
        var start = 0
        for e in o.endPts {
            guard e >= start, e < n else { break }
            for i in start...e {
                let j = i == e ? start : i + 1
                area += o.xs[i] * o.ys[j] - o.xs[j] * o.ys[i]
            }
            start = e + 1
        }
        // TrueType draws outer contours clockwise (negative area): the left of
        // the travel direction is then away from the ink.
        let side: Double = area <= 0 ? 1 : -1
        var dx = [Double](repeating: amount, count: n)
        var dy = [Double](repeating: 0, count: n)
        start = 0
        for e in o.endPts {
            guard e >= start, e < n else { break }
            if e - start + 1 >= 3 {
                for i in start...e {
                    let prev = i == start ? e : i - 1
                    let next = i == e ? start : i + 1
                    var ux = o.xs[i] - o.xs[prev], uy = o.ys[i] - o.ys[prev]
                    var vx = o.xs[next] - o.xs[i], vy = o.ys[next] - o.ys[i]
                    let lu = (ux * ux + uy * uy).squareRoot(), lv = (vx * vx + vy * vy).squareRoot()
                    if lu == 0 && lv == 0 { continue }
                    if lu == 0 { ux = vx / lv; uy = vy / lv } else { ux /= lu; uy /= lu }
                    if lv == 0 { vx = ux; vy = uy } else { vx /= lv; vy /= lv }
                    let n1x = -uy, n1y = ux, n2x = -vy, n2y = vx
                    let dot = n1x * n2x + n1y * n2y
                    let k = 1 / max(1 + dot, 0.5)
                    dx[i] += side * amount * (n1x + n2x) * k
                    dy[i] += side * amount * (n1y + n2y) * k
                }
            }
            start = e + 1
        }
        let round = { (v: Double) in Int(v.rounded()) }
        return (dx.map(round) + [0, round(2 * amount), 0, 0], dy.map(round) + [0, 0, 0, 0])
    }

    /// Bold (wght max) and light (wght min) tuples for a glyph, or [] when the
    /// target has no wght axis. `outline` nil = composite with `components`.
    static func synthesizeWeight(outline: SamaeGlyphOutline?, components: Int, axes: [SamaeFontAxis],
                                 upm: Double, reference: SamaeGlyphOutline? = nil) -> [SamaeGlyphTupleVariation] {
        guard let w = axes.firstIndex(where: { $0.tag == "wght" }) else { return [] }
        let ramp = weightRamp(axes[w], upm: upm, reference: reference)
        var out: [SamaeGlyphTupleVariation] = []
        for (peakValue, amount) in [(1.0, ramp.bold), (-1.0, -ramp.thin)] where amount != 0 {
            var peak = [Double](repeating: 0, count: axes.count)
            peak[w] = peakValue
            if let o = outline {
                guard o.count > 0 else { continue } // empty glyph (space): nothing to thicken
                let d = emboldenDeltas(o, amount: amount)
                out.append(SamaeGlyphTupleVariation(peak: peak, points: nil, dx: d.dx, dy: d.dy))
            } else {
                // Composite: its components vary themselves; widen the advance.
                out.append(SamaeGlyphTupleVariation(peak: peak, points: [components + 1],
                                          dx: [Int((2 * amount).rounded())], dy: [0]))
            }
        }
        return out
    }

    /// Variations of source glyph bytes `g` carried to a target with `dst`
    /// axes, scaled by `scale`; weight is synthesized when the source has no
    /// usable wght variation. `outline` is the glyph as it will be written.
    static func variations(forSource g: [UInt8], sourceTuples: [SamaeGlyphTupleVariation]?, srcAxes: [SamaeFontAxis],
                           dst: [SamaeFontAxis], scale: Double, outline: SamaeGlyphOutline?, components: Int,
                           targetUPM: Double, reference: SamaeGlyphOutline? = nil) -> [SamaeGlyphTupleVariation] {
        var tuples: [SamaeGlyphTupleVariation] = []
        if let source = sourceTuples {
            tuples = remap(source, from: srcAxes, to: dst).map { scale == 1 ? $0 : $0.scaled(scale) }
        }
        if let w = dst.firstIndex(where: { $0.tag == "wght" }), !tuples.contains(where: { $0.involves(w) }) {
            tuples += synthesizeWeight(outline: outline, components: components, axes: dst,
                                       upm: targetUPM, reference: reference)
        }
        return tuples
    }
}

// MARK: - Lock-screen clock font

/// Builds the lock-screen clock collection (ADTNumeric.ttc on iOS 27: one face
/// per clock style, nothing but the clock uses it) from the font being applied.
///
/// The device's own collection is kept as the frame: every face keeps its
/// names, axes, cmap and metrics, and only the outlines of the characters both
/// fonts have (digits, colon, …) are replaced with the source's, scaled to the
/// face's figure height. The source's real weight/width variations are carried
/// over; a static source gets a synthesized weight axis. Layout and variation
/// tables that would act on the old outlines (GSUB/GPOS/GDEF/HVAR/VVAR) are
/// dropped. The result is never larger than the original and is zero-padded.
enum SamaeClockFontBuilder {
    static let candidatePaths = [
        "/System/Library/Fonts/Core/ADTNumeric.ttc",
        "/System/Library/Fonts/CoreAddition/ADTNumeric.ttc",
    ]

    enum BuildError: Error, CustomStringConvertible {
        case unreadableSource, notTrueType, unreadableTemplate, noDigits, tooLarge(Int, Int)
        var description: String {
            switch self {
            case .unreadableSource: return "the font is not a readable TrueType/OpenType font"
            case .notTrueType: return "the font has no TrueType outlines (glyf); CFF fonts are not supported"
            case .unreadableTemplate: return "the original clock font could not be read"
            case .noDigits: return "no clock face shares digits with the font"
            case .tooLarge(let size, let limit): return "clock font is \(size) bytes, the original only has \(limit)"
            }
        }
    }

    /// Characters swapped: ASCII (the clock draws digits and separators) and
    /// the Latin minus / dashes / spaces. Other numeral systems stay stock.
    static let characters: [UInt32] =
        Array(0x20...0x7E).map(UInt32.init) + [0xA0, 0x2007, 0x2009, 0x2013, 0x2212, 0x2236]

    private static let droppedTables: Set<String> =
        ["GSUB", "GPOS", "GDEF", "HVAR", "VVAR", "hdmx", "LTSH", "VDMX", "kern", "kerx", "morx"]

    private struct Source {
        let cmap: [Int: Int]
        let glyf: [UInt8]
        let loca: [UInt8]
        let longLoca: Bool
        let numGlyphs: Int
        let hmtx: [UInt8]
        let metricsCount: Int
        let axes: [SamaeFontAxis]
        let gvar: SamaeGvarTable?

        func bytes(_ gid: Int) -> [UInt8] {
            guard gid < numGlyphs else { return [] }
            let start = longLoca ? SamaeFontBytes.u32(loca, gid * 4) : SamaeFontBytes.u16(loca, gid * 2) * 2
            let end = longLoca ? SamaeFontBytes.u32(loca, gid * 4 + 4) : SamaeFontBytes.u16(loca, gid * 2 + 2) * 2
            guard start < end, end <= glyf.count else { return [] }
            return Array(glyf[start..<end])
        }
        func advance(_ gid: Int) -> Int {
            SamaeFontBytes.u16(hmtx, (gid < metricsCount ? gid : metricsCount - 1) * 4)
        }
    }

    static func build(source: Data, template: Data) -> Result<Data, BuildError> {
        let src = [UInt8](source)
        let tpl = [UInt8](template)
        guard let s = SamaeFontBytes.tables(src) else { return .failure(.unreadableSource) }
        guard let sGlyf = s["glyf"], let sLoca = s["loca"] else { return .failure(.notTrueType) }
        guard let sHead = s["head"], sHead.count >= 54, let sMaxp = s["maxp"], sMaxp.count >= 6,
              let sHhea = s["hhea"], sHhea.count >= 36, let sHmtx = s["hmtx"], let sCmap = s["cmap"] else {
            return .failure(.unreadableSource)
        }
        var cmap: [Int: Int] = [:]
        for (cp, gid) in SamaeFontBytes.cmapLookup(sCmap, characters) { cmap[Int(cp)] = gid }
        let axes = SamaeFontAxis.parse(fvar: s["fvar"])
        let source = Source(
            cmap: cmap, glyf: sGlyf, loca: sLoca, longLoca: SamaeFontBytes.i16(sHead, 50) != 0,
            numGlyphs: SamaeFontBytes.u16(sMaxp, 4), hmtx: sHmtx, metricsCount: max(1, SamaeFontBytes.u16(sHhea, 34)),
            axes: axes, gvar: axes.isEmpty ? nil : SamaeGvarTable.parse(s["gvar"])
        )
        guard source.cmap[0x30] != nil else { return .failure(.noDigits) }

        guard SamaeFontBytes.u32(tpl, 0) == 0x74746366 else { return .failure(.unreadableTemplate) }
        let faceCount = SamaeFontBytes.u32(tpl, 8)
        guard faceCount > 0, faceCount < 256, 12 + faceCount * 4 <= tpl.count else {
            return .failure(.unreadableTemplate)
        }
        var originals: [(version: Int, tables: [String: [UInt8]])] = []
        for i in 0..<faceCount {
            let base = SamaeFontBytes.u32(tpl, 12 + i * 4)
            guard let records = SamaeFontBytes.directory(tpl, base: base) else { return .failure(.unreadableTemplate) }
            var tables: [String: [UInt8]] = [:]
            for r in records { tables[r.tag] = Array(tpl[r.offset..<(r.offset + r.length)]) }
            originals.append((SamaeFontBytes.u32(tpl, base), tables))
        }

        var last: BuildError = .noDigits
        for withVariations in [true, false] {
            var faces: [(Int, [String: [UInt8]])] = []
            var grafted = 0
            for face in originals {
                if let rebuilt = graft(face.tables, source: source, variations: withVariations) {
                    faces.append((face.version, rebuilt))
                    grafted += 1
                } else {
                    faces.append((face.version, face.tables))
                }
            }
            guard grafted > 0 else { return .failure(.noDigits) }
            let out = collection(faces)
            if out.count <= tpl.count {
                return .success(Data(out + [UInt8](repeating: 0, count: tpl.count - out.count)))
            }
            last = .tooLarge(out.count, tpl.count)
        }
        return .failure(last)
    }

    /// The face with the source outlines grafted in, or nil to keep it as is.
    private static func graft(_ face: [String: [UInt8]], source: Source, variations: Bool) -> [String: [UInt8]]? {
        guard let glyf = face["glyf"], let loca = face["loca"], let head = face["head"], head.count >= 54,
              let hhea = face["hhea"], hhea.count >= 36, let maxp = face["maxp"], maxp.count >= 6,
              let hmtx = face["hmtx"], let cmap = face["cmap"] else { return nil }
        let longLoca = SamaeFontBytes.i16(head, 50) != 0
        let numGlyphs = SamaeFontBytes.u16(maxp, 4)
        let metricsCount = max(1, SamaeFontBytes.u16(hhea, 34))
        guard numGlyphs > 0, hmtx.count >= metricsCount * 4 + (numGlyphs - metricsCount) * 2 else { return nil }
        let upm = Double(max(16, SamaeFontBytes.u16(head, 18)))

        func glyphBytes(_ gid: Int) -> [UInt8] {
            let start = longLoca ? SamaeFontBytes.u32(loca, gid * 4) : SamaeFontBytes.u16(loca, gid * 2) * 2
            let end = longLoca ? SamaeFontBytes.u32(loca, gid * 4 + 4) : SamaeFontBytes.u16(loca, gid * 2 + 2) * 2
            guard start < end, end <= glyf.count else { return [] }
            return Array(glyf[start..<end])
        }

        // Target glyph -> source glyph, first character wins.
        var swap: [Int: Int] = [:]
        var zeroTarget = 0
        for (cp, gid) in SamaeFontBytes.cmapLookup(cmap, characters) where gid < numGlyphs {
            guard let sg = source.cmap[Int(cp)], swap[gid] == nil else { continue }
            swap[gid] = sg
            if cp == 0x30 { zeroTarget = gid }
        }
        guard zeroTarget > 0, let zeroSource = source.cmap[0x30] else { return nil }

        var outlines: [Int: SamaeGlyphOutline] = [:]
        for (_, sg) in swap where outlines[sg] == nil {
            outlines[sg] = SamaeGlyphCodec.flatten(source.bytes, sg) ?? SamaeGlyphOutline()
        }
        guard let sourceZero = outlines[zeroSource], sourceZero.yMax > 0 else { return nil }
        let zeroBytes = glyphBytes(zeroTarget)
        let figureHeight = zeroBytes.count >= 10 ? Double(SamaeFontBytes.i16(zeroBytes, 8)) : 0.7 * upm
        var scale = (figureHeight > 0 ? figureHeight : 0.7 * upm) / sourceZero.yMax
        // Keep everything inside the face's line box.
        let ascent = Double(SamaeFontBytes.i16(hhea, 4)), descent = Double(SamaeFontBytes.i16(hhea, 6))
        let top = outlines.values.map(\.yMax).max() ?? 0
        let bottom = outlines.values.map(\.yMin).min() ?? 0
        if top > 0, ascent > 0 { scale = min(scale, ascent / top) }
        if bottom < 0, descent < 0 { scale = min(scale, descent / bottom) }
        guard scale > 0, scale.isFinite else { return nil }

        var newGlyphs: [Int: [UInt8]] = [:]
        var newAdvance: [Int: Int] = [:]
        var newLsb: [Int: Int] = [:]
        var newOutline: [Int: SamaeGlyphOutline] = [:]
        for (tg, sg) in swap {
            let o = (outlines[sg] ?? SamaeGlyphOutline()).scaled(scale)
            newGlyphs[tg] = SamaeGlyphCodec.encode(o)
            newAdvance[tg] = Int((Double(source.advance(sg)) * scale).rounded())
            newLsb[tg] = o.count > 0 ? Int(o.xMin) : 0
            newOutline[tg] = o
        }

        var tables = face
        for tag in droppedTables { tables.removeValue(forKey: tag) }

        // glyf + loca (long offsets)
        var newGlyf: [UInt8] = []
        var newLoca: [UInt8] = []
        var maxPoints = 0, maxContours = 0
        for gid in 0..<numGlyphs {
            SamaeFontBytes.app32(&newLoca, newGlyf.count)
            if let g = newGlyphs[gid] {
                newGlyf += g
                if let o = newOutline[gid] {
                    maxPoints = max(maxPoints, o.count); maxContours = max(maxContours, o.endPts.count)
                }
            } else {
                newGlyf += glyphBytes(gid)
                while newGlyf.count % 4 != 0 { newGlyf.append(0) }
            }
        }
        SamaeFontBytes.app32(&newLoca, newGlyf.count)
        tables["glyf"] = newGlyf
        tables["loca"] = newLoca

        // hmtx with one full metric per glyph
        var newHmtx: [UInt8] = []
        var advanceMax = 0
        for gid in 0..<numGlyphs {
            let advance = newAdvance[gid] ?? SamaeFontBytes.u16(hmtx, (gid < metricsCount ? gid : metricsCount - 1) * 4)
            let lsb = newLsb[gid] ?? (gid < metricsCount ? SamaeFontBytes.i16(hmtx, gid * 4 + 2)
                                      : SamaeFontBytes.i16(hmtx, metricsCount * 4 + (gid - metricsCount) * 2))
            SamaeFontBytes.app16(&newHmtx, advance); SamaeFontBytes.app16(&newHmtx, lsb)
            advanceMax = max(advanceMax, advance)
        }
        tables["hmtx"] = newHmtx
        var newHhea = Array(hhea[0..<36])
        SamaeFontBytes.put16(&newHhea, 10, max(SamaeFontBytes.u16(hhea, 10), advanceMax))
        SamaeFontBytes.put16(&newHhea, 34, numGlyphs)
        tables["hhea"] = newHhea
        var newHead = Array(head[0..<54])
        SamaeFontBytes.put32(&newHead, 8, 0)
        SamaeFontBytes.put16(&newHead, 50, 1)
        tables["head"] = newHead
        var newMaxp = maxp
        if newMaxp.count >= 32 && SamaeFontBytes.u32(maxp, 0) == 0x00010000 {
            SamaeFontBytes.put16(&newMaxp, 6, max(SamaeFontBytes.u16(maxp, 6), maxPoints))
            SamaeFontBytes.put16(&newMaxp, 8, max(SamaeFontBytes.u16(maxp, 8), maxContours))
        }
        tables["maxp"] = newMaxp

        // gvar: keep the stock variations of untouched glyphs, give swapped
        // glyphs the source's (or synthesized) variations.
        let faceAxes = SamaeFontAxis.parse(fvar: face["fvar"])
        if !faceAxes.isEmpty {
            var gvar = SamaeGvarTable.parse(face["gvar"])
                ?? SamaeGvarTable(axisCount: faceAxes.count, sharedTuples: [],
                             blobs: [[UInt8]](repeating: [], count: numGlyphs))
            if gvar.axisCount != faceAxes.count || gvar.blobs.count != numGlyphs {
                gvar = SamaeGvarTable(axisCount: faceAxes.count, sharedTuples: [],
                                 blobs: [[UInt8]](repeating: [], count: numGlyphs))
            }
            for (tg, sg) in swap {
                guard variations else { gvar.blobs[tg] = []; continue }
                let sBytes = source.bytes(sg)
                let simple = sBytes.count < 10 || SamaeFontBytes.i16(sBytes, 0) >= 0
                var sourceTuples: [SamaeGlyphTupleVariation]?
                if simple, let sv = source.gvar, sg < sv.blobs.count {
                    sourceTuples = SamaeGlyphVariations.decode(
                        sv.blobs[sg], axisCount: sv.axisCount, shared: sv.sharedTuples,
                        pointCount: SamaeGlyphCodec.variationPointCount(sBytes))
                }
                let tuples = SamaeGlyphVariations.variations(
                    forSource: sBytes, sourceTuples: sourceTuples, srcAxes: source.axes, dst: faceAxes,
                    scale: scale, outline: newOutline[tg], components: 0, targetUPM: upm,
                    reference: newOutline[zeroTarget])
                gvar.blobs[tg] = SamaeGlyphVariations.encode(tuples, axisCount: faceAxes.count)
            }
            tables["gvar"] = gvar.serialize()
        }
        return tables
    }

    /// A TrueType collection of `faces`; identical tables are stored once.
    static func collection(_ faces: [(Int, [String: [UInt8]])]) -> [UInt8] {
        let sortedTags = faces.map { face in
            face.1.keys.sorted { Array($0.utf8).lexicographicallyPrecedes(Array($1.utf8)) }
        }
        let headerSize = 12 + faces.count * 4
        var directoryOffsets: [Int] = []
        var cursor = headerSize
        for tags in sortedTags {
            directoryOffsets.append(cursor)
            cursor += 12 + tags.count * 16
        }
        while cursor % 4 != 0 { cursor += 1 }
        var body: [UInt8] = []
        var placed: [[UInt8]: Int] = [:]
        var records: [[(String, Int, Int, Int)]] = []
        for (index, face) in faces.enumerated() {
            var faceRecords: [(String, Int, Int, Int)] = []
            for tag in sortedTags[index] {
                let table = face.1[tag]!
                let offset: Int
                if let existing = placed[table] {
                    offset = existing
                } else {
                    offset = cursor + body.count
                    placed[table] = offset
                    body += table
                    while body.count % 4 != 0 { body.append(0) }
                }
                faceRecords.append((tag, SamaeFontBytes.checksum(table), offset, table.count))
            }
            records.append(faceRecords)
        }
        var out: [UInt8] = []
        SamaeFontBytes.app32(&out, 0x74746366)
        SamaeFontBytes.app32(&out, 0x00010000)
        SamaeFontBytes.app32(&out, faces.count)
        for offset in directoryOffsets { SamaeFontBytes.app32(&out, offset) }
        for (index, face) in faces.enumerated() {
            let count = records[index].count
            var power = 1, log = 0
            while power * 2 <= count { power *= 2; log += 1 }
            SamaeFontBytes.app32(&out, face.0)
            SamaeFontBytes.app16(&out, count); SamaeFontBytes.app16(&out, power * 16)
            SamaeFontBytes.app16(&out, log); SamaeFontBytes.app16(&out, count * 16 - power * 16)
            for r in records[index] {
                out += Array(r.0.utf8)
                SamaeFontBytes.app32(&out, r.1); SamaeFontBytes.app32(&out, r.2); SamaeFontBytes.app32(&out, r.3)
            }
        }
        while out.count < cursor { out.append(0) }
        return out + body
    }
}
