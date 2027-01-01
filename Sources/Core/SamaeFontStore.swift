// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeFontStore.swift
//  Samae
//
//  Reads the F0nt-Store index, verifies each pack's size and SHA-256, and keeps
//  a local cache. F0nt-Store is the default source; the unified Sources screen
//  can point this client at another HTTPS index without adding a second source
//  editor.
//
//  Store API and download flow Ported from F0nt by YangJiiii (GPL-3.0).
//
//  F0nt: https://github.com/YangJiiii/F0nt
//  Store: https://github.com/YangJiiii/F0nt-Store
//

import CryptoKit
import Foundation

struct SamaeFontCatalog: Decodable {
    let version: Int
    let name: String?
    let updated: String?
    let fonts: [SamaeFontCatalogItem]
}

struct SamaeFontCatalogItem: Decodable, Identifiable, Hashable {
    let id: String
    let name: String
    let author: String?
    let license: String?
    let description: [String: String]?
    let tags: [String]?
    let minIOS: String?
    let maxIOS: String?
    let preview: String?
    let file: String
    let size: Int
    let sha256: String
    let files: Int?
    let keyboard: Bool?
    /// "pack" (ZIP, default) or "emoji" (one AppleColorEmoji collection).
    let type: String?

    var isEmoji: Bool { type?.lowercased() == "emoji" }

    func localizedDescription(languageCode: String) -> String? {
        guard let description else { return nil }
        let code = languageCode.lowercased()
        if code.hasPrefix("zh") { return description["zh"] ?? description["en"] ?? description.values.first }
        if code.hasPrefix("vi") { return description["vi"] ?? description["en"] ?? description.values.first }
        return description["en"] ?? description.values.first
    }

    func supports(iosVersion: String) -> Bool {
        if let minIOS, SamaeFontStore.compare(iosVersion, minIOS) == .orderedAscending { return false }
        if let maxIOS, SamaeFontStore.compare(iosVersion, maxIOS) == .orderedDescending { return false }
        return true
    }
}

enum SamaeFontStoreError: LocalizedError {
    case badSource
    case http(Int)
    case badIndex(String)
    case unsupportedVersion(Int)
    case tooLarge
    case sizeMismatch(expected: Int, got: Int)
    case hashMismatch

    var errorDescription: String? {
        switch self {
        case .badSource:
            return "The font store address must be https://…/index.json."
        case .http(let code):
            return "The server returned HTTP \(code)."
        case .badIndex(let detail):
            return "Invalid index.json: \(detail)"
        case .unsupportedVersion(let version):
            return "index.json version \(version) is newer than this app. Update Samae."
        case .tooLarge:
            return "The font pack is too large."
        case .sizeMismatch(let expected, let got):
            return "Downloaded \(got) bytes; the index says \(expected). Try again."
        case .hashMismatch:
            return "SHA-256 doesn't match the index; the file changed or the download broke."
        }
    }
}

enum SamaeFontStore {
    static let defaultIndexURL =
        "https://raw.githubusercontent.com/YangJiiii/F0nt-Store/main/index.json"
    static let defaultName = "F0nt-Store"
    static let sourceKey = "samae.fontStore.indexURL"
    static let supportedIndexVersion = 1
    static let maxPackSize = 300 * 1024 * 1024
    static let maxIndexSize = 5 * 1024 * 1024

    /// Saved custom source, or the F0nt-Store default.
    static var sourceString: String {
        let saved = UserDefaults.standard.string(forKey: sourceKey)?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return saved.isEmpty ? defaultIndexURL : saved
    }

    static var hasCustomSource: Bool {
        !(UserDefaults.standard.string(forKey: sourceKey)?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? "").isEmpty
    }

    static var activeSourceURL: URL? {
        indexURL(from: sourceString)
    }

    static var activeHost: String {
        activeSourceURL?.host ?? "raw.githubusercontent.com"
    }

    /// Accepts a full index.json URL, a GitHub repo page URL
    /// (https://github.com/<user>/<repo>[/tree/<branch>]) or "<user>/<repo>".
    static func indexURL(from raw: String) -> URL? {
        var text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { text = defaultIndexURL }
        let shortRepo = text.range(
            of: "^[A-Za-z0-9-]+/[A-Za-z0-9._-]+$", options: .regularExpression) != nil
        if shortRepo { text = "https://github.com/" + text }
        guard let url = URL(string: text),
              url.scheme?.lowercased() == "https", let host = url.host?.lowercased() else {
            return nil
        }
        if host == "github.com" {
            let parts = url.pathComponents.filter { $0 != "/" }
            guard parts.count >= 2 else { return nil }
            let repo = parts[1].hasSuffix(".git") ? String(parts[1].dropLast(4)) : parts[1]
            let branch = (parts.count >= 4 && parts[2] == "tree") ? parts[3] : "main"
            return URL(string:
                "https://raw.githubusercontent.com/\(parts[0])/\(repo)/\(branch)/index.json")
        }
        if url.pathExtension.lowercased() == "json" { return url }
        return url.appendingPathComponent("index.json")
    }

    static func setSource(_ raw: String) throws {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            UserDefaults.standard.removeObject(forKey: sourceKey)
            return
        }
        guard let url = indexURL(from: trimmed) else { throw SamaeFontStoreError.badSource }
        UserDefaults.standard.set(url.absoluteString, forKey: sourceKey)
    }

    static func resetSource() {
        UserDefaults.standard.removeObject(forKey: sourceKey)
    }

    static func compare(_ a: String, _ b: String) -> ComparisonResult {
        let x = a.split(separator: ".").map { Int($0) ?? 0 }
        let y = b.split(separator: ".").map { Int($0) ?? 0 }
        for i in 0..<max(x.count, y.count) {
            let l = i < x.count ? x[i] : 0
            let r = i < y.count ? y[i] : 0
            if l != r { return l < r ? .orderedAscending : .orderedDescending }
        }
        return .orderedSame
    }

    /// Resolves a path from index.json. Only HTTPS results are allowed.
    static func resolve(_ path: String?, against base: URL) -> URL? {
        guard let path, !path.isEmpty,
              let url = URL(string: path, relativeTo: base)?.absoluteURL,
              url.scheme?.lowercased() == "https" else { return nil }
        return url
    }

    // MARK: - Catalog

    static func fetchCatalog(
        source: String = sourceString
    ) async throws -> (SamaeFontCatalog, URL) {
        guard let url = indexURL(from: source) else { throw SamaeFontStoreError.badSource }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData,
                                 timeoutInterval: 20)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        let (data, response) = try await URLSession.shared.data(for: request)
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw SamaeFontStoreError.http(http.statusCode)
        }
        guard data.count <= maxIndexSize else { throw SamaeFontStoreError.badIndex("index is too large") }
        let catalog: SamaeFontCatalog
        do {
            catalog = try JSONDecoder().decode(SamaeFontCatalog.self, from: data)
        } catch {
            throw SamaeFontStoreError.badIndex(error.localizedDescription)
        }
        guard catalog.version <= supportedIndexVersion else {
            throw SamaeFontStoreError.unsupportedVersion(catalog.version)
        }
        guard Set(catalog.fonts.map(\.id)).count == catalog.fonts.count else {
            throw SamaeFontStoreError.badIndex("duplicate font ids")
        }
        return (catalog, url)
    }

    // MARK: - Pack cache

    static var cacheDirectory: URL {
        let dir = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("FontStore", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static func cachedPackURL(for item: SamaeFontCatalogItem) -> URL {
        let safeID = item.id.replacingOccurrences(
            of: "[^A-Za-z0-9._-]", with: "_", options: .regularExpression)
        let ext = item.isEmoji ? "ttc" : "zip"
        return cacheDirectory.appendingPathComponent(
            "\(safeID)-\(item.sha256.prefix(16).lowercased()).\(ext)")
    }

    static func isCached(_ item: SamaeFontCatalogItem) -> Bool {
        let url = cachedPackURL(for: item)
        let size = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? NSNumber)?
            .intValue ?? -1
        return size == item.size
    }

    static func cacheSize() -> Int {
        let files = (try? FileManager.default.contentsOfDirectory(
            at: cacheDirectory, includingPropertiesForKeys: [.fileSizeKey])) ?? []
        return files.reduce(0) {
            $0 + ((try? $1.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0)
        }
    }

    static func clearCache() {
        try? FileManager.default.removeItem(at: cacheDirectory)
    }

    /// Returns a verified local copy. A cached file is checked again, so a
    /// truncated or replaced cache entry is repaired instead of applied.
    static func pack(
        for item: SamaeFontCatalogItem,
        base: URL,
        progress: @escaping @Sendable (Double) -> Void
    ) async throws -> URL {
        let cached = cachedPackURL(for: item)
        if isCached(item) {
            if (try? sha256(of: cached)) == item.sha256.lowercased() { return cached }
            try? FileManager.default.removeItem(at: cached)
        }
        guard item.size > 0, item.size <= maxPackSize else { throw SamaeFontStoreError.tooLarge }
        guard let remote = resolve(item.file, against: base) else {
            throw SamaeFontStoreError.badSource
        }

        let prefix = cached.lastPathComponent.components(separatedBy: "-")
            .dropLast().joined(separator: "-") + "-"
        for old in (try? FileManager.default.contentsOfDirectory(atPath: cacheDirectory.path)) ?? []
        where old.hasPrefix(prefix)
            && old.dropFirst(prefix.count).range(
                of: "^[0-9a-f]{16}\\.(zip|ttc)(\\.part)?$", options: .regularExpression) != nil {
            try? FileManager.default.removeItem(at: cacheDirectory.appendingPathComponent(old))
        }

        let partial = cached.appendingPathExtension("part")
        try? FileManager.default.removeItem(at: partial)
        let downloader = SamaeFontPackDownloader(
            destination: partial, limit: maxPackSize, progress: progress)
        try await withTaskCancellationHandler {
            try await downloader.run(remote)
        } onCancel: {
            downloader.cancel()
        }

        do {
            let got = (try? FileManager.default.attributesOfItem(atPath: partial.path)[.size]
                as? NSNumber)?.intValue ?? 0
            guard got == item.size else {
                throw SamaeFontStoreError.sizeMismatch(expected: item.size, got: got)
            }
            guard try sha256(of: partial) == item.sha256.lowercased() else {
                throw SamaeFontStoreError.hashMismatch
            }
            try? FileManager.default.removeItem(at: cached)
            try FileManager.default.moveItem(at: partial, to: cached)
        } catch {
            try? FileManager.default.removeItem(at: partial)
            throw error
        }
        return cached
    }

    static func applyCopy(of cached: URL) throws -> URL {
        let copy = FileManager.default.temporaryDirectory
            .appendingPathComponent("store-\(UUID().uuidString).\(cached.pathExtension)")
        try FileManager.default.copyItem(at: cached, to: copy)
        return copy
    }

    static func sha256(of url: URL) throws -> String {
        let handle = try FileHandle(forReadingFrom: url)
        defer { try? handle.close() }
        var hasher = SHA256()
        while let chunk = try handle.read(upToCount: 1 << 20), !chunk.isEmpty {
            hasher.update(data: chunk)
        }
        return hasher.finalize().map { String(format: "%02x", $0) }.joined()
    }
}

/// One download with progress, written to `destination`.
private final class SamaeFontPackDownloader: NSObject, URLSessionDownloadDelegate, @unchecked Sendable {
    private let destination: URL
    private let limit: Int
    private let progress: @Sendable (Double) -> Void
    private let lock = NSLock()
    private var continuation: CheckedContinuation<Void, Error>?
    private var session: URLSession?
    private var task: URLSessionDownloadTask?
    private var moveError: Error?

    init(destination: URL, limit: Int, progress: @escaping @Sendable (Double) -> Void) {
        self.destination = destination
        self.limit = limit
        self.progress = progress
    }

    func run(_ url: URL) async throws {
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
            lock.lock()
            self.continuation = continuation
            let configuration = URLSessionConfiguration.ephemeral
            configuration.timeoutIntervalForRequest = 30
            let session = URLSession(configuration: configuration, delegate: self, delegateQueue: nil)
            let task = session.downloadTask(with: url)
            self.session = session
            self.task = task
            lock.unlock()
            task.resume()
        }
    }

    func cancel() {
        lock.lock()
        let task = self.task
        lock.unlock()
        task?.cancel()
    }

    private func finish(_ error: Error?) {
        lock.lock()
        let continuation = self.continuation
        self.continuation = nil
        let session = self.session
        self.session = nil
        lock.unlock()
        session?.finishTasksAndInvalidate()
        if let error { continuation?.resume(throwing: error) } else { continuation?.resume() }
    }

    func urlSession(
        _ session: URLSession, downloadTask: URLSessionDownloadTask,
        didWriteData bytesWritten: Int64, totalBytesWritten: Int64,
        totalBytesExpectedToWrite: Int64
    ) {
        if totalBytesWritten > Int64(limit) {
            downloadTask.cancel()
            return
        }
        if totalBytesExpectedToWrite > 0 {
            progress(min(1, Double(totalBytesWritten) / Double(totalBytesExpectedToWrite)))
        }
    }

    func urlSession(
        _ session: URLSession, downloadTask: URLSessionDownloadTask,
        didFinishDownloadingTo location: URL
    ) {
        if let http = downloadTask.response as? HTTPURLResponse, http.statusCode != 200 {
            moveError = SamaeFontStoreError.http(http.statusCode)
            return
        }
        do {
            try? FileManager.default.removeItem(at: destination)
            try FileManager.default.moveItem(at: location, to: destination)
        } catch {
            moveError = error
        }
    }

    func urlSession(
        _ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?
    ) {
        if let error {
            if (error as? URLError)?.code == .cancelled,
               task.countOfBytesReceived > Int64(limit) {
                finish(SamaeFontStoreError.tooLarge)
            } else {
                finish(error)
            }
        } else {
            finish(moveError)
        }
    }
}
