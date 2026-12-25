// SPDX-License-Identifier: GPL-3.0-only
//
//  CSStoreEngine.swift
//  PosterBoard container resolution for the Studio bridge.
//
//  Discovery runs entirely through Samae's Spark access (PosterStore.findContainer).
//  The old worse_query inode scan (pathleak) and CSStore2 store-walk fallback
//  have been removed — Spark does the same and more across iOS 26.0–27.4 beta 1.
//

import Foundation

final class CSStoreEngine: @unchecked Sendable {
    static let shared = CSStoreEngine()
    private init() {}

    private let stateLock = NSLock()
    private var cachedPath: String?

    static func normalizeVarPath(_ rawPath: String) -> String {
        var p = (rawPath as NSString).standardizingPath
        if p.hasPrefix("/private/var/") { p = String(p.dropFirst(8)) }
        return p
    }

    static func canonicalPrivatePath(_ rawPath: String) -> String {
        let p = (rawPath as NSString).standardizingPath
        if p == "/var" { return "/private/var" }
        if p.hasPrefix("/var/") { return "/private" + p }
        return p
    }

    func invalidate() {
        stateLock.lock(); cachedPath = nil; stateLock.unlock()
    }

    /// Resolve the PosterBoard data container.
    /// Spark first (the single access path Samae uses everywhere); a direct
    /// containermanager query as a zero-scan secondary. No inode scan.
    func resolvePosterBoardContainerPath() -> String {
        stateLock.lock(); let cached = cachedPath; stateLock.unlock()
        if let cached, !cached.isEmpty { return cached }

        var result = ""
        if let samae = try? PosterStore.findContainer() {
            result = Self.normalizeVarPath(samae.path)
        } else if let mcm = csstore_mcm_find_app_container("com.apple.PosterBoard"), !mcm.isEmpty {
            result = Self.normalizeVarPath(mcm)
        }
        if !result.isEmpty {
            stateLock.lock(); cachedPath = result; stateLock.unlock()
        }
        return result
    }
}
