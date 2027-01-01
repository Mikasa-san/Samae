// SPDX-License-Identifier: GPL-3.0-only
//
//  BackupsView.swift
//  Originals backed up before each change, across tools.
//

import SwiftUI

struct BackupsView: View {
    @EnvironmentObject private var model: AppModel
    @EnvironmentObject private var springboard: SpringBoardModel
    @EnvironmentObject private var statusBar: StatusBarModel
    @EnvironmentObject private var tones: ToneModel
    @State private var confirmRestore: BackupEntry?
    @State private var confirmDelete: BackupEntry?
    @State private var persistentStorage = SamaePersistentBackups.isPersistent
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    private var systemBackupCount: Int {
        [statusBar.hasBackup, springboard.hasBackup(for: [.camera]),
         springboard.hasBackup(for: [.globalPreferences]), tones.hasBackup].filter { $0 }.count
    }

    var body: some View {
        List {
            if !model.backups.isEmpty || systemBackupCount > 0 {
                Section {
                    LabeledContent(L("Available backups"), value: "\(model.backups.count + systemBackupCount)")
                        .monospacedDigit()
                } footer: {
                    Text(L("Choose a saved original to restore it. Additional backups can be managed in the tools that created them."))
                }
                .themedCard()
            }

            if persistentStorage {
                Section {
                    LabeledContent(L("Location"), value: L("Persistent"))
                    Text(SamaePersistentBackups.rootURL.path)
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                } header: {
                    Text(L("Backup Storage"))
                } footer: {
                    Text(L("Backups are kept outside the app. Deleting and reinstalling Samae keeps them here."))
                }
                .themedCard()
            }
            if !model.backups.isEmpty {
                Section(L("Wallet Card Face")) {
                    ForEach(model.backups) { entry in
                        BackupRow(entry: entry) {
                            confirmRestore = entry
                        } onDelete: {
                            confirmDelete = entry
                        }
                    }
                }
                .themedCard()
            }

            if statusBar.hasBackup {
                Section(L("Status Bar")) {
                    Button {
                        Task { await statusBar.restoreOriginal() }
                    } label: {
                        ToolRow(icon: "cellularbars", tint: .blue, title: L("Restore original status bar"), detail: "")
                    }
                    .buttonStyle(.plain)
                    .disabled(statusBar.busy)
                }
                .themedCard()
            }

            if springboard.hasBackup(for: [.camera]) {
                Section(L("Camera")) {
                    Button {
                        Task { await springboard.restoreOriginal(domains: [.camera]) }
                    } label: {
                        ToolRow(icon: "camera.fill", tint: .teal, title: L("Restore original preferences"), detail: "")
                    }
                    .buttonStyle(.plain)
                    .disabled(springboard.busy)
                }
                .themedCard()
            }

            if springboard.hasBackup(for: [.globalPreferences]) {
                Section(L("System Tweaks")) {
                    Button {
                        Task { await springboard.restoreOriginal(domains: [.globalPreferences]) }
                    } label: {
                        ToolRow(icon: "switch.2", tint: .indigo, title: L("Restore original preferences"), detail: "")
                    }
                    .buttonStyle(.plain)
                    .disabled(springboard.busy)
                }
                .themedCard()
            }

            if tones.hasBackup {
                Section(L("Call Recording Tones")) {
                    Button {
                        Task { await tones.restore() }
                    } label: {
                        ToolRow(icon: "speaker.wave.2.fill", tint: .orange, title: L("Restore original tones"), detail: "")
                    }
                    .buttonStyle(.plain)
                    .disabled(tones.busy || tones.locked == true)
                }
                .themedCard()
            }

            if model.backups.isEmpty && systemBackupCount == 0 {
                ContentUnavailableView(L("No backups yet"), systemImage: "clock.arrow.circlepath",
                                       description: Text(L("Originals saved by supported tools will appear here.")))
                    .listRowBackground(Color.clear)
            }
        }
        .navigationTitle(L("Backups"))
        .themedScreenBackground(themeID)
        .task {
            if !SamaePersistentBackups.isPersistent {
                _ = await model.ensureAccessReady()
            }
            persistentStorage = await Task.detached(priority: .utility) {
                SamaePersistentBackups.prepare()
            }.value
            model.reloadBackups()
        }
        .confirmationDialog(L("Delete this backup?"), isPresented: Binding(
            get: { confirmDelete != nil },
            set: { if !$0 { confirmDelete = nil } }
        ), titleVisibility: .visible, presenting: confirmDelete) { entry in
            Button(L("Delete Backup"), role: .destructive) {
                model.deleteBackup(entry)
                confirmDelete = nil
            }
            Button(L("Cancel"), role: .cancel) { confirmDelete = nil }
        } message: { entry in
            Text(entry.cardName)
        }
        .confirmationDialog(L("Restore this card?"), isPresented: Binding(
            get: { confirmRestore != nil },
            set: { if !$0 { confirmRestore = nil } }
        ), titleVisibility: .visible) {
            Button(L("Restore")) {
                if let entry = confirmRestore { Task { await model.restore(entry) } }
                confirmRestore = nil
            }
            Button(L("Cancel"), role: .cancel) { confirmRestore = nil }
        } message: {
            Text(L("Puts the original pre-write artwork files back."))
        }
    }
}

struct BackupRow: View {
    let entry: BackupEntry
    let onRestore: () -> Void
    let onDelete: () -> Void
    @State private var artwork: UIImage?
    @State private var showingPreview = false

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 12))
        layout {
            HStack(spacing: 12) {
                Button {
                    showingPreview = true
                } label: {
                    if let artwork {
                        Image(uiImage: artwork)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 58, height: 40)
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                    } else {
                        SamaeIconBadge(icon: "creditcard", tint: .indigo, size: 42)
                            .frame(width: 58, height: 42)
                    }
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(L("Preview"))
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.cardName).font(.headline)
                    Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                    Text(String(format: L("%d files"), entry.fileCount))
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            Button(action: onRestore) {
                Label(L("Restore"), systemImage: "arrow.uturn.backward")
            }
            .buttonStyle(SamaeActionStyle())
        }
        .padding(.vertical, 5)
        .task(id: entry.id) {
            let selected = entry
            let preview = await Task.detached(priority: .utility) { () -> UIImage? in
                guard let bytes = CardStore.shared.backupArtwork(selected),
                      let image = Skins.image(fromArt: bytes),
                      let data = Skins.thumbnail(fromImage: image, maxDimension: 800) else {
                    return nil
                }
                return UIImage(data: data)
            }.value
            if !Task.isCancelled {
                artwork = preview
            }
        }
        .sheet(isPresented: $showingPreview) {
            NavigationStack {
                VStack(spacing: 18) {
                    Text(entry.cardName).font(.headline)
                    Text(entry.createdAt.formatted()).foregroundStyle(.secondary)
                    if let artwork {
                        Image(uiImage: artwork).resizable().scaledToFit()
                    } else {
                        Label(L("Preview unavailable"), systemImage: "photo")
                    }
                }
                .padding()
                .samaeScreen()
                .navigationTitle(L("Preview"))
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    Button(L("Done")) {
                        showingPreview = false
                    }
                }
            }
        }
        .swipeActions {
            Button(role: .destructive, action: onDelete) {
                Label(L("Delete"), systemImage: "trash")
            }
        }
    }

}
