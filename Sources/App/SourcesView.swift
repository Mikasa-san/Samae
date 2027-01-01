// SPDX-License-Identifier: GPL-3.0-only
//
//  SourcesView.swift
//
//  One place for every repository Samae can use: the app update source, the
//  built-in JinSB native tweak source, the companion app source, Sileo theme
//  and font repositories, and the custom wallpaper feed.
//

import SwiftUI
import UIKit

struct BuiltInSource: Decodable, Identifiable {
    let id: String
    let name: String
    let kind: String
    let purpose: String
    let description: String
    let url: String
    let alternateURL: String?
    let website: String?
    let symbol: String
    let tint: String
}

private struct BuiltInSourceFile: Decodable {
    let sources: [BuiltInSource]
}

struct NativeSourceInfo: Identifiable {
    let url: String
    let name: String
    let packageCount: Int
    let error: String?

    var id: String { url }
}

@MainActor
final class SourcesModel: ObservableObject {
    @Published var builtIns: [BuiltInSource] = []
    @Published var nativeSources: [NativeSourceInfo] = []
    @Published var wallpaperURL = ""
    @Published var fontStoreURL = ""

    init() {
        loadBuiltIns()
        refresh()
    }

    private func loadBuiltIns() {
        guard let url = Bundle.main.url(forResource: "BuiltInSources", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let file = try? JSONDecoder().decode(BuiltInSourceFile.self, from: data) else {
            builtIns = []
            return
        }
        builtIns = file.sources
    }

    func refresh() {
        if SamaeTerminusAccess.isSupported {
            refreshNative()
        } else {
            nativeSources = []
        }
        refreshWallpaper()
        refreshFontStore()
    }

    func refreshNative() {
        let raw = (sources_all() as? [Any]) ?? []
        nativeSources = raw.compactMap { item in
            guard let dict = item as? [String: Any],
                  let url = dict["url"] as? String,
                  url != "samae://default" else { return nil }
            let packages = dict["packages"] as? [Any]
            let name = (dict["name"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? url
            return NativeSourceInfo(
                url: url,
                name: name,
                packageCount: packages?.count ?? 0,
                error: (dict["error"] as? String).flatMap { $0.isEmpty ? nil : $0 })
        }
    }

    func refreshWallpaper() {
        wallpaperURL = UserDefaults.standard.string(forKey: "wallpaperRepoURL") ?? ""
    }

    func refreshFontStore() {
        fontStoreURL = SamaeFontStore.hasCustomSource ? SamaeFontStore.sourceString : ""
    }

    func addNative(_ raw: String) -> String? {
        let value = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return L("Enter a source URL.") }
        if let error = sources_add(value) { return error }
        refreshNative()
        return nil
    }

    func removeNative(_ url: String) {
        sources_remove(url)
        refreshNative()
    }

    func setWallpaper(_ raw: String) -> String? {
        let value = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: value),
              let scheme = url.scheme?.lowercased(),
              ["http", "https"].contains(scheme), url.host != nil else {
            return L("Enter a valid HTTP or HTTPS wallpaper feed URL.")
        }
        UserDefaults.standard.set(value, forKey: "wallpaperRepoURL")
        refreshWallpaper()
        return nil
    }

    func removeWallpaper() {
        UserDefaults.standard.removeObject(forKey: "wallpaperRepoURL")
        refreshWallpaper()
    }

    func setFontStore(_ raw: String) -> String? {
        do {
            try SamaeFontStore.setSource(raw)
            refreshFontStore()
            NotificationCenter.default.post(name: .samaeFontStoreSourceChanged, object: nil)
            return nil
        } catch {
            return L("Enter a valid HTTPS font-store index, GitHub repository or owner/repository.")
        }
    }

    func removeFontStore() {
        SamaeFontStore.resetSource()
        refreshFontStore()
        NotificationCenter.default.post(name: .samaeFontStoreSourceChanged, object: nil)
    }
}

extension Notification.Name {
    static let samaeFontStoreSourceChanged = Notification.Name("SamaeFontStoreSourceChanged")
}

struct SourcesView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var sileo = SileoRepoStore.shared
    @ObservedObject private var appSource = AppSourceManager.shared
    @StateObject private var model = SourcesModel()
    @State private var showingAdd = false
    @State private var showingNativeBrowser = false
    @State private var browseSileoKind: SileoPackageKind?

    private var nativeSourcesSupported: Bool {
        SamaeTerminusAccess.isSupported
    }

    private var builtInSileoURL: String {
        SileoPackageIndex.normalizeRepositoryURL(SileoPackageIndex.defaultRepository)?.absoluteString
            ?? SileoPackageIndex.defaultRepository
    }

    private var customSileoRepositories: [SileoRepositoryState] {
        sileo.repositories.filter { $0.url.absoluteString != builtInSileoURL }
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "shippingbox.fill", tint: .indigo,
                             title: L("Sources"),
                             detail: L("App, tweak, theme and wallpaper repositories in one place"))
            }
            .samaeBannerRow()

            Section {
                ForEach(model.builtIns.filter { $0.kind != "native" || nativeSourcesSupported }) { source in
                    builtInRow(source)
                }
                if nativeSourcesSupported {
                    ForEach(model.nativeSources) { source in
                        customNativeRow(source)
                    }
                }
                ForEach(customSileoRepositories) { repository in
                    customSileoRow(repository)
                }
                if !model.fontStoreURL.isEmpty {
                    customFontStoreRow
                }
                if !model.wallpaperURL.isEmpty {
                    wallpaperRow
                }
                Button {
                    showingAdd = true
                } label: {
                    Label(L("Add Source"), systemImage: "plus.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
            } header: {
                Text(L("Sources"))
            } footer: {
                Text(nativeSourcesSupported
                     ? L("Built-in sources are always available. Added sources appear here, labelled by what they provide. Sources are for JinSB native tweaks, theme and font .deb packages, font stores and wallpaper feeds; app sources can be copied to a signing tool.")
                     : L("Built-in sources are always available. Added sources appear here, labelled by what they provide. Theme and font .deb packages, font stores and wallpaper feeds can be added here; app sources can be copied to a signing tool."))
            }
            .themedCard()
        }
        .navigationTitle(L("Sources"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task {
            model.refresh()
            await sileo.refreshIfNeeded()
            if nativeSourcesSupported { sources_refresh(nil) }
        }
        .onReceive(NotificationCenter.default.publisher(for: Notification.Name("SourcesChanged"))) { _ in
            model.refreshNative()
        }
        .sheet(isPresented: $showingAdd) {
            SourceAddSheet(model: model, sileo: sileo,
                           allowsNative: nativeSourcesSupported)
        }
        .sheet(isPresented: $showingNativeBrowser) {
            SamaeNativeSourcesTool()
        }
        .sheet(item: $browseSileoKind) { kind in
            SileoRepoBrowser(kind: kind)
        }
    }

    @ViewBuilder
    private func builtInRow(_ source: BuiltInSource) -> some View {
        switch source.kind {
        case "app":
            if source.id == "samae-app" {
                NavigationLink {
                    AppSourceView()
                } label: {
                    sourceInfo(icon: source.symbol, tint: tint(source.tint),
                               title: source.name, purpose: builtInPurpose(source),
                               detail: source.description,
                               url: appSource.activeAltStoreRepoURL)
                }
            } else {
                NavigationLink {
                    ExternalAppSourceView(source: source)
                } label: {
                    sourceInfo(icon: source.symbol, tint: tint(source.tint),
                               title: source.name, purpose: builtInPurpose(source),
                               detail: source.description, url: source.url)
                }
            }
        case "native":
            Button {
                showingNativeBrowser = true
            } label: {
                HStack(spacing: 10) {
                    sourceInfo(icon: source.symbol, tint: tint(source.tint),
                               title: source.name, purpose: builtInPurpose(source),
                               detail: source.description, url: source.url)
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
            }
            .buttonStyle(.plain)
        case "sileo":
            HStack(spacing: 8) {
                sourceInfo(icon: source.symbol, tint: tint(source.tint),
                           title: source.name, purpose: builtInPurpose(source),
                           detail: source.description, url: source.url)
                Spacer(minLength: 4)
                sileoMenu(defaultURL: true, repositoryID: nil)
            }
        case "fontStore":
            NavigationLink {
                SamaeFontStoreView()
            } label: {
                sourceInfo(icon: source.symbol, tint: tint(source.tint),
                           title: source.name, purpose: builtInPurpose(source),
                           detail: source.description, url: source.url)
            }
        default:
            EmptyView()
        }
    }

    private func customNativeRow(_ source: NativeSourceInfo) -> some View {
        HStack(spacing: 8) {
            Button {
                showingNativeBrowser = true
            } label: {
                sourceInfo(icon: "puzzlepiece.extension",
                           tint: .indigo,
                           title: source.name,
                           purpose: L("Native tweaks"),
                           detail: source.error.map { L("Could not load: ") + $0 }
                               ?? String(format: L("%d tweaks from this source"), source.packageCount),
                           url: source.url)
            }
            .buttonStyle(.plain)
            Spacer(minLength: 4)
            Menu {
                Button(role: .destructive) {
                    model.removeNative(source.url)
                } label: {
                    Label(L("Remove Source"), systemImage: "trash")
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.title3)
                    .padding(8)
            }
            .buttonStyle(.borderless)
        }
    }

    private func customSileoRow(_ repository: SileoRepositoryState) -> some View {
        HStack(spacing: 8) {
            sourceInfo(icon: "shippingbox.fill", tint: .pink,
                       title: repository.label,
                       purpose: L("Themes and fonts (.deb)"),
                       detail: repository.error ?? String(format: L("%d packages"), repository.packages.count),
                       url: repository.url.absoluteString)
            Spacer(minLength: 4)
            sileoMenu(defaultURL: false, repositoryID: repository.id)
        }
    }

    private var wallpaperRow: some View {
        HStack(spacing: 8) {
            sourceInfo(icon: "photo.stack.fill", tint: .teal,
                       title: L("Custom wallpaper feed"),
                       purpose: L("Wallpaper feed"),
                       detail: L("Used by Wallpapers > Custom Catalogue."),
                       url: model.wallpaperURL)
            Spacer(minLength: 4)
            Menu {
                Button(role: .destructive) {
                    model.removeWallpaper()
                } label: {
                    Label(L("Remove Feed"), systemImage: "trash")
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.title3)
                    .padding(8)
            }
            .buttonStyle(.borderless)
        }
    }

    private var customFontStoreRow: some View {
        HStack(spacing: 8) {
            NavigationLink {
                SamaeFontStoreView()
            } label: {
                sourceInfo(icon: "textformat.alt", tint: .green,
                           title: L("Custom font store"),
                           purpose: L("Font store") + " · " + L("Active"),
                           detail: L("Overrides the built-in F0nt-Store until removed."),
                           url: model.fontStoreURL)
            }
            Spacer(minLength: 4)
            Menu {
                Button(role: .destructive) {
                    model.removeFontStore()
                } label: {
                    Label(L("Use Built-in F0nt-Store"), systemImage: "arrow.uturn.backward")
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.title3)
                    .padding(8)
            }
            .buttonStyle(.borderless)
        }
    }

    private func sileoMenu(defaultURL: Bool, repositoryID: String?) -> some View {
        Menu {
            Button {
                browseSileoKind = .theme
            } label: {
                Label(L("Browse Themes"), systemImage: "paintpalette")
            }
            Button {
                browseSileoKind = .font
            } label: {
                Label(L("Browse Fonts"), systemImage: "textformat")
            }
            if !defaultURL, let repositoryID {
                Divider()
                Button(role: .destructive) {
                    sileo.removeRepository(repositoryID)
                } label: {
                    Label(L("Remove Repository"), systemImage: "trash")
                }
            }
        } label: {
            Image(systemName: "ellipsis.circle")
                .font(.title3)
                .padding(8)
        }
        .buttonStyle(.borderless)
    }

    private func sourceInfo(icon: String, tint: Color, title: String, purpose: String,
                            detail: String, url: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            SamaeIconBadge(icon: icon, tint: tint, size: 38)
            VStack(alignment: .leading, spacing: 3) {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(title).font(.headline)
                    Text(purpose)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(url)
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.tertiary)
                    .lineLimit(2)
                    .textSelection(.enabled)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }

    private func tint(_ name: String) -> Color {
        switch name.lowercased() {
        case "blue": return .blue
        case "indigo": return .indigo
        case "teal": return .teal
        case "pink": return .pink
        case "purple": return .purple
        case "orange": return .orange
        case "green": return .green
        default: return .accentColor
        }
    }

    private func builtInPurpose(_ source: BuiltInSource) -> String {
        source.purpose + " · " + L("Built in")
    }
}

private struct ExternalAppSourceView: View {
    let source: BuiltInSource
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var alertMessage = ""
    @State private var showAlert = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: source.symbol, tint: tint(source.tint),
                             title: source.name, detail: source.purpose)
            }
            .samaeBannerRow()

            Section {
                Text(source.url)
                    .font(.system(.caption, design: .monospaced))
                    .textSelection(.enabled)
                Button {
                    UIPasteboard.general.string = source.url
                    alertMessage = source.url
                    showAlert = true
                } label: {
                    Label(L("Copy Source URL"), systemImage: "doc.on.doc")
                }
                if let website = source.website, let url = URL(string: website) {
                    Link(destination: url) {
                        Label(L("Open Repository"), systemImage: "link")
                    }
                }
            } header: {
                Text(L("Source"))
            } footer: {
                Text(source.description)
            }
            .themedCard()

            Section {
                ForEach(SigningClientTarget.allCases) { client in
                    Button {
                        AppSourceManager.addToSigningClient(client, sourceURL: source.url) { copiedURL in
                            alertMessage = copiedURL
                            showAlert = true
                        }
                    } label: {
                        ToolRow(icon: client.symbolName, tint: .teal, title: client.displayName,
                                detail: L("Add this source"))
                    }
                }
            } header: {
                Text(L("Add to Signing Tool"))
            } footer: {
                Text(L("If the signing app does not open, the source URL is copied so you can paste it there."))
            }
            .themedCard()
        }
        .navigationTitle(source.name)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .alert(L("Source URL Copied"), isPresented: $showAlert) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }

    private func tint(_ name: String) -> Color {
        switch name.lowercased() {
        case "blue": return .blue
        case "indigo": return .indigo
        case "teal": return .teal
        case "pink": return .pink
        default: return .accentColor
        }
    }
}

private enum AddSourceKind: String, CaseIterable, Identifiable {
    case native
    case sileo
    case fontStore
    case wallpaper

    var id: String { rawValue }

    var title: String {
        switch self {
        case .native: return L("Native tweaks (JinSB format)")
        case .sileo: return L("Themes and fonts (.deb)")
        case .fontStore: return L("Font store")
        case .wallpaper: return L("Wallpaper feed")
        }
    }

    var fieldTitle: String {
        switch self {
        case .native: return L("Source repo.json URL")
        case .sileo: return L("Repository root URL")
        case .fontStore: return L("Font-store index URL")
        case .wallpaper: return L("Wallpaper JSON feed URL")
        }
    }

    var help: String {
        switch self {
        case .native:
            return L("A JinSB/Samae source has repo.json at the address, or points directly at that JSON. It is fetched over HTTPS.")
        case .sileo:
            return L("Samae reads the repository's Packages index and shows its theme and font packages. The URL is the repository root.")
        case .fontStore:
            return L("Enter https://…/index.json, a GitHub repository URL or owner/repository. This replaces the built-in F0nt-Store default until removed.")
        case .wallpaper:
            return L("One custom wallpaper feed is kept. It must return JSON in the Nugget-Wallpapers format.")
        }
    }
}

private struct SourceAddSheet: View {
    @ObservedObject var model: SourcesModel
    @ObservedObject var sileo: SileoRepoStore
    let allowsNative: Bool
    @Environment(\.dismiss) private var dismiss
    @State private var kind: AddSourceKind = .native
    @State private var url = ""
    @State private var busy = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker(L("Type"), selection: $kind) {
                        ForEach(AddSourceKind.allCases.filter { $0 != .native || allowsNative }) { item in
                            Text(item.title).tag(item)
                        }
                    }
                    .pickerStyle(.inline)
                } footer: {
                    Text(kind.help)
                }

                Section {
                    TextField("https://example.com/", text: $url)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                } header: {
                    Text(kind.fieldTitle)
                }

                if let errorMessage {
                    Section {
                        Text(errorMessage).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(L("Add Source"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Cancel")) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Add")) {
                        Task { await add() }
                    }
                    .disabled(busy || url.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .onChange(of: kind) { newKind in
                errorMessage = nil
                if newKind == .wallpaper {
                    url = model.wallpaperURL
                }
            }
            .onAppear {
                if !allowsNative && kind == .native { kind = .sileo }
            }
        }
    }

    @MainActor
    private func add() async {
        busy = true
        defer { busy = false }
        errorMessage = nil
        switch kind {
        case .native:
            if let error = model.addNative(url) { errorMessage = error; return }
            dismiss()
        case .sileo:
            if let error = await sileo.addRepository(url) { errorMessage = error; return }
            dismiss()
        case .fontStore:
            if let error = model.setFontStore(url) { errorMessage = error; return }
            dismiss()
        case .wallpaper:
            if let error = model.setWallpaper(url) { errorMessage = error; return }
            dismiss()
        }
    }
}
