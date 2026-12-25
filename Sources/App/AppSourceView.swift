// SPDX-License-Identifier: GPL-3.0-only
//
//  AppSourceView.swift
//  App Source & Updates — subscribe Samae to a signing-tool repo (Feather /
//  SideStore / AltStore / ESign / TrollApps) and check that repo for updates.
//  Lives in Settings (moved out of the Wallpapers System page).
//

import SwiftUI

struct AppSourceView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var appSource = AppSourceManager.shared
    @State private var showCustomRepoField = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 10) {
                    Text(L("1-Tap Add to Signing Tool"))
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(SigningClientTarget.allCases) { client in
                                Button {
                                    appSource.openInSigningClient(client) { copiedURL in
                                        alertTitle = L("Source URL Copied")
                                        alertMessage = L("Copied source URL:\n\(copiedURL)\n\nOpen \(client.displayName) -> Sources -> Paste to subscribe for automatic updates.")
                                        showAlert = true
                                    }
                                } label: {
                                    HStack(spacing: 6) {
                                        Image(systemName: client.symbolName).font(.system(size: 12, weight: .bold))
                                        Text(client.displayName).font(.system(size: 13, weight: .semibold))
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(Color.accentColor.opacity(0.14), in: Capsule())
                                    .foregroundStyle(Color.accentColor)
                                }
                                .buttonStyle(SamaeTapButtonStyle())
                            }
                        }
                    }
                }
                .padding(.vertical, 4)

                Button {
                    let copied = appSource.copyRepoURL(esignFormat: false)
                    alertTitle = L("Copied Universal Source URL")
                    alertMessage = L("Copied to clipboard:\n\(copied)\n\nCompatible with Feather, SideStore, AltStore, TrollApps, and LiveContainer.")
                    showAlert = true
                } label: {
                    VStack(alignment: .leading, spacing: 3) {
                        Label(L("Copy Feather / SideStore / AltStore URL"), systemImage: "doc.on.doc.fill")
                            .font(.subheadline.weight(.medium))
                        Text(appSource.activeAltStoreRepoURL)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundStyle(.secondary).lineLimit(1).truncationMode(.middle)
                    }
                }

                Button {
                    let copied = appSource.copyRepoURL(esignFormat: true)
                    alertTitle = L("Copied ESign Source URL")
                    alertMessage = L("Copied to clipboard:\n\(copied)\n\nPaste inside ESign -> App Source -> Add Source.")
                    showAlert = true
                } label: {
                    VStack(alignment: .leading, spacing: 3) {
                        Label(L("Copy ESign Dedicated Source URL"), systemImage: "doc.on.clipboard")
                            .font(.subheadline.weight(.medium))
                        Text(appSource.activeESignRepoURL)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundStyle(.secondary).lineLimit(1).truncationMode(.middle)
                    }
                }
            } header: {
                Text(L("App Source"))
            } footer: {
                Text(L("Subscribe in Feather, SideStore, AltStore, or ESign to receive 1-tap in-place updates while keeping all Vault wallpapers."))
            }

            Section {
                Button {
                    appSource.checkForUpdates()
                } label: {
                    HStack(spacing: 8) {
                        if appSource.isCheckingUpdate {
                            ProgressView().controlSize(.small)
                        } else {
                            Image(systemName: appSource.hasNewerUpdate ? "arrow.down.circle.fill" : "arrow.clockwise.circle.fill")
                                .foregroundStyle(appSource.hasNewerUpdate ? .green : Color.accentColor)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(appSource.isCheckingUpdate
                                 ? L("Checking app source for updates…")
                                 : L("Check for Updates (Current v\(SamaeDevice.appVersion))"))
                                .font(.subheadline.weight(.medium))
                            if !appSource.lastCheckStatus.isEmpty {
                                Text(appSource.lastCheckStatus)
                                    .font(.caption)
                                    .foregroundStyle(appSource.hasNewerUpdate ? .green : .secondary)
                            }
                        }
                    }
                }
                .disabled(appSource.isCheckingUpdate)

                if let latest = appSource.latestRelease, appSource.hasNewerUpdate {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("v\(latest.version)").font(.subheadline.weight(.bold)).foregroundStyle(.green)
                            if latest.sizeBytes > 0 {
                                Text(ByteCountFormatter.string(fromByteCount: latest.sizeBytes, countStyle: .file))
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            if let dlURL = URL(string: latest.downloadURL), !latest.downloadURL.isEmpty {
                                Link(destination: dlURL) {
                                    Label(L("Download IPA"), systemImage: "arrow.down.to.line.circle.fill")
                                        .font(.caption.weight(.bold))
                                        .padding(.horizontal, 10).padding(.vertical, 5)
                                        .background(Color.green.opacity(0.16), in: Capsule())
                                        .foregroundStyle(.green)
                                }
                            }
                        }
                        if !latest.changelog.isEmpty {
                            Text(latest.changelog).font(.caption).foregroundStyle(.secondary).lineLimit(6)
                        }
                    }
                    .padding(.vertical, 4)
                }
            } header: {
                Text(L("Updates"))
            }

            Section {
                DisclosureGroup(L("Advanced: Custom GitHub Repo"), isExpanded: $showCustomRepoField) {
                    VStack(alignment: .leading, spacing: 8) {
                        TextField("Mikasa-san/Samae", text: $appSource.repoSlug)
                            .font(.system(.caption, design: .monospaced))
                            .textInputAutocapitalization(.never).autocorrectionDisabled()
                        SecureField(L("Private Repo GitHub Token (Optional)"), text: $appSource.githubToken)
                            .font(.system(.caption, design: .monospaced))
                            .textInputAutocapitalization(.never).autocorrectionDisabled()
                        if !appSource.githubToken.isEmpty {
                            HStack {
                                Text(L("Direct auth enabled for the Samae repo")).font(.caption2).foregroundStyle(.green)
                                Spacer()
                                Button(L("Clear Token")) { appSource.githubToken = "" }.font(.caption2)
                            }
                        }
                        if appSource.repoSlug != AppSourceManager.defaultRepoSlug {
                            Button(L("Reset to Official Repo")) {
                                appSource.repoSlug = AppSourceManager.defaultRepoSlug
                            }.font(.caption)
                        }
                    }
                    .padding(.top, 4)
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
        .navigationTitle(L("App Source"))
        .themedScreenBackground(themeID)
        .alert(alertTitle, isPresented: $showAlert) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }
}
