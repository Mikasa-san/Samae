// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI

enum WhatsNew {
    struct Highlight: Decodable, Identifiable {
        let icon: String
        let title: String
        let detail: String

        var id: String { title }
    }

    struct Release: Decodable, Identifiable {
        let version: String
        let revision: Int?
        let date: String?
        let notes: String?
        let items: [Highlight]?

        var id: String { version }
        var seenID: String {
            guard let revision else { return version }
            return "\(version).notes.\(revision)"
        }
        var title: String { String(format: L("Version %@"), version) }
    }

    private struct Changelog: Decodable {
        let versions: [Release]
    }

    static let releases: [Release] = {
        guard let url = Bundle.main.url(forResource: "changelog", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let changelog = try? JSONDecoder().decode(Changelog.self, from: data)
        else { return [] }
        return changelog.versions
    }()

    static var currentRelease: Release? {
        releases.first { $0.version == Brand.version }
    }

    static var currentSeenID: String { currentRelease?.seenID ?? Brand.version }
}

struct WhatsNewView: View {
    let release: WhatsNew.Release
    var onContinue: (() -> Void)? = nil

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "sparkles", tint: .blue, title: L("What’s New"),
                             detail: release.title, showsBrandMark: true)
            }
            .samaeBannerRow()

            if let items = release.items, !items.isEmpty {
                Section {
                    ForEach(items) { item in
                        ToolRow(icon: item.icon, tint: .accentColor, title: L(item.title), detail: L(item.detail))
                    }
                } header: {
                    Text(L("Highlights"))
                }
                .themedCard()
            }

            if let notes = release.notes {
                Section {
                    NavigationLink {
                        ReleaseNotesView(release: release, notes: notes)
                    } label: {
                        ToolRow(icon: "doc.text", tint: .indigo, title: L("Full release notes"),
                                detail: release.title)
                    }
                }
                .themedCard()
            }

            if onContinue == nil {
                let earlierReleases = WhatsNew.releases.filter { $0.version != release.version && $0.notes != nil }
                if !earlierReleases.isEmpty {
                    Section(L("Release history")) {
                        ForEach(earlierReleases) { earlier in
                            if let notes = earlier.notes {
                                NavigationLink {
                                    ReleaseNotesView(release: earlier, notes: notes)
                                } label: {
                                    ToolRow(icon: "clock", tint: .purple, title: earlier.title,
                                            detail: earlier.date ?? "")
                                }
                            }
                        }
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle(L("What’s New"))
        .navigationBarTitleDisplayMode(.inline)
        .samaeScreen()
        .safeAreaInset(edge: .bottom) {
            if let onContinue {
                Button(action: onContinue) {
                    Text(L("Continue"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(.bar)
            }
        }
    }
}

private struct ReleaseNotesView: View {
    let release: WhatsNew.Release
    let notes: String

    private struct NoteSection {
        let title: String?
        var lines: [String] = []
    }

    // The bundled notes use Markdown headings and lists.
    private var sections: [NoteSection] {
        var groups: [NoteSection] = []
        for rawLine in notes.split(whereSeparator: \.isNewline) {
            let line = rawLine.trimmingCharacters(in: .whitespaces)
            if line.isEmpty || line.hasPrefix("# ") { continue }
            if line.hasPrefix("## ") {
                groups.append(NoteSection(title: String(line.dropFirst(3))))
            } else {
                if groups.isEmpty { groups.append(NoteSection(title: nil)) }
                groups[groups.count - 1].lines.append(line)
            }
        }
        return groups.filter { !$0.lines.isEmpty }
    }

    var body: some View {
        let groups = sections
        return List {
            ForEach(groups.indices, id: \.self) { index in
                let group = groups[index]
                Section {
                    ForEach(group.lines.indices, id: \.self) { lineIndex in
                        let line = group.lines[lineIndex]
                        if line.hasPrefix("- ") {
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Text("•").accessibilityHidden(true)
                                Text(.init(String(line.dropFirst(2))))
                            }
                            .padding(.vertical, 3)
                        } else {
                            Text(.init(line))
                                .padding(.vertical, 3)
                        }
                    }
                } header: {
                    if let title = group.title { Text(title) }
                }
                .themedCard()
            }
        }
        .navigationTitle(release.title)
        .navigationBarTitleDisplayMode(.inline)
        .samaeScreen()
    }
}
