// SPDX-License-Identifier: GPL-3.0-only
//
//  ThemesView.swift
//  Themes tab: icon, passcode and dialer artwork.
//

import SwiftUI

struct ThemesView: View {
    @EnvironmentObject private var model: AppModel

    var body: some View {
        SamaeCategoryList(
            titleKey: "Themes",
            heroIcon: "paintpalette.fill",
            heroTint: .pink,
            heroSubtitleKey: "Icon, passcode & dialer artwork",
            entries: [
                SamaeToolEntry(icon: "app.badge.checkmark", tint: .pink,
                    title: L("Icon Themes"), detail: L("App icons, SnowBoard themes, real icons and Home Screen presets"),
                    destination: AnyView(IconThemeTool())),
                SamaeToolEntry(icon: "circle.grid.3x3.fill", tint: .purple,
                    title: L("Passcode Theme"), detail: L("Customize system passcode key artwork"),
                    destination: AnyView(LockScreenTool(refreshSpringBoard: { model.respring() }))),
                SamaeToolEntry(icon: "circle.grid.cross.fill", tint: .green,
                    title: L("Dialer Theme"), detail: L("Replace the Phone dialpad key artwork"),
                    destination: AnyView(DialerThemeTool())),
                SamaeToolEntry(icon: "creditcard.fill", tint: .green,
                    title: L("Wallet Card Face"), detail: L("Replace Wallet pass artwork"),
                    destination: AnyView(WalletCardTool())),
            ])
    }
}
