// SPDX-License-Identifier: GPL-3.0-only
//
//  SettingsView.swift
//  Settings tab: appearance, language and About.
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers
import PhotosUI

private struct AccessCheckView: View {
    let report: AccessCheckReport
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text(report.summary)
                        .font(.subheadline)
                } header: {
                    Text(L("Summary"))
                }
                Section {
                    ForEach(report.checks) { check in
                        HStack(alignment: .top, spacing: 12) {
                            Text(check.status.emoji)
                                .font(.title3)
                                .accessibilityHidden(true)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(check.title).font(.headline)
                                Text(check.status.label)
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(statusColor(check.status))
                                if !check.detail.isEmpty {
                                    Text(check.detail)
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                        .textSelection(.enabled)
                                }
                            }
                        }
                        .padding(.vertical, 3)
                    }
                } header: {
                    Text(L("Access Checks"))
                }
                Section {
                    Text(report.signing)
                        .font(.footnote)
                        .textSelection(.enabled)
                } header: {
                    Text(L("Signing"))
                } footer: {
                    Text(L("Details are available in Session Log."))
                }
            }
            .navigationTitle(L("Access Check"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
    }

    private func statusColor(_ status: AccessCheckReport.Status) -> Color {
        switch status {
        case .works: return .green
        case .limited: return .orange
        case .unavailable: return .red
        }
    }
}

struct SettingsView: View {
    @EnvironmentObject private var model: AppModel
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @AppStorage(IconStyleSetting.key) private var useGlassIcons = true
    @AppStorage("Samae.language") private var language = ""   // "" = follow system
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(AppAppearance.key) private var appearance = AppAppearance.system.rawValue
    @AppStorage(ThemeStyle.cardColorKey) private var cardHex = ""
    @AppStorage(ThemeStyle.cardOpacityKey) private var cardOpacity = ThemeStyle.defaultCardOpacity
    @AppStorage(ThemeStyle.bannerOpacityKey) private var bannerOpacity = ThemeStyle.defaultBannerOpacity
    @AppStorage(ThemeStyle.bgVersionKey) private var bgVersion = 0
    @AppStorage(ThemeStyle.buttonStyleKey) private var buttonStyle = "glass"
    @AppStorage(ThemeStyle.buttonOpacityKey) private var buttonOpacity = 0.18
    @AppStorage(ThemeStyle.buttonBorderKey) private var buttonBorder = true
    @State private var bgPick: PhotosPickerItem?
    @State private var showResetOptions = false
    @AppStorage(AppDataReset.requestKey) private var pendingReset = ""
    @AppStorage(AppDataReset.failureKey) private var resetFailed = false
    @State private var showCarrierPicker = false

    /// Code → native display name. "" means follow the system language.
    private let languages: [(code: String, name: String)] = [
        ("", L("System Default")),
        ("en", "English"),
        ("ar", "العربية"),
        ("zh-Hans", "简体中文"),
        ("zh-Hant", "繁體中文"),
        ("ja", "日本語"),
        ("ru", "Русский"),
        ("fr", "Français"),
        ("de", "Deutsch"),
        ("es", "Español"),
        ("hi", "हिन्दी"),
        ("ko", "한국어"),
        ("fil", "Filipino"),
        ("hy", "Հայերեն"),
    ]

    private var cardColorBinding: Binding<Color> {
        Binding(
            get: { ThemeStyle.cardColor(themeID: themeID, override: cardHex) },
            set: { cardHex = $0.samaeHexRGB }
        )
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "gearshape.2.fill", tint: AppThemeStore.theme(for: themeID).accent, title: Brand.name, detail: L("A toolbox for your iPhone"), showsBrandMark: true)
            }
            .samaeBannerRow()

            Section {
                NavigationLink { appearancePage } label: {
                    ToolRow(icon: "paintpalette.fill", tint: AppThemeStore.theme(for: themeID).accent,
                            title: L("Appearance & Themes"), detail: L(AppThemeStore.theme(for: themeID).name))
                }
            } header: { Text(L("Personalization")) }
            .themedCard()

            Section {
                NavigationLink { BackupsView() } label: {
                    ToolRow(icon: "clock.arrow.circlepath", tint: .purple, title: L("Backups"),
                            detail: L("Snapshot and restore your settings"))
                }
            }
            .themedCard()

            if !model.isTerminusMode && Hotd0g.bundleMismatch() {
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Label(L("Signature mismatch"), systemImage: "exclamationmark.triangle.fill")
                            .foregroundStyle(.orange)
                        Text(L("The signed application-identifier does not match this app's bundle ID, so siriactionsd refuses the helper connection (4097). Re-sign with a profile whose App ID matches the bundle ID. The MobileGestalt token only covers the MobileGestalt cache; Library tools need the matching signature."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                        Text(Hotd0g.signingSummary())
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                    }
                    .padding(.vertical, 4)
                } header: {
                    Label(L("Signing"), systemImage: "signature")
                }
                .themedCard()
            }

            Section {
                Button {
                    if model.isTerminusMode {
                        if !TerminusAccess.isActive {
                            model.startTerminus(retry: true)
                        }
                    } else {
                        showCarrierPicker = true
                    }
                } label: {
                    ToolRow(icon: model.accessReady ? "checkmark.shield.fill" : (model.isTerminusMode ? "cpu" : "folder.badge.plus"),
                            tint: model.accessReady ? .green : .orange,
                            title: model.accessReady ? L("Access Connected") : (model.isTerminusMode ? L("Terminus Access") : L("Set Up Access")),
                            detail: model.carrierDetail)
                }
                .buttonStyle(.plain)
                .sheet(isPresented: $showCarrierPicker) {
                    CarrierFolderPicker { url in
                        model.setCarrier(url)
                    }
                    .ignoresSafeArea()
                }
                Button {
                    model.testAccess()
                } label: {
                    ToolRow(icon: "stethoscope", tint: .blue,
                            title: L("Test Access"),
                            detail: model.isTestingAccess
                                ? L("Checking which locations Samae can read…")
                                : L("See which system locations Samae can read"))
                }
                .buttonStyle(.plain)
                .disabled(model.isTestingAccess)
                NavigationLink {
                    SandboxTokenView()
                } label: {
                    ToolRow(icon: "key.horizontal.fill", tint: .teal,
                            title: L("Sandbox Token"),
                            detail: L("Run under any Bundle ID with a blobswap token"))
                }
            } header: {
                Label(L("Access"), systemImage: "lock.open")
            } footer: {
                if !model.accessReady {
                    if model.isTerminusMode {
                        Text(L("Terminus opens full file access automatically on iOS 27.0–27.2.1. Use Test Access to check or retry."))
                            .font(.footnote)
                    } else {
                        Text(L("Pick any folder under On My iPhone. Samae only uses its FileProvider identifier; its contents are never read."))
                            .font(.footnote)
                    }
                }
            }
            .themedCard()

            Section {
                Picker(selection: $language) {
                    ForEach(languages, id: \.code) { lang in
                        Text(lang.name).tag(lang.code)
                    }
                } label: {
                    Text(L("Language"))
                }
                .onChange(of: language) { _, newValue in
                    LocalizationManager.shared.setLanguage(newValue)
                    applyLanguage(newValue)
                }
            } header: {
                Label(L("Language"), systemImage: "globe")
            } footer: {
                Text(L("Choose the app language. Restart the app to apply."))
                    .font(.footnote)
            }
            .themedCard()

            Section {
                Link(destination: Brand.paypal) {
                    ToolRow(icon: "heart.fill", tint: .pink, title: L("Donate via PayPal"), detail: "")
                }
                Link(destination: Brand.github) {
                    ToolRow(icon: "chevron.left.forwardslash.chevron.right", tint: .indigo,
                            title: L("GitHub Repository"), detail: "", asset: "GitHubMark")
                }
                Link(destination: Brand.issues) {
                    ToolRow(icon: "exclamationmark.bubble", tint: .orange,
                            title: L("Report an issue on GitHub"), detail: "")
                }
                Link(destination: Brand.discord) {
                    ToolRow(icon: "bubble.left.and.bubble.right", tint: .indigo,
                            title: L("Join the Discord"), detail: "")
                }
            } header: {
                Label(L("Support"), systemImage: "hands.sparkles")
            } footer: {
                Text(L("Donations are optional and always appreciated. Use GitHub to report bugs, or Discord for help and updates."))
                    .font(.footnote)
            }
            .themedCard()
            .buttonStyle(.plain)

            Section {
                if let release = WhatsNew.currentRelease ?? WhatsNew.releases.first {
                    NavigationLink { WhatsNewView(release: release) } label: {
                        ToolRow(icon: "sparkles", tint: .purple, title: L("What’s New"), detail: release.title)
                    }
                }
                NavigationLink { AppSourceView() } label: {
                    ToolRow(icon: "shippingbox.fill", tint: .blue, title: L("App Source & Updates"),
                            detail: L("Subscribe in a signing tool for 1-tap updates"))
                }
            } header: {
                Text(L("Updates"))
            }
            .themedCard()

            Section {
                LabeledContent(L("Supported OS"), value: Brand.osRange)
                LabeledContent("iOS", value: UIDevice.current.systemVersion)
            }
            .themedCard()

            Section {
                NavigationLink {
                    DiagnosticsView()
                } label: {
                    HStack(spacing: 14) { SamaeIconBadge(icon: "stethoscope", tint: .teal); Text(L("Diagnostics")).foregroundStyle(.primary) }
                }
                NavigationLink {
                    CreditsView()
                } label: {
                    HStack(spacing: 14) { SamaeIconBadge(icon: "text.book.closed", tint: .purple); Text(L("Credits & Licenses")).foregroundStyle(.primary) }
                }
            }
            .themedCard()

            Section(L("Utilities")) {
                NavigationLink { SettingsTransfer() } label: {
                    ToolRow(icon: "arrow.left.arrow.right", tint: .teal, title: L("Transfer settings"),
                            detail: L("Import or export settings and presets"))
                }
                NavigationLink { LogView() } label: {
                    ToolRow(icon: "text.alignleft", tint: .gray, title: L("Session Log"),
                            detail: L("View diagnostics and manage logs"))
                }
            }
            .themedCard()

            Section(L("App Data")) {
                Button(role: .destructive) {
                    showResetOptions = true
                } label: {
                    ToolRow(icon: "arrow.counterclockwise", tint: .red, title: L("Reset App Data"),
                            detail: L("Clear local settings and saved content"))
                }
                .buttonStyle(.plain)

                if !pendingReset.isEmpty {
                    Label(resetStatus,
                          systemImage: resetFailed ? "exclamationmark.triangle" : "clock")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Button(L("Cancel scheduled reset")) {
                        pendingReset = ""
                        resetFailed = false
                    }
                }
            }
            .themedCard()

            Section {
                Text(L("For learning and research. Rewriting system files is unofficial and may make Wallet, SpringBoard or call recording behave unexpectedly. Originals are backed up first, but use at your own risk."))
                    .font(.footnote).foregroundStyle(.secondary)
            } footer: {
                aboutFooter
            }
            .themedCard()
        }
        .navigationTitle(L("Settings"))
        .themedScreenBackground(themeID)
        .alert(L("Reset App Data"), isPresented: $showResetOptions) {
            Button(L("Reset Everything Including Backups"), role: .destructive) { scheduleReset(.everything) }
            Button(L("Reset App Data and Keep Backups"), role: .destructive) { scheduleReset(.keepBackups) }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("This clears Samae’s local settings, saved artwork, and imports when you reopen the app. Changes already applied to iOS remain in effect."))
        }
        .sheet(item: $model.accessTestResult) { report in
            AccessCheckView(report: report)
        }
        .alert(L("Access"), isPresented: Binding(
            get: { model.carrierError != nil },
            set: { if !$0 { model.carrierError = nil } }
        )) {
            Button(L("OK")) { model.carrierError = nil }
        } message: {
            Text(model.carrierError ?? "")
        }
    }

    private var resetStatus: String {
        if resetFailed { return L("Some data could not be cleared. Samae will retry when reopened.") }
        return pendingReset == AppDataReset.keepBackups.rawValue
            ? L("Quit and reopen Samae to reset its local data and keep your backups.")
            : L("Quit and reopen Samae to reset its local data and delete its backups.")
    }

    private func scheduleReset(_ mode: AppDataReset) {
        pendingReset = mode.rawValue
        resetFailed = false
    }

    private var appearancePage: some View {
        List {
            Section {
                VStack {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 85), spacing: 10)], spacing: 12) {
                        ForEach(AppThemeStore.all) { theme in
                            Button {
                                themeID = theme.id
                            } label: {
                                VStack(spacing: 6) {
                                    Circle()
                                        .fill(LinearGradient(colors: theme.swatch,
                                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                                        .frame(width: 52, height: 52)
                                        .shadow(color: theme.accent.opacity(themeID == theme.id ? 0.5 : 0.2),
                                                radius: themeID == theme.id ? 7 : 3, y: 2)
                                        .overlay(Circle().strokeBorder(themeID == theme.id ? theme.accent : .white.opacity(0.25),
                                                                       lineWidth: themeID == theme.id ? 3 : 1))
                                        .overlay(Image(systemName: "checkmark")
                                            .font(.system(size: 18, weight: .bold))
                                            .foregroundStyle(.white)
                                            .shadow(radius: 1)
                                            .opacity(themeID == theme.id ? 1 : 0))
                                        .padding(.top, 2)
                                    Text(L(theme.name))
                                        .font(.caption2.weight(themeID == theme.id ? .semibold : .regular))
                                        .foregroundStyle(themeID == theme.id ? .primary : .secondary)
                                }
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(themeID == theme.id ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 6)
                }
                Picker(selection: $appearance) {
                    ForEach(AppAppearance.allCases) { a in
                        Text(L(a.name)).tag(a.rawValue)
                    }
                } label: {
                    Text(L("Appearance"))
                }
                .modifier(AdaptiveAppearancePickerStyle(useMenu: dynamicTypeSize.isAccessibilitySize))
            } header: {
                Label(L("Theme"), systemImage: "paintpalette")
            }
            .themedCard()

            Section {
                ColorPicker(L("Card color"), selection: cardColorBinding, supportsOpacity: false)
                if !cardHex.isEmpty {
                    Button(L("Use theme color")) { cardHex = "" }
                }
                opacityControl(L("Card opacity"), value: $cardOpacity)
                if cardOpacity != ThemeStyle.defaultCardOpacity {
                    Button(L("Reset card opacity")) { cardOpacity = ThemeStyle.defaultCardOpacity }
                }
            } header: {
                Text(L("Cards"))
            } footer: {
                Text(L("Cards follow your theme until you choose a custom color."))
            }
            .themedCard()

            Section {
                SamaeTabHero(icon: "rectangle.topthird.inset.filled", tint: AppThemeStore.theme(for: themeID).accent,
                             title: L("Banner preview"), detail: L(AppThemeStore.theme(for: themeID).name))
                    .samaeBannerRow()
            }
            Section {
                opacityControl(L("Banner opacity"), value: $bannerOpacity)
                if bannerOpacity != ThemeStyle.defaultBannerOpacity {
                    Button(L("Reset banner opacity")) { bannerOpacity = ThemeStyle.defaultBannerOpacity }
                }
            } header: {
                Text(L("Banners"))
            }
            .themedCard()

            Section {
                PhotosPicker(selection: $bgPick, matching: .images) {
                    Label(ThemeStyle.hasBgPhoto ? L("Change background photo") : L("Choose background photo"),
                          systemImage: "photo")
                }
                .onChange(of: bgPick) { _, item in
                    guard let item else { return }
                    Task {
                        if let data = try? await item.loadTransferable(type: Data.self) {
                            ThemeStyle.saveBackground(data)
                            bgVersion += 1
                        }
                        bgPick = nil
                    }
                }
                if ThemeStyle.hasBgPhoto {
                    Button(role: .destructive) {
                        ThemeStyle.removeBackground(); bgVersion += 1
                    } label: {
                        Label(L("Remove background photo"), systemImage: "trash")
                    }
                }
            } header: {
                Label(L("Background"), systemImage: "photo")
            }
            .themedCard()

            Section {
                Picker(L("Button style"), selection: $buttonStyle) {
                    Text(L("Glass")).tag("glass")
                    Text(L("Outline")).tag("outline")
                    Text(L("Solid")).tag("solid")
                }
                .modifier(AdaptiveAppearancePickerStyle(useMenu: dynamicTypeSize.isAccessibilitySize))
                Toggle(L("Button borders"), isOn: $buttonBorder)
                HStack {
                    Text(L("Button tint"))
                    Spacer()
                    Text("\(Int(buttonOpacity * 100))%").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $buttonOpacity, in: 0...0.5, step: 0.05)
                HStack {
                    Button(L("Preview")) {}.buttonStyle(SamaeActionStyle(prominent: true))
                    Spacer()
                    Button(L("Reset")) { buttonStyle = "glass"; buttonOpacity = 0.18; buttonBorder = true }
                        .buttonStyle(SamaeActionStyle())
                }
            } header: { Label(L("Buttons"), systemImage: "rectangle.roundedtop") }
            .themedCard()

            Section {
                Toggle(isOn: $useGlassIcons) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(L("Glass tool icons"))
                        Text(L("Use translucent, bordered glass icon badges instead of solid colored icons."))
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
            } header: {
                Label(L("Appearance"), systemImage: "paintbrush")
            } footer: {
                Text(L("Glass icons follow your selected theme throughout Samae."))
                    .font(.footnote)
            }
            .themedCard()

        }
        .navigationTitle(L("Appearance & Themes"))
        .themedScreenBackground(themeID)
    }

    private func opacityControl(_ title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            LabeledContent(title, value: "\(Int(value.wrappedValue * 100))%")
                .monospacedDigit()
            Slider(value: value, in: 0.2...1, step: 0.05) { Text(title) }
        }
    }

    private var aboutFooter: some View {
        let year = Calendar.current.component(.year, from: .now)
        return VStack(spacing: 8) {
            Text("Version: \(Brand.version) (\(Brand.build))")
                .foregroundStyle(.secondary)
            Text("Samae is developed and modified by Mikasa-san")
                .foregroundStyle(.secondary.opacity(0.7))
            Text("\u{00A9} \(String(year)) \(Brand.developer). All rights reserved.")
                .foregroundStyle(.secondary.opacity(0.5))
        }
        .font(.caption)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }

    /// Also writes AppleLanguages so normal (non-LiveContainer) installs localize
    /// system-provided UI; the in-app strings are driven by LocalizationManager.
    private func applyLanguage(_ code: String) {
        if code.isEmpty {
            UserDefaults.standard.removeObject(forKey: "AppleLanguages")
        } else {
            UserDefaults.standard.set([code], forKey: "AppleLanguages")
        }
    }
}

private struct CarrierFolderPicker: UIViewControllerRepresentable {
    let onPick: @MainActor (URL) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(onPick: onPick) }

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.folder], asCopy: false)
        picker.allowsMultipleSelection = false
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ controller: UIDocumentPickerViewController, context: Context) {}

    @MainActor
    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        private let onPick: @MainActor (URL) -> Void
        private var completed = false

        init(onPick: @escaping @MainActor (URL) -> Void) { self.onPick = onPick }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard !completed, let url = urls.first else { return }
            completed = true
            onPick(url)
        }
    }
}

private struct AdaptiveAppearancePickerStyle: ViewModifier {
    let useMenu: Bool

    func body(content: Content) -> some View {
        if useMenu {
            content.pickerStyle(.menu)
        } else {
            content.pickerStyle(.segmented)
        }
    }
}
