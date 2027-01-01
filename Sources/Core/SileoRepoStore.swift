// SPDX-License-Identifier: GPL-3.0-only
//
//  SileoRepoStore.swift
//  Samae
//
//  Shared state for the Sileo browser and the Font Overwrite .deb importer.
//  Repositories and downloaded-package records are persisted in UserDefaults;
//  the .deb files and extracted .theme folders are persisted on disk.
//

import Combine
import Foundation

struct SileoRepositoryState: Identifiable, Equatable {
    let url: URL
    var label: String
    var packages: [SileoPackage]
    var isLoading: Bool
    var error: String?

    var id: String { url.absoluteString }
    var host: String { url.host ?? url.absoluteString }
}

@MainActor
final class SileoRepoStore: ObservableObject {
    static let shared = SileoRepoStore()

    @Published var repositories: [SileoRepositoryState]
    @Published var saved: [SavedSileoPackage]
    @Published var busyMessage: String?

    private var loaded = false

    init() {
        repositories = SileoPackageStorage.loadRepositoryURLs().map {
            SileoRepositoryState(url: $0, label: $0.host ?? $0.absoluteString,
                                 packages: [], isLoading: false, error: nil)
        }
        saved = SileoPackageStorage.loadSavedPackages()
    }

    func refreshIfNeeded() async {
        guard !loaded else { return }
        loaded = true
        await refresh()
    }

    func refresh() async {
        guard !repositories.isEmpty else { return }
        for index in repositories.indices {
            repositories[index].isLoading = true
            repositories[index].error = nil
        }
        let urls = repositories.map(\.url)
        await withTaskGroup(of: (URL, Result<SileoRepoIndex, Error>).self) { group in
            for url in urls {
                group.addTask {
                    do { return (url, .success(try await SileoPackageIndex.fetch(repoURL: url))) }
                    catch { return (url, .failure(error)) }
                }
            }
            for await (url, result) in group {
                guard let index = repositories.firstIndex(where: { $0.url == url }) else { continue }
                repositories[index].isLoading = false
                switch result {
                case .success(let repo):
                    repositories[index].label = repo.label
                    repositories[index].packages = repo.packages
                    repositories[index].error = nil
                case .failure(let error):
                    repositories[index].error = error.localizedDescription
                }
            }
        }
    }

    /// Adds a repository and refreshes the index. Returns an error message, or
    /// nil when the repository was added (or already exists).
    func addRepository(_ raw: String) async -> String? {
        guard let url = SileoPackageIndex.normalizeRepositoryURL(raw) else {
            return SileoPackageError.invalidRepositoryURL.localizedDescription
        }
        if repositories.contains(where: { $0.url == url }) { return nil }
        repositories.append(SileoRepositoryState(
            url: url, label: url.host ?? url.absoluteString,
            packages: [], isLoading: true, error: nil))
        SileoPackageStorage.saveRepositoryURLs(repositories.map(\.url))
        await refresh()
        return nil
    }

    func removeRepository(_ id: String) {
        repositories.removeAll { $0.id == id }
        SileoPackageStorage.saveRepositoryURLs(repositories.map(\.url))
    }

    func savedPackages(for kind: SileoPackageKind) -> [SavedSileoPackage] {
        saved.filter { $0.kind == kind }
    }

    func savedRecord(for package: SileoPackage, repository: URL,
                     kind: SileoPackageKind) -> SavedSileoPackage? {
        let id = SavedSileoPackage.makeID(
            repositoryURL: repository.absoluteString, package: package.package,
            version: package.version, architecture: package.architecture, kind: kind)
        return saved.first { $0.id == id }
    }

    func download(_ package: SileoPackage, repository: URL,
                  kind: SileoPackageKind) async throws -> SileoPackageExtraction {
        busyMessage = "Downloading \(package.displayName)…"
        defer { busyMessage = nil }
        let result = try await Task.detached(priority: .userInitiated) {
            try await SileoPackageManager.downloadAndExtract(
                package: package, repoURL: repository, kind: kind)
        }.value
        let record = SavedSileoPackage(
            repositoryURL: repository.absoluteString,
            package: package.package,
            name: package.displayName,
            version: package.version,
            architecture: package.architecture,
            section: package.section,
            kind: kind,
            debPath: result.debRelativePath,
            downloadedAt: Date(),
            themes: result.themes.map(\.lastPathComponent),
            fontNames: result.fonts.map(\.lastPathComponent),
            icon: package.icon,
            depiction: package.depiction,
            author: package.author)
        upsert(record)
        return result
    }

    func importLocalDeb(_ url: URL, kind: SileoPackageKind) async throws -> SileoPackageExtraction {
        busyMessage = "Reading \(url.lastPathComponent)…"
        defer { busyMessage = nil }
        let result = try await Task.detached(priority: .userInitiated) {
            try await SileoPackageManager.importLocalDeb(url, kind: kind)
        }.value
        let info = result.info
        let record = SavedSileoPackage(
            repositoryURL: "Local",
            package: info.package,
            name: info.displayName,
            version: info.version,
            architecture: info.architecture,
            section: info.section,
            kind: kind,
            debPath: result.debRelativePath,
            downloadedAt: Date(),
            themes: result.themes.map(\.lastPathComponent),
            fontNames: result.fonts.map(\.lastPathComponent),
            icon: "",
            depiction: "",
            author: info.author)
        upsert(record)
        return result
    }

    func openSaved(_ record: SavedSileoPackage) async throws -> SileoPackageExtraction {
        guard let debURL = SileoPackagePaths.standard.absoluteURL(forRelativePath: record.debPath) else {
            throw SileoPackageError.invalidPath
        }
        busyMessage = "Reading \(record.displayName)…"
        defer { busyMessage = nil }
        let result = try await Task.detached(priority: .userInitiated) {
            try SileoPackageManager.extract(debURL: debURL, kind: record.kind)
        }.value
        var updated = record
        updated.themes = result.themes.map(\.lastPathComponent)
        updated.fontNames = result.fonts.map(\.lastPathComponent)
        upsert(updated)
        return result
    }

    func deleteSaved(_ record: SavedSileoPackage) {
        if let url = SileoPackagePaths.standard.absoluteURL(forRelativePath: record.debPath) {
            try? FileManager.default.removeItem(at: url)
        }
        saved.removeAll { $0.id == record.id }
        SileoPackageStorage.saveSavedPackages(saved)
    }

    private func upsert(_ record: SavedSileoPackage) {
        saved.removeAll { $0.id == record.id }
        saved.insert(record, at: 0)
        SileoPackageStorage.saveSavedPackages(saved)
    }
}
