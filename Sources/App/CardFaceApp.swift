// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeApp.swift
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers

@main
struct SamaeApp: App {
    @UIApplicationDelegateAdaptor(SamaeAppDelegate.self) private var appDelegate
    @StateObject private var model = AppModel()
    @StateObject private var springboard = SpringBoardModel()
    @StateObject private var statusBar = StatusBarModel()
    @StateObject private var tones = ToneModel()
    @StateObject private var iconTheme = IconThemeModel()
    @StateObject private var badges = BadgeModel()
    @StateObject private var localization = LocalizationManager.shared

    init() {
        // First-launch defaults: the signature Aurora theme with readable glass cards.
        // Users who've already set their own values keep them (register is
        // only used for keys with no stored value).
        UserDefaults.standard.register(defaults: [
            AppThemeStore.key: "default",
            ThemeStyle.cardOpacityKey: ThemeStyle.defaultCardOpacity,
            ThemeStyle.bannerOpacityKey: ThemeStyle.defaultBannerOpacity,
        ])
        StorageMigration.run()
        Hotd0g.consumeSavedTokens()
        // Move existing backups out of the app container before any tool can
        // write to them. On a fresh install this recreates the links so backups
        // left behind by a deleted Samae are visible again.
        _ = SamaePersistentBackups.prepare()
        SamaeFontBackupStore.migrateLegacyBackups()
        AppDataReset.applyPending()
        UIDocumentPickerViewController.samaeInstallFolderPickerFix()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(model)
                .environmentObject(springboard)
                .environmentObject(statusBar)
                .environmentObject(tones)
                .environmentObject(iconTheme)
                .environmentObject(badges)
                .environment(\.locale, localization.code.isEmpty
                             ? Locale.autoupdatingCurrent
                             : Locale(identifier: localization.code))
                .id(localization.code)
        }
    }
}

extension UIDocumentPickerViewController {
    /// On newer iOS the system can force `asCopy = true` on a folder picker,
    /// which returns a URL whose bookmark lacks the FileProvider identifier the
    /// carrier folder needs — so Hotd0g.saveCarrier rejects an otherwise valid
    /// folder. Swizzle the initializer so folder pickers always open in place.
    static func samaeInstallFolderPickerFix() {
        guard let original = class_getInstanceMethod(
                self, #selector(UIDocumentPickerViewController.init(forOpeningContentTypes:asCopy:))),
              let replacement = class_getInstanceMethod(
                self, #selector(UIDocumentPickerViewController.samae_init(forOpeningContentTypes:asCopy:)))
        else { return }
        method_exchangeImplementations(original, replacement)
    }

    @objc func samae_init(forOpeningContentTypes contentTypes: [UTType], asCopy: Bool) -> UIDocumentPickerViewController {
        let copy = contentTypes.contains(.folder) ? false : asCopy
        return samae_init(forOpeningContentTypes: contentTypes, asCopy: copy)
    }
}
