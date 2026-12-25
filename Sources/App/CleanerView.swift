// SPDX-License-Identifier: GPL-3.0-only
//
//  CleanerView.swift
//  Cleaner tools: per-app caches and the system Logs folder.
//

import SwiftUI

private func formatBytes(_ bytes: Int64) -> String {
    ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
}

struct CleanerView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = CleanerModel()

    var body: some View {
        List {
            Section {
                HStack {
                    Label(L("Logs"), systemImage: "doc.text.magnifyingglass")
                    Spacer()
                    Text(model.logsSizeText)
                        .foregroundStyle(.secondary).monospacedDigit()
                }
                Button {
                    model.scanLogs()
                } label: {
                    Label(L("Scan Logs"), systemImage: "arrow.clockwise")
                }
                .disabled(model.busy)
                Button(role: .destructive) {
                    model.cleanLogs()
                } label: {
                    Label(L("Clean Logs"), systemImage: "trash")
                }
                .disabled(model.busy)
            } header: {
                Text(L("Logs"))
            } footer: {
                Text(L("Clears /var/mobile/Library/Logs (crash, diagnostic and system logs). Safe to remove."))
            }
            .themedCard()
        }
        .navigationTitle(L("Cleaner"))
        .themedScreenBackground(themeID)
        .overlay {
            if model.busy {
                ProgressView(model.busyText).padding(20)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .task { if model.logsSize < 0 { model.scanLogs() } }
        .alert(Brand.name, isPresented: Binding(
            get: { model.message != nil }, set: { if !$0 { model.message = nil } }
        )) { Button(L("OK")) { model.message = nil } } message: { Text(model.message ?? "") }
    }
}

struct AppCachesView: View {
    @StateObject private var model = CleanerModel()
    @State private var query = ""
    @State private var confirmCleanAll = false

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    private var visibleCaches: [AppCacheItem] {
        guard !term.isEmpty else { return model.caches }
        return model.caches.filter {
            $0.displayName.localizedCaseInsensitiveContains(term) || $0.bundleID.localizedCaseInsensitiveContains(term)
        }
    }

    var body: some View {
        List {
            if model.scanningCaches {
                Section(L("Scan progress")) {
                    scanProgress
                }
                .themedCard()
            } else if model.busy {
                Section {
                    ProgressView(L("Clearing cached files…"))
                        .padding(.vertical, 8)
                }
                .themedCard()
            } else if model.caches.isEmpty {
                ContentUnavailableView(L("No app caches found"), systemImage: "tray",
                                       description: Text(L("Tap Scan to check installed apps. If apps are missing, try Test Access in Settings.")))
                    .listRowBackground(Color.clear)
            } else {
                Section {
                    LabeledContent(L("Total cached data"), value: formatBytes(model.totalCacheBytes))
                        .monospacedDigit()
                    Button(L("Clean all apps"), systemImage: "trash", role: .destructive) {
                        confirmCleanAll = true
                    }
                    .disabled(model.busy)
                }
                .themedCard()
            }

            if !model.scanningCaches && !term.isEmpty && visibleCaches.isEmpty && !model.caches.isEmpty {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            }
            let visible = visibleCaches
            ForEach(CacheKind.allCases, id: \.self) { kind in
                let items = visible.filter { $0.kind == kind }
                if !items.isEmpty {
                    Section(kind.title) {
                        ForEach(items) { item in
                            SamaeAppRow(name: item.displayName, bundleID: item.bundleID) {
                                HStack(spacing: 8) {
                                    Text(formatBytes(item.bytes))
                                        .font(.caption.weight(.medium))
                                        .foregroundStyle(.secondary)
                                        .monospacedDigit()
                                    Button(role: .destructive) {
                                        model.cleanCache(item)
                                    } label: {
                                        Image(systemName: "trash")
                                            .frame(minWidth: 44, minHeight: 44)
                                    }
                                    .buttonStyle(.borderless)
                                    .accessibilityLabel(String(format: L("Clean cache for %@"), item.displayName))
                                    .disabled(model.busy)
                                }
                            }
                        }
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle(L("App Caches"))
        .samaeSearch(text: $query, prompt: "Search apps or Bundle ID")
        .samaeScreen()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Scan"), systemImage: "arrow.clockwise") { model.scanCaches() }
                    .disabled(model.busy)
            }
        }
        .task { if !model.didScanCaches { model.scanCaches() } }
        .confirmationDialog(L("Clean all app caches?"), isPresented: $confirmCleanAll, titleVisibility: .visible) {
            Button(L("Clean All"), role: .destructive) { model.cleanAllCaches() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("This clears cached files for every app in the scan results."))
        }
        .alert(Brand.name, isPresented: Binding(
            get: { model.message != nil }, set: { if !$0 { model.message = nil } }
        )) {
            Button(L("OK")) { model.message = nil }
        } message: {
            Text(model.message ?? "")
        }
    }

    private var scanProgress: some View {
        VStack(alignment: .leading, spacing: 12) {
            ToolRow(icon: "magnifyingglass", tint: .teal, title: L("Scanning app caches"),
                    detail: model.scanTotal > 0
                        ? String(format: L("Checked %d of %d locations"), model.scanCompleted, model.scanTotal)
                        : L("Finding apps and cache locations"))
            if model.scanTotal > 0 {
                ProgressView(value: Double(model.scanCompleted), total: Double(model.scanTotal))
                    .accessibilityLabel(L("Cache scan progress"))
            } else {
                ProgressView()
                    .accessibilityLabel(L("Finding cache locations"))
            }
        }
        .padding(.vertical, 8)
    }
}

@MainActor
final class CleanerModel: ObservableObject {
    @Published var caches: [AppCacheItem] = []
    @Published var logsSize: Int64 = -1
    @Published var busy = false
    @Published var busyText = ""
    @Published private(set) var scanningCaches = false
    @Published private(set) var didScanCaches = false
    @Published private(set) var scanCompleted = 0
    @Published private(set) var scanTotal = 0
    @Published var message: String?
    private var scanGeneration = 0

    var totalCacheBytes: Int64 { caches.reduce(0) { $0 + $1.bytes } }
    var logsSizeText: String {
        logsSize < 0 ? "—" : ByteCountFormatter.string(fromByteCount: logsSize, countStyle: .file)
    }

    func scanCaches() {
        guard !busy else { return }
        busy = true
        scanningCaches = true
        scanCompleted = 0
        scanTotal = 0
        scanGeneration += 1
        let generation = scanGeneration
        let onProgress: @Sendable (Int, Int) -> Void = { [weak self] done, total in
            guard total > 0 else { return }
            let step = max(1, total / 100)
            guard done == total || done % step == 0 else { return }
            Task { @MainActor in
                guard let self, self.scanningCaches, self.scanGeneration == generation,
                      done >= self.scanCompleted else { return }
                self.scanCompleted = done
                self.scanTotal = total
            }
        }
        Task {
            let items = await Task.detached(priority: .userInitiated) {
                CleanerStore.scanAppCaches(progress: onProgress)
            }.value
            caches = items
            didScanCaches = true
            scanningCaches = false
            busy = false
        }
    }

    func cleanCache(_ item: AppCacheItem) {
        guard !busy else { return }
        busy = true; busyText = L("Cleaning…")
        Task {
            let freed = await Task.detached(priority: .userInitiated) { CleanerStore.cleanAppCache(item) }.value
            caches.removeAll { $0.id == item.id }
            busy = false
            message = String(format: L("Freed %@."), ByteCountFormatter.string(fromByteCount: freed, countStyle: .file))
        }
    }

    func cleanAllCaches() {
        guard !busy else { return }
        let items = caches
        busy = true; busyText = L("Cleaning…")
        Task {
            let freed = await Task.detached(priority: .userInitiated) {
                items.reduce(Int64(0)) { $0 + CleanerStore.cleanAppCache($1) }
            }.value
            caches = []; busy = false
            message = String(format: L("Freed %@."), ByteCountFormatter.string(fromByteCount: freed, countStyle: .file))
        }
    }

    func scanLogs() {
        guard !busy else { return }
        busy = true; busyText = L("Scanning…")
        Task {
            let size = await Task.detached(priority: .userInitiated) { CleanerStore.logsSize() }.value
            logsSize = size; busy = false
        }
    }

    func cleanLogs() {
        guard !busy else { return }
        busy = true; busyText = L("Cleaning…")
        Task {
            let freed = await Task.detached(priority: .userInitiated) { CleanerStore.cleanLogs() }.value
            logsSize = 0; busy = false
            message = String(format: L("Freed %@."), ByteCountFormatter.string(fromByteCount: freed, countStyle: .file))
        }
    }
}
