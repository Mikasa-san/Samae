// SPDX-License-Identifier: GPL-3.0-only
//
//  SnowBoardThemeTool.swift
//  Samae
//
//  SnowBoard Lite-style theme import. SnowBoard .theme folders/ZIPs carry
//  IconBundles PNGs and an IconOptions.plist. Samae applies the icons through
//  its existing WebClip/IconState icon engine, so it inherits the same
//  Terminus-aware file access and automatic rollback as Icon Themes.

import SwiftUI
import UIKit
import UniformTypeIdentifiers
import ZIPFoundation

private struct SnowBoardThemeImport {
    let name: String
    let icons: [IconImport]
    let hideLabels: Bool?
    let hasUnsupportedLayoutOptions: Bool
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
                hasUnsupportedLayoutOptions: corner || size))
        } catch {
            return .failure(error)
        }
    }

    /// SnowBoard's IconBundles format names files
    /// `<bundle-id>-large@2x.png`, `<bundle-id>@3x.png`, or occasionally just
    /// `icon@2x.png` inside a `<bundle-id>` directory. Samae's generic theme
    /// scanner only strips one suffix, so SnowBoard imports resolve the
    /// bundle ID with Terminus's IconBundles rules instead.
    private static func icons(from folder: URL) throws -> [IconImport] {
        guard let source = iconBundlesDirectory(in: folder) else {
            throw IconThemeError.invalidInput(
                L("No IconBundles folder or icon PNGs were found in this theme."))
        }
        let files = (try? fm.contentsOfDirectory(
            at: source, includingPropertiesForKeys: [.isRegularFileKey],
            options: [.skipsHiddenFiles])) ?? []
        var seen = Set<String>()
        var icons: [IconImport] = []
        for file in files where file.pathExtension.lowercased() == "png" {
            guard let bundleID = bundleID(for: file),
                  seen.insert(bundleID.lowercased()).inserted,
                  let png = IconThemeRepo.render(file) else { continue }
            icons.append(IconImport(id: bundleID,
                                    title: IconThemeStore.friendlyName(for: bundleID),
                                    png: png))
        }
        guard !icons.isEmpty else {
            throw IconThemeError.invalidInput(
                L("No icons named by Bundle ID were found."))
        }
        return icons.sorted {
            $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
        }
    }

    private static func iconBundlesDirectory(in root: URL) -> URL? {
        if root.lastPathComponent.caseInsensitiveCompare("IconBundles") == .orderedSame {
            return root
        }
        let direct = root.appendingPathComponent("IconBundles", isDirectory: true)
        if fm.fileExists(atPath: direct.path) { return direct }
        if let walker = fm.enumerator(
            at: root, includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]) {
            for case let url as URL in walker {
                if url.path.contains("/__MACOSX/") { continue }
                if url.lastPathComponent.caseInsensitiveCompare("IconBundles") == .orderedSame {
                    return url
                }
            }
        }
        // Some older themes put the PNGs directly in the theme folder or in a
        // single subfolder without naming it IconBundles.
        if hasPNGs(root) { return root }
        if let walker = fm.enumerator(
            at: root, includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]) {
            for case let url as URL in walker {
                if url.path.contains("/__MACOSX/") { continue }
                if url.hasDirectoryPath, hasPNGs(url) { return url }
            }
        }
        return nil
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
        // Generic icon filename inside a bundle-ID folder.
        let parent = file.deletingLastPathComponent().lastPathComponent
        return IconLayout.validBundleID(parent) ? parent : nil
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
                    .disabled(working || iconTheme.busy || !app.isTerminusUser)
                } header: {
                    Text(L("Selected Theme"))
                } footer: {
                    Text(theme.hasUnsupportedLayoutOptions
                        ? L("Icons and HideLabels are applied. Custom corner-radius and icon-size options from IconOptions.plist are not supported by Samae's icon engine.")
                        : L("Icons are applied to installed apps only. The original app layout stays restorable from Icon Themes."))
                }
                .themedCard()
            }

            if iconTheme.offerRespring {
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
            }
        }
        .animation(.easeInOut(duration: 0.18), value: iconTheme.busy)
        .onAppear { savedThemes = SileoPackageStorage.themeFolders() }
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
            case .success(let imported): theme = imported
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
            case .success(let imported): theme = imported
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
        guard !iconTheme.busy, app.isTerminusUser else { return }
        Task {
            let key = IconThemeStore.hideLabelsDefaultsKey
            let previous = UserDefaults.standard.object(forKey: key) as? Bool
            if let hideLabels = theme.hideLabels {
                UserDefaults.standard.set(hideLabels, forKey: key)
            }
            await iconTheme.applyBatch(theme.icons, hideOriginal: true)
            if let previous {
                UserDefaults.standard.set(previous, forKey: key)
            } else {
                UserDefaults.standard.removeObject(forKey: key)
            }
            if let message = iconTheme.alertMessage {
                alertMessage = message
                iconTheme.alertMessage = nil
            }
        }
    }
}
