// SPDX-License-Identifier: GPL-3.0-only
//
//  SystemStatusView.swift
//  Samae — Wallpapers › System
//
//  Samae locates the PosterBoard container automatically (Spark), so there is
//  no manual bridge configuration. This page keeps the Launch PosterBoard and
//  Respring actions plus gallery maintenance. App Source, Updates and Credits
//  live in Samae Settings.
//

import SwiftUI

struct SystemStatusView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var bridge = PosterBoardBridge.shared

    @State private var confirmResetTarget: PBExtensionTarget?
    @State private var confirmCleanSamaeOnly = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    var body: some View {
        List {
            Section {
                Button {
                    SamaeShare.openPosterBoardApp()
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "arrow.up.forward.app.fill", tint: .blue); Text(L("Launch PosterBoard (Then Swipe Up to Close)")).foregroundStyle(.primary) }
                }
                Button {
                    bridge.triggerRespring()
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "bolt.horizontal.circle.fill", tint: .orange); Text(L("Respring Device to Reload Gallery")).foregroundStyle(.primary) }
                }
            } header: {
                Text(L("PosterBoard"))
            } footer: {
                Text(L("Samae locates the PosterBoard container automatically. Launch PosterBoard once (then swipe it away) if a newly installed wallpaper hasn't appeared, or respring to reload the gallery."))
            }
            .themedCard()

            Section {
                NavigationLink {
                    InstalledWallpapersView()
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "iphone.badge.checkmark", tint: .indigo); Text(L("Installed Lock Screens Manager")).foregroundStyle(.primary) }
                }

                Button {
                    let res = bridge.refreshGalleryCacheNonDestructive()
                    SamaeHaptics.notify(res.0 ? .success : .error)
                    alertTitle = res.0 ? L("Gallery Cache Refreshed") : L("Action Failed")
                    alertMessage = res.1
                    showAlert = true
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "arrow.triangle.2.circlepath", tint: .teal); Text(L("Refresh Gallery Cache (Non-Destructive)")).foregroundStyle(.primary) }
                }

                Button {
                    confirmCleanSamaeOnly = true
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "sparkles.square.filled.on.square", tint: .orange); Text(L("Remove Samae-Injected Wallpapers Only")).foregroundStyle(.primary) }
                }

                Menu {
                    ForEach(PBExtensionTarget.allCases) { target in
                        Button(role: .destructive) { confirmResetTarget = target } label: {
                            Text(target.displayName)
                        }
                    }
                } label: {
                    Label(L("Reset Extension Descriptors…"), systemImage: "trash.slash").foregroundStyle(.red)
                }
            } header: {
                Text(L("Gallery Maintenance & Cleanup"))
            } footer: {
                Text(L("Installed Lock Screens Manager previews .atx snapshots & CAML layers for precise removal. Samae-only cleanup removes tracked Samae descriptors without touching stock wallpapers."))
            }
            .themedCard()
        }
        .navigationTitle(L("PosterBoard Status"))
        .themedScreenBackground(themeID)
        .confirmationDialog(
            L("Remove Samae Wallpapers?"),
            isPresented: $confirmCleanSamaeOnly,
            titleVisibility: .visible
        ) {
            Button(L("Clean Samae Wallpapers"), role: .destructive) {
                let res = bridge.removeSamaeInjectedDescriptorsOnly()
                if let err = res.1 {
                    SamaeHaptics.notify(.error)
                    alertTitle = L("Cleanup Failed"); alertMessage = err
                } else {
                    SamaeHaptics.notify(.success)
                    alertTitle = L("Cleanup Complete")
                    alertMessage = L("Removed \(res.0) Samae descriptor(s) and refreshed gallery cache.")
                }
                showAlert = true
            }
            Button(L("Cancel"), role: .cancel) {}
        }
        .confirmationDialog(
            L("Reset Extension Directory"),
            isPresented: Binding(get: { confirmResetTarget != nil }, set: { if !$0 { confirmResetTarget = nil } }),
            titleVisibility: .visible
        ) {
            if let target = confirmResetTarget {
                Button(L("Reset \(target.displayName)"), role: .destructive) {
                    let res = bridge.resetExtensionDescriptors(for: target)
                    confirmResetTarget = nil
                    SamaeHaptics.notify(res.0 ? .success : .error)
                    alertTitle = res.0 ? L("Directory Reset") : L("Reset Failed")
                    alertMessage = res.0
                        ? L("Custom descriptors cleared. Reopen PosterBoard or reboot to restore stock defaults.")
                        : res.1
                    showAlert = true
                }
            }
            Button(L("Cancel"), role: .cancel) { confirmResetTarget = nil }
        } message: {
            Text(L("Clears all descriptor folders in the selected PosterBoard extension."))
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }
}
