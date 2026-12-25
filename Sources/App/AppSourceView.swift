// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI

struct AppSourceView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var appSource = AppSourceManager.shared
    @State private var showCustomRepoField = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    private var accent: Color { AppThemeStore.theme(for: themeID).accent }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "shippingbox.fill", tint: accent,
                             title: L("App Source"), detail: L("Subscribe to Samae and receive updates"))
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets())

            Section {
                HStack(spacing: 12) {
                    BrandMark(size: 48)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(Brand.name).font(.headline)
                        Text(String(format: L("Current version: %@"), SamaeDevice.appVersion))
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 0)
                }
                Button {
                    appSource.checkForUpdates()
                } label: {
                    HStack(spacing: 12) {
                        ToolRow(icon: appSource.hasNewerUpdate ? "arrow.down.circle.fill" : "arrow.clockwise",
                                tint: appSource.hasNewerUpdate ? .green : accent,
                                title: L("Check for updates"),
                                detail: appSource.lastCheckStatus.isEmpty ? L("Check the selected source") : appSource.lastCheckStatus)
                        if appSource.isCheckingUpdate { ProgressView().controlSize(.small) }
                    }
                }
                .disabled(appSource.isCheckingUpdate)

                if let latest = appSource.latestRelease, appSource.hasNewerUpdate {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("v\(latest.version)").font(.title2.weight(.bold))
                        if latest.sizeBytes > 0 {
                            Text(ByteCountFormatter.string(fromByteCount: latest.sizeBytes, countStyle: .file))
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        if !latest.changelog.isEmpty {
                            Text(latest.changelog).font(.subheadline).foregroundStyle(.secondary)
                        }
                        if let url = URL(string: latest.downloadURL), url.scheme == "https", url.host != nil {
                            Link(destination: url) {
                                Label(L("Download IPA"), systemImage: "arrow.down.to.line")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(SamaeActionStyle(prominent: true))
                        }
                    }
                    .padding(.vertical, 4)
                }
            } header: { Text(L("Updates")) }
            .themedCard()

            Section {
                ForEach(SigningClientTarget.allCases) { client in
                    Button {
                        appSource.openInSigningClient(client) { copiedURL in
                            alertTitle = L("Source URL Copied")
                            alertMessage = copiedURL + "\n\n" + L("Open your signing app and paste the URL in Sources.")
                            showAlert = true
                        }
                    } label: {
                        HStack {
                            ToolRow(icon: client.symbolName, tint: accent, title: client.displayName,
                                    detail: client.usesESignFormat ? L("ESign source") : L("Universal source"))
                            Image(systemName: "arrow.up.right").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                        }
                    }
                }
            } header: { Text(L("1-Tap Add to Signing Tool")) }
            .themedCard()

            Section {
                sourceRow(title: L("Universal source"), icon: "link", url: appSource.activeAltStoreRepoURL, esign: false)
                sourceRow(title: L("ESign source"), icon: "signature", url: appSource.activeESignRepoURL, esign: true)
            } header: { Text(L("Source URLs")) }
            .themedCard()

            Section {
                DisclosureGroup(L("Advanced: Custom GitHub Repo"), isExpanded: $showCustomRepoField) {
                    VStack(alignment: .leading, spacing: 12) {
                        TextField(AppSourceManager.defaultRepoSlug, text: $appSource.repoSlug)
                            .font(.system(.subheadline, design: .monospaced))
                            .textInputAutocapitalization(.never).autocorrectionDisabled()
                            .padding(12).samaePanel(12)
                        SecureField(L("Private Repo GitHub Token (Optional)"), text: $appSource.githubToken)
                            .textInputAutocapitalization(.never).autocorrectionDisabled()
                            .padding(12).samaePanel(12)
                        if !appSource.githubToken.isEmpty {
                            Button(L("Clear Token"), role: .destructive) { appSource.githubToken = "" }
                                .buttonStyle(SamaeActionStyle())
                        }
                        if appSource.repoSlug != AppSourceManager.defaultRepoSlug {
                            Button(L("Reset to Official Repo")) { appSource.repoSlug = AppSourceManager.defaultRepoSlug }
                                .buttonStyle(SamaeActionStyle())
                        }
                    }
                    .padding(.vertical, 8)
                }
            } header: { Text(L("Repository")) }
            .themedCard()
        }
        .navigationTitle(L("App Source"))
        .themedScreenBackground(themeID)
        .alert(alertTitle, isPresented: $showAlert) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }

    private func sourceRow(title: String, icon: String, url: String, esign: Bool) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 12) {
                SamaeIconBadge(icon: icon, tint: accent)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.headline)
                    Text(url).font(.caption.monospaced()).foregroundStyle(.secondary)
                        .textSelection(.enabled)
                }
            }
            Button {
                _ = appSource.copyRepoURL(esignFormat: esign)
                alertTitle = L("Source URL Copied")
                alertMessage = url
                showAlert = true
            } label: {
                Label(L("Copy URL"), systemImage: "doc.on.doc")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle())
        }
        .padding(.vertical, 6)
    }
}
