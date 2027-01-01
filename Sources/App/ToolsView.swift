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
    @ObservedObject private var appSource = AppSourceManager.shared
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    @State private var query = ""

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    /// A single navigable tool row, held as data with a consistent appearance.
    private struct ToolDef: Identifiable {
        // Several tools intentionally share a symbol ("Real App Icon" and
        // "3 App Bypass" both use app.badge.checkmark). The icon alone is not
        // a row identity: SwiftUI then reuses one row for both and can hide
        // the other. Use the complete visible content instead.
        var id: String { "\(icon)|\(title)|\(detail)" }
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
        var all: [ToolGroup] = [
            ToolGroup(title: "Display & Interface", tools: [
                ToolDef(icon: "rectangle.ratio.3.to.4", tint: .indigo,
                        title: L("Change Resolution"), detail: L("Set a custom render resolution"),
                        destination: AnyView(ResolutionTool())),
                ToolDef(icon: "cellularbars", tint: .blue,
                        title: L("Status Bar"), detail: L("Carrier, battery and bars (dual-SIM)"),
                        destination: AnyView(StatusBarTool())),
                ToolDef(icon: "switch.2", tint: .teal,
                        title: L("Control Center"), detail: L("Arrange controls, use presets, and adjust module options"),
                        destination: AnyView(ControlCenterTool())),
                ToolDef(icon: "circle.hexagongrid.fill", tint: .pink,
                        title: L("Liquid Glass"), detail: L("Glass switches for the system and X"),
                        destination: AnyView(LiquidGlassTool())),
                ToolDef(icon: "square.on.square.dashed", tint: .blue,
                        title: L("UIKit"), detail: L("Interface options for all apps or one app"),
                        destination: AnyView(UIKitTool())),
            ]),
            ToolGroup(title: "Home Screen", tools: [
                ToolDef(icon: "square.grid.3x3.fill", tint: .indigo,
                        title: L("Layout & Sorting"), detail: L("Sort Home Screen pages with a preview"),
                        destination: AnyView(HomeScreenLayoutTool())),
                ToolDef(icon: "square.grid.2x2", tint: .blue,
                        title: L("Home Screen Options"), detail: L("Large icons, Live Icons, dimming, dock App Library"),
                        destination: AnyView(SpringBoardTool(domains: [.globalPreferences], titleKey: "Home Screen", onlyGroups: ["Home Screen"], flatGroups: true))),
                ToolDef(icon: "square.grid.2x2.fill", tint: .purple,
                        title: L("System Apps"), detail: L("Open hidden apps or add them to the Home Screen"),
                        destination: AnyView(SystemAppsTool())),
            ]),
            ToolGroup(title: "System Tweaks", tools: [
                ToolDef(icon: "switch.2", tint: .indigo,
                        title: L("System Tweaks"), detail: L("Hidden preference toggles"),
                        destination: AnyView(SpringBoardTool(domains: [.globalPreferences, .sharingd, .coreAnimation, .safari, .pasteboard, .accessibility, .coreMotion, .appStore, .backboardd, .wifiUI, .tapToRadar, .wifiApp, .chronod], titleKey: "System Tweaks", hiddenGroups: SBProfileCatalog.experimentalGroups.union(["Liquid Glass", "Glass Debug", "Status Bar", "Phone", "Home Screen", "Apple TV Profile"]).union(ControlCenterPreferences.groups)))),
                ToolDef(icon: "flask", tint: .orange,
                        title: L("Experimental"), detail: L("Diagnostic profile keys & experimental toggles"),
                        destination: AnyView(SpringBoardTool(domains: [.globalPreferences, .mobileBluetoothDebug, .coreCaptureBT, .apsd, .persistentConnection, .assistantLogging, .voiceTrigger, .voiceServicesLogging, .commcenter, .ccPerformanceTrace, .coreAudioCAReporting, .tailspin, .powerlogd, .locationd, .gpsd, .homed], titleKey: "Experimental", onlyGroups: SBProfileCatalog.experimentalGroups))),
                ToolDef(icon: "cpu", tint: .mint,
                        title: L("MobileGestalt"), detail: L("Device capability flags"),
                        destination: AnyView(MobileGestaltTool())),
                ToolDef(icon: "app.badge", tint: .purple,
                        title: L("Shortcut Options"), detail: L("Shortcut banners and App Clip flags"),
                        destination: AnyView(ShortcutOptionsTool())),
                ToolDef(icon: "camera.aperture", tint: .teal,
                        title: L("Camera"), detail: L("Hidden camera switches"),
                        destination: AnyView(SpringBoardTool(domains: [.camera], titleKey: "Camera", flatGroups: true))),
            ]),
            ToolGroup(title: "Software Updates", tools: [
                ToolDef(icon: "arrow.triangle.2.circlepath.circle", tint: .green,
                        title: L("Software Updates"), detail: L("Software update and beta controls"),
                        destination: AnyView(SpringBoardTool(domains: [.softwareUpdateServices, .softwareUpdateSettings, .softwareUpdateServicesUIiOS, .mobileAsset, .seeding, .feedbackAssistant, .globalPreferences], titleKey: "Software Updates", onlyGroups: Set(SUCatalog.groups)))),
                ToolDef(icon: "arrow.down.circle.dotted", tint: .orange,
                        title: L("OTA Update"), detail: L("Block or restore iOS software updates"),
                        destination: AnyView(OTATool())),
            ]),
            ToolGroup(title: "Maintenance", tools: [
                ToolDef(icon: "waveform.path.ecg.rectangle", tint: .teal,
                        title: L("Process Viewer"),
                        detail: L("Userspace process list and live telemetry"),
                        destination: AnyView(SamaeProcessViewerTool())),
                ToolDef(icon: "wrench.and.screwdriver.fill", tint: .brown,
                        title: L("System Actions"), detail: L("Screen Time & watchOS compatibility"),
                        destination: AnyView(SystemActionsView())),
                ToolDef(icon: "checklist", tint: .gray,
                        title: L("Configuration Profiles"), detail: L("Edit restriction & supervision switches"),
                        destination: AnyView(ProfilesTool())),
                ToolDef(icon: "phone.badge.waveform", tint: .orange,
                        title: L("Call Recording Tones"), detail: L("Silence the disclosure beeps"),
                        destination: AnyView(CallToneTool())),
                ToolDef(icon: "trash", tint: .gray,
                        title: L("System Caches"), detail: L("Free space from system cache folders"),
                        destination: AnyView(SystemCachesView())),
            ]),
            ToolGroup(title: "Utilities", tools: []),
        ]
        // Samae Native Runtime runs through the Terminus/native engine, which
        // is available only on iOS 27.0 through 27.2.1. Do not advertise it on
        // any other iOS version.
        if SamaeTerminusAccess.isSupported {
            let nativeGroup = ToolGroup(title: "Native Tweaks", tools: [
                ToolDef(icon: "bolt.fill", tint: .pink,
                        title: L("Samae Native Runtime"),
                        detail: L("Opt-in native hooks: SpringBoard and app tweaks"),
                        destination: AnyView(SamaeNativeTool())),
            ])
            if let index = all.firstIndex(where: { $0.title == "Software Updates" }) {
                all.insert(nativeGroup, at: index)
            } else {
                all.append(nativeGroup)
            }
        }
        if model.isTerminusUser {
            let terminusGroups = [
                ToolGroup(title: "SpringBoard Tweaks", tools: [
                    ToolDef(icon: "rectangle.bottomthird.inset.filled", tint: .blue,
                            title: L("5 App Dock"), detail: L("Put five icons in the Dock"),
                            destination: AnyView(SamaeTerminusSpringBoardTweakTool(kind: .fiveAppDock))),
                    ToolDef(icon: "eye.slash", tint: .pink,
                            title: L("Hide Labels"), detail: L("Hide the labels under Home Screen icons"),
                            destination: AnyView(SamaeTerminusSpringBoardTweakTool(kind: .hideLabels))),
                    ToolDef(icon: "wrench.and.screwdriver.fill", tint: .indigo,
                            title: L("Terminus Remote Tweaks"), detail: L("Clock format, grid, rotation and HUD"),
                            destination: AnyView(SamaeTerminusRemoteTweaksTool())),
                    ToolDef(icon: "square.stack.3d.up.fill", tint: .teal,
                            title: L("Terminus Extras"), detail: L("SBCustomizer, StatBar, NSBar and more"),
                            destination: AnyView(SamaeTerminusExtrasTool())),
                    ToolDef(icon: "antenna.radiowaves.left.and.right", tint: .green,
                            title: L("Device Tweaks"),
                            detail: L("CarPlay, Powercuff, Carrier Alias and FastLockX Lite"),
                            destination: AnyView(SamaeTerminusDeviceTweaksTool())),
                    ToolDef(icon: "bolt.horizontal.circle.fill", tint: .green,
                            title: L("Live Tweaks"),
                            detail: L("Keep StatBar, NSBar and NiceBar updating"),
                            destination: AnyView(SamaeTerminusLiveTweaksTool())),
                    ToolDef(icon: "cube.transparent", tint: .purple,
                            title: L("Cylinder"),
                            detail: L("3D Home Screen page effects"),
                            destination: AnyView(SamaeTerminusCylinderTool())),
                    ToolDef(icon: "wand.and.stars", tint: .orange,
                            title: L("One-Shot Tweaks"), detail: L("App Library, dots, wake, layout and animation speed"),
                            destination: AnyView(SamaeTerminusOneShotTool())),
                ]),
                ToolGroup(title: "Terminus Maintenance", tools: [
                    ToolDef(icon: "gearshape.2.fill", tint: .indigo,
                            title: L("Daemon Manager"),
                            detail: L("Choose which launchd services start after a restart"),
                            destination: AnyView(SamaeDaemonManagerTool())),
                ]),
                ToolGroup(title: "App Tweaks", tools: [
                    ToolDef(icon: "lock.open.display", tint: .blue,
                            title: L("App Decrypt"),
                            detail: L("Make an unsigned decrypted IPA of an installed app"),
                            destination: AnyView(SamaeAppDecryptTool())),
                    ToolDef(icon: "app.badge.checkmark", tint: .pink,
                            title: L("Real App Icon"), detail: L("Replace an app's actual Home Screen icon"),
                            destination: AnyView(SamaeTerminusAppIconTool())),
                    ToolDef(icon: "keyboard", tint: .teal,
                            title: L("Keyboard Skin"),
                            detail: L("Recolor the WeType keyboard, replace keys and import skin packs"),
                            destination: AnyView(SamaeTerminusKeyboardSkinTool())),
                    ToolDef(icon: "app.badge.checkmark", tint: .green,
                            title: L("3 App Bypass"), detail: L("Remove the free-profile 3 app limit marker"),
                            destination: AnyView(ThreeAppBypassTool())),
                    ToolDef(icon: "textformat", tint: .purple,
                            title: L("Font Overwrite"),
                            detail: L("Replace system fonts, including Chinese, with imported fonts"),
                            destination: AnyView(SamaeTerminusSystemFontTool())),
                    ToolDef(icon: "clock.fill", tint: .orange,
                            title: L("Lock Screen Clock Font"),
                            detail: L("Replace the Lock Screen clock digits with an imported font"),
                            destination: AnyView(SamaeTerminusLockScreenClockTool())),
                    ToolDef(icon: "square.stack.3d.up.fill", tint: .indigo,
                            title: L("SnowBoard Lite"), detail: L("Import SnowBoard .theme icons and options"),
                            destination: AnyView(SnowBoardThemeTool())),
                ]),
            ]
            if let index = all.firstIndex(where: { $0.title == "System Tweaks" }) {
                all.insert(contentsOf: terminusGroups, at: index)
            } else {
                all.append(contentsOf: terminusGroups)
            }
        }
        return all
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
        if let version = appSource.bannerVersion {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 10) {
                        Image(systemName: "arrow.down.circle.fill")
                            .font(.title2).foregroundStyle(.tint)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(String(format: L("Update available: %@"), version)).font(.headline)
                            Text(String(format: L("You have %@. Tap to view the release."), Brand.version))
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer(minLength: 0)
                    }
                    HStack {
                        NavigationLink {
                            SourcesView()
                        } label: {
                            Label(L("Open Sources"), systemImage: "arrow.forward")
                        }
                        .buttonStyle(SamaeActionStyle(prominent: true))
                        Spacer()
                        Button(L("Dismiss")) { appSource.dismissUpdateBanner() }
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
    @Environment(\.samaeInterfaceSize) private var interfaceSize

    var body: some View {
        HStack(spacing: interfaceSize.points(12)) {
            SamaeIconBadge(icon: icon, tint: tint, asset: asset)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.body.weight(.semibold)).foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                if !detail.isEmpty {
                    Text(detail).font(.subheadline).foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, interfaceSize.points(5))
        .frame(minHeight: max(44, interfaceSize.points(50)))
        .contentShape(Rectangle())
    }
}

struct SamaeIconBadge: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 42
    var asset: String? = nil
    @AppStorage(IconStyleSetting.key) private var glass = true
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.samaeInterfaceSize) private var interfaceSize

    private var badgeSize: CGFloat { interfaceSize.points(size) }

    var body: some View {
        let cornerRadius = badgeSize * 0.27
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
                    .frame(width: badgeSize * 0.43, height: badgeSize * 0.43)
            } else {
                Image(systemName: icon)
                    .font(.system(size: badgeSize * 0.43, weight: .semibold))
                    .symbolRenderingMode(.hierarchical)
            }
        }
        .frame(width: badgeSize, height: badgeSize)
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
    @Environment(\.samaeInterfaceSize) private var interfaceSize

    var body: some View {
        let theme = AppThemeStore.theme(for: themeID)
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: interfaceSize.points(14)))
            : AnyLayout(HStackLayout(spacing: interfaceSize.points(14)))
        let shape = RoundedRectangle(cornerRadius: 24, style: .continuous)
        layout {
            if showsBrandMark {
                BrandMark(size: interfaceSize.points(54))
            } else {
                SamaeIconBadge(icon: icon, tint: tint, size: 54)
            }
            VStack(alignment: .leading, spacing: 5) {
                Text(title).font(.title2.bold()).accessibilityAddTraits(.isHeader)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
            .fixedSize(horizontal: false, vertical: true)
        }
        .padding(interfaceSize.points(16))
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
