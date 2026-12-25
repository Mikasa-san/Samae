// SPDX-License-Identifier: GPL-3.0-only
//
//  LaunchImagesView.swift
//  Lists every installed user app, then shows its launch snapshots and lets
//  the user replace one with a photo from their library.
//

import SwiftUI
import PhotosUI

struct LaunchImagesView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var scanResult: LaunchImagesStore.ScanResult?
    @State private var query = ""
    @State private var scanning = false
    @State private var checked = 0
    @State private var total = 0
    @State private var scanID = UUID()

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    private var filtered: [LaunchImagesStore.Match] {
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
                    ToolRow(icon: "photo.stack", tint: .pink, title: L("Scanning launch snapshots"),
                            detail: total == 0 ? L("Finding installed apps…")
                                : String(format: L("Checked %d of %d apps"), checked, total))
                    if total > 0 {
                        ProgressView(value: Double(checked), total: Double(total))
                            .accessibilityLabel(L("Snapshot scan progress"))
                    } else {
                        ProgressView()
                    }
                }
                .themedCard()
            } else if let result = scanResult, result.matches.isEmpty {
                ContentUnavailableView(
                    L("No launch snapshots found"),
                    systemImage: "photo.on.rectangle",
                    description: Text(result.unavailableCount > 0
                                      ? L("Some app locations could not be checked with the current access.")
                                      : L("Open an app to let iOS create a launch snapshot, then scan again."))
                )
                .listRowBackground(Color.clear)
            } else if filtered.isEmpty {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            } else {
                Section {
                    ForEach(filtered) { match in
                        NavigationLink {
                            LaunchImagesDetailView(app: match.app, slots: match.slots)
                        } label: {
                            SamaeAppRow(name: match.app.name, bundleID: match.app.bundleID) {
                                Text(String(format: L("%d snapshots"), match.slots.count))
                                    .font(.caption.weight(.medium))
                                    .foregroundStyle(.secondary)
                                    .monospacedDigit()
                                    .layoutPriority(1)
                            }
                        }
                    }
                } header: {
                    Text(L("Apps with snapshots"))
                } footer: {
                    if let result = scanResult, result.unavailableCount > 0 {
                        Text(L("Some app locations could not be checked with the current access."))
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("App Launch Images"))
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
            try LaunchImagesStore.scanInstalled { done, count in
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

struct LaunchImagesDetailView: View {
    let app: LaunchImageApp
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var slots: [LaunchImageSlot]
    @State private var loading = false
    @State private var loadError: String?
    @State private var pickerItem: PhotosPickerItem?
    @State private var busySlot: String?
    @State private var toast: String?
    @State private var selectedSlot: LaunchImageSlot?
    @State private var showPhotoPicker = false
    @State private var confirmDeleteAll = false

    init(app: LaunchImageApp, slots: [LaunchImageSlot]) {
        self.app = app
        _slots = State(initialValue: slots)
    }

    var body: some View {
        List {
            if loading {
                HStack(spacing: 10) {
                    ProgressView()
                    Text(L("Scanning launch snapshots…"))
                }
                .themedCard()
            } else if slots.isEmpty {
                Section {
                    Text(L("No launch snapshots found. Open the app once, then come back here."))
                        .foregroundStyle(.secondary)
                        .themedCard()
                }
            } else {
                Section {
                    ForEach(slots) { slot in
                        slotRow(slot)
                            .themedCard()
                    }
                } header: {
                    Text(L("Snapshots"))
                } footer: {
                    Text(L("Tap a snapshot to replace it with a photo. Swipe left on a snapshot to delete or restore it. The original is kept."))
                }

                Section {
                    Button(role: .destructive) {
                        confirmDeleteAll = true
                    } label: {
                        Label(L("Delete all snapshots"), systemImage: "trash")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SamaeActionStyle())
                    .controlSize(.large)
                    .tint(.red)
                    .disabled(busySlot != nil)
                    .opacity(busySlot != nil ? 0.5 : 1)
                    .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                    .listRowBackground(Color.clear)
                } footer: {
                    Text(L("Deletes this app's launch snapshot files. iOS recreates them the next time you open the app."))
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
        .photosPicker(isPresented: $showPhotoPicker, selection: $pickerItem, matching: .images)
        .onChange(of: pickerItem) { _, item in
            guard let item, let slot = selectedSlot else { return }
            Task { await apply(item: item, to: slot) }
        }
        .alert(L("Delete all snapshots"), isPresented: $confirmDeleteAll) {
            Button(L("Cancel"), role: .cancel) { }
            Button(L("Delete"), role: .destructive) { Task { await deleteAllSnapshots() } }
        } message: {
            Text(L("Deletes this app's launch snapshot files. iOS recreates them the next time you open the app."))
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
    }

    @ViewBuilder private func slotRow(_ slot: LaunchImageSlot) -> some View {
        HStack(spacing: 12) {
            if let img = LaunchImagesStore.previewImage(for: slot) {
                Image(uiImage: img)
                    .resizable().scaledToFill()
                    .frame(width: 56, height: 56)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(.quaternary))
            } else {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.quaternary)
                    .frame(width: 56, height: 56)
                    .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(slot.fileName).font(.footnote).lineLimit(1).truncationMode(.middle)
                Text("\(slot.width)×\(slot.height) • \(sizeString(slot.bytes))")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            if busySlot == slot.id {
                ProgressView()
            } else {
                Button {
                    selectedSlot = slot
                    showPhotoPicker = true
                } label: {
                    Label(L("Replace"), systemImage: "photo.on.rectangle")
                        .labelStyle(.iconOnly)
                        .font(.system(size: 17, weight: .semibold))
                }
                .buttonStyle(SamaeActionStyle())
                .controlSize(.small)
                .tint(.accentColor)
                .accessibilityLabel(L("Replace"))
            }
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            guard busySlot != slot.id else { return }
            selectedSlot = slot
            showPhotoPicker = true
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button(role: .destructive) {
                Task { await deleteSnapshot(slot) }
            } label: { Label(L("Delete"), systemImage: "trash") }
            if LaunchImagesStore.hasBackup(for: slot, in: app) {
                Button {
                    Task { await restore(slot) }
                } label: { Label(L("Restore"), systemImage: "arrow.uturn.backward") }
                .tint(.blue)
            }
        }
    }

    private func reload() async {
        loading = true
        defer { loading = false }
        do {
            let found = try await Task.detached(priority: .userInitiated) {
                try LaunchImagesStore.slots(for: app)
            }.value
            slots = found
            loadError = nil
        } catch {
            loadError = error.localizedDescription
        }
    }

    private func apply(item: PhotosPickerItem, to slot: LaunchImageSlot) async {
        pickerItem = nil
        selectedSlot = nil
        showPhotoPicker = false
        busySlot = slot.id
        defer { busySlot = nil }
        do {
            guard let data = try await item.loadTransferable(type: Data.self),
                  let image = UIImage(data: data) else {
                SamaeLog.shared.append("[launch] picker returned no usable image data")
                showToast(L("Could not read that photo."))
                return
            }
            SamaeLog.shared.append("[launch] picked \(data.count) bytes → \(slot.fileName) \(slot.width)x\(slot.height)")
            try await Task.detached(priority: .userInitiated) {
                try LaunchImagesStore.apply(image, to: slot, in: app)
            }.value
            showToast(L("Replaced."))
            await reload()
        } catch {
            SamaeLog.shared.append("[launch] apply error: \(error.localizedDescription)")
            showToast(error.localizedDescription)
        }
    }

    private func deleteSnapshot(_ slot: LaunchImageSlot) async {
        busySlot = slot.id
        defer { busySlot = nil }
        do {
            try await Task.detached(priority: .userInitiated) {
                try LaunchImagesStore.delete(slot, in: app)
            }.value
            showToast(L("Deleted."))
            await reload()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    private func deleteAllSnapshots() async {
        busySlot = "all"
        defer { busySlot = nil }
        do {
            let n = try await Task.detached(priority: .userInitiated) {
                try LaunchImagesStore.deleteAll(for: app)
            }.value
            showToast(String(format: L("Deleted %d snapshots."), n))
            await reload()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    private func restore(_ slot: LaunchImageSlot) async {
        busySlot = slot.id
        defer { busySlot = nil }
        do {
            try await Task.detached(priority: .userInitiated) {
                try LaunchImagesStore.restore(slot, in: app)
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
