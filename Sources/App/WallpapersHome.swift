// SPDX-License-Identifier: GPL-3.0-only
//
//  InstalledWallpapersView.swift  (hub)
//  The Wallpapers tab home. Links to the vendored Samae Studio suite:
//  Studio (create), Vault (your packs), Cloud (gallery), Installed (device),
//  Import (.tendies), System (PosterBoard status).
//

import SwiftUI

struct WallpapersHome: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "photo.stack.fill", tint: .cyan, title: L("Wallpapers"), detail: L("Create, download & manage depth wallpapers"))
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets())

            Section {
                NavigationLink { StudioHomeView() } label: {
                    row("wand.and.stars", .pink, L("Studio"), L("Create depth, morph & video wallpapers"))
                }
                NavigationLink { CloudGalleryView() } label: {
                    row("cloud.fill", .teal, L("Cloud"), L("Download wallpapers from the online gallery"))
                }
                NavigationLink { PosterTool() } label: {
                    row("square.and.arrow.down.fill", .blue, L("Import"), L("Browse the catalogue or import .tendies packs"))
                }
            } header: { Text(L("Create & Discover")) }
            .themedCard()

            Section {
                NavigationLink { VaultView() } label: {
                    row("sparkles.rectangle.stack.fill", .purple, L("Vault"), L("Your created wallpaper packs"))
                }
                NavigationLink { InstalledWallpapersView() } label: {
                    row("square.stack.3d.up.fill", .indigo, L("Installed"), L("Every wallpaper on your device, with delete"))
                }
                NavigationLink { CarPlayWallpaperTool() } label: {
                    row("car.fill", .blue, L("CarPlay"), L("Replace the CarPlay wallpapers"))
                }
                NavigationLink { SystemStatusView() } label: {
                    row("cpu", .gray, L("System"), L("PosterBoard status & maintenance"))
                }
            } header: { Text(L("Manage Wallpapers")) }
            .themedCard()
        }
        .navigationTitle(L("Wallpapers"))
        .themedScreenBackground(themeID)
    }

    @ViewBuilder private func row(_ icon: String, _ tint: Color, _ title: String, _ detail: String) -> some View {
        ToolRow(icon: icon, tint: tint, title: title, detail: detail)
    }
}
