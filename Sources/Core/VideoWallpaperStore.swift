// SPDX-License-Identifier: GPL-3.0-only
//
//  VideoWallpaperStore.swift
//  Imports a short video and turns it into a PosterBoard (Collections) video
//  wallpaper. Ported from leminlimez's Pocket Poster (VideoHandler), which is
//  GPL-3.0. The generated descriptor is installed through PosterStore so it
//  uses the same container, dedupe, id randomization and manifest tracking as
//  .tendies pack imports.
//
//  The descriptor is built to match the DEVICE it is installed on: its logical
//  screen class (e.g. 402w-874h@3x~iphone) and the descriptor schema version
//  PosterBoard currently uses (versions/<N>) are detected at run time rather
//  than hard-coded, so the same wallpaper works across different iPhones and
//  iOS versions. A minimal assetManifest.caml is written into each .ca layer,
//  as the stock Collections descriptors carry.
//

import Foundation
import AVFoundation
import UIKit
import CoreTransferable

private extension CGImage {
    var jpg: Data? { UIImage(cgImage: self).jpegData(compressionQuality: 0.7) }
}

/// A picked video, copied into the app's Documents/Videos folder so it is
/// readable after the security-scoped original goes away.
struct Movie: Transferable {
    let url: URL
    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(contentType: .movie) { movie in
            SentTransferredFile(movie.url)
        } importing: { received in
            let videoFolder = FileManager.default
                .urls(for: .documentDirectory, in: .userDomainMask)[0]
                .appendingPathComponent("Videos", conformingTo: .directory)
            if !FileManager.default.fileExists(atPath: videoFolder.path()) {
                try? FileManager.default.createDirectory(at: videoFolder, withIntermediateDirectories: true)
            }
            let copy = videoFolder.appending(path: "\(UUID()).mp4")
            if FileManager.default.fileExists(atPath: copy.path()) {
                try FileManager.default.removeItem(at: copy)
            }
            try FileManager.default.copyItem(at: received.file, to: copy)
            return Self(url: copy)
        }
    }
}

enum VideoWallpaperError: LocalizedError {
    case tooLong(Double)
    case noTrack
    case resourceMissing
    var errorDescription: String? {
        switch self {
        case .tooLong(let max):
            return String(format: L("The video is too long. Use a clip up to %d seconds."), Int(max))
        case .noTrack: return L("Could not read a video track from that file.")
        case .resourceMissing: return L("The video wallpaper template is missing from the app bundle.")
        }
    }
}

/// Resolves the wallpaper "logical screen class" of the current device, the
/// token PosterBoard uses to match a descriptor to the hardware (e.g.
/// "402w-874h@3x~iphone"). Computed from the NATIVE resolution so Display Zoom
/// does not change it.
enum DeviceScreen {
    static func logicalClass() -> String {
        let scr = UIScreen.main
        let ns = scr.nativeScale > 0 ? scr.nativeScale : scr.scale
        let nb = scr.nativeBounds // pixels, reported in portrait
        let w = Int((nb.width / ns).rounded())
        let h = Int((nb.height / ns).rounded())
        let scale = Int(ns.rounded())
        let idiom = UIDevice.current.userInterfaceIdiom == .pad ? "ipad" : "iphone"
        return "\(w)w-\(h)h@\(scale)x~\(idiom)"
    }
}

enum VideoWallpaperStore {
    private static let fm = FileManager.default
    static let maxDurationSecs = 12.0

    private static func documents() -> URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    static func isVideoTooLong(at url: URL) async -> Bool {
        guard let d = try? await AVURLAsset(url: url).load(.duration) else { return false }
        return CMTimeGetSeconds(d) > maxDurationSecs
    }

    /// Imports the video at `url`, builds the Core Animation wallpaper matched
    /// to this device and installs it into PosterBoard's Collections provider.
    @discardableResult
    static func importVideo(from url: URL, autoReverses: Bool,
                            label: String = "Video wallpaper",
                            log: (String) -> Void = { _ in }) async throws -> String {
        if await isVideoTooLong(at: url) { throw VideoWallpaperError.tooLong(maxDurationSecs) }
        let version = PosterStore.activeCollectionsVersion(log: log)
        let screenClass = await MainActor.run { DeviceScreen.logicalClass() }
        log("target device class \(screenClass), descriptor version \(version)")
        let descriptor = try await createCaml(from: url, autoReverses: autoReverses,
                                              version: version, screenClass: screenClass, log: log)
        let temp = descriptor.deletingLastPathComponent()
        defer { try? fm.removeItem(at: temp) }
        return try PosterStore.installLocalDescriptor(at: descriptor,
                                                      ext: PosterStore.collectionsExt,
                                                      label: label, log: log)
    }

    // A .ca layer carries an assetManifest.caml; the stock Collections
    // descriptors ship a minimal empty one. Writing it is required for the
    // Core Animation document to resolve.
    private static let assetManifest = """
    <?xml version="1.0" encoding="UTF-8"?>

    <caml xmlns="http://www.apple.com/CoreAnimation/1.0">
      <MicaAssetManifest>
        <modules type="NSArray"/>
      </MicaAssetManifest>
    </caml>
    """

    private static func indexXML(width: Int, height: Int) -> String {
        """
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
        <plist version="1.0">
        <dict>
            <key>assetManifest</key>
            <string>assetManifest.caml</string>
            <key>documentHeight</key>
            <real>\(height)</real>
            <key>documentResizesToView</key>
            <true/>
            <key>documentWidth</key>
            <real>\(width)</real>
            <key>geometryFlipped</key>
            <false/>
            <key>loopEnd</key>
            <real>0.0</real>
            <key>loopStart</key>
            <real>0.0</real>
            <key>loopingEnabled</key>
            <false/>
            <key>rootDocument</key>
            <string>main.caml</string>
            <key>scalesToFitInPlayer</key>
            <true/>
            <key>unitsInPixelsInPlayer</key>
            <true/>
        </dict>
        </plist>
        """
    }

    private static let caStates = """
      <states>
        <LKState name="Locked">
      <elements/>
        </LKState>
        <LKState name="Unlock">
      <elements/>
        </LKState>
        <LKState name="Sleep">
      <elements/>
        </LKState>
      </states>
      <stateTransitions>
        <LKStateTransition fromState="*" toState="Unlock">
      <elements/>
        </LKStateTransition>
        <LKStateTransition fromState="Unlock" toState="*">
      <elements/>
        </LKStateTransition>
        <LKStateTransition fromState="*" toState="Locked">
      <elements/>
        </LKStateTransition>
        <LKStateTransition fromState="Locked" toState="*">
      <elements/>
        </LKStateTransition>
        <LKStateTransition fromState="*" toState="Sleep">
      <elements/>
        </LKStateTransition>
        <LKStateTransition fromState="Sleep" toState="*">
      <elements/>
        </LKStateTransition>
      </stateTransitions>
    """

    /// Builds the video wallpaper descriptor tree on disk for `screenClass` and
    /// schema `version`, and returns the descriptor root folder.
    static func createCaml(from url: URL, autoReverses: Bool,
                           version: Int, screenClass: String,
                           log: (String) -> Void = { _ in }) async throws -> URL {
        let base = documents().appendingPathComponent(UUID().uuidString, conformingTo: .directory)
        try fm.createDirectory(at: base, withIntermediateDirectories: false)
        let root = base.appendingPathComponent("videoDescriptor", conformingTo: .directory)
        try fm.createDirectory(at: root, withIntermediateDirectories: true)

        // Generic descriptor-root files. providerInfo.plist is opaque (a
        // last-use-date archive); copy it from the bundled template if present.
        if let tpl = Bundle.main.url(forResource: "VideoCAML", withExtension: nil) {
            let src = tpl.appendingPathComponent("providerInfo.plist")
            if fm.fileExists(atPath: src.path) {
                try? fm.copyItem(at: src, to: root.appendingPathComponent("providerInfo.plist"))
            }
        }
        let baseId = 9183
        try "PRPosterRoleLockScreen".data(using: .utf8)?
            .write(to: root.appendingPathComponent("com.apple.posterkit.role.identifier"))
        try String(baseId).data(using: .utf8)?
            .write(to: root.appendingPathComponent("com.apple.posterkit.provider.descriptor.identifier"))

        let contents = root
            .appendingPathComponent("versions", isDirectory: true)
            .appendingPathComponent(String(version), isDirectory: true)
            .appendingPathComponent("contents", isDirectory: true)
        try fm.createDirectory(at: contents, withIntermediateDirectories: true)

        let wallName = "\(baseId).Custom-\(screenClass).wallpaper"
        let bgName = "\(baseId).Custom_Background-\(screenClass).ca"
        let flName = "\(baseId).Custom_Floating-\(screenClass).ca"
        let wallDir = contents.appendingPathComponent(wallName, isDirectory: true)
        let bgDir = wallDir.appendingPathComponent(bgName, isDirectory: true)
        let flDir = wallDir.appendingPathComponent(flName, isDirectory: true)
        let assetsFolder = bgDir.appendingPathComponent("assets", isDirectory: true)
        try fm.createDirectory(at: assetsFolder, withIntermediateDirectories: true)
        try fm.createDirectory(at: flDir, withIntermediateDirectories: true)

        // contents/userInfo
        let userInfo: [String: Any] = [
            "wallpaperRepresentingFileName": wallName,
            "wallpaperRepresentingIdentifier": "9999",
            "posterEnvironmentOverrides": Data("{}".utf8)
        ]
        if let d = try? PropertyListSerialization.data(fromPropertyList: userInfo, format: .xml, options: 0) {
            try d.write(to: contents.appendingPathComponent("com.apple.posterkit.provider.contents.userInfo"))
        }

        // Wallpaper.plist — LayeredAnimation referencing the two .ca layers.
        let wp: [String: Any] = [
            "appearanceAware": true,
            "assets": ["lockAndHome": ["default": [
                "backgroundAnimationFileName": bgName,
                "floatingAnimationFileNameKey": flName,
                "identifier": baseId,
                "name": "Video",
                "type": "LayeredAnimation"
            ]]],
            "contentVersion": 2.01,
            "family": "Video",
            "identifier": baseId,
            "logicalScreenClass": screenClass,
            "name": "Video",
            "preferredProminentColor": ["default": "#FFFFFF", "dark": "#000000"],
            "version": version
        ]
        if let d = try? PropertyListSerialization.data(fromPropertyList: wp, format: .xml, options: 0) {
            try d.write(to: wallDir.appendingPathComponent("Wallpaper.plist"))
        }

        // ---- read the video and extract frames into the background .ca ----
        let asset = AVURLAsset(url: url)
        guard let track = try await asset.loadTracks(withMediaType: .video).first else {
            throw VideoWallpaperError.noTrack
        }
        let (preferredTransform, naturalSize, nominalFrameRate) =
            try await track.load(.preferredTransform, .naturalSize, .nominalFrameRate)
        let size = naturalSize.applying(preferredTransform)
        let width = Int(abs(size.width))
        let height = Int(abs(size.height))
        let fps = nominalFrameRate
        let duration = CMTimeGetSeconds(try await asset.load(.duration))
        let totalFrames = Int(fps * Float(duration))
        let animDur = totalFrames > 0 ? Double(totalFrames) / Double(fps) : duration

        var camlData = """
<?xml version="1.0" encoding="UTF-8"?>

<caml xmlns="http://www.apple.com/CoreAnimation/1.0">
<CALayer allowsEdgeAntialiasing="1" allowsGroupOpacity="1" bounds="0 0 \(width) \(height)" contentsFormat="RGBA8" cornerCurve="circular" hidden="0" name="_FLOATING" position="\(width / 2) \(height / 2)">
<sublayers>
<CATransformLayer allowsEdgeAntialiasing="1" allowsGroupOpacity="1" allowsHitTesting="1" bounds="0 0 \(width) \(height)" contentsFormat="RGBA8" cornerCurve="circular" name="Chip" position="\(width / 2) \(height / 2)">
<sublayers>
<CALayer allowsEdgeAntialiasing="1" allowsGroupOpacity="1" bounds="0 0 \(width) \(height)" contentsFormat="RGBA8" cornerCurve="circular" name="CALayer1" position="\(width / 2) \(height / 2)">
<contents type="CGImage" src="assets/0.jpg"/>
<animations>
<animation type="CAKeyframeAnimation" calculationMode="linear" keyPath="contents" beginTime="1e-100" duration="\(animDur)" removedOnCompletion="0" repeatCount="inf" repeatDuration="0" speed="1" timeOffset="0" autoreverses="\(autoReverses ? 1 : 0)">
<values>\n
"""

        do {
            let reader = try AVAssetReader(asset: asset)
            let readerOutput = AVAssetReaderTrackOutput(
                track: track,
                outputSettings: [kCVPixelBufferPixelFormatTypeKey as String: Int(kCVPixelFormatType_32BGRA)])
            reader.add(readerOutput)
            reader.startReading()

            let context = CIContext()
            var frameCount = 0
            while let sampleBuffer = readerOutput.copyNextSampleBuffer(),
                  let imageBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) {
                try? autoreleasepool {
                    let name = "\(frameCount).jpg"
                    let ciImage = CIImage(cvPixelBuffer: imageBuffer).transformed(by: preferredTransform)
                    if let cgImage = context.createCGImage(ciImage, from: ciImage.extent),
                       let img = cgImage.jpg {
                        try img.write(to: assetsFolder.appendingPathComponent(name))
                        camlData += "\t\t\t<CGImage src=\"assets/\(name)\"/>\n"
                        frameCount += 1
                    }
                }
            }
            log("extracted \(frameCount) frame(s) at \(width)x\(height)")
        } catch {
            log("error reading asset: \(error.localizedDescription)")
        }

        camlData += """
        </values>
        </animation>
      </animations>
    </CALayer>
  </sublayers>
    </CATransformLayer>
  </sublayers>
\(caStates)
</CALayer>
</caml>
"""
        try Data(camlData.utf8).write(to: bgDir.appendingPathComponent("main.caml"))
        try Data(assetManifest.utf8).write(to: bgDir.appendingPathComponent("assetManifest.caml"))
        try Data(indexXML(width: width, height: height).utf8)
            .write(to: bgDir.appendingPathComponent("index.xml", conformingTo: .xml))

        // ---- floating .ca: empty placeholder layer (no assets) ----
        let flCaml = """
<?xml version="1.0" encoding="UTF-8"?>

<caml xmlns="http://www.apple.com/CoreAnimation/1.0">
<CALayer allowsEdgeAntialiasing="1" allowsGroupOpacity="1" bounds="0 0 \(width) \(height)" contentsFormat="RGBA8" cornerCurve="circular" hidden="0" name="_FLOATING" position="\(width / 2) \(height / 2)">
<sublayers>
<CALayer allowsEdgeAntialiasing="1" allowsGroupOpacity="1" anchorPoint="0 0" bounds="0 0 0 0" contentsFormat="RGBA8" cornerCurve="circular" name="_CENTER_FLOATING" position="\(width / 2) \(height / 2)"/>
</sublayers>
\(caStates)
</CALayer>
</caml>
"""
        try Data(flCaml.utf8).write(to: flDir.appendingPathComponent("main.caml"))
        try Data(assetManifest.utf8).write(to: flDir.appendingPathComponent("assetManifest.caml"))
        try Data(indexXML(width: width, height: height).utf8)
            .write(to: flDir.appendingPathComponent("index.xml", conformingTo: .xml))

        log("built video descriptor \(screenClass) v\(version) (\(width)x\(height))")
        return root
    }
}
