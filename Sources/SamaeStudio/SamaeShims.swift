// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeShims.swift
//  Bridges Samae's vendored engine onto Samae's infrastructure. Samae asked
//  for file access through SparkBridge; Samae grants through Hotd0g
//  (splork), so this maps the small used surface onto Hotd0g and drops the
//  app-group machinery Samae does not need.
//

import Foundation

final class SparkBridge: @unchecked Sendable {
    static let shared = SparkBridge()
    private init() {}

    @discardableResult
    func grantAccess(path: String, requireWrite: Bool = true) -> (Bool, Int64, String) {
        // Route through Samae's single Spark access path (auto carrier +
        // Hotd0g + siriactionsd) — Samae shares Samae's escape, no second one.
        return SamaeAccess.grant(path) ? (true, 0, "") : (false, 0, "Spark grant failed: \(path)")
    }
    func releaseAccess(path: String) {}
    func hasActiveAccess(path: String) -> Bool { FileManager.default.isReadableFile(atPath: path) }
    var hasUsableAppGroupContainer: Bool { true }
    var activeAppGroup: String { "" }
    @discardableResult func refreshAppGroup() -> String { "" }
}


// MARK: - English-only localization shim
// Replaces the removed SamaeLocalization.swift. Samae ships English for the
// Studio surface (no in-app language switch, no bilingual Chinese strings).

public final class SamaeLocalization: ObservableObject {
    public static let shared = SamaeLocalization()
    private init() {}
    public static var effectiveLanguageCode: String { "en" }
    public static var isEnglish: Bool { true }
    public var isEnglish: Bool { true }
    public var effectiveLocale: Locale { Locale(identifier: "en") }
}
