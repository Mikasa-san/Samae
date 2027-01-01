// SPDX-License-Identifier: GPL-3.0-only
//
//  SileoPackageSupport.swift
//  Samae
//
//  Sileo repository indexes and Debian package extraction for themes and
//  fonts. Downloaded .deb files stay in Documents/Samae/Packages, extracted
//  themes live in Documents/Themes (the same place the native Themes tweak
//  reads), and extracted fonts are handed to Font Overwrite's persistent
//  custom-font library.
//

import CryptoKit
import Foundation
import SWCompression

enum SileoPackageKind: String, Codable, CaseIterable, Identifiable, Sendable {
    case theme
    case font

    var id: String { rawValue }

    var title: String {
        switch self {
        case .theme: return "Sileo Themes"
        case .font: return "Sileo Fonts"
        }
    }

    var packageTitle: String {
        switch self {
        case .theme: return "Theme Packages"
        case .font: return "Font Packages"
        }
    }

    var emptyMessage: String {
        switch self {
        case .theme: return "No theme packages"
        case .font: return "No font packages"
        }
    }
}

struct SileoPackage: Identifiable, Hashable, Sendable {
    let package: String
    let name: String
    let version: String
    let architecture: String
    let section: String
    let description: String
    let author: String
    let maintainer: String
    let depiction: String
    let sileoDepiction: String
    let icon: String
    let filename: String
    let sha256: String
    let md5: String
    let size: Int?

    var id: String { "\(package)@\(version):\(architecture)" }
    var displayName: String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? package : trimmed
    }
    var isThemePackage: Bool {
        section.lowercased().contains("theme")
    }
    var isFontPackage: Bool {
        let value = section.lowercased()
        return value.hasPrefix("font") || value.contains("fonts")
    }

    func matches(_ kind: SileoPackageKind) -> Bool {
        switch kind {
        case .theme: return isThemePackage
        case .font: return isFontPackage
        }
    }

    func iconURL(relativeTo repository: URL) -> URL? {
        let value = icon.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return nil }
        if let absolute = URL(string: value), absolute.scheme != nil { return absolute }
        return URL(string: value, relativeTo: repository)?.absoluteURL
    }

    init(fields: [String: String]) {
        let package = DebianFields.value(fields, ["Package"])
        let name = DebianFields.value(fields, ["Name"])
        self.package = package
        self.name = name.isEmpty ? package : name
        self.version = DebianFields.value(fields, ["Version"])
        self.architecture = DebianFields.value(fields, ["Architecture"])
        self.section = DebianFields.value(fields, ["Section"])
        self.description = DebianFields.value(fields, ["Description"])
        self.author = DebianFields.value(fields, ["Author"])
        self.maintainer = DebianFields.value(fields, ["Maintainer"])
        self.depiction = DebianFields.value(fields, ["Depiction"])
        self.sileoDepiction = DebianFields.value(fields, ["SileoDepiction"])
        self.icon = DebianFields.value(fields, ["Icon"])
        self.filename = DebianFields.value(fields, ["Filename"])
        self.sha256 = DebianFields.value(fields, ["SHA256", "Sha256"])
        self.md5 = DebianFields.value(fields, ["MD5sum", "MD5Sum", "Md5sum"])
        if let raw = Int(DebianFields.value(fields, ["Size"])) { self.size = raw } else { self.size = nil }
    }
}

struct SileoRepoIndex: Sendable {
    let label: String
    let packages: [SileoPackage]
}

enum SileoPackageError: LocalizedError, Sendable {
    case invalidRepositoryURL
    case repositoryUnavailable
    case packageIndexUnreadable(String)
    case unsupportedArchive(String)
    case invalidPackage(String)
    case downloadFailed(String)
    case packageSizeMismatch
    case packageHashMismatch
    case packageTooLarge
    case noThemes
    case noFonts
    case invalidPath

    var errorDescription: String? {
        switch self {
        case .invalidRepositoryURL:
            return "Enter a valid http(s) repository URL."
        case .repositoryUnavailable:
            return "The repository's Packages index could not be loaded."
        case .packageIndexUnreadable(let detail):
            return detail.isEmpty ? "The repository index could not be read." : "The repository index could not be read: \(detail)"
        case .unsupportedArchive(let detail):
            return detail.isEmpty ? "This package uses an unsupported archive format." : "This package uses an unsupported archive format: \(detail)"
        case .invalidPackage(let detail):
            return detail.isEmpty ? "This is not a valid Debian package." : "This is not a valid Debian package: \(detail)"
        case .downloadFailed(let detail):
            return detail.isEmpty ? "The package download failed." : "The package download failed: \(detail)"
        case .packageSizeMismatch:
            return "The downloaded package size does not match the repository."
        case .packageHashMismatch:
            return "The downloaded package did not match the repository's checksum."
        case .packageTooLarge:
            return "This package is too large to download safely."
        case .noThemes:
            return "No .theme folders were found in this package."
        case .noFonts:
            return "No .ttf, .ttc or .otf fonts were found in this package."
        case .invalidPath:
            return "The package contains an unsafe path."
        }
    }
}

enum DebianFields {
    static func value(_ fields: [String: String], _ keys: [String]) -> String {
        for key in keys {
            if let value = fields[key], !value.isEmpty { return value }
        }
        return ""
    }

    static func parse(_ text: String) -> [String: String] {
        var fields: [String: String] = [:]
        var current: String?
        for raw in text.replacingOccurrences(of: "\r\n", with: "\n").split(separator: "\n", omittingEmptySubsequences: false) {
            let line = String(raw)
            if line.trimmingCharacters(in: .whitespaces).isEmpty { current = nil; continue }
            if let first = line.first, first == " " || first == "\t" {
                guard let key = current else { continue }
                let continuation = line.drop(while: { $0 == " " || $0 == "\t" })
                let value = continuation == "." ? "" : String(continuation)
                fields[key, default: ""] += "\n" + value
                continue
            }
            guard let colon = line.firstIndex(of: ":") else { continue }
            let key = String(line[..<colon]).trimmingCharacters(in: .whitespacesAndNewlines)
            let value = String(line[line.index(after: colon)...]).trimmingCharacters(in: .whitespacesAndNewlines)
            fields[key] = value
            current = key
        }
        return fields
    }

    static func stanzas(_ text: String) -> [[String: String]] {
        var result: [[String: String]] = []
        var lines: [String] = []
        func flush() {
            guard !lines.isEmpty else { return }
            let fields = parse(lines.joined(separator: "\n"))
            if !fields.isEmpty { result.append(fields) }
            lines.removeAll(keepingCapacity: true)
        }
        for raw in text.replacingOccurrences(of: "\r\n", with: "\n").split(separator: "\n", omittingEmptySubsequences: false) {
            let line = String(raw)
            if line.trimmingCharacters(in: .whitespaces).isEmpty { flush() }
            else { lines.append(line) }
        }
        flush()
        return result
    }
}

enum SileoPackageIndex {
    static let defaultRepository = "https://siieo.github.io/"

    static func normalizeRepositoryURL(_ raw: String) -> URL? {
        var value = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return nil }
        if !value.contains("://") { value = "https://" + value }
        guard var components = URLComponents(string: value) else { return nil }
        let scheme = components.scheme?.lowercased() ?? ""
        guard scheme == "http" || scheme == "https",
              let host = components.host, !host.isEmpty else { return nil }

        var path = components.path
        while path.hasSuffix("/") { path.removeLast() }
        let lower = path.lowercased()
        for name in ["packages.xz", "packages.gz", "packages.bz2", "packages.lzma", "packages", "release"] {
            if lower.hasSuffix("/" + name) {
                path = String(path.dropLast(name.count + 1))
                break
            }
        }
        while path.hasSuffix("/") { path.removeLast() }
        if !path.hasSuffix("/") { path += "/" }
        components.path = path
        components.query = nil
        components.fragment = nil
        return components.url
    }

    static func fetch(repoURL: URL) async throws -> SileoRepoIndex {
        guard let base = normalizeRepositoryURL(repoURL.absoluteString) else {
            throw SileoPackageError.invalidRepositoryURL
        }
        async let releaseText = fetchOptionalText(base.appendingPathComponent("Release"))
        let packages = try await fetchPackages(base: base)
        let release = await releaseText
        let fields = release.map(DebianFields.parse) ?? [:]
        let label = DebianFields.value(fields, ["Label", "Origin", "Suite"])
        return SileoRepoIndex(
            label: label.isEmpty ? (base.host ?? base.absoluteString) : label,
            packages: packages)
    }

    static func parse(_ text: String) -> [SileoPackage] {
        var seen = Set<String>()
        var packages: [SileoPackage] = []
        for stanza in DebianFields.stanzas(text) {
            let item = SileoPackage(fields: stanza)
            guard !item.package.isEmpty, !item.filename.isEmpty,
                  seen.insert(item.id).inserted else { continue }
            packages.append(item)
        }
        return packages.sorted {
            $0.displayName.localizedCaseInsensitiveCompare($1.displayName) == .orderedAscending
        }
    }

    private static func fetchPackages(base: URL) async throws -> [SileoPackage] {
        var lastDecodeError: Error?
        for name in ["Packages.xz", "Packages.gz", "Packages.bz2", "Packages.lzma", "Packages"] {
            let url = base.appendingPathComponent(name)
            guard let raw = await fetchOptionalData(url) else { continue }
            do {
                let data = try decompress(raw, name: name)
                if let text = String(data: data, encoding: .utf8) ?? String(data: data, encoding: .isoLatin1) {
                    let packages = parse(text)
                    if !packages.isEmpty { return packages }
                }
            } catch {
                lastDecodeError = error
            }
        }
        if let lastDecodeError { throw SileoPackageError.packageIndexUnreadable(lastDecodeError.localizedDescription) }
        throw SileoPackageError.repositoryUnavailable
    }

    private static func fetchOptionalData(_ url: URL) async -> Data? {
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse else { return nil }
            return 200..<300 ~= http.statusCode ? data : nil
        } catch {
            return nil
        }
    }

    private static func fetchOptionalText(_ url: URL) async -> String? {
        guard let data = await fetchOptionalData(url) else { return nil }
        return String(data: data, encoding: .utf8) ?? String(data: data, encoding: .isoLatin1)
    }

    private static func decompress(_ data: Data, name: String) throws -> Data {
        let lower = name.lowercased()
        if lower.hasSuffix(".xz") { return try XZArchive.unarchive(archive: data) }
        if lower.hasSuffix(".gz") { return try GzipArchive.unarchive(archive: data) }
        if lower.hasSuffix(".bz2") { return try BZip2.decompress(data: data) }
        if lower.hasSuffix(".lzma") { return try LZMA.decompress(data: data) }
        return data
    }
}

struct SileoPackagePaths: Sendable {
    let documents: URL

    static var standard: SileoPackagePaths {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return SileoPackagePaths(documents: documents)
    }

    var packagesRoot: URL { documents.appendingPathComponent("Samae/Packages", isDirectory: true) }
    var themesRoot: URL { documents.appendingPathComponent("Themes", isDirectory: true) }
    var fontsRoot: URL { documents.appendingPathComponent("CustomFonts", isDirectory: true) }

    func relativePath(for url: URL) -> String? {
        let root = documents.standardizedFileURL.path
        let path = url.standardizedFileURL.path
        guard path.hasPrefix(root + "/") else { return nil }
        return String(path.dropFirst(root.count + 1))
    }

    func absoluteURL(forRelativePath path: String) -> URL? {
        guard !path.isEmpty, !path.hasPrefix("/"), !path.contains("..") else { return nil }
        let url = documents.appendingPathComponent(path).standardizedFileURL
        let root = documents.standardizedFileURL.path
        guard url.path.hasPrefix(root + "/") else { return nil }
        return url
    }
}

struct DebPackageInfo: Codable, Hashable, Sendable {
    let package: String
    let name: String
    let version: String
    let architecture: String
    let section: String
    let description: String
    let author: String
    let maintainer: String

    var displayName: String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? package : trimmed
    }
}

struct SavedSileoPackage: Codable, Identifiable, Hashable, Sendable {
    let repositoryURL: String
    let package: String
    let name: String
    let version: String
    let architecture: String
    let section: String
    let kind: SileoPackageKind
    let debPath: String
    let downloadedAt: Date
    var themes: [String]
    var fontNames: [String]
    let icon: String
    let depiction: String
    let author: String

    var id: String { Self.makeID(repositoryURL: repositoryURL, package: package, version: version,
                                architecture: architecture, kind: kind) }

    var displayName: String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? package : trimmed
    }

    static func makeID(repositoryURL: String, package: String, version: String,
                       architecture: String, kind: SileoPackageKind) -> String {
        "\(repositoryURL)|\(package)|\(version)|\(architecture)|\(kind.rawValue)"
    }
}

struct SileoPackageExtraction: Identifiable, Sendable {
    let id = UUID()
    let info: DebPackageInfo
    let kind: SileoPackageKind
    let debRelativePath: String
    let themes: [URL]
    let fonts: [URL]
}

enum SileoPackageStorage {
    static let repositoriesKey = "Samae.sileo.repositories"
    static let savedPackagesKey = "Samae.sileo.savedPackages"

    static func loadRepositoryURLs() -> [URL] {
        if let data = UserDefaults.standard.data(forKey: repositoriesKey),
           let raw = try? JSONDecoder().decode([String].self, from: data) {
            let saved = raw.compactMap(SileoPackageIndex.normalizeRepositoryURL)
            // The built-in repository is always offered from the unified
            // Sources screen, so it cannot accidentally disappear after an
            // older build removed it.
            if let builtIn = SileoPackageIndex.normalizeRepositoryURL(
                SileoPackageIndex.defaultRepository),
               !saved.contains(builtIn) {
                return [builtIn] + saved
            }
            return saved
        }
        return SileoPackageIndex.normalizeRepositoryURL(SileoPackageIndex.defaultRepository).map { [$0] } ?? []
    }

    static func saveRepositoryURLs(_ urls: [URL]) {
        if let data = try? JSONEncoder().encode(urls.map(\.absoluteString)) {
            UserDefaults.standard.set(data, forKey: repositoriesKey)
        }
    }

    static func loadSavedPackages() -> [SavedSileoPackage] {
        guard let data = UserDefaults.standard.data(forKey: savedPackagesKey),
              let items = try? JSONDecoder().decode([SavedSileoPackage].self, from: data) else { return [] }
        let paths = SileoPackagePaths.standard
        return items.filter { record in
            guard let url = paths.absoluteURL(forRelativePath: record.debPath) else { return false }
            return FileManager.default.fileExists(atPath: url.path)
        }
    }

    static func saveSavedPackages(_ items: [SavedSileoPackage]) {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: savedPackagesKey)
        }
    }

    static func themeFolders() -> [URL] {
        let root = SileoPackagePaths.standard.themesRoot
        let fm = FileManager.default
        try? fm.createDirectory(at: root, withIntermediateDirectories: true)
        let urls = (try? fm.contentsOfDirectory(at: root, includingPropertiesForKeys: [.isDirectoryKey],
                                                options: [.skipsHiddenFiles])) ?? []
        return urls.filter { url in
            guard url.hasDirectoryPath else { return false }
            if url.lastPathComponent.lowercased().hasSuffix(".theme") { return true }
            let bundle = url.appendingPathComponent("IconBundles", isDirectory: true)
            var isDirectory: ObjCBool = false
            return fm.fileExists(atPath: bundle.path, isDirectory: &isDirectory) && isDirectory.boolValue
        }.sorted {
            $0.lastPathComponent.localizedCaseInsensitiveCompare($1.lastPathComponent) == .orderedAscending
        }
    }
}

// MARK: - Debian archive reader

private struct ARMember {
    let name: String
    let data: Data
}

private enum ARArchive {
    static func members(_ archive: Data) throws -> [ARMember] {
        guard archive.count >= 8, String(data: archive.prefix(8), encoding: .ascii) == "!<arch>\n" else {
            throw SileoPackageError.invalidPackage("missing ar header")
        }
        var result: [ARMember] = []
        var offset = 8
        let bytes = [UInt8](archive)
        while offset + 60 <= bytes.count {
            let header = Array(bytes[offset..<(offset + 60)])
            guard header[58] == 0x60, header[59] == 0x0a else {
                throw SileoPackageError.invalidPackage("bad ar member header")
            }
            let rawName = String(decoding: header[0..<16], as: UTF8.self)
                .trimmingCharacters(in: .whitespacesAndNewlines)
            let rawSize = String(decoding: header[48..<58], as: UTF8.self)
                .trimmingCharacters(in: .whitespacesAndNewlines)
            guard let declaredSize = Int(rawSize), declaredSize >= 0 else {
                throw SileoPackageError.invalidPackage("bad ar member size")
            }
            var name = rawName
            var start = offset + 60
            var size = declaredSize
            if name.hasPrefix("#1/"), let nameLength = Int(name.dropFirst(3)), nameLength >= 0 {
                guard start + nameLength <= bytes.count else {
                    throw SileoPackageError.invalidPackage("truncated ar long name")
                }
                name = String(decoding: bytes[start..<(start + nameLength)], as: UTF8.self)
                    .trimmingCharacters(in: CharacterSet(charactersIn: "\0"))
                start += nameLength
                size -= nameLength
            } else {
                while name.hasSuffix("/") { name.removeLast() }
            }
            guard name != "/" && name != "//", size >= 0, start + size <= bytes.count else {
                if name == "/" || name == "//" {
                    offset = start + declaredSize
                    if offset % 2 == 1 { offset += 1 }
                    continue
                }
                throw SileoPackageError.invalidPackage("truncated ar member \(name)")
            }
            result.append(ARMember(name: name, data: Data(bytes[start..<(start + size)])))
            offset = start + size
            if offset % 2 == 1 { offset += 1 }
        }
        return result
    }
}

private struct DebArchive {
    let info: DebPackageInfo
    let controlMember: ARMember
    let dataMember: ARMember

    static func open(data: Data) throws -> DebArchive {
        let members = try ARArchive.members(data)
        guard let binary = members.first(where: { $0.name == "debian-binary" }),
              String(data: binary.data, encoding: .ascii)?.hasPrefix("2.0") == true else {
            throw SileoPackageError.invalidPackage("missing debian-binary")
        }
        guard let control = members.first(where: {
            $0.name.lowercased().hasPrefix("control.tar")
        }) else {
            throw SileoPackageError.invalidPackage("missing control archive")
        }
        guard let payload = members.first(where: {
            $0.name.lowercased().hasPrefix("data.tar")
        }) else {
            throw SileoPackageError.invalidPackage("missing data archive")
        }
        let entries = try tarEntries(from: control)
        guard let controlEntry = entries.first(where: {
            $0.info.type == .regular && normalized($0.info.name).split(separator: "/").last == "control"
        }), let raw = controlEntry.data,
           let text = String(data: raw, encoding: .utf8) ?? String(data: raw, encoding: .isoLatin1) else {
            throw SileoPackageError.invalidPackage("missing control file")
        }
        let fields = DebianFields.parse(text)
        let package = DebianFields.value(fields, ["Package"])
        guard !package.isEmpty else {
            throw SileoPackageError.invalidPackage("control has no Package field")
        }
        let info = DebPackageInfo(
            package: package,
            name: DebianFields.value(fields, ["Name"]),
            version: DebianFields.value(fields, ["Version"]),
            architecture: DebianFields.value(fields, ["Architecture"]),
            section: DebianFields.value(fields, ["Section"]),
            description: DebianFields.value(fields, ["Description"]),
            author: DebianFields.value(fields, ["Author"]),
            maintainer: DebianFields.value(fields, ["Maintainer"]))
        return DebArchive(info: info, controlMember: control, dataMember: payload)
    }

    func dataEntries() throws -> [TarEntry] {
        try Self.tarEntries(from: dataMember)
    }

    private static func tarEntries(from member: ARMember) throws -> [TarEntry] {
        let raw = try decompress(member.data, name: member.name)
        guard raw.count <= 512 * 1024 * 1024 else { throw SileoPackageError.packageTooLarge }
        return try TarContainer.open(container: raw)
    }

    private static func decompress(_ data: Data, name: String) throws -> Data {
        let lower = name.lowercased()
        if lower.hasSuffix(".xz") { return try XZArchive.unarchive(archive: data) }
        if lower.hasSuffix(".gz") { return try GzipArchive.unarchive(archive: data) }
        if lower.hasSuffix(".bz2") { return try BZip2.decompress(data: data) }
        if lower.hasSuffix(".lzma") { return try LZMA.decompress(data: data) }
        if lower.hasSuffix(".zst") || lower.hasSuffix(".zstd") {
            throw SileoPackageError.unsupportedArchive("Zstandard (.zst) packages are not supported")
        }
        return data
    }

    private static func normalized(_ path: String) -> String {
        var value = path
        while value.hasPrefix("./") { value.removeFirst(2) }
        while value.hasPrefix("/") { value.removeFirst() }
        return value
    }
}

// MARK: - Package manager

enum SileoPackageManager {
    private static let maximumDownloadSize = 512 * 1024 * 1024
    private static let maximumExpandedSize = 1024 * 1024 * 1024
    private static let fontExtensions: Set<String> = ["ttf", "ttc", "otf", "otc"]

    static func downloadAndExtract(package: SileoPackage, repoURL: URL,
                                   kind: SileoPackageKind,
                                   paths: SileoPackagePaths = .standard) async throws -> SileoPackageExtraction {
        guard let remote = URL(string: package.filename, relativeTo: repoURL)?.absoluteURL,
              let scheme = remote.scheme?.lowercased(), scheme == "http" || scheme == "https" else {
            throw SileoPackageError.invalidPackage("invalid download URL")
        }
        if let size = package.size, size > maximumDownloadSize {
            throw SileoPackageError.packageTooLarge
        }
        let dest = cacheURL(repositoryURL: repoURL, package: package.package,
                            version: package.version, architecture: package.architecture,
                            fallbackName: remote.lastPathComponent, paths: paths)
        let fm = FileManager.default
        let cacheValid = fm.fileExists(atPath: dest.path)
            && ((try? cachedFileMatches(dest, package: package)) ?? false)
        if !cacheValid {
            let temp: URL
            let response: URLResponse
            do {
                (temp, response) = try await URLSession.shared.download(from: remote)
            } catch {
                throw SileoPackageError.downloadFailed(error.localizedDescription)
            }
            guard let http = response as? HTTPURLResponse, 200..<300 ~= http.statusCode else {
                throw SileoPackageError.downloadFailed("HTTP \((response as? HTTPURLResponse)?.statusCode ?? 0)")
            }
            try verifyFileSizeAndHash(temp, expectedSize: package.size,
                                      sha256: package.sha256, md5: package.md5)
            try fm.createDirectory(at: dest.deletingLastPathComponent(), withIntermediateDirectories: true)
            try? fm.removeItem(at: dest)
            do { try fm.moveItem(at: temp, to: dest) }
            catch { throw SileoPackageError.downloadFailed(error.localizedDescription) }
        }
        return try extract(debURL: dest, kind: kind, paths: paths)
    }

    static func importLocalDeb(_ source: URL, kind: SileoPackageKind,
                               paths: SileoPackagePaths = .standard) async throws -> SileoPackageExtraction {
        let scoped = source.startAccessingSecurityScopedResource()
        defer { if scoped { source.stopAccessingSecurityScopedResource() } }
        let data = try Data(contentsOf: source)
        guard data.count <= maximumDownloadSize else { throw SileoPackageError.packageTooLarge }
        let archive = try DebArchive.open(data: data)
        let dest = cacheURL(repositoryURL: nil, package: archive.info.package,
                            version: archive.info.version, architecture: archive.info.architecture,
                            fallbackName: source.lastPathComponent, paths: paths)
        let fm = FileManager.default
        try fm.createDirectory(at: dest.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: dest, options: .atomic)
        return try extract(debURL: dest, kind: kind, paths: paths)
    }

    static func extract(debURL: URL, kind: SileoPackageKind,
                        paths: SileoPackagePaths = .standard) throws -> SileoPackageExtraction {
        let data = try Data(contentsOf: debURL)
        guard data.count <= maximumDownloadSize else { throw SileoPackageError.packageTooLarge }
        let archive = try DebArchive.open(data: data)
        let entries = try archive.dataEntries()
        let relative = paths.relativePath(for: debURL) ?? debURL.lastPathComponent
        switch kind {
        case .theme:
            let themes = try extractThemes(from: entries, to: paths.themesRoot)
            return SileoPackageExtraction(info: archive.info, kind: kind, debRelativePath: relative,
                                          themes: themes, fonts: [])
        case .font:
            let fonts = try extractFonts(from: entries)
            return SileoPackageExtraction(info: archive.info, kind: kind, debRelativePath: relative,
                                          themes: [], fonts: fonts)
        }
    }

    private static func cacheURL(repositoryURL: URL?, package: String, version: String,
                                 architecture: String, fallbackName: String,
                                 paths: SileoPackagePaths) -> URL {
        let folder: String
        if let repositoryURL {
            let host = repositoryURL.host ?? "repo"
            let path = repositoryURL.path.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
            folder = sanitize(host + (path.isEmpty ? "" : "_" + path.replacingOccurrences(of: "/", with: "_")))
        } else {
            folder = "Local"
        }
        var base = sanitize("\(package)_\(version)_\(architecture)")
        if base.isEmpty { base = sanitize((fallbackName as NSString).deletingPathExtension) }
        if base.isEmpty { base = "package" }
        let filename = base + ".deb"
        return paths.packagesRoot.appendingPathComponent(folder, isDirectory: true)
            .appendingPathComponent(filename, isDirectory: false)
    }

    private static func cachedFileMatches(_ url: URL, package: SileoPackage) throws -> Bool {
        try verifyFileSizeAndHash(url, expectedSize: package.size,
                                  sha256: package.sha256, md5: package.md5)
        return true
    }

    private static func verifyFileSizeAndHash(_ url: URL, expectedSize: Int?,
                                              sha256: String, md5: String) throws {
        let attrs = try FileManager.default.attributesOfItem(atPath: url.path)
        let size = (attrs[.size] as? NSNumber)?.int64Value ?? 0
        if let expectedSize, Int64(expectedSize) != size { throw SileoPackageError.packageSizeMismatch }
        if !sha256.isEmpty {
            let actual = try hashFile(url, algorithm: .sha256)
            if actual.lowercased() != sha256.lowercased() { throw SileoPackageError.packageHashMismatch }
        } else if !md5.isEmpty {
            let actual = try hashFile(url, algorithm: .md5)
            if actual.lowercased() != md5.lowercased() { throw SileoPackageError.packageHashMismatch }
        }
    }

    private enum HashAlgorithm { case sha256, md5 }

    private static func hashFile(_ url: URL, algorithm: HashAlgorithm) throws -> String {
        let handle = try FileHandle(forReadingFrom: url)
        defer { try? handle.close() }
        var sha = SHA256()
        var md5 = Insecure.MD5()
        while true {
            let chunk = try handle.read(upToCount: 1 << 20) ?? Data()
            if chunk.isEmpty { break }
            switch algorithm {
            case .sha256: sha.update(data: chunk)
            case .md5: md5.update(data: chunk)
            }
        }
        switch algorithm {
        case .sha256: return sha.finalize().map { String(format: "%02x", $0) }.joined()
        case .md5: return md5.finalize().map { String(format: "%02x", $0) }.joined()
        }
    }

    private static func extractThemes(from entries: [TarEntry], to root: URL) throws -> [URL] {
        let files = try regularFiles(from: entries)
        guard !files.isEmpty else { throw SileoPackageError.noThemes }
        var roots: [[String]] = []
        var seen = Set<String>()
        for path in files.keys {
            let components = path.split(separator: "/").map(String.init)
            guard let theme = themeRoot(for: components), components.count > theme.count else { continue }
            let key = theme.joined(separator: "/")
            if seen.insert(key).inserted { roots.append(theme) }
        }
        guard !roots.isEmpty else { throw SileoPackageError.noThemes }

        var destinations: [String: URL] = [:]
        for rootComponents in roots {
            var name = rootComponents.last ?? "Theme"
            if !name.lowercased().hasSuffix(".theme") { name += ".theme" }
            guard destinations[name] == nil else { continue }
            let destination = root.appendingPathComponent(name, isDirectory: true)
            try? FileManager.default.removeItem(at: destination)
            destinations[name] = destination
        }
        let fm = FileManager.default
        for destination in destinations.values {
            try fm.createDirectory(at: destination, withIntermediateDirectories: true)
        }
        let sortedRoots = roots.sorted { $0.count > $1.count }
        for (path, data) in files {
            let components = path.split(separator: "/").map(String.init)
            guard let matched = sortedRoots.first(where: { rootComponents in
                guard components.count > rootComponents.count else { return false }
                return zip(rootComponents, components).allSatisfy {
                    $0.caseInsensitiveCompare($1) == .orderedSame
                }
            }) else { continue }
            var name = matched.last ?? "Theme"
            if !name.lowercased().hasSuffix(".theme") { name += ".theme" }
            guard let destination = destinations[name] else { continue }
            let relative = components[matched.count...].joined(separator: "/")
            guard !relative.isEmpty else { continue }
            let file = destination.appendingPathComponent(relative)
            try fm.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
            try data.write(to: file, options: .atomic)
        }
        return destinations.keys.sorted {
            $0.localizedCaseInsensitiveCompare($1) == .orderedAscending
        }.compactMap { destinations[$0] }
    }

    private static func themeRoot(for components: [String]) -> [String]? {
        if components.count >= 4 {
            for index in 0..<(components.count - 2) {
                if components[index].caseInsensitiveCompare("Library") == .orderedSame,
                   components[index + 1].caseInsensitiveCompare("Themes") == .orderedSame,
                   components.count > index + 3 {
                    return Array(components[0...index + 2])
                }
            }
        }
        if let index = components.firstIndex(where: { $0.lowercased().hasSuffix(".theme") }) {
            return Array(components[0...index])
        }
        if let index = components.firstIndex(where: {
            $0.caseInsensitiveCompare("IconBundles") == .orderedSame
        }), index > 0 {
            return Array(components[0..<index])
        }
        return nil
    }

    private static func extractFonts(from entries: [TarEntry]) throws -> [URL] {
        let files = try regularFiles(from: entries)
        let destination = FileManager.default.temporaryDirectory
            .appendingPathComponent("SamaeSileoFonts", isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        let fm = FileManager.default
        try fm.createDirectory(at: destination, withIntermediateDirectories: true)
        var used = Set<String>()
        var result: [URL] = []
        for (path, data) in files {
            let components = path.split(separator: "/").map(String.init)
            guard let original = components.last else { continue }
            let ext = (original as NSString).pathExtension.lowercased()
            guard fontExtensions.contains(ext) else { continue }
            var name = sanitize(original)
            let stem = (name as NSString).deletingPathExtension
            let suffix = (name as NSString).pathExtension
            var counter = 2
            while used.contains(name.lowercased()) {
                name = "\(stem)-\(counter).\(suffix)"
                counter += 1
            }
            used.insert(name.lowercased())
            let url = destination.appendingPathComponent(name)
            try data.write(to: url, options: .atomic)
            result.append(url)
        }
        guard !result.isEmpty else { throw SileoPackageError.noFonts }
        return result.sorted {
            $0.lastPathComponent.localizedCaseInsensitiveCompare($1.lastPathComponent) == .orderedAscending
        }
    }

    private static func regularFiles(from entries: [TarEntry]) throws -> [String: Data] {
        var files: [String: Data] = [:]
        var expanded = 0
        for entry in entries {
            guard entry.info.type == .regular, let data = entry.data else { continue }
            expanded += data.count
            guard expanded <= maximumExpandedSize else { throw SileoPackageError.packageTooLarge }
            var value = entry.info.name
            while value.hasPrefix("./") { value.removeFirst(2) }
            while value.hasPrefix("/") { value.removeFirst() }
            let components = value.split(separator: "/").map(String.init)
            guard !components.isEmpty, !components.contains(where: {
                $0 == ".." || $0 == "__MACOSX" || $0 == ".DS_Store" || $0.hasPrefix("._") || $0 == ".git"
            }) else { continue }
            files[components.joined(separator: "/")] = data
        }
        return files
    }

    private static func sanitize(_ name: String) -> String {
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "._-+() []"))
        let value = String(name.unicodeScalars.map { allowed.contains($0) ? Character($0) : "_" })
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return value.isEmpty ? "package" : value
    }
}
