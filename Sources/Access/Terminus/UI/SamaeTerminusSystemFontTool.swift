// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusSystemFontTool.swift
//  System font & Emoji manager: local import, CoreText live preview, and remote
//  font repository catalog with serialized Terminus file writes.
//

import CoreText
import SwiftUI
import UIKit
import UniformTypeIdentifiers
import Darwin

enum SamaeTerminusFontTarget: String, CaseIterable, Identifiable {
    case regular
    case chinese
    case mono
    case italic
    case emoji

    var id: String { rawValue }

    var title: String {
        switch self {
        case .regular: return L("Regular")
        case .chinese: return L("Chinese")
        case .mono: return L("Mono")
        case .italic: return L("Italic")
        case .emoji: return L("Emoji")
        }
    }

    var summary: String {
        switch self {
        case .regular:
            return L("Main system font. Fonts with Chinese glyphs also update Chinese text; Latin-only fonts update English only.")
        case .chinese:
            return L("Updates Chinese UI text only while keeping your English font unchanged.")
        case .mono:
            return L("Updates the system monospace font.")
        case .italic:
            return L("Updates the system italic font.")
        case .emoji:
            return L("Updates the system Emoji font.")
        }
    }

    var systemPath: String {
        switch self {
        case .regular: return "/System/Library/Fonts/Core/SFUI.ttf"
        case .chinese:
            // PingFang is the Chinese system font, not SFUI. The CoreUI copy
            // is the one used by the system UI; CorePrivate is the newer
            // FontServices registry location on some iOS 27 builds.
            let paths = [
                "/System/Library/Fonts/CoreUI/PingFang.ttc",
                "/System/Library/PrivateFrameworks/FontServices.framework/CorePrivate/PingFangUI.ttc",
            ]
            return paths.first(where: { FileManager.default.fileExists(atPath: $0) }) ?? paths[0]
        case .mono: return "/System/Library/Fonts/Core/SFUIMono.ttf"
        case .italic: return "/System/Library/Fonts/Core/SFUIItalic.ttf"
        case .emoji: return "/System/Library/Fonts/CoreAddition/AppleColorEmoji-160px.ttc"
        }
    }

    /// UPM and vertical metrics the system font cache still holds for this
    /// target (measured from the iOS 27.2.1 originals).
    var originalUPM: Double {
        switch self {
        case .chinese: return 1028
        case .emoji: return 0
        default: return 2048
        }
    }

    var cachedAscent: Double { self == .chinese ? 884 : 1950 }
    var cachedDescent: Double { self == .chinese ? 144 : 494 }

    var postScriptBase: String {
        switch self {
        case .chinese: return ".PingFangUITextSC"
        case .mono: return ".SFUIMono"
        case .emoji: return ".AppleColorEmoji"
        default: return ".SFUI"
        }
    }

    var fontFamily: String {
        switch self {
        case .chinese: return ".PingFang UI SC"
        case .mono: return ".SF UI Mono"
        case .emoji: return "Apple Color Emoji"
        default: return ".SF UI"
        }
    }

    /// Build the naming profile for the imported font. SFUI/Mono/Italic are
    /// single-face system files, while PingFangUI.ttc is a collection with
    /// hidden .PingFangSC-<weight> faces.
    func portOptions(for source: Data) -> SamaeTerminusFontPorter.PortOptions {
        _ = source
        switch self {
        case .regular:
            // The real SFUI.ttf is one variable face (nameID 25 .SystemSFUI),
            // not a collection; iOS computes label widths via that face.
            return .init(postScriptNames: [".SFUI-Regular"], styleNames: ["Regular"],
                         family: ".SF UI", singleFace: true, matchMetrics: false,
                         fullName: "System Font", namePrefix: ".SystemSFUI")
        case .italic:
            return .init(postScriptNames: [".SFUI-RegularItalic"], styleNames: ["Regular Italic"],
                         family: ".SF UI", singleFace: true, matchMetrics: false,
                         fullName: "System Font Regular Italic", namePrefix: ".SystemSFUI")
        case .mono:
            return .init(postScriptNames: [".SFUIMono-Regular"], styleNames: ["Regular"],
                         family: ".SF UI Mono", singleFace: true, matchMetrics: false,
                         fullName: "System Font", namePrefix: ".SystemSFUIMono")
        case .chinese:
            // A single static face behaves correctly in the system UI; a
            // collection here made UIKit compute near-zero advances on iOS 27.
            // Missing weights fall back to this face.
            return .init(postScriptNames: [".PingFangUITextSC-Regular"], styleNames: ["Regular"],
                         family: ".PingFang UI SC", singleFace: true, matchMetrics: false,
                         fullName: ".PingFang UI Text SC", namePrefix: nil)
        case .emoji:
            return .init(postScriptNames: [], styleNames: [], family: "Apple Color Emoji",
                         singleFace: false, matchMetrics: false)
        }
    }
}

/// Keeps a pristine copy of the original SFUI variable font, which is the
/// skeleton needed by the system-font patch (names, fvar instances and axes).
enum SamaeTerminusFontTemplateStore {
    private static var docsURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    private static var sfuiBackupURL: URL {
        docsURL.appendingPathComponent("SFUI-original.ttf")
    }
    private static var pingFangBackupURL: URL {
        docsURL.appendingPathComponent("PingFangUI-original.ttc")
    }

    private static func looksLikeOriginalSFUI(_ data: Data) -> Bool {
        data.count > 7_000_000
            && SamaeTerminusFontPorter.hasTable(data, "fvar")
            && SamaeTerminusFontPorter.hasTable(data, "gvar")
    }

    /// The original PingFang collection is a variable TTC (32 faces on the
    /// builds checked so far). Samae Terminus's replacement is a static 232-face TTC.
    /// Size alone is insufficient because the sealed target keeps its original
    /// byte length after page-cache overwrites, so check the face count too.
    private static func looksLikeOriginalPingFang(_ data: Data) -> Bool {
        guard data.count > 50_000_000 else { return false }
        let faces = SamaeTerminusFontPorter.faceCount(data)
        return faces > 1 && faces <= 64
    }

    static func originalSFUIBackup() -> Data? {
        guard let data = try? Data(contentsOf: sfuiBackupURL), looksLikeOriginalSFUI(data) else { return nil }
        return data
    }

    static func originalPingFangBackup() -> Data? {
        guard let data = try? Data(contentsOf: pingFangBackupURL), looksLikeOriginalPingFang(data) else { return nil }
        return data
    }

    /// Uses a previously captured pristine SFUI. If none exists and the
    /// current system file is still original, captures it now.
    static func originalSFUI() -> Data? {
        if let data = originalSFUIBackup() { return data }
        let systemURL = URL(fileURLWithPath: SamaeTerminusFontTarget.regular.systemPath)
        guard let data = try? Data(contentsOf: systemURL), looksLikeOriginalSFUI(data) else {
            return nil
        }
        try? data.write(to: sfuiBackupURL, options: .atomic)
        return data
    }

    /// Captures the stock PingFangUI.ttc before it is first replaced.
    static func originalPingFangUI() -> Data? {
        if let data = originalPingFangBackup() { return data }
        let systemURL = URL(fileURLWithPath: SamaeTerminusFontTarget.chinese.systemPath)
        guard let data = try? Data(contentsOf: systemURL), looksLikeOriginalPingFang(data) else {
            return nil
        }
        try? data.write(to: pingFangBackupURL, options: .atomic)
        return data
    }
}

struct SamaeTerminusImportedFont: Identifiable, Codable, Equatable {
    var id: String { path }
    let name: String
    let path: String
}

struct SamaeTerminusFontInspection {
    let fileSize: Int64
    let hasCJK: Bool?
    let latinMissing: [String]
    let cgFont: CGFont?
}

struct SamaeTerminusFontRepoFeed: Decodable, Identifiable {
    var id: String { name }
    let name: String
    let author: String
    let icon: String?
    let fonts: [SamaeTerminusFontRepoEntry]
    let emojis: [SamaeTerminusFontRepoEntry]

    enum CodingKeys: String, CodingKey {
        case name = "repo_name"
        case author = "repo_author"
        case icon = "repo_icon"
        case fonts
        case emojis
        case emoji
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = try c.decode(String.self, forKey: .name)
        author = try c.decodeIfPresent(String.self, forKey: .author) ?? ""
        icon = try c.decodeIfPresent(String.self, forKey: .icon)
        fonts = try c.decodeIfPresent([SamaeTerminusFontRepoEntry].self, forKey: .fonts) ?? []
        emojis = try c.decodeIfPresent([SamaeTerminusFontRepoEntry].self, forKey: .emojis)
            ?? c.decodeIfPresent([SamaeTerminusFontRepoEntry].self, forKey: .emoji)
            ?? []
    }
}

struct SamaeTerminusFontRepoEntry: Decodable, Identifiable {
    var id: String { url }
    let name: String
    let url: String
    let format: String?
}

struct SamaeTerminusFontRepoState: Identifiable {
    let id: String
    let url: String
    var isLoading: Bool
    var error: String?
    var feed: SamaeTerminusFontRepoFeed?
}

@MainActor
final class SamaeTerminusFontCatalogStore: ObservableObject {
    static let defaultRepoURL = "https://raw.githubusercontent.com/rooootdev/larafonts/main/fonts.json"
    private static let localFontsKey = "SamaeTerminus.Fonts.local"
    private static let repoURLsKey = "SamaeTerminus.Fonts.repos"

    @Published var localFonts: [SamaeTerminusImportedFont] = []
    @Published var repos: [SamaeTerminusFontRepoState] = []
    @Published var downloadingURLs: Set<String> = []
    @Published private(set) var inspections: [String: SamaeTerminusFontInspection] = [:]
    @Published private(set) var repoPreviewFonts: [String: CGFont] = [:]

    private var inspectingPaths: Set<String> = []
    private var loadingRepoPreviews: Set<String> = []
    private var repoURLs: [String] = []

    init() {
        localFonts = Self.loadLocalFonts()
        repoURLs = Self.loadRepoURLs()
    }

    func importLocalFont(from url: URL) throws {
        let accessed = url.startAccessingSecurityScopedResource()
        defer { if accessed { url.stopAccessingSecurityScopedResource() } }

        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folder = docs.appendingPathComponent("CustomFonts", isDirectory: true)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)

        let destination = folder.appendingPathComponent(url.lastPathComponent)
        if fm.fileExists(atPath: destination.path) {
            try fm.removeItem(at: destination)
        }
        try fm.copyItem(at: url, to: destination)

        // Keep the imported file untouched; it is converted per target right
        // before each write (SFUI and PingFang need different names/metrics).
        let name = url.deletingPathExtension().lastPathComponent
        let item = SamaeTerminusImportedFont(name: name, path: destination.path)
        localFonts.removeAll { $0.path == item.path }
        localFonts.insert(item, at: 0)
        inspections.removeValue(forKey: item.path)
        inspectingPaths.remove(item.path)
        Self.saveLocalFonts(localFonts)
        inspectFontIfNeeded(at: item.path)
    }

    /// Kept for call sites from older builds; imported files are now kept in
    /// their original form and converted per target at apply time.
    func portExistingFonts() {}

    func removeLocalFont(_ font: SamaeTerminusImportedFont) {
        try? FileManager.default.removeItem(atPath: font.path)
        localFonts.removeAll { $0.id == font.id }
        inspections.removeValue(forKey: font.path)
        inspectingPaths.remove(font.path)
        Self.saveLocalFonts(localFonts)
    }

    func inspectLocalFontsIfNeeded() {
        for font in localFonts {
            inspectFontIfNeeded(at: font.path)
        }
    }

    func inspectFontIfNeeded(at path: String) {
        guard inspections[path] == nil, !inspectingPaths.contains(path) else { return }
        inspectingPaths.insert(path)
        Task.detached(priority: .userInitiated) {
            let inspection = Self.computeInspection(at: path)
            await MainActor.run { [weak self] in
                guard let self else { return }
                self.inspectingPaths.remove(path)
                if let inspection {
                    self.inspections[path] = inspection
                }
            }
        }
    }

    func ensureRepoPreviewLoaded(at path: String) {
        guard repoPreviewFonts[path] == nil, !loadingRepoPreviews.contains(path) else { return }
        loadingRepoPreviews.insert(path)
        Task.detached(priority: .utility) {
            let cgFont = Self.loadCGFont(at: path)
            await MainActor.run { [weak self] in
                guard let self else { return }
                self.loadingRepoPreviews.remove(path)
                if let cgFont {
                    self.repoPreviewFonts[path] = cgFont
                }
            }
        }
    }

    func previewFont(forPath path: String, size: CGFloat = 17) -> Font {
        if let cgFont = inspections[path]?.cgFont ?? repoPreviewFonts[path] {
            let ctFont = CTFontCreateWithGraphicsFont(cgFont, size, nil, nil)
            return Font(ctFont as UIFont)
        }
        return .system(size: size)
    }

    func fileSize(at path: String) -> Int64 {
        if let cached = inspections[path] { return cached.fileSize }
        return (try? FileManager.default.attributesOfItem(atPath: path)[.size] as? Int64) ?? 0
    }

    nonisolated private static func loadCGFont(at path: String) -> CGFont? {
        guard let data = try? Data(contentsOf: URL(fileURLWithPath: path)) as CFData,
              let provider = CGDataProvider(data: data) else { return nil }
        return CGFont(provider)
    }

    nonisolated private static func computeInspection(at path: String) -> SamaeTerminusFontInspection? {
        let url = URL(fileURLWithPath: path)
        let size = (try? FileManager.default.attributesOfItem(atPath: path)[.size] as? Int64) ?? 0
        guard let raw = try? Data(contentsOf: url) else {
            return SamaeTerminusFontInspection(fileSize: size, hasCJK: nil, latinMissing: [], cgFont: nil)
        }
        let cov = SamaeTerminusFontPorter.coverage(raw)
        let cgFont: CGFont? = {
            guard let provider = CGDataProvider(data: raw as CFData) else { return nil }
            return CGFont(provider)
        }()
        return SamaeTerminusFontInspection(
            fileSize: Int64(raw.count),
            hasCJK: cov.map { $0.cjkSampleMissing == 0 },
            latinMissing: cov?.latinComplete == false ? (cov?.latinMissing ?? []) : [],
            cgFont: cgFont
        )
    }

    func refreshRepos() async {
        let urls = repoURLs
        repos = urls.map { SamaeTerminusFontRepoState(id: $0, url: $0, isLoading: true, error: nil, feed: nil) }

        await withTaskGroup(of: (String, Result<SamaeTerminusFontRepoFeed, Error>).self) { group in
            for urlString in urls {
                group.addTask {
                    do {
                        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
                        let (data, _) = try await URLSession.shared.data(from: url)
                        let feed = try JSONDecoder().decode(SamaeTerminusFontRepoFeed.self, from: data)
                        return (urlString, .success(feed))
                    } catch {
                        return (urlString, .failure(error))
                    }
                }
            }

            for await (urlString, result) in group {
                guard let idx = repos.firstIndex(where: { $0.url == urlString }) else { continue }
                repos[idx].isLoading = false
                switch result {
                case .success(let feed):
                    repos[idx].feed = feed
                    repos[idx].error = nil
                case .failure(let error):
                    repos[idx].feed = nil
                    repos[idx].error = error.localizedDescription
                }
            }
        }
    }

    func addRepo(_ urlString: String) async {
        let trimmed = urlString.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, URL(string: trimmed) != nil, !repoURLs.contains(trimmed) else { return }
        repoURLs.append(trimmed)
        Self.saveRepoURLs(repoURLs)
        await refreshRepos()
    }

    func removeRepo(_ urlString: String) {
        guard urlString != Self.defaultRepoURL else { return }
        repoURLs.removeAll { $0 == urlString }
        if repoURLs.isEmpty { repoURLs = [Self.defaultRepoURL] }
        Self.saveRepoURLs(repoURLs)
        Task { await refreshRepos() }
    }

    func localCacheURL(for entry: SamaeTerminusFontRepoEntry, repoName: String, isEmoji: Bool) -> URL? {
        guard let remoteURL = URL(string: entry.url) else { return nil }
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let root = docs.appendingPathComponent(isEmoji ? "EmojiRepos" : "FontRepos", isDirectory: true)
            .appendingPathComponent(Self.sanitize(repoName), isDirectory: true)
        return root.appendingPathComponent(remoteURL.lastPathComponent)
    }

    func download(_ entry: SamaeTerminusFontRepoEntry, repoName: String, isEmoji: Bool) async throws -> URL {
        guard let remoteURL = URL(string: entry.url),
              let destURL = localCacheURL(for: entry, repoName: repoName, isEmoji: isEmoji) else {
            throw URLError(.badURL)
        }
        if FileManager.default.fileExists(atPath: destURL.path) {
            if !isEmoji { ensureRepoPreviewLoaded(at: destURL.path) }
            return destURL
        }
        downloadingURLs.insert(entry.url)
        defer { downloadingURLs.remove(entry.url) }

        let (tempURL, _) = try await URLSession.shared.download(from: remoteURL)
        let fm = FileManager.default
        try fm.createDirectory(at: destURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        if fm.fileExists(atPath: destURL.path) {
            try fm.removeItem(at: destURL)
        }
        try fm.moveItem(at: tempURL, to: destURL)
        if !isEmoji { ensureRepoPreviewLoaded(at: destURL.path) }
        return destURL
    }

    private static func sanitize(_ name: String) -> String {
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "._-"))
        return String(name.unicodeScalars.map { allowed.contains($0) ? Character($0) : "_" })
    }

    private static func loadLocalFonts() -> [SamaeTerminusImportedFont] {
        guard let data = UserDefaults.standard.data(forKey: localFontsKey),
              let items = try? JSONDecoder().decode([SamaeTerminusImportedFont].self, from: data) else {
            return []
        }
        let existing = items.filter { FileManager.default.fileExists(atPath: $0.path) }
        if existing.count != items.count { saveLocalFonts(existing) }
        return existing
    }

    private static func saveLocalFonts(_ items: [SamaeTerminusImportedFont]) {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: localFontsKey)
        }
    }

    private static func loadRepoURLs() -> [String] {
        if let data = UserDefaults.standard.data(forKey: repoURLsKey),
           let urls = try? JSONDecoder().decode([String].self, from: data),
           !urls.isEmpty {
            return urls
        }
        return [defaultRepoURL]
    }

    private static func saveRepoURLs(_ urls: [String]) {
        if let data = try? JSONEncoder().encode(urls) {
            UserDefaults.standard.set(data, forKey: repoURLsKey)
        }
    }
}

struct SamaeTerminusSystemFontTool: View {
    @EnvironmentObject private var model: AppModel
    private let registry = SamaeTerminusFileBackend.shared
    @StateObject private var catalog = SamaeTerminusFontCatalogStore()
    @ObservedObject private var sileo = SileoRepoStore.shared

    @State private var target: SamaeTerminusFontTarget = .regular
    @State private var showingImporter = false
    @State private var showingCustomFontPicker = false
    @State private var showingSileoFonts = false
    @AppStorage("samae.terminus.font.customReplacePath") private var customReplacePath = ""
    @State private var showingRepoSheet = false
    @State private var feedback: ToolOperationFeedback?
    @State private var isApplying = false
    @State private var applyingItemID: String?
    @State private var progressTitle = ""
    @State private var progressSubtitle: String?
    @State private var targetSizes: [SamaeTerminusFontTarget: Int64] = [:]
    @State private var showingTargetDetails = false
    @State private var showingRestoreFontsConfirm = false
    @State private var needsSpringBoardRefresh = false
    @State private var refreshSummaryTitle = ""
    @State private var isImporting = false
    // Font library: live preview text (rendered in each font's own glyphs) and
    // a search filter for large imported libraries.
    @State private var previewText = SamaeTerminusSystemFontTool.defaultPreviewText
    @State private var fontSearch = ""
    @State private var applyToAllTargets = false

    /// Default per-font preview string (WCPulse's): one line covering a Chinese
    /// word, full-width punctuation, lowercase Latin and digits.
    static let defaultPreviewText = "一个我爱的字体小预览：（abc123）"

    private var currentTargetSize: Int64 {
        targetSizes[target] ?? 0
    }

    private var isBusy: Bool {
        isApplying || isImporting
    }

    private var filteredLocalFonts: [SamaeTerminusImportedFont] {
        let q = fontSearch.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { return catalog.localFonts }
        return catalog.localFonts.filter { $0.name.lowercased().contains(q) }
    }

    private var bottomBarMode: SamaeTerminusActionBottomBar.Mode {
        guard model.isTerminusUser else { return .hidden }
        if isBusy {
            return .busy(
                title: progressTitle.isEmpty ? L("Applying…") : progressTitle,
                subtitle: progressSubtitle
            )
        }
        if needsSpringBoardRefresh {
            return .refreshReady(
                title: refreshSummaryTitle.isEmpty ? L("Font updated") : refreshSummaryTitle,
                subtitle: L("Refresh SpringBoard to apply the font across the system."),
                actionTitle: L("Refresh"),
                onRefresh: {
                    needsSpringBoardRefresh = false
                    model.respring()
                }
            )
        }
        return .hidden
    }


    var body: some View {
            List {
                Section {
                    SamaeTabHero(icon: "textformat", tint: .indigo, title: L("Font Overwrite"),
                                 detail: L("Choose a target and review available fonts."))
                }
                .samaeBannerRow()

                SamaeTerminusAccessNotice(isActive: model.isTerminusUser)

                Section {
                    Picker(L("Target"), selection: $target) {
                        ForEach(SamaeTerminusFontTarget.allCases) { item in
                            Text(item.title).tag(item)
                        }
                    }
                    .samaeAdaptivePicker()

                    Text(target.summary)
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    if currentTargetSize > 0 {
                        LabeledContent(
                            L("Maximum size"),
                            value: ByteCountFormatter.string(fromByteCount: currentTargetSize, countStyle: .file)
                        )
                    }

                    DisclosureGroup(L("Details"), isExpanded: $showingTargetDetails) {
                        Text(target.systemPath)
                            .font(.caption2.monospaced())
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                } header: {
                    Text(L("Target Font"))
                } footer: {
                    Text(L("Replacement fonts cannot exceed the original file size. A Regular font also regenerates the status-bar battery and Lock Screen clock fonts, unless you use the separate Lock Screen Clock tool afterward. Changes revert after reboot."))
                }
                .themedCard()

                if let feedback {
                    Section {
                        ToolFeedbackRow(feedback: feedback)
                    }
                    .themedCard()
                }

                Section {
                    Button {
                        showingImporter = true
                    } label: {
                        Label(L("Import Local Fonts (.ttf / .ttc / .otf / .deb)"), systemImage: "plus.circle.fill")
                    }
                    .disabled(isBusy)
                    Button {
                        showingSileoFonts = true
                    } label: {
                        Label(L("Browse Sileo Font Repositories"), systemImage: "shippingbox")
                    }
                    .disabled(isBusy)

                    if !catalog.localFonts.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "character.cursor.ibeam").foregroundStyle(.secondary)
                            TextField(L("Preview text"), text: $previewText)
                                .autocorrectionDisabled()
                            if !previewText.isEmpty {
                                Button { previewText = "" } label: { Image(systemName: "xmark.circle.fill") }
                                    .buttonStyle(.plain).foregroundStyle(.secondary)
                            }
                        }
                        if catalog.localFonts.count > 6 {
                            HStack(spacing: 8) {
                                Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                                TextField(L("Search fonts"), text: $fontSearch)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                            }
                        }
                    }

                    if catalog.localFonts.isEmpty {
                        Text(L("Import font files to preview and apply them. You can import many at once."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    } else {
                        if target != .emoji {
                            Toggle(L("Apply to all text targets"), isOn: $applyToAllTargets)
                                .disabled(isBusy)
                        }
                        ForEach(filteredLocalFonts) { font in
                            localFontRow(font)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        catalog.removeLocalFont(font)
                                    } label: {
                                        Label(L("Delete"), systemImage: "trash")
                                    }
                                    .disabled(isBusy)
                                }
                        }
                    }
                } header: {
                    Text(catalog.localFonts.isEmpty
                         ? L("Local Fonts")
                         : L("Local Fonts") + " (\(filteredLocalFonts.count)/\(catalog.localFonts.count))")
                } footer: {
                    Text(applyToAllTargets && target != .emoji
                         ? L("Apply replaces the Regular, Mono and Italic system fonts with the chosen font, and Chinese too when the font has Chinese glyphs. Emoji stays unchanged. Some targets may be too small; failures are reported after applying.")
                         : L("Each row renders the preview text in that font. Select a target above, then tap Apply on any font. Swipe left to delete. Font .deb packages are extracted into this library, and their original .deb files are kept in Samae > Packages."))
                }
                .themedCard()

                Section {
                    HStack(spacing: 8) {
                        Image(systemName: "point.topleft.down.curvedto.point.bottomright.up")
                            .foregroundStyle(.secondary)
                        TextField("/System/Library/Fonts/Core/SFUIRounded.ttf",
                                  text: $customReplacePath)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .font(.footnote.monospaced())
                        if !customReplacePath.isEmpty {
                            Button { customReplacePath = "" } label: {
                                Image(systemName: "xmark.circle.fill")
                            }
                            .buttonStyle(.plain).foregroundStyle(.secondary)
                        }
                    }
                    if let size = customTargetSize {
                        Text(String(format: L("Target file: %@ · original %@"),
                                    (customReplacePath as NSString).lastPathComponent,
                                    ByteCountFormatter.string(fromByteCount: size, countStyle: .file)))
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    Button {
                        showingCustomFontPicker = true
                    } label: {
                        Label(L("Pick a font and replace this path"), systemImage: "arrow.left.arrow.right")
                    }
                    .disabled(isBusy || !customPathIsValidTarget)
                } header: {
                    Text(L("Custom Path Replacement (Advanced)"))
                } footer: {
                    Text(L("Replace the font at any system path with a font you pick — the bytes are written as-is, so pick a complete font that fits. The replacement cannot exceed the original file size. Reverts after reboot."))
                }
                .themedCard()

                ForEach(catalog.repos) { repo in
                    Section {
                        if repo.isLoading {
                            HStack {
                                Text(L("Loading font source…"))
                                    .foregroundStyle(.secondary)
                                Spacer()
                                ProgressView()
                            }
                        } else if let error = repo.error {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(L("Failed to load font source"))
                                    .font(.subheadline)
                                Text(error)
                                    .font(.caption)
                                    .foregroundStyle(.orange)
                            }
                        } else if let feed = repo.feed {
                            let items = target == .emoji ? feed.emojis : feed.fonts
                            if items.isEmpty {
                                Text(L("No matching entries in this source"))
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            } else {
                                ForEach(items) { entry in
                                    repoRow(entry: entry, repoName: feed.name, isEmoji: target == .emoji)
                                }
                            }
                        }
                    } header: {
                        Text(repo.feed?.name ?? repo.url)
                            .textCase(nil)
                    }
                    .themedCard()
                }

                Section {
                    Button(role: .destructive) {
                        showingRestoreFontsConfirm = true
                    } label: {
                        Label(L("Restore Default Fonts"), systemImage: "arrow.uturn.backward.circle")
                    }
                    .disabled(isBusy || !model.isTerminusUser)
                } header: {
                    Text(L("Restore & Reset"))
                } footer: {
                    Text(L("Restores the original system fonts backed up before your first change. Rebooting your device also restores defaults."))
                }
                .themedCard()

                Section {
                    Button {
                        needsSpringBoardRefresh = false
                        model.respring()
                    } label: {
                        Label(L("Refresh SpringBoard"), systemImage: "arrow.clockwise")
                    }
                    .disabled(isBusy)
                }
                .themedCard()
            }
            .safeAreaInset(edge: .bottom) {
                SamaeTerminusActionBottomBar(mode: bottomBarMode)
            }
        .samaeScreen()
        .navigationTitle(L("Font Overwrite"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingRepoSheet = true
                } label: {
                    Image(systemName: "shippingbox")
                }
                .accessibilityLabel(L("Font Repositories"))
            }
        }
        .task {
            refreshTargetSizes()
            catalog.inspectLocalFontsIfNeeded()
            if catalog.repos.isEmpty {
                await catalog.refreshRepos()
            }
        }
        .onChange(of: target) { _ in
            if target == .emoji { applyToAllTargets = false }
            refreshTargetSizes()
        }
        .onChange(of: model.isTerminusUser) { active in
            if active { refreshTargetSizes() }
        }
        .sheet(isPresented: $showingImporter) {
            // asCopy picker: iOS copies the chosen files into a container Samae Terminus
            // owns, so their bytes are readable without a security-scoped
            // bookmark. The plain SwiftUI `.fileImporter` greys out non-owned
            // font files and its security-scoped copy fails for them.
            SamaeTerminusCopyDocumentPicker(types: SamaeTerminusFontTypes.fontAndDebTypes) { urls in
                showingImporter = false
                guard !urls.isEmpty else { return }
                Task { await importSelectedFonts(urls) }
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingSileoFonts) {
            SileoRepoBrowser(kind: .font) { urls in
                showingSileoFonts = false
                Task { await importExtractedFonts(urls, sourceName: L("Sileo font package")) }
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingCustomFontPicker) {
            SamaeTerminusCopyDocumentPicker(types: SamaeTerminusFontTypes.fontTypes) { urls in
                showingCustomFontPicker = false
                guard let url = urls.first else { return }
                Task { await applyRawToCustomPath(url: url) }
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingRepoSheet) {
            FontRepoManagerSheet(catalog: catalog)
        }
        .alert(L("Restore Default Fonts"), isPresented: $showingRestoreFontsConfirm) {
            Button(L("Restore"), role: .destructive) {
                Task { await restoreDefaultFonts() }
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Original system fonts will be written back. Refresh SpringBoard afterward to apply."))
        }
    }

    private func refreshTargetSizes() {
        var sizes: [SamaeTerminusFontTarget: Int64] = [:]
        for item in SamaeTerminusFontTarget.allCases {
            sizes[item] = Self.targetFileSize(item)
        }
        targetSizes = sizes
    }

    @MainActor
    private func importSelectedFonts(_ urls: [URL]) async {
        guard !isBusy else { return }
        isImporting = true
        progressTitle = L("Importing fonts…")
        progressSubtitle = nil
        defer {
            isImporting = false
            progressTitle = ""
            progressSubtitle = nil
        }
        var imported = 0
        var failures: [String] = []
        var firstFont: URL?
        for url in urls {
            if url.pathExtension.lowercased() == "deb" {
                do {
                    let result = try await sileo.importLocalDeb(url, kind: .font)
                    for fontURL in result.fonts {
                        do {
                            try catalog.importLocalFont(from: fontURL)
                            imported += 1
                            if firstFont == nil { firstFont = fontURL }
                        } catch {
                            failures.append("\(fontURL.lastPathComponent): \(error.localizedDescription)")
                        }
                    }
                } catch {
                    failures.append("\(url.lastPathComponent): \(error.localizedDescription)")
                }
            } else {
                do {
                    try catalog.importLocalFont(from: url)
                    imported += 1
                    if firstFont == nil { firstFont = url }
                } catch {
                    failures.append("\(url.lastPathComponent): \(error.localizedDescription)")
                }
            }
        }
        finishFontImport(
            imported: imported, failures: failures, firstFont: firstFont,
            title: urls.count == 1
                ? String(format: L("Imported: %@"), urls[0].lastPathComponent)
                : String(format: L("Imported %d fonts"), imported))
    }

    @MainActor
    private func importExtractedFonts(_ urls: [URL], sourceName: String) async {
        guard !isBusy else { return }
        isImporting = true
        progressTitle = L("Importing fonts…")
        progressSubtitle = sourceName
        defer {
            isImporting = false
            progressTitle = ""
            progressSubtitle = nil
        }
        var imported = 0
        var failures: [String] = []
        var firstFont: URL?
        for fontURL in urls {
            do {
                try catalog.importLocalFont(from: fontURL)
                imported += 1
                if firstFont == nil { firstFont = fontURL }
            } catch {
                failures.append("\(fontURL.lastPathComponent): \(error.localizedDescription)")
            }
        }
        finishFontImport(
            imported: imported, failures: failures, firstFont: firstFont,
            title: String(format: L("Imported %d fonts from %@"), imported, sourceName))
    }

    @MainActor
    private func finishFontImport(imported: Int, failures: [String], firstFont: URL?, title: String) {
        let detail = failures.isEmpty ? nil : failures.prefix(3).joined(separator: "\n")
        guard imported > 0 else {
            feedback = ToolOperationFeedback(kind: .error,
                title: L("Could not import font"), detail: detail)
            return
        }
        // Auto-select the matching target so a Chinese font doesn't land on the
        // small English (SFUI) slot and look "too large".
        if let firstFont, let data = try? Data(contentsOf: firstFont),
           let detected = Self.detectTarget(fromData: data) {
            target = detected
        }
        feedback = ToolOperationFeedback(
            kind: failures.isEmpty ? .info : .warning,
            title: title,
            detail: detail)
    }

    nonisolated private static func targetFileSize(_ target: SamaeTerminusFontTarget) -> Int64 {
        var st = stat()
        return stat(target.systemPath, &st) == 0 ? Int64(st.st_size) : 0
    }

    private static func fileSize(atPath path: String) -> Int64 {
        var st = stat()
        return stat(path, &st) == 0 ? Int64(st.st_size) : 0
    }

    /// Pick the target an imported font actually fits, so users don't land on
    /// English (SFUI) with a Chinese font and see a misleading "too large".
    /// A PingFang / CJK font belongs in the Chinese slot (the only one large
    /// enough); SFUI / Latin-only fonts belong in Regular.
    nonisolated private static func detectTarget(fromData data: Data) -> SamaeTerminusFontTarget? {
        let ps = (SamaeTerminusFontPorter.postScriptName(data) ?? "").lowercased()
        if ps.contains("pingfang") { return .chinese }
        if ps.contains("sfui") || ps.contains("sfpro") || ps.contains("sf-pro") || ps.contains(".sf") {
            return .regular
        }
        if let coverage = SamaeTerminusFontPorter.coverage(data), coverage.cjkSampleMissing == 0 {
            return .chinese
        }
        return .regular
    }

    /// A custom replacement target is valid when the user typed an absolute path
    /// to an existing, non-empty file (an existing system font to overwrite).
    private var customPathIsValidTarget: Bool {
        let p = customReplacePath.trimmingCharacters(in: .whitespacesAndNewlines)
        return p.hasPrefix("/") && Self.fileSize(atPath: p) > 0
    }

    private var customTargetSize: Int64? {
        let p = customReplacePath.trimmingCharacters(in: .whitespacesAndNewlines)
        guard p.hasPrefix("/") else { return nil }
        let size = Self.fileSize(atPath: p)
        return size > 0 ? size : nil
    }

    /// Raw-replace the font at a user-specified system path with the picked
    /// font. No per-target metric/name rewriting: the bytes are written as-is,
    /// so the user must pick a complete, fitting font. Size-validated against
    /// the original (in-place writes cannot grow the file).
    private func applyRawToCustomPath(url: URL) async {
        let path = customReplacePath.trimmingCharacters(in: .whitespacesAndNewlines)
        guard path.hasPrefix("/") else { return }
        guard !isBusy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            let reason = SamaeTerminusAccess.statusText
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("Terminus is not active"),
                detail: reason.isEmpty ? L("System file access is not available.") : reason)
            return
        }
        let original = Self.fileSize(atPath: path)
        guard original > 0 else {
            feedback = ToolOperationFeedback(
                kind: .error,
                title: L("Could not import font"),
                detail: String(format: L("No file exists at %@."), path))
            return
        }
        guard let data = try? Data(contentsOf: url), !data.isEmpty else {
            feedback = ToolOperationFeedback(
                kind: .error, title: L("Could not read font file"),
                technicalDetails: url.lastPathComponent)
            return
        }
        guard Int64(data.count) <= original else {
            feedback = ToolOperationFeedback(
                kind: .error,
                title: L("Replacement is too large"),
                detail: String(format: L("The chosen font (%@) is larger than the original (%@) and cannot be written in place."),
                               ByteCountFormatter.string(fromByteCount: Int64(data.count), countStyle: .file),
                               ByteCountFormatter.string(fromByteCount: original, countStyle: .file)))
            return
        }

        isApplying = true
        progressTitle = String(format: L("Applying %@…"), url.lastPathComponent)
        defer { isApplying = false; progressTitle = ""; progressSubtitle = nil }

        guard SamaeFontBackupStore.ensureBackup(of: path) else {
            isApplying = false
            feedback = ToolOperationFeedback(
                kind: .error, title: L("Could not back up the original"),
                detail: L("Samae will not overwrite a font it cannot restore."))
            return
        }
        let result = await registry.stageOrWriteAsync(
            data: data, targetPath: path, label: "font:custom")
        if result.ok {
            _ = SamaeAppliedFontStore.remember(path: path, data: data)
            feedback = ToolOperationFeedback(
                kind: .info,
                title: String(format: L("Replaced %@"), (path as NSString).lastPathComponent),
                detail: L("Refresh SpringBoard or reboot to see the change."))
            needsSpringBoardRefresh = true
        } else {
            feedback = ToolOperationFeedback(
                kind: .error, title: L("Could not apply font"),
                technicalDetails: result.message)
        }
    }

    private enum FontFitEvaluation {
        case ready
        case missingChineseForTarget
        case exceedsSize(limit: Int64)
    }

    private func evaluateFit(fontSize: Int64, hasCJK: Bool?) -> FontFitEvaluation {
        let targets: [SamaeTerminusFontTarget]
        if applyToAllTargets && target != .emoji {
            // Enable the row from the main targets; Mono and Italic are attempted
            // too and any size failure is reported per target after applying.
            targets = (hasCJK == true) ? [.regular, .chinese] : [.regular]
        } else if target == .chinese {
            if hasCJK == false { return .missingChineseForTarget }
            targets = [.chinese]
        } else if target == .regular {
            targets = (hasCJK == true) ? [.regular, .chinese] : [.regular]
        } else {
            targets = [target]
        }

        for t in targets {
            let limit = targetSizes[t] ?? Self.targetFileSize(t)
            if limit > 0 && fontSize > limit {
                return .exceedsSize(limit: limit)
            }
        }
        return .ready
    }

    @ViewBuilder
    private func localFontRow(_ font: SamaeTerminusImportedFont) -> some View {
        let inspection = catalog.inspections[font.path]
        let fontSize = inspection?.fileSize ?? catalog.fileSize(at: font.path)
        let fit = evaluateFit(fontSize: fontSize, hasCJK: inspection?.hasCJK)
        let isThisApplying = applyingItemID == font.id
        let canApply: Bool = {
            guard model.isTerminusUser, !isBusy else { return false }
            if case .ready = fit { return true }
            return false
        }()

        let sizeText = ByteCountFormatter.string(fromByteCount: fontSize, countStyle: .file)
        let coverageText: String? = {
            guard target != .emoji, let hasCJK = inspection?.hasCJK else { return nil }
            return hasCJK ? L("Latin & Chinese") : L("Latin only")
        }()
        let metaLine = coverageText.map { "\(sizeText) · \($0)" } ?? sizeText

        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(font.name)
                    .font(catalog.previewFont(forPath: font.path, size: 17))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                    .truncationMode(.tail)

                Text(previewText.isEmpty ? Self.defaultPreviewText : previewText)
                    .font(catalog.previewFont(forPath: font.path, size: 15))
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .truncationMode(.tail)

                Text(metaLine)
                    .font(.caption)
                    .foregroundStyle(isExceedingSize(fit) ? Color.red : Color.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                switch fit {
                case .missingChineseForTarget:
                    Text(L("No Chinese glyphs for Chinese target"))
                        .font(.caption2)
                        .foregroundStyle(.orange)
                case .exceedsSize(let limit):
                    Text(String(format: L("Exceeds %@ limit"),
                                ByteCountFormatter.string(fromByteCount: limit, countStyle: .file)))
                        .font(.caption2)
                        .foregroundStyle(.red)
                case .ready:
                    if let missing = inspection?.latinMissing, !missing.isEmpty {
                        Text(L("Missing characters") + ": " + missing.joined())
                            .font(.caption2)
                            .foregroundStyle(.orange)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if isThisApplying {
                ProgressView()
                    .controlSize(.small)
                    .frame(minWidth: 58)
            } else {
                Button {
                    Task {
                        await applyFont(
                            itemID: font.id,
                            url: URL(fileURLWithPath: font.path),
                            name: font.name,
                            forcedTarget: nil
                        )
                    }
                } label: {
                    Text(L("Apply"))
                        .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .tint(.accentColor)
                .controlSize(.small)
                .fixedSize()
                .disabled(!canApply)
            }
        }
        .padding(.vertical, 2)
        .onAppear {
            catalog.inspectFontIfNeeded(at: font.path)
        }
    }

    private func isExceedingSize(_ fit: FontFitEvaluation) -> Bool {
        if case .exceedsSize = fit { return true }
        return false
    }

    @ViewBuilder
    private func repoRow(entry: SamaeTerminusFontRepoEntry, repoName: String, isEmoji: Bool) -> some View {
        let localURL = catalog.localCacheURL(for: entry, repoName: repoName, isEmoji: isEmoji)
        let isCached = localURL.map { FileManager.default.fileExists(atPath: $0.path) } ?? false
        let isDownloading = catalog.downloadingURLs.contains(entry.url)
        let isThisApplying = applyingItemID == entry.id

        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.name)
                    .font(isCached && !isEmoji && localURL != nil
                        ? catalog.previewFont(forPath: localURL!.path, size: 17)
                        : .body)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                    .truncationMode(.tail)
                Text(isCached ? L("Downloaded") : L("Available to download"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if isDownloading || isThisApplying {
                ProgressView()
                    .controlSize(.small)
                    .frame(minWidth: 58)
            } else if isCached, let localURL {
                Button {
                    Task {
                        await applyFont(
                            itemID: entry.id,
                            url: localURL,
                            name: entry.name,
                            forcedTarget: isEmoji ? .emoji : nil
                        )
                    }
                } label: {
                    Text(L("Apply"))
                        .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .tint(.accentColor)
                .controlSize(.small)
                .fixedSize()
                .disabled(isBusy || !model.isTerminusUser)
            } else {
                Button {
                    Task {
                        do {
                            let downloaded = try await catalog.download(entry, repoName: repoName, isEmoji: isEmoji)
                            feedback = ToolOperationFeedback(
                                kind: .info,
                                title: String(format: L("Downloaded %@"), downloaded.lastPathComponent)
                            )
                        } catch {
                            feedback = ToolOperationFeedback(
                                kind: .error,
                                title: L("Download failed"),
                                detail: error.localizedDescription
                            )
                        }
                    }
                } label: {
                    Text(L("Download"))
                        .font(.subheadline.weight(.medium))
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.capsule)
                .controlSize(.small)
                .fixedSize()
                .disabled(isBusy)
            }
        }
        .padding(.vertical, 2)
        .onAppear {
            if isCached, !isEmoji, let localURL {
                catalog.ensureRepoPreviewLoaded(at: localURL.path)
            }
        }
    }

    /// A CJK font must go to both SFUI (Latin) and PingFang (Chinese)
    /// because iOS renders Chinese UI text from PingFang, not from SFUI.
    private static func resolveTargets(
        selectedTarget: SamaeTerminusFontTarget,
        forcedTarget: SamaeTerminusFontTarget?,
        hasCJK: Bool,
        allTargets: Bool = false
    ) -> [SamaeTerminusFontTarget] {
        if let forced = forcedTarget { return [forced] }
        if allTargets && selectedTarget != .emoji {
            var targets: [SamaeTerminusFontTarget] = [.regular]
            if hasCJK { targets.append(.chinese) }
            targets.append(.mono)
            targets.append(.italic)
            return targets
        }
        if selectedTarget == .chinese {
            return hasCJK ? [.chinese] : []
        }
        if selectedTarget == .regular {
            return hasCJK ? [.regular, .chinese] : [.regular]
        }
        return [selectedTarget]
    }

    private func applyFont(itemID: String, url: URL, name: String, forcedTarget: SamaeTerminusFontTarget?) async {
        guard !isBusy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            let reason = SamaeTerminusAccess.statusText
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("Terminus is not active"),
                detail: reason.isEmpty ? L("System file access is not available.") : reason)
            return
        }

        isApplying = true
        applyingItemID = itemID
        progressTitle = String(format: L("Preparing %@…"), name)
        progressSubtitle = nil
        feedback = nil

        defer {
            isApplying = false
            applyingItemID = nil
            progressTitle = ""
            progressSubtitle = nil
        }

        let selectedTarget = self.target
        let readResult: (raw: Data?, hasCJK: Bool) = await Task.detached(priority: .userInitiated) {
            guard let data = try? Data(contentsOf: url) else { return (nil, false) }
            let hasCJK = SamaeTerminusFontPorter.coverage(data)?.cjkSampleMissing == 0
            return (data, hasCJK)
        }.value

        guard let raw = readResult.raw else {
            feedback = ToolOperationFeedback(
                kind: .error,
                title: L("Could not read font file"),
                technicalDetails: url.lastPathComponent
            )
            return
        }

        let targets = Self.resolveTargets(
            selectedTarget: selectedTarget,
            forcedTarget: forcedTarget,
            hasCJK: readResult.hasCJK,
            allTargets: applyToAllTargets && forcedTarget == nil && selectedTarget != .emoji
        )
        guard !targets.isEmpty else {
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("No Chinese glyphs found"),
                detail: L("This font has no Chinese glyphs. Choose a font with Chinese coverage to replace Chinese.")
            )
            return
        }

        var succeededTargets: [SamaeTerminusFontTarget] = []
        var failureReasons: [String] = []
        var technicalLines: [String] = []
        var appliedSFUI: Data?

        for (idx, t) in targets.enumerated() {
            progressTitle = String(format: L("Applying %@…"), name)
            progressSubtitle = targets.count > 1
                ? String(format: L("%@ (%d of %d)"), t.title, idx + 1, targets.count)
                : t.title

            let prepared: Result<Data, FontPrepareError> = await Task.detached(priority: .userInitiated) {
                Self.prepareFontData(raw: raw, for: t)
            }.value

            let payload: Data
            switch prepared {
            case .success(let data):
                payload = data
            case .failure(let error):
                failureReasons.append("\(t.title): \(error.userMessage)")
                technicalLines.append("[\(t.title)] \(error.userMessage)")
                continue
            }

            guard SamaeFontBackupStore.ensureBackup(of: t.systemPath) else {
                failureReasons.append("\(t.title): \(L("Could not back up the original"))")
                technicalLines.append("[\(t.title)] could not back up the original; refused to overwrite")
                continue
            }
            let result = await registry.stageOrWriteAsync(
                data: payload,
                targetPath: t.systemPath,
                label: "font-\(name)-\(t.rawValue)"
            )
            technicalLines.append("[\(t.title)] \(result.message)")
            if result.ok {
                succeededTargets.append(t)
                _ = SamaeAppliedFontStore.remember(path: t.systemPath, data: payload)
                if t == .regular { appliedSFUI = payload }
                reloadFontDaemons()
            } else {
                failureReasons.append("\(t.title): \(L("Write failed"))")
            }
        }

        // F0nt parity: the battery percentage and Lock Screen clock do not use
        // SFUI, so regenerate them from the applied Regular font. Both writes
        // go through the same backup and page-cache path; failures stay
        // visible without undoing the system font that was just written.
        if let sfui = appliedSFUI {
            progressTitle = L("Generating battery and clock fonts…")
            progressSubtitle = nil
            switch await SamaeFontPackApplier.applyStatusBarFont(fromSFUI: sfui) {
            case .success:
                technicalLines.append("[Battery] generated from the applied Regular font")
                reloadFontDaemons()
            case .skipped:
                technicalLines.append("[Battery] target not present on this build; skipped")
            case .failure(let reason):
                failureReasons.append(reason)
                technicalLines.append("[Battery] \(reason)")
            }
            switch await SamaeFontPackApplier.applyClockFont(fromSFUI: sfui) {
            case .success:
                technicalLines.append("[Lock Screen clock] generated from the applied Regular font")
                reloadFontDaemons()
            case .skipped:
                technicalLines.append("[Lock Screen clock] target not present on this build; skipped")
            case .failure(let reason):
                failureReasons.append(reason)
                technicalLines.append("[Lock Screen clock] \(reason)")
            }
        }

        refreshTargetSizes()

        let latinOnlyNote: String? = ((selectedTarget == .regular || applyToAllTargets) &&
                                      forcedTarget == nil && !readResult.hasCJK)
            ? L("This font has no Chinese glyphs; Chinese stays on its current font.")
            : nil

        if !succeededTargets.isEmpty && failureReasons.isEmpty {
            needsSpringBoardRefresh = true
            refreshSummaryTitle = String(format: L("Applied “%@”"), name)
            if let latinOnlyNote {
                feedback = ToolOperationFeedback(
                    kind: .info,
                    title: String(format: L("Applied “%@” to %@"), name, succeededTargets.map(\.title).joined(separator: " & ")),
                    detail: latinOnlyNote
                )
            } else {
                feedback = nil
            }
        } else if !succeededTargets.isEmpty {
            needsSpringBoardRefresh = true
            refreshSummaryTitle = L("Partially applied")
            let partialTitle = failureReasons.count == 1
                ? String(format: L("Updated %@, but 1 target failed"),
                         succeededTargets.map(\.title).joined(separator: " & "))
                : String(format: L("Updated %@, but %d targets failed"),
                         succeededTargets.map(\.title).joined(separator: " & "),
                         failureReasons.count)
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: partialTitle,
                detail: failureReasons.joined(separator: " · "),
                technicalDetails: technicalLines.joined(separator: "\n")
            )
        } else {
            feedback = ToolOperationFeedback(
                kind: .error,
                title: L("Could not apply font"),
                detail: failureReasons.first,
                technicalDetails: technicalLines.joined(separator: "\n")
            )
        }
    }

    private enum FontPrepareError: Error {
        case message(String)
        var userMessage: String {
            switch self { case .message(let m): return m }
        }
    }

    /// The UPM and cached line-box metrics to fit the imported font to. These
    /// are read from the actual on-device original font when it is available,
    /// so the fit stays correct across iOS 27.x builds instead of relying on
    /// constants measured from a single build; the per-target constants are
    /// only a fallback when the original cannot be read.
    nonisolated private static func effectiveMetrics(for target: SamaeTerminusFontTarget)
        -> (upm: Double, ascent: Double, descent: Double) {
        let fallback = (upm: target.originalUPM, ascent: target.cachedAscent, descent: target.cachedDescent)
        let original: Data?
        switch target {
        case .regular, .mono, .italic: original = SamaeTerminusFontTemplateStore.originalSFUI()
        case .chinese: original = SamaeTerminusFontTemplateStore.originalPingFangUI()
        case .emoji: return fallback
        }
        guard let original else { return fallback }
        let sfnt = SamaeTerminusFontPorter.tag(original, 0) == "ttcf"
            ? SamaeTerminusFontPorter.ByteReader(data: original, offset: 12).u32() : 0
        guard let m = SamaeTerminusFontPorter.verticalMetrics(original, sfntOffset: sfnt),
              m.unitsPerEm > 0, m.ascent > 0, m.descent < 0 else { return fallback }
        return (upm: Double(m.unitsPerEm), ascent: Double(m.ascent), descent: Double(abs(m.descent)))
    }

    nonisolated private static func prepareFontData(raw: Data, for target: SamaeTerminusFontTarget) -> Result<Data, FontPrepareError> {
        if target == .regular { _ = SamaeTerminusFontTemplateStore.originalSFUI() }
        if target == .chinese { _ = SamaeTerminusFontTemplateStore.originalPingFangUI() }

        let metrics = effectiveMetrics(for: target)
        let limit = targetFileSize(target)
        if target == .emoji {
            if limit > 0, Int64(raw.count) > limit {
                return .failure(.message(String(
                    format: L("Font is %@; target only has %@"),
                    ByteCountFormatter.string(fromByteCount: Int64(raw.count), countStyle: .file),
                    ByteCountFormatter.string(fromByteCount: limit, countStyle: .file)
                )))
            }
            return .success(raw)
        }

        var candidate: Data?
        if target == .chinese {
            if let namesError = SamaeTerminusFontPorter.pingFangNamesError() {
                return .failure(.message(namesError))
            }
            candidate = SamaeTerminusFontPorter.pingFangCollection(
                from: raw,
                fitTarget: (upm: Int(metrics.upm), ascent: metrics.ascent, descent: metrics.descent)
            )
        } else if target == .regular {
            // Use the original SFUI variable font as the skeleton so names, all
            // fvar instances and weights resolve; inject the imported glyphs.
            guard let template = SamaeTerminusFontTemplateStore.originalSFUI() else {
                return .failure(.message(L("Original system font backup is unavailable; reboot once and try again.")))
            }
            // Prefer the vendored font patcher:
            // it keeps SFUI's fvar/STAT identity and names, scales the imported
            // glyphs/metrics to the system UPM, and drops hinting / glyph-index
            // tables that would corrupt rendering — robust for old or unusual
            // source fonts. Fall back to the in-tree portWithSystemSkeleton if it cannot adapt
            // this source.
            var patchError: NSString?
            var patchNote: NSString?
            if let adapted = SamaeTerminusFontPatchAdapt(template, raw, &patchError, &patchNote),
               !adapted.isEmpty {
                candidate = adapted
            } else if let patched = SamaeTerminusFontPorter.portWithSystemSkeleton(
                        source: raw, template: template, targetUPM: Int(metrics.upm),
                        cachedAscent: metrics.ascent, cachedDescent: metrics.descent) {
                candidate = patched
            } else {
                return .failure(.message(
                    (patchError as String?) ?? String(format: L("Could not prepare font for %@"), target.title)))
            }
        } else if var ported = SamaeTerminusFontPorter.port(raw, options: target.portOptions(for: raw)) {
            if SamaeTerminusFontPorter.fitToCachedLineBox(
                &ported, targetUPM: Int(metrics.upm), cachedAscent: metrics.ascent,
                cachedDescent: metrics.descent, cjkOnly: false
            ) != nil {
                candidate = ported
            }
        }

        guard let ported = candidate else {
            return .failure(.message(String(format: L("Could not prepare font for %@"), target.title)))
        }
        if limit > 0, Int64(ported.count) > limit {
            return .failure(.message(String(
                format: L("Font is %@; target only has %@"),
                ByteCountFormatter.string(fromByteCount: Int64(ported.count), countStyle: .file),
                ByteCountFormatter.string(fromByteCount: limit, countStyle: .file)
            )))
        }
        return .success(ported)
    }

    private func restoreDefaultFonts() async {
        guard !isBusy else { return }
        guard SamaeTerminusAccess.ensureAccess() else {
            let reason = SamaeTerminusAccess.statusText
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("Terminus is not active"),
                detail: reason.isEmpty ? L("System file access is not available.") : reason)
            return
        }

        isApplying = true
        progressTitle = L("Restoring default fonts…")
        progressSubtitle = nil
        feedback = nil

        defer {
            isApplying = false
            progressTitle = ""
            progressSubtitle = nil
        }

        // Covers every font written by Font Overwrite, System Font Packs and
        // the generated battery/clock companions. The shared per-build store
        // also imports older Samae backups without overwriting them.
        let result = await SamaeFontBackupStore.restoreAll()
        let restoredCount = result.restored
        let failedCount = result.failures.count
        let technicalLines = result.failures
        if restoredCount == 0, failedCount == 0 {
            feedback = ToolOperationFeedback(
                kind: .info,
                title: L("No font backups found"),
                detail: L("No changed fonts need restoring. A reboot also restores default fonts.")
            )
            return
        }
        if restoredCount > 0 { reloadFontDaemons() }

        refreshTargetSizes()

        if restoredCount > 0 && failedCount == 0 {
            needsSpringBoardRefresh = true
            refreshSummaryTitle = L("Default fonts restored")
            feedback = nil
        } else if restoredCount > 0 {
            needsSpringBoardRefresh = true
            refreshSummaryTitle = L("Partially restored")
            feedback = ToolOperationFeedback(
                kind: .warning,
                title: L("Some default fonts could not be restored"),
                detail: L("Rebooting your device will restore any remaining system fonts."),
                technicalDetails: technicalLines.joined(separator: "\n")
            )
        } else {
            feedback = ToolOperationFeedback(
                kind: .error,
                title: L("Could not restore default fonts"),
                detail: L("Rebooting your device also restores defaults."),
                technicalDetails: technicalLines.joined(separator: "\n")
            )
        }
    }

    private func reloadFontDaemons() {
        // Samae's font overwrite also restarts the lock-screen clock
        // owners. A SpringBoard respring alone leaves chronod/PosterBoard and
        // widget processes holding the previous font.
        for daemon in ["fontd", "com.apple.fontd", "CoreTextServicesD", "chronod", "PosterBoard"] {
            let rc = Self.runCommand("/usr/bin/killall", [daemon])
            if rc == 0 {
                SamaeLog.shared.append("[font] reloaded \(daemon)")
            }
        }
    }

    private static func runCommand(_ path: String, _ args: [String]) -> Int32 {
        var pid: pid_t = 0
        let argv: [UnsafeMutablePointer<CChar>?] = ([path] + args).map { strdup($0) } + [nil]
        defer { argv.forEach { free($0) } }
        let rc = posix_spawn(&pid, path, nil, nil, argv, nil)
        if rc != 0 { return Int32(rc) }
        var status: Int32 = 0
        waitpid(pid, &status, 0)
        return status
    }
}

private struct FontRepoManagerSheet: View {
    @ObservedObject var catalog: SamaeTerminusFontCatalogStore
    @Environment(\.dismiss) private var dismiss
    @State private var showingAddAlert = false
    @State private var newURL = ""

    var body: some View {
        NavigationStack {
            List {
                Section(L("Font Repositories")) {
                    ForEach(catalog.repos) { repo in
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(repo.feed?.name ?? repo.url)
                                    .font(.headline)
                                if let author = repo.feed?.author, !author.isEmpty {
                                    Text(author)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Text(repo.url)
                                    .font(.caption2.monospaced())
                                    .foregroundStyle(.secondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            Spacer()
                            if repo.isLoading {
                                ProgressView()
                            }
                        }
                        .swipeActions {
                            if repo.url != SamaeTerminusFontCatalogStore.defaultRepoURL {
                                Button(role: .destructive) {
                                    catalog.removeRepo(repo.url)
                                } label: {
                                    Label(L("Delete"), systemImage: "trash")
                                }
                            }
                        }
                    }
                }
                .themedCard()
            }
            .samaeScreen()
            .navigationTitle(L("Font Repositories"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Done")) { dismiss() }
                }
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button {
                        Task { await catalog.refreshRepos() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    Button {
                        newURL = ""
                        showingAddAlert = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert(L("Add Font Repository"), isPresented: $showingAddAlert) {
                TextField("https://…/fonts.json", text: $newURL)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.URL)
                    .autocorrectionDisabled()
                Button(L("Add")) {
                    Task { await catalog.addRepo(newURL) }
                }
                Button(L("Cancel"), role: .cancel) {}
            }
        }
    }
}
