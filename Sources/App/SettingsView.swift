// SPDX-License-Identifier: GPL-3.0-only
//
//  SettingsView.swift
//  Settings tab: appearance, language and About.
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers
import PhotosUI

private enum SamaeTerminusRunIntent {
    case run
    case testAccess
    case stop
}

private struct AccessCheckView: View {
    let report: AccessCheckReport
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var log = SamaeLog.shared
    @State private var export: TemporaryExport?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text(report.summary)
                        .font(.subheadline)
                } header: {
                    Text(L("Summary"))
                }
                .themedCard()
                Section {
                    ForEach(report.checks) { check in
                        HStack(alignment: .top, spacing: 12) {
                            Text(check.status.emoji)
                                .font(.title3)
                                .accessibilityHidden(true)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(check.title).font(.headline)
                                    .fixedSize(horizontal: false, vertical: true)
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
                .themedCard()
                Section {
                    Text(report.signing)
                        .font(.footnote)
                        .textSelection(.enabled)
                } header: {
                    Text(L("Signing"))
                } footer: {
                    Text(L("Details are also available in Session Log. Use Share Logs to send this report with the session log."))
                }
                .themedCard()
            }
            .samaeScreen()
            .navigationTitle(L("Access Check"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { shareLogs() } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                    .accessibilityLabel(L("Share Logs"))
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Done")) { dismiss() }
                }
            }
            .sheet(item: $export) { ShareSheet(export: $0) }
        }
    }

    private func shareLogs() {
        var text = "Samae Test Access Report\n"
        text += "Generated: \(ISO8601DateFormatter().string(from: Date()))\n"
        text += "App: \(Brand.version) (\(Brand.build))\n"
        text += "Device: \(SamaeDevice.effectiveModelIdentifier), iOS \(SamaeDevice.osVersionString) (\(SamaeDevice.buildNumber))\n\n"
        text += "=== Summary ===\n\(report.summary)\n\n"
        text += "=== Signing ===\n\(report.signing)\n\n"
        text += "=== Access Checks ===\n"
        for check in report.checks {
            text += "\(check.status.emoji) \(check.title): \(check.status.label)\n"
            if !check.detail.isEmpty {
                text += "    \(check.detail)\n"
            }
        }

        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        for (label, filename) in [("Saved Terminus status", "terminus_status.txt"),
                                  ("Unfinished-attempt state", ".terminus_attempts")] {
            guard let documents,
                  let data = try? String(contentsOf: documents.appendingPathComponent(filename),
                                         encoding: .utf8),
                  !data.isEmpty else { continue }
            text += "\n=== \(label) ===\n\(data)"
            if !data.hasSuffix("\n") { text += "\n" }
        }

        text += "\n=== Session Log ===\n"
        text += log.lines.isEmpty ? "(empty)\n" : log.text

        let filename = "Samae-TestAccess-\(Int(Date.now.timeIntervalSince1970)).log"
        export = try? TemporaryExport(data: Data(text.utf8), name: filename)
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
    @AppStorage(IconStyleSetting.key) private var useGlassIcons = true
    @AppStorage("Samae.language") private var language = ""   // "" = follow system
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(AppAppearance.key) private var appearance = AppAppearance.system.rawValue
    @AppStorage(AppInterfaceSize.key) private var interfaceSize = AppInterfaceSize.medium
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
    @State private var pendingTerminusIntent: SamaeTerminusRunIntent?
    @State private var showCarrierPicker = false
    @State private var experimentalAvailable = false
    @State private var experimentalEnabled = false
    @Environment(\.scenePhase) private var scenePhase
    @State private var lifecycleRefresh = 0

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
        ("it", "Italiano"),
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
                            title: L("Appearance & Themes"), detail: "\(L(AppThemeStore.theme(for: themeID).name)) · \(interfaceSize.title)")
                }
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
            } header: { Text(L("Personalization")) }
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
                if SamaeJailbreak.isJailbreakEdition {
                    ToolRow(icon: model.accessReady ? "checkmark.shield.fill" : "exclamationmark.shield.fill",
                            tint: model.accessReady ? .green : .orange,
                            title: model.accessReady ? L("Access Connected") : L("Direct Access Unavailable"),
                            detail: model.carrierDetail)
                } else {
                    Button {
                        if model.isTerminusMode, !Hotd0g.storageClassNeedsCarrier {
                            if !SamaeTerminusAccess.isActive ||
                                (SamaeTerminusAccess.requiresManualStart && !kernelSessionActive) {
                                if SamaeTerminusAccess.requiresManualStart {
                                    pendingTerminusIntent = .run
                                } else {
                                    model.startTerminus(retry: true, userInitiated: true)
                                }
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
                }
                if !model.isSamaeNativeMode && SamaeTerminusAccess.isSupported &&
                    (!SamaeTerminusAccess.isActive ||
                     (SamaeTerminusAccess.requiresManualStart && !kernelSessionActive) ||
                     (model.isTerminusStopped && !kernelSessionActive)) {
                    Button {
                        pendingTerminusIntent = .run
                    } label: {
                        ToolRow(icon: "play.fill", tint: .purple,
                                title: L("Run Terminus"),
                                detail: model.isStartingTerminus
                                    ? L("Starting Terminus…")
                                    : (SamaeTerminusAccess.requiresManualStart
                                        ? L("A18/M4: start the fresh kernel/ANE chain manually. A run can restart the iPhone.")
                                        : L("Start a fresh Terminus kernel/ANE session.")))
                    }
                    .buttonStyle(.plain)
                    .disabled(model.isStartingTerminus || model.isTestingAccess || model.isStoppingTerminus)
                }
                if model.isTerminusMode && !model.isSamaeNativeMode && kernelSessionActive {
                    Button {
                        pendingTerminusIntent = .stop
                    } label: {
                        ToolRow(icon: "stop.circle.fill", tint: .red,
                                title: L("Stop Terminus"),
                                detail: model.isStoppingTerminus
                                    ? L("Releasing the kernel/ANE session…")
                                    : L("Release kernel access now so quitting Samae is safe"))
                    }
                    .buttonStyle(.plain)
                    .disabled(model.isStoppingTerminus || model.isStartingTerminus || model.isTestingAccess)
                }
                Button {
                    if SamaeTerminusAccess.isSupported, !kernelSessionActive,
                       SamaeTerminusAccess.requiresManualStart {
                        pendingTerminusIntent = .testAccess
                    } else {
                        model.testAccess()
                    }
                } label: {
                    ToolRow(icon: "stethoscope", tint: .blue,
                            title: L("Test Access"),
                            detail: model.isTestingAccess
                                ? L("Checking which locations Samae can read…")
                                : L("See which system locations Samae can read"))
                }
                .buttonStyle(.plain)
                .disabled(model.isTestingAccess || model.isStoppingTerminus)
                if SamaeTerminusAccess.isSupported, experimentalAvailable {
                    Toggle(isOn: Binding(
                        get: { experimentalEnabled },
                        set: { newValue in
                            SamaeTerminusAccess.setExperimentalEnabled(newValue)
                            experimentalEnabled = newValue
                        })) {
                        ToolRow(icon: "flask.fill", tint: .orange,
                                title: L("Experimental Terminus"),
                                detail: L("Try this device's provisional Terminus profile"))
                    }
                    .tint(.orange)
                    .disabled(model.isSamaeNativeMode)
                    if experimentalEnabled, !SamaeTerminusAccess.experimentalIdentifier.isEmpty {
                        LabeledContent(L("Profile"), value: SamaeTerminusAccess.experimentalIdentifier)
                    }
                }
                if !SamaeJailbreak.isJailbreakEdition {
                    NavigationLink {
                        SandboxTokenView()
                    } label: {
                        ToolRow(icon: "key.horizontal.fill", tint: .teal,
                                title: L("Sandbox Token"),
                                detail: L("Run under any Bundle ID with a blobswap token"))
                    }
                }
            } header: {
                Label(L("Access"), systemImage: "lock.open")
            } footer: {
                if SamaeJailbreak.isJailbreakEdition {
                    Text(L("This jailbreak edition uses direct filesystem access. It never starts Terminus, the hotd0g helper or Splork; those controls are hidden."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else if model.isSamaeNativeMode {
                    Text(L("Samae Native mode owns this run. Samae's Terminus engine is off; terminate Samae to return to the normal Terminus route."))
                        .font(.footnote)
                        .foregroundStyle(.orange)
                } else if SamaeTerminusAccess.isSupported && SamaeTerminusAccess.requiresManualStart &&
                    (!SamaeTerminusAccess.isActive || !kernelSessionActive) {
                    Text(L("A18/M4 requires a manual Terminus start because a fresh run can restart the iPhone. Save your work, then use Run Terminus."))
                        .font(.footnote)
                } else if !model.accessReady {
                    if model.isTerminusMode {
                        Text(L("Terminus opens full file access automatically on iOS 27.0–27.2.1. Use Test Access to check the route."))
                            .font(.footnote)
                    } else {
                        Text(L("Pick any folder under On My iPhone. Samae only uses its FileProvider identifier; its contents are never read."))
                            .font(.footnote)
                    }
                }
                if model.isTerminusStopped && !model.isSamaeNativeMode {
                    Text(L("Terminus is stopped. File access tokens remain until Samae quits; use Run Terminus to start a fresh kernel session."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                if SamaeTerminusAccess.isSupported, !model.isSamaeNativeMode, !model.isTerminusStopped {
                    Text(L("After a respring, Samae automatically restores Terminus access and re-warms the kernel session. Tokens are cached for this boot; if iOS has ended Samae's kernel carrier, the carrier is restored safely before the next session starts."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                if SamaeTerminusAccess.isSupported, experimentalAvailable {
                    Text(L("Experimental Terminus uses a provisional device profile. A run can fail or restart the iPhone. Save your work before using Run Terminus."))
                        .font(.footnote)
                        .foregroundStyle(.orange)
                }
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
                NavigationLink { SourcesView() } label: {
                    ToolRow(icon: "shippingbox.fill", tint: .blue, title: L("Sources"),
                            detail: L("App, tweak, theme and wallpaper repositories"))
                }
            } header: {
                Text(L("Updates"))
            }
            .themedCard()

            Section(L("Diagnostics")) {
                NavigationLink {
                    DiagnosticsView()
                } label: {
                    HStack(spacing: 14) { SamaeIconBadge(icon: "stethoscope", tint: .teal); Text(L("Diagnostics")).foregroundStyle(.primary) }
                }
                NavigationLink { LogView() } label: {
                    ToolRow(icon: "text.alignleft", tint: .gray, title: L("Session Log"),
                            detail: L("View diagnostics and manage logs"))
                }
            }
            .themedCard()

            Section(L("About")) {
                LabeledContent(L("Supported OS"), value: Brand.osRange)
                LabeledContent("iOS", value: UIDevice.current.systemVersion)
                NavigationLink {
                    CreditsView()
                } label: {
                    HStack(spacing: 14) { SamaeIconBadge(icon: "text.book.closed", tint: .purple); Text(L("Credits & Licenses")).foregroundStyle(.primary) }
                }
            }
            .themedCard()

            Section(L("App Data")) {
                NavigationLink { BackupsView() } label: {
                    ToolRow(icon: "clock.arrow.circlepath", tint: .purple, title: L("Backups"),
                            detail: L("Snapshot and restore your settings"))
                }
                NavigationLink { SettingsTransfer() } label: {
                    ToolRow(icon: "arrow.left.arrow.right", tint: .teal, title: L("Transfer settings"),
                            detail: L("Import or export settings and presets"))
                }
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
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                lifecycleRefresh &+= 1
                refreshTerminusExperimental()
            }
        }
        .onAppear { refreshTerminusExperimental() }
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
        .alert(terminusIntentTitle, isPresented: Binding(
            get: { pendingTerminusIntent != nil },
            set: { if !$0 { pendingTerminusIntent = nil } }
        )) {
            Button(terminusIntentButton, role: .destructive) {
                let intent = pendingTerminusIntent
                pendingTerminusIntent = nil
                switch intent {
                case .run:
                    model.startTerminus(retry: true, userInitiated: true)
                case .testAccess:
                    model.testAccess()
                case .stop:
                    model.stopTerminus()
                case .none:
                    break
                }
            }
            Button(L("Cancel"), role: .cancel) { pendingTerminusIntent = nil }
        } message: {
            Text(terminusRunMessage)
        }
    }

    private var terminusIntentTitle: String {
        pendingTerminusIntent == .stop ? L("Stop Terminus?") : L("Run Terminus?")
    }

    private var terminusIntentButton: String {
        pendingTerminusIntent == .stop ? L("Stop Terminus") : L("Run Terminus")
    }

    private var terminusRunMessage: String {
        if pendingTerminusIntent == .stop {
            return L("This releases the Terminus kernel/ANE session and stops any active SpringBoard session or Live Tweaks. File access tokens remain until Samae closes. Run Terminus starts a fresh session.")
        }
        let prefix = pendingTerminusIntent == .testAccess
            ? L("Test Access will first try to start Terminus.")
            : L("This starts a fresh Terminus kernel/ANE session.")
        var parts = [prefix]
        if SamaeTerminusAccess.requiresManualStart {
            parts.append(L("On A18/M4 devices a fresh run can restart the iPhone. Save any important work before continuing."))
        }
        if SamaeTerminusAccess.experimentalEnabled && SamaeTerminusAccess.experimentalAvailable {
            parts.append(L("Experimental Terminus uses a provisional profile. A run can fail or restart the iPhone. Save any important work before continuing."))
        }
        return parts.joined(separator: "\n\n")
    }

    /// Reads the live C state while also depending on `lifecycleRefresh`, so
    /// SwiftUI re-evaluates the Run button after a background cleanup.
    private var kernelSessionActive: Bool {
        _ = lifecycleRefresh
        return SamaeTerminusAccess.kernelSessionActive
    }

    private func refreshTerminusExperimental() {
        experimentalAvailable = SamaeTerminusAccess.experimentalAvailable
        experimentalEnabled = SamaeTerminusAccess.experimentalEnabled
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
                Picker(selection: $interfaceSize) {
                    ForEach(AppInterfaceSize.allCases) { size in
                        Text(size.title).tag(size)
                    }
                } label: {
                    Label(L("App Size"), systemImage: "textformat.size")
                }
                .pickerStyle(.menu)
            } footer: {
                Text(L("Adjust text, icons, and spacing in Samae."))
            }
            .themedCard()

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
                .samaeAdaptivePicker()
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
                .samaeAdaptivePicker()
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
