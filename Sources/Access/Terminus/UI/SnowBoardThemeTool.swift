// SPDX-License-Identifier: GPL-3.0-only
//
//  SnowBoardThemeTool.swift
//  Samae
//
//  SnowBoard Lite-style theme import. SnowBoard .theme folders/ZIPs carry
//  IconBundles PNGs and an IconOptions.plist. Samae applies them to
//  SpringBoard's live icon views in one session, so a respring restores the
//  stock icons and files on disk are never replaced.

import SwiftUI
import UIKit
import UniformTypeIdentifiers
import ZIPFoundation

private struct SnowBoardThemeImport {
    let name: String
    let icons: [IconImport]
    let hideLabels: Bool?
    let hasUnsupportedLayoutOptions: Bool
    /// A flat folder with every PNG in the theme, named as in the theme. The
    /// SpringBoard themer reads this and resolves bundle IDs and aliases.
    let themerFolder: URL
    let stagingDirectory: URL?
}

private enum SnowBoardThemeLoader {
    private static let fm = FileManager.default

    static func loadZip(_ url: URL) -> Result<SnowBoardThemeImport, Error> {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }

        let destination = fm.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        do {
            try fm.createDirectory(at: destination, withIntermediateDirectories: true)
            defer { try? fm.removeItem(at: destination) }
            try fm.unzipItem(at: url, to: destination)
            var name = url.deletingPathExtension().lastPathComponent
            if name.hasSuffix(".theme") { name = String(name.dropLast(6)) }
            return try loadFolder(destination, name: name, scoped: false)
        } catch {
            return .failure(error)
        }
    }

    static func loadFolder(_ folder: URL) -> Result<SnowBoardThemeImport, Error> {
        var name = folder.lastPathComponent
        if name.hasSuffix(".theme") { name = String(name.dropLast(6)) }
        return loadFolder(folder, name: name, scoped: true)
    }

    private static func loadFolder(_ folder: URL, name: String,
                                   scoped: Bool) -> Result<SnowBoardThemeImport, Error> {
        let stop = scoped ? folder.startAccessingSecurityScopedResource() : false
        defer { if stop { folder.stopAccessingSecurityScopedResource() } }
        do {
            let icons = try icons(from: folder)
            let staging = try stageThemerIcons(from: folder)
            let optionsURL = iconOptionsURL(in: folder)
            let options = optionsURL.flatMap(readOptions) ?? [:]
            let hide = (options["HideLabels"] as? NSNumber)?.boolValue
            let corner = (options["CustomCornerRadiusEnabled"] as? NSNumber)?.boolValue == true
                || (options["CustomCornerRadius"] as? NSNumber)?.doubleValue ?? 0 > 0
            let size = (options["CustomIconSizeEnabled"] as? NSNumber)?.boolValue == true
                || (options["CustomIconSize"] as? NSNumber)?.doubleValue ?? 0 > 0
            return .success(SnowBoardThemeImport(
                name: name.isEmpty ? L("SnowBoard Theme") : name,
                icons: icons,
                hideLabels: hide,
                hasUnsupportedLayoutOptions: corner || size,
                themerFolder: staging,
                stagingDirectory: staging))
        } catch {
            return .failure(error)
        }
    }

    /// SnowBoard's IconBundles format names files
    /// `<bundle-id>-large@2x.png`, `<bundle-id>@3x.png`, or occasionally just
    /// `icon@2x.png` inside a `<bundle-id>` directory. Theme authors also use
    /// display names such as `Phone.png` and `Settings.png`; the shared
    /// SnowBoard alias map resolves those to bundle IDs.
    private static func icons(from folder: URL) throws -> [IconImport] {
        let sources = iconBundlesDirectories(in: folder)
        guard !sources.isEmpty else {
            throw IconThemeError.invalidInput(
                L("No IconBundles folder or icon PNGs were found in this theme."))
        }
        var seen = Set<String>()
        var icons: [IconImport] = []
        for source in sources {
            let files = (try? fm.contentsOfDirectory(
                at: source, includingPropertiesForKeys: [.isRegularFileKey],
                options: [.skipsHiddenFiles])) ?? []
            for file in files where file.pathExtension.lowercased() == "png" {
                guard let bundleID = bundleID(for: file),
                      seen.insert(bundleID.lowercased()).inserted,
                      let png = IconThemeRepo.render(file) else { continue }
                icons.append(IconImport(id: bundleID,
                                        title: IconThemeStore.friendlyName(for: bundleID),
                                        png: png))
            }
        }
        guard !icons.isEmpty else {
            throw IconThemeError.invalidInput(
                L("No icons named by Bundle ID were found."))
        }
        return icons.sorted {
            $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
        }
    }

    private static func iconBundlesDirectories(in root: URL) -> [URL] {
        if root.lastPathComponent.caseInsensitiveCompare("IconBundles") == .orderedSame {
            return [root]
        }
        var found: [URL] = []
        let direct = root.appendingPathComponent("IconBundles", isDirectory: true)
        if fm.fileExists(atPath: direct.path) { found.append(direct) }
        if let walker = fm.enumerator(
            at: root, includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]) {
            for case let url as URL in walker {
                if url.path.contains("/__MACOSX/") { continue }
                if url.lastPathComponent.caseInsensitiveCompare("IconBundles") == .orderedSame,
                   !found.contains(url) {
                    found.append(url)
                }
            }
        }
        if !found.isEmpty { return found }
        // Some older themes put the PNGs directly in the theme folder or in a
        // single subfolder without naming it IconBundles.
        if hasPNGs(root) { return [root] }
        if let walker = fm.enumerator(
            at: root, includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]) {
            for case let url as URL in walker {
                if url.path.contains("/__MACOSX/") { continue }
                if url.hasDirectoryPath, hasPNGs(url) { return [url] }
            }
        }
        return []
    }

    private static func hasPNGs(_ directory: URL) -> Bool {
        ((try? fm.contentsOfDirectory(
            at: directory, includingPropertiesForKeys: nil,
            options: [.skipsHiddenFiles])) ?? [])
            .contains { $0.pathExtension.lowercased() == "png" }
    }

    private static func bundleID(for file: URL) -> String? {
        var base = file.deletingPathExtension().lastPathComponent
            .trimmingCharacters(in: .whitespaces)
        let suffixes = ["-large@3x", "-large@2x", "-large",
                        "@3x", "@2x", "@1x", "~iphone", "~ipad"]
        var changed = true
        while changed {
            changed = false
            for suffix in suffixes where base.hasSuffix(suffix) {
                base = String(base.dropLast(suffix.count))
                    .trimmingCharacters(in: .whitespaces)
                changed = true
                break
            }
        }
        if IconLayout.validBundleID(base) { return base }
        // SnowBoard themes also name icons by app display name ("Phone",
        // "Settings", "AppStore", …) or an Android package name. The shared
        // alias map handles those and the common size suffixes.
        var usedAlias = ObjCBool(false)
        let mapped = SamaeTerminusMappedIconBundleIDs(file.lastPathComponent, &usedAlias)
        if let mapped = mapped.first, !mapped.isEmpty { return mapped }
        // Generic icon filename inside a bundle-ID folder.
        let parent = file.deletingLastPathComponent().lastPathComponent
        return IconLayout.validBundleID(parent) ? parent : nil
    }

    /// Copies every PNG of the theme into one flat folder. The SpringBoard
    /// themer resolves bundle IDs and aliases itself, so the copy keeps the
    /// original file names. When several sizes share a name, the largest wins.
    private static func stageThemerIcons(from folder: URL) throws -> URL {
        let sources = iconBundlesDirectories(in: folder)
        guard !sources.isEmpty else {
            throw IconThemeError.invalidInput(
                L("No IconBundles folder or icon PNGs were found in this theme."))
        }
        let root = fm.temporaryDirectory
            .appendingPathComponent("SamaeSnowBoardThemeStaging", isDirectory: true)
        try fm.createDirectory(at: root, withIntermediateDirectories: true)
        let staging = root.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try fm.createDirectory(at: staging, withIntermediateDirectories: true)

        var chosen: [String: URL] = [:]
        var sizes: [String: Int64] = [:]
        for source in sources {
            let files = (try? fm.contentsOfDirectory(
                at: source, includingPropertiesForKeys: [.fileSizeKey, .isRegularFileKey],
                options: [.skipsHiddenFiles])) ?? []
            for file in files where file.pathExtension.lowercased() == "png" {
                let name = file.lastPathComponent
                let size = (try? file.resourceValues(forKeys: [.fileSizeKey]).fileSize).map(Int64.init) ?? 0
                if let previous = sizes[name], previous >= size { continue }
                chosen[name] = file
                sizes[name] = size
            }
        }
        guard !chosen.isEmpty else {
            throw IconThemeError.invalidInput(
                L("No IconBundles folder or icon PNGs were found in this theme."))
        }
        for (name, source) in chosen {
            try fm.copyItem(at: source, to: staging.appendingPathComponent(name))
        }
        // Also stage a canonical bundle-ID name for display-name aliases such
        // as Settings.png/Phone.png. The native themer resolves these too, but
        // exact names keep the two system apps working even when a theme mixes
        // @2x/@3x, -large and localized-style suffixes.
        var canonical: [String: (source: URL, size: Int64)] = [:]
        for (name, source) in chosen {
            let size = sizes[name] ?? 0
            for target in SamaeTerminusMappedIconBundleIDs(name, nil) where !target.isEmpty {
                guard chosen[target + ".png"] == nil else { continue }
                guard !chosen.keys.contains(where: {
                    $0.lowercased().hasPrefix(target.lowercased())
                }) else { continue }
                if canonical[target] == nil || canonical[target]!.size < size {
                    canonical[target] = (source, size)
                }
            }
        }
        for (target, entry) in canonical {
            let destination = staging.appendingPathComponent(target + ".png")
            if !fm.fileExists(atPath: destination.path) {
                try fm.copyItem(at: entry.source, to: destination)
            }
        }
        return staging
    }

    private static func iconOptionsURL(in folder: URL) -> URL? {
        guard let walker = fm.enumerator(at: folder,
                                         includingPropertiesForKeys: [.isRegularFileKey],
                                         options: [.skipsHiddenFiles]) else { return nil }
        var found: [URL] = []
        for case let file as URL in walker {
            guard file.lastPathComponent == "IconOptions.plist",
                  !file.path.contains("/__MACOSX/") else { continue }
            found.append(file)
        }
        return found.sorted { $0.pathComponents.count < $1.pathComponents.count }.first
    }

    private static func readOptions(_ url: URL) -> [String: Any]? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        var format = PropertyListSerialization.PropertyListFormat.binary
        return (try? PropertyListSerialization.propertyList(
            from: data, options: [], format: &format)) as? [String: Any]
    }
}

struct SnowBoardThemeTool: View {
    @EnvironmentObject private var app: AppModel
    @EnvironmentObject private var iconTheme: IconThemeModel
    @Environment(\.samaeInterfaceSize) private var interfaceSize
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    @State private var theme: SnowBoardThemeImport?
    @State private var working = false
    @State private var alertMessage: String?
    @State private var showZipPicker = false
    @State private var showFolderPicker = false
    @State private var showSileoBrowser = false
    @State private var savedThemes: [URL] = []
    @State private var previewIcon: IconImport?
    @State private var applyingTheme = false
    @State private var didApplyTheme = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "square.stack.3d.up.fill", tint: .indigo,
                             title: L("SnowBoard Lite"),
                             detail: L("Import SnowBoard .theme icons and options"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            Section {
                Button {
                    showZipPicker = true
                } label: {
                    ToolRow(icon: "doc.zipper", tint: .indigo, title: L("Choose Theme ZIP"), detail: "")
                }
                .buttonStyle(.plain)
                .disabled(working || iconTheme.busy)
                Button {
                    showFolderPicker = true
                } label: {
                    ToolRow(icon: "folder", tint: .blue, title: L("Choose .theme Folder"), detail: "")
                }
                .buttonStyle(.plain)
                .disabled(working || iconTheme.busy)
                Button {
                    showSileoBrowser = true
                } label: {
                    ToolRow(icon: "shippingbox.fill", tint: .indigo,
                            title: L("Sileo Repositories & .deb"),
                            detail: L("Download .theme packages or install a .deb file"))
                }
                .buttonStyle(.plain)
                .disabled(working || iconTheme.busy)
            } header: {
                Text(L("Import Theme"))
            } footer: {
                Text(L("Use a SnowBoard 2.0 .theme folder, ZIP or .deb package with IconBundles PNGs. Icons are applied through Samae's icon engine."))
            }
            .themedCard()

            if !savedThemes.isEmpty {
                Section {
                    ForEach(savedThemes, id: \.self) { url in
                        Button { importFolder(url) } label: {
                            ToolRow(icon: "paintpalette.fill", tint: .purple,
                                    title: Self.themeDisplayName(url),
                                    detail: L("Saved in On My iPhone > Samae > Themes"))
                        }
                        .buttonStyle(.plain)
                        .disabled(working || iconTheme.busy)
                        .swipeActions {
                            Button(role: .destructive) {
                                removeSavedTheme(url)
                            } label: {
                                Label(L("Delete"), systemImage: "trash")
                            }
                        }
                    }
                } header: {
                    Text(L("Saved Themes"))
                } footer: {
                    Text(L("Downloaded .deb themes and .theme folders you place in Samae > Themes appear here. The native Themes tweak reads the same folder."))
                }
                .themedCard()
            }

            if let theme {
                Section {
                    Text(theme.name)
                        .font(.title3.weight(.semibold))
                        .fixedSize(horizontal: false, vertical: true)
                    LabeledContent(L("Icons"), value: theme.icons.count.formatted())
                    if let hide = theme.hideLabels {
                        LabeledContent(L("Hide labels"), value: hide ? L("On") : L("Off"))
                    }
                    preview(for: theme.icons)
                    Button {
                        apply(theme)
                    } label: {
                        Label(L("Apply to Home Screen"), systemImage: "checkmark.circle")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SamaeActionStyle(prominent: true))
                    .disabled(working || applyingTheme || iconTheme.busy || !app.isTerminusUser || !SamaeTerminusSessionReuseSupported())
                } header: {
                    Text(L("Selected Theme"))
                } footer: {
                    Text(!SamaeTerminusSessionReuseSupported()
                         ? L("This A13 build allows one SpringBoard session per Samae launch. The theme and its HideLabels option stay until SpringBoard restarts; the Legacy session's teardown can restart SpringBoard and reset them. Reopen Samae after the session to try again.")
                         : (theme.hasUnsupportedLayoutOptions
                            ? L("Icons and HideLabels are applied through SpringBoard, the way SnowBoard Lite does it. Custom corner-radius and icon-size options from IconOptions.plist are not applied. A respring restores the stock icons.")
                            : L("Icons and HideLabels are applied through SpringBoard, the way SnowBoard Lite does it. Every app with a matching icon is covered, including Phone and Settings. A respring restores the stock icons.")))
                }
                .themedCard()
            }

            if didApplyTheme || iconTheme.offerRespring {
                Section {
                    Button {
                        app.respring()
                    } label: {
                        Label(L("Refresh SpringBoard"), systemImage: "arrow.triangle.2.circlepath")
                    }
                } footer: {
                    Text(L("Refresh SpringBoard to see the themed icons."))
                }
                .themedCard()
            }

            Section {
                Button(role: .destructive) {
                    restoreStockIcons()
                } label: {
                    Label(L("Restore Stock Icons"), systemImage: "arrow.uturn.backward.circle")
                }
                .disabled(working || applyingTheme || iconTheme.busy || !app.isTerminusUser || !SamaeTerminusSessionReuseSupported())
            } header: {
                Text(L("Stock Icons"))
            } footer: {
                Text(SamaeTerminusSessionReuseSupported()
                     ? L("Brings every app's usual icon back. A respring does the same.")
                     : L("This A13 build allows one SpringBoard session per Samae launch. Respring or reopen Samae to restore the stock icons."))
            }
            .themedCard()
        }
        .navigationTitle(L("SnowBoard Lite"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .fileImporter(isPresented: $showZipPicker,
                      allowedContentTypes: [.zip],
                      allowsMultipleSelection: false) { result in
            switch result {
            case .success(let urls):
                if let url = urls.first { importZip(url) }
            case .failure(let error):
                alertMessage = error.localizedDescription
            }
        }
        .sheet(isPresented: $showFolderPicker) {
            ThemeFolderPicker { url in
                showFolderPicker = false
                importFolder(url)
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showSileoBrowser) {
            SileoRepoBrowser(kind: .theme) { url in
                showSileoBrowser = false
                savedThemes = SileoPackageStorage.themeFolders()
                importFolder(url)
            }
            .ignoresSafeArea()
        }
        .sheet(item: $previewIcon) { icon in
            ScrollView {
                VStack(spacing: 16) {
                    if let image = UIImage(data: icon.png) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 160, maxHeight: 160)
                            .clipShape(.rect(cornerRadius: 32))
                            .accessibilityHidden(true)
                    }
                    Text(icon.title)
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                    Button(L("Done")) { previewIcon = nil }
                        .buttonStyle(SamaeActionStyle())
                }
                .padding(24)
                .frame(maxWidth: .infinity)
            }
            .samaeScreen()
        }
        .overlay {
            if iconTheme.busy {
                BusyOverlay(title: iconTheme.busyTitle, log: iconTheme.log)
            } else if working {
                BusyOverlay(title: L("Reading SnowBoard theme…"), log: [])
            } else if applyingTheme {
                BusyOverlay(title: L("Applying theme…"), log: [])
            }
        }
        .animation(.easeInOut(duration: 0.18), value: iconTheme.busy)
        .onAppear { savedThemes = SileoPackageStorage.themeFolders() }
        .onDisappear { cleanupStaging() }
        .alert(Brand.name, isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button(L("OK")) { alertMessage = nil }
        } message: {
            Text(alertMessage ?? "")
        }
    }

    @ViewBuilder
    private func preview(for icons: [IconImport]) -> some View {
        let sample = Array(icons.prefix(8))
        let size = interfaceSize.points(46)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: size), spacing: 10)], spacing: 10) {
            ForEach(sample) { icon in
                if let image = UIImage(data: icon.png) {
                    Button {
                        previewIcon = icon
                    } label: {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: size, height: size)
                            .clipShape(.rect(cornerRadius: size * 0.24))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(icon.title)
                }
            }
        }
        .padding(.vertical, 6)
    }

    private func importZip(_ url: URL) {
        guard !working else { return }
        working = true
        Task {
            let result = await Task.detached(priority: .userInitiated) {
                SnowBoardThemeLoader.loadZip(url)
            }.value
            working = false
            switch result {
            case .success(let imported):
                cleanupStaging()
                theme = imported
            case .failure(let error): alertMessage = error.localizedDescription
            }
        }
    }

    private func importFolder(_ url: URL) {
        guard !working else { return }
        working = true
        Task {
            let result = await Task.detached(priority: .userInitiated) {
                SnowBoardThemeLoader.loadFolder(url)
            }.value
            working = false
            switch result {
            case .success(let imported):
                cleanupStaging()
                theme = imported
            case .failure(let error): alertMessage = error.localizedDescription
            }
        }
    }

    private func removeSavedTheme(_ url: URL) {
        try? FileManager.default.removeItem(at: url)
        savedThemes = SileoPackageStorage.themeFolders()
    }

    private static func themeDisplayName(_ url: URL) -> String {
        let name = url.lastPathComponent
        return name.lowercased().hasSuffix(".theme") ? String(name.dropLast(6)) : name
    }

    private func apply(_ theme: SnowBoardThemeImport) {
        guard !working, !applyingTheme, !iconTheme.busy, app.isTerminusUser else { return }
        applyingTheme = true
        alertMessage = nil
        Task {
            let folder = theme.themerFolder.path
            let hideLabels = theme.hideLabels ?? false
            let outcome = await Task.detached(priority: .userInitiated) {
                () -> (Bool, String?) in
                var error: NSString?
                let ok = SamaeTerminusApplySnowBoardTheme(folder, hideLabels, &error)
                return (ok, error as String?)
            }.value
            applyingTheme = false
            if outcome.0 {
                didApplyTheme = true
                alertMessage = L("Theme applied. The icons stay until SpringBoard restarts or you restore the stock icons.")
            } else {
                alertMessage = outcome.1 ?? "SpringBoard did not accept the theme."
            }
        }
    }

    private func restoreStockIcons() {
        guard !working, !applyingTheme, app.isTerminusUser else { return }
        applyingTheme = true
        alertMessage = nil
        Task {
            let outcome = await Task.detached(priority: .userInitiated) {
                () -> (Bool, String?) in
                var error: NSString?
                let ok = SamaeTerminusRestoreStockIcons(&error)
                return (ok, error as String?)
            }.value
            applyingTheme = false
            if outcome.0 {
                didApplyTheme = false
                alertMessage = L("The stock icons are back.")
            } else {
                alertMessage = outcome.1 ?? "SpringBoard did not restore the stock icons."
            }
        }
    }

    private func cleanupStaging() {
        guard let staging = theme?.stagingDirectory else { return }
        try? FileManager.default.removeItem(at: staging)
    }
}
