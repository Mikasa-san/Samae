// SPDX-License-Identifier: GPL-3.0-only
//
//  RootView.swift
//  Samae root: Tools / Backups / Settings tabs, first-run welcome.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage("Samae.acceptedWelcome.v2") private var acceptedWelcome = false
    @AppStorage("Samae.lastSeenVersion") private var lastSeenVersion = ""
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(AppAppearance.key) private var appearance = AppAppearance.system.rawValue
    @AppStorage(AppInterfaceSize.key) private var interfaceSize = AppInterfaceSize.medium
    @Environment(\.dynamicTypeSize) private var systemTextSize
    @Environment(\.scenePhase) private var scenePhase
    @State private var tab = 0

    var body: some View {
        ZStack {
            TabView(selection: $tab) {
                NavigationStack { ToolsView() }
                    .tabItem { Label(L("Tools"), systemImage: "slider.horizontal.3") }
                    .tag(0)
                NavigationStack { AppsView() }
                    .tabItem { Label(L("Apps"), systemImage: "square.grid.2x2.fill") }
                    .tag(1)
                NavigationStack { WallpapersHome() }
                    .tabItem { Label(L("Wallpapers"), systemImage: "photo.stack.fill") }
                    .tag(2)
                NavigationStack { ThemesView() }
                    .tabItem { Label(L("Themes"), systemImage: "paintpalette.fill") }
                    .tag(3)
                NavigationStack { SettingsView() }
                    .tabItem { Label(L("Settings"), systemImage: "gearshape.fill") }
                    .tag(4)
            }
            .tint(AppThemeStore.theme(for: themeID).accent)
            .accentColor(AppThemeStore.theme(for: themeID).accent)

            // First-run / What's New is rendered inline, NOT as a modal sheet.
            // Under LiveContainer a presented sheet's button fires but the sheet
            // never dismisses (the tap registers, nothing happens), so drive it
            // from plain view state: flipping the flag removes the overlay.
            startupOverlay

            if model.isPreparingRespring {
                ZStack {
                    Color.black.ignoresSafeArea()
                    VStack(spacing: 16) {
                        ProgressView()
                            .controlSize(.large)
                            .tint(.white)
                        Text(L("Refreshing SpringBoard…"))
                            .font(.headline)
                            .foregroundStyle(.white)
                    }
                }
                .transition(.opacity)
                .zIndex(2)
            }
        }
        .preferredColorScheme((AppAppearance(rawValue: appearance) ?? .system).colorScheme)
        .environment(\.samaeInterfaceSize, interfaceSize)
        .environment(\.dynamicTypeSize, interfaceSize.textSize(relativeTo: systemTextSize))
        .task { await model.bootstrap() }
        .task { await AppSourceManager.shared.checkIfDue() }
        .fullScreenCover(isPresented: $model.isRespringing) {
            NeoSpringView()
        }
        .onAppear {
            if RespringBridge.consumePending() {
                model.respring()
            }
            model.resumeTerminusAfterRespring()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                model.resumeTerminusAfterRespring()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .samaeTriggerRespring)) { _ in
            _ = RespringBridge.consumePending()
            model.respring()
        }
    }

    @ViewBuilder private var startupOverlay: some View {
        if !acceptedWelcome {
            WelcomeView {
                acceptedWelcome = true
                lastSeenVersion = WhatsNew.currentSeenID
            }
            .transition(.opacity)
            .zIndex(1)
        } else if let release = WhatsNew.currentRelease, lastSeenVersion != release.seenID {
            NavigationStack {
                WhatsNewView(release: release) { lastSeenVersion = release.seenID }
            }
            .transition(.opacity)
            .zIndex(1)
        }
    }
}

/// App icon rendered as a small rounded logo for headers.
struct BrandMark: View {
    var size: CGFloat = 44
    var body: some View {
        Image("AppMark")
            .resizable()
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: size * 0.22, style: .continuous))
            .accessibilityHidden(true)
    }
}
