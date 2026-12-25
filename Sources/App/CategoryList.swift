// SPDX-License-Identifier: GPL-3.0-only
//
//  CategoryList.swift
//  A modern, themed, searchable list shared by the Apps and Themes tabs.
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
    let searchPrompt: String
    var heroIcon: String? = nil
    var heroTint: Color = .accentColor
    var heroSubtitleKey: String = ""
    let entries: [SamaeToolEntry]

    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var query = ""

    private var filtered: [SamaeToolEntry] {
        guard !query.isEmpty else { return entries }
        return entries.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.detail.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        List {
            if query.isEmpty, let heroIcon {
                Section {
                    HStack(spacing: 14) {
                        Image(systemName: heroIcon)
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundStyle(heroTint)
                            .frame(width: 56, height: 56)
                            .samaeGlassSurface(cornerRadius: 16, tint: heroTint.opacity(0.35))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(L(titleKey)).font(.title2.weight(.bold))
                            if !heroSubtitleKey.isEmpty {
                                Text(L(heroSubtitleKey)).font(.caption).foregroundStyle(.secondary)
                            }
                        }
                        Spacer(minLength: 0)
                    }
                    .padding(.vertical, 6)
                }
                .listRowBackground(Color.clear)
            }

            Section {
                ForEach(filtered) { entry in
                    NavigationLink { entry.destination } label: {
                        ToolRow(icon: entry.icon, tint: entry.tint, title: entry.title, detail: entry.detail)
                    }
                    .themedCard()
                }
                if filtered.isEmpty {
                    Text(L("Nothing matches your search."))
                        .foregroundStyle(.secondary)
                        .themedCard()
                }
            }
        }
        .navigationTitle(L(titleKey))
        .themedScreenBackground(themeID)
        .toolbarBackground(.visible, for: .navigationBar)
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: L(searchPrompt))
    }
}
