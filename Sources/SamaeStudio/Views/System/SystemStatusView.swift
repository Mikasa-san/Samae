// SPDX-License-Identifier: GPL-3.0-only
//
//  SystemStatusView.swift
//  Samae — Wallpapers › System
//
//  Samae locates the PosterBoard container automatically (Spark), so there is
//  no manual bridge configuration. This page keeps the Launch PosterBoard and
//  Respring actions plus gallery maintenance. App Source, Updates and Credits
//  live in Samae Settings.
//

import SwiftUI
import UniformTypeIdentifiers

struct SystemStatusView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var bridge = PosterBoardBridge.shared

    @State private var confirmResetTarget: PBExtensionTarget?
    @State private var confirmCleanSamaeOnly = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "cpu", tint: .gray, title: L("PosterBoard Status"),
                             detail: L("Reload the wallpaper gallery and manage its cache."))
            }
            .samaeBannerRow()

            Section {
                Button {
                    SamaeShare.openPosterBoardApp()
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "arrow.up.forward.app.fill", tint: .blue); Text(L("Launch PosterBoard (Then Swipe Up to Close)")).foregroundStyle(.primary) }
                }
                Button {
                    bridge.triggerRespring()
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "bolt.horizontal.circle.fill", tint: .orange); Text(L("Respring Device to Reload Gallery")).foregroundStyle(.primary) }
                }
            } header: {
                Text(L("PosterBoard"))
            } footer: {
                Text(L("Samae locates the PosterBoard container automatically. Launch PosterBoard once (then swipe it away) if a newly installed wallpaper hasn't appeared, or respring to reload the gallery."))
            }
            .themedCard()

            Section(L("Backups")) {
                NavigationLink {
                    PosterBoardBackupsView()
                } label: {
                    ToolRow(icon: "archivebox", tint: .indigo, title: L("PosterBoard App Data Backup"),
                            detail: L("Back up and restore PosterBoard app data"))
                }
            }
            .themedCard()

            Section {
                Button {
                    let res = bridge.refreshGalleryCacheNonDestructive()
                    SamaeHaptics.notify(res.0 ? .success : .error)
                    alertTitle = res.0 ? L("Gallery Cache Refreshed") : L("Action Failed")
                    alertMessage = res.1
                    showAlert = true
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "arrow.triangle.2.circlepath", tint: .teal); Text(L("Refresh Gallery Cache (Non-Destructive)")).foregroundStyle(.primary) }
                }

                Button {
                    confirmCleanSamaeOnly = true
                } label: {
                    HStack(spacing: 12) { SamaeIconBadge(icon: "sparkles.square.filled.on.square", tint: .orange); Text(L("Remove Samae-Injected Wallpapers Only")).foregroundStyle(.primary) }
                }

                Menu {
                    ForEach(PBExtensionTarget.allCases) { target in
                        Button(role: .destructive) { confirmResetTarget = target } label: {
                            Text(target.displayName)
                        }
                    }
                } label: {
                    Label(L("Reset Extension Descriptors…"), systemImage: "trash.slash").foregroundStyle(.red)
                }
            } header: {
                Text(L("Gallery Maintenance & Cleanup"))
            } footer: {
                Text(L("Samae-only cleanup removes tracked Samae wallpapers."))
            }
            .themedCard()
        }
        .navigationTitle(L("PosterBoard Status"))
        .themedScreenBackground(themeID)
        .confirmationDialog(
            L("Remove Samae Wallpapers?"),
            isPresented: $confirmCleanSamaeOnly,
            titleVisibility: .visible
        ) {
            Button(L("Clean Samae Wallpapers"), role: .destructive) {
                let res = bridge.removeSamaeInjectedDescriptorsOnly()
                if let err = res.1 {
                    SamaeHaptics.notify(.error)
                    alertTitle = L("Cleanup Failed"); alertMessage = err
                } else {
                    SamaeHaptics.notify(.success)
                    alertTitle = L("Cleanup Complete")
                    alertMessage = L("Removed \(res.0) Samae descriptor(s) and refreshed gallery cache.")
                }
                showAlert = true
            }
            Button(L("Cancel"), role: .cancel) {}
        }
        .confirmationDialog(
            L("Reset Extension Directory"),
            isPresented: Binding(get: { confirmResetTarget != nil }, set: { if !$0 { confirmResetTarget = nil } }),
            titleVisibility: .visible
        ) {
            if let target = confirmResetTarget {
                Button(L("Reset \(target.displayName)"), role: .destructive) {
                    let res = bridge.resetExtensionDescriptors(for: target)
                    confirmResetTarget = nil
                    SamaeHaptics.notify(res.0 ? .success : .error)
                    alertTitle = res.0 ? L("Directory Reset") : L("Reset Failed")
                    alertMessage = res.0
                        ? L("Custom descriptors cleared. Reopen PosterBoard or reboot to restore stock defaults.")
                        : res.1
                    showAlert = true
                }
            }
            Button(L("Cancel"), role: .cancel) { confirmResetTarget = nil }
        } message: {
            Text(L("Clears all descriptor folders in the selected PosterBoard extension."))
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }
}

private struct PosterBoardBackupsView: View {
    private enum PickerMode {
        case source
        case restore(PosterBoardFolderBackup.Record)
        case destination
    }

    @AppStorage("Samae.posterBoardBackupSource") private var sourceBookmark = Data()
    @AppStorage("Samae.posterBoardBackupDestination") private var destinationBookmark = Data()
    @State private var restoreDestination: URL?
    @State private var mode: PickerMode?
    @State private var showPicker = false
    @State private var source: URL?
    @State private var scanned: PosterBoardFolderBackup.Summary?
    @State private var records: [PosterBoardFolderBackup.Record] = []
    @State private var activity: String?
    @State private var message: String?

    var body: some View {
        List {
            Section {
                Button {
                    openPicker(.source)
                } label: {
                    ToolRow(icon: "folder", tint: .indigo,
                            title: source == nil ? L("Choose App Data Folder") : L("Change App Data Folder"),
                            detail: source?.lastPathComponent ?? L("Choose the PosterBoard app data folder in Files"))
                }
                .buttonStyle(.plain)
                .disabled(activity != nil)

                if let source, let scanned {
                    LabeledContent(L("Data size"), value: scanned.sizeLabel)
                    LabeledContent(L("Files"), value: scanned.fileCount.formatted())
                    Button(L("Save Backup"), systemImage: "archivebox") { save(source) }
                        .disabled(activity != nil)
                    Button(L("Scan Again"), systemImage: "arrow.clockwise") { scan(source, remember: false) }
                        .disabled(activity != nil)
                }

                if let activity { ProgressView(activity) }
            } header: {
                Text(L("App Data"))
            }
            .themedCard()

            Section {
                if records.isEmpty {
                    Text(L("No PosterBoard backups yet.")).foregroundStyle(.secondary)
                }
                ForEach(records) { record in
                    Button {
                        if let restoreDestination {
                            restore(record, to: restoreDestination, remember: false)
                        } else {
                            openPicker(.restore(record))
                        }
                    } label: {
                        ToolRow(icon: "arrow.uturn.backward", tint: .blue, title: record.libraryOnly == true ? L("Restore Backup")
                                    : String(format: L("Restore %@"), record.name),
                                detail: record.date.formatted(date: .abbreviated, time: .shortened)
                                    + " · " + record.summary.sizeLabel)
                    }
                    .buttonStyle(.plain)
                    .accessibilityHint(L("Restore this backup to a folder in Files"))
                    .disabled(activity != nil)
                }
                if restoreDestination != nil {
                    Button(L("Change Restore Folder"), systemImage: "folder") { openPicker(.destination) }
                        .disabled(activity != nil)
                }
            } header: {
                Text(L("Saved Backups"))
            } footer: {
                if let restoreDestination {
                    Text(String(format: L("Restores are saved to %@."), restoreDestination.lastPathComponent))
                } else if !records.isEmpty {
                    Text(L("Choose a restore folder the first time you restore a backup."))
                }
            }
            .themedCard()
        }
        .navigationTitle(L("PosterBoard App Data Backup"))
        .samaeScreen()
        .task {
            records = PosterBoardFolderBackup.records()
            restoreDestination = resolveBookmark(destinationBookmark)
            if let rememberedSource = resolveBookmark(sourceBookmark), source == nil, activity == nil {
                scan(rememberedSource, remember: false)
            }
        }
        .fileImporter(isPresented: $showPicker, allowedContentTypes: [.folder]) { result in
            let selection = mode
            mode = nil
            switch result {
            case .success(let url):
                switch selection {
                case .source: scan(url, remember: true)
                case .restore(let record): restore(record, to: url, remember: true)
                case .destination:
                    restoreDestination = url
                    destinationBookmark = bookmark(for: url)
                case .none: break
                }
            case .failure(let error): message = error.localizedDescription
            }
        }
        .alert(L("PosterBoard App Data Backup"), isPresented: Binding(
            get: { message != nil }, set: { if !$0 { message = nil } }
        )) {
            Button(L("OK"), role: .cancel) { message = nil }
        } message: {
            Text(message ?? "")
        }
    }

    private func openPicker(_ selected: PickerMode) {
        mode = selected
        showPicker = true
    }

    private func bookmark(for url: URL) -> Data {
        guard url.startAccessingSecurityScopedResource() else { return Data() }
        defer { url.stopAccessingSecurityScopedResource() }
        return (try? url.bookmarkData(options: .minimalBookmark)) ?? Data()
    }

    private func resolveBookmark(_ bookmark: Data) -> URL? {
        guard !bookmark.isEmpty else { return nil }
        var isStale = false
        guard let url = try? URL(resolvingBookmarkData: bookmark, bookmarkDataIsStale: &isStale),
              !isStale, url.startAccessingSecurityScopedResource() else { return nil }
        url.stopAccessingSecurityScopedResource()
        return url
    }

    private func scan(_ url: URL, remember: Bool) {
        activity = L("Scanning app data…")
        source = nil
        scanned = nil
        Task {
            defer { activity = nil }
            do {
                let summary = try await Task.detached { try PosterBoardFolderBackup.scan(url) }.value
                source = url
                scanned = summary
                if remember { sourceBookmark = bookmark(for: url) }
            } catch { message = error.localizedDescription }
        }
    }

    private func save(_ url: URL) {
        activity = L("Saving backup…")
        Task {
            defer { activity = nil }
            do {
                let record = try await Task.detached { try PosterBoardFolderBackup.save(url) }.value
                scanned = record.summary
                records.insert(record, at: 0)
                message = L("Backup saved.")
            } catch { message = error.localizedDescription }
        }
    }

    private func restore(_ record: PosterBoardFolderBackup.Record, to url: URL, remember: Bool) {
        activity = L("Restoring backup…")
        Task {
            defer { activity = nil }
            do {
                let name = try await Task.detached { try PosterBoardFolderBackup.restore(record, to: url) }.value
                if remember {
                    restoreDestination = url
                    destinationBookmark = bookmark(for: url)
                }
                message = record.libraryOnly == true ? L("Backup restored.") : String(format: L("Restored to %@."), name)
            } catch { message = error.localizedDescription }
        }
    }
}

/// Copies folders the user granted access to through the document picker.
enum PosterBoardFolderBackup {
    struct Summary: Codable, Sendable {
        let bytes: Int64
        let fileCount: Int
        var sizeLabel: String { ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file) }
    }

    struct Record: Codable, Identifiable, Sendable {
        let id: UUID
        let name: String
        let date: Date
        let summary: Summary
        let libraryOnly: Bool?
    }

    private struct Entry {
        let url: URL
        let path: String
        let directory: Bool
        let bytes: Int64
    }

    private static let fm = FileManager.default
    private static var root: URL {
        URL.documentsDirectory.appendingPathComponent("Samae/PosterBoardBackups", isDirectory: true)
    }

    static func records() -> [Record] {
        let folders = (try? fm.contentsOfDirectory(at: root, includingPropertiesForKeys: nil,
                                                   options: [.skipsHiddenFiles])) ?? []
        return folders.compactMap { url in
            guard let bytes = try? Data(contentsOf: url.appendingPathComponent("backup.json")),
                  let record = try? JSONDecoder().decode(Record.self, from: bytes),
                  url.lastPathComponent == record.id.uuidString else { return nil }
            return record
        }.sorted { $0.date > $1.date }
    }

    static func scan(_ folder: URL) throws -> Summary {
        let scoped = folder.startAccessingSecurityScopedResource()
        defer { if scoped { folder.stopAccessingSecurityScopedResource() } }
        return summarize(try entries(in: library(in: folder)))
    }

    static func save(_ folder: URL) throws -> Record {
        let scoped = folder.startAccessingSecurityScopedResource()
        defer { if scoped { folder.stopAccessingSecurityScopedResource() } }
        let files = try entries(in: library(in: folder))
        let record = Record(id: UUID(), name: "Library", date: .now, summary: summarize(files), libraryOnly: true)
        let stage = root.appendingPathComponent("." + record.id.uuidString, isDirectory: true)
        defer { try? fm.removeItem(at: stage) }
        try copy(files, to: stage.appendingPathComponent("Data", isDirectory: true))
        try JSONEncoder().encode(record).write(to: stage.appendingPathComponent("backup.json"), options: .atomic)
        try fm.moveItem(at: stage, to: root.appendingPathComponent(record.id.uuidString, isDirectory: true))
        return record
    }

    static func restore(_ record: Record, to folder: URL) throws -> String {
        let scoped = folder.startAccessingSecurityScopedResource()
        defer { if scoped { folder.stopAccessingSecurityScopedResource() } }
        let backup = root.appendingPathComponent(record.id.uuidString, isDirectory: true)
            .appendingPathComponent("Data", isDirectory: true)
        let destination = folder.resolvingSymlinksInPath().path
        let backupRoot = root.resolvingSymlinksInPath().path
        guard destination != backupRoot, !destination.hasPrefix(backupRoot + "/") else {
            throw CocoaError(.fileWriteInvalidFileName)
        }
        let suffix = String(UUID().uuidString.prefix(8))
        let standardDestination = folder.appendingPathComponent("Library", isDirectory: true)
        let target: URL
        if record.libraryOnly == true, !fm.fileExists(atPath: standardDestination.path) {
            target = standardDestination
        } else {
            let name = record.libraryOnly == true ? "Library-" + suffix : "PosterBoard " + suffix
            target = folder.appendingPathComponent(name, isDirectory: true)
        }
        let files = try entries(in: backup)
        let stage = folder.appendingPathComponent("." + UUID().uuidString, isDirectory: true)
        defer { try? fm.removeItem(at: stage) }
        try copy(files, to: stage)
        try fm.moveItem(at: stage, to: target)
        return target.lastPathComponent
    }

    private static func library(in selection: URL) throws -> URL {
        try validateSource(selection)
        let folder = selection.lastPathComponent == "Library"
            ? selection : selection.appendingPathComponent("Library", isDirectory: true)
        let values = try? folder.resourceValues(forKeys: [.isDirectoryKey, .isSymbolicLinkKey])
        guard values?.isDirectory == true, values?.isSymbolicLink == false else {
            throw CocoaError(.fileReadInvalidFileName, userInfo: [
                NSLocalizedDescriptionKey: L("Choose a folder in Files that contains PosterBoard app data.")
            ])
        }
        return folder
    }

    private static func validateSource(_ folder: URL) throws {
        let source = folder.resolvingSymlinksInPath().path
        let backup = root.resolvingSymlinksInPath().path
        guard source != backup, !backup.hasPrefix(source + "/"), !source.hasPrefix(backup + "/") else {
            throw CocoaError(.fileReadInvalidFileName, userInfo: [
                NSLocalizedDescriptionKey: L("Choose a data folder outside Samae’s backup library.")
            ])
        }
    }

    private static func entries(in folder: URL) throws -> [Entry] {
        let folder = folder.standardizedFileURL
        let prefix = folder.path.hasSuffix("/") ? folder.path : folder.path + "/"
        let keys: Set<URLResourceKey> = [.isDirectoryKey, .isRegularFileKey, .isSymbolicLinkKey, .fileSizeKey]
        var scanError: Error?
        guard let iterator = fm.enumerator(at: folder, includingPropertiesForKeys: Array(keys), errorHandler: { _, error in
            scanError = error
            return false
        }) else { throw CocoaError(.fileReadNoPermission) }

        var files: [Entry] = []
        for case let url as URL in iterator {
            try Task.checkCancellation()
            let path = url.standardizedFileURL.path
            guard path.hasPrefix(prefix) else { throw CocoaError(.fileReadInvalidFileName) }
            let values = try url.resourceValues(forKeys: keys)
            guard values.isSymbolicLink != true, values.isRegularFile == true || values.isDirectory == true else {
                // Do not copy a link or special file out of the selected folder.
                throw CocoaError(.fileReadUnsupportedScheme)
            }
            files.append(Entry(url: url, path: String(path.dropFirst(prefix.count)),
                               directory: values.isDirectory == true, bytes: Int64(values.fileSize ?? 0)))
        }
        if let scanError { throw scanError }
        return files
    }

    private static func summarize(_ entries: [Entry]) -> Summary {
        let files = entries.filter { !$0.directory }
        return Summary(bytes: files.reduce(0) { $0 + $1.bytes }, fileCount: files.count)
    }

    private static func copy(_ entries: [Entry], to destination: URL) throws {
        try fm.createDirectory(at: destination, withIntermediateDirectories: true)
        for entry in entries {
            try Task.checkCancellation()
            let target = destination.appendingPathComponent(entry.path)
            if entry.directory {
                try fm.createDirectory(at: target, withIntermediateDirectories: true)
            } else {
                try fm.createDirectory(at: target.deletingLastPathComponent(), withIntermediateDirectories: true)
                try fm.copyItem(at: entry.url, to: target)
            }
        }
    }
}
