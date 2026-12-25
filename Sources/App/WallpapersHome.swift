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
                HStack(spacing: 14) {
                    Image(systemName: "photo.stack.fill")
                        .font(.system(size: 26, weight: .semibold))
                        .foregroundStyle(.cyan)
                        .frame(width: 56, height: 56)
                        .samaeGlassSurface(cornerRadius: 16, tint: Color.cyan.opacity(0.35))
                    VStack(alignment: .leading, spacing: 3) {
                        Text(L("Wallpapers")).font(.title2.weight(.bold))
                        Text(L("Create, download & manage depth wallpapers")).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 0)
                }
                .padding(.vertical, 6)
            }
            .listRowBackground(Color.clear)

            Section {
                NavigationLink { StudioHomeView(selectedTab: .constant(0)) } label: {
                    row("wand.and.stars", .pink, L("Studio"), L("Create depth, morph & video wallpapers"))
                }
                NavigationLink { VaultView() } label: {
                    row("sparkles.rectangle.stack.fill", .purple, L("Vault"), L("Your created wallpaper packs"))
                }
                NavigationLink { CloudGalleryView() } label: {
                    row("cloud.fill", .teal, L("Cloud"), L("Download wallpapers from the online gallery"))
                }
                NavigationLink { InstalledWallpapersView() } label: {
                    row("square.stack.3d.up.fill", .indigo, L("Installed"), L("Every wallpaper on your device, with delete"))
                }
                NavigationLink { PosterTool() } label: {
                    row("square.and.arrow.down.fill", .blue, L("Import"), L("Browse the catalogue or import .tendies packs"))
                }
                NavigationLink { CarPlayWallpaperTool() } label: {
                    row("car.fill", .blue, L("CarPlay"), L("Replace the CarPlay wallpapers"))
                }
                NavigationLink { SystemStatusView() } label: {
                    row("cpu", .gray, L("System"), L("PosterBoard status & maintenance"))
                }
            }
            .themedCard()
        }
        .navigationTitle(L("Wallpapers"))
        .themedScreenBackground(themeID)
    }

    @ViewBuilder private func row(_ icon: String, _ tint: Color, _ title: String, _ detail: String) -> some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: icon).foregroundStyle(.white)
                .frame(width: 30, height: 30)
                .background(tint)
                .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
        }
    }
}
