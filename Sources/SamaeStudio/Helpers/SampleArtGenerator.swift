//
//  SampleArtGenerator.swift
//  Samae
//
//  Loads the 6 curated HD Lock <-> Unlock transformation preset packs from PresetGallery.bundle,
//  reconstructing full-resolution RGBA Clock-Depth cutouts from lightweight 8-bit masks in <3ms.
//

import UIKit
import CoreGraphics

struct BuiltInDemoPack: Identifiable {
    let id: String
    let categoryBadge: String
    let title: String
    let subtitle: String
    let recommendedPreset: MorphTransitionPreset
    let recommendedParticles: ParticlePreset

    var hasDepthCutout: Bool {
        SampleArtGenerator.hasMask(for: id)
    }

    var lockThumbnail: UIImage? {
        SampleArtGenerator.loadThumbnailImage(named: "\(id)_thumb_lock.jpg")
    }

    var unlockThumbnail: UIImage? {
        SampleArtGenerator.loadThumbnailImage(named: "\(id)_thumb_unlock.jpg")
    }

    func buildImages() -> (lock: UIImage, unlock: UIImage, lockCutout: UIImage?, unlockCutout: UIImage?) {
        SampleArtGenerator.loadFullPresetAssets(id: id)
    }
}

enum SampleArtGenerator {
    static var allDemos: [BuiltInDemoPack] {
        [
            // MARK: Award-Winning Nature Landscape Photography (6 Packs)
            BuiltInDemoPack(
                id: "dolomites",
                categoryBadge: L("Dolomites"),
                title: L("Dolomites · Alpenglow"),
                subtitle: L("Pre-dawn Dolomites mirror tarn ignites into blazing rose-gold alpine sunrise"),
                recommendedPreset: .crossfade,
                recommendedParticles: .sunbeamRays
            ),
            BuiltInDemoPack(
                id: "namib",
                categoryBadge: L("Namib Desert"),
                title: L("Namib · Golden Dune"),
                subtitle: L("Twilight S-curve desert dune splits between fiery amber sun and velvet shadow"),
                recommendedPreset: .curtainRise,
                recommendedParticles: .none
            ),
            BuiltInDemoPack(
                id: "iceland",
                categoryBadge: L("Iceland"),
                title: L("Iceland · Obsidian Tide"),
                subtitle: L("Moody Vestrahorn mist & black sand mirror glow under molten volcanic dawn"),
                recommendedPreset: .crossfade,
                recommendedParticles: .none
            ),
            BuiltInDemoPack(
                id: "yosemite",
                categoryBadge: L("Yosemite"),
                title: L("Yosemite · Horsetail Firefall"),
                subtitle: L("Shadowed El Capitan cliff ignites Horsetail Fall into a glowing molten firefall"),
                recommendedPreset: .flashAwaken,
                recommendedParticles: .embers
            ),
            BuiltInDemoPack(
                id: "fuji_sea",
                categoryBadge: L("Mt. Fuji"),
                title: L("Mt. Fuji · Dawn Cloud Sea"),
                subtitle: L("Pre-dawn snowy Fuji cone awakens into crimson Akafuji above a gilded cloud sea"),
                recommendedPreset: .curtainRise,
                recommendedParticles: .none
            ),
            BuiltInDemoPack(
                id: "aurora",
                categoryBadge: L("Aurora"),
                title: L("Alpine Starry Aurora"),
                subtitle: L("Silent Milky Way alpine mirror lake blooms with emerald & violet Aurora Borealis"),
                recommendedPreset: .crossfade,
                recommendedParticles: .meteorShower
            )
        ]
    }

    // MARK: - Bundle Asset Loader & Fast RGBA Mask Compositor

    private static let thumbnailCache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 48
        return cache
    }()

    private static var galleryBundleURL: URL? {
        Bundle.main.url(forResource: "PresetGallery", withExtension: "bundle")
    }

    static func hasMask(for id: String) -> Bool {
        guard let dir = galleryBundleURL else { return false }
        let fm = FileManager.default
        let lockMask = dir.appendingPathComponent("\(id)_mask_lock.png")
        let unlockMask = dir.appendingPathComponent("\(id)_mask_unlock.png")
        return fm.fileExists(atPath: lockMask.path) || fm.fileExists(atPath: unlockMask.path)
    }

    static func loadThumbnailImage(named filename: String) -> UIImage? {
        let key = filename as NSString
        if let cached = thumbnailCache.object(forKey: key) {
            return cached
        }
        guard let img = loadBundleImage(named: filename) else {
            return nil
        }
        thumbnailCache.setObject(img, forKey: key)
        return img
    }

    static func loadBundleImage(named filename: String) -> UIImage? {
        if let dir = galleryBundleURL {
            let fileURL = dir.appendingPathComponent(filename)
            if let data = try? Data(contentsOf: fileURL), let img = UIImage(data: data) {
                return img
            }
        }
        return nil
    }

    static func loadFullPresetAssets(id: String) -> (lock: UIImage, unlock: UIImage, lockCutout: UIImage?, unlockCutout: UIImage?) {
        let lockImg = loadBundleImage(named: "\(id)_lock.jpg") ?? fallbackGradientImage(dark: true)
        let unlockImg = loadBundleImage(named: "\(id)_unlock.jpg") ?? fallbackGradientImage(dark: false)

        let lockMask = loadBundleImage(named: "\(id)_mask_lock.png")
        let unlockMask = loadBundleImage(named: "\(id)_mask_unlock.png")

        let lockCut = lockMask.flatMap { compositeForeground(image: lockImg, grayscaleMask: $0) }
        let unlockCut = unlockMask.flatMap { compositeForeground(image: unlockImg, grayscaleMask: $0) }

        return (lockImg, unlockImg, lockCut, unlockCut)
    }

    /// Reconstructs an alpha-transparent RGBA foreground cutout from an RGB image + 8-bit grayscale mask
    /// (where white = opaque foreground in Floating.ca, black = transparent).
    private static func compositeForeground(image: UIImage, grayscaleMask: UIImage) -> UIImage? {
        guard let srcCG = image.cgImage, let maskCG = grayscaleMask.cgImage else { return nil }
        let w = srcCG.width
        let h = srcCG.height
        let cs = CGColorSpaceCreateDeviceRGB()
        guard let ctx = CGContext(
            data: nil,
            width: w,
            height: h,
            bitsPerComponent: 8,
            bytesPerRow: 0,
            space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return nil }

        let rect = CGRect(x: 0, y: 0, width: w, height: h)
        ctx.interpolationQuality = .high
        ctx.clip(to: rect, mask: maskCG)
        ctx.draw(srcCG, in: rect)

        guard let outCG = ctx.makeImage() else { return nil }
        return UIImage(cgImage: outCG, scale: 1.0, orientation: .up)
    }

    private static func fallbackGradientImage(dark: Bool) -> UIImage {
        let size = CGSize(width: 780, height: 1688)
        return UIGraphicsImageRenderer(size: size).image { ctx in
            let cg = ctx.cgContext
            let cs = CGColorSpaceCreateDeviceRGB()
            let colors = dark
                ? [CGColor(red: 0.05, green: 0.06, blue: 0.16, alpha: 1), CGColor(red: 0.14, green: 0.12, blue: 0.28, alpha: 1)]
                : [CGColor(red: 0.36, green: 0.20, blue: 0.68, alpha: 1), CGColor(red: 0.94, green: 0.48, blue: 0.42, alpha: 1)]
            if let grad = CGGradient(colorsSpace: cs, colors: colors as CFArray, locations: [0, 1]) {
                cg.drawLinearGradient(grad, start: .zero, end: CGPoint(x: 0, y: size.height), options: [])
            }
        }
    }
}
