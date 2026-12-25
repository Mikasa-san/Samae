// SPDX-License-Identifier: GPL-3.0-only
//
//  AppSoundsView.swift
//  Shows apps whose readable sound folders contain supported audio files.
//

import SwiftUI
import UniformTypeIdentifiers

struct AppSoundsView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var scanResult: AppSoundsStore.ScanResult?
    @State private var query = ""
    @State private var scanning = false
    @State private var checked = 0
    @State private var total = 0
    @State private var scanID = UUID()

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    private var filtered: [AppSoundsStore.Match] {
        let matches = scanResult?.matches ?? []
        guard !term.isEmpty else { return matches }
        return matches.filter {
            $0.app.name.localizedCaseInsensitiveContains(term)
                || $0.app.bundleID.localizedCaseInsensitiveContains(term)
        }
    }

    var body: some View {
        List {
            if scanning || scanResult == nil {
                Section {
                    ToolRow(icon: "waveform", tint: .teal, title: L("Scanning apps for sounds"),
                            detail: total == 0 ? L("Finding installed apps…")
                                : String(format: L("Checked %d of %d apps"), checked, total))
                    if total > 0 {
                        ProgressView(value: Double(checked), total: Double(total))
                            .accessibilityLabel(L("Sound scan progress"))
                    } else {
                        ProgressView()
                    }
                }
                .themedCard()
            } else if let result = scanResult, result.matches.isEmpty {
                ContentUnavailableView(
                    result.appCount == 0 ? L("No apps available to scan") : L("No supported sound files found"),
                    systemImage: "speaker.wave.2",
                    description: Text(result.unavailableCount > 0
                                      ? L("Some app locations could not be checked with the current access.")
                                      : L("Samae looks for audio files in apps’ sound folders."))
                )
                .listRowBackground(Color.clear)
            } else if filtered.isEmpty {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            } else {
                Section {
                    ForEach(filtered) { match in
                        NavigationLink {
                            AppSoundsDetailView(app: match.app, files: match.files)
                        } label: {
                            SamaeAppRow(name: match.app.name, bundleID: match.app.bundleID) {
                                Text(String(format: L("%d sounds"), match.files.count))
                                    .font(.caption.weight(.medium))
                                    .foregroundStyle(.secondary)
                                    .monospacedDigit()
                                    .layoutPriority(1)
                            }
                        }
                    }
                } header: {
                    Text(L("Apps with sound files"))
                } footer: {
                    if let result = scanResult, result.unavailableCount > 0 {
                        Text(L("Some app locations could not be checked with the current access."))
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("App Sound Files"))
        .themedScreenBackground(themeID)
        .samaeSearch(text: $query, prompt: "Search apps")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(L("Scan Again"), systemImage: "arrow.clockwise") {
                    Task { await reload() }
                }
                .disabled(scanning)
            }
        }
        .task { if scanResult == nil { await reload() } }
        .refreshable { await reload() }
    }

    @MainActor
    private func reload() async {
        guard !scanning else { return }
        scanning = true
        checked = 0
        total = 0
        let id = UUID()
        scanID = id
        defer { scanning = false }

        let worker = Task.detached(priority: .userInitiated) {
            try AppSoundsStore.scanInstalled { done, count in
                let interval = max(1, count / 100)
                guard done % interval == 0 || done == count else { return }
                Task { @MainActor in
                    guard scanning, scanID == id, done >= checked else { return }
                    total = count
                    checked = done
                }
            }
        }
        let result = await withTaskCancellationHandler {
            await worker.result
        } onCancel: {
            worker.cancel()
        }
        if !Task.isCancelled, case .success(let value) = result {
            scanResult = value
        }
    }
}

// MARK: - Detail

struct AppSoundsDetailView: View {
    let app: AppSoundApp
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var player = AppSoundPreviewPlayer()
    @State private var files: [AppSoundFile]
    @State private var loading = false
    @State private var loadError: String?
    @State private var toast: String?
    @State private var busyPath: String?
    @State private var pickerTarget: AppSoundFile?

    init(app: AppSoundApp, files: [AppSoundFile]) {
        self.app = app
        _files = State(initialValue: files)
    }

    var body: some View {
        List {
            if loading {
                HStack(spacing: 10) {
                    ProgressView()
                    Text(L("Checking sound folders…"))
                }
                .themedCard()
            } else if files.isEmpty {
                Text(L("No audio files found in this app."))
                    .foregroundStyle(.secondary)
                    .themedCard()
            } else {
                Section {
                    ForEach(files) { file in
                        fileRow(file).themedCard()
                    }
                } header: {
                    Text(L("Audio files"))
                } footer: {
                    Text(L("Supported formats: caf, aif, m4a, m4r, wav, mp3, aac."))
                }
            }

            if let loadError {
                Section { Text(loadError).foregroundStyle(.red).themedCard() }
            }
        }
        .navigationTitle(app.name)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .refreshable { await reload() }
        .sheet(item: $pickerTarget) { target in
            DocumentPicker(contentTypes: documentTypes) { url in
                Task { await apply(url: url, to: target) }
            }
        }
        .overlay(alignment: .bottom) {
            if let toast {
                Text(toast)
                    .font(.footnote)
                    .padding(.horizontal, 14).padding(.vertical, 8)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                    .padding(.bottom, 20)
                    .transition(.opacity)
            }
        }
        .onDisappear { player.stop() }
    }

    private var documentTypes: [UTType] {
        [.audio, .mp3, .mpeg4Audio, .wav, .aiff, UTType("com.apple.coreaudio-format") ?? .audio]
    }

    @ViewBuilder private func fileRow(_ file: AppSoundFile) -> some View {
        HStack(spacing: 10) {
            Button {
                togglePlay(file)
            } label: {
                Image(systemName: player.playingPath == file.path ? "stop.circle.fill" : "play.circle.fill")
                    .font(.title2)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 2) {
                Text(file.fileName).font(.footnote).lineLimit(1).truncationMode(.middle)
                Text("\(file.fileExtension.uppercased()) • \(sizeString(file.bytes))")
                    .font(.caption).foregroundStyle(.secondary)
                Text(file.relativePath).font(.caption2).foregroundStyle(.tertiary)
                    .lineLimit(1).truncationMode(.middle)
            }
            Spacer(minLength: 0)
            if busyPath == file.path {
                ProgressView()
            } else {
                Menu {
                    Button {
                        pickerTarget = file
                    } label: {
                        Label(L("Replace with file"), systemImage: "arrow.down.doc")
                    }
                    if AppSoundsStore.hasBackup(for: file, in: app) {
                        Button(role: .destructive) {
                            Task { await restore(file) }
                        } label: {
                            Label(L("Restore original"), systemImage: "arrow.uturn.backward")
                        }
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .padding(.vertical, 4)
    }

    // MARK: - Actions

    private func reload() async {
        loading = true
        defer { loading = false }
        do {
            let found = try await Task.detached(priority: .userInitiated) {
                try AppSoundsStore.scan(app)
            }.value
            files = found
            loadError = nil
        } catch {
            loadError = error.localizedDescription
        }
    }

    private func togglePlay(_ file: AppSoundFile) {
        if player.playingPath == file.path { player.stop(); return }
        guard let bytes = try? Hotd0g.readOptional(file.path) else { return }
        player.toggle(path: file.path, data: bytes)
    }

    private func apply(url: URL, to file: AppSoundFile) async {
        busyPath = file.path
        defer { busyPath = nil }
        do {
            try await Task.detached(priority: .userInitiated) {
                try AppSoundsStore.replace(file, with: url, in: app)
            }.value
            showToast(L("Replaced."))
            await reload()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    private func restore(_ file: AppSoundFile) async {
        busyPath = file.path
        defer { busyPath = nil }
        do {
            try await Task.detached(priority: .userInitiated) {
                try AppSoundsStore.restore(file, in: app)
            }.value
            showToast(L("Restored."))
            await reload()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    private func showToast(_ text: String) {
        withAnimation(.easeOut(duration: 0.2)) { toast = text }
        Task {
            try? await Task.sleep(nanoseconds: 1_600_000_000)
            withAnimation(.easeIn(duration: 0.2)) { toast = nil }
        }
    }

    private func sizeString(_ bytes: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
    }
}

// MARK: - Document picker

private struct DocumentPicker: UIViewControllerRepresentable {
    let contentTypes: [UTType]
    let onPick: (URL) -> Void

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let vc = UIDocumentPickerViewController(forOpeningContentTypes: contentTypes, asCopy: true)
        vc.allowsMultipleSelection = false
        vc.delegate = context.coordinator
        return vc
    }
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    func makeCoordinator() -> Coord { Coord(onPick: onPick) }

    final class Coord: NSObject, UIDocumentPickerDelegate {
        let onPick: (URL) -> Void
        init(onPick: @escaping (URL) -> Void) { self.onPick = onPick }
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            onPick(url)
        }
    }
}
