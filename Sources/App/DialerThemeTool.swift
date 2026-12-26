// SPDX-License-Identifier: GPL-3.0-only
//
//  DialerThemeTool.swift
//  Replace the Phone dialpad key artwork with your own images.
//

import SwiftUI
import PhotosUI

struct DialerThemeTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    // Persisted value is the *applied* zoom; the slider is session state,
    // seeded from it in load() so an unapplied change does not stick.
    @AppStorage("Samae.dialer.iconZoom") private var appliedZoom = 1.0
    @State private var iconZoom = 1.0
    @EnvironmentObject private var app: AppModel
    @State private var current: [String: Data] = [:]   // current/applied preview per key
    @State private var pending: [String: Data] = [:]    // user-picked, not yet applied
    @State private var loading = true
    @State private var busy = false
    @State private var hasBackup = false
    @State private var loadError: String?
    @State private var pickingKey: String?
    @State private var pickerItem: PhotosPickerItem?
    @State private var showPicker = false
    @State private var loadingKeyImage = false
    @State private var confirmRestore = false
    @State private var confirmReset = false
    @State private var confirmApply = false
    @State private var alert: AlertKind?
    @State private var showPasscodeThemes = false
    @State private var showPasscodeRepo = false
    @StateObject private var themeImport = KeypadThemeImportSession(log: { message in
        SamaeLog.shared.append("[DialerImport] \(message)")
    })
    @State private var libraryItems: [DialerThemeLibrary.Item] = []
    @State private var showSaveEditor = false
    @State private var themeName = ""
    @State private var selectedTheme: UUID?
    @State private var selectedThemeZoom = 1.0
    private let library = DialerThemeLibrary()

    private enum AlertKind: Identifiable {
        case applied, error(String)
        var id: String { switch self { case .applied: return "a"; case .error(let m): return "e" + m } }
    }

    private var hasChanges: Bool { !pending.isEmpty }

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 4) {
                    Text(selectedTheme == nil ? L("Dialer artwork") : L("Saved theme"))
                        .font(.headline)
                    Text(String(format: L("%d of 12 key images"), current.merging(pending) { _, edit in edit }.count))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                KeypadArtworkPreview(kind: .phone, images: current.merging(pending) { _, edit in edit },
                                     zoom: CGFloat(iconZoom), editedKeys: Set(pending.keys)) { key in
                    selectedTheme = nil
                    pickingKey = key
                    showPicker = true
                }
                .disabled(busy || loadingKeyImage)

                if loadingKeyImage {
                    ProgressView(L("Loading key image…"))
                }
                if !pending.isEmpty {
                    Button(role: .destructive) {
                        pending = [:]
                        selectedTheme = nil
                        iconZoom = appliedZoom
                        themeImport.clearFeedback()
                    } label: {
                        Label(L("Discard changes"), systemImage: "xmark.circle")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SamaeActionStyle())
                } else if !current.isEmpty {
                    Button {
                        pending = current
                        iconZoom = 1
                        selectedTheme = nil
                    } label: {
                        Label(L("Edit current keys"), systemImage: "pencil")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SamaeActionStyle())
                }
            } header: {
                Text(L("Preview"))
            } footer: {
                Text(L("Tap a key to add or change its image."))
            }
            .themedCard()

            if hasChanges {
                KeypadZoomSection(zoom: $iconZoom)
                    .disabled(busy || loadingKeyImage)
            }

            importSection
            librarySection

            if loading || loadError != nil || hasBackup {
                Section(L("Phone Keypad")) {
                    if loading {
                        ProgressView(L("Loading current keys…"))
                    } else if let loadError {
                        Text(loadError).font(.footnote).foregroundStyle(.secondary)
                        Button(L("Try Again"), systemImage: "arrow.clockwise") { Task { await load() } }
                            .disabled(busy || loadingKeyImage)
                    }
                    if hasBackup {
                        Button(L("Restore original dialer keys"), systemImage: "arrow.uturn.backward", role: .destructive) {
                            confirmRestore = true
                        }
                        .disabled(busy || loading || loadingKeyImage)
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("Dialer Theme"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button { Task { await load(reset: true) } } label: {
                        Label(L("Reload current keys"), systemImage: "arrow.clockwise")
                    }
                    if !pending.isEmpty {
                        Button(role: .destructive) {
                            pending = [:]
                            selectedTheme = nil
                            iconZoom = appliedZoom
                            themeImport.clearFeedback()
                        } label: {
                            Label(L("Discard changes"), systemImage: "xmark")
                        }
                    }
                    Button(role: .destructive) { confirmReset = true } label: {
                        Label(L("Reset keys (delete cache)"), systemImage: "trash")
                    }
                } label: { Image(systemName: "ellipsis.circle") }
                    .accessibilityLabel(L("Theme options"))
                    .disabled(busy || loading || loadingKeyImage)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Apply")) { confirmApply = true }
                    .fontWeight(.semibold)
                    .disabled(busy || loading || loadingKeyImage || loadError != nil || !hasChanges)
                    .confirmationDialog(L("Apply this dialer theme?"), isPresented: $confirmApply) {
                        Button(L("Apply")) { apply() }
                        Button(L("Cancel"), role: .cancel) {}
                    } message: {
                        Text(L("Samae will back up the existing dialer key images before replacing the selected keys."))
                    }
            }
        }
        .overlay {
            if busy {
                ProgressView().padding(20)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .task { await load() }
        .task { await reloadLibrary() }
        .photosPicker(isPresented: $showPicker, selection: $pickerItem, matching: .images)
        .sheet(isPresented: $showPasscodeRepo) {
            ThemeRepoBrowser(kind: .passcode, onPasscode: { url in
                themeImport.importDownloaded(url, diagnosticContext: "dialer repo")
            })
        }
        .sheet(item: $themeImport.presentation) { presentation in
            KeypadThemePicker(session: themeImport, attempt: presentation.id)
                .onDisappear { themeImport.pickerDismissed(attempt: presentation.id) }
        }
        .onReceive(themeImport.$output) { output in
            guard let output, themeImport.acknowledge(output.id) else { return }
            useDigits(output.digits)
        }
        .sheet(isPresented: $showPasscodeThemes) {
            PasscodeThemePickerForDialer { digits in
                // Passcode themes carry images for 0–9; map them onto the dialer
                // number keys (the * and # keys have no passcode equivalent).
                useDigits(digits)
            }
        }
        .onChange(of: pickerItem) { _, item in
            guard let item, let key = pickingKey else { return }
            pickerItem = nil
            pickingKey = nil
            loadingKeyImage = true
            Task {
                defer { loadingKeyImage = false }
                do {
                    guard let raw = try await item.loadTransferable(type: Data.self) else { throw DesignError.image }
                    pending[key] = try await Task.detached { try ThemeImages.photoThumbnail(raw) }.value
                    selectedTheme = nil
                } catch {
                    alert = .error(L("Could not use that image."))
                }
            }
        }
        .alert(L("Restore original dialer keys?"), isPresented: $confirmRestore) {
            Button(L("Restore"), role: .destructive) { restore() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Writes the backed-up original key images. Open the Phone app and switch appearance afterwards."))
        }
        .alert(L("Reset dialer keys?"), isPresented: $confirmReset) {
            Button(L("Reset"), role: .destructive) { resetKeys() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Deletes the TelephonyUI-10 cache folder and restarts SpringBoard. iOS rebuilds the stock keys the next time you open the dialer."))
        }
        .alert(item: $alert) { kind in
            switch kind {
            case .applied:
                return Alert(title: Text(Brand.name),
                             message: Text(L("Done. Open the Phone app and switch its appearance (or restart) until the new keys appear. Do not force-quit the Phone app.")),
                             dismissButton: .default(Text(L("OK"))))
            case .error(let message):
                return Alert(title: Text(Brand.name), message: Text(message),
                             dismissButton: .default(Text(L("OK"))))
            }
        }
    }

    private var importSection: some View {
        Section {
            Button {
                themeImport.present(diagnosticContext: "dialer")
            } label: {
                Label(L("Import Theme"), systemImage: "square.and.arrow.down")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle(prominent: true))
            .controlSize(.large)
            Button {
                showPasscodeRepo = true
            } label: {
                Label(L("Browse Passcode Themes"), systemImage: "square.grid.2x2")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle())
            .controlSize(.large)
            Button {
                showPasscodeThemes = true
            } label: {
                Label(L("Use a saved passcode theme"), systemImage: "circle.grid.3x3")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle())
            .controlSize(.large)
            if themeImport.isWorking {
                ProgressView(L("Importing theme…"))
            } else if themeImport.phase == .failed {
                Text(themeImport.failureMessage).font(.footnote).foregroundStyle(.red)
            } else if themeImport.phase == .succeeded {
                Label(L("Number keys imported"), systemImage: "checkmark.circle.fill")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        } header: {
            Text(L("Import"))
        } footer: {
            Text(L("Import a .passthm or ZIP to replace the number keys. The * and # keys stay unchanged."))
        }
        .themedCard()
        .disabled(busy || loading || loadingKeyImage || themeImport.isBusy)
    }

    private var librarySection: some View {
        Section {
            DisclosureGroup(isExpanded: $showSaveEditor) {
                TextField(L("Theme name"), text: $themeName)
                    .onChange(of: themeName) { _, value in themeName = String(value.prefix(48)) }
                    .submitLabel(.done)
                Button {
                    saveTheme()
                } label: {
                    Label(L("Save as New Theme"), systemImage: "square.and.arrow.down")
                }
                .disabled(themeName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            } label: {
                Label(L("Save Current Theme"), systemImage: "plus.circle")
            }
            .disabled(pending.isEmpty && current.isEmpty)

            if libraryItems.isEmpty {
                Text(L("No saved themes yet")).foregroundStyle(.secondary)
            }
            ForEach(libraryItems) { item in
                Button {
                    loadTheme(item)
                } label: {
                    HStack {
                        Label(item.name, systemImage: "square.stack.fill")
                        Spacer()
                        if selectedTheme == item.id && selectedThemeZoom == iconZoom {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                        }
                    }
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        deleteTheme(item)
                    } label: {
                        Label(L("Delete"), systemImage: "trash")
                    }
                }
            }
        } header: {
            Text(L("Theme Library"))
        } footer: {
            Text(L("Saves edited keys and their zoom, or the current keys when there are no edits. Swipe left to delete a saved theme."))
        }
        .themedCard()
        .disabled(busy || loading || loadingKeyImage || themeImport.isBusy)
    }

    private func useDigits(_ digits: [Data]) {
        guard digits.count == 10 else { return }
        for (index, data) in digits.enumerated() {
            pending[String(index)] = data
        }
        selectedTheme = nil
    }

    private func reloadLibrary() async {
        let store = library
        let result = await Task.detached { Result { try store.list() } }.value
        switch result {
        case .success(let items): libraryItems = items
        case .failure(let error): alert = .error(error.localizedDescription)
        }
    }

    private func saveTheme() {
        let images = pending.isEmpty ? current : pending
        let design = DialerThemeLibrary.Design(images: images, zoom: pending.isEmpty ? 1 : iconZoom)
        let title = themeName, store = library
        busy = true
        Task {
            let result = await Task.detached { Result { try store.save(design, name: title) } }.value
            busy = false
            switch result {
            case .success(let item):
                selectedTheme = pending.isEmpty ? nil : item.id
                selectedThemeZoom = iconZoom
                themeName = ""
                showSaveEditor = false
                await reloadLibrary()
            case .failure(let error): alert = .error(error.localizedDescription)
            }
        }
    }

    private func loadTheme(_ item: DialerThemeLibrary.Item) {
        let store = library
        busy = true
        Task {
            let result = await Task.detached { Result { try store.load(item) } }.value
            busy = false
            switch result {
            case .success(let design):
                pending = design.images
                iconZoom = design.zoom
                selectedTheme = item.id
                selectedThemeZoom = design.zoom
            case .failure(let error): alert = .error(error.localizedDescription)
            }
        }
    }

    private func deleteTheme(_ item: DialerThemeLibrary.Item) {
        let store = library
        busy = true
        Task {
            let result = await Task.detached { Result { try store.delete(item) } }.value
            busy = false
            switch result {
            case .success:
                if selectedTheme == item.id { selectedTheme = nil }
                await reloadLibrary()
            case .failure(let error): alert = .error(error.localizedDescription)
            }
        }
    }

    // MARK: - Actions

    private func load(reset: Bool = false) async {
        if reset || pending.isEmpty { iconZoom = appliedZoom }
        loading = true
        loadError = nil
        if reset {
            pending = [:]
            selectedTheme = nil
            themeImport.clearFeedback()
        }
        let result: Result<DialerThemeStore.Snapshot, Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try DialerThemeStore.load { SamaeLog.shared.append("[dialer] \($0)") }) }
            catch { return .failure(error) }
        }.value
        hasBackup = DialerThemeStore.hasBackup
        loading = false
        switch result {
        case .success(let snap):
            current = snap.previews
        case .failure(let error):
            loadError = error.localizedDescription
        }
    }

    private func apply() {
        guard !busy, hasChanges else { return }
        busy = true
        let images = pending
        let zoom = CGFloat(iconZoom)
        Task {
            let result: Result<Int, Error> = await Task.detached(priority: .userInitiated) {
                do { return .success(try DialerThemeStore.apply(images: images, zoom: zoom) { SamaeLog.shared.append("[dialer] \($0)") }) }
                catch { return .failure(error) }
            }.value
            busy = false
            switch result {
            case .success:
                for (key, data) in images {
                    if let image = UIImage(data: data) {
                        current[key] = Skins.png(from: image, size: CGSize(width: 128, height: 128), zoom: zoom)
                    }
                }
                pending = [:]
                appliedZoom = iconZoom
                hasBackup = DialerThemeStore.hasBackup
                alert = .applied
            case .failure(let error):
                alert = .error(error.localizedDescription)
            }
        }
    }

    private func restore() {
        guard !busy else { return }
        busy = true
        Task {
            let result: Result<Void, Error> = await Task.detached(priority: .userInitiated) {
                do { try DialerThemeStore.restore { SamaeLog.shared.append("[dialer] \($0)") }; return .success(()) }
                catch { return .failure(error) }
            }.value
            busy = false
            if case .failure(let error) = result { alert = .error(error.localizedDescription); return }
            pending = [:]
            await load()
            alert = .applied
        }
    }

    private func resetKeys() {
        guard !busy else { return }
        busy = true
        Task {
            let result: Result<Void, Error> = await Task.detached(priority: .userInitiated) {
                do { try DialerThemeStore.resetCache { SamaeLog.shared.append("[dialer] \($0)") }; return .success(()) }
                catch { return .failure(error) }
            }.value
            busy = false
            if case .failure(let error) = result { alert = .error(error.localizedDescription); return }
            pending = [:]
            app.respring()
        }
    }
}

/// Lists saved passcode themes so their key images can be applied to the dialer.
private struct PasscodeThemePickerForDialer: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @Environment(\.dismiss) private var dismiss
    let onPick: ([Data]) -> Void

    @State private var items: [LockScreenLibrary.Item] = []
    @State private var loading = true
    @State private var error: String?
    private let library = LockScreenLibrary()

    var body: some View {
        NavigationStack {
            List {
                if loading {
                    HStack { ProgressView(); Text(L("Loading…")) }
                } else if let error {
                    Text(error).foregroundStyle(.secondary)
                } else if items.isEmpty {
                    Text(L("No saved passcode themes. Create one in Passcode Theme first."))
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(items) { item in
                        Button {
                            apply(item)
                        } label: {
                            Label(item.name, systemImage: "circle.grid.3x3.fill")
                        }
                    }
                }
            }
            .navigationTitle(L("Passcode Themes"))
            .navigationBarTitleDisplayMode(.inline)
            .themedScreenBackground(themeID)
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button(L("Cancel")) { dismiss() } } }
            .task { await load() }
        }
    }

    private func load() async {
        let store = library
        let result: Result<[LockScreenLibrary.Item], Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try store.list()) } catch { return .failure(error) }
        }.value
        loading = false
        switch result {
        case .success(let list): items = list
        case .failure(let e): error = e.localizedDescription
        }
    }

    private func apply(_ item: LockScreenLibrary.Item) {
        let store = library
        Task {
            if let design = try? await Task.detached(operation: { try store.load(item) }).value {
                onPick(design.digits)
            }
            dismiss()
        }
    }
}
