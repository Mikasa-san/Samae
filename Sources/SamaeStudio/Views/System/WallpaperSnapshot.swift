// SPDX-License-Identifier: GPL-3.0-only

import Compression
import CoreGraphics
import Metal
import Photos
import SwiftUI
import UIKit

private enum SnapshotSide: String, CaseIterable, Identifiable, Sendable {
    case lock, home

    var id: Self { self }
    var title: String { self == .lock ? L("Lock Screen") : L("Home Screen") }
    var suffix: String { "-\(rawValue).atx" }
}

struct WallpaperSnapshotView: View {
    let poster: SystemPosterRecord
    @State private var side: SnapshotSide = .lock
    @State private var reading = false
    @State private var saving = false
    @State private var images: [SnapshotSide: Data] = [:]
    @State private var message: String?

    var body: some View {
        List {
            Section {
                ToolRow(icon: poster.symbolName, tint: .indigo, title: poster.title, detail: poster.sectionTitle)
                LabeledContent(L("UUID")) {
                    Text(poster.uuid)
                        .font(.caption.monospaced())
                        .textSelection(.enabled)
                }
                Button(L("Copy UUID"), systemImage: "doc.on.doc") {
                    UIPasteboard.general.string = poster.uuid
                    SamaeHaptics.notify(.success)
                }
            }
            .themedCard()

            Section {
                if !images.isEmpty {
                    Picker(L("Screen"), selection: $side) {
                        ForEach(SnapshotSide.allCases) { side in Text(side.title).tag(side) }
                    }
                    .pickerStyle(.segmented)

                    if let data = images[side], let image = UIImage(data: data) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 370, maxHeight: 460)
                            .frame(maxWidth: .infinity)
                            .clipShape(.rect(cornerRadius: 20))
                            .padding(.vertical, 8)
                            .accessibilityLabel(side.title)
                        Button(L("Save to Photos"), systemImage: "square.and.arrow.down") {
                            save(data)
                        }
                        .disabled(reading || saving)
                    } else {
                        Text(L("No snapshot for this screen.")).foregroundStyle(.secondary)
                    }
                }
                if images.isEmpty, let data = poster.previewJPEG, let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 240, maxHeight: 250)
                        .frame(maxWidth: .infinity)
                        .clipShape(.rect(cornerRadius: 16))
                        .padding(.vertical, 8)
                        .accessibilityLabel(L("Wallpaper artwork"))
                }
                if reading || saving {
                    ProgressView(reading ? L("Preparing snapshots…") : L("Saving image…"))
                } else if images.isEmpty && message == nil {
                    Text(L("No snapshots found for this wallpaper."))
                        .foregroundStyle(.secondary)
                }
                if let message {
                    Text(message).font(.footnote).foregroundStyle(.secondary)
                }
                Button(L("Refresh"), systemImage: "arrow.clockwise") { load() }
                    .disabled(reading || saving)
            } header: {
                Text(L("Snapshot"))
            }
            .themedCard()
        }
        .navigationTitle(poster.title)
        .navigationBarTitleDisplayMode(.inline)
        .samaeScreen()
        .task(id: poster.id) { load() }
    }

    private func load() {
        guard !reading else { return }
        reading = true
        message = nil
        images = [:]
        let path = poster.bundlePath
        Task {
            defer { reading = false }
            let result = await Task.detached(priority: .userInitiated) {
                WallpaperSnapshot.read(bundlePath: path)
            }.value
            images = result.images
            side = images[.lock] != nil ? .lock : .home
            if result.failed {
                message = L("Some snapshots couldn’t be read or decoded.")
            }
        }
    }

    private func save(_ data: Data) {
        guard !saving else { return }
        saving = true
        message = nil
        Task {
            defer { saving = false }
            let authorization = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
            guard authorization == .authorized || authorization == .limited else {
                message = L("Allow Photos access in Settings to save this image.")
                return
            }
            do {
                try await PHPhotoLibrary.shared().performChanges {
                    let request = PHAssetCreationRequest.forAsset()
                    request.addResource(with: .photo, data: data, options: nil)
                }
                message = L("Image saved to Photos.")
            } catch {
                message = error.localizedDescription
            }
        }
    }
}

private enum WallpaperSnapshot {
    static func read(bundlePath: String) -> (images: [SnapshotSide: Data], failed: Bool) {
        guard !bundlePath.isEmpty else { return ([:], false) }
        let folder = URL(fileURLWithPath: bundlePath, isDirectory: true)
            .appendingPathComponent("versions/0", isDirectory: true)
        let files: [URL]
        do {
            files = try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil,
                                                               options: [.skipsHiddenFiles])
                .sorted { $0.lastPathComponent < $1.lastPathComponent }
        } catch {
            return ([:], !((error as? CocoaError)?.code == .fileReadNoSuchFile))
        }

        var images: [SnapshotSide: Data] = [:]
        var failures: Set<SnapshotSide> = []
        for file in files {
            guard let side = SnapshotSide.allCases.first(where: {
                file.lastPathComponent.lowercased().hasSuffix($0.suffix)
            }), images[side] == nil else { continue }
            do {
                let values = try file.resourceValues(forKeys: [.fileSizeKey, .isRegularFileKey, .isSymbolicLinkKey])
                guard values.isRegularFile == true, values.isSymbolicLink == false,
                      let size = values.fileSize, (1...32 * 1024 * 1024).contains(size) else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                let handle = try FileHandle(forReadingFrom: file)
                defer { try? handle.close() }
                guard let bytes = try handle.read(upToCount: size + 1), bytes.count == size else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                images[side] = try SnapshotATX.png(bytes)
                failures.remove(side)
            } catch {
                failures.insert(side)
            }
        }
        return (images, !failures.isEmpty)
    }
}

// ATX container framing and tile layout are documented by atx-core.
// https://docs.rs/atx-core/latest/atx_core/
enum SnapshotATX {
    private static let signature = Data([0x41, 0x41, 0x50, 0x4C, 0x0D, 0x0A, 0x1A, 0x0A])
    private static let blockBytes = 16
    private static let blockEdge = 4
    private static let tileBlocks = 32
    private static let tileEdge = blockEdge * tileBlocks

    static func png(_ bytes: Data) throws -> Data {
        let (width, height, tag, payload) = try parse(bytes)
        let tiled = tag != "LZFS"
        let edge = tiled ? tileEdge : blockEdge
        let blocksWide = ((width + edge - 1) / edge) * (edge / blockEdge)
        let blocksHigh = ((height + edge - 1) / edge) * (edge / blockEdge)
        let byteCount = blocksWide * blocksHigh * blockBytes
        let renderer = try Renderer()
        let pixels: Data
        if tiled {
            guard payload.count >= byteCount else { throw CocoaError(.fileReadCorruptFile) }
            let first = try renderer.decode(detile(payload, wide: blocksWide, high: blocksHigh, swapped: false),
                                            wide: blocksWide, high: blocksHigh, width: width, height: height)
            let second = try renderer.decode(detile(payload, wide: blocksWide, high: blocksHigh, swapped: true),
                                             wide: blocksWide, high: blocksHigh, width: width, height: height)
            pixels = seamScore(first, width, height) <= seamScore(second, width, height) ? first : second
        } else {
            // An extra byte lets the decoder distinguish exact output from truncation.
            var linear = Data(count: byteCount + 1)
            let count = linear.withUnsafeMutableBytes { dest in
                payload.withUnsafeBytes { src in
                    compression_decode_buffer(dest.bindMemory(to: UInt8.self).baseAddress!, byteCount + 1,
                                              src.bindMemory(to: UInt8.self).baseAddress!, payload.count, nil, COMPRESSION_LZFSE)
                }
            }
            guard count == byteCount else { throw CocoaError(.fileReadCorruptFile) }
            pixels = try renderer.decode(linear, wide: blocksWide, high: blocksHigh, width: width, height: height)
        }
        guard let provider = CGDataProvider(data: pixels as CFData),
              let colorSpace = CGColorSpace(name: CGColorSpace.sRGB),
              let image = CGImage(width: width, height: height, bitsPerComponent: 8, bitsPerPixel: 32,
                                  bytesPerRow: width * 4, space: colorSpace,
                                  bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.last.rawValue),
                                  provider: provider, decode: nil, shouldInterpolate: true, intent: .defaultIntent) else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return try ThemeImages.encoded(image)
    }

    private static func parse(_ bytes: Data) throws -> (Int, Int, String, Data) {
        guard bytes.starts(with: signature) else { throw CocoaError(.fileReadCorruptFile) }
        func word(at offset: Int) -> Int {
            bytes.withUnsafeBytes { Int(UInt32(littleEndian: $0.loadUnaligned(fromByteOffset: offset, as: UInt32.self))) }
        }
        var geometry: (Int, Int)?
        var texture: (String, Data)?
        var cursor = signature.count
        while cursor <= bytes.count - 8 {
            let size = word(at: cursor)
            let tag = String(decoding: bytes[cursor + 4..<cursor + 8], as: UTF8.self)
            let start = cursor + 8
            guard size <= bytes.count - start else { throw CocoaError(.fileReadCorruptFile) }
            let end = start + size
            if tag == "HEAD", size >= 0x54, geometry == nil {
                let width = word(at: start + 0x18)
                let height = word(at: start + 0x1C)
                let format = (word(at: start + 0x4C), word(at: start + 0x50))
                guard (1...8192).contains(width), (1...8192).contains(height),
                      width * height <= 16_000_000, [(3, 5), (1, 1), (3, 1)].contains(where: { $0 == format }) else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                geometry = (width, height)
            } else if ["astc", "ASTC", "LZFS"].contains(tag), size > 4, texture == nil {
                texture = (tag, bytes.subdata(in: start + 4..<end))
            }
            cursor = end
        }
        guard let (width, height) = geometry, let (tag, payload) = texture else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return (width, height, tag, payload)
    }

    private static func detile(_ src: Data, wide: Int, high: Int, swapped: Bool) -> Data {
        let tileOffsets = (0..<tileBlocks * tileBlocks).map { index in
            var x = 0
            var y = 0
            for bit in 0..<5 {
                x |= ((index >> (bit * 2)) & 1) << bit
                y |= ((index >> (bit * 2 + 1)) & 1) << bit
            }
            return swapped ? x * wide + y : y * wide + x
        }
        var linear = Data(count: wide * high * blockBytes)
        linear.withUnsafeMutableBytes { dest in
            src.withUnsafeBytes { source in
                var offset = 0
                for row in stride(from: 0, to: high, by: tileBlocks) {
                    for column in stride(from: 0, to: wide, by: tileBlocks) {
                        let tile = row * wide + column
                        for block in tileOffsets {
                            dest.baseAddress!.advanced(by: (tile + block) * blockBytes)
                                .copyMemory(from: source.baseAddress!.advanced(by: offset), byteCount: blockBytes)
                            offset += blockBytes
                        }
                    }
                }
            }
        }
        return linear
    }

    private static func seamScore(_ pixels: Data, _ width: Int, _ height: Int) -> Int {
        pixels.withUnsafeBytes { bytes in
            let rgba = bytes.bindMemory(to: UInt8.self)
            func luma(_ pixel: Int) -> Int {
                let offset = pixel * 4
                return Int(rgba[offset]) * 299 + Int(rgba[offset + 1]) * 587 + Int(rgba[offset + 2]) * 114
            }
            var score = 0
            for x in stride(from: tileEdge, to: width, by: tileEdge) {
                for y in 0..<height {
                    let i = y * width + x
                    score += abs(luma(i) - luma(i - 1))
                }
            }
            for y in stride(from: tileEdge, to: height, by: tileEdge) {
                for x in 0..<width {
                    let i = y * width + x
                    score += abs(luma(i) - luma(i - width))
                }
            }
            return score
        }
    }

    private struct Renderer {
        let device: MTLDevice
        let queue: MTLCommandQueue
        let pipeline: MTLComputePipelineState

        init() throws {
            guard let device = MTLCreateSystemDefaultDevice(), device.supportsFamily(.apple2),
                  let queue = device.makeCommandQueue() else { throw CocoaError(.fileReadUnsupportedScheme) }
            let library = try device.makeLibrary(source: """
                #include <metal_stdlib>
                using namespace metal;
                kernel void unpack(texture2d<float, access::sample> input [[texture(0)]],
                                   texture2d<float, access::write> output [[texture(1)]],
                                   uint2 p [[thread_position_in_grid]]) {
                    constexpr sampler nearest(coord::pixel, filter::nearest, address::clamp_to_edge);
                    output.write(input.sample(nearest, float2(p) + 0.5), p);
                }
                """, options: nil)
            guard let kernel = library.makeFunction(name: "unpack") else { throw CocoaError(.fileReadCorruptFile) }
            self.device = device
            self.queue = queue
            pipeline = try device.makeComputePipelineState(function: kernel)
        }

        func decode(_ blocks: Data, wide: Int, high: Int, width: Int, height: Int) throws -> Data {
            let inputWidth = wide * SnapshotATX.blockEdge
            let inputHeight = high * SnapshotATX.blockEdge
            let input = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .astc_4x4_ldr, width: inputWidth,
                                                                 height: inputHeight, mipmapped: false)
            input.storageMode = .shared
            input.usage = .shaderRead
            let output = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .rgba8Unorm, width: width,
                                                                  height: height, mipmapped: false)
            output.storageMode = .shared
            output.usage = .shaderWrite
            guard let source = device.makeTexture(descriptor: input), let target = device.makeTexture(descriptor: output),
                  let command = queue.makeCommandBuffer(), let compute = command.makeComputeCommandEncoder() else {
                throw CocoaError(.fileReadCorruptFile)
            }
            blocks.withUnsafeBytes {
                source.replace(region: MTLRegionMake2D(0, 0, inputWidth, inputHeight), mipmapLevel: 0,
                               withBytes: $0.baseAddress!, bytesPerRow: wide * SnapshotATX.blockBytes)
            }
            compute.setComputePipelineState(pipeline)
            compute.setTexture(source, index: 0)
            compute.setTexture(target, index: 1)
            compute.dispatchThreads(MTLSize(width: width, height: height, depth: 1),
                                    threadsPerThreadgroup: MTLSize(width: 8, height: 8, depth: 1))
            compute.endEncoding()
            command.commit()
            command.waitUntilCompleted()
            guard command.status == .completed else { throw CocoaError(.fileReadCorruptFile) }
            var pixels = Data(count: width * height * 4)
            pixels.withUnsafeMutableBytes {
                target.getBytes($0.baseAddress!, bytesPerRow: width * 4, from: MTLRegionMake2D(0, 0, width, height),
                                mipmapLevel: 0)
            }
            return pixels
        }
    }
}
