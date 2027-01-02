// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontStoreView.swift
//  Samae
//
//  F0nt-Store browser: previews, search, download progress, cache controls and
//  one-tap apply. Ported from F0nt's store UI and adapted to Samae's theme,
//  unified Sources screen and Terminus session.
//
//  F0nt: https://github.com/YangJiiii/F0nt
//

import SwiftUI
import UIKit

struct SamaeFontStoreView: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @AppStorage(SamaeFontStore.sourceKey) private var sourceKey = ""
    @AppStorage("samae.font.autoRespring") private var autoRespring = true

    private enum LoadState {
        case loading
        case loaded(SamaeFontCatalog, URL)
        case failed(String)
    }

    @State private var state: LoadState = .loading
    @State private var progress: [String: Double] = [:]
    @State private var downloads: [String: Task<Void, Never>] = [:]
    @State private var selected: SamaeFontCatalogItem?
    @State private var sheetError: String?
    @State private var search = ""
    @State private var cacheBytes = 0
    @State private var cacheTick = 0
    @State private var applying = false
    @State private var applyMessage = ""
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var alertOffersRespring = false
    @State private var showAlert = false

    private let columns = [
        GridItem(.flexible(), spacing: 12, alignment: .top),
        GridItem(.flexible(), spacing: 12, alignment: .top),
    ]

    private var osVersion: String { SamaeDevice.osVersionString }
    private var descriptionLanguage: String {
        let selected = LocalizationManager.shared.code
        if !selected.isEmpty { return selected }
        return Locale.preferredLanguages.first ?? "en"
    }
    private var accent: Color { AppThemeStore.theme(for: themeID).accent }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                SamaeTabHero(
                    icon: "square.grid.2x2.fill", tint: .green,
                    title: L("Font Store"),
                    detail: L("Preview a system-font pack, then download and apply it in one tap."))

                if !model.isTerminusUser {
                    SamaeTerminusAccessCard()
                }

                sourceCard
                content
                refreshCard
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 28)
        }
        .samaeScreen()
        .navigationTitle(L("Font Store"))
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $search, prompt: L("Search fonts"))
        .refreshable { await load() }
        .task {
            if case .loaded = state { return }
            await load()
        }
        .onChange(of: sourceKey) { _ in Task { await load() } }
        .onReceive(NotificationCenter.default.publisher(for: .samaeFontStoreSourceChanged)) { _ in
            Task { await load() }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) { menu }
        }
        .sheet(item: $selected) { item in
            if case .loaded(_, let base) = state {
                SamaeFontStoreDetail(
                    item: item, base: base, progress: progress[item.id],
                    cached: SamaeFontStore.isCached(item), cacheTick: cacheTick,
                    error: sheetError, canApply: model.isTerminusUser,
                    autoRespring: autoRespring, iosVersion: osVersion,
                    languageCode: descriptionLanguage,
                    onAction: { primaryAction(item) },
                    onClose: { selected = nil })
            }
        }
        .overlay {
            if applying {
                ZStack {
                    Color.black.opacity(0.25).ignoresSafeArea()
                    VStack(spacing: 12) {
                        ProgressView()
                        Text(applyMessage)
                            .font(.subheadline.weight(.semibold))
                            .multilineTextAlignment(.center)
                        Text(L("Fonts are written in the system's page cache and revert after reboot."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(20)
                    .frame(maxWidth: 300)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                }
            }
        }
        .disabled(applying)
        .alert(alertTitle, isPresented: $showAlert) {
            if alertOffersRespring {
                Button(L("Respring")) { model.respring() }
                Button(L("Later"), role: .cancel) {}
            } else {
                Button(L("OK"), role: .cancel) {}
            }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Source and menu

    private var sourceCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(L("Source"))
                    .font(.headline)
                Spacer()
                Text(SamaeFontStore.hasCustomSource ? L("Custom") : L("Default"))
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            Text(SamaeFontStore.sourceString)
                .font(.system(.caption, design: .monospaced))
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
            NavigationLink {
                SourcesView()
            } label: {
                Label(L("Manage Sources"), systemImage: "link")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle(prominent: true))
        }
        .padding(14)
        .samaePanel(18)
    }

    private var menu: some View {
        Menu {
            NavigationLink {
                SourcesView()
            } label: {
                Label(L("Manage Sources"), systemImage: "link")
            }
            Button {
                SamaeFontStore.clearCache()
                cacheBytes = 0
                cacheTick += 1
                progress.removeAll()
            } label: {
                Label(String(format: L("Delete downloads (%@)"), byteText(cacheBytes)),
                      systemImage: "trash")
            }
            .disabled(cacheBytes == 0 || !downloads.isEmpty || applying)
        } label: {
            Image(systemName: "ellipsis.circle")
        }
        .onAppear { cacheBytes = SamaeFontStore.cacheSize() }
    }

    // MARK: - Catalog content

    @ViewBuilder
    private var content: some View {
        switch state {
        case .loading:
            VStack(spacing: 10) {
                ProgressView()
                Text(L("Loading fonts…"))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 50)
            .samaePanel(18)
        case .failed(let message):
            VStack(alignment: .leading, spacing: 10) {
                Label(L("Couldn't load the font store"), systemImage: "wifi.exclamationmark")
                    .font(.headline)
                    .foregroundStyle(.orange)
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(SamaeFontStore.sourceString)
                    .font(.caption.monospaced())
                    .foregroundStyle(.tertiary)
                    .textSelection(.enabled)
                Button {
                    Task { await load() }
                } label: {
                    Label(L("Try again"), systemImage: "arrow.clockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
            }
            .padding(16)
            .samaePanel(18)
        case .loaded(let catalog, let base):
            let items = filtered(catalog.fonts)
            if items.isEmpty {
                Text(search.isEmpty ? L("The store has no fonts yet.") : L("No matching fonts."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 34)
                    .samaePanel(18)
            } else {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(items) { item in
                        Button {
                            sheetError = nil
                            selected = item
                        } label: {
                            SamaeFontStoreCard(
                                item: item, base: base, progress: progress[item.id],
                                cached: SamaeFontStore.isCached(item), cacheTick: cacheTick,
                                iosVersion: osVersion, languageCode: descriptionLanguage)
                        }
                        .buttonStyle(.plain)
                        .disabled(applying)
                    }
                }
                VStack(spacing: 3) {
                    if let updated = catalog.updated {
                        Text(String(format: L("Updated: %@"), updated))
                    }
                    Text(base.host ?? "")
                    if let name = catalog.name, !name.isEmpty { Text(name) }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.top, 4)
            }
        }
    }

    private var refreshCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Toggle(L("Respring after applying"), isOn: $autoRespring)
            Text(L("F0nt packs normally apply and respring in one step. Turn this off to review the result first, then respring manually."))
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Button {
                model.respring()
            } label: {
                Label(L("Refresh SpringBoard"), systemImage: "arrow.clockwise")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SamaeActionStyle())
            .disabled(applying)
        }
        .padding(14)
        .samaePanel(18)
    }

    // MARK: - Loading and applying

    private func filtered(_ fonts: [SamaeFontCatalogItem]) -> [SamaeFontCatalogItem] {
        let query = search.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return fonts }
        return fonts.filter { item in
            ([item.name, item.author ?? "",
              item.localizedDescription(languageCode: descriptionLanguage) ?? ""]
             + (item.tags ?? [])).contains { $0.localizedCaseInsensitiveContains(query) }
        }
    }

    private func load() async {
        if case .loaded = state {} else { state = .loading }
        do {
            let (catalog, url) = try await SamaeFontStore.fetchCatalog()
            guard !Task.isCancelled else { return }
            state = .loaded(catalog, url)
        } catch is CancellationError {
        } catch {
            if (error as? URLError)?.code == .cancelled { return }
            state = .failed(error.localizedDescription)
        }
        cacheBytes = SamaeFontStore.cacheSize()
        cacheTick += 1
    }

    private func primaryAction(_ item: SamaeFontCatalogItem) {
        sheetError = nil
        if downloads[item.id] != nil {
            downloads[item.id]?.cancel()
            return
        }
        guard !applying else {
            sheetError = L("Another font is being applied. Try again when it finishes.")
            return
        }
        guard model.isTerminusUser else {
            sheetError = SamaeJailbreak.isJailbreakEdition
                ? SamaeJailbreak.terminusOnlyFeatureShortMessage
                : L("Start Terminus access before applying a font.")
            return
        }
        guard item.supports(iosVersion: osVersion) else { return }
        start(item)
    }

    private func start(_ item: SamaeFontCatalogItem) {
        guard case .loaded(_, let base) = state, downloads[item.id] == nil else { return }
        progress[item.id] = 0
        downloads[item.id] = Task { @MainActor in
            defer {
                downloads[item.id] = nil
                progress[item.id] = nil
                cacheBytes = SamaeFontStore.cacheSize()
                cacheTick += 1
            }
            do {
                let id = item.id
                let cached = try await SamaeFontStore.pack(for: item, base: base) { value in
                    Task { @MainActor in
                        if progress[id] != nil { progress[id] = value }
                    }
                }
                try Task.checkCancellation()
                let copy = try SamaeFontStore.applyCopy(of: cached)
                if selected?.id == item.id { selected = nil }
                await apply(item, at: copy)
                try? FileManager.default.removeItem(at: copy)
            } catch is CancellationError {
            } catch {
                if (error as? URLError)?.code == .cancelled { return }
                let text = L("Download failed: ") + error.localizedDescription
                if selected?.id == item.id {
                    sheetError = text
                } else {
                    alertTitle = L("Font Store")
                    alertMessage = item.name + " — " + text
                    alertOffersRespring = false
                    showAlert = true
                }
            }
        }
    }

    private func apply(_ item: SamaeFontCatalogItem, at url: URL) async {
        applying = true
        applyMessage = String(format: L("Applying %@…"), item.name)
        let outcome: SamaeFontApplyOutcome
        if item.isEmoji {
            outcome = await SamaeFontPackApplier.applyEmojiFile(at: url) { message in
                Task { @MainActor in applyMessage = message }
            }
        } else {
            outcome = await SamaeFontPackApplier.applyPack(at: url) { message in
                Task { @MainActor in applyMessage = message }
            }
        }
        applying = false
        cacheBytes = SamaeFontStore.cacheSize()
        cacheTick += 1
        guard outcome.hasChanges else {
            alertTitle = L("Could not apply the font")
            alertMessage = outcomeMessage(outcome)
            alertOffersRespring = false
            showAlert = true
            return
        }
        if outcome.failures.isEmpty && autoRespring {
            applyMessage = L("Applied. Refreshing SpringBoard…")
            alertOffersRespring = false
            SamaeLog.shared.append(
                "[fonts] store applied \(item.name): \(outcome.appliedPaths.count) files, \(outcome.companionPaths.count) generated")
            try? await Task.sleep(nanoseconds: 500_000_000)
            model.respring()
            return
        }
        alertTitle = outcome.failures.isEmpty
            ? L("Font applied") : L("Font partially applied")
        alertMessage = outcomeMessage(outcome)
        alertOffersRespring = autoRespring || outcome.hasChanges
        showAlert = true
    }

    private func outcomeMessage(_ outcome: SamaeFontApplyOutcome) -> String {
        var lines: [String] = []
        lines.append(String(format: L("Applied %d of %d font files."),
                            outcome.appliedCount, max(outcome.considered, outcome.appliedCount)))
        if outcome.companionCount > 0 {
            lines.append(String(format: L("Generated %d companion fonts (battery and Lock Screen clock)."),
                                outcome.companionCount))
        }
        if !outcome.skipped.isEmpty {
            let names = outcome.skipped.prefix(6).map {
                "\($0.relativeName): \($0.reason)"
            }.joined(separator: "\n")
            let more = outcome.skipped.count > 6 ? "\n…" : ""
            lines.append(String(format: L("Skipped %d:"), outcome.skipped.count) + "\n" + names + more)
        }
        for failure in outcome.failures.prefix(8) { lines.append(failure) }
        if outcome.failures.count > 8 {
            lines.append(String(format: L("…and %d more failures."), outcome.failures.count - 8))
        }
        for warning in outcome.warnings.prefix(4) { lines.append(warning) }
        return lines.joined(separator: "\n\n")
    }

    private func byteText(_ bytes: Int) -> String {
        ByteCountFormatter.string(fromByteCount: Int64(bytes), countStyle: .file)
    }
}

private struct SamaeTerminusAccessCard: View {
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            SamaeIconBadge(icon: "exclamationmark.triangle.fill", tint: .orange, size: 38)
            VStack(alignment: .leading, spacing: 3) {
                Text(SamaeJailbreak.isJailbreakEdition
                     ? L("Unavailable in Samae JB") : L("Terminus Access"))
                    .font(.headline)
                Text(SamaeJailbreak.isJailbreakEdition
                     ? SamaeJailbreak.terminusOnlyFeatureMessage
                     : L("Start Terminus on iOS 27.0–27.2.1 before applying a font. You can browse and download in the meantime."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .samaePanel(18)
    }
}

private struct SamaeFontPreviewImage: View {
    let url: URL?

    var body: some View {
        if let url {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().aspectRatio(contentMode: .fit)
                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                default:
                    ProgressView()
                }
            }
        } else {
            Image(systemName: "photo")
                .foregroundStyle(.secondary)
        }
    }
}

private struct SamaeFontStoreStatePill: View {
    let progress: Double?
    let cached: Bool
    let size: Int
    var tint: Color

    var body: some View {
        HStack(spacing: 4) {
            if let progress {
                ProgressView(value: progress)
                    .tint(tint)
                    .frame(maxWidth: .infinity)
                Text("\(Int(progress * 100))%").monospacedDigit()
            } else if cached {
                Image(systemName: "checkmark")
                Text(L("Downloaded"))
            } else {
                Image(systemName: "arrow.down")
                Text(byteText(size))
            }
        }
        .font(.caption.weight(.semibold))
        .lineLimit(1)
        .frame(maxWidth: .infinity, minHeight: 28)
        .padding(.horizontal, 10)
        .foregroundStyle(cached && progress == nil ? Color.white : tint)
        .background(cached && progress == nil ? tint : tint.opacity(0.14), in: Capsule())
    }

    private func byteText(_ bytes: Int) -> String {
        ByteCountFormatter.string(fromByteCount: Int64(bytes), countStyle: .file)
    }
}

private struct SamaeFontStoreCard: View {
    let item: SamaeFontCatalogItem
    let base: URL
    let progress: Double?
    let cached: Bool
    let cacheTick: Int
    let iosVersion: String
    let languageCode: String
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    private var tint: Color {
        AppThemeStore.theme(for: themeID).accent
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .aspectRatio(1.55, contentMode: .fit)
                .overlay {
                    SamaeFontPreviewImage(
                        url: SamaeFontStore.resolve(item.preview, against: base))
                }
                .background(Color(uiColor: .tertiarySystemGroupedBackground))
                .clipped()

            VStack(alignment: .leading, spacing: 6) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.name)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(subtitle)
                        .font(.caption2)
                        .foregroundStyle(
                            item.supports(iosVersion: iosVersion) ? Color.secondary : Color.orange)
                        .lineLimit(1)
                }
                SamaeFontStoreStatePill(
                    progress: progress, cached: cached, size: item.size, tint: tint)
            }
            .padding(10)
        }
        .background {
            SamaePanelBackground(radius: 16)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(tint.opacity(0.16), lineWidth: 0.8)
        }
        .id("\(item.id)-\(cacheTick)-\(cached)-\(progress != nil)")
        .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var subtitle: String {
        if !item.supports(iosVersion: iosVersion) { return L("Not for this iOS") }
        if item.isEmoji { return L("Emoji") }
        return item.localizedDescription(languageCode: languageCode) ?? " "
    }
}

private struct SamaeFontStoreDetail: View {
    let item: SamaeFontCatalogItem
    let base: URL
    let progress: Double?
    let cached: Bool
    let cacheTick: Int
    let error: String?
    let canApply: Bool
    let autoRespring: Bool
    let iosVersion: String
    let languageCode: String
    let onAction: () -> Void
    let onClose: () -> Void

    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var zoomed = false

    private var tint: Color { AppThemeStore.theme(for: themeID).accent }
    private var supported: Bool { item.supports(iosVersion: iosVersion) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SamaeFontPreviewImage(
                        url: SamaeFontStore.resolve(item.preview, against: base))
                        .frame(maxWidth: .infinity, minHeight: 200)
                        .background(Color(uiColor: .tertiarySystemGroupedBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .onTapGesture { zoomed = true }

                    VStack(alignment: .leading, spacing: 5) {
                        Text(item.name)
                            .font(.title2.weight(.bold))
                        if let description = item.localizedDescription(languageCode: languageCode) {
                            Text(description)
                                .foregroundStyle(.secondary)
                        }
                        Text(details)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                        if let author = item.author, !author.isEmpty {
                            Label(author, systemImage: "person")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                        if let license = item.license, !license.isEmpty {
                            Label(license, systemImage: "doc.text")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(20)
            }
            .samaeScreen()
            .safeAreaInset(edge: .bottom) { actionBar }
            .navigationTitle(L("Font Details"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                    }
                    .accessibilityLabel(L("Close"))
                }
            }
        }
        .fullScreenCover(isPresented: $zoomed) {
            SamaeFontZoomedPreview(
                url: SamaeFontStore.resolve(item.preview, against: base)
            ) { zoomed = false }
        }
    }

    private var actionBar: some View {
        VStack(spacing: 8) {
            if let error {
                Text(error)
                    .font(.footnote)
                    .foregroundStyle(.orange)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            if let progress {
                ProgressView(value: progress).tint(tint)
                Button(role: .cancel, action: onAction) {
                    Text(String(format: L("Cancel · %d%%"), Int(progress * 100)))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle())
            } else {
                Button(action: onAction) {
                    Label(buttonTitle, systemImage: cached
                          ? "checkmark.circle.fill" : "arrow.down.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
                .disabled(!supported || !canApply)
                Text(accessMessage)
                    .font(.caption)
                    .foregroundStyle(supported && canApply ? Color.secondary : Color.orange)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(.bar)
    }

    private var buttonTitle: String {
        cached
            ? L("Apply")
            : String(format: L("Download & apply · %@"), byteText(item.size))
    }

    private var accessMessage: String {
        if !supported { return L("Not for this iOS version.") }
        if !canApply {
            return SamaeJailbreak.isJailbreakEdition
                ? SamaeJailbreak.terminusOnlyFeatureShortMessage
                : L("Start Terminus access before applying.")
        }
        return autoRespring
            ? L("Samae will respring after applying.")
            : L("Review the result, then refresh SpringBoard.")
    }

    private var details: String {
        var parts: [String] = [byteText(item.size)]
        if item.isEmoji {
            parts.append(L("Emoji"))
        } else if let files = item.files {
            parts.append(String(format: L("%d font files"), files))
        }
        if item.keyboard == true { parts.append(L("keyboard")) }
        if let min = item.minIOS, let max = item.maxIOS {
            parts.append("iOS \(min)–\(max)")
        }
        return parts.joined(separator: " · ")
    }

    private func byteText(_ bytes: Int) -> String {
        ByteCountFormatter.string(fromByteCount: Int64(bytes), countStyle: .file)
    }
}

private struct SamaeFontZoomedPreview: View {
    let url: URL?
    let onClose: () -> Void
    @State private var scale: CGFloat = 1
    @GestureState private var pinch: CGFloat = 1

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.black.ignoresSafeArea()
            SamaeFontPreviewImage(url: url)
                .scaleEffect(max(1, min(scale * pinch, 5)))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .gesture(
                    MagnifyGesture()
                        .updating($pinch) { value, state, _ in state = value.magnification }
                        .onEnded { value in
                            scale = max(1, min(scale * value.magnification, 5))
                        })
                .onTapGesture(count: 2) {
                    withAnimation { scale = scale > 1 ? 1 : 2.5 }
                }
            Button(action: onClose) {
                Image(systemName: "xmark")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .padding()
        }
    }
}
