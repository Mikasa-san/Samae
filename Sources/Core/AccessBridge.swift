// SPDX-License-Identifier: GPL-3.0-only
//
//  AccessBridge.swift
//  Objective-C-callable grant over Samae's access stack, so the csstore reader
//  (CSStore) reaches files through the single access path: Terminus on
//  27.0–27.2.1, otherwise Hotd0g's token fast path/carrier/siriactionsd grant.
//

import Foundation

@objc(SamaeAccess)
final class SamaeAccess: NSObject {
    @objc static func grant(_ path: String) -> Bool {
        if TerminusAccess.isSupported {
            guard TerminusAccess.ensureAccess() else { return false }
        } else {
            Hotd0g.autoDiscoverCarrier()
        }
        do { try Hotd0g.grant(path); return true } catch { return false }
    }
}
