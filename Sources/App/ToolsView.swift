// SPDX-License-Identifier: GPL-3.0-only
//
//  ToolsView.swift
//  The Tools home: a hero header, grouped sections, and shared glass styling.
//

import SwiftUI
import UniformTypeIdentifiers
import UIKit

struct ToolsView: View {
    @EnvironmentObject private var model: AppModel
    @EnvironmentObject private var updates: UpdateModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    @State private var query = ""

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    /// A single navigable tool row, held as data with a consistent appearance.
    private struct ToolDef: Identifiable {
        var id: String { icon }
        let icon: String
        let tint: Color
        let title: String
        let detail: String
        let destination: AnyView
        var enabled: Bool = true
    }

    private struct ToolGroup: Identifiable {
        var id: String { title }
        let title: String
        let tools: [ToolDef]
    }

    // MARK: Catalog

    private var groups: [ToolGroup] {
        [
            ToolGroup(title: "Display & Interface", tools: [
                ToolDef(icon: "rectangle.ratio.3.to.4", tint: .indigo,
                        title: L("Change Resolution"), detail: L("Set a custom render resolution"),
                        destination: AnyView(ResolutionTool())),
                ToolDef(icon: "cellularbars", tint: .blue,
                        title: L("Status Bar"), detail: L("Carrier, battery and bars (dual-SIM)"),
                        destination: AnyView(StatusBarTool())),
                ToolDef(icon: "circle.hexagongrid.fill", tint: .pink,
                        title: L("Liquid Glass"), detail: L("Glass switches for the system and X"),
                        destination: AnyView(LiquidGlassTool())),
            ]),
            ToolGroup(title: "System Tweaks", tools: [
                ToolDef(icon: "switch.2", tint: .indigo,
                        title: L("System Tweaks"), detail: L("Hidden preference toggles"),
                        destination: AnyView(SpringBoardTool(domains: [.globalPreferences, .sharingd, .coreAnimation, .safari, .pasteboard, .accessibility, .coreMotion, .appStore, .backboardd, .wifiUI, .tapToRadar, .wifiApp, .chronod], titleKey: "System Tweaks", hiddenGroups: SBProfileCatalog.experimentalGroups.union(["Liquid Glass"])))),
                ToolDef(icon: "flask", tint: .orange,
                        title: L("Experimental"), detail: L("Diagnostic profile keys & experimental toggles"),
                        destination: AnyView(SpringBoardTool(domains: [.globalPreferences, .mobileBluetoothDebug, .coreCaptureBT, .apsd, .persistentConnection, .assistantLogging, .voiceTrigger, .voiceServicesLogging, .commcenter, .ccPerformanceTrace, .coreAudioCAReporting, .tailspin, .powerlogd, .locationd, .gpsd, .homed], titleKey: "Experimental", onlyGroups: SBProfileCatalog.experimentalGroups))),
                ToolDef(icon: "square.on.square.dashed", tint: .blue,
                        title: L("UIKit"), detail: L("Private UIKit keys, per-app or global"),
                        destination: AnyView(UIKitTool())),
                ToolDef(icon: "cpu", tint: .mint,
                        title: L("MobileGestalt"), detail: L("Device capability flags"),
                        destination: AnyView(MobileGestaltTool())),
                ToolDef(icon: "camera.aperture", tint: .teal,
                        title: L("Camera"), detail: L("Hidden camera switches"),
                        destination: AnyView(SpringBoardTool(domains: [.camera], titleKey: "Camera", flatGroups: true))),
            ]),
            ToolGroup(title: "Software Updates", tools: [
                ToolDef(icon: "arrow.triangle.2.circlepath.circle", tint: .green,
                        title: L("Software Updates"), detail: L("Software update and beta controls"),
                        destination: AnyView(SpringBoardTool(domains: [.softwareUpdateServices], titleKey: "Software Updates", onlyGroups: Set(SUCatalog.groups)))),
                ToolDef(icon: "arrow.down.circle.dotted", tint: .orange,
                        title: L("OTA Update"), detail: L("Block or restore iOS software updates"),
                        destination: AnyView(OTATool())),
            ]),
            ToolGroup(title: "Maintenance", tools: [
                ToolDef(icon: "sparkles", tint: .mint,
                        title: L("Cleaner"), detail: L("Scan and clear system logs"),
                        destination: AnyView(CleanerView())),
                ToolDef(icon: "wrench.and.screwdriver.fill", tint: .brown,
                        title: L("System Actions"), detail: L("Screen Time & watchOS compatibility"),
                        destination: AnyView(SystemActionsView())),
                ToolDef(icon: "checklist", tint: .gray,
                        title: L("Configuration Profiles"), detail: L("Edit restriction & supervision switches"),
                        destination: AnyView(ProfilesTool())),
                ToolDef(icon: "phone.badge.waveform", tint: .orange,
                        title: L("Call Recording Tones"), detail: L("Silence the disclosure beeps"),
                        destination: AnyView(CallToneTool())),
            ]),
            ToolGroup(title: "Utilities", tools: [
                ToolDef(icon: "arrow.left.arrow.right", tint: .teal,
                        title: L("Transfer settings"), detail: L("Import or export settings and presets"),
                        destination: AnyView(SettingsTransfer())),
                ToolDef(icon: "text.alignleft", tint: .gray,
                        title: L("Session Log"), detail: L("What each operation did"),
                        destination: AnyView(LogView())),
            ]),
        ]
    }

    private func matches(_ fields: String...) -> Bool {
        term.isEmpty || fields.contains { $0.localizedCaseInsensitiveContains(term) }
    }

    // MARK: Rows

    @ViewBuilder
    private func row(_ tool: ToolDef) -> some View {
        if tool.enabled {
            NavigationLink { tool.destination } label: {
                ToolRow(icon: tool.icon, tint: tool.tint, title: tool.title, detail: tool.detail)
            }
            .themedCard()
        } else {
            ToolRow(icon: tool.icon, tint: tool.tint, title: tool.title, detail: tool.detail)
                .opacity(0.4)
                .themedCard()
                .allowsHitTesting(false)
        }
    }

    private var hero: some View {
        Section {
            SamaeTabHero(icon: "slider.horizontal.3", tint: .indigo, title: L("Tools"), detail: L("System tweaks, updates & maintenance"))
        }
        .samaeBannerRow()
    }

    @ViewBuilder private var updateBanner: some View {
        if let update = updates.available {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 10) {
                        Image(systemName: "arrow.down.circle.fill")
                            .font(.title2).foregroundStyle(.tint)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(String(format: L("Update available: %@"), update.version)).font(.headline)
                            Text(String(format: L("You have %@. Tap to view the release."), Brand.version))
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer(minLength: 0)
                    }
                    HStack {
                        Link(destination: update.url) {
                            Label(L("Get update"), systemImage: "arrow.up.right.square")
                        }
                        .buttonStyle(SamaeActionStyle(prominent: true))
                        Spacer()
                        Button(L("Dismiss")) { updates.dismiss() }
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
            .themedCard()
        }
    }

    // MARK: Body

    var body: some View {
        let results = groups.map { group in
            ToolGroup(title: group.title, tools: group.tools.filter { matches(L(group.title), $0.title, $0.detail) })
        }
        let showRefresh = matches(L("Utilities"), L("Refresh SpringBoard"), L("Reload the home screen to apply system changes"))

        return List {
            if term.isEmpty {
                hero
                updateBanner
            }
            ForEach(results) { group in
                let showRefreshInGroup = showRefresh && group.title == "Utilities"
                if !group.tools.isEmpty || showRefreshInGroup {
                    Section(L(group.title)) {
                        if showRefreshInGroup {
                            Button { model.respring() } label: {
                                ToolRow(icon: "arrow.triangle.2.circlepath", tint: .purple,
                                        title: L("Refresh SpringBoard"),
                                        detail: L("Reload the home screen to apply system changes"))
                            }
                            .themedCard()
                        }
                        ForEach(group.tools) { row($0) }
                    }
                }
            }
            if !showRefresh && results.allSatisfy({ $0.tools.isEmpty }) {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            }
        }
        .samaeSearch(text: $query, prompt: "Search tools")
        .navigationTitle(L("Tools"))
        .themedScreenBackground(themeID)
    }
}

struct ToolRow: View {
    let icon: String
    let tint: Color
    let title: String
    let detail: String
    var asset: String? = nil

    var body: some View {
        HStack(spacing: 14) {
            SamaeIconBadge(icon: icon, tint: tint, asset: asset)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.body.weight(.semibold)).foregroundStyle(.primary)
                if !detail.isEmpty {
                    Text(detail).font(.subheadline).foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 7)
        .frame(minHeight: 54)
        .contentShape(Rectangle())
    }
}

struct SamaeIconBadge: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 46
    var asset: String? = nil
    @AppStorage(IconStyleSetting.key) private var glass = true
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        let cornerRadius = size * 0.27
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        Group {
            if glass && !reduceTransparency {
                symbol
                    .foregroundStyle(tint)
                    .samaeGlassSurface(cornerRadius: cornerRadius, tint: tint.opacity(0.35))
            } else {
                symbol
                    .foregroundStyle(.white)
                    .background(tint, in: shape)
            }
        }
        .accessibilityHidden(true)
    }

    private var symbol: some View {
        Group {
            if let asset {
                Image(asset).renderingMode(.template).resizable().scaledToFit()
                    .frame(width: size * 0.43, height: size * 0.43)
            } else {
                Image(systemName: icon)
                    .font(.system(size: size * 0.43, weight: .semibold))
                    .symbolRenderingMode(.hierarchical)
            }
        }
        .frame(width: size, height: size)
    }
}

struct SamaeTabHero: View {
    let icon: String
    let tint: Color
    let title: String
    let detail: String
    var showsBrandMark = false

    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(ThemeStyle.bannerOpacityKey) private var opacity = ThemeStyle.defaultBannerOpacity
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let theme = AppThemeStore.theme(for: themeID)
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 14))
            : AnyLayout(HStackLayout(spacing: 16))
        let shape = RoundedRectangle(cornerRadius: 24, style: .continuous)
        layout {
            if showsBrandMark {
                BrandMark(size: 60)
            } else {
                SamaeIconBadge(icon: icon, tint: tint, size: 60)
            }
            VStack(alignment: .leading, spacing: 5) {
                Text(title).font(.title2.bold()).accessibilityAddTraits(.isHeader)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
            .fixedSize(horizontal: false, vertical: true)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            ZStack {
                shape.fill(theme.cardColor)
                if !reduceTransparency {
                    shape.fill(LinearGradient(
                        colors: [theme.accent.opacity(0.09), theme.accent.opacity(0.24), tint.opacity(0.12)],
                        startPoint: .topLeading, endPoint: .bottomTrailing))
                }
                shape.strokeBorder(theme.accent.opacity(0.28), lineWidth: 1)
            }
            .compositingGroup()
            .opacity(ThemeStyle.surfaceOpacity(opacity, reduceTransparency: reduceTransparency))
        }
    }
}

private struct SamaeBannerRow: ViewModifier {
    func body(content: Content) -> some View {
        content
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
    }
}

extension View {
    func samaeBannerRow() -> some View { modifier(SamaeBannerRow()) }
}
