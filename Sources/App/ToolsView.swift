// SPDX-License-Identifier: GPL-3.0-only
//
//  ToolsView.swift
//  The Tools home: a hero header, grouped sections, and a clean search field.
//

import SwiftUI
import UniformTypeIdentifiers
import UIKit

struct ToolsView: View {
    @EnvironmentObject private var model: AppModel
    @EnvironmentObject private var updates: UpdateModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var toolQuery = ""

    /// A single navigable tool row, held as data so the list can be searched.
    private struct ToolDef: Identifiable {
        let id = UUID()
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
                        title: L("Cleaner"), detail: L("Free app caches and logs"),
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

    // MARK: Filtering

    private func matches(_ tool: ToolDef) -> Bool {
        guard !toolQuery.isEmpty else { return true }
        return tool.title.localizedCaseInsensitiveContains(toolQuery)
            || tool.detail.localizedCaseInsensitiveContains(toolQuery)
    }

    private var hasAnyMatch: Bool {
        groups.contains { !$0.tools.filter(matches).isEmpty }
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

    @ViewBuilder private var hero: some View {
        Section {
            HStack(spacing: 14) {
                Image(systemName: "wrench.and.screwdriver.fill")
                    .font(.system(size: 26, weight: .semibold))
                    .foregroundStyle(.indigo)
                    .frame(width: 56, height: 56)
                    .samaeGlassSurface(cornerRadius: 16, tint: Color.indigo.opacity(0.35))
                VStack(alignment: .leading, spacing: 3) {
                    Text(L("Tools")).font(.title2.weight(.bold))
                    Text(L("System tweaks, updates & maintenance")).font(.caption).foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
            }
            .padding(.vertical, 6)
        }
        .listRowBackground(Color.clear)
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
        List {
            if toolQuery.isEmpty {
                hero
                updateBanner
            }

            ForEach(groups) { group in
                let tools = group.tools.filter(matches)
                let showRefresh = group.title == "Utilities" && toolQuery.isEmpty
                if !tools.isEmpty || showRefresh {
                    Section(L(group.title)) {
                        if showRefresh {
                            Button { model.respring() } label: {
                                ToolRow(icon: "arrow.triangle.2.circlepath", tint: .purple,
                                        title: L("Refresh SpringBoard"),
                                        detail: L("Reload the home screen to apply system changes"))
                            }
                            .themedCard()
                        }
                        ForEach(tools) { row($0) }
                    }
                }
            }

            if !toolQuery.isEmpty && !hasAnyMatch {
                Section {
                    Text(L("No tools match your search."))
                        .foregroundStyle(.secondary)
                        .themedCard()
                }
            }
        }
        .navigationTitle(L("Tools"))
        .themedScreenBackground(themeID)
        .toolbarBackground(.visible, for: .navigationBar)
        .searchable(text: $toolQuery, placement: .navigationBarDrawer(displayMode: .always), prompt: L("Search tools"))
    }
}

struct ToolRow: View {
    let icon: String
    let tint: Color
    let title: String
    let detail: String
    @AppStorage(IconStyleSetting.key) private var useGlassIcons = true

    var body: some View {
        HStack(spacing: 12) {
            iconBadge
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.body.weight(.medium)).foregroundStyle(.primary)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 5)
    }

    @ViewBuilder
    private var iconBadge: some View {
        if useGlassIcons {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 38, height: 38)
                .samaeGlassSurface(cornerRadius: 12, tint: tint.opacity(0.22))
                .overlay(RoundedRectangle(cornerRadius: 12).strokeBorder(tint.opacity(0.25), lineWidth: 1))
        } else {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 38, height: 38)
                .background(tint, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }
}
