// SPDX-License-Identifier: GPL-3.0-only
//
//  PosterTool.swift
//  PosterBoard wallpaper tool: browse the online catalogue or import .tendies
//  packs, review what is ready, then apply through the access transport.
//

import SwiftUI
import UniformTypeIdentifiers
import UIKit
import PhotosUI

@MainActor
struct PosterTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var imports = PosterImports()
    @State private var busy = false
    @State private var showImporter = false
    @State private var showBrowser = false
    @State private var confirmClear = false
    @State private var destination: ImportDestination = .queue
    @State private var videoItem: PhotosPickerItem?
    @State private var showVideoPicker = false
    @State private var videoReverses = false
    @State private var feedback: Feedback?

    private enum ImportDestination: String, CaseIterable, Identifiable {
        case queue = "Ready to Apply"
        case vault = "Vault"

        var id: Self { self }
    }

    private struct Feedback: Identifiable {
        let id = UUID()
        let message: String
        let offersOpen: Bool
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "square.and.arrow.down.fill", tint: .blue,
                             title: L("Import"), detail: L("Bring in wallpaper packs from Files or a custom catalogue."))
            }
            .samaeBannerRow()

            Section {
                Menu {
                    Button(L("Browse Files"), systemImage: "folder") { showImporter = true }
                    Button(L("Choose Video from Photos"), systemImage: "film") { showVideoPicker = true }
                } label: {
                    ToolRow(icon: "folder.fill", tint: .blue, title: L("Choose wallpaper files"),
                            detail: L("Import .tendies, ZIP archives, or short videos"))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(L("Choose wallpaper files"))
                .accessibilityHint(L("Open the import options for files and videos."))
                .accessibilityIdentifier("wallpaper-import-source")
                Picker(L("Import to"), selection: $destination) {
                    ForEach(ImportDestination.allCases) { target in
                        Text(L(target.rawValue)).tag(target)
                    }
                }
            } header: { Text(L("Files")) } footer: {
                Text(destination == .vault
                     ? L("Packs are saved to Vault. Videos up to 12 seconds are applied directly.")
                     : L("Packs are queued for batch apply. Videos up to 12 seconds are applied directly."))
            }
            .themedCard()

            Section(L("Video Options")) {
                Toggle(L("Loop video back and forth"), isOn: $videoReverses)
            }
            .themedCard()

            Section {
                Button { showBrowser = true } label: {
                    ToolRow(icon: "sparkles.rectangle.stack.fill", tint: .teal, title: L("Custom Catalogue"),
                            detail: L("Browse wallpapers from a JSON feed you choose"))
                }
                .buttonStyle(.plain)
            } header: { Text(L("Online")) }
            .themedCard()

            Section {
                if imports.files.isEmpty {
                    ToolRow(icon: "tray", tint: .secondary, title: L("No packs queued"),
                            detail: L("Choose files or add a wallpaper from your custom catalogue."))
                } else {
                    ForEach(imports.files, id: \.self) { url in
                        Label {
                            Text(url.deletingPathExtension().lastPathComponent).lineLimit(1)
                        } icon: {
                            Image(systemName: "doc.richtext").foregroundStyle(.secondary)
                        }
                    }
                    .onDelete { imports.remove(at: $0) }
                    Button(role: .destructive) { confirmClear = true } label: {
                        Label(L("Remove All"), systemImage: "trash")
                    }
                }
            } header: {
                Text(L("Ready to Apply"))
            } footer: {
                if imports.files.count > 5 {
                    Label(L("Apply in batches of five packs or fewer."),
                          systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                }
            }
            .themedCard()

            Section {
                Button { apply() } label: {
                    HStack(spacing: 8) {
                        if busy { ProgressView().tint(.white) } else { Image(systemName: "wand.and.stars") }
                        Text(L("Apply Wallpapers")).fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
                .controlSize(.large)
                .disabled(busy || imports.files.isEmpty)
            } footer: {
                Text(L("Writes the imported wallpaper packs into PosterBoard. Open PosterBoard afterwards and close it from the App Switcher to apply."))
                    .padding(.top, 6)
            }
            .themedCard()


        }
        .navigationTitle(L("Import"))
        .themedScreenBackground(themeID)
        .disabled(busy)
        .overlay { if busy { busyOverlay } }
        .onAppear { imports.reload() }
        .photosPicker(isPresented: $showVideoPicker, selection: $videoItem, matching: .videos)
        .onChange(of: videoItem) { _, item in handleVideo(item) }
        .sheet(isPresented: $showBrowser, onDismiss: { imports.reload() }) {
            TendiesBrowser(imports: imports)
        }
        .fileImporter(isPresented: $showImporter,
                      allowedContentTypes: [UTType(filenameExtension: "tendies") ?? .archive, .zip, .archive, .movie, .video],
                      allowsMultipleSelection: true, onCompletion: importFiles)
        .background(
            Color.clear.alert(L("Remove all added wallpapers?"), isPresented: $confirmClear) {
                Button(L("Remove All"), role: .destructive) { imports.clear() }
                Button(L("Cancel"), role: .cancel) {}
            }
        )
        .alert(Brand.name, isPresented: Binding(
            get: { feedback != nil },
            set: { if !$0 { feedback = nil } }
        ), presenting: feedback) { notice in
            if notice.offersOpen {
                Button(L("Open PosterBoard")) { Self.openPosterBoard() }
                Button(L("OK"), role: .cancel) {}
            } else {
                Button(L("OK"), role: .cancel) {}
            }
        } message: { Text($0.message) }
    }

    private var busyOverlay: some View {
        ZStack {
            Color.black.opacity(0.25).ignoresSafeArea()
            ProgressView(L("Applying…")).padding(20)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
        }
    }

    private func importFiles(_ result: Result<[URL], Error>) {
        guard !busy else { return }
        switch result {
        case .failure(let error):
            feedback = Feedback(message: error.localizedDescription, offersOpen: false)
        case .success(let urls):
            busy = true
            let target = destination
            let reverses = videoReverses
            Task {
                defer { busy = false }
                var saved = 0
                var videos = 0
                var failures: [String] = []
                for url in urls {
                    let hasScope = url.startAccessingSecurityScopedResource()
                    defer { if hasScope { url.stopAccessingSecurityScopedResource() } }
                    do {
                        let type = (try? url.resourceValues(forKeys: [.contentTypeKey]))?.contentType
                        let extensionType = UTType(filenameExtension: url.pathExtension)
                        if [type, extensionType].compactMap({ $0 }).contains(where: {
                            $0.conforms(to: .movie) || $0.conforms(to: .video)
                        }) {
                            try await applyVideo(url, reverses: reverses)
                            videos += 1
                        } else {
                            switch target {
                            case .queue: try imports.append(url)
                            case .vault: try TendiesVaultStore.shared.importExternalTendies(from: url)
                            }
                            saved += 1
                        }
                    } catch {
                        failures.append("\(url.lastPathComponent): \(error.localizedDescription)")
                    }
                }
                if target == .queue { imports.reload() }

                var messages: [String] = []
                if saved > 0, target == .vault || videos > 0 || !failures.isEmpty {
                    let label = target == .vault ? L("Saved %d pack(s) to Vault.") : L("Queued %d pack(s).")
                    messages.append(String(format: label, saved))
                }
                if videos > 0 {
                    messages.append(String(format: L("Added %d video wallpaper(s). Open PosterBoard, then close it from the App Switcher to finish."), videos))
                }
                messages += failures
                if !messages.isEmpty {
                    feedback = Feedback(message: messages.joined(separator: "\n"), offersOpen: videos > 0)
                }
            }
        }
    }

    private func handleVideo(_ item: PhotosPickerItem?) {
        guard let item, !busy else { return }
        busy = true
        let reverses = videoReverses
        Task {
            defer { busy = false; videoItem = nil }
            do {
                guard let movie = try await item.loadTransferable(type: Movie.self) else {
                    feedback = Feedback(message: L("Could not load that video."), offersOpen: false)
                    return
                }
                defer { try? FileManager.default.removeItem(at: movie.url) }
                try await applyVideo(movie.url, reverses: reverses)
                feedback = Feedback(message: L("Video wallpaper added. Open PosterBoard, then close it from the App Switcher to finish."), offersOpen: true)
            } catch {
                feedback = Feedback(message: error.localizedDescription, offersOpen: false)
            }
        }
    }

    private func applyVideo(_ url: URL, reverses: Bool) async throws {
        _ = try await Task.detached(priority: .userInitiated) {
            try await VideoWallpaperStore.importVideo(from: url, autoReverses: reverses) {
                SamaeLog.shared.append("[video] \($0)")
            }
        }.value
    }

    private func apply() {
        guard !busy else { return }
        busy = true
        let files = imports.files
        Task.detached(priority: .userInitiated) {
            let result: Result<PosterStore.Report, Error> = {
                do { return .success(try PosterStore.apply(at: files) { SamaeLog.shared.append("[poster] \($0)") }) }
                catch { return .failure(error) }
            }()
            await MainActor.run {
                busy = false
                switch result {
                case .success(let report):
                        feedback = Feedback(
                        message: String(format: L("Applied %d descriptor(s). Open PosterBoard, then close it from the App Switcher to finish."), report.written),
                        offersOpen: true)
                case .failure(let error):
                    feedback = Feedback(message: L("Failed: ") + error.localizedDescription, offersOpen: false)
                }
            }
        }
    }

    /// Launches PosterBoard so iOS reloads the descriptor store.
    static func openPosterBoard() {
        let cls = objc_getClass("LSApplicationWorkspace") as? NSObject
        let ws = cls?.perform(Selector(("defaultWorkspace")))?.takeUnretainedValue()
        _ = ws?.perform(Selector(("openApplicationWithBundleID:")), with: "com.apple.PosterBoard")
    }
}

// MARK: - Online catalogue

@MainActor
struct TendiesBrowser: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject var imports: PosterImports
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = TendiesVM()
    @AppStorage("Samae.wallpaperCategory") private var categoryRaw = WallpaperCategory.all.rawValue
    @AppStorage("Samae.wallpaperSort") private var sortRaw = WallpaperSort.featured.rawValue
    @AppStorage("Samae.animateWallpaperPreviews") private var animatePreviews = true
    @State private var importError: String?
    @State private var showSource = false
    @State private var sourceDraft = ""

    private var category: WallpaperCategory { WallpaperCategory(rawValue: categoryRaw) ?? .all }
    private var sort: WallpaperSort { WallpaperSort(rawValue: sortRaw) ?? .featured }
    private let columns = [GridItem(.adaptive(minimum: 150, maximum: 230), spacing: 14)]

    var body: some View {
        NavigationStack {
            Group {
                if vm.hasSource {
                    content.samaeSearch(text: $vm.query, prompt: "Search wallpapers")
                } else {
                    content
                }
            }
                .navigationTitle(L("Custom Catalogue"))
                .navigationBarTitleDisplayMode(.inline)
                .themedScreenBackground(themeID)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(L("Done")) { dismiss() }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu {
                            Toggle(isOn: $animatePreviews) {
                                Label(L("Animate previews"), systemImage: "play.rectangle")
                            }
                            Button { Task { await vm.load() } } label: {
                                Label(L("Reload"), systemImage: "arrow.clockwise")
                            }
                            .disabled(vm.loading || !vm.hasSource)
                            Button {
                                openSourceEditor()
                            } label: {
                                Label(L("Wallpaper Source\u{2026}"), systemImage: "link")
                            }
                            .disabled(vm.loading)
                        } label: {
                            Image(systemName: "ellipsis.circle")
                        }
                    }
                }
                .safeAreaInset(edge: .bottom) {
                    if !imports.files.isEmpty { readyBar }
                }
                .task { if vm.wallpapers.isEmpty { await vm.load() } }
        }
        .alert(L("Import Failed"), isPresented: Binding(
            get: { importError != nil }, set: { if !$0 { importError = nil } }
        )) {
            Button(L("OK"), role: .cancel) {}
        } message: { Text(importError ?? "") }
        .background(
            Color.clear.alert(L("Wallpaper Source"), isPresented: $showSource) {
                TextField(L("Repository JSON URL"), text: $sourceDraft)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                Button(L("Load")) {
                    if sourceDraft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        vm.clearSource()
                    } else {
                        vm.repoURL = sourceDraft
                        Task { await vm.load() }
                    }
                }
                if vm.hasSource {
                    Button(L("Remove source"), role: .destructive) { vm.clearSource() }
                }
                Button(L("Cancel"), role: .cancel) {}
            } message: {
                Text(L("Enter a URL for a JSON feed in the Nugget-Wallpapers format."))
            }
        )
    }

    // MARK: Content

    @ViewBuilder
    private var content: some View {
        if !vm.hasSource {
            ContentUnavailableView {
                Label(L("Add a wallpaper source"), systemImage: "link")
            } description: {
                Text(L("Use a custom feed here. Built-in catalogues are available in Cloud."))
            } actions: {
                Button(L("Add source")) { openSourceEditor() }
                    .buttonStyle(SamaeActionStyle(prominent: true))
            }
        } else if vm.loading && vm.wallpapers.isEmpty {
            ProgressView(L("Loading wallpapers…"))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if let error = vm.errorMessage, vm.wallpapers.isEmpty {
            errorView(error)
        } else {
            let sections = vm.sections(category: category, sort: sort)
            let total = sections.reduce(0) { $0 + $1.items.count }
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Picker(L("Category"), selection: $categoryRaw) {
                        ForEach(WallpaperCategory.allCases) { c in
                            Text(verbatim: "\(c.title) (\(vm.count(c)))").tag(c.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)

                    HStack {
                        Text(String(format: L("%d wallpapers"), total))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Menu {
                            Picker(L("Sort"), selection: $sortRaw) {
                                ForEach(WallpaperSort.allCases) { s in
                                    Label(s.title, systemImage: s.systemImage).tag(s.rawValue)
                                }
                            }
                        } label: {
                            Label(sort.title, systemImage: "arrow.up.arrow.down")
                                .font(.footnote.weight(.semibold))
                        }
                    }

                    if sections.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "magnifyingglass").font(.title).foregroundStyle(.secondary)
                            Text(L("No results")).foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 60)
                    } else {
                        LazyVGrid(columns: columns, alignment: .leading, spacing: 18) {
                            ForEach(sections) { section in
                                Section {
                                    ForEach(section.items) { card($0) }
                                } header: {
                                    if let title = section.title {
                                        sectionHeader(title, count: section.items.count)
                                    }
                                }
                                .themedCard()
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
            }
            .refreshable { await vm.load() }
            .scrollDismissesKeyboard(.immediately)
        }
    }

    private func sectionHeader(_ title: String, count: Int) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            Text(title).font(.title3.weight(.bold))
            Text(verbatim: "\(count)").font(.subheadline).foregroundStyle(.secondary)
            Spacer()
        }
        .padding(.top, 6)
    }

    // MARK: Card

    private func card(_ wallpaper: Tendies) -> some View {
        let added = imports.fileNames.contains(wallpaper.localFileName)
        let busy = vm.downloading.contains(wallpaper.id)
        return Button {
            Task { await toggle(wallpaper, added: added) }
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Color(.tertiarySystemFill)
                    .aspectRatio(320.0 / 693.0, contentMode: .fit)
                    .overlay { AnimatedImageView(url: wallpaper.previewURL, animate: animatePreviews) }
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .strokeBorder(added ? Color.accentColor : Color.primary.opacity(0.08),
                                          lineWidth: added ? 3 : 1)
                    }
                    .overlay(alignment: .topLeading) {
                        if wallpaper.isContestEntry, let contest = wallpaper.contest {
                            Text(contest)
                                .font(.caption2.weight(.bold))
                                .lineLimit(1)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.ultraThinMaterial, in: Capsule())
                                .padding(8)
                        }
                    }
                    .overlay(alignment: .bottomTrailing) {
                        statusBadge(added: added, busy: busy).padding(8)
                    }
                    .shadow(color: .black.opacity(0.12), radius: 8, y: 4)

                VStack(alignment: .leading, spacing: 2) {
                    Text(wallpaper.name)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(subtitle(for: wallpaper))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                .padding(.horizontal, 2)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(busy)
        .contextMenu {
            if added {
                Button(role: .destructive) { imports.remove(named: wallpaper.localFileName) } label: {
                    Label(L("Remove from Ready to Apply"), systemImage: "minus.circle")
                }
            } else {
                Button { Task { await add(wallpaper) } } label: {
                    Label(L("Add to Ready to Apply"), systemImage: "plus.circle")
                }
            }
            if let description = wallpaper.description, !description.isEmpty {
                Text(description)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(added ? .isSelected : [])
    }

    private func subtitle(for wallpaper: Tendies) -> String {
        if let authors = wallpaper.authors, !authors.isEmpty { return authors }
        if let description = wallpaper.description, !description.isEmpty { return description }
        return wallpaper.source == WallpaperSource.apple ? L("Apple") : L("Community")
    }

    private func statusBadge(added: Bool, busy: Bool) -> some View {
        ZStack {
            if busy {
                ProgressView().controlSize(.small)
            } else {
                Image(systemName: added ? "checkmark" : "arrow.down")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(added ? Color.white : Color.primary)
            }
        }
        .frame(width: 30, height: 30)
        .background {
            if added && !busy {
                Circle().fill(Color.accentColor)
            } else {
                Circle().fill(.ultraThinMaterial)
            }
        }
    }

    private var readyBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "tray.full.fill").foregroundStyle(.tint)
            VStack(alignment: .leading, spacing: 1) {
                Text(String(format: L("%d ready to apply"), imports.files.count))
                    .font(.subheadline.weight(.semibold))
                if imports.files.count > 5 {
                    Text(L("More than 5 at once is not recommended"))
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
            }
            Spacer()
            Button(L("Done")) { dismiss() }
                .buttonStyle(SamaeActionStyle(prominent: true))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.bar)
    }

    private func errorView(_ error: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 44))
                .foregroundStyle(.secondary)
            Text(L("Couldn't load wallpapers")).font(.headline)
            Text(error)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            HStack {
                Button(L("Try Again")) { Task { await vm.load() } }
                    .buttonStyle(SamaeActionStyle(prominent: true))
                Button(L("Edit source")) { openSourceEditor() }
                    .buttonStyle(SamaeActionStyle())
            }
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: Actions

    private func openSourceEditor() {
        sourceDraft = vm.repoURL
        showSource = true
    }

    private func toggle(_ wallpaper: Tendies, added: Bool) async {
        if added {
            imports.remove(named: wallpaper.localFileName)
            UISelectionFeedbackGenerator().selectionChanged()
        } else {
            await add(wallpaper)
        }
    }

    private func add(_ wallpaper: Tendies) async {
        guard !vm.downloading.contains(wallpaper.id) else { return }
        vm.downloading.insert(wallpaper.id)
        defer { vm.downloading.remove(wallpaper.id) }
        do {
            _ = try await downloadTendies(wallpaper)
            imports.reload()
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        } catch {
            importError = error.localizedDescription
        }
    }
}
