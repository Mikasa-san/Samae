// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeJailbreak.swift
//  Compile-time identity for the rootless, RootHide and TrollStore builds.
//

import Foundation

/// The jailbreak edition is a separate app target compiled with
/// `SAMAESP_JAILBREAK`. It receives direct filesystem access from the signed
/// jailbreak/TrollStore entitlements and must never start Terminus or the
/// hotd0g/Splork fallback.
enum SamaeJailbreak {
    static var isJailbreakEdition: Bool {
        #if SAMAESP_JAILBREAK
        return true
        #else
        return false
        #endif
    }

    static var accessUnavailableMessage: String {
        L("Samae JB needs the direct filesystem access supplied by its jailbreak or TrollStore signature, but the no-sandbox entitlement is not active. Reinstall the matching Samae JB package. This build never starts Terminus or the hotd0g helper.")
    }

    /// Some existing tools (font replacement, SnowBoard runtime tweaks and the
    /// native runtime) need Terminus rather than file access. The jailbreak
    /// edition does not start Terminus, so those screens stay honest about
    /// being unavailable instead of offering a start button that cannot work.
    static var terminusOnlyFeatureMessage: String {
        L("This feature needs Terminus. Samae JB never starts Terminus; browsing or downloading may still work, but applying or restoring changes does not.")
    }

    static var terminusOnlyFeatureShortMessage: String {
        L("This feature needs Terminus, which Samae JB never starts.")
    }
}
