// SPDX-License-Identifier: GPL-3.0-only
//
//  AboutView.swift
//  Credits & Diagnostics pages (the About screen was merged into Settings).
//

import SwiftUI

// MARK: - Credits (separate page, like GestaltX)

struct CreditsView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    private struct Project: Identifiable {
        var id: String { url }
        let name: String
        let license: String
        let url: String
    }
    private struct Contributor: Identifiable {
        var id: String { login }
        let login: String
        let name: String
        let projects: [Project]

        var profileURL: URL { URL(string: "https://github.com/\(login)")! }
        var avatarURL: URL { URL(string: "https://github.com/\(login).png?size=128")! }
    }

    private let contributors: [Contributor] = [
        .init(login: "huami1314", name: "huami1314", projects: [
            .init(name: "Facet", license: "GPL-3.0", url: "https://github.com/huami1314/Facet"),
            .init(name: "GestaltX", license: "GPL-3.0", url: "https://github.com/huami1314/GestaltX"),
            .init(name: "Camlo", license: "GPL-3.0", url: "https://github.com/huami1314/Camlo"),
            .init(name: "WCLab", license: "GPL-3.0", url: "https://github.com/huami1314/WCLab")
        ]),
        .init(login: "lostfnm", name: "Simon Münch", projects: [
            .init(name: "hotd0g / Splork (fork)", license: "GPL-3.0", url: "https://github.com/lostfnm/hotd0g")
        ]),
        .init(login: "0xjohnny", name: "0xjohnny", projects: [
            .init(name: "Terminus", license: "GPL-3.0", url: "https://github.com/0xjohnny")
        ]),
        .init(login: "ecc521", name: "ecc521", projects: [
            .init(name: "Terminus", license: "GPL-3.0", url: "https://github.com/ecc521")
        ]),
        .init(login: "rooootdev", name: "roooot / ruter", projects: [
            .init(name: "blobswap", license: "GPL-3.0", url: "https://github.com/rooootdev/blobswap"),
            .init(name: "NeoSpring", license: "GPL-3.0", url: "https://github.com/rooootdev/neospring")
        ]),
        .init(login: "neonmodder123", name: "neonmodder123", projects: [
            .init(name: "NeoSpring", license: "GPL-3.0", url: "https://github.com/rooootdev/neospring")
        ]),
        .init(login: "skadz108", name: "skadz108", projects: [
            .init(name: "NeoSpring", license: "GPL-3.0", url: "https://github.com/rooootdev/neospring")
        ]),
        .init(login: "Nouvborne", name: "Nouvborne", projects: [
            .init(name: "Ketamine", license: "GPL-3.0", url: "https://github.com/Nouvborne/Ketamine")
        ]),
        .init(login: "Mak5er", name: "Johnny Franks", projects: [
            .init(name: "AirCard-iOS", license: "MIT", url: "https://github.com/Mak5er/AirCard-iOS")
        ]),
        .init(login: "LinkPass888", name: "LinkPass888", projects: [
            .init(name: "AirBeep", license: "GPL-3.0", url: "https://github.com/LinkPass888/AirBeep")
        ]),
        .init(login: "leminlimez", name: "leminlimez", projects: [
            .init(name: "Nugget", license: "GPL-3.0", url: "https://github.com/leminlimez/Nugget")
        ]),
        .init(login: "GoldensHQ", name: "GoldensHQ", projects: [
            .init(name: "GoldenNugget", license: "AGPL-3.0", url: "https://github.com/GoldensHQ/GoldenNugget")
        ]),
        .init(login: "YiHoooong", name: "YiHoooong", projects: [
            .init(name: "AirliftSilence", license: "MIT", url: "https://github.com/YiHoooong/AirliftSilence")
        ]),
        .init(login: "forcequitOS", name: "Taj C", projects: [
            .init(name: "worse_query", license: "GPL-3.0", url: "https://github.com/forcequitOS/worse_query")
        ]),
        .init(login: "weichsel", name: "Thomas Zoechling", projects: [
            .init(name: "ZIPFoundation", license: "MIT", url: "https://github.com/weichsel/ZIPFoundation")
        ])
    ]

    private var orderedContributors: [Contributor] {
        contributors.sorted {
            if $0.projects.count != $1.projects.count { return $0.projects.count > $1.projects.count }
            return $0.login.localizedCaseInsensitiveCompare($1.login) == .orderedAscending
        }
    }

    private func contributorAvatar(_ contributor: Contributor) -> some View {
        AsyncImage(url: contributor.avatarURL) { phase in
            if let image = phase.image {
                image.resizable().scaledToFill()
            } else {
                SamaeIconBadge(icon: "person.crop.circle.fill", tint: .blue, size: 48)
            }
        }
        .frame(width: 48, height: 48)
        .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
        .overlay { RoundedRectangle(cornerRadius: 15).strokeBorder(Color.primary.opacity(0.12), lineWidth: 1) }
        .accessibilityHidden(true)
    }

    var body: some View {
        List {
            Section(L("License")) {
                Text("GNU GPL v3")
                Text(L("Samae is released under the GNU GPL v3. Source is available in the repository above."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .themedCard()

            ForEach(orderedContributors) { contributor in
                Section {
                    Link(destination: contributor.profileURL) {
                        HStack(spacing: 12) {
                            contributorAvatar(contributor)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(contributor.name).font(.headline).foregroundStyle(.primary)
                                Text("@\(contributor.login)").font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 4)
                            Image(systemName: "arrow.up.right").font(.caption.weight(.semibold))
                        }
                        .padding(.vertical, 4)
                    }
                    ForEach(contributor.projects) { project in
                        Link(destination: URL(string: project.url)!) {
                            HStack(spacing: 12) {
                                SamaeIconBadge(icon: "chevron.left.forwardslash.chevron.right", tint: AppThemeStore.theme(for: themeID).accent, size: 32)
                                Text(project.name).foregroundStyle(.primary)
                                Spacer(minLength: 8)
                                if !project.license.isEmpty {
                                    Text(project.license).font(.caption).foregroundStyle(.secondary)
                                }
                                Image(systemName: "arrow.up.right").font(.caption2).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .themedCard()
            }

            Section {
                Text(L("NeoSpring respring is a WebKit-based technique. It is not a jailbreak and does not modify system binaries."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .themedCard()
        }
        .navigationTitle(L("Credits & Licenses"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
    }
}

// MARK: - Diagnostics

struct DiagnosticsView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var model: AppModel
    @EnvironmentObject private var springboard: SpringBoardModel
    @EnvironmentObject private var statusBar: StatusBarModel
    @State private var text = ""
    @State private var running = false
    @State private var copied = false

    var body: some View {
        List {
            Section {
                Button {
                    Task { await run() }
                } label: {
                    HStack {
                        Label(L("Run diagnostics"), systemImage: "play.circle")
                        Spacer()
                        if running { ProgressView() }
                    }
                }
                .disabled(running)
            }
            .themedCard()
            if !text.isEmpty {
                Section {
                    Text(text)
                        .font(.caption2.monospaced())
                        .textSelection(.enabled)
                    Button {
                        UIPasteboard.general.string = text
                        copied = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
                    } label: {
                        Label(copied ? L("Copied") : L("Copy"), systemImage: copied ? "checkmark" : "doc.on.doc")
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("Diagnostics"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
    }

    private func run() async {
        running = true
        await model.runDiagnostics()
        await springboard.runDiagnostics()
        await statusBar.runDiagnostics()
        let tone = await Task.detached { ToneStore.shared.diagnostics() }.value
        text = [
            "# Wallet", model.diagnostics,
            "\n# SpringBoard", springboard.diagnostics,
            "\n# Status Bar", statusBar.diagnostics,
            "\n# Call Tones", tone,
        ].joined(separator: "\n")
        running = false
    }
}
