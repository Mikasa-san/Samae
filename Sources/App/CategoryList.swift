// SPDX-License-Identifier: GPL-3.0-only
//
//  CategoryList.swift
//  A modern, themed list shared by the Apps and Themes tabs.
//

import SwiftUI

/// One navigable entry in a category list.
struct SamaeToolEntry: Identifiable {
    let id = UUID()
    let icon: String
    let tint: Color
    let title: String
    let detail: String
    let destination: AnyView
}

struct SamaeCategoryList: View {
    let titleKey: String
    var heroIcon: String? = nil
    var heroTint: Color = .accentColor
    var heroSubtitleKey: String = ""
    let entries: [SamaeToolEntry]

    @AppStorage(AppThemeStore.key) private var themeID = "default"
    var body: some View {
        List {
            if let heroIcon {
                Section {
                    SamaeTabHero(icon: heroIcon, tint: heroTint, title: L(titleKey), detail: L(heroSubtitleKey))
                }
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            }

            Section {
                ForEach(entries) { entry in
                    NavigationLink { entry.destination } label: {
                        ToolRow(icon: entry.icon, tint: entry.tint, title: entry.title, detail: entry.detail)
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle(L(titleKey))
        .themedScreenBackground(themeID)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}
