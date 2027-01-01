// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontPackApplier.swift
//  Samae
//
//  Applies F0nt-style packs through Samae's Terminus file backend. Each target
//  is backed up first, fitted to the original size (WOFF2 when necessary) and
//  remembered for re-apply. An applied SFUI pack also generates the battery
//  and Lock Screen clock fonts unless the pack carries its own copies.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import Foundation

struct SamaeFontApplyOutcome {
    var appliedPaths: [String] = []
    var companionPaths: [String] = []
    var skipped: [SamaeFontPackSkipped] = []
    var failures: [String] = []
    var warnings: [String] = []
    var considered: Int = 0

    var appliedCount: Int { appliedPaths.count }
    var companionCount: Int { companionPaths.count }
    var isComplete: Bool { failures.isEmpty }
    var hasChanges: Bool { !appliedPaths.isEmpty || !companionPaths.isEmpty }
}

enum SamaeFontPackApplier {
    static let statusBarTarget = SamaeStatusBarFontBuilder.targetPath
    static let clockTargets = SamaeClockFontBuilder.candidatePaths

    // MARK: - Public entry points

    static func applyPack(
        at url: URL,
        progress: (@Sendable (String) -> Void)? = nil
    ) async -> SamaeFontApplyOutcome {
        let data: Data
        do {
            data = try Data(contentsOf: url, options: [.mappedIfSafe])
        } catch {
            var outcome = SamaeFontApplyOutcome()
            outcome.failures.append("Unable to read font pack: \(error.localizedDescription)")
            return outcome
        }
        return await applyPack(archiveData: data, progress: progress)
    }

    static func applyPack(
        archiveData: Data,
        progress: (@Sendable (String) -> Void)? = nil
    ) async -> SamaeFontApplyOutcome {
        var outcome = SamaeFontApplyOutcome()
        guard SamaeTerminusAccess.ensureAccess() else {
            outcome.failures.append(SamaeTerminusAccess.statusText.isEmpty
                                     ? "Terminus is not active." : SamaeTerminusAccess.statusText)
            return outcome
        }

        let plan: SamaeFontPackPlan
        do {
            plan = try SamaeFontPack.plan(archiveData: archiveData)
        } catch {
            outcome.failures.append("Font pack: \(error.localizedDescription)")
            return outcome
        }
        outcome.skipped = plan.skipped
        outcome.considered = plan.jobs.count + plan.skipped.count
        guard !plan.jobs.isEmpty else {
            if plan.skipped.isEmpty {
                outcome.failures.append("No font in the ZIP matches a system font.")
            }
            return outcome
        }

        let seenTargets = Set(plan.jobs.map(\.targetPath))
        let clearsKeyboard = plan.jobs.contains { SamaeAppliedFontStore.isKeyboardFont($0.targetPath) }
        if clearsKeyboard {
            await clearKeyboardCache(&outcome)
        }

        var appliedSFUI: Data?
        let count = plan.jobs.count
        for (index, job) in plan.jobs.enumerated() {
            progress?("Applying \(job.relativeName) (\(index + 1)/\(count))…")
            let fontData: Data
            do {
                fontData = try SamaeFontPack.extract(entry: job.entry, from: archiveData)
            } catch {
                outcome.skipped.append(SamaeFontPackSkipped(
                    relativeName: job.relativeName,
                    reason: error.localizedDescription))
                continue
            }
            switch await writeTarget(data: fontData, path: job.targetPath,
                                     label: "pack:\(job.relativeName)") {
            case .success:
                outcome.appliedPaths.append(job.targetPath)
                if (job.targetPath as NSString).lastPathComponent == "SFUI.ttf" {
                    appliedSFUI = fontData
                }
            case .failure(let reason):
                outcome.failures.append("\(job.relativeName): \(reason)")
            }
        }

        if let sfui = appliedSFUI {
            if !seenTargets.contains(statusBarTarget) {
                progress?("Building the battery font from SFUI…")
                switch await applyStatusBarFont(fromSFUI: sfui) {
                case .success(let path): outcome.companionPaths.append(path)
                case .skipped: break
                case .failure(let reason): outcome.warnings.append(reason)
                }
            }
            if !clockTargets.contains(where: { seenTargets.contains($0) }) {
                progress?("Building the Lock Screen clock font from SFUI…")
                switch await applyClockFont(fromSFUI: sfui) {
                case .success(let path): outcome.companionPaths.append(path)
                case .skipped: break
                case .failure(let reason): outcome.warnings.append(reason)
                }
            }
        }
        return outcome
    }

    /// F0nt's batch import: each file is applied to the existing system font
    /// with the same file name. Files without a matching target are reported,
    /// never written to a guessed path.
    static func applySystemFontFiles(
        _ urls: [URL],
        progress: (@Sendable (String) -> Void)? = nil
    ) async -> SamaeFontApplyOutcome {
        var outcome = SamaeFontApplyOutcome()
        outcome.considered = urls.count
        guard SamaeTerminusAccess.ensureAccess() else {
            outcome.failures.append(SamaeTerminusAccess.statusText.isEmpty
                                     ? "Terminus is not active." : SamaeTerminusAccess.statusText)
            return outcome
        }
        let supported = SamaeFontPack.fontExtensions
        var seenTargets = Set<String>()
        var jobs: [(url: URL, target: String, data: Data)] = []
        for url in urls {
            guard supported.contains(url.pathExtension.lowercased()) else {
                outcome.skipped.append(SamaeFontPackSkipped(
                    relativeName: url.lastPathComponent,
                    reason: "unsupported font file"))
                continue
            }
            if url.lastPathComponent.lowercased().contains("applecoloremoji") {
                outcome.skipped.append(SamaeFontPackSkipped(
                    relativeName: url.lastPathComponent,
                    reason: "use the Emoji import so both collections are replaced"))
                continue
            }
            guard let target = SamaeFontPack.resolveTargetPath(for: url.lastPathComponent) else {
                outcome.skipped.append(SamaeFontPackSkipped(
                    relativeName: url.lastPathComponent,
                    reason: "no matching system font on this device"))
                continue
            }
            guard seenTargets.insert(target).inserted else { continue }
            do {
                let data = try Data(contentsOf: url, options: [.mappedIfSafe])
                guard !data.isEmpty else {
                    outcome.skipped.append(SamaeFontPackSkipped(
                        relativeName: url.lastPathComponent, reason: "empty file"))
                    continue
                }
                jobs.append((url, target, data))
            } catch {
                outcome.skipped.append(SamaeFontPackSkipped(
                    relativeName: url.lastPathComponent, reason: error.localizedDescription))
            }
        }
        guard !jobs.isEmpty else { return outcome }
        if jobs.contains(where: { SamaeAppliedFontStore.isKeyboardFont($0.target) }) {
            await clearKeyboardCache(&outcome)
        }

        var appliedSFUI: Data?
        for (index, job) in jobs.enumerated() {
            progress?("Applying \(job.url.lastPathComponent) (\(index + 1)/\(jobs.count))…")
            switch await writeTarget(data: job.data, path: job.target,
                                     label: "font-file:\(job.url.lastPathComponent)") {
            case .success:
                outcome.appliedPaths.append(job.target)
                if (job.target as NSString).lastPathComponent == "SFUI.ttf" {
                    appliedSFUI = job.data
                }
            case .failure(let reason):
                outcome.failures.append("\(job.url.lastPathComponent): \(reason)")
            }
        }
        if let sfui = appliedSFUI {
            if !seenTargets.contains(statusBarTarget) {
                switch await applyStatusBarFont(fromSFUI: sfui) {
                case .success(let path): outcome.companionPaths.append(path)
                case .skipped: break
                case .failure(let reason): outcome.warnings.append(reason)
                }
            }
            if !clockTargets.contains(where: { seenTargets.contains($0) }) {
                switch await applyClockFont(fromSFUI: sfui) {
                case .success(let path): outcome.companionPaths.append(path)
                case .skipped: break
                case .failure(let reason): outcome.warnings.append(reason)
                }
            }
        }
        return outcome
    }

    /// F0nt's emoji mode: one AppleColorEmoji collection replaces both copies
    /// the system can use. The file is fitted to each target independently.
    static func applyEmojiFile(
        at url: URL,
        progress: (@Sendable (String) -> Void)? = nil
    ) async -> SamaeFontApplyOutcome {
        var outcome = SamaeFontApplyOutcome()
        outcome.considered = 2
        guard SamaeTerminusAccess.ensureAccess() else {
            outcome.failures.append(SamaeTerminusAccess.statusText.isEmpty
                                     ? "Terminus is not active." : SamaeTerminusAccess.statusText)
            return outcome
        }
        guard ["ttc", "ttf", "otf", "woff2"].contains(url.pathExtension.lowercased()) else {
            outcome.failures.append("Choose an emoji font (.ttc / .ttf / .otf / .woff2).")
            return outcome
        }
        let data: Data
        do {
            data = try Data(contentsOf: url, options: [.mappedIfSafe])
        } catch {
            outcome.failures.append("Unable to read emoji font: \(error.localizedDescription)")
            return outcome
        }
        guard !data.isEmpty else {
            outcome.failures.append("The emoji font is empty.")
            return outcome
        }
        let targets = [
            "/System/Library/Fonts/CoreAddition/AppleColorEmoji-160px.ttc",
            "/System/Library/Fonts/Core/AppleColorEmoji.ttc",
        ].filter { FileManager.default.fileExists(atPath: $0) }
        guard !targets.isEmpty else {
            outcome.failures.append("Apple Color Emoji was not found on this build.")
            return outcome
        }
        outcome.considered = targets.count
        for (index, target) in targets.enumerated() {
            progress?("Applying emoji (\(index + 1)/\(targets.count))…")
            switch await writeTarget(data: data, path: target, label: "emoji") {
            case .success(let fitted):
                _ = fitted
                outcome.appliedPaths.append(target)
            case .failure(let reason):
                outcome.failures.append("\((target as NSString).lastPathComponent): \(reason)")
            }
        }
        return outcome
    }

    // MARK: - Companion fonts

    enum CompanionResult {
        case success(String)
        case skipped
        case failure(String)
    }

    static func applyStatusBarFont(fromSFUI sfui: Data) async -> CompanionResult {
        let path = statusBarTarget
        guard FileManager.default.fileExists(atPath: path),
              SamaeFontBackupStore.ensureBackup(of: path),
              let template = currentOrBackup(path), !template.isEmpty else { return .skipped }
        switch SamaeStatusBarFontBuilder.build(sfui: sfui, template: template, length: template.count) {
        case .success(let font):
            switch await writeTarget(data: font, path: path, label: "statusbar-font") {
            case .success: return .success(path)
            case .failure(let reason): return .failure("Battery font: \(reason)")
            }
        case .failure(let error):
            return .failure("Battery font skipped: \(error.description)")
        }
    }

    static func applyClockFont(fromSFUI sfui: Data) async -> CompanionResult {
        guard let path = clockTargets.first(where: { FileManager.default.fileExists(atPath: $0) }),
              SamaeFontBackupStore.ensureBackup(of: path),
              let template = currentOrBackup(path), !template.isEmpty else { return .skipped }
        switch SamaeClockFontBuilder.build(source: sfui, template: template) {
        case .success(let font):
            switch await writeTarget(data: font, path: path, label: "clock-font") {
            case .success: return .success(path)
            case .failure(let reason): return .failure("Lock Screen clock font: \(reason)")
            }
        case .failure(let error):
            return .failure("Lock Screen clock font skipped: \(error.description)")
        }
    }

    private static func currentOrBackup(_ path: String) -> Data? {
        if let original = SamaeFontBackupStore.original(of: path), !original.isEmpty {
            return original
        }
        return try? Data(contentsOf: URL(fileURLWithPath: path), options: [.mappedIfSafe])
    }

    // MARK: - Writing

    private enum WriteResult {
        case success(Data)
        case failure(String)
    }

    private static func writeTarget(data: Data, path: String, label: String) async -> WriteResult {
        var st = stat()
        guard stat(path, &st) == 0, st.st_size > 0 else {
            return .failure("system font target is missing")
        }
        let targetSize = Int(st.st_size)
        let fitted: Data
        switch SamaeFontFitter.fit(data, targetSize: targetSize) {
        case .fits(let bytes, let compressed):
            fitted = bytes
            if compressed {
                SamaeLog.shared.append(
                    "[fonts] compressed \(path) with WOFF2: \(data.count) -> \(bytes.count) / \(targetSize)")
            }
        case .tooLarge(let size, let target):
            let name = (path as NSString).lastPathComponent
            return .failure("too large: \(size) bytes even as WOFF2; \(name) only has \(target) bytes")
        }
        guard SamaeFontBackupStore.ensureBackup(of: path) else {
            return .failure("could not back up the original; refusing to overwrite")
        }
        let result = await SamaeTerminusFileBackend.shared.stageOrWriteAsync(
            data: fitted, targetPath: path, label: label)
        guard result.ok else { return .failure(result.message) }
        SamaeAppliedFontStore.remember(path: path, data: fitted)
        return .success(fitted)
    }

    private static func clearKeyboardCache(_ outcome: inout SamaeFontApplyOutcome) async {
        let result = await SamaeFontKeyboardCache.clear()
        if !result.ok {
            outcome.warnings.append("Keyboard cache not cleared: \(result.error)")
        } else {
            SamaeLog.shared.append("[fonts] cleared \(result.removed) keyboard cache items")
        }
    }
}

/// Persistent copies of individually chosen system-font files, matching F0nt's
/// "Add font files" workflow. The file name selects the system target: SFUI.ttf
/// updates the system font, Keycaps.ttc the keyboard, and so on.
struct SamaeSystemFontImport: Identifiable, Codable, Equatable {
    var id: String { path }
    let name: String
    let path: String
}

enum SamaeSystemFontImportLibrary {
    static let extensions: Set<String> = SamaeFontPack.fontExtensions
    static let folderName = "SystemFontImports"
    static let emojiFileName = "CustomAppleColorEmoji.ttc"

    static var directory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(folderName, isDirectory: true)
    }

    static var emojiURL: URL { directory.appendingPathComponent(emojiFileName) }

    static func list() -> [SamaeSystemFontImport] {
        let names = (try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? []
        return names
            .filter { extensions.contains(($0 as NSString).pathExtension.lowercased()) }
            .filter { $0 != emojiFileName }
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
            .map { SamaeSystemFontImport(name: $0, path: directory.appendingPathComponent($0).path) }
    }

    static var hasEmoji: Bool {
        FileManager.default.fileExists(atPath: emojiURL.path)
    }

    @discardableResult
    static func importFonts(_ urls: [URL]) -> (items: [SamaeSystemFontImport], failures: [String]) {
        var items: [SamaeSystemFontImport] = []
        var failures: [String] = []
        let fm = FileManager.default
        do {
            try fm.createDirectory(at: directory, withIntermediateDirectories: true)
        } catch {
            return ([], ["\(directory.path): \(error.localizedDescription)"])
        }
        for url in urls {
            let name = url.lastPathComponent
            guard extensions.contains(url.pathExtension.lowercased()) else {
                failures.append("\(name): unsupported font file")
                continue
            }
            let accessed = url.startAccessingSecurityScopedResource()
            defer { if accessed { url.stopAccessingSecurityScopedResource() } }
            let destination = directory.appendingPathComponent(name)
            do {
                if fm.fileExists(atPath: destination.path) { try fm.removeItem(at: destination) }
                try fm.copyItem(at: url, to: destination)
                items.append(SamaeSystemFontImport(name: name, path: destination.path))
            } catch {
                failures.append("\(name): \(error.localizedDescription)")
            }
        }
        return (items, failures)
    }

    @discardableResult
    static func importEmoji(_ url: URL) -> String? {
        let accessed = url.startAccessingSecurityScopedResource()
        defer { if accessed { url.stopAccessingSecurityScopedResource() } }
        let fm = FileManager.default
        do {
            try fm.createDirectory(at: directory, withIntermediateDirectories: true)
            if fm.fileExists(atPath: emojiURL.path) { try fm.removeItem(at: emojiURL) }
            try fm.copyItem(at: url, to: emojiURL)
            return nil
        } catch {
            return error.localizedDescription
        }
    }

    static func remove(_ item: SamaeSystemFontImport) {
        try? FileManager.default.removeItem(atPath: item.path)
    }

    static func removeEmoji() {
        try? FileManager.default.removeItem(at: emojiURL)
    }
}
