// SPDX-License-Identifier: GPL-3.0-only
//
//  AppSourceManager.swift
//  Samae
//
//  Manages the Samae signing-tool repository link (Feather / SideStore / AltStore /
//  ESign / TrollApps) and in-app OTA release update checking. GitHub direct only.
//

import Foundation
import Combine
import UIKit

enum SigningClientTarget: String, CaseIterable, Identifiable {
    case feather
    case sidestore
    case altstore
    case esign
    case trollapps

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .feather: return "Feather"
        case .sidestore: return "SideStore"
        case .altstore: return "AltStore"
        case .esign: return "ESign"
        case .trollapps: return "TrollApps"
        }
    }

    var symbolName: String {
        switch self {
        case .feather: return "leaf.fill"
        case .sidestore: return "shippingbox.fill"
        case .altstore: return "arrow.down.app.fill"
        case .esign: return "signature"
        case .trollapps: return "sparkles.rectangle.stack.fill"
        }
    }

    var usesESignFormat: Bool { self == .esign }

    func deepLinkURL(for sourceURL: String) -> URL? {
        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "&+=?")
        let encoded = sourceURL.addingPercentEncoding(withAllowedCharacters: allowed) ?? sourceURL
        switch self {
        case .feather:    return URL(string: "feather://source/\(sourceURL)")
        case .sidestore:  return URL(string: "sidestore://source?url=\(encoded)")
        case .altstore:   return URL(string: "altstore://source?url=\(encoded)")
        case .esign:      return URL(string: "esign://addsource?url=\(encoded)")
        case .trollapps:  return URL(string: "trollapps://add?url=\(encoded)")
        }
    }
}

struct RemoteVersionInfo: Equatable, Sendable {
    let version: String
    let buildVersion: String?
    let dateString: String
    let changelog: String
    let downloadURL: String
    let sizeBytes: Int64
}

@MainActor
final class AppSourceManager: ObservableObject {
    static let shared = AppSourceManager()

    nonisolated static let defaultRepoSlug = "Mikasa-san/Samae"

    @Published var repoSlug: String {
        didSet {
            let previous = Self.currentEffectiveRepoSlug()
            let trimmed = repoSlug.trimmingCharacters(in: .whitespacesAndNewlines)
            UserDefaults.standard.set(trimmed.isEmpty ? Self.defaultRepoSlug : trimmed, forKey: "samae_source_repo_slug")
            if previous != normalizedSlug {
                latestRelease = nil
                hasNewerUpdate = false
                lastCheckStatus = ""
            }
        }
    }

    @Published var githubToken: String {
        didSet {
            UserDefaults.standard.set(githubToken.trimmingCharacters(in: .whitespacesAndNewlines), forKey: "samae_source_github_token")
        }
    }

    @Published private(set) var isCheckingUpdate: Bool = false
    @Published private(set) var latestRelease: RemoteVersionInfo?
    @Published private(set) var hasNewerUpdate: Bool = false
    @Published private(set) var lastCheckStatus: String = ""
    @Published private var dismissedUpdate = UserDefaults.standard.string(forKey: "Samae.update.dismissedSourceVersion")

    var bannerVersion: String? {
        guard hasNewerUpdate, let latestRelease, dismissedUpdate != updateID(latestRelease) else { return nil }
        return latestRelease.version
    }

    func dismissUpdateBanner() {
        guard let latestRelease else { return }
        let identifier = updateID(latestRelease)
        UserDefaults.standard.set(identifier, forKey: "Samae.update.dismissedSourceVersion")
        dismissedUpdate = identifier
    }

    private func updateID(_ release: RemoteVersionInfo) -> String {
        "\(normalizedSlug)|\(release.version)|\(release.buildVersion ?? "")"
    }

    /// Samae ships GitHub-direct only; CN mirrors were removed.
    nonisolated static var prefersCNMirror: Bool { false }

    nonisolated static var currentGitHubToken: String {
        (UserDefaults.standard.string(forKey: "samae_source_github_token") ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    nonisolated static func currentEffectiveRepoSlug() -> String {
        let savedSlug = UserDefaults.standard.string(forKey: "samae_source_repo_slug") ?? defaultRepoSlug
        let cleaned = savedSlug.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "https://github.com/", with: "")
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        return cleaned.contains("/") ? cleaned : defaultRepoSlug
    }

    /// Attaches an optional private test token only for the Samae repo on GitHub hosts.
    nonisolated static func applyGitHubAuthIfNeeded(to request: inout URLRequest) {
        let token = currentGitHubToken
        guard !token.isEmpty,
              let url = request.url,
              let host = url.host?.lowercased(),
              host == "raw.githubusercontent.com"
                || host == "api.github.com"
                || host == "github.com"
                || host == "objects.githubusercontent.com" else { return }
        let slugLower = currentEffectiveRepoSlug().lowercased()
        guard url.path.lowercased().contains("/\(slugLower)/") else { return }
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
    }

    private init() {
        let savedSlug = UserDefaults.standard.string(forKey: "samae_source_repo_slug") ?? Self.defaultRepoSlug
        self.repoSlug = savedSlug.isEmpty ? Self.defaultRepoSlug : savedSlug
        self.githubToken = UserDefaults.standard.string(forKey: "samae_source_github_token") ?? ""
    }

    private var normalizedSlug: String {
        let cleaned = repoSlug.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "https://github.com/", with: "")
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        return cleaned.contains("/") ? cleaned : Self.defaultRepoSlug
    }

    private var rawBase: String { "https://raw.githubusercontent.com/\(normalizedSlug)/main" }

    var activeAltStoreRepoURL: String { "\(rawBase)/repo/apps.json" }
    var activeESignRepoURL: String { "\(rawBase)/repo/esign.json" }
    var effectiveRepoSlug: String { normalizedSlug }

    func candidateRawURLs(for relativeRepoPath: String) -> [URL] {
        CloudGalleryManager.buildRepoURLs(pathOrURL: relativeRepoPath, repoSlug: normalizedSlug, branch: "main")
    }


    func copyRepoURL(esignFormat: Bool) -> String {
        let targetURL = esignFormat ? activeESignRepoURL : activeAltStoreRepoURL
        UIPasteboard.general.string = targetURL
        SamaeHaptics.notify(.success)
        return targetURL
    }

    func openInSigningClient(_ client: SigningClientTarget, onFallbackCopied: @escaping (String) -> Void) {
        let sourceURL = client.usesESignFormat ? activeESignRepoURL : activeAltStoreRepoURL
        Self.addToSigningClient(client, sourceURL: sourceURL,
                                onFallbackCopied: onFallbackCopied)
    }

    /// Adds any app source URL (not only Samae's) to a signing tool. Used by
    /// the unified Sources screen for companion app sources.
    static func addToSigningClient(_ client: SigningClientTarget, sourceURL: String,
                                   onFallbackCopied: @escaping (String) -> Void) {
        UIPasteboard.general.string = sourceURL
        SamaeHaptics.selection()
        guard let deepURL = client.deepLinkURL(for: sourceURL) else { onFallbackCopied(sourceURL); return }
        UIApplication.shared.open(deepURL, options: [:]) { opened in
            if !opened { Task { @MainActor in onFallbackCopied(sourceURL) } }
        }
    }

    func checkIfDue() async {
        let defaults = UserDefaults.standard
        let sameSource = defaults.string(forKey: "Samae.update.lastSource") == normalizedSlug
        let recent = Date().timeIntervalSince1970 - defaults.double(forKey: "Samae.update.lastCheck") < 6 * 60 * 60
        if !sameSource || !recent {
            await checkForUpdates(manual: false)
        }
    }

    func checkForUpdates(manual: Bool = true) async {
        if SamaeJailbreak.isJailbreakEdition {
            lastCheckStatus = L("Update Samae JB from your package manager or TrollStore.")
            hasNewerUpdate = false
            return
        }
        guard !isCheckingUpdate else { return }
        isCheckingUpdate = true
        defer { isCheckingUpdate = false }
        lastCheckStatus = ""

        let base = rawBase
        let source = normalizedSlug
        let token = githubToken
        let candidateURLs = ["\(base)/repo/apps.json", "\(base)/repo.json"]
        let currentVer = SamaeDevice.appVersion
        let currentBuild = (Bundle.main.infoDictionary?["CFBundleVersion"] as? String) ?? "1"
        let bundleID = Bundle.main.bundleIdentifier ?? "com.hitori.samae"

        let fetched = await Self.fetchLatestFromCandidates(candidateURLs, bundleID: bundleID)
        guard !Task.isCancelled, rawBase == base, githubToken == token else { return }
        UserDefaults.standard.set(source, forKey: "Samae.update.lastSource")
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: "Samae.update.lastCheck")
        switch fetched {
        case .success(let info):
            latestRelease = info
            hasNewerUpdate = Self.isRemoteNewer(remoteVer: info.version, remoteBuild: info.buildVersion,
                                               localVer: currentVer, localBuild: currentBuild)
            if hasNewerUpdate {
                lastCheckStatus = String(format: L("Update available: %@"), info.version)
                if manual { SamaeHaptics.notify(.success) }
            } else {
                lastCheckStatus = String(format: L("You are up to date (v%@)"), currentVer)
                if manual { SamaeHaptics.selection() }
            }
        case .failure(let error):
            lastCheckStatus = error.localizedDescription
            if manual { SamaeHaptics.notify(.warning) }
        }
    }

    // MARK: - Networking & SemVer

    nonisolated private static func fetchLatestFromCandidates(_ urls: [String], bundleID: String) async -> Result<RemoteVersionInfo, Error> {
        var lastError: Error?
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 8
        config.requestCachePolicy = .reloadIgnoringLocalCacheData
        let session = URLSession(configuration: config)
        for raw in urls {
            guard let u = URL(string: raw) else { continue }
            do {
                var req = URLRequest(url: u, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 8)
                req.setValue("Samae/\(SamaeDevice.appVersion)", forHTTPHeaderField: "User-Agent")
                Self.applyGitHubAuthIfNeeded(to: &req)
                let (data, resp) = try await session.data(for: req)
                guard let http = resp as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                    throw NSError(domain: "SamaeRepo", code: -1,
                                  userInfo: [NSLocalizedDescriptionKey: "Repository source is not reachable yet"])
                }
                if let parsed = parseRepoJSON(data, bundleID: bundleID) { return .success(parsed) }
            } catch { lastError = error }
        }
        return .failure(lastError ?? NSError(domain: "SamaeRepo", code: -2,
                        userInfo: [NSLocalizedDescriptionKey: "Could not connect to the app source"]))
    }

    nonisolated private static func parseRepoJSON(_ data: Data, bundleID: String) -> RemoteVersionInfo? {
        guard let root = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              let apps = root["apps"] as? [[String: Any]] else { return nil }
        // A signing tool may change the installed bundle ID. Match the canonical
        // Samae ID explicitly rather than accidentally advertising another app.
        let matchedApp = apps.first(where: { ($0["bundleIdentifier"] as? String) == bundleID })
            ?? apps.first(where: { ($0["bundleIdentifier"] as? String) == "com.hitori.samae" })
        guard let app = matchedApp else { return nil }
        if let versions = app["versions"] as? [[String: Any]], let latest = versions.first {
            return RemoteVersionInfo(
                version: (latest["version"] as? String) ?? "1.0.0",
                buildVersion: latest["buildVersion"] as? String,
                dateString: (latest["date"] as? String) ?? "",
                changelog: (latest["localizedDescription"] as? String) ?? "",
                downloadURL: (latest["downloadURL"] as? String) ?? "",
                sizeBytes: (latest["size"] as? NSNumber)?.int64Value ?? 0)
        } else if let ver = app["version"] as? String {
            return RemoteVersionInfo(
                version: ver,
                buildVersion: app["buildVersion"] as? String,
                dateString: (app["versionDate"] as? String) ?? "",
                changelog: (app["versionDescription"] as? String) ?? (app["localizedDescription"] as? String) ?? "",
                downloadURL: (app["downloadURL"] as? String) ?? "",
                sizeBytes: (app["size"] as? NSNumber)?.int64Value ?? 0)
        }
        return nil
    }

    nonisolated static func isRemoteNewer(remoteVer: String, remoteBuild: String?, localVer: String, localBuild: String) -> Bool {
        let rParts = remoteVer.trimmingCharacters(in: CharacterSet(charactersIn: "vV ")).split(separator: ".").map { Int($0) ?? 0 }
        let lParts = localVer.trimmingCharacters(in: CharacterSet(charactersIn: "vV ")).split(separator: ".").map { Int($0) ?? 0 }
        for i in 0..<max(rParts.count, lParts.count) {
            let rv = i < rParts.count ? rParts[i] : 0
            let lv = i < lParts.count ? lParts[i] : 0
            if rv != lv { return rv > lv }
        }
        if let rbStr = remoteBuild, let rb = Int(rbStr), let lb = Int(localBuild), rb > lb { return true }
        return false
    }
}
