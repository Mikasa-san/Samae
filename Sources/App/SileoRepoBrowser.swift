// SPDX-License-Identifier: GPL-3.0-only
//
//  SileoRepoBrowser.swift
//  Samae
//
//  A shared browser for Sileo repositories and local .deb packages. It can
//  hand extracted .theme folders to SnowBoard Lite/Icon Themes, or extracted
//  fonts to Font Overwrite. Original .deb files and the repository list are
//  saved for later use.
//

import SwiftUI
import UniformTypeIdentifiers

enum SileoDebType {
    static let deb: UTType = UTType(filenameExtension: "deb")
        ?? UTType(importedAs: "com.debian.binary-package")
}

struct SileoRepoBrowser: View {
    let kind: SileoPackageKind
    var onTheme: ((URL) -> Void)?
    var onFonts: (([URL]) -> Void)?

    @ObservedObject private var store = SileoRepoStore.shared
    @Environment(\.dismiss) private var dismiss
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var query = ""
    @State private var showingAddRepository = false
    @State private var newRepositoryURL = ""
    @State private var showingDebPicker = false
    @State private var errorMessage: String?
    @State private var pendingThemes: SileoPackageExtraction?

    init(kind: SileoPackageKind,
         onTheme: ((URL) -> Void)? = nil,
         onFonts: (([URL]) -> Void)? = nil) {
        self.kind = kind
        self.onTheme = onTheme
        self.onFonts = onFonts
    }

    private var term: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    SamaeTabHero(icon: "shippingbox.fill", tint: .indigo,
                                 title: L(kind.title),
                                 detail: L("Download theme or font packages from Sileo repositories."))
                }
                .samaeBannerRow()

                Section {
                    Button {
                        showingDebPicker = true
                    } label: {
                        ToolRow(icon: "doc.zipper", tint: .indigo,
                                title: L("Import .deb File"),
                                detail: L("Extract a package you already downloaded"))
                    }
                    .buttonStyle(.plain)
                    .disabled(store.busyMessage != nil)
                } header: {
                    Text(L("Local Package"))
                } footer: {
                    Text(L("Themes are saved to On My iPhone > Samae > Themes. Fonts are added to Font Overwrite's local font library. The original .deb is kept in Samae > Packages."))
                }
                .themedCard()

                if let busy = store.busyMessage {
                    Section {
                        HStack(spacing: 10) {
                            ProgressView()
                            Text(busy).font(.subheadline).foregroundStyle(.secondary)
                        }
                    }
                    .themedCard()
                }

                savedSection
                repositoriesSection

                ForEach(store.repositories) { repo in
                    repositoryPackages(repo)
                }

                if store.repositories.isEmpty && savedPackages.isEmpty {
                    ContentUnavailableView(L("No theme sources"), systemImage: "shippingbox",
                                           description: Text(L("Add a Sileo repository above, or import a local .deb file.")))
                        .listRowBackground(Color.clear)
                }
            }
            .navigationTitle(L(kind.title))
            .navigationBarTitleDisplayMode(.inline)
            .themedScreenBackground(themeID)
            .samaeSearch(text: $query, prompt: "Search packages")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Done")) { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await store.refresh() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .disabled(store.busyMessage != nil)
                    .accessibilityLabel(L("Refresh Repositories"))
                }
            }
            .task { await store.refreshIfNeeded() }
            .sheet(isPresented: $showingDebPicker) {
                SamaeTerminusCopyDocumentPicker(types: [SileoDebType.deb], allowsMultipleSelection: false) { urls in
                    showingDebPicker = false
                    guard let url = urls.first else { return }
                    Task { await importPackage(url) }
                }
                .ignoresSafeArea()
            }
            .sheet(item: $pendingThemes) { result in
                SileoThemeChoiceSheet(result: result) { url in
                    pendingThemes = nil
                    onTheme?(url)
                    dismiss()
                }
            }
            .alert(L("Add Repository"), isPresented: $showingAddRepository) {
                TextField("https://example.com/", text: $newRepositoryURL)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                Button(L("Add")) {
                    let value = newRepositoryURL
                    Task {
                        if let message = await store.addRepository(value) {
                            errorMessage = message
                        }
                    }
                }
                Button(L("Cancel"), role: .cancel) {}
            } message: {
                Text(L("Enter the repository root URL. Samae reads its Packages index."))
            }
            .alert(Brand.name, isPresented: Binding(
                get: { errorMessage != nil },
                set: { if !$0 { errorMessage = nil } }
            )) {
                Button(L("OK")) { errorMessage = nil }
            } message: {
                Text(errorMessage ?? "")
            }
        }
    }

    private var savedPackages: [SavedSileoPackage] {
        let packages = store.savedPackages(for: kind)
        guard !term.isEmpty else { return packages }
        return packages.filter {
            $0.displayName.localizedStandardContains(term)
                || $0.package.localizedStandardContains(term)
                || $0.version.localizedStandardContains(term)
        }
    }

    @ViewBuilder
    private var savedSection: some View {
        if !savedPackages.isEmpty {
            Section {
                ForEach(savedPackages) { record in
                    Button {
                        Task { await useSaved(record) }
                    } label: {
                        ToolRow(icon: "archivebox.fill", tint: .indigo,
                                title: record.displayName,
                                detail: savedDetail(record))
                    }
                    .buttonStyle(.plain)
                    .disabled(store.busyMessage != nil)
                    .swipeActions {
                        Button(role: .destructive) {
                            store.deleteSaved(record)
                        } label: {
                            Label(L("Delete Download"), systemImage: "trash")
                        }
                    }
                }
            } header: {
                Text(L("Saved Packages"))
            } footer: {
                Text(L("Tap a saved package to use it again without downloading it again."))
            }
            .themedCard()
        }
    }

    private var repositoriesSection: some View {
        Section {
            ForEach(store.repositories) { repo in
                HStack(spacing: 10) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(repo.label).font(.headline)
                        Text(repo.url.absoluteString)
                            .font(.caption2.monospaced())
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 8)
                    if repo.isLoading && repo.packages.isEmpty {
                        ProgressView()
                    } else if let error = repo.error {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundStyle(.orange)
                            .accessibilityLabel(error)
                    } else {
                        Text(repo.packages.filter { $0.matches(kind) }.count.formatted())
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }
                }
                .swipeActions {
                    Button(role: .destructive) {
                        store.removeRepository(repo.id)
                    } label: {
                        Label(L("Delete Repository"), systemImage: "trash")
                    }
                }
            }
            Button {
                newRepositoryURL = ""
                showingAddRepository = true
            } label: {
                Label(L("Add Sileo Repository"), systemImage: "plus.circle")
            }
            .disabled(store.busyMessage != nil)
        } header: {
            Text(L("Repositories"))
        } footer: {
            Text(L("The siieo.github.io repository is included by default. Add others by their root URL; only theme and font packages are shown."))
        }
        .themedCard()
    }

    @ViewBuilder
    private func repositoryPackages(_ repo: SileoRepositoryState) -> some View {
        let packages = packages(in: repo)
        if repo.isLoading && repo.packages.isEmpty {
            Section(repo.label) {
                HStack(spacing: 10) {
                    ProgressView()
                    Text(L("Loading repository…")).foregroundStyle(.secondary)
                }
            }
            .themedCard()
        } else if let error = repo.error, packages.isEmpty {
            Section(repo.label) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(L("Repository failed to load")).font(.subheadline.weight(.semibold))
                    Text(error).font(.caption).foregroundStyle(.orange)
                }
            }
            .themedCard()
        } else if !packages.isEmpty {
            Section {
                ForEach(packages) { package in
                    packageRow(package, repo: repo)
                }
            } header: {
                Text(repo.label)
            } footer: {
                Text(repo.url.absoluteString)
                    .font(.caption2.monospaced())
            }
            .themedCard()
        } else if term.isEmpty {
            Section(repo.label) {
                Text(L(kind.emptyMessage)).font(.footnote).foregroundStyle(.secondary)
            }
            .themedCard()
        }
    }

    private func packages(in repo: SileoRepositoryState) -> [SileoPackage] {
        repo.packages.filter { package in
            guard package.matches(kind) else { return false }
            guard !term.isEmpty else { return true }
            return package.displayName.localizedStandardContains(term)
                || package.package.localizedStandardContains(term)
                || package.description.localizedStandardContains(term)
                || package.author.localizedStandardContains(term)
                || package.section.localizedStandardContains(term)
        }
    }

    @ViewBuilder
    private func packageIcon(_ package: SileoPackage, repo: SileoRepositoryState) -> some View {
        let url = package.iconURL(relativeTo: repo.url)
        Group {
            if let url {
                AsyncImage(url: url) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        Image(systemName: "shippingbox.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                Image(systemName: "shippingbox.fill").foregroundStyle(.secondary)
            }
        }
        .frame(width: 46, height: 46)
        .background(Color(.secondarySystemFill), in: RoundedRectangle(cornerRadius: 11))
        .clipShape(RoundedRectangle(cornerRadius: 11))
    }

    private func packageRow(_ package: SileoPackage, repo: SileoRepositoryState) -> some View {
        let saved = store.savedRecord(for: package, repository: repo.url, kind: kind)
        return HStack(alignment: .top, spacing: 12) {
            packageIcon(package, repo: repo)
            VStack(alignment: .leading, spacing: 3) {
                Text(package.displayName)
                    .font(.body.weight(.medium))
                    .fixedSize(horizontal: false, vertical: true)
                Text([package.version, package.section]
                    .filter { !$0.isEmpty }
                    .joined(separator: " · "))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                if !package.description.isEmpty {
                    Text(package.description)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                if !package.author.isEmpty {
                    Text(package.author)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }
            }
            Spacer(minLength: 4)
            Button {
                if let saved { Task { await useSaved(saved) } }
                else { Task { await download(package, repo: repo) } }
            } label: {
                Image(systemName: saved == nil ? "arrow.down.circle" : "checkmark.circle.fill")
                    .font(.title3)
            }
            .buttonStyle(.borderless)
            .disabled(store.busyMessage != nil)
            .accessibilityLabel(saved == nil ? L("Download") : L("Use saved package"))
            .contextMenu {
                if saved != nil {
                    Button {
                        Task { await download(package, repo: repo) }
                    } label: {
                        Label(L("Download Again"), systemImage: "arrow.down.circle")
                    }
                }
                if let url = URL(string: package.depiction), !package.depiction.isEmpty, url.scheme != nil {
                    Link(destination: url) {
                        Label(L("Depiction"), systemImage: "safari")
                    }
                }
            }
        }
        .padding(.vertical, 2)
    }

    private func savedDetail(_ record: SavedSileoPackage) -> String {
        switch record.kind {
        case .theme:
            let names = record.themes.map { $0.hasSuffix(".theme") ? String($0.dropLast(6)) : $0 }
            let list = names.prefix(2).joined(separator: ", ")
            let more = names.count > 2 ? " +\(names.count - 2)" : ""
            return "\(record.version) · \(names.count) theme\(names.count == 1 ? "" : "s")\(list.isEmpty ? "" : " · \(list)\(more)")"
        case .font:
            return "\(record.version) · \(record.fontNames.count) font\(record.fontNames.count == 1 ? "" : "s")"
        }
    }

    // MARK: Actions

    private func download(_ package: SileoPackage, repo: SileoRepositoryState) async {
        do {
            let result = try await store.download(package, repository: repo.url, kind: kind)
            handle(result)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func importPackage(_ url: URL) async {
        do {
            let result = try await store.importLocalDeb(url, kind: kind)
            handle(result)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func useSaved(_ record: SavedSileoPackage) async {
        do {
            let result = try await store.openSaved(record)
            handle(result)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func handle(_ result: SileoPackageExtraction) {
        switch result.kind {
        case .theme:
            if result.themes.count == 1, let theme = result.themes.first {
                onTheme?(theme)
                dismiss()
            } else if result.themes.count > 1 {
                pendingThemes = result
            } else {
                errorMessage = SileoPackageError.noThemes.localizedDescription
            }
        case .font:
            guard !result.fonts.isEmpty else {
                errorMessage = SileoPackageError.noFonts.localizedDescription
                return
            }
            onFonts?(result.fonts)
            dismiss()
        }
    }
}

private struct SileoThemeChoiceSheet: View {
    let result: SileoPackageExtraction
    let onPick: (URL) -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text(result.info.displayName)
                        .font(.headline)
                    if !result.info.version.isEmpty {
                        Text(result.info.version)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text(L("Package"))
                }
                .themedCard()

                Section {
                    ForEach(result.themes, id: \.self) { url in
                        Button {
                            onPick(url)
                            dismiss()
                        } label: {
                            ToolRow(icon: "paintpalette.fill", tint: .purple,
                                    title: Self.themeName(url), detail: "")
                        }
                        .buttonStyle(.plain)
                    }
                } header: {
                    Text(L("Choose a Theme"))
                } footer: {
                    Text(L("The selected theme is loaded into SnowBoard Lite or Icon Themes. Every extracted theme stays in On My iPhone > Samae > Themes."))
                }
                .themedCard()
            }
            .navigationTitle(L("Choose Theme"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Cancel")) { dismiss() }
                }
            }
        }
    }

    private static func themeName(_ url: URL) -> String {
        let name = url.lastPathComponent
        return name.lowercased().hasSuffix(".theme") ? String(name.dropLast(6)) : name
    }
}
