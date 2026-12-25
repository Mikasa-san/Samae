//
//  CAMLCompiler.swift
//  Samae
//
//  Pure-Swift Apple Core Animation Markup Language (CAML 1.0) compiler.
//  Generates 100% LayerKit / PosterBoard & CAPlayground compliant Background.ca,
//  Floating.ca (in front of Lock Screen Clock), and Foreground.ca (particles & flash) bundles.
//

import Foundation
import CoreGraphics
import UIKit

struct MorphCompileSpec {
    var title: String
    var lockImage: UIImage
    var unlockImage: UIImage
    var customSleepImage: UIImage?
    var lockSubjectCutout: UIImage?
    var unlockSubjectCutout: UIImage?
    var lockLiveSequence: ExtractedVideoSequence? = nil
    var unlockLiveSequence: ExtractedVideoSequence? = nil
    var liveLoopStyle: VideoLoopStyle = .pingPong
    var preset: MorphTransitionPreset
    var durationSeconds: Double       // 0.35 ... 1.40
    var springBounce: Double          // 0.0 (smooth) ... 1.0 (bouncy)
    var particlePreset: ParticlePreset
    var enableGyroParallax: Bool = false
    var gyroIntensity: Double = 0.65
    var enableDayNightMode: Bool = false
    var nightLockImage: UIImage? = nil
    var nightUnlockImage: UIImage? = nil
    var nightLockCutout: UIImage? = nil
    var nightUnlockCutout: UIImage? = nil
    var nightParticlePreset: ParticlePreset? = nil
    var posterStyle: PosterStyleSpec = PosterStyleSpec()
    var canvasProfile: CanvasDisplayProfile = .standardPhone
    var innerLockImage: UIImage? = nil
    var innerUnlockImage: UIImage? = nil
    var innerSleepImage: UIImage? = nil
    var innerLockSubjectCutout: UIImage? = nil
    var innerUnlockSubjectCutout: UIImage? = nil
    var innerLockLiveSequence: ExtractedVideoSequence? = nil
    var innerUnlockLiveSequence: ExtractedVideoSequence? = nil
    var nightInnerLockImage: UIImage? = nil
    var nightInnerUnlockImage: UIImage? = nil
    var nightInnerLockCutout: UIImage? = nil
    var nightInnerUnlockCutout: UIImage? = nil
}

struct VideoCompileSpec {
    var title: String
    var sequence: ExtractedVideoSequence
    var loopStyle: VideoLoopStyle
    var unlockZoomScale: Double       // e.g. 1.0 ... 1.12
    var dimInSleepMode: Bool
    var renderAboveClock: Bool
    var particlePreset: ParticlePreset
    var enableGyroParallax: Bool = false
    var gyroIntensity: Double = 0.55
    var posterStyle: PosterStyleSpec = PosterStyleSpec()
    var canvasProfile: CanvasDisplayProfile = .standardPhone
    var innerSequence: ExtractedVideoSequence? = nil
}

enum CAMLCompiler {
    struct CanvasMetrics: Sendable {
        let width: Int
        let height: Int
        let pixelSize: CGSize
        let assetPrefix: String
        let idPrefix: String
        let namePrefix: String
        let bgParallaxName: String
        let bgOverscanName: String
        let fgParallaxName: String
        let fgOverscanName: String
        let fxParallaxName: String

        static func fmtCoord(_ v: Double) -> String {
            if abs(v - v.rounded()) < 0.0001 {
                return String(Int(v.rounded()))
            }
            return String(format: "%.1f", v)
        }

        var centerX: Int { width / 2 }
        var centerY: Int { height / 2 }
        var centerXDouble: Double { Double(width) * 0.5 }
        var centerYDouble: Double { Double(height) * 0.5 }
        var centerPosString: String { "\(Self.fmtCoord(centerXDouble)) \(Self.fmtCoord(centerYDouble))" }
        var scaleX: Double { Double(width) / 390.0 }
        var scaleY: Double { Double(height) / 844.0 }

        static let standardPhone = CanvasMetrics(
            width: 390,
            height: 844,
            pixelSize: CGSize(width: 1170, height: 2532),
            assetPrefix: "",
            idPrefix: "",
            namePrefix: "",
            bgParallaxName: "Samae_BG_Parallax",
            bgOverscanName: "Samae_BG_Overscan",
            fgParallaxName: "Samae_FG_Parallax",
            fgOverscanName: "Samae_FG_Overscan",
            fxParallaxName: "Samae_FX_Parallax"
        )

        /// Same logical/pixel canvas as `standardPhone`, with distinct `night_` asset & layer ID prefixes
        /// so Day and Night layer trees coexist inside one appearance-aware `7400.WWDC_2022_*` `.ca` bundle.
        static let nightPhone = CanvasMetrics(
            width: 390,
            height: 844,
            pixelSize: CGSize(width: 1170, height: 2532),
            assetPrefix: "night_",
            idPrefix: "night_",
            namePrefix: "Night ",
            bgParallaxName: "Samae_BG_Parallax",
            bgOverscanName: "Samae_BG_Overscan",
            fgParallaxName: "Samae_FG_Parallax",
            fgOverscanName: "Samae_FG_Overscan",
            fxParallaxName: "Samae_FX_Parallax"
        )

        static let duoOuterCover = CanvasMetrics(
            width: 466,
            height: 678,
            pixelSize: CGSize(width: 1398, height: 2034),
            assetPrefix: "",
            idPrefix: "",
            namePrefix: "",
            bgParallaxName: "Samae_BG_Parallax",
            bgOverscanName: "Samae_BG_Overscan",
            fgParallaxName: "Samae_FG_Parallax",
            fgOverscanName: "Samae_FG_Overscan",
            fxParallaxName: "Samae_FX_Parallax"
        )

        static let duoInnerUnfolded = CanvasMetrics(
            width: 951,
            height: 669,
            pixelSize: CGSize(width: 2282, height: 1606),
            assetPrefix: "inner_",
            idPrefix: "inner_",
            namePrefix: "Inner ",
            bgParallaxName: "Samae_Inner_BG_Parallax",
            bgOverscanName: "Samae_Inner_BG_Overscan",
            fgParallaxName: "Samae_Inner_FG_Parallax",
            fgOverscanName: "Samae_Inner_FG_Overscan",
            fxParallaxName: "Samae_Inner_FX_Parallax"
        )
    }

    static let canvasW = 390
    static let canvasH = 844
    static let centerX = 195
    static let centerY = 422
    static let retinaSize = CGSize(width: 1170, height: 2532)

    private struct StateOverride {
        let targetId: String
        let layerName: String
        let keyPath: String
        let sleepVal: Double
        let lockedVal: Double
        let unlockVal: Double
        let isInteger: Bool
    }

    private struct LayerBuildResult {
        let sublayersXML: String
        let overrides: [StateOverride]
    }

    private struct NightMorphInputs {
        let lockImage: UIImage
        let unlockImage: UIImage
        let lockCutout: UIImage?
        let unlockCutout: UIImage?
        let particlePreset: ParticlePreset
    }

    private static let appearanceLightContainerID = "samae_appearance_light_root"
    private static let appearanceDarkContainerID = "samae_appearance_dark_root"

    private static func appearanceSplitSublayersXML(day: String, night: String) -> String {
        let dayInner = day.isEmpty ? "" : "\n          <sublayers>\n\(day)\n          </sublayers>"
        let nightInner = night.isEmpty ? "" : "\n          <sublayers>\n\(night)\n          </sublayers>"
        return """
                <CALayer id="\(appearanceLightContainerID)" name="Samae Appearance Light" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(dayInner)
                </CALayer>
                <CALayer id="\(appearanceDarkContainerID)" name="Samae Appearance Dark" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(nightInner)
                </CALayer>
        """
    }

    private static func nightInputs(for spec: MorphCompileSpec) -> NightMorphInputs? {
        guard spec.enableDayNightMode, !spec.enableGyroParallax, spec.canvasProfile != .duoDualScreen else {
            return nil
        }
        return NightMorphInputs(
            lockImage: spec.nightLockImage ?? PosterStyleGenerator.synthesizeNightImage(from: spec.lockImage),
            unlockImage: spec.nightUnlockImage ?? PosterStyleGenerator.synthesizeNightImage(from: spec.unlockImage),
            lockCutout: spec.nightLockCutout ?? (spec.nightLockImage == nil ? spec.lockSubjectCutout.map { PosterStyleGenerator.synthesizeNightImage(from: $0, preserveAlpha: true) } : nil),
            unlockCutout: spec.nightUnlockCutout ?? (spec.nightUnlockImage == nil ? spec.unlockSubjectCutout.map { PosterStyleGenerator.synthesizeNightImage(from: $0, preserveAlpha: true) } : nil),
            particlePreset: spec.nightParticlePreset ?? spec.particlePreset
        )
    }

    // MARK: - Public Bundle Writers

    static func writeMorphWallpaperDirectory(spec: MorphCompileSpec, into wallpaperDir: URL) throws {
        if spec.canvasProfile == .duoDualScreen {
            try writeDuoMorphParameterizedBundle(
                bundleName: "wallpaper.ca",
                outerLockImage: spec.lockImage,
                outerUnlockImage: spec.unlockImage,
                outerSleepImage: spec.customSleepImage,
                outerLockCutout: spec.lockSubjectCutout,
                outerUnlockCutout: spec.unlockSubjectCutout,
                outerLockLiveSequence: spec.lockLiveSequence,
                outerUnlockLiveSequence: spec.unlockLiveSequence,
                innerLockImage: spec.innerLockImage ?? spec.lockImage,
                innerUnlockImage: spec.innerUnlockImage ?? spec.unlockImage,
                innerSleepImage: spec.innerSleepImage ?? spec.customSleepImage,
                innerLockCutout: spec.innerLockSubjectCutout,
                innerUnlockCutout: spec.innerUnlockSubjectCutout,
                innerLockLiveSequence: spec.innerLockLiveSequence,
                innerUnlockLiveSequence: spec.innerUnlockLiveSequence,
                particlePreset: spec.particlePreset,
                spec: spec,
                into: wallpaperDir
            )
            return
        }

        if spec.enableGyroParallax {
            try writeMorphParameterizedBundle(
                bundleName: "wallpaper.ca",
                lockImage: spec.lockImage,
                unlockImage: spec.unlockImage,
                sleepImage: spec.customSleepImage,
                lockCutout: spec.lockSubjectCutout,
                unlockCutout: spec.unlockSubjectCutout,
                lockLiveSequence: spec.lockLiveSequence,
                unlockLiveSequence: spec.unlockLiveSequence,
                particlePreset: spec.particlePreset,
                spec: spec,
                into: wallpaperDir
            )
        } else {
            // Day + Night share ONE `7400.WWDC_2022_*` bundle set driven by `<Stage> Light` / `<Stage> Dark` states.
            try writeMorphLayeredBundleSet(
                prefix: "7400.WWDC_2022",
                lockImage: spec.lockImage,
                unlockImage: spec.unlockImage,
                sleepImage: spec.customSleepImage,
                lockCutout: spec.lockSubjectCutout,
                unlockCutout: spec.unlockSubjectCutout,
                lockLiveSequence: spec.lockLiveSequence,
                unlockLiveSequence: spec.unlockLiveSequence,
                particlePreset: spec.particlePreset,
                night: nightInputs(for: spec),
                spec: spec,
                into: wallpaperDir
            )
        }
    }

    static func writeVideoWallpaperDirectory(spec: VideoCompileSpec, into wallpaperDir: URL) throws {
        if spec.canvasProfile == .duoDualScreen {
            let ca = wallpaperDir.appendingPathComponent("wallpaper.ca", isDirectory: true)
            let outer = CanvasMetrics.duoOuterCover
            let inner = CanvasMetrics.duoInnerUnfolded
            try prepareCABundle(at: ca, documentWidth: outer.width, documentHeight: outer.height)
            let assetsDir = ca.appendingPathComponent("assets", isDirectory: true)

            let outerBuild = try buildAndEncodeVideoLayers(spec: spec, assetsDir: assetsDir, canvas: outer)
            let outerFX = try buildAndEncodeForegroundFX(
                particlePreset: spec.particlePreset,
                includeFlashPulse: false,
                assetsDir: assetsDir,
                canvas: outer,
                encodeAssets: true
            )

            let innerSeq = spec.innerSequence ?? spec.sequence
            let innerBuild = try buildAndEncodeVideoLayers(
                spec: spec,
                assetsDir: assetsDir,
                canvas: inner,
                sequenceOverride: innerSeq
            )
            let innerFX = try buildAndEncodeForegroundFX(
                particlePreset: spec.particlePreset,
                includeFlashPulse: false,
                assetsDir: assetsDir,
                canvas: inner,
                encodeAssets: false
            )

            let fgScale: Double = spec.renderAboveClock
                ? (1.0 + 0.095 * max(0.20, min(spec.gyroIntensity, 1.0)))
                : 1.0

            let caml = wrapDuoDualRootCAML(
                outer: outer,
                inner: inner,
                outerBgSublayersXML: spec.renderAboveClock ? "" : outerBuild.sublayersXML,
                outerFgSublayersXML: spec.renderAboveClock ? outerBuild.sublayersXML : "",
                outerFxSublayersXML: outerFX.sublayersXML,
                innerBgSublayersXML: spec.renderAboveClock ? "" : innerBuild.sublayersXML,
                innerFgSublayersXML: spec.renderAboveClock ? innerBuild.sublayersXML : "",
                innerFxSublayersXML: innerFX.sublayersXML,
                outerFgOverscanScale: fgScale,
                innerFgOverscanScale: fgScale,
                outerBgOverrides: spec.renderAboveClock ? [] : outerBuild.overrides,
                outerFloatingOverrides: (spec.renderAboveClock ? outerBuild.overrides : []) + outerFX.overrides,
                innerBgOverrides: spec.renderAboveClock ? [] : innerBuild.overrides,
                innerFloatingOverrides: (spec.renderAboveClock ? innerBuild.overrides : []) + innerFX.overrides,
                duration: 0.75,
                bounce: 0.35,
                gyroIntensity: spec.gyroIntensity
            )
            try caml.data(using: .utf8)?.write(to: ca.appendingPathComponent("main.caml"), options: .atomic)
            return
        }

        let clampedGyro = max(0.20, min(spec.gyroIntensity, 1.0))
        let sharedOverscan = 1.0 + 0.095 * clampedGyro

        if spec.enableGyroParallax {
            let ca = wallpaperDir.appendingPathComponent("wallpaper.ca", isDirectory: true)
            try prepareCABundle(at: ca)
            let assetsDir = ca.appendingPathComponent("assets", isDirectory: true)

            let videoBuild = try buildAndEncodeVideoLayers(spec: spec, assetsDir: assetsDir)
            let fxBuild = try buildAndEncodeForegroundFX(
                particlePreset: spec.particlePreset,
                includeFlashPulse: false,
                assetsDir: assetsDir
            )

            let caml = wrapParameterizedRootCAML(
                bgSublayersXML: spec.renderAboveClock ? "" : videoBuild.sublayersXML,
                fgSublayersXML: spec.renderAboveClock ? videoBuild.sublayersXML : "",
                fxSublayersXML: fxBuild.sublayersXML,
                fgOverscanScale: spec.renderAboveClock ? sharedOverscan : 1.0,
                bgOverrides: spec.renderAboveClock ? [] : videoBuild.overrides,
                floatingOverrides: (spec.renderAboveClock ? videoBuild.overrides : []) + fxBuild.overrides,
                duration: 0.75,
                bounce: 0.35,
                gyroIntensity: spec.gyroIntensity
            )
            try caml.data(using: .utf8)?.write(to: ca.appendingPathComponent("main.caml"), options: .atomic)
            return
        }

        let bgCA = wallpaperDir.appendingPathComponent("7400.WWDC_2022_Background-390w-844h@3x~iphone.ca", isDirectory: true)
        let flCA = wallpaperDir.appendingPathComponent("7400.WWDC_2022_Clownfish_Floating-390w-844h@3x~iphone.ca", isDirectory: true)
        let fgCA = wallpaperDir.appendingPathComponent("7400.WWDC_2022_Foreground-390w-844h@3x~iphone.ca", isDirectory: true)

        for ca in [bgCA, flCA, fgCA] {
            try prepareCABundle(at: ca)
        }

        let targetVideoCA = spec.renderAboveClock ? flCA : bgCA
        let emptyOtherCA = spec.renderAboveClock ? bgCA : flCA

        let videoBuild = try buildAndEncodeVideoLayers(
            spec: spec,
            assetsDir: targetVideoCA.appendingPathComponent("assets", isDirectory: true)
        )
        let videoXML = wrapRootCAML(
            opaqueBlackBackground: !spec.renderAboveClock,
            sublayersXML: videoBuild.sublayersXML,
            overrides: videoBuild.overrides,
            duration: 0.75,
            bounce: 0.35
        )
        try videoXML.data(using: .utf8)?.write(to: targetVideoCA.appendingPathComponent("main.caml"), options: .atomic)

        let emptyXML = buildEmptyCAML(opaqueBlackRoot: spec.renderAboveClock)
        try emptyXML.data(using: .utf8)?.write(to: emptyOtherCA.appendingPathComponent("main.caml"), options: .atomic)

        let fxBuild = try buildAndEncodeForegroundFX(
            particlePreset: spec.particlePreset,
            includeFlashPulse: false,
            assetsDir: fgCA.appendingPathComponent("assets", isDirectory: true)
        )
        let fgXML = fxBuild.sublayersXML.isEmpty && fxBuild.overrides.isEmpty
            ? buildEmptyCAML(opaqueBlackRoot: false)
            : wrapRootCAML(
                opaqueBlackBackground: false,
                sublayersXML: fxBuild.sublayersXML,
                overrides: fxBuild.overrides,
                duration: 0.65,
                bounce: 0.25
            )
        try fgXML.data(using: .utf8)?.write(to: fgCA.appendingPathComponent("main.caml"), options: .atomic)
    }

    // MARK: - Bundle Variant Composers

    private static func prepareCABundle(
        at caURL: URL,
        documentWidth: Int = canvasW,
        documentHeight: Int = canvasH
    ) throws {
        try FileManager.default.createDirectory(at: caURL.appendingPathComponent("assets", isDirectory: true), withIntermediateDirectories: true)
        try standardIndexXML(documentWidth: documentWidth, documentHeight: documentHeight).data(using: .utf8)?.write(to: caURL.appendingPathComponent("index.xml"), options: .atomic)
        try standardAssetManifestXML().data(using: .utf8)?.write(to: caURL.appendingPathComponent("assetManifest.caml"), options: .atomic)
    }

    private static func writeMorphLayeredBundleSet(
        prefix: String,
        lockImage: UIImage,
        unlockImage: UIImage,
        sleepImage: UIImage?,
        lockCutout: UIImage?,
        unlockCutout: UIImage?,
        lockLiveSequence: ExtractedVideoSequence?,
        unlockLiveSequence: ExtractedVideoSequence?,
        particlePreset: ParticlePreset,
        night: NightMorphInputs? = nil,
        spec: MorphCompileSpec,
        into wallpaperDir: URL
    ) throws {
        let bgCA = wallpaperDir.appendingPathComponent("\(prefix)_Background-390w-844h@3x~iphone.ca", isDirectory: true)
        let flCA = wallpaperDir.appendingPathComponent("\(prefix)_Clownfish_Floating-390w-844h@3x~iphone.ca", isDirectory: true)
        let fgCA = wallpaperDir.appendingPathComponent("\(prefix)_Foreground-390w-844h@3x~iphone.ca", isDirectory: true)

        for ca in [bgCA, flCA, fgCA] {
            try prepareCABundle(at: ca)
        }

        let bgBuild = try buildAndEncodeMorphBackground(
            lockImage: lockImage,
            unlockImage: unlockImage,
            sleepImage: sleepImage,
            lockLiveSequence: lockLiveSequence,
            unlockLiveSequence: unlockLiveSequence,
            autoReversesLive: spec.liveLoopStyle == .pingPong,
            preset: spec.preset,
            assetsDir: bgCA.appendingPathComponent("assets", isDirectory: true)
        )
        let nightBgBuild = try night.map {
            try buildAndEncodeMorphBackground(
                lockImage: $0.lockImage,
                unlockImage: $0.unlockImage,
                sleepImage: nil,
                lockLiveSequence: nil,
                unlockLiveSequence: nil,
                autoReversesLive: spec.liveLoopStyle == .pingPong,
                preset: spec.preset,
                assetsDir: bgCA.appendingPathComponent("assets", isDirectory: true),
                canvas: .nightPhone
            )
        }
        let bgXML = wrapRootCAML(
            opaqueBlackBackground: true,
            sublayersXML: nightBgBuild.map { appearanceSplitSublayersXML(day: bgBuild.sublayersXML, night: $0.sublayersXML) } ?? bgBuild.sublayersXML,
            overrides: bgBuild.overrides + (nightBgBuild?.overrides ?? []),
            duration: spec.durationSeconds,
            bounce: spec.springBounce,
            appearanceAware: night != nil
        )
        try bgXML.data(using: .utf8)?.write(to: bgCA.appendingPathComponent("main.caml"), options: .atomic)

        let flBuild = try buildAndEncodeMorphFloating(
            lockCutout: lockCutout,
            unlockCutout: unlockCutout,
            preset: spec.preset,
            assetsDir: flCA.appendingPathComponent("assets", isDirectory: true)
        )
        let nightFlBuild = try night.map {
            try buildAndEncodeMorphFloating(
                lockCutout: $0.lockCutout,
                unlockCutout: $0.unlockCutout,
                preset: spec.preset,
                assetsDir: flCA.appendingPathComponent("assets", isDirectory: true),
                canvas: .nightPhone
            )
        }
        let flIsEmpty = flBuild.sublayersXML.isEmpty && flBuild.overrides.isEmpty
            && (nightFlBuild.map { $0.sublayersXML.isEmpty && $0.overrides.isEmpty } ?? true)
        let flXML = flIsEmpty
            ? buildEmptyCAML(opaqueBlackRoot: false, appearanceAware: night != nil)
            : wrapRootCAML(
                opaqueBlackBackground: false,
                sublayersXML: nightFlBuild.map { appearanceSplitSublayersXML(day: flBuild.sublayersXML, night: $0.sublayersXML) } ?? flBuild.sublayersXML,
                overrides: flBuild.overrides + (nightFlBuild?.overrides ?? []),
                duration: spec.durationSeconds,
                bounce: spec.springBounce,
                appearanceAware: night != nil
            )
        try flXML.data(using: .utf8)?.write(to: flCA.appendingPathComponent("main.caml"), options: .atomic)

        let fxBuild = try buildAndEncodeForegroundFX(
            particlePreset: particlePreset,
            includeFlashPulse: spec.preset == .flashAwaken,
            assetsDir: fgCA.appendingPathComponent("assets", isDirectory: true)
        )
        let nightFxBuild = try night.map {
            try buildAndEncodeForegroundFX(
                particlePreset: $0.particlePreset,
                includeFlashPulse: spec.preset == .flashAwaken,
                assetsDir: fgCA.appendingPathComponent("assets", isDirectory: true),
                canvas: .nightPhone
            )
        }
        let fgIsEmpty = fxBuild.sublayersXML.isEmpty && fxBuild.overrides.isEmpty
            && (nightFxBuild.map { $0.sublayersXML.isEmpty && $0.overrides.isEmpty } ?? true)
        let fgXML = fgIsEmpty
            ? buildEmptyCAML(opaqueBlackRoot: false, appearanceAware: night != nil)
            : wrapRootCAML(
                opaqueBlackBackground: false,
                sublayersXML: nightFxBuild.map { appearanceSplitSublayersXML(day: fxBuild.sublayersXML, night: $0.sublayersXML) } ?? fxBuild.sublayersXML,
                overrides: fxBuild.overrides + (nightFxBuild?.overrides ?? []),
                duration: 0.65,
                bounce: 0.25,
                appearanceAware: night != nil
            )
        try fgXML.data(using: .utf8)?.write(to: fgCA.appendingPathComponent("main.caml"), options: .atomic)
    }

    private static func writeMorphParameterizedBundle(
        bundleName: String,
        lockImage: UIImage,
        unlockImage: UIImage,
        sleepImage: UIImage?,
        lockCutout: UIImage?,
        unlockCutout: UIImage?,
        lockLiveSequence: ExtractedVideoSequence?,
        unlockLiveSequence: ExtractedVideoSequence?,
        particlePreset: ParticlePreset,
        spec: MorphCompileSpec,
        into wallpaperDir: URL
    ) throws {
        let ca = wallpaperDir.appendingPathComponent(bundleName, isDirectory: true)
        try prepareCABundle(at: ca)
        let assetsDir = ca.appendingPathComponent("assets", isDirectory: true)

        let inpaintedLock = lockCutout != nil
            ? inpaintedImageIfNeeded(lockImage, cutout: lockCutout, canvas: .standardPhone)
            : lockImage
        let inpaintedUnlock = unlockCutout != nil
            ? inpaintedImageIfNeeded(unlockImage, cutout: unlockCutout, canvas: .standardPhone)
            : unlockImage

        let bgBuild = try buildAndEncodeMorphBackground(
            lockImage: inpaintedLock,
            unlockImage: inpaintedUnlock,
            sleepImage: sleepImage,
            lockLiveSequence: lockLiveSequence,
            unlockLiveSequence: unlockLiveSequence,
            autoReversesLive: spec.liveLoopStyle == .pingPong,
            preset: spec.preset,
            assetsDir: assetsDir
        )
        let flBuild = try buildAndEncodeMorphFloating(
            lockCutout: lockCutout,
            unlockCutout: unlockCutout,
            preset: spec.preset,
            assetsDir: assetsDir
        )
        let fxBuild = try buildAndEncodeForegroundFX(
            particlePreset: particlePreset,
            includeFlashPulse: spec.preset == .flashAwaken,
            assetsDir: assetsDir
        )

        let clampedGyro = max(0.20, min(spec.gyroIntensity, 1.0))
        let cutoutOverscan = 1.0 + 0.095 * clampedGyro
        let caml = wrapParameterizedRootCAML(
            bgSublayersXML: bgBuild.sublayersXML,
            fgSublayersXML: flBuild.sublayersXML,
            fxSublayersXML: fxBuild.sublayersXML,
            fgOverscanScale: (lockCutout != nil || unlockCutout != nil) ? cutoutOverscan : 1.0,
            bgOverrides: bgBuild.overrides,
            floatingOverrides: flBuild.overrides + fxBuild.overrides,
            duration: spec.durationSeconds,
            bounce: spec.springBounce,
            gyroIntensity: spec.gyroIntensity
        )
        try caml.data(using: .utf8)?.write(to: ca.appendingPathComponent("main.caml"), options: .atomic)
    }

    private static func writeDuoMorphParameterizedBundle(
        bundleName: String,
        outerLockImage: UIImage,
        outerUnlockImage: UIImage,
        outerSleepImage: UIImage?,
        outerLockCutout: UIImage?,
        outerUnlockCutout: UIImage?,
        outerLockLiveSequence: ExtractedVideoSequence?,
        outerUnlockLiveSequence: ExtractedVideoSequence?,
        innerLockImage: UIImage,
        innerUnlockImage: UIImage,
        innerSleepImage: UIImage?,
        innerLockCutout: UIImage?,
        innerUnlockCutout: UIImage?,
        innerLockLiveSequence: ExtractedVideoSequence?,
        innerUnlockLiveSequence: ExtractedVideoSequence?,
        particlePreset: ParticlePreset,
        spec: MorphCompileSpec,
        into wallpaperDir: URL
    ) throws {
        let ca = wallpaperDir.appendingPathComponent(bundleName, isDirectory: true)
        let outer = CanvasMetrics.duoOuterCover
        let inner = CanvasMetrics.duoInnerUnfolded
        try prepareCABundle(at: ca, documentWidth: outer.width, documentHeight: outer.height)
        let assetsDir = ca.appendingPathComponent("assets", isDirectory: true)

        let inpaintedOuterLock = outerLockCutout != nil
            ? inpaintedImageIfNeeded(outerLockImage, cutout: outerLockCutout, canvas: outer)
            : outerLockImage
        let inpaintedOuterUnlock = outerUnlockCutout != nil
            ? inpaintedImageIfNeeded(outerUnlockImage, cutout: outerUnlockCutout, canvas: outer)
            : outerUnlockImage

        let outerBg = try buildAndEncodeMorphBackground(
            lockImage: inpaintedOuterLock,
            unlockImage: inpaintedOuterUnlock,
            sleepImage: outerSleepImage,
            lockLiveSequence: outerLockLiveSequence,
            unlockLiveSequence: outerUnlockLiveSequence,
            autoReversesLive: spec.liveLoopStyle == .pingPong,
            preset: spec.preset,
            assetsDir: assetsDir,
            canvas: outer
        )
        let outerFl = try buildAndEncodeMorphFloating(
            lockCutout: outerLockCutout,
            unlockCutout: outerUnlockCutout,
            preset: spec.preset,
            assetsDir: assetsDir,
            canvas: outer
        )
        let outerFx = try buildAndEncodeForegroundFX(
            particlePreset: particlePreset,
            includeFlashPulse: spec.preset == .flashAwaken,
            assetsDir: assetsDir,
            canvas: outer,
            encodeAssets: true
        )

        let inpaintedInnerLock = innerLockCutout != nil
            ? inpaintedImageIfNeeded(innerLockImage, cutout: innerLockCutout, canvas: inner)
            : innerLockImage
        let inpaintedInnerUnlock = innerUnlockCutout != nil
            ? inpaintedImageIfNeeded(innerUnlockImage, cutout: innerUnlockCutout, canvas: inner)
            : innerUnlockImage

        let innerBg = try buildAndEncodeMorphBackground(
            lockImage: inpaintedInnerLock,
            unlockImage: inpaintedInnerUnlock,
            sleepImage: innerSleepImage,
            lockLiveSequence: innerLockLiveSequence,
            unlockLiveSequence: innerUnlockLiveSequence,
            autoReversesLive: spec.liveLoopStyle == .pingPong,
            preset: spec.preset,
            assetsDir: assetsDir,
            canvas: inner
        )
        let innerFl = try buildAndEncodeMorphFloating(
            lockCutout: innerLockCutout,
            unlockCutout: innerUnlockCutout,
            preset: spec.preset,
            assetsDir: assetsDir,
            canvas: inner
        )
        let innerFx = try buildAndEncodeForegroundFX(
            particlePreset: particlePreset,
            includeFlashPulse: spec.preset == .flashAwaken,
            assetsDir: assetsDir,
            canvas: inner,
            encodeAssets: false
        )

        let clampedGyro = max(0.20, min(spec.gyroIntensity, 1.0))
        let cutoutOverscan = 1.0 + 0.095 * clampedGyro
        let caml = wrapDuoDualRootCAML(
            outer: outer,
            inner: inner,
            outerBgSublayersXML: outerBg.sublayersXML,
            outerFgSublayersXML: outerFl.sublayersXML,
            outerFxSublayersXML: outerFx.sublayersXML,
            innerBgSublayersXML: innerBg.sublayersXML,
            innerFgSublayersXML: innerFl.sublayersXML,
            innerFxSublayersXML: innerFx.sublayersXML,
            outerFgOverscanScale: (outerLockCutout != nil || outerUnlockCutout != nil) ? cutoutOverscan : 1.0,
            innerFgOverscanScale: (innerLockCutout != nil || innerUnlockCutout != nil) ? cutoutOverscan : 1.0,
            outerBgOverrides: outerBg.overrides,
            outerFloatingOverrides: outerFl.overrides + outerFx.overrides,
            innerBgOverrides: innerBg.overrides,
            innerFloatingOverrides: innerFl.overrides + innerFx.overrides,
            duration: spec.durationSeconds,
            bounce: spec.springBounce,
            gyroIntensity: spec.gyroIntensity
        )
        try caml.data(using: .utf8)?.write(to: ca.appendingPathComponent("main.caml"), options: .atomic)
    }

    // MARK: - Internal CAML Builders

    private static func buildAndEncodeMorphBackground(
        lockImage: UIImage,
        unlockImage: UIImage,
        sleepImage: UIImage?,
        lockLiveSequence: ExtractedVideoSequence?,
        unlockLiveSequence: ExtractedVideoSequence?,
        autoReversesLive: Bool,
        preset: MorphTransitionPreset,
        assetsDir: URL,
        canvas: CanvasMetrics = .standardPhone
    ) throws -> LayerBuildResult {
        let activeUnlockLive = (unlockLiveSequence?.frameJPEGs.isEmpty == false) ? unlockLiveSequence : nil
        let activeLockLive = (lockLiveSequence?.frameJPEGs.isEmpty == false) ? lockLiveSequence : nil
        let aPrefix = canvas.assetPrefix
        let idPrefix = canvas.idPrefix
        let namePrefix = canvas.namePrefix

        if let lockSeq = activeLockLive {
            for (idx, frameData) in lockSeq.frameJPEGs.enumerated() {
                try frameData.write(to: assetsDir.appendingPathComponent("\(aPrefix)lock_frame_\(idx).jpg"), options: .atomic)
            }
        } else {
            try autoreleasepool {
                let lockScaled = lockImage.aspectFilled(to: canvas.pixelSize)
                guard let lockJPG = lockScaled.jpegData(compressionQuality: 0.88) else {
                    throw NSError(domain: "SamaeCompiler", code: -10, userInfo: [NSLocalizedDescriptionKey: L("Failed to encode wallpaper images")])
                }
                try lockJPG.write(to: assetsDir.appendingPathComponent("\(aPrefix)locked.jpg"), options: .atomic)
            }
        }

        if let unlockSeq = activeUnlockLive {
            for (idx, frameData) in unlockSeq.frameJPEGs.enumerated() {
                try frameData.write(to: assetsDir.appendingPathComponent("\(aPrefix)unlock_frame_\(idx).jpg"), options: .atomic)
            }
        } else {
            try autoreleasepool {
                let unlockScaled = unlockImage.aspectFilled(to: canvas.pixelSize)
                guard let unlockJPG = unlockScaled.jpegData(compressionQuality: 0.88) else {
                    throw NSError(domain: "SamaeCompiler", code: -10, userInfo: [NSLocalizedDescriptionKey: L("Failed to encode wallpaper images")])
                }
                try unlockJPG.write(to: assetsDir.appendingPathComponent("\(aPrefix)unlock.jpg"), options: .atomic)
            }
        }

        var hasCustomSleep = false
        if let sleepImage {
            autoreleasepool {
                if let sleepJPG = sleepImage.aspectFilled(to: canvas.pixelSize).jpegData(compressionQuality: 0.84),
                   (try? sleepJPG.write(to: assetsDir.appendingPathComponent("\(aPrefix)sleep.jpg"), options: .atomic)) != nil {
                    hasCustomSleep = true
                }
            }
        }

        var sublayers: [String] = []
        var overrides: [StateOverride] = []

        let unlockId = "\(idPrefix)unlock_layer"
        let unlockName = "\(namePrefix)Unlock Layer"
        let lockedId = "\(idPrefix)locked_layer"
        let lockedName = "\(namePrefix)Locked Layer"
        let sleepId = "\(idPrefix)sleep_layer"
        let sleepName = "\(namePrefix)Sleep Layer"
        let sleepDimId = "\(idPrefix)sleep_dimmer"
        let sleepDimName = "\(namePrefix)Sleep Dimmer"

        sublayers.append(
            morphMediaLayerXML(
                id: unlockId,
                name: unlockName,
                zPosition: 0,
                staticFilename: "\(aPrefix)unlock.jpg",
                livePrefix: "\(aPrefix)unlock_frame",
                liveSequence: activeUnlockLive,
                autoReverses: autoReversesLive,
                canvas: canvas
            )
        )

        sublayers.append(
            morphMediaLayerXML(
                id: lockedId,
                name: lockedName,
                zPosition: 1,
                staticFilename: "\(aPrefix)locked.jpg",
                livePrefix: "\(aPrefix)lock_frame",
                liveSequence: activeLockLive,
                autoReverses: autoReversesLive,
                canvas: canvas
            )
        )

        if hasCustomSleep {
            sublayers.append("""
                  <CALayer id="\(sleepId)" name="\(sleepName)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="2" opacity="0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents>
                      <CGImage src="assets/\(aPrefix)sleep.jpg"/>
                    </contents>
                  </CALayer>
            """)
            overrides.append(StateOverride(targetId: sleepId, layerName: sleepName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 0.0, unlockVal: 0.0, isInteger: false))
        } else {
            let sleepDimAlpha = (preset == .aodGaze) ? 0.78 : 0.48
            sublayers.append("""
                  <CALayer id="\(sleepDimId)" name="\(sleepDimName)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="2" opacity="0" backgroundColor="0 0 0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular"/>
            """)
            overrides.append(StateOverride(targetId: sleepDimId, layerName: sleepDimName, keyPath: "opacity", sleepVal: sleepDimAlpha, lockedVal: 0.0, unlockVal: 0.0, isInteger: false))
        }

        let cy = canvas.centerYDouble
        let cx = canvas.centerXDouble
        let cxIsInt = abs(cx - cx.rounded()) < 0.001
        let cyIsInt = abs(cy - cy.rounded()) < 0.001
        let lockExitY = (Double(canvas.height) * 1.1137).rounded()
        let unlockSleepY = (cy - 30.0 * canvas.scaleY).rounded()
        let unlockLockedY = (cy - 18.0 * canvas.scaleY).rounded()
        let holoLockUnlockX = (cx + 20.0 * canvas.scaleX).rounded()
        let holoUnlockSleepX = (cx - 20.0 * canvas.scaleX).rounded()
        let holoUnlockLockedX = (cx - 17.0 * canvas.scaleX).rounded()

        switch preset {
        case .curtainRise:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "position.y", sleepVal: cy, lockedVal: cy, unlockVal: lockExitY, isInteger: cyIsInt),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.scale.xy", sleepVal: 1.02, lockedVal: 1.0, unlockVal: 0.96, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "position.y", sleepVal: unlockSleepY, lockedVal: unlockLockedY, unlockVal: cy, isInteger: cyIsInt),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.08, lockedVal: 1.06, unlockVal: 1.0, isInteger: false),
            ])

        case .burstZoom:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.scale.xy", sleepVal: 1.04, lockedVal: 1.0, unlockVal: 0.86, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.24, lockedVal: 1.22, unlockVal: 1.0, isInteger: false),
            ])

        case .crossfade:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.scale.xy", sleepVal: 1.02, lockedVal: 1.0, unlockVal: 1.03, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.04, lockedVal: 1.03, unlockVal: 1.0, isInteger: false),
            ])

        case .flashAwaken:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.scale.xy", sleepVal: 1.02, lockedVal: 1.0, unlockVal: 1.08, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.12, lockedVal: 1.10, unlockVal: 1.0, isInteger: false),
            ])

        case .holoCard:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.rotation.y", sleepVal: -0.06, lockedVal: 0.0, unlockVal: 0.24, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "position.x", sleepVal: cx, lockedVal: cx, unlockVal: holoLockUnlockX, isInteger: cxIsInt),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.rotation.y", sleepVal: -0.24, lockedVal: -0.22, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "position.x", sleepVal: holoUnlockSleepX, lockedVal: holoUnlockLockedX, unlockVal: cx, isInteger: cxIsInt),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.06, lockedVal: 1.05, unlockVal: 1.0, isInteger: false),
            ])

        case .aodGaze:
            overrides.append(contentsOf: [
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "opacity", sleepVal: 1.0, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: lockedId, layerName: lockedName, keyPath: "transform.scale.xy", sleepVal: 0.94, lockedVal: 1.0, unlockVal: 1.06, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: unlockId, layerName: unlockName, keyPath: "transform.scale.xy", sleepVal: 1.14, lockedVal: 1.12, unlockVal: 1.0, isInteger: false),
            ])
        }

        return LayerBuildResult(sublayersXML: sublayers.joined(separator: "\n"), overrides: overrides)
    }

    private static func buildAndEncodeMorphFloating(
        lockCutout: UIImage?,
        unlockCutout: UIImage?,
        preset: MorphTransitionPreset,
        assetsDir: URL,
        canvas: CanvasMetrics = .standardPhone
    ) throws -> LayerBuildResult {
        let aPrefix = canvas.assetPrefix
        let idPrefix = canvas.idPrefix
        let namePrefix = canvas.namePrefix

        var hasLockCutout = false
        var hasUnlockCutout = false
        if let lockCut = lockCutout {
            try autoreleasepool {
                let scaled = lockCut.aspectFilled(to: canvas.pixelSize)
                if let png = scaled.pngData() {
                    try png.write(to: assetsDir.appendingPathComponent("\(aPrefix)cutout_lock.png"), options: .atomic)
                    hasLockCutout = true
                }
            }
        }
        if let unlockCut = unlockCutout {
            try autoreleasepool {
                let scaled = unlockCut.aspectFilled(to: canvas.pixelSize)
                if let png = scaled.pngData() {
                    try png.write(to: assetsDir.appendingPathComponent("\(aPrefix)cutout_unlock.png"), options: .atomic)
                    hasUnlockCutout = true
                }
            }
        }

        guard hasLockCutout || hasUnlockCutout else {
            return LayerBuildResult(sublayersXML: "", overrides: [])
        }

        var sublayers: [String] = []
        var overrides: [StateOverride] = []

        if hasUnlockCutout {
            let fid = "\(idPrefix)float_unlock"
            let fname = "\(namePrefix)Floating Unlock Subject"
            sublayers.append("""
                  <CALayer id="\(fid)" name="\(fname)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="1" opacity="0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents>
                      <CGImage src="assets/\(aPrefix)cutout_unlock.png"/>
                    </contents>
                  </CALayer>
            """)
            overrides.append(contentsOf: [
                StateOverride(targetId: fid, layerName: fname, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.0, unlockVal: 1.0, isInteger: false),
                StateOverride(targetId: fid, layerName: fname, keyPath: "transform.scale.xy", sleepVal: 1.16, lockedVal: 1.14, unlockVal: 1.0, isInteger: false),
            ])
        }

        if hasLockCutout {
            let fid = "\(idPrefix)float_lock"
            let fname = "\(namePrefix)Floating Lock Subject"
            let cy = canvas.centerYDouble
            let cyIsInt = abs(cy - cy.rounded()) < 0.001
            sublayers.append("""
                  <CALayer id="\(fid)" name="\(fname)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="2" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents>
                      <CGImage src="assets/\(aPrefix)cutout_lock.png"/>
                    </contents>
                  </CALayer>
            """)
            let unlockY: Double = (preset == .curtainRise) ? (Double(canvas.height) * 1.137).rounded() : cy
            let unlockScale: Double = (preset == .burstZoom) ? 0.84 : 1.06
            overrides.append(contentsOf: [
                StateOverride(targetId: fid, layerName: fname, keyPath: "opacity", sleepVal: 0.72, lockedVal: 1.0, unlockVal: 0.0, isInteger: false),
                StateOverride(targetId: fid, layerName: fname, keyPath: "position.y", sleepVal: cy, lockedVal: cy, unlockVal: unlockY, isInteger: cyIsInt),
                StateOverride(targetId: fid, layerName: fname, keyPath: "transform.scale.xy", sleepVal: 0.98, lockedVal: 1.0, unlockVal: unlockScale, isInteger: false),
            ])
        }

        return LayerBuildResult(sublayersXML: sublayers.joined(separator: "\n"), overrides: overrides)
    }

    private static func discreteContentsAnimationXML(
        prefix: String,
        frameCount: Int,
        duration: Double,
        autoReverses: Bool
    ) -> String {
        var frameTags: [String] = []
        frameTags.reserveCapacity(frameCount)
        for i in 0..<frameCount {
            frameTags.append("              <CGImage src=\"assets/\(prefix)_\(i).jpg\"/>")
        }
        let framesJoined = frameTags.joined(separator: "\n")
        let durStr = String(format: "%.3f", max(0.2, duration))
        let revInt = autoReverses ? 1 : 0

        return """
                <contents><CGImage src="assets/\(prefix)_0.jpg"/></contents>
                <animations>
                  <animation type="CAKeyframeAnimation" calculationMode="discrete" fillMode="both" keyPath="contents" beginTime="1e-100" duration="\(durStr)" removedOnCompletion="0" repeatCount="inf" repeatDuration="0" speed="1" timeOffset="0" autoreverses="\(revInt)">
                    <values>
        \(framesJoined)
                    </values>
                  </animation>
                </animations>
        """
    }

    private static func morphMediaLayerXML(
        id: String,
        name: String,
        zPosition: Int,
        staticFilename: String,
        livePrefix: String,
        liveSequence: ExtractedVideoSequence?,
        autoReverses: Bool,
        canvas: CanvasMetrics = .standardPhone
    ) -> String {
        let bodyXML: String
        if let seq = liveSequence, !seq.frameJPEGs.isEmpty {
            bodyXML = discreteContentsAnimationXML(
                prefix: livePrefix,
                frameCount: seq.frameJPEGs.count,
                duration: seq.durationSeconds,
                autoReverses: autoReverses
            )
        } else {
            bodyXML = """
                <contents>
                  <CGImage src="assets/\(staticFilename)"/>
                </contents>
            """
        }

        return """
              <CALayer id="\(id)" name="\(name)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="\(zPosition)" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
        \(bodyXML)
              </CALayer>
        """
    }

    private static func buildAndEncodeVideoLayers(
        spec: VideoCompileSpec,
        assetsDir: URL,
        canvas: CanvasMetrics = .standardPhone,
        sequenceOverride: ExtractedVideoSequence? = nil
    ) throws -> LayerBuildResult {
        let seq = sequenceOverride ?? spec.sequence
        let aPrefix = canvas.assetPrefix
        let idPrefix = canvas.idPrefix
        let namePrefix = canvas.namePrefix

        for (idx, frameData) in seq.frameJPEGs.enumerated() {
            try frameData.write(to: assetsDir.appendingPathComponent("\(aPrefix)frame_\(idx).jpg"), options: .atomic)
        }

        let animBody = discreteContentsAnimationXML(
            prefix: "\(aPrefix)frame",
            frameCount: seq.frameJPEGs.count,
            duration: seq.durationSeconds,
            autoReverses: spec.loopStyle == .pingPong
        )

        let seqId = "\(idPrefix)video_seq_layer"
        let seqName = "\(namePrefix)Video Sequence Layer"
        var sublayers: [String] = []
        sublayers.append("""
              <CALayer id="\(seqId)" name="\(seqName)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
        \(animBody)
              </CALayer>
        """)

        var overrides: [StateOverride] = [
            StateOverride(targetId: seqId, layerName: seqName, keyPath: "transform.scale.xy", sleepVal: 1.02, lockedVal: 1.0, unlockVal: spec.unlockZoomScale, isInteger: false)
        ]

        if spec.dimInSleepMode {
            let dimId = "\(idPrefix)video_sleep_dim"
            let dimName = "\(namePrefix)Sleep Dimmer"
            sublayers.append("""
                  <CALayer id="\(dimId)" name="\(dimName)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="2" opacity="0" backgroundColor="0 0 0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular"/>
            """)
            overrides.append(StateOverride(targetId: dimId, layerName: dimName, keyPath: "opacity", sleepVal: 0.65, lockedVal: 0.0, unlockVal: 0.0, isInteger: false))
        }

        return LayerBuildResult(sublayersXML: sublayers.joined(separator: "\n"), overrides: overrides)
    }

    private static func buildAndEncodeForegroundFX(
        particlePreset: ParticlePreset,
        includeFlashPulse: Bool,
        assetsDir: URL,
        canvas: CanvasMetrics = .standardPhone,
        encodeAssets: Bool = true
    ) throws -> LayerBuildResult {
        if encodeAssets && particlePreset != .none {
            let spriteAssets = ParticleSpriteRenderer.assets(for: particlePreset)
            for asset in spriteAssets {
                try asset.data.write(to: assetsDir.appendingPathComponent(asset.filename), options: .atomic)
            }
        }

        guard particlePreset != .none || includeFlashPulse else {
            return LayerBuildResult(sublayersXML: "", overrides: [])
        }

        var sublayers: [String] = []
        var overrides: [StateOverride] = []

        if includeFlashPulse {
            let fid = "\(canvas.idPrefix)flash_veil"
            let fname = "\(canvas.namePrefix)Flash Veil"
            let veilW = Int((510.0 * canvas.scaleX).rounded())
            let veilH = Int((964.0 * canvas.scaleY).rounded())
            sublayers.append("""
                  <CALayer id="\(fid)" name="\(fname)" bounds="0 0 \(veilW) \(veilH)" position="\(canvas.centerPosString)" zPosition="1" opacity="0" backgroundColor="1 0.98 0.94" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular"/>
            """)
            overrides.append(StateOverride(targetId: fid, layerName: fname, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.0, unlockVal: 0.06, isInteger: false))
        }

        if particlePreset != .none {
            let volumetric = buildVolumetricLightLayers(for: particlePreset, canvas: canvas)
            sublayers.append(contentsOf: volumetric.layersXML)
            overrides.append(contentsOf: volumetric.overrides)

            let emitters = buildEmitterLayers(for: particlePreset, canvas: canvas)
            sublayers.append(contentsOf: emitters.layersXML)
            for emitter in emitters.layerRefs {
                overrides.append(StateOverride(targetId: emitter.id, layerName: emitter.name, keyPath: "opacity", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 0.88, isInteger: false))
                overrides.append(StateOverride(targetId: emitter.id, layerName: emitter.name, keyPath: "birthRate", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false))
            }
        }

        return LayerBuildResult(sublayersXML: sublayers.joined(separator: "\n"), overrides: overrides)
    }

    private struct EmitterCellSpec {
        let id: String
        let spriteFilename: String
        let colorRGB: String
        let colorAlpha: String
        let birthRate: String
        let lifetime: String
        let velocity: String
        let velocityRange: String
        let emissionLong: String
        let emissionRange: String
        let scale: String
        let scaleRange: String
        let scaleSpeed: String
        let alphaRange: String
        let alphaSpeed: String
        let spin: String
        let spinRange: String
        let xAccel: String
        let yAccel: String
        let redRange: String
        let greenRange: String
        let blueRange: String
        let greenSpeed: String
        let blueSpeed: String

        init(
            id: String,
            spriteFilename: String,
            colorRGB: String = "1 1 1",
            colorAlpha: String = "0.94",
            birthRate: String,
            lifetime: String,
            velocity: String,
            velocityRange: String = "8",
            emissionLong: String,
            emissionRange: String,
            scale: String,
            scaleRange: String,
            scaleSpeed: String = "-0.01",
            alphaRange: String = "0.25",
            alphaSpeed: String = "-0.10",
            spin: String = "0",
            spinRange: String = "0",
            xAccel: String = "0",
            yAccel: String = "0",
            redRange: String = "0.04",
            greenRange: String = "0.04",
            blueRange: String = "0.04",
            greenSpeed: String = "0",
            blueSpeed: String = "0"
        ) {
            self.id = id
            self.spriteFilename = spriteFilename
            self.colorRGB = colorRGB
            self.colorAlpha = colorAlpha
            self.birthRate = birthRate
            self.lifetime = lifetime
            self.velocity = velocity
            self.velocityRange = velocityRange
            self.emissionLong = emissionLong
            self.emissionRange = emissionRange
            self.scale = scale
            self.scaleRange = scaleRange
            self.scaleSpeed = scaleSpeed
            self.alphaRange = alphaRange
            self.alphaSpeed = alphaSpeed
            self.spin = spin
            self.spinRange = spinRange
            self.xAccel = xAccel
            self.yAccel = yAccel
            self.redRange = redRange
            self.greenRange = greenRange
            self.blueRange = blueRange
            self.greenSpeed = greenSpeed
            self.blueSpeed = blueSpeed
        }
    }

    private struct EmitterLayerSpec {
        let id: String
        let name: String
        let zPos: Int
        let renderMode: String
        let emitterPosX: Int
        let emitterPosY: Int
        let emitterW: Int
        let emitterH: Int
        let cells: [EmitterCellSpec]
    }

    private static func buildVolumetricLightLayers(
        for preset: ParticlePreset,
        canvas: CanvasMetrics = .standardPhone
    ) -> (layersXML: [String], overrides: [StateOverride]) {
        let sx = canvas.scaleX
        let sy = canvas.scaleY
        let idP = canvas.idPrefix
        let nP = canvas.namePrefix

        switch preset {
        case .sunbeamRays:
            let s0Id = "\(idP)sunbeam_layer_0"
            let s0Name = "\(nP)Sunbeam Shaft A"
            let s1Id = "\(idP)sunbeam_layer_1"
            let s1Name = "\(nP)Sunbeam Shaft B"
            let s0W = Int((520.0 * sx).rounded())
            let s0H = Int((960.0 * sy).rounded())
            let s0X = Int((165.0 * sx).rounded())
            let s0Y = Int((480.0 * sy).rounded())
            let s0MinX = Int((145.0 * sx).rounded())
            let s0MaxX = Int((195.0 * sx).rounded())
            let s1W = Int((480.0 * sx).rounded())
            let s1H = Int((920.0 * sy).rounded())
            let s1X = Int((235.0 * sx).rounded())
            let s1Y = Int((450.0 * sy).rounded())

            let layer0 = """
                  <CALayer id="\(s0Id)" name="\(s0Name)" bounds="0 0 \(s0W) \(s0H)" position="\(s0X) \(s0Y)" zPosition="2" opacity="0.78" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents type="CGImage" src="assets/particle_sunbeam_veil.png"/>
                    <compositingFilter type="CAFilter" filter="plusL" name="plusL"/>
                    <animations>
                      <animation type="CAKeyframeAnimation" keyPath="opacity" autoreverses="1" beginTime="1e-100" duration="5.6" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="0.42"/>
                          <real value="0.85"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="position.x" autoreverses="1" beginTime="1e-100" duration="7.8" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="\(s0MinX)"/>
                          <real value="\(s0MaxX)"/>
                        </values>
                      </animation>
                    </animations>
                  </CALayer>
            """
            let layer1 = """
                  <CALayer id="\(s1Id)" name="\(s1Name)" bounds="0 0 \(s1W) \(s1H)" position="\(s1X) \(s1Y)" zPosition="3" opacity="0.55" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents type="CGImage" src="assets/particle_sunbeam_veil.png"/>
                    <compositingFilter type="CAFilter" filter="plusL" name="plusL"/>
                    <animations>
                      <animation type="CAKeyframeAnimation" keyPath="opacity" autoreverses="1" beginTime="1e-100" duration="7.2" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="0.25"/>
                          <real value="0.62"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="transform.rotation.z" autoreverses="1" beginTime="1e-100" duration="9.4" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="-0.06"/>
                          <real value="0.05"/>
                        </values>
                      </animation>
                    </animations>
                  </CALayer>
            """
            return (
                [layer0, layer1],
                [
                    StateOverride(targetId: s0Id, layerName: s0Name, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.78, unlockVal: 0.65, isInteger: false),
                    StateOverride(targetId: s0Id, layerName: s0Name, keyPath: "speed", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                    StateOverride(targetId: s1Id, layerName: s1Name, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.55, unlockVal: 0.45, isInteger: false),
                    StateOverride(targetId: s1Id, layerName: s1Name, keyPath: "speed", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false)
                ]
            )

        case .auroraRibbon:
            let a0Id = "\(idP)aurora_layer_0"
            let a0Name = "\(nP)Aurora Silk Veil A"
            let a1Id = "\(idP)aurora_layer_1"
            let a1Name = "\(nP)Aurora Silk Veil B"
            let a0W = Int((560.0 * sx).rounded())
            let a0H = Int((620.0 * sy).rounded())
            let a0X = Int((195.0 * sx).rounded())
            let a0Y = Int((570.0 * sy).rounded())
            let a1W = Int((540.0 * sx).rounded())
            let a1H = Int((560.0 * sy).rounded())
            let a1X = Int((195.0 * sx).rounded())
            let a1Y = Int((390.0 * sy).rounded())
            let minX = Int((145.0 * sx).rounded())
            let maxX = Int((245.0 * sx).rounded())

            let layer0 = """
                  <CALayer id="\(a0Id)" name="\(a0Name)" bounds="0 0 \(a0W) \(a0H)" position="\(a0X) \(a0Y)" zPosition="2" opacity="0.80" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents type="CGImage" src="assets/particle_aurora_silk_a.png"/>
                    <compositingFilter type="CAFilter" filter="plusL" name="plusL"/>
                    <animations>
                      <animation type="CAKeyframeAnimation" keyPath="position.x" autoreverses="1" beginTime="1e-100" duration="6.8" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="\(minX)"/>
                          <real value="\(maxX)"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="transform.scale.x" autoreverses="1" beginTime="1e-100" duration="5.4" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="0.96"/>
                          <real value="1.14"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="opacity" autoreverses="1" beginTime="1e-100" duration="4.9" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="0.48"/>
                          <real value="0.86"/>
                        </values>
                      </animation>
                    </animations>
                  </CALayer>
            """
            let layer1 = """
                  <CALayer id="\(a1Id)" name="\(a1Name)" bounds="0 0 \(a1W) \(a1H)" position="\(a1X) \(a1Y)" zPosition="3" opacity="0.58" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <contents type="CGImage" src="assets/particle_aurora_silk_a.png"/>
                    <compositingFilter type="CAFilter" filter="plusL" name="plusL"/>
                    <animations>
                      <animation type="CAKeyframeAnimation" keyPath="position.x" autoreverses="1" beginTime="1e-100" duration="8.4" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="\(maxX)"/>
                          <real value="\(minX)"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="transform.rotation.z" autoreverses="1" beginTime="1e-100" duration="9.2" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="-0.08"/>
                          <real value="0.08"/>
                        </values>
                      </animation>
                      <animation type="CAKeyframeAnimation" keyPath="opacity" autoreverses="1" beginTime="1e-100" duration="6.3" fillMode="both" removedOnCompletion="0" repeatCount="inf" timingFunction="easeInEaseOut">
                        <keyTimes>
                          <integer value="0"/>
                          <integer value="1"/>
                        </keyTimes>
                        <values>
                          <real value="0.32"/>
                          <real value="0.68"/>
                        </values>
                      </animation>
                    </animations>
                  </CALayer>
            """
            return (
                [layer0, layer1],
                [
                    StateOverride(targetId: a0Id, layerName: a0Name, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.80, unlockVal: 0.68, isInteger: false),
                    StateOverride(targetId: a0Id, layerName: a0Name, keyPath: "speed", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false),
                    StateOverride(targetId: a1Id, layerName: a1Name, keyPath: "opacity", sleepVal: 0.0, lockedVal: 0.58, unlockVal: 0.48, isInteger: false),
                    StateOverride(targetId: a1Id, layerName: a1Name, keyPath: "speed", sleepVal: 0.0, lockedVal: 1.0, unlockVal: 1.0, isInteger: false)
                ]
            )

        default:
            return ([], [])
        }
    }

    private static func buildEmitterLayers(
        for preset: ParticlePreset,
        canvas: CanvasMetrics = .standardPhone
    ) -> (layersXML: [String], layerRefs: [(id: String, name: String)]) {
        let specs: [EmitterLayerSpec]
        switch preset {
        case .none:
            specs = []

        case .meteorShower:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Shooting Meteors",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 260,
                    emitterPosY: 760,
                    emitterW: 420,
                    emitterH: 260,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_meteor_streak",
                            spriteFilename: "particle_meteor_streak.png",
                            colorRGB: "1 1 1",
                            colorAlpha: "0.96",
                            birthRate: "1.6",
                            lifetime: "2.2",
                            velocity: "320",
                            velocityRange: "90",
                            emissionLong: "-2.3562",
                            emissionRange: "0.035",
                            scale: "0.72",
                            scaleRange: "0.28",
                            scaleSpeed: "-0.04",
                            alphaRange: "0.18",
                            alphaSpeed: "-0.38",
                            spin: "0",
                            spinRange: "0",
                            xAccel: "-20",
                            yAccel: "-20"
                        )
                    ]
                ),
                EmitterLayerSpec(
                    id: "samae_emitter_1",
                    name: "Sky Cross Stars",
                    zPos: 6,
                    renderMode: "additive",
                    emitterPosX: 195,
                    emitterPosY: 560,
                    emitterW: 390,
                    emitterH: 520,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_meteor_star",
                            spriteFilename: "particle_meteor_star.png",
                            colorRGB: "0.86 0.94 1",
                            colorAlpha: "0.90",
                            birthRate: "4.5",
                            lifetime: "4.2",
                            velocity: "2",
                            velocityRange: "2",
                            emissionLong: "0",
                            emissionRange: "6.283",
                            scale: "0.34",
                            scaleRange: "0.18",
                            scaleSpeed: "-0.02",
                            alphaRange: "0.30",
                            alphaSpeed: "-0.22",
                            spin: "0",
                            spinRange: "0"
                        )
                    ]
                )
            ]

        case .sunbeamRays:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Sunbeam Prism Motes",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 175,
                    emitterPosY: 520,
                    emitterW: 340,
                    emitterH: 560,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_sunbeam_mote",
                            spriteFilename: "particle_sunbeam_mote.png",
                            colorRGB: "1 0.94 0.76",
                            colorAlpha: "0.88",
                            birthRate: "5.5",
                            lifetime: "6.5",
                            velocity: "12",
                            velocityRange: "6",
                            emissionLong: "-0.85",
                            emissionRange: "0.70",
                            scale: "0.42",
                            scaleRange: "0.22",
                            scaleSpeed: "-0.01",
                            alphaRange: "0.30",
                            alphaSpeed: "-0.12",
                            spin: "0.15",
                            spinRange: "0.25",
                            xAccel: "2",
                            yAccel: "-2"
                        )
                    ]
                )
            ]

        case .auroraRibbon:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Aurora Prism Flares",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 195,
                    emitterPosY: 480,
                    emitterW: 390,
                    emitterH: 560,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_aurora_flare",
                            spriteFilename: "particle_aurora_flare.png",
                            colorRGB: "0.82 0.96 1",
                            colorAlpha: "0.88",
                            birthRate: "4.8",
                            lifetime: "5.0",
                            velocity: "10",
                            velocityRange: "5",
                            emissionLong: "0.20",
                            emissionRange: "3.14",
                            scale: "0.38",
                            scaleRange: "0.20",
                            scaleSpeed: "-0.015",
                            alphaRange: "0.32",
                            alphaSpeed: "-0.16",
                            spin: "0",
                            spinRange: "0.08",
                            redRange: "0.15",
                            greenRange: "0.12",
                            blueRange: "0.15"
                        )
                    ]
                )
            ]

        case .sakura:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Sakura Petals",
                    zPos: 5,
                    renderMode: "unordered",
                    emitterPosX: 230,
                    emitterPosY: 870,
                    emitterW: 440,
                    emitterH: 80,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_sakura_a",
                            spriteFilename: "particle_sakura_a.png",
                            colorRGB: "1 0.94 0.96",
                            colorAlpha: "0.94",
                            birthRate: "5.2",
                            lifetime: "9.5",
                            velocity: "48",
                            velocityRange: "18",
                            emissionLong: "-1.82",
                            emissionRange: "0.45",
                            scale: "0.34",
                            scaleRange: "0.14",
                            alphaRange: "0.16",
                            alphaSpeed: "-0.04",
                            spin: "0.90",
                            spinRange: "1.40",
                            xAccel: "-8",
                            yAccel: "-10"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_sakura_b",
                            spriteFilename: "particle_sakura_b.png",
                            colorRGB: "1 0.90 0.94",
                            colorAlpha: "0.94",
                            birthRate: "4.5",
                            lifetime: "9.0",
                            velocity: "56",
                            velocityRange: "20",
                            emissionLong: "-1.75",
                            emissionRange: "0.52",
                            scale: "0.30",
                            scaleRange: "0.12",
                            alphaRange: "0.18",
                            alphaSpeed: "-0.05",
                            spin: "1.50",
                            spinRange: "1.80",
                            xAccel: "-12",
                            yAccel: "-13"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_sakura_bokeh",
                            spriteFilename: "particle_sakura_bokeh.png",
                            colorRGB: "1 0.88 0.93",
                            colorAlpha: "0.78",
                            birthRate: "1.1",
                            lifetime: "7.5",
                            velocity: "72",
                            velocityRange: "16",
                            emissionLong: "-1.80",
                            emissionRange: "0.35",
                            scale: "0.68",
                            scaleRange: "0.22",
                            alphaRange: "0.20",
                            alphaSpeed: "-0.05",
                            spin: "0.40",
                            spinRange: "0.60",
                            xAccel: "-14",
                            yAccel: "-14"
                        )
                    ]
                )
            ]

        case .snowfall:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Crystal Snowfall",
                    zPos: 5,
                    renderMode: "unordered",
                    emitterPosX: 195,
                    emitterPosY: 870,
                    emitterW: 430,
                    emitterH: 70,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_snow_a",
                            spriteFilename: "particle_snow_crystal_a.png",
                            colorRGB: "0.96 0.99 1",
                            colorAlpha: "0.94",
                            birthRate: "6.5",
                            lifetime: "10.5",
                            velocity: "38",
                            velocityRange: "14",
                            emissionLong: "-1.42",
                            emissionRange: "0.38",
                            scale: "0.36",
                            scaleRange: "0.16",
                            alphaRange: "0.20",
                            alphaSpeed: "-0.04",
                            spin: "0.45",
                            spinRange: "0.70",
                            xAccel: "6",
                            yAccel: "-6"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_snow_b",
                            spriteFilename: "particle_snow_crystal_b.png",
                            colorRGB: "0.92 0.97 1",
                            colorAlpha: "0.90",
                            birthRate: "7.5",
                            lifetime: "11.5",
                            velocity: "26",
                            velocityRange: "10",
                            emissionLong: "-1.48",
                            emissionRange: "0.45",
                            scale: "0.24",
                            scaleRange: "0.10",
                            alphaRange: "0.22",
                            alphaSpeed: "-0.04",
                            spin: "0.30",
                            spinRange: "0.50",
                            xAccel: "4",
                            yAccel: "-4"
                        )
                    ]
                )
            ]

        case .starlight:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Anamorphic Cross Flares",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 195,
                    emitterPosY: 460,
                    emitterW: 380,
                    emitterH: 760,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_star_cross",
                            spriteFilename: "particle_star_cross.png",
                            colorRGB: "0.90 0.95 1",
                            colorAlpha: "0.92",
                            birthRate: "5.5",
                            lifetime: "4.6",
                            velocity: "4",
                            velocityRange: "3",
                            emissionLong: "1.5708",
                            emissionRange: "3.1416",
                            scale: "0.44",
                            scaleRange: "0.24",
                            scaleSpeed: "-0.02",
                            alphaRange: "0.35",
                            alphaSpeed: "-0.18",
                            spin: "0",
                            spinRange: "0"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_star_octa",
                            spriteFilename: "particle_star_octa.png",
                            colorRGB: "1 0.96 0.88",
                            colorAlpha: "0.90",
                            birthRate: "4.5",
                            lifetime: "5.2",
                            velocity: "6",
                            velocityRange: "4",
                            emissionLong: "1.5708",
                            emissionRange: "3.1416",
                            scale: "0.32",
                            scaleRange: "0.16",
                            scaleSpeed: "-0.015",
                            alphaRange: "0.30",
                            alphaSpeed: "-0.15",
                            spin: "0",
                            spinRange: "0"
                        )
                    ]
                )
            ]

        case .embers:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Fire Spark Lances",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 195,
                    emitterPosY: -15,
                    emitterW: 400,
                    emitterH: 70,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_ember_streak",
                            spriteFilename: "particle_ember_streak.png",
                            colorRGB: "1 0.86 0.62",
                            colorAlpha: "0.96",
                            birthRate: "9.0",
                            lifetime: "4.6",
                            velocity: "92",
                            velocityRange: "34",
                            emissionLong: "1.45",
                            emissionRange: "0.14",
                            scale: "0.38",
                            scaleRange: "0.18",
                            alphaRange: "0.22",
                            alphaSpeed: "-0.18",
                            spin: "0",
                            spinRange: "0",
                            xAccel: "10",
                            yAccel: "22",
                            greenSpeed: "-0.12",
                            blueSpeed: "-0.16"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_ember_shard",
                            spriteFilename: "particle_ember_shard.png",
                            colorRGB: "1 0.62 0.24",
                            colorAlpha: "0.92",
                            birthRate: "8.0",
                            lifetime: "5.8",
                            velocity: "58",
                            velocityRange: "22",
                            emissionLong: "1.48",
                            emissionRange: "0.42",
                            scale: "0.26",
                            scaleRange: "0.12",
                            alphaRange: "0.25",
                            alphaSpeed: "-0.14",
                            spin: "1.80",
                            spinRange: "2.40",
                            xAccel: "14",
                            yAccel: "14",
                            greenSpeed: "-0.09"
                        )
                    ]
                )
            ]

        case .fireflies:
            specs = [
                EmitterLayerSpec(
                    id: "samae_emitter_0",
                    name: "Bioluminescent Fireflies",
                    zPos: 5,
                    renderMode: "additive",
                    emitterPosX: 195,
                    emitterPosY: 360,
                    emitterW: 380,
                    emitterH: 680,
                    cells: [
                        EmitterCellSpec(
                            id: "samae_cell_firefly_wisp",
                            spriteFilename: "particle_firefly_wisp.png",
                            colorRGB: "0.92 1 0.56",
                            colorAlpha: "0.94",
                            birthRate: "5.5",
                            lifetime: "6.8",
                            velocity: "18",
                            velocityRange: "8",
                            emissionLong: "1.25",
                            emissionRange: "1.20",
                            scale: "0.38",
                            scaleRange: "0.16",
                            alphaRange: "0.30",
                            alphaSpeed: "-0.12",
                            spin: "0.25",
                            spinRange: "0.50",
                            yAccel: "4"
                        ),
                        EmitterCellSpec(
                            id: "samae_cell_firefly_hex",
                            spriteFilename: "particle_firefly_hex.png",
                            colorRGB: "1 0.90 0.52",
                            colorAlpha: "0.65",
                            birthRate: "2.4",
                            lifetime: "8.0",
                            velocity: "10",
                            velocityRange: "5",
                            emissionLong: "1.57",
                            emissionRange: "2.40",
                            scale: "0.58",
                            scaleRange: "0.24",
                            alphaRange: "0.25",
                            alphaSpeed: "-0.08",
                            spin: "0.10",
                            spinRange: "0.20",
                            yAccel: "2"
                        )
                    ]
                )
            ]
        }

        var xmls: [String] = []
        var refs: [(id: String, name: String)] = []
        for layer in specs {
            let scaledID = "\(canvas.idPrefix)\(layer.id)"
            let scaledName = "\(canvas.namePrefix)\(layer.name)"
            let ePosX = Int((Double(layer.emitterPosX) * canvas.scaleX).rounded())
            let ePosY = Int((Double(layer.emitterPosY) * canvas.scaleY).rounded())
            let eW = Int((Double(layer.emitterW) * canvas.scaleX).rounded())
            let eH = Int((Double(layer.emitterH) * canvas.scaleY).rounded())
            refs.append((id: scaledID, name: scaledName))
            let cellsXML = layer.cells.map { c in
                """
                          <CAEmitterCell id="\(canvas.idPrefix)\(c.id)" name="\(canvas.idPrefix)\(c.id)" contentsScale="2" birthRate="\(c.birthRate)" lifetime="\(c.lifetime)" velocity="\(c.velocity)" velocityRange="\(c.velocityRange)" emissionRange="\(c.emissionRange)" emissionLongitude="\(c.emissionLong)" emissionLatitude="0" scale="\(c.scale)" scaleRange="\(c.scaleRange)" scaleSpeed="\(c.scaleSpeed)" alphaRange="\(c.alphaRange)" alphaSpeed="\(c.alphaSpeed)" spin="\(c.spin)" spinRange="\(c.spinRange)" xAcceleration="\(c.xAccel)" yAcceleration="\(c.yAccel)" redRange="\(c.redRange)" greenRange="\(c.greenRange)" blueRange="\(c.blueRange)" redSpeed="0" greenSpeed="\(c.greenSpeed)" blueSpeed="\(c.blueSpeed)">
                            <color value="\(c.colorRGB)" opacity="\(c.colorAlpha)"/>
                            <contents>
                              <CGImage src="assets/\(c.spriteFilename)"/>
                            </contents>
                          </CAEmitterCell>
                """
            }.joined(separator: "\n")

            xmls.append("""
                  <CAEmitterLayer id="\(scaledID)" name="\(scaledName)" bounds="0 0 \(canvas.width) \(canvas.height)" position="\(canvas.centerPosString)" zPosition="\(layer.zPos)" emitterPosition="\(ePosX) \(ePosY)" emitterSize="\(eW) \(eH)" emitterShape="rectangle" emitterMode="volume" renderMode="\(layer.renderMode)" birthRate="1" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <emitterCells>
            \(cellsXML)
                    </emitterCells>
                  </CAEmitterLayer>
            """)
        }
        return (xmls, refs)
    }

    private static func buildEmptyCAML(opaqueBlackRoot: Bool, appearanceAware: Bool = false) -> String {
        wrapRootCAML(opaqueBlackBackground: opaqueBlackRoot, sublayersXML: "", overrides: [], duration: 0.7, bounce: 0.3, appearanceAware: appearanceAware)
    }

    // MARK: - Symmetric 3-State & Spring Transition Serializer

    private static func statesAndTransitionsXML(
        overrides: [StateOverride],
        duration: Double,
        bounce: Double,
        appearanceAware: Bool = false,
        hasAppearanceSplitContainers: Bool = false
    ) -> String {
        let clampedDur = max(0.25, min(duration, 2.0))
        let clampedBounce = max(0.0, min(bounce, 1.0))

        let mass = 1.0
        let stiffness = (260.0 / max(0.35, clampedDur)).rounded()
        let criticalDamping = 2.0 * sqrt(stiffness * mass)
        let dampingRatio = 1.02 - (clampedBounce * 0.48)
        let damping = max(12.0, (criticalDamping * dampingRatio).rounded())
        let durAttr = String(format: "%.2f", clampedDur)

        func formatStateElements(for stage: LockScreenStage, appearance: String?) -> String {
            var lines: [String] = []
            for ov in overrides {
                var raw: Double
                switch stage {
                case .sleep: raw = ov.sleepVal
                case .locked: raw = ov.lockedVal
                case .unlock: raw = ov.unlockVal
                }
                // Pause hidden appearance's CAEmitterLayer particle spawning to save Lock Screen battery/GPU
                if let appearance, ov.keyPath == "birthRate" {
                    let isNightTarget = ov.targetId.hasPrefix("night_")
                    if (appearance == "Light" && isNightTarget) || (appearance == "Dark" && !isNightTarget) {
                        raw = 0.0
                    }
                }
                let typeStr = ov.isInteger ? "integer" : "real"
                let valStr = ov.isInteger ? String(Int(raw.rounded())) : String(format: "%.4f", raw)
                lines.append("""
                          <LKStateSetValue targetId="\(ov.targetId)" keyPath="\(ov.keyPath)">
                            <value type="\(typeStr)" value="\(valStr)"/>
                          </LKStateSetValue>
                """)
            }
            if let appearance, hasAppearanceSplitContainers {
                let isDark = (appearance == "Dark")
                lines.append("""
                          <LKStateSetValue targetId="\(appearanceLightContainerID)" keyPath="opacity">
                            <value type="integer" value="\(isDark ? 0 : 1)"/>
                          </LKStateSetValue>
                          <LKStateSetValue targetId="\(appearanceDarkContainerID)" keyPath="opacity">
                            <value type="integer" value="\(isDark ? 1 : 0)"/>
                          </LKStateSetValue>
                """)
            }
            guard !lines.isEmpty else { return "        <elements/>" }
            return (["        <elements>"] + lines + ["        </elements>"]).joined(separator: "\n")
        }

        func formatTransitionElements() -> String {
            var lines: [String] = []
            for ov in overrides {
                lines.append("""
                          <LKStateTransitionElement targetId="\(ov.targetId)" key="\(ov.keyPath)">
                            <animation type="CASpringAnimation" damping="\(Int(damping))" mass="1" stiffness="\(Int(stiffness))" velocity="0" duration="\(durAttr)" fillMode="backwards" keyPath="\(ov.keyPath)" mica_autorecalculatesDuration="1"/>
                          </LKStateTransitionElement>
                """)
            }
            if appearanceAware && hasAppearanceSplitContainers {
                for cid in [appearanceLightContainerID, appearanceDarkContainerID] {
                    lines.append("""
                          <LKStateTransitionElement targetId="\(cid)" key="opacity">
                            <animation type="CABasicAnimation" duration="0.45" fillMode="backwards" keyPath="opacity"/>
                          </LKStateTransitionElement>
                    """)
                }
            }
            guard !lines.isEmpty else { return "        <elements/>" }
            return (["        <elements>"] + lines + ["        </elements>"]).joined(separator: "\n")
        }

        // Apple's appearance-aware CollectionsPoster bundles (e.g. WWDC 2022 Clownfish) expose
        // `Locked Light` / `Unlock Light` / `Sleep Light` / `Locked Dark` / `Unlock Dark` / `Sleep Dark`
        // inside ONE bundle; PosterBoard drives appearance through `* Light` / `* Dark` state names.
        let stages: [(LockScreenStage, String)] = [(.locked, "Locked"), (.unlock, "Unlock"), (.sleep, "Sleep")]
        let appearances: [String?] = appearanceAware ? ["Light", "Dark"] : [nil]
        let transEls = formatTransitionElements()

        var stateBlocks: [String] = []
        var transitionBlocks: [String] = []
        for appearance in appearances {
            for (stage, base) in stages {
                let stateName = appearance.map { "\(base) \($0)" } ?? base
                stateBlocks.append("""
                      <LKState name="\(stateName)">
                \(formatStateElements(for: stage, appearance: appearance))
                      </LKState>
                """)
                transitionBlocks.append("""
                      <LKStateTransition fromState="*" toState="\(stateName)">
                \(transEls)
                      </LKStateTransition>
                      <LKStateTransition fromState="\(stateName)" toState="*">
                \(transEls)
                      </LKStateTransition>
                """)
            }
        }

        return """
            <modules/>
            <states>
        \(stateBlocks.joined(separator: "\n"))
            </states>
            <stateTransitions>
        \(transitionBlocks.joined(separator: "\n"))
            </stateTransitions>
        """
    }

    private static func wrapRootCAML(
        opaqueBlackBackground: Bool,
        sublayersXML: String,
        overrides: [StateOverride],
        duration: Double,
        bounce: Double,
        appearanceAware: Bool = false
    ) -> String {
        let bgAttr = opaqueBlackBackground ? " backgroundColor=\"0 0 0\"" : ""
        let innerSublayers = sublayersXML.isEmpty ? "" : "\n      <sublayers>\n\(sublayersXML)\n      </sublayers>"
        let statesXML = statesAndTransitionsXML(
            overrides: overrides,
            duration: duration,
            bounce: bounce,
            appearanceAware: appearanceAware,
            hasAppearanceSplitContainers: appearanceAware && !sublayersXML.isEmpty
        )

        return """
        <?xml version="1.0" encoding="UTF-8"?>
        <!-- Generated by Samae (Zero-Threshold CAML Wallpaper Studio) -->
        <caml xmlns="http://www.apple.com/CoreAnimation/1.0">
          <CALayer id="__capRootLayer__" name="CAPlayground Root Layer" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" geometryFlipped="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
            <sublayers>
              <CALayer id="samae_root" name="Root Layer" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" geometryFlipped="0" opacity="1"\(bgAttr) allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(innerSublayers)
              </CALayer>
            </sublayers>
        \(statesXML)
          </CALayer>
        </caml>
        """
    }

    nonisolated private static func parallaxGroupXML(
        axis: String,
        keyPath: String,
        layerName: String,
        minVal: Double,
        maxVal: Double,
        title: String,
        view: String,
        isInteger: Bool = true
    ) -> String {
        let typeAttr = isInteger ? "integer" : "real"
        let minStr = isInteger ? String(Int(minVal.rounded())) : String(format: "%.4f", minVal)
        let maxStr = isInteger ? String(Int(maxVal.rounded())) : String(format: "%.4f", maxVal)
        return """
                <NSDictionary>
                  <axis type="string" value="\(axis)"/>
                  <image type="string" value="null"/>
                  <keyPath type="string" value="\(keyPath)"/>
                  <layerName type="string" value="\(layerName)"/>
                  <mapMaxTo type="\(typeAttr)" value="\(maxStr)"/>
                  <mapMinTo type="\(typeAttr)" value="\(minStr)"/>
                  <title type="string" value="\(title)"/>
                  <view type="string" value="\(view)"/>
                </NSDictionary>
        """
    }

    nonisolated static let perspectiveSublayerTransformAttr = "sublayerTransform=\"matrix(1 0 0 0 0 1 0 0 0 0 1 -0.0010 0 0 0 1)\""

    nonisolated private static func balancedParallaxEntries(
        for canvas: CanvasMetrics,
        gyroIntensity: Double
    ) -> (bg: [String], fg: [String], overscanScale: Double) {
        let clampedGyro = max(0.20, min(gyroIntensity, 1.0))
        let bgShiftX = (10.0 * clampedGyro * canvas.scaleX).rounded()
        let bgShiftY = (13.0 * clampedGyro * canvas.scaleY).rounded()
        let fgShiftX = (8.0 * clampedGyro * canvas.scaleX).rounded()
        let fgShiftY = (10.0 * clampedGyro * canvas.scaleY).rounded()
        let fxShiftX = (22.0 * clampedGyro * canvas.scaleX).rounded()
        let fxShiftY = (28.0 * clampedGyro * canvas.scaleY).rounded()

        let bgRotY = 0.022 * clampedGyro
        let bgRotX = 0.018 * clampedGyro
        let fgRotY = 0.038 * clampedGyro
        let fgRotX = 0.030 * clampedGyro

        let bg = [
            parallaxGroupXML(axis: "x", keyPath: "transform.translation.x", layerName: canvas.bgParallaxName, minVal: -bgShiftX, maxVal: bgShiftX, title: "\(canvas.namePrefix)Samae BG X", view: "Background"),
            parallaxGroupXML(axis: "y", keyPath: "transform.translation.y", layerName: canvas.bgParallaxName, minVal: -bgShiftY, maxVal: bgShiftY, title: "\(canvas.namePrefix)Samae BG Y", view: "Background"),
            parallaxGroupXML(axis: "x", keyPath: "transform.rotation.y", layerName: canvas.bgParallaxName, minVal: -bgRotY, maxVal: bgRotY, title: "\(canvas.namePrefix)Samae BG RotY", view: "Background", isInteger: false),
            parallaxGroupXML(axis: "y", keyPath: "transform.rotation.x", layerName: canvas.bgParallaxName, minVal: bgRotX, maxVal: -bgRotX, title: "\(canvas.namePrefix)Samae BG RotX", view: "Background", isInteger: false)
        ]
        let fg = [
            parallaxGroupXML(axis: "x", keyPath: "transform.translation.x", layerName: canvas.fgParallaxName, minVal: fgShiftX, maxVal: -fgShiftX, title: "\(canvas.namePrefix)Samae FG X", view: "Floating"),
            parallaxGroupXML(axis: "y", keyPath: "transform.translation.y", layerName: canvas.fgParallaxName, minVal: fgShiftY, maxVal: -fgShiftY, title: "\(canvas.namePrefix)Samae FG Y", view: "Floating"),
            parallaxGroupXML(axis: "x", keyPath: "transform.rotation.y", layerName: canvas.fgParallaxName, minVal: -fgRotY, maxVal: fgRotY, title: "\(canvas.namePrefix)Samae FG RotY", view: "Floating", isInteger: false),
            parallaxGroupXML(axis: "y", keyPath: "transform.rotation.x", layerName: canvas.fgParallaxName, minVal: fgRotX, maxVal: -fgRotX, title: "\(canvas.namePrefix)Samae FG RotX", view: "Floating", isInteger: false),
            parallaxGroupXML(axis: "x", keyPath: "transform.translation.x", layerName: canvas.fxParallaxName, minVal: fxShiftX, maxVal: -fxShiftX, title: "\(canvas.namePrefix)Samae FX X", view: "Floating"),
            parallaxGroupXML(axis: "y", keyPath: "transform.translation.y", layerName: canvas.fxParallaxName, minVal: fxShiftY, maxVal: -fxShiftY, title: "\(canvas.namePrefix)Samae FX Y", view: "Floating")
        ]
        return (bg, fg, 1.0 + 0.095 * clampedGyro)
    }

    nonisolated static func healedParallaxGroupsXML(
        for canvas: CanvasMetrics,
        gyroIntensity: Double = 0.6842
    ) -> (bgEntriesXML: String, fgEntriesXML: String, combinedEntriesXML: String) {
        let px = balancedParallaxEntries(for: canvas, gyroIntensity: gyroIntensity)
        let bgXML = px.bg.joined(separator: "\n")
        let fgXML = px.fg.joined(separator: "\n")
        return (bgXML, fgXML, (px.bg + px.fg).joined(separator: "\n"))
    }

    private static func singlePropertyGroupXML(
        keyPath: String,
        layerName: String,
        sleepVal: Double,
        lockVal: Double,
        homeVal: Double,
        view: String
    ) -> String {
        let homeStr = String(format: "%.4f", homeVal)
        let lockStr = String(format: "%.4f", lockVal)
        let sleepStr = String(format: "%.4f", sleepVal)
        return """
                <NSDictionary>
                  <image type="null"/>
                  <keyPath type="string" value="\(keyPath)"/>
                  <layerName type="string" value="\(layerName)"/>
                  <v_home type="real" value="\(homeStr)"/>
                  <v_lock type="real" value="\(lockStr)"/>
                  <v_sleep type="real" value="\(sleepStr)"/>
                  <view type="string" value="\(view)"/>
                </NSDictionary>
        """
    }

    private static func propertyGroupEntriesXML(for ov: StateOverride, view: String) -> [String] {
        if ov.keyPath == "transform.scale.xy" {
            let s = max(0.0, ov.sleepVal)
            let l = max(0.0, ov.lockedVal)
            let h = max(0.0, ov.unlockVal)
            return [
                singlePropertyGroupXML(keyPath: "transform.scale.x", layerName: ov.layerName, sleepVal: s, lockVal: l, homeVal: h, view: view),
                singlePropertyGroupXML(keyPath: "transform.scale.y", layerName: ov.layerName, sleepVal: s, lockVal: l, homeVal: h, view: view)
            ]
        }
        return [
            singlePropertyGroupXML(keyPath: ov.keyPath, layerName: ov.layerName, sleepVal: ov.sleepVal, lockVal: ov.lockedVal, homeVal: ov.unlockVal, view: view)
        ]
    }

    private static func wrapParameterizedRootCAML(
        bgSublayersXML: String,
        fgSublayersXML: String,
        fxSublayersXML: String,
        fgOverscanScale: Double,
        bgOverrides: [StateOverride],
        floatingOverrides: [StateOverride],
        duration: Double,
        bounce: Double,
        gyroIntensity: Double
    ) -> String {
        let px = balancedParallaxEntries(for: .standardPhone, gyroIntensity: gyroIntensity)
        let bgOverscan = String(format: "%.4f", px.overscanScale)
        let fgOverscanStr = String(format: "%.4f", max(1.0, fgOverscanScale))
        let bgInner = bgSublayersXML.isEmpty ? "" : "\n                <sublayers>\n\(bgSublayersXML)\n                </sublayers>"
        let fgInner = fgSublayersXML.isEmpty ? "" : "\n                <sublayers>\n\(fgSublayersXML)\n                </sublayers>"
        let fxInner = fxSublayersXML.isEmpty ? "" : "\n              <sublayers>\n\(fxSublayersXML)\n              </sublayers>"

        let parallaxXML = (px.bg + px.fg).joined(separator: "\n")

        let propertyEntries = bgOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Background") }
            + floatingOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Floating") }
        let propertyGroupsXML: String
        if propertyEntries.isEmpty {
            propertyGroupsXML = "      <wallpaperPropertyGroups type=\"NSArray\"/>"
        } else {
            propertyGroupsXML = """
                  <wallpaperPropertyGroups type="NSArray">
            \(propertyEntries.joined(separator: "\n"))
                  </wallpaperPropertyGroups>
            """
        }

        let statesXML = statesAndTransitionsXML(overrides: bgOverrides + floatingOverrides, duration: duration, bounce: bounce)

        return """
        <?xml version="1.0" encoding="UTF-8"?>
        <!-- Generated by Samae (ParameterizedCA 3D Gyroscope Engine) -->
        <caml xmlns="http://www.apple.com/CoreAnimation/1.0">
          <CALayer id="__capRootLayer__" name="Root Layer" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" geometryFlipped="0" opacity="1" backgroundColor="0 0 0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
            <style>
              <wallpaperBackgroundAssetNames type="NSArray"/>
              <wallpaperFloatingAssetNames type="NSArray"/>
              <wallpaperParallaxGroups type="NSArray">
        \(parallaxXML)
              </wallpaperParallaxGroups>
        \(propertyGroupsXML)
            </style>
            <sublayers>
              <CALayer id="background" name="BACKGROUND" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" geometryFlipped="0" masksToBounds="1" opacity="1" backgroundColor="0 0 0" \(perspectiveSublayerTransformAttr) allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                <sublayers>
                  <CALayer id="samae_bg_parallax" name="Samae_BG_Parallax" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <sublayers>
                      <CALayer id="samae_bg_overscan" name="Samae_BG_Overscan" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" transform="scale(\(bgOverscan), \(bgOverscan), 1)" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(bgInner)
                      </CALayer>
                    </sublayers>
                  </CALayer>
                </sublayers>
              </CALayer>
              <CALayer id="floating" name="FLOATING" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="10" geometryFlipped="0" masksToBounds="1" opacity="1" \(perspectiveSublayerTransformAttr) allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                <sublayers>
                  <CALayer id="samae_fg_parallax" name="Samae_FG_Parallax" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <sublayers>
                      <CALayer id="samae_fg_overscan" name="Samae_FG_Overscan" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" transform="scale(\(fgOverscanStr), \(fgOverscanStr), 1)" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(fgInner)
                      </CALayer>
                    </sublayers>
                  </CALayer>
                  <CALayer id="samae_fx_parallax" name="Samae_FX_Parallax" bounds="0 0 \(canvasW) \(canvasH)" position="\(centerX) \(centerY)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(fxInner)
                  </CALayer>
                </sublayers>
              </CALayer>
            </sublayers>
        \(statesXML)
          </CALayer>
        </caml>
        """
    }

    private static func dualParallaxEntries(for canvas: CanvasMetrics, gyroIntensity: Double) -> (bg: [String], fg: [String], bgOverscan: String) {
        let px = balancedParallaxEntries(for: canvas, gyroIntensity: gyroIntensity)
        return (px.bg, px.fg, String(format: "%.4f", px.overscanScale))
    }

    private static func displayVariantDictionaryXML(
        screenName: String,
        backgroundLayerName: String,
        floatingLayerName: String,
        canvas: CanvasMetrics,
        bgParallaxEntries: [String],
        fgParallaxEntries: [String],
        bgPropertyEntries: [String],
        fgPropertyEntries: [String]
    ) -> String {
        let bgPropBlock = bgPropertyEntries.isEmpty
            ? "          <backgroundPropertyGroups type=\"NSArray\"/>"
            : "          <backgroundPropertyGroups type=\"NSArray\">\n\(bgPropertyEntries.joined(separator: "\n"))\n          </backgroundPropertyGroups>"
        let fgPropBlock = fgPropertyEntries.isEmpty
            ? "          <floatingPropertyGroups type=\"NSArray\"/>"
            : "          <floatingPropertyGroups type=\"NSArray\">\n\(fgPropertyEntries.joined(separator: "\n"))\n          </floatingPropertyGroups>"
        return """
                <NSDictionary>
                  <screenName type="string" value="\(screenName)"/>
                  <backgroundLayerName type="string" value="\(backgroundLayerName)"/>
                  <floatingLayerName type="string" value="\(floatingLayerName)"/>
                  <idealWidth type="integer" value="\(canvas.width)"/>
                  <idealHeight type="integer" value="\(canvas.height)"/>
                  <retinaMultiplier type="integer" value="1"/>
                  <backgroundParallaxGroups type="NSArray">
        \(bgParallaxEntries.joined(separator: "\n"))
                  </backgroundParallaxGroups>
                  <floatingParallaxGroups type="NSArray">
        \(fgParallaxEntries.joined(separator: "\n"))
                  </floatingParallaxGroups>
        \(bgPropBlock)
        \(fgPropBlock)
                </NSDictionary>
        """
    }

    private static func wrapDuoDualRootCAML(
        outer: CanvasMetrics,
        inner: CanvasMetrics,
        outerBgSublayersXML: String,
        outerFgSublayersXML: String,
        outerFxSublayersXML: String,
        innerBgSublayersXML: String,
        innerFgSublayersXML: String,
        innerFxSublayersXML: String,
        outerFgOverscanScale: Double,
        innerFgOverscanScale: Double,
        outerBgOverrides: [StateOverride],
        outerFloatingOverrides: [StateOverride],
        innerBgOverrides: [StateOverride],
        innerFloatingOverrides: [StateOverride],
        duration: Double,
        bounce: Double,
        gyroIntensity: Double
    ) -> String {
        let outerPx = dualParallaxEntries(for: outer, gyroIntensity: gyroIntensity)
        let innerPx = dualParallaxEntries(for: inner, gyroIntensity: gyroIntensity)

        let outerBgProps = outerBgOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Background") }
        let outerFgProps = outerFloatingOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Floating") }
        let innerBgProps = innerBgOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Background") }
        let innerFgProps = innerFloatingOverrides.flatMap { propertyGroupEntriesXML(for: $0, view: "Floating") }

        let allOuterProps = outerBgProps + outerFgProps
        let topPropertyGroupsXML: String = allOuterProps.isEmpty
            ? "      <wallpaperPropertyGroups type=\"NSArray\"/>"
            : "      <wallpaperPropertyGroups type=\"NSArray\">\n\(allOuterProps.joined(separator: "\n"))\n      </wallpaperPropertyGroups>"

        let wallpapersXML = [
            displayVariantDictionaryXML(
                screenName: "Outer",
                backgroundLayerName: "BACKGROUND",
                floatingLayerName: "FLOATING",
                canvas: outer,
                bgParallaxEntries: outerPx.bg,
                fgParallaxEntries: outerPx.fg,
                bgPropertyEntries: outerBgProps,
                fgPropertyEntries: outerFgProps
            ),
            displayVariantDictionaryXML(
                screenName: "Inner",
                backgroundLayerName: "BACKGROUND_INNER",
                floatingLayerName: "FLOATING_INNER",
                canvas: inner,
                bgParallaxEntries: innerPx.bg,
                fgParallaxEntries: innerPx.fg,
                bgPropertyEntries: innerBgProps,
                fgPropertyEntries: innerFgProps
            )
        ].joined(separator: "\n")

        func planePairXML(
            canvas: CanvasMetrics,
            rootPositionString: String,
            bgID: String,
            bgName: String,
            fgID: String,
            fgName: String,
            bgZ: Int,
            fgZ: Int,
            bgOverscan: String,
            fgOverscan: Double,
            bgSublayers: String,
            fgSublayers: String,
            fxSublayers: String
        ) -> String {
            let fgScaleStr = String(format: "%.4f", max(1.0, fgOverscan))
            let bIn = bgSublayers.isEmpty ? "" : "\n                <sublayers>\n\(bgSublayers)\n                </sublayers>"
            let fIn = fgSublayers.isEmpty ? "" : "\n                <sublayers>\n\(fgSublayers)\n                </sublayers>"
            let xIn = fxSublayers.isEmpty ? "" : "\n              <sublayers>\n\(fxSublayers)\n              </sublayers>"
            let w = canvas.width
            let h = canvas.height
            let cPos = canvas.centerPosString
            return """
              <CALayer id="\(bgID)" name="\(bgName)" bounds="0 0 \(w) \(h)" position="\(rootPositionString)" zPosition="\(bgZ)" geometryFlipped="0" masksToBounds="1" opacity="1" backgroundColor="0 0 0" \(perspectiveSublayerTransformAttr) allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                <sublayers>
                  <CALayer id="\(canvas.idPrefix)samae_bg_parallax" name="\(canvas.bgParallaxName)" bounds="0 0 \(w) \(h)" position="\(cPos)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <sublayers>
                      <CALayer id="\(canvas.idPrefix)samae_bg_overscan" name="\(canvas.bgOverscanName)" bounds="0 0 \(w) \(h)" position="\(cPos)" zPosition="0" opacity="1" transform="scale(\(bgOverscan), \(bgOverscan), 1)" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(bIn)
                      </CALayer>
                    </sublayers>
                  </CALayer>
                </sublayers>
              </CALayer>
              <CALayer id="\(fgID)" name="\(fgName)" bounds="0 0 \(w) \(h)" position="\(rootPositionString)" zPosition="\(fgZ)" geometryFlipped="0" masksToBounds="1" opacity="1" \(perspectiveSublayerTransformAttr) allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                <sublayers>
                  <CALayer id="\(canvas.idPrefix)samae_fg_parallax" name="\(canvas.fgParallaxName)" bounds="0 0 \(w) \(h)" position="\(cPos)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
                    <sublayers>
                      <CALayer id="\(canvas.idPrefix)samae_fg_overscan" name="\(canvas.fgOverscanName)" bounds="0 0 \(w) \(h)" position="\(cPos)" zPosition="0" opacity="1" transform="scale(\(fgScaleStr), \(fgScaleStr), 1)" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(fIn)
                      </CALayer>
                    </sublayers>
                  </CALayer>
                  <CALayer id="\(canvas.idPrefix)samae_fx_parallax" name="\(canvas.fxParallaxName)" bounds="0 0 \(w) \(h)" position="\(cPos)" zPosition="0" opacity="1" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">\(xIn)
                  </CALayer>
                </sublayers>
              </CALayer>
            """
        }

        let innerPlanes = planePairXML(
            canvas: inner,
            rootPositionString: outer.centerPosString,
            bgID: "background_inner",
            bgName: "BACKGROUND_INNER",
            fgID: "floating_inner",
            fgName: "FLOATING_INNER",
            bgZ: -10,
            fgZ: -9,
            bgOverscan: innerPx.bgOverscan,
            fgOverscan: innerFgOverscanScale,
            bgSublayers: innerBgSublayersXML,
            fgSublayers: innerFgSublayersXML,
            fxSublayers: innerFxSublayersXML
        )
        let outerPlanes = planePairXML(
            canvas: outer,
            rootPositionString: outer.centerPosString,
            bgID: "background",
            bgName: "BACKGROUND",
            fgID: "floating",
            fgName: "FLOATING",
            bgZ: 0,
            fgZ: 10,
            bgOverscan: outerPx.bgOverscan,
            fgOverscan: outerFgOverscanScale,
            bgSublayers: outerBgSublayersXML,
            fgSublayers: outerFgSublayersXML,
            fxSublayers: outerFxSublayersXML
        )

        let statesXML = statesAndTransitionsXML(
            overrides: outerBgOverrides + outerFloatingOverrides + innerBgOverrides + innerFloatingOverrides,
            duration: duration,
            bounce: bounce
        )

        return """
        <?xml version="1.0" encoding="UTF-8"?>
        <!-- Generated by Samae (iPhone Duo Dual-Canvas ParameterizedCA Engine) -->
        <caml xmlns="http://www.apple.com/CoreAnimation/1.0">
          <CALayer id="__capRootLayer__" name="Root Layer" bounds="0 0 \(outer.width) \(outer.height)" position="\(outer.centerPosString)" zPosition="0" geometryFlipped="0" opacity="1" backgroundColor="0 0 0" allowsEdgeAntialiasing="1" allowsGroupOpacity="1" contentsFormat="RGBA8" cornerCurve="circular">
            <style>
              <wallpaperBackgroundAssetNames type="NSArray"/>
              <wallpaperFloatingAssetNames type="NSArray"/>
              <wallpaperParallaxGroups type="NSArray">
        \((outerPx.bg + outerPx.fg).joined(separator: "\n"))
              </wallpaperParallaxGroups>
        \(topPropertyGroupsXML)
              <wallpapers type="NSArray">
        \(wallpapersXML)
              </wallpapers>
            </style>
            <sublayers>
        \(innerPlanes)
        \(outerPlanes)
            </sublayers>
        \(statesXML)
          </CALayer>
        </caml>
        """
    }

    private static func standardIndexXML(
        documentWidth: Int = canvasW,
        documentHeight: Int = canvasH
    ) -> String {
        """
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
        <plist version="1.0">
        <dict>
        \t<key>assetManifest</key>
        \t<string>assetManifest.caml</string>
        \t<key>documentHeight</key>
        \t<real>\(documentHeight)</real>
        \t<key>documentResizesToView</key>
        \t<false/>
        \t<key>documentWidth</key>
        \t<real>\(documentWidth)</real>
        \t<key>geometryFlipped</key>
        \t<false/>
        \t<key>loopEnd</key>
        \t<real>+infinity</real>
        \t<key>loopStart</key>
        \t<real>0.0</real>
        \t<key>loopingEnabled</key>
        \t<true/>
        \t<key>rootDocument</key>
        \t<string>main.caml</string>
        \t<key>scalesToFitInPlayer</key>
        \t<true/>
        </dict>
        </plist>
        """
    }

    private static func standardAssetManifestXML() -> String {
        """
        <?xml version="1.0" encoding="UTF-8"?>

        <caml xmlns="http://www.apple.com/CoreAnimation/1.0">
          <MicaAssetManifest>
            <modules type="NSArray"/>
          </MicaAssetManifest>
        </caml>
        """
    }

    // MARK: - Occlusion Background Inpainting

    private struct InpaintRGBAW {
        var r: Float = 0
        var g: Float = 0
        var b: Float = 0
        var w: Float = 0
    }

    private struct InpaintMipLevel {
        let w: Int
        let h: Int
        var data: [InpaintRGBAW]
    }

    private static func inpaintedImageIfNeeded(
        _ image: UIImage,
        cutout: UIImage?,
        canvas: CanvasMetrics
    ) -> UIImage {
        guard let cutout else { return image }
        let filledBG = image.aspectFilled(to: canvas.pixelSize)
        let filledCut = cutout.aspectFilled(to: canvas.pixelSize)
        guard let bgCG = filledBG.cgImage,
              let cutCG = filledCut.cgImage else {
            return filledBG
        }
        return UIImage(cgImage: inpaintOccludedBackground(bg: bgCG, cutout: cutCG), scale: 1.0, orientation: .up)
    }

    /// Runs exterior-inward inpainting across `(bg, cutout)` pairs stored in a ParameterizedCA `assets` folder.
    nonisolated static func inpaintOccludedAssetsInPlace(in assetsDir: URL) {
        let pairs: [(bg: String, cutout: String)] = [
            ("locked.jpg", "cutout_lock.png"),
            ("unlock.jpg", "cutout_unlock.png"),
            ("outer_locked.jpg", "outer_cutout_lock.png"),
            ("outer_unlock.jpg", "outer_cutout_unlock.png"),
            ("inner_locked.jpg", "inner_cutout_lock.png"),
            ("inner_unlock.jpg", "inner_cutout_unlock.png")
        ]
        let fm = FileManager.default
        for pair in pairs {
            let bgURL = assetsDir.appendingPathComponent(pair.bg)
            let cutURL = assetsDir.appendingPathComponent(pair.cutout)
            guard fm.fileExists(atPath: bgURL.path),
                  fm.fileExists(atPath: cutURL.path) else { continue }
            autoreleasepool {
                guard let bgImg = UIImage(contentsOfFile: bgURL.path),
                      let cutImg = UIImage(contentsOfFile: cutURL.path),
                      let bgCG = bgImg.cgImage,
                      let cutCG = cutImg.cgImage else { return }
                let resultCG = inpaintOccludedBackground(bg: bgCG, cutout: cutCG)
                if let jpegData = UIImage(cgImage: resultCG, scale: 1.0, orientation: .up).jpegData(compressionQuality: 0.88) {
                    try? jpegData.write(to: bgURL, options: .atomic)
                }
            }
        }
    }

    /// Fills the background region occluded by `cutout` using a Pull-Push pyramid + smoothed scanline continuation,
    /// leaving 100% of background pixels outside the tight cutout silhouette untouched.
    nonisolated static func inpaintOccludedBackground(bg: CGImage, cutout: CGImage) -> CGImage {
        let fullW = bg.width
        let fullH = bg.height
        guard fullW >= 64, fullH >= 64 else { return bg }

        let workScale = min(1.0, 585.0 / Double(fullW))
        let w0 = max(64, Int((Double(fullW) * workScale).rounded()))
        let h0 = max(64, Int((Double(fullH) * workScale).rounded()))
        let cs = CGColorSpaceCreateDeviceRGB()

        var bgBytes = [UInt8](repeating: 0, count: fullW * fullH * 4)
        guard let fullCtx = CGContext(
            data: &bgBytes,
            width: fullW,
            height: fullH,
            bitsPerComponent: 8,
            bytesPerRow: fullW * 4,
            space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return bg }
        fullCtx.draw(bg, in: CGRect(x: 0, y: 0, width: fullW, height: fullH))

        var workBG = [UInt8](repeating: 0, count: w0 * h0 * 4)
        guard let workBgCtx = CGContext(
            data: &workBG,
            width: w0,
            height: h0,
            bitsPerComponent: 8,
            bytesPerRow: w0 * 4,
            space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return bg }
        workBgCtx.interpolationQuality = .high
        workBgCtx.draw(bg, in: CGRect(x: 0, y: 0, width: w0, height: h0))

        var workCut = [UInt8](repeating: 0, count: w0 * h0 * 4)
        guard let workCutCtx = CGContext(
            data: &workCut,
            width: w0,
            height: h0,
            bitsPerComponent: 8,
            bytesPerRow: w0 * 4,
            space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return bg }
        workCutCtx.interpolationQuality = .high
        workCutCtx.draw(cutout, in: CGRect(x: 0, y: 0, width: w0, height: h0))

        let count0 = w0 * h0
        var rawAlpha = [Float](repeating: 0, count: count0)
        var opaqueCount = 0
        for i in 0..<count0 {
            let a = Float(workCut[i * 4 + 3]) / 255.0
            rawAlpha[i] = a
            if a > 0.15 { opaqueCount += 1 }
        }
        let coverage = Double(opaqueCount) / Double(count0)
        if coverage < 0.005 || coverage > 0.85 {
            return bg
        }

        func dilateMask(_ src: [Float], radius r: Int) -> [Float] {
            var tmp = [Float](repeating: 0, count: count0)
            var dst = [Float](repeating: 0, count: count0)
            for y in 0..<h0 {
                let row = y * w0
                for x in 0..<w0 {
                    var m: Float = 0
                    let x0 = max(0, x - r), x1 = min(w0 - 1, x + r)
                    for xx in x0...x1 { m = max(m, src[row + xx]) }
                    tmp[row + x] = m
                }
            }
            for y in 0..<h0 {
                let row = y * w0
                let y0 = max(0, y - r), y1 = min(h0 - 1, y + r)
                for x in 0..<w0 {
                    var m: Float = 0
                    for yy in y0...y1 { m = max(m, tmp[yy * w0 + x]) }
                    dst[row + x] = m
                }
            }
            return dst
        }

        var binCut = [Float](repeating: 0, count: count0)
        var tightCut = [Float](repeating: 0, count: count0)
        for i in 0..<count0 {
            let a = rawAlpha[i]
            binCut[i] = a > 0.02 ? 1.0 : 0.0
            tightCut[i] = a > 0.008 ? min(1.0, a * 2.0) : 0.0
        }
        let sampleExclude = dilateMask(binCut, radius: 4)
        let replaceCore = dilateMask(tightCut, radius: 2)

        var base = [InpaintRGBAW](repeating: InpaintRGBAW(), count: count0)
        for i in 0..<count0 where sampleExclude[i] < 0.5 {
            let idx = i * 4
            base[i] = InpaintRGBAW(
                r: Float(workBG[idx]) / 255.0,
                g: Float(workBG[idx + 1]) / 255.0,
                b: Float(workBG[idx + 2]) / 255.0,
                w: 1.0
            )
        }

        var levels = [InpaintMipLevel(w: w0, h: h0, data: base)]
        while true {
            let prev = levels[levels.count - 1]
            if prev.w <= 4 && prev.h <= 4 { break }
            let nw = max(1, (prev.w + 1) / 2)
            let nh = max(1, (prev.h + 1) / 2)
            var nextData = [InpaintRGBAW](repeating: InpaintRGBAW(), count: nw * nh)
            for y in 0..<nh {
                let py0 = min(prev.h - 1, y * 2)
                let py1 = min(prev.h - 1, y * 2 + 1)
                for x in 0..<nw {
                    let px0 = min(prev.w - 1, x * 2)
                    let px1 = min(prev.w - 1, x * 2 + 1)
                    var sr: Float = 0, sg: Float = 0, sb: Float = 0, sw: Float = 0
                    for s in [
                        prev.data[py0 * prev.w + px0],
                        prev.data[py0 * prev.w + px1],
                        prev.data[py1 * prev.w + px0],
                        prev.data[py1 * prev.w + px1]
                    ] where s.w > 0 {
                        sr += s.r * s.w
                        sg += s.g * s.w
                        sb += s.b * s.w
                        sw += s.w
                    }
                    if sw > 0 {
                        nextData[y * nw + x] = InpaintRGBAW(r: sr / sw, g: sg / sw, b: sb / sw, w: sw * 0.25)
                    }
                }
            }
            levels.append(InpaintMipLevel(w: nw, h: nh, data: nextData))
        }

        func sampleBilinear(_ lvl: InpaintMipLevel, fx: Float, fy: Float) -> InpaintRGBAW {
            let x0 = max(0, min(lvl.w - 1, Int(floor(fx))))
            let y0 = max(0, min(lvl.h - 1, Int(floor(fy))))
            let x1 = max(0, min(lvl.w - 1, x0 + 1))
            let y1 = max(0, min(lvl.h - 1, y0 + 1))
            let tx = max(0, min(1, fx - Float(x0)))
            let ty = max(0, min(1, fy - Float(y0)))

            let p00 = lvl.data[y0 * lvl.w + x0]
            let p10 = lvl.data[y0 * lvl.w + x1]
            let p01 = lvl.data[y1 * lvl.w + x0]
            let p11 = lvl.data[y1 * lvl.w + x1]

            let w00 = (1 - tx) * (1 - ty)
            let w10 = tx * (1 - ty)
            let w01 = (1 - tx) * ty
            let w11 = tx * ty

            return InpaintRGBAW(
                r: p00.r * w00 + p10.r * w10 + p01.r * w01 + p11.r * w11,
                g: p00.g * w00 + p10.g * w10 + p01.g * w01 + p11.g * w11,
                b: p00.b * w00 + p10.b * w10 + p01.b * w01 + p11.b * w11,
                w: 1.0
            )
        }

        for idx in stride(from: levels.count - 2, through: 0, by: -1) {
            let coarse = levels[idx + 1]
            var fine = levels[idx]
            for y in 0..<fine.h {
                let cy = (Float(y) + 0.5) * Float(coarse.h) / Float(fine.h) - 0.5
                for x in 0..<fine.w {
                    let p = fine.data[y * fine.w + x]
                    if p.w < 0.999 {
                        let cx = (Float(x) + 0.5) * Float(coarse.w) / Float(fine.w) - 0.5
                        let up = sampleBilinear(coarse, fx: cx, fy: cy)
                        let blend = max(0, min(1, p.w))
                        fine.data[y * fine.w + x] = InpaintRGBAW(
                            r: p.r * blend + up.r * (1.0 - blend),
                            g: p.g * blend + up.g * (1.0 - blend),
                            b: p.b * blend + up.b * (1.0 - blend),
                            w: 1.0
                        )
                    }
                }
            }
            levels[idx] = fine
        }

        var filled = levels[0].data
        func sampleWindowY(x: Int, y: Int) -> InpaintRGBAW {
            var sr: Float = 0, sg: Float = 0, sb: Float = 0, sw: Float = 0
            for dy in -5...5 {
                let yy = max(0, min(h0 - 1, y + dy))
                let i = yy * w0 + x
                if sampleExclude[i] < 0.5 {
                    let p = base[i]
                    sr += p.r; sg += p.g; sb += p.b; sw += 1
                }
            }
            return sw > 0 ? InpaintRGBAW(r: sr / sw, g: sg / sw, b: sb / sw, w: 1) : base[y * w0 + x]
        }

        for y in 0..<h0 {
            let row = y * w0
            var x = 0
            while x < w0 {
                if sampleExclude[row + x] < 0.5 {
                    x += 1
                    continue
                }
                let startX = x
                while x < w0 && sampleExclude[row + x] >= 0.5 { x += 1 }
                let endX = x - 1
                let hasL = startX > 0
                let hasR = endX < w0 - 1
                let leftC = hasL ? sampleWindowY(x: startX - 1, y: y) : InpaintRGBAW()
                let rightC = hasR ? sampleWindowY(x: endX + 1, y: y) : InpaintRGBAW()
                let span = max(1, endX - startX + 1)
                for xx in startX...endX {
                    let i = row + xx
                    let prior = filled[i]
                    let dL = Float(xx - startX + 1)
                    let dR = Float(endX - xx + 1)
                    let hColor: InpaintRGBAW
                    let edgeProximity: Float
                    if hasL && hasR {
                        let t = dL / Float(span + 1)
                        hColor = InpaintRGBAW(
                            r: leftC.r * (1 - t) + rightC.r * t,
                            g: leftC.g * (1 - t) + rightC.g * t,
                            b: leftC.b * (1 - t) + rightC.b * t,
                            w: 1
                        )
                        edgeProximity = exp(-min(dL, dR) / 28.0)
                    } else if hasL {
                        hColor = leftC
                        edgeProximity = exp(-dL / 28.0)
                    } else if hasR {
                        hColor = rightC
                        edgeProximity = exp(-dR / 28.0)
                    } else {
                        continue
                    }
                    let alphaH = 0.25 + 0.70 * edgeProximity
                    filled[i] = InpaintRGBAW(
                        r: hColor.r * alphaH + prior.r * (1 - alphaH),
                        g: hColor.g * alphaH + prior.g * (1 - alphaH),
                        b: hColor.b * alphaH + prior.b * (1 - alphaH),
                        w: 1
                    )
                }
            }
        }

        var nextFilled = filled
        for _ in 0..<14 {
            for y in 1..<(h0 - 1) {
                let row = y * w0
                for x in 1..<(w0 - 1) {
                    let i = row + x
                    if sampleExclude[i] >= 0.5 {
                        let up = filled[i - w0], dn = filled[i + w0], lf = filled[i - 1], rt = filled[i + 1]
                        nextFilled[i] = InpaintRGBAW(
                            r: (lf.r + rt.r + up.r + dn.r) * 0.25,
                            g: (lf.g + rt.g + up.g + dn.g) * 0.25,
                            b: (lf.b + rt.b + up.b + dn.b) * 0.25,
                            w: 1.0
                        )
                    }
                }
            }
            filled = nextFilled
        }

        for y in 0..<fullH {
            let fy = (Float(y) + 0.5) * Float(h0) / Float(fullH) - 0.5
            let y0 = max(0, min(h0 - 1, Int(floor(fy))))
            let y1 = max(0, min(h0 - 1, y0 + 1))
            let ty = max(0, min(1, fy - Float(y0)))
            for x in 0..<fullW {
                let fx = (Float(x) + 0.5) * Float(w0) / Float(fullW) - 0.5
                let x0 = max(0, min(w0 - 1, Int(floor(fx))))
                let x1 = max(0, min(w0 - 1, x0 + 1))
                let tx = max(0, min(1, fx - Float(x0)))

                let w00 = (1 - tx) * (1 - ty), w10 = tx * (1 - ty), w01 = (1 - tx) * ty, w11 = tx * ty
                let m = replaceCore[y0 * w0 + x0] * w00 + replaceCore[y0 * w0 + x1] * w10 + replaceCore[y1 * w0 + x0] * w01 + replaceCore[y1 * w0 + x1] * w11
                if m <= 0.002 { continue }

                let f00 = filled[y0 * w0 + x0], f10 = filled[y0 * w0 + x1], f01 = filled[y1 * w0 + x0], f11 = filled[y1 * w0 + x1]
                let fr = (f00.r * w00 + f10.r * w10 + f01.r * w01 + f11.r * w11) * 255.0
                let fg = (f00.g * w00 + f10.g * w10 + f01.g * w01 + f11.g * w11) * 255.0
                let fb = (f00.b * w00 + f10.b * w10 + f01.b * w01 + f11.b * w11) * 255.0

                let pIdx = (y * fullW + x) * 4
                let inv = 1.0 - m
                bgBytes[pIdx]     = UInt8(max(0, min(255, Int((Float(bgBytes[pIdx]) * inv + fr * m).rounded()))))
                bgBytes[pIdx + 1] = UInt8(max(0, min(255, Int((Float(bgBytes[pIdx + 1]) * inv + fg * m).rounded()))))
                bgBytes[pIdx + 2] = UInt8(max(0, min(255, Int((Float(bgBytes[pIdx + 2]) * inv + fb * m).rounded()))))
            }
        }

        return fullCtx.makeImage() ?? bg
    }
}
