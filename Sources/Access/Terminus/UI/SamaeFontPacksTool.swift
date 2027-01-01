// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontPacksTool.swift
//  Samae
//
//  F0nt-style custom font workflow: apply a system-font ZIP pack, import files
//  named after system fonts, replace emoji, re-apply the keyboard after a
//  respring, and restore every backed-up original.
//
//  Ported and adapted from F0nt's Customize screen (GPL-3.0). Writes use
//  Samae's Terminus file backend.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import SwiftUI

struct SamaeFontPacksTool: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage("samae.font.autoRespring") private var autoRespring = true

    @State private var imports: [SamaeSystemFontImport] = []
    @State private var hasEmojiImport = false
    @State private var modifiedFonts: [String] = []
    @State private var revertedFonts: [String] = []
    @State private var hasKeyboardFonts = false
    @State private var busy = false
    @State private var progressTitle = ""
    @State private var feedback: ToolOperationFeedback?
    @State private var showingPackPicker = false
    @State private var showingFontPicker = false
    @State private var showingEmojiPicker = false
    @State private var showingRestoreConfirm = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(
                    icon: "shippingbox.fill", tint: .green,
                    title: L("System Font Packs"),
                    detail: L("Apply a ZIP pack or matching font files, then re-apply the keyboard or restore originals."))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: model.isTerminusUser)

            Section {
                Text(L("Packs use the same folder layout as the system Fonts folder, for example Core/SFUI.ttf and CoreUI/Keycaps.ttc. Every file is matched to an existing system font before anything is written."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Toggle(L("Respring after applying"), isOn: $autoRespring)
                Text(L("A pack normally applies and resprings in one step. System font packs also generate the status-bar battery font (with its light and bold weights) and the Lock Screen clock font unless the pack supplies those files."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("System Font Packs"))
            }
            .themedCard()

            if let feedback {
                Section { ToolFeedbackRow(feedback: feedback) }
                    .themedCard()
            }

            Section {
                Button {
                    showingPackPicker = true
                } label: {
                    Label(L("Apply ZIP Font Pack"), systemImage: "archivebox.fill")
                }
                .disabled(busy || !model.isTerminusUser)
            } footer: {
                Text(L("The pack is verified and each font is backed up before its first write. Fonts larger than their system target are converted to WOFF2 automatically."))
            }
            .themedCard()

            Section {
                Button {
                    showingFontPicker = true
                } label: {
                    Label(L("Import System Font Files (.ttf / .ttc / .otf / .woff2)"),
                          systemImage: "plus.circle.fill")
                }
                .disabled(busy)

                if imports.isEmpty {
                    Text(L("No matching font files are imported. File names select the target: SFUI.ttf for the system font, Keycaps.ttc for the keyboard, and so on."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(imports) { item in
                        HStack(spacing: 10) {
                            Image(systemName: "textformat")
                                .foregroundStyle(.secondary)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.name).font(.body)
                                Text(SamaeFontPack.resolveTargetPath(for: item.name)
                                     .map { ($0 as NSString).abbreviatingWithTildeInPath }
                                     ?? L("No matching system font"))
                                    .font(.caption2.monospaced())
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                            }
                        }
                        .swipeActions {
                            Button(role: .destructive) {
                                SamaeSystemFontImportLibrary.remove(item)
                                Task { await refreshState() }
                            } label: {
                                Label(L("Delete"), systemImage: "trash")
                            }
                            .disabled(busy)
                        }
                    }
                    Button {
                        Task { await applyImportedFonts() }
                    } label: {
                        Label(L("Apply Imported Fonts"), systemImage: "checkmark.circle.fill")
                    }
                    .disabled(busy || !model.isTerminusUser)
                }

                Divider()

                Button {
                    showingEmojiPicker = true
                } label: {
                    Label(L("Import Emoji File"), systemImage: "face.smiling")
                }
                .disabled(busy)
                if hasEmojiImport {
                    HStack(spacing: 10) {
                        Image(systemName: "face.smiling.inverse")
                            .foregroundStyle(.secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(L("Apple Color Emoji")).font(.body)
                            Text(L("Imported collection"))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    HStack(spacing: 10) {
                        Button {
                            Task { await applyEmoji() }
                        } label: {
                            Label(L("Apply Emoji"), systemImage: "checkmark.circle")
                        }
                        .disabled(busy || !model.isTerminusUser)
                        Spacer()
                        Button(role: .destructive) {
                            SamaeSystemFontImportLibrary.removeEmoji()
                            Task { await refreshState() }
                        } label: {
                            Label(L("Remove"), systemImage: "trash")
                        }
                        .disabled(busy)
                    }
                }
            } header: {
                Text(L("Custom System Fonts"))
            } footer: {
                Text(L("File names must match a system font. Emoji files are applied to both AppleColorEmoji collections and must fit the original. Imported files stay in Samae > SystemFontImports."))
            }
            .themedCard()

            Section {
                if !revertedFonts.isEmpty {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(String(format: L("iOS put %d fonts back to stock"),
                                    revertedFonts.count))
                            .foregroundStyle(.orange)
                        Text(revertedFonts.map { ($0 as NSString).lastPathComponent }
                            .joined(separator: ", "))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(3)
                    }
                }
                Button {
                    Task { await reapplyFonts() }
                } label: {
                    Label(L("Re-apply Keyboard Font"), systemImage: "keyboard")
                }
                .disabled(busy || !model.isTerminusUser
                          || (!hasKeyboardFonts && revertedFonts.isEmpty))
                Text(L("The keyboard font must be re-applied after every respring. It then appears in apps that are already open. Toggling Bold Text clears it again; re-apply afterward."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("After Applying"))
            }
            .themedCard()

            Section {
                if modifiedFonts.isEmpty {
                    Text(L("Using default fonts"))
                        .foregroundStyle(.secondary)
                } else {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(String(format: L("%d fonts changed"), modifiedFonts.count))
                        Text(modifiedFonts.map { ($0 as NSString).lastPathComponent }
                            .joined(separator: ", "))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(4)
                    }
                    Button(role: .destructive) {
                        showingRestoreConfirm = true
                    } label: {
                        Label(L("Restore Default Fonts"),
                              systemImage: "arrow.uturn.backward.circle")
                    }
                    .disabled(busy || !model.isTerminusUser)
                }
            } header: {
                Text(L("Restore Originals"))
            } footer: {
                Text(L("Every original is saved before the first change and kept outside the app container, so it survives deleting and reinstalling Samae. Rebooting also restores the stock fonts."))
            }
            .themedCard()

            Section {
                Button {
                    model.respring()
                } label: {
                    Label(L("Refresh SpringBoard"), systemImage: "arrow.clockwise")
                }
                .disabled(busy)
            }
            .themedCard()
        }
        .samaeScreen()
        .navigationTitle(L("System Font Packs"))
        .navigationBarTitleDisplayMode(.inline)
        .disabled(busy)
        .overlay {
            if busy {
                ZStack {
                    Color.black.opacity(0.22).ignoresSafeArea()
                    VStack(spacing: 12) {
                        ProgressView()
                        Text(progressTitle.isEmpty ? L("Working…") : progressTitle)
                            .font(.subheadline.weight(.semibold))
                            .multilineTextAlignment(.center)
                        Text(L("Keep Samae open until this finishes."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(20)
                    .frame(maxWidth: 300)
                    .background(.regularMaterial,
                                in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                }
            }
        }
        .task { await refreshState() }
        .onChange(of: model.isTerminusUser) { active in
            if active { Task { await refreshState() } }
        }
        .sheet(isPresented: $showingPackPicker) {
            SamaeTerminusCopyDocumentPicker(
                types: SamaeTerminusFontTypes.fontArchiveTypes,
                allowsMultipleSelection: false
            ) { urls in
                showingPackPicker = false
                guard let url = urls.first else { return }
                Task { await applyPack(url) }
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingFontPicker) {
            SamaeTerminusCopyDocumentPicker(
                types: SamaeTerminusFontTypes.packFontTypes) { urls in
                showingFontPicker = false
                guard !urls.isEmpty else { return }
                importFonts(urls)
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingEmojiPicker) {
            SamaeTerminusCopyDocumentPicker(
                types: SamaeTerminusFontTypes.fontTypes,
                allowsMultipleSelection: false
            ) { urls in
                showingEmojiPicker = false
                guard let url = urls.first else { return }
                if let error = SamaeSystemFontImportLibrary.importEmoji(url) {
                    feedback = ToolOperationFeedback(
                        kind: .error, title: L("Could not import emoji"), detail: error)
                } else {
                    feedback = ToolOperationFeedback(
                        kind: .info, title: L("Emoji imported"),
                        detail: url.lastPathComponent)
                }
                Task { await refreshState() }
            }
            .ignoresSafeArea()
        }
        .alert(L("Restore Default Fonts"), isPresented: $showingRestoreConfirm) {
            Button(L("Restore"), role: .destructive) {
                Task { await restoreDefaults() }
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Every changed system font will be replaced with its saved original. Refresh SpringBoard afterward."))
        }
    }

    // MARK: - State

    @MainActor
    private func refreshState() async {
        let snapshot = await Task.detached(priority: .utility) {
            (
                SamaeSystemFontImportLibrary.list(),
                SamaeSystemFontImportLibrary.hasEmoji,
                SamaeFontBackupStore.modifiedFonts(),
                SamaeAppliedFontStore.revertedFonts(),
                SamaeAppliedFontStore.hasKeyboardFonts
            )
        }.value
        imports = snapshot.0
        hasEmojiImport = snapshot.1
        modifiedFonts = snapshot.2
        revertedFonts = snapshot.3
        hasKeyboardFonts = snapshot.4
    }

    // MARK: - Actions

    private func importFonts(_ urls: [URL]) {
        let result = SamaeSystemFontImportLibrary.importFonts(urls)
        if result.failures.isEmpty {
            feedback = ToolOperationFeedback(
                kind: .info,
                title: String(format: L("Imported %d font files"), result.items.count))
        } else {
            feedback = ToolOperationFeedback(
                kind: result.items.isEmpty ? .error : .warning,
                title: String(format: L("Imported %d of %d font files"),
                              result.items.count, urls.count),
                detail: result.failures.prefix(4).joined(separator: "\n"))
        }
        Task { await refreshState() }
    }

    @MainActor
    private func applyPack(_ url: URL) async {
        guard !busy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            feedback = ToolOperationFeedback(
                kind: .warning, title: L("Terminus is not active"),
                detail: L("Start Terminus access before applying a font."))
            return
        }
        busy = true
        progressTitle = L("Reading the font pack…")
        feedback = nil
        let outcome = await SamaeFontPackApplier.applyPack(at: url) { message in
            Task { @MainActor in progressTitle = message }
        }
        try? FileManager.default.removeItem(at: url)
        await finish(outcome)
    }

    @MainActor
    private func applyImportedFonts() async {
        guard !busy, !imports.isEmpty else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            feedback = ToolOperationFeedback(
                kind: .warning, title: L("Terminus is not active"),
                detail: L("Start Terminus access before applying a font."))
            return
        }
        busy = true
        progressTitle = L("Preparing imported fonts…")
        feedback = nil
        let urls = imports.map { URL(fileURLWithPath: $0.path) }
        let outcome = await SamaeFontPackApplier.applySystemFontFiles(urls) { message in
            Task { @MainActor in progressTitle = message }
        }
        await finish(outcome)
    }

    @MainActor
    private func applyEmoji() async {
        guard !busy, hasEmojiImport else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            feedback = ToolOperationFeedback(
                kind: .warning, title: L("Terminus is not active"),
                detail: L("Start Terminus access before applying a font."))
            return
        }
        busy = true
        progressTitle = L("Applying emoji…")
        feedback = nil
        let outcome = await SamaeFontPackApplier.applyEmojiFile(
            at: SamaeSystemFontImportLibrary.emojiURL) { message in
                Task { @MainActor in progressTitle = message }
            }
        await finish(outcome)
    }

    @MainActor
    private func reapplyFonts() async {
        guard !busy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            feedback = ToolOperationFeedback(
                kind: .warning, title: L("Terminus is not active"),
                detail: L("Start Terminus access before applying a font."))
            return
        }
        busy = true
        progressTitle = L("Re-applying the keyboard font…")
        feedback = nil
        let result = await SamaeAppliedFontStore.reapply()
        busy = false
        progressTitle = ""
        if result.failures.isEmpty {
            feedback = ToolOperationFeedback(
                kind: .success,
                title: result.rewritten == 0
                    ? L("No font needed re-applying")
                    : String(format: L("Re-applied %d fonts (%d keyboard)"),
                             result.rewritten, result.keyboard),
                detail: result.rewritten == 0
                    ? nil
                    : L("Open the keyboard to check. No respring is needed."))
        } else {
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: String(format: L("Re-applied %d fonts"), result.rewritten),
                detail: result.failures.prefix(6).joined(separator: "\n"))
        }
        await refreshState()
    }

    @MainActor
    private func restoreDefaults() async {
        guard !busy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            feedback = ToolOperationFeedback(
                kind: .warning, title: L("Terminus is not active"),
                detail: L("Start Terminus access before restoring fonts."))
            return
        }
        busy = true
        progressTitle = L("Restoring the original fonts…")
        feedback = nil
        let result = await SamaeFontBackupStore.restoreAll()
        busy = false
        progressTitle = ""
        if result.failures.isEmpty {
            feedback = ToolOperationFeedback(
                kind: .success,
                title: result.restored == 0
                    ? L("Fonts are already at their originals")
                    : String(format: L("Restored %d fonts"), result.restored),
                detail: result.restored == 0
                    ? nil : L("Refresh SpringBoard to see the defaults."))
        } else {
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: String(format: L("Restored %d fonts"), result.restored),
                detail: result.failures.prefix(6).joined(separator: "\n"))
        }
        await refreshState()
    }

    @MainActor
    private func finish(_ outcome: SamaeFontApplyOutcome) async {
        busy = false
        progressTitle = ""
        let detail = outcomeSummary(outcome)
        if outcome.appliedCount == 0 && outcome.companionCount == 0 {
            feedback = ToolOperationFeedback(
                kind: .error, title: L("Could not apply the font"), detail: detail)
        } else if outcome.failures.isEmpty {
            feedback = ToolOperationFeedback(
                kind: outcome.warnings.isEmpty ? .success : .warning,
                title: L("Font applied"),
                detail: detail,
                technicalDetails: outcome.warnings.isEmpty
                    ? nil : outcome.warnings.joined(separator: "\n"))
            if autoRespring && outcome.warnings.isEmpty {
                SamaeLog.shared.append(
                    "[fonts] applied pack: \(outcome.appliedCount) files, \(outcome.companionCount) generated")
                model.respring()
                return
            }
        } else {
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("Font partially applied"),
                detail: detail,
                technicalDetails: (outcome.failures + outcome.warnings)
                    .joined(separator: "\n"))
        }
        await refreshState()
    }

    private func outcomeSummary(_ outcome: SamaeFontApplyOutcome) -> String {
        var lines: [String] = [
            String(format: L("Applied %d of %d font files."),
                   outcome.appliedCount, max(outcome.considered, outcome.appliedCount))
        ]
        if outcome.companionCount > 0 {
            lines.append(String(format: L("Generated %d companion fonts (battery and Lock Screen clock)."),
                                outcome.companionCount))
        }
        if !outcome.skipped.isEmpty {
            let names = outcome.skipped.prefix(5).map {
                "\($0.relativeName): \($0.reason)"
            }.joined(separator: "\n")
            lines.append(String(format: L("Skipped %d:"), outcome.skipped.count) + "\n" + names)
        }
        for failure in outcome.failures.prefix(6) { lines.append(failure) }
        for warning in outcome.warnings.prefix(3) { lines.append(warning) }
        return lines.joined(separator: "\n")
    }
}
