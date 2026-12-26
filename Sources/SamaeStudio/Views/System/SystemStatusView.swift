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
    @ObservedObject private var bridge = PosterBoardBridge.shared
    @State private var scanned: PosterBoardFolderBackup.Summary?
    @State private var records: [PosterBoardFolderBackup.Record] = []
    @State private var activity: String?
    @State private var message: String?
    @State private var restoreTarget: PosterBoardFolderBackup.Record?

    private var container: URL? {
        let path = bridge.containerPath.trimmingCharacters(in: .whitespacesAndNewlines)
        let url = URL(fileURLWithPath: path, isDirectory: true).standardizedFileURL
        let parent = url.deletingLastPathComponent().path
        guard UUID(uuidString: url.lastPathComponent) != nil,
              ["/var/mobile/Containers/Data/Application", "/private/var/mobile/Containers/Data/Application"].contains(parent)
        else { return nil }
        return url
    }

    var body: some View {
        List {
            Section {
                if let scanned {
                    LabeledContent(L("Data size"), value: scanned.sizeLabel)
                    LabeledContent(L("Files"), value: scanned.fileCount.formatted())
                    Button(L("Save Backup"), systemImage: "archivebox") { save() }
                        .disabled(activity != nil)
                } else if activity == nil {
                    Text(L("PosterBoard app data is unavailable. Check access in System."))
                        .foregroundStyle(.secondary)
                }
                if let activity { ProgressView(activity) }
                Button(L("Scan Again"), systemImage: "arrow.clockwise") { scan() }
                    .disabled(activity != nil)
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
                        restoreTarget = record
                    } label: {
                        ToolRow(icon: "arrow.uturn.backward", tint: .blue, title: L("Restore Backup"),
                                detail: record.date.formatted(date: .abbreviated, time: .shortened)
                                    + " · " + record.summary.sizeLabel)
                    }
                    .buttonStyle(.plain)
                    .disabled(activity != nil || container == nil || record.libraryOnly != true)
                }
            } header: {
                Text(L("Saved Backups"))
            }
            .themedCard()
        }
        .navigationTitle(L("PosterBoard App Data Backup"))
        .samaeScreen()
        .task {
            records = PosterBoardFolderBackup.records()
            scan()
        }
        .confirmationDialog(L("Restore PosterBoard app data?"), isPresented: Binding(
            get: { restoreTarget != nil }, set: { if !$0 { restoreTarget = nil } }
        ), titleVisibility: .visible) {
            Button(L("Restore Backup"), role: .destructive) {
                if let record = restoreTarget { restore(record) }
                restoreTarget = nil
            }
            Button(L("Cancel"), role: .cancel) { restoreTarget = nil }
        } message: {
            Text(L("This replaces the current PosterBoard app data with the selected backup."))
        }
        .alert(L("PosterBoard App Data Backup"), isPresented: Binding(
            get: { message != nil }, set: { if !$0 { message = nil } }
        )) {
            Button(L("OK"), role: .cancel) { message = nil }
        } message: {
            Text(message ?? "")
        }
    }

    private func scan() {
        guard activity == nil else { return }
        guard let container else {
            scanned = nil
            return
        }
        activity = L("Scanning app data…")
        scanned = nil
        Task {
            defer { activity = nil }
            do {
                scanned = try await Task.detached { try PosterBoardFolderBackup.scan(container) }.value
            } catch { message = error.localizedDescription }
        }
    }

    private func save() {
        guard activity == nil, let container else { return }
        activity = L("Saving backup…")
        Task {
            defer { activity = nil }
            do {
                let record = try await Task.detached { try PosterBoardFolderBackup.save(container) }.value
                scanned = record.summary
                records.insert(record, at: 0)
                message = L("Backup saved.")
            } catch { message = error.localizedDescription }
        }
    }

    private func restore(_ record: PosterBoardFolderBackup.Record) {
        guard activity == nil, let container else { return }
        activity = L("Restoring backup…")
        Task {
            defer { activity = nil }
            do {
                try await Task.detached { try PosterBoardFolderBackup.restoreAppData(record, to: container) }.value
                scanned = try? await Task.detached { try PosterBoardFolderBackup.scan(container) }.value
                message = L("Backup restored.")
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

    /// Restore the saved Library into the existing app container, retaining the
    /// previous copy until the replacement has been installed successfully.
    static func restoreAppData(_ record: Record, to container: URL) throws {
        guard record.libraryOnly == true else { throw CocoaError(.fileReadUnsupportedScheme) }
        try validateSource(container)
        let target = try library(in: container)
        let backup = root.appendingPathComponent(record.id.uuidString, isDirectory: true)
            .appendingPathComponent("Data", isDirectory: true)
        let files = try entries(in: backup)
        let suffix = UUID().uuidString
        let stage = container.appendingPathComponent(".samae-restore-" + suffix, isDirectory: true)
        let previous = container.appendingPathComponent(".samae-previous-" + suffix, isDirectory: true)
        defer { try? fm.removeItem(at: stage) }
        try copy(files, to: stage)
        try fm.moveItem(at: target, to: previous)
        do {
            try fm.moveItem(at: stage, to: target)
        } catch {
            do {
                try fm.moveItem(at: previous, to: target)
            } catch {
                throw CocoaError(.fileWriteUnknown, userInfo: [
                    NSLocalizedDescriptionKey: String(format: L("Restore failed. The previous data is at %@."), previous.path)
                ])
            }
            throw error
        }
        try? fm.removeItem(at: previous)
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
