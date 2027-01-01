// SPDX-License-Identifier: GPL-3.0-only
//
//  FontsHubView.swift
//  Samae
//
//  One place for every font, clock-font and keyboard-font surface. The Tools
//  tab links here instead of repeating each font tool as its own row.
//

import SwiftUI

struct FontsHubView: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    var body: some View {
        List {
            Section {
                SamaeTabHero(
                    icon: "textformat", tint: .purple,
                    title: L("Fonts"),
                    detail: L("Store, system fonts, packs, the Lock Screen clock and the keyboard in one place"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: model.isTerminusUser)

            Section {
                NavigationLink {
                    SamaeFontStoreView()
                } label: {
                    ToolRow(icon: "square.grid.2x2.fill", tint: .green,
                            title: L("Font Store"),
                            detail: L("Preview and apply F0nt-Store system-font packs"))
                }
            } header: {
                Text(L("Font Store"))
            } footer: {
                Text(L("F0nt-Store is the built-in default source. Change or add font-store sources in Settings → Sources."))
            }
            .themedCard()

            Section {
                NavigationLink {
                    SamaeTerminusSystemFontTool()
                } label: {
                    ToolRow(icon: "textformat", tint: .purple,
                            title: L("Font Overwrite"),
                            detail: L("Replace Regular, Chinese, Mono, Italic and Emoji fonts from local files or repositories"))
                }
                NavigationLink {
                    SamaeFontPacksTool()
                } label: {
                    ToolRow(icon: "shippingbox.fill", tint: .green,
                            title: L("System Font Packs"),
                            detail: L("Apply ZIP packs, matching font files, emoji, re-apply the keyboard and restore originals"))
                }
                NavigationLink {
                    SamaeTerminusLockScreenClockTool()
                } label: {
                    ToolRow(icon: "clock.fill", tint: .orange,
                            title: L("Lock Screen Clock Font"),
                            detail: L("Replace the Lock Screen clock digits with an imported font"))
                }
            } header: {
                Text(L("System Fonts"))
            } footer: {
                Text(L("A Regular font also updates the status-bar battery font (light and bold weights) and the Lock Screen clock unless the pack supplies those files. Changes revert after a reboot."))
            }
            .themedCard()

            Section {
                NavigationLink {
                    SamaeTerminusKeyboardSkinTool()
                } label: {
                    ToolRow(icon: "keyboard", tint: .teal,
                            title: L("Keyboard Skin"),
                            detail: L("Recolor the WeType keyboard, replace keys and import skin packs"))
                }
            } header: {
                Text(L("Keyboard"))
            } footer: {
                Text(L("System keyboard fonts are replaced from System Font Packs; this section controls the WeType keyboard's artwork and colors."))
            }
            .themedCard()
        }
        .navigationTitle(L("Fonts"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
    }
}
