// SPDX-License-Identifier: GPL-3.0-only
//
//  AppTheme.swift
//  Samae's own appearance: an accent color plus a light/dark override.
//  The preset accents are sampled from the Samae glass app icon's gradient glows.
//

import SwiftUI
import UIKit
import PhotosUI

struct AppTheme: Identifiable, Hashable {
    let id: String
    let name: String
    let accent: Color
    /// Two colors for the round swatch preview.
    let swatch: [Color]

    /// Card background tuned to this theme: the system grouped-background with a
    /// restrained accent tint, resolved per light/dark so it stays readable and
    /// sits harmoniously over the themed backdrop. Used when the user hasn't set
    /// a custom card color.
    var cardColor: Color {
        let accent = self.accent
        return Color(UIColor { tc in
            let base = UIColor.secondarySystemGroupedBackground.resolvedColor(with: tc)
            let tint = UIColor(accent)
            let f: CGFloat = tc.userInterfaceStyle == .dark ? 0.16 : 0.10
            var br: CGFloat = 0, bg: CGFloat = 0, bb: CGFloat = 0, ba: CGFloat = 0
            var tr: CGFloat = 0, tg: CGFloat = 0, tb: CGFloat = 0, ta: CGFloat = 0
            base.getRed(&br, green: &bg, blue: &bb, alpha: &ba)
            tint.getRed(&tr, green: &tg, blue: &tb, alpha: &ta)
            return UIColor(red: br + (tr - br) * f,
                           green: bg + (tg - bg) * f,
                           blue: bb + (tb - bb) * f,
                           alpha: 1)
        })
    }
}

enum AppThemeStore {
    static let key = "Samae.appTheme"

    static let all: [AppTheme] = [
        AppTheme(id: "default", name: "Aurora",
                 accent: Color(red: 0.28, green: 0.42, blue: 0.92),
                 swatch: [Color(red: 0.28, green: 0.42, blue: 0.92), Color(red: 0.20, green: 0.78, blue: 0.76)]),
        AppTheme(id: "systemBlue", name: "Ocean",
                 accent: Color(red: 0.00, green: 0.48, blue: 1.00),
                 swatch: [Color(red: 0.00, green: 0.48, blue: 1.00), Color(red: 0.28, green: 0.64, blue: 1.00)]),
        AppTheme(id: "glassBlue", name: "Glacier",
                 accent: Color(red: 0.42, green: 0.63, blue: 1.00),
                 swatch: [Color(red: 0.42, green: 0.63, blue: 1.00), Color(red: 0.63, green: 0.80, blue: 1.00)]),
        AppTheme(id: "glassLavender", name: "Amethyst",
                 accent: Color(red: 0.69, green: 0.59, blue: 0.90),
                 swatch: [Color(red: 0.69, green: 0.59, blue: 0.90), Color(red: 0.82, green: 0.74, blue: 0.97)]),
        AppTheme(id: "glassPink", name: "Rose Quartz",
                 accent: Color(red: 0.91, green: 0.56, blue: 0.82),
                 swatch: [Color(red: 0.91, green: 0.56, blue: 0.82), Color(red: 0.98, green: 0.73, blue: 0.89)]),
        AppTheme(id: "glassPeach", name: "Sunset",
                 accent: Color(red: 0.95, green: 0.64, blue: 0.52),
                 swatch: [Color(red: 0.95, green: 0.64, blue: 0.52), Color(red: 0.99, green: 0.81, blue: 0.70)]),
        AppTheme(id: "glassMint", name: "Jade",
                 accent: Color(red: 0.36, green: 0.78, blue: 0.70),
                 swatch: [Color(red: 0.36, green: 0.78, blue: 0.70), Color(red: 0.60, green: 0.89, blue: 0.83)]),
        AppTheme(id: "midnight", name: "Midnight", accent: .indigo, swatch: [.indigo, .cyan]),
        AppTheme(id: "graphite", name: "Graphite", accent: Color(red: 0.48, green: 0.52, blue: 0.60), swatch: [.gray, .black]),
        AppTheme(id: "christmas", name: "Christmas", accent: .red, swatch: [.red, .green]),
    ]

    static func theme(for id: String) -> AppTheme { all.first { $0.id == id } ?? all[0] }
}

enum AppAppearance: String, CaseIterable, Identifiable {
    case system, light, dark
    static let key = "Samae.appAppearance"

    var id: String { rawValue }
    var name: String {
        switch self {
        case .system: return "Automatic"
        case .light:  return "Light"
        case .dark:   return "Dark"
        }
    }
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light:  return .light
        case .dark:   return .dark
        }
    }
}


enum ThemeStyle {
    static let buttonStyleKey = "Samae.buttonStyle"
    static let buttonOpacityKey = "Samae.buttonOpacity"
    static let buttonBorderKey = "Samae.buttonBorder"
    static let cardColorKey = "Samae.cardColorHex"      // "" = system default
    static let cardOpacityKey = "Samae.cardOpacity"     // 0.2…1.0
    static let bgVersionKey = "Samae.bgPhotoVersion"    // bumped when the photo changes

    static var bgPhotoURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("theme-bg.jpg")
    }
    static var hasBgPhoto: Bool { FileManager.default.fileExists(atPath: bgPhotoURL.path) }

    static func saveBackground(_ data: Data) {
        guard let img = UIImage(data: data) else { return }
        let maxDim: CGFloat = 1600
        let scale = min(1, maxDim / max(img.size.width, img.size.height, 1))
        let target = CGSize(width: img.size.width * scale, height: img.size.height * scale)
        let fmt = UIGraphicsImageRendererFormat(); fmt.scale = 1; fmt.opaque = true
        let out = UIGraphicsImageRenderer(size: target, format: fmt).image { _ in
            img.draw(in: CGRect(origin: .zero, size: target))
        }
        if let jpg = out.jpegData(compressionQuality: 0.85) {
            try? jpg.write(to: bgPhotoURL, options: .atomic)
        }
    }

    static func removeBackground() { try? FileManager.default.removeItem(at: bgPhotoURL) }
}

extension Color {
    /// Six-hex-digit ("RRGGBB") initializer.
    init?(samaeHex hex: String) {
        let str = hex.trimmingCharacters(in: CharacterSet(charactersIn: "# ")).lowercased()
        guard str.count == 6, let v = Int(str, radix: 16) else { return nil }
        self = Color(red: Double((v >> 16) & 0xff) / 255.0,
                     green: Double((v >> 8) & 0xff) / 255.0,
                     blue: Double(v & 0xff) / 255.0)
    }

    /// "RRGGBB" for storage.
    var samaeHexRGB: String {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        UIColor(self).getRed(&r, green: &g, blue: &b, alpha: &a)
        func c(_ x: CGFloat) -> Int { max(0, min(255, Int((x * 255).rounded()))) }
        return String(format: "%02X%02X%02X", c(r), c(g), c(b))
    }
}

/// Theme-tinted backdrop — a chosen photo if set, otherwise a soft gradient.
struct ThemeBackground: View {
    let themeID: String
    @AppStorage(ThemeStyle.bgVersionKey) private var bgVersion = 0
    @State private var photo: UIImage?
    @Environment(\.colorScheme) private var scheme
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        let t = AppThemeStore.theme(for: themeID)
        ZStack {
            Color(.systemGroupedBackground)
            if let photo, !reduceTransparency {
                GeometryReader { proxy in
                    Image(uiImage: photo).resizable().scaledToFill()
                        .frame(width: proxy.size.width, height: proxy.size.height).clipped()
                }
                LinearGradient(colors: [.black.opacity(0.28), .black.opacity(0.06)],
                               startPoint: .top, endPoint: .bottom)
            } else if !reduceTransparency {
                // Modern layered backdrop: a soft glow from the top plus a gentle
                // diagonal tint, tuned to stay readable behind translucent cards.
                RadialGradient(colors: [t.swatch.first!.opacity(scheme == .dark ? 0.32 : 0.22),
                                        t.swatch.last!.opacity(0.09),
                                        Color.clear],
                               center: .top, startRadius: 0, endRadius: 620)
                LinearGradient(colors: [t.accent.opacity(0.09),
                                        Color.clear,
                                        t.swatch.last!.opacity(0.14)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        }
        .ignoresSafeArea()
        .task(id: bgVersion) { photo = UIImage(contentsOfFile: ThemeStyle.bgPhotoURL.path) }
    }
}

/// Themed section card: user color (or system) at a chosen opacity.
struct ThemedCard: ViewModifier {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(ThemeStyle.cardColorKey) private var cardHex = ""
    @AppStorage(ThemeStyle.cardOpacityKey) private var cardOpacity = 0.8
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    func body(content: Content) -> some View {
        let base = Color(samaeHex: cardHex) ?? AppThemeStore.theme(for: themeID).cardColor
        return content.listRowBackground(base.opacity(reduceTransparency ? 1 : cardOpacity))
    }
}

extension View {
    /// Hides the default grouped background and shows the theme backdrop behind.
    func themedScreenBackground(_ themeID: String) -> some View {
        scrollContentBackground(.hidden)
            .background(ThemeBackground(themeID: themeID))
    }

    /// Themed section card color/opacity. Apply to each List Section.
    func themedCard() -> some View { modifier(ThemedCard()) }
}


/// Shared action treatment. Row links and icon-only controls retain native behavior.
struct SamaeActionStyle: ButtonStyle {
    var prominent = false
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(ThemeStyle.buttonStyleKey) private var style = "glass"
    @AppStorage(ThemeStyle.buttonOpacityKey) private var opacity = 0.18
    @AppStorage(ThemeStyle.buttonBorderKey) private var border = true
    @Environment(\.isEnabled) private var enabled
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.controlSize) private var controlSize

    func makeBody(configuration: Configuration) -> some View {
        let accent = configuration.role == .destructive ? Color.red : AppThemeStore.theme(for: themeID).accent
        let shape = RoundedRectangle(cornerRadius: 15, style: .continuous)
        return configuration.label
            .font(.subheadline.weight(.semibold))
            .multilineTextAlignment(.center)
            .padding(.horizontal, controlSize == .small ? 10 : 16)
            .padding(.vertical, controlSize == .small ? 6 : 10)
            .frame(minHeight: controlSize == .small ? 34 : 44)
            .foregroundStyle(Color.primary)
            .background {
                if style == "solid" || reduceTransparency {
                    shape.fill(Color(uiColor: .secondarySystemGroupedBackground))
                } else if style == "glass" {
                    shape.fill(.thinMaterial)
                } else {
                    shape.fill(Color.clear)
                }
            }
            .background { shape.fill(accent.opacity(prominent ? 0.20 : 0.06)) }
            .overlay { shape.fill(accent.opacity(style == "outline" ? 0 : min(0.65, opacity + (prominent ? 0.12 : 0)))) .allowsHitTesting(false) }
            .overlay { shape.strokeBorder(accent.opacity(border || style == "outline" ? 0.65 : 0), lineWidth: 1).allowsHitTesting(false) }
            .contentShape(shape)
            .opacity(enabled ? (configuration.isPressed ? 0.72 : 1) : 0.45)
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.98 : 1)
            .animation(reduceMotion ? nil : .easeOut(duration: 0.15), value: configuration.isPressed)
    }
}
