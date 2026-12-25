// SPDX-License-Identifier: GPL-3.0-only
//
//  SystemAppsTool.swift
//  Open built-in system apps that are hidden from the Home Screen
//  (SBAppTags = hidden) and optionally drop a launcher WebClip for them.
//
//  NOTE on "real" Home-Screen icons: the `hidden` flag lives in each app's
//  Info.plist inside its bundle on the SEALED system volume (read-only even to
//  root without a jailbreak), and SpringBoard has no global "show hidden apps"
//  preference. So a native icon isn't possible on a stock device — the WebClip
//  launcher below is the practical path, and it opens the real app directly
//  (bound by ApplicationBundleIdentifier, not a URL).
//

import SwiftUI
import UIKit

/// One launchable system app.
struct SystemApp: Identifiable, Hashable {
    let id: String        // bundle identifier
    let name: String
    let symbol: String
    let tintHex: UInt32
    var bundleID: String { id }
}

struct SystemAppGroup: Identifiable {
    let id = UUID()
    let title: String
    let apps: [SystemApp]
}

enum SystemAppCatalog {
    static let groups: [SystemAppGroup] = [
        SystemAppGroup(title: "Diagnostics & Engineering", apps: [
            SystemApp(id: "com.apple.Diagnostics", name: "Diagnostics", symbol: "stethoscope", tintHex: 0xFF3B30),
            SystemApp(id: "com.apple.DiagnosticsReporter", name: "Diagnostics Reporter", symbol: "doc.text.magnifyingglass", tintHex: 0xFF9500),
            SystemApp(id: "com.apple.FTMInternal", name: "Field Test", symbol: "antenna.radiowaves.left.and.right", tintHex: 0x0A84FF),
            SystemApp(id: "com.apple.EnhancedLogging", name: "Enhanced Logging", symbol: "text.alignleft", tintHex: 0x8E8E93),
            SystemApp(id: "com.apple.appleseed.FeedbackAssistant", name: "Feedback Assistant", symbol: "exclamationmark.bubble.fill", tintHex: 0x5856D6),
            SystemApp(id: "com.apple.Batteries", name: "Batteries", symbol: "battery.100", tintHex: 0x34C759),
            SystemApp(id: "com.apple.printcenter", name: "Print Center", symbol: "printer.fill", tintHex: 0x8E8E93),
        ]),
        SystemAppGroup(title: "CarPlay", apps: [
            SystemApp(id: "com.apple.CarPlayApp", name: "CarPlay", symbol: "car.fill", tintHex: 0x0A84FF),
            SystemApp(id: "com.apple.CarPlaySettings", name: "CarPlay Settings", symbol: "gearshape.fill", tintHex: 0x8E8E93),
            SystemApp(id: "com.apple.CarClimate", name: "Climate", symbol: "fanblades.fill", tintHex: 0x32ADE6),
            SystemApp(id: "com.apple.CarCharge", name: "Charge", symbol: "bolt.fill", tintHex: 0x34C759),
            SystemApp(id: "com.apple.CarClosures", name: "Closures", symbol: "lock.fill", tintHex: 0x8E8E93),
            SystemApp(id: "com.apple.CarTirePressure", name: "Tire Pressure", symbol: "gauge", tintHex: 0xFF9500),
            SystemApp(id: "com.apple.CarTrip", name: "Trip", symbol: "map.fill", tintHex: 0x30D158),
            SystemApp(id: "com.apple.CarRadio", name: "Media", symbol: "radio.fill", tintHex: 0xFF2D55),
            SystemApp(id: "com.apple.CarCamera", name: "Camera", symbol: "camera.fill", tintHex: 0x5E5CE6),
            SystemApp(id: "com.apple.AutoSettings", name: "Vehicle", symbol: "car.2.fill", tintHex: 0x64D2FF),
        ]),
        SystemAppGroup(title: "Setup & Utilities", apps: [
            SystemApp(id: "com.apple.purplebuddy", name: "Setup", symbol: "sparkles", tintHex: 0x0A84FF),
            SystemApp(id: "com.apple.tips", name: "Tips", symbol: "lightbulb.fill", tintHex: 0xFFB300),
            SystemApp(id: "com.apple.Magnifier", name: "Magnifier", symbol: "plus.magnifyingglass", tintHex: 0x8E8E93),
            SystemApp(id: "com.apple.BarcodeScanner", name: "Code Scanner", symbol: "qrcode.viewfinder", tintHex: 0x1C1C1E),
            SystemApp(id: "com.apple.SafetyMonitorApp", name: "Check In", symbol: "checkmark.shield.fill", tintHex: 0x34C759),
            SystemApp(id: "com.apple.NewDeviceOutreachApp", name: "Coverage Details", symbol: "checkmark.seal.fill", tintHex: 0xFF9500),
            SystemApp(id: "com.apple.Migration", name: "Transfer to Android", symbol: "arrow.left.arrow.right", tintHex: 0x30D158),
            SystemApp(id: "com.apple.SupportFlow", name: "Step-by-Step Help", symbol: "questionmark.circle.fill", tintHex: 0x0A84FF),
        ]),
        SystemAppGroup(title: "System", apps: [
            SystemApp(id: "com.apple.PosterBoard", name: "PosterBoard", symbol: "photo.on.rectangle.angled", tintHex: 0x5E5CE6),
            SystemApp(id: "com.apple.Spotlight", name: "Spotlight", symbol: "magnifyingglass", tintHex: 0x8E8E93),
            SystemApp(id: "com.apple.ScreenTimeWidgetApplication", name: "Screen Time", symbol: "hourglass", tintHex: 0x5856D6),
            SystemApp(id: "com.apple.family", name: "Family", symbol: "person.2.fill", tintHex: 0x34C759),
            SystemApp(id: "com.apple.FinanceStub", name: "Wallet", symbol: "wallet.pass.fill", tintHex: 0x1C1C1E),
            SystemApp(id: "com.apple.icq", name: "iCloud+", symbol: "icloud.fill", tintHex: 0x32ADE6),
        ]),
        SystemAppGroup(title: "Media & Intelligence", apps: [
            SystemApp(id: "com.apple.AdaptiveMusicApp", name: "Ambient Music", symbol: "music.note", tintHex: 0xFF2D55),
            SystemApp(id: "com.apple.musicrecognition", name: "Music Recognition", symbol: "waveform", tintHex: 0x0066FF),
            SystemApp(id: "com.apple.ShazamEventsApp", name: "Shazam Events", symbol: "music.mic", tintHex: 0x0066FF),
            SystemApp(id: "com.apple.VisualIntelligenceCamera", name: "Visual Intelligence", symbol: "camera.viewfinder", tintHex: 0x5E5CE6),
            SystemApp(id: "com.apple.Jellyfish", name: "Memoji", symbol: "face.smiling.fill", tintHex: 0xFFB300),
        ]),
        SystemAppGroup(title: "Accessibility", apps: [
            SystemApp(id: "com.apple.accessibility.AccessibilityReader", name: "Accessibility Reader", symbol: "text.book.closed.fill", tintHex: 0x0A84FF),
            SystemApp(id: "com.apple.HearingApp", name: "Hearing", symbol: "ear.fill", tintHex: 0xFF375F),
            SystemApp(id: "com.apple.commandandcontrol", name: "Voice Control", symbol: "mic.fill", tintHex: 0x5856D6),
        ]),
        SystemAppGroup(title: "Developer & Internal", apps: [
            SystemApp(id: "com.apple.DemoApp", name: "Demo", symbol: "megaphone.fill", tintHex: 0xFF9F0A),
            SystemApp(id: "com.apple.PreviewShell", name: "Xcode Previews", symbol: "hammer.fill", tintHex: 0x0A84FF),
            SystemApp(id: "com.apple.sidecar", name: "Sidecar", symbol: "ipad", tintHex: 0x64D2FF),
            SystemApp(id: "com.apple.NanoUniverse.AegirProxyApp", name: "Astronomy Wallpaper", symbol: "moon.stars.fill", tintHex: 0x5E5CE6),
        ]),
    ]
}

@MainActor
final class SystemAppsModel: ObservableObject {
    @Published var busy = false
    @Published var alert: String?
    @Published var offerRespring = false
    @Published var customBundle = ""
    @Published var customName = ""

    /// Launch any app by bundle id via LSApplicationWorkspace. Works regardless
    /// of the SBAppTags `hidden` flag — hiding only affects the Home Screen list.
    func open(_ bundleID: String) {
        let id = bundleID.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !id.isEmpty else { return }
        let cls = objc_getClass("LSApplicationWorkspace") as? NSObject
        let ws = cls?.perform(Selector(("defaultWorkspace")))?.takeUnretainedValue()
        _ = ws?.perform(Selector(("openApplicationWithBundleID:")), with: id)
    }

    /// Create a Home Screen launcher WebClip bound to the app's bundle id.
    func addToHomeScreen(bundleID: String, name: String, symbol: String, tintHex: UInt32) async {
        guard !busy else { return }
        let id = bundleID.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !id.isEmpty, id.contains(".") else {
            alert = L("Enter a valid Bundle ID (for example com.apple.PosterBoard).")
            return
        }
        let title = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalTitle = title.isEmpty ? id : title
        busy = true
        let png = SystemAppsModel.iconPNG(forBundle: id, fallbackSymbol: symbol, tintHex: tintHex)
        let result: Result<Void, Error> = await Task.detached(priority: .userInitiated) {
            do {
                _ = try IconThemeStore.shared.apply(bundleID: id, title: finalTitle, iconPNG: png,
                                                    hideOriginal: false,
                                                    log: { SamaeLog.shared.append("[sysapp] " + $0) })
                return .success(())
            } catch {
                return .failure(error)
            }
        }.value
        busy = false
        switch result {
        case .success:
            offerRespring = true
            alert = L("Added to the Home Screen. Refresh SpringBoard to see the icon.")
        case .failure(let e):
            alert = L("Couldn't add to the Home Screen: ") + e.localizedDescription
        }
    }

    /// WebClip icon: the app's real Home-Screen icon when available, else a
    /// generated SF Symbol tile. The real icon makes the launcher look exactly
    /// like the app it opens.
    static func iconPNG(forBundle bundleID: String, fallbackSymbol: String, tintHex: UInt32) -> Data {
        if let real = SamaeSystemAppIcon(bundleID) {
            let size = CGSize(width: 180, height: 180)
            let img = UIGraphicsImageRenderer(size: size).image { _ in
                real.draw(in: CGRect(origin: .zero, size: size))
            }
            if let data = img.pngData() { return data }
        }
        return iconPNG(symbol: fallbackSymbol.isEmpty ? "app" : fallbackSymbol, tintHex: tintHex)
    }

    /// Render a simple rounded-rect SF Symbol icon as PNG for the WebClip.
    static func iconPNG(symbol: String, tintHex: UInt32, size: CGFloat = 180) -> Data {
        let tint = UIColor(red: CGFloat((tintHex >> 16) & 0xFF) / 255,
                           green: CGFloat((tintHex >> 8) & 0xFF) / 255,
                           blue: CGFloat(tintHex & 0xFF) / 255, alpha: 1)
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
        let image = renderer.image { _ in
            let rect = CGRect(x: 0, y: 0, width: size, height: size)
            tint.setFill()
            UIBezierPath(roundedRect: rect, cornerRadius: size * 0.225).fill()
            let cfg = UIImage.SymbolConfiguration(pointSize: size * 0.46, weight: .semibold)
            if let sym = UIImage(systemName: symbol, withConfiguration: cfg)?
                .withTintColor(.white, renderingMode: .alwaysOriginal) {
                let s = sym.size
                sym.draw(in: CGRect(x: (size - s.width) / 2, y: (size - s.height) / 2,
                                    width: s.width, height: s.height))
            }
        }
        return image.pngData() ?? Data()
    }
}

struct SystemAppsTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var app: AppModel
    @StateObject private var model = SystemAppsModel()
    @State private var query = ""

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    private var filteredGroups: [SystemAppGroup] {
        guard !term.isEmpty else { return SystemAppCatalog.groups }
        return SystemAppCatalog.groups.compactMap { g in
            let hits = g.apps.filter {
                $0.name.localizedCaseInsensitiveContains(term) || $0.bundleID.localizedCaseInsensitiveContains(term)
            }
            return hits.isEmpty ? nil : SystemAppGroup(title: g.title, apps: hits)
        }
    }

    var body: some View {
        List {
            if term.isEmpty {
                Section {
                    Text(L("Built-in apps that are hidden from the Home Screen (SBAppTags = hidden). Open launches an app directly — hiding only affects the icon list, not launching. Add to Home Screen creates a WebClip launcher that opens the real app; a native icon isn't possible on a stock device because the hidden flag lives in the sealed system bundle. Refresh SpringBoard after adding."))
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .themedCard()
            }

            let groups = filteredGroups
            if groups.isEmpty && !term.isEmpty {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            }
            ForEach(groups) { group in
                Section(L(group.title)) {
                    ForEach(group.apps) { item in
                        row(name: item.name, bundleID: item.bundleID, symbol: item.symbol, tintHex: item.tintHex)
                    }
                }
                .themedCard()
            }

            Section {
                TextField(L("Bundle ID (e.g. com.apple.PosterBoard)"), text: $model.customBundle)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                TextField(L("App name (optional)"), text: $model.customName)
                    .autocorrectionDisabled()
                HStack {
                    Button {
                        model.open(model.customBundle)
                    } label: {
                        Label(L("Open"), systemImage: "arrow.up.forward.app")
                    }
                    .buttonStyle(SamaeActionStyle())
                    .buttonBorderShape(.capsule)
                    .disabled(model.customBundle.trimmingCharacters(in: .whitespaces).isEmpty)
                    Spacer()
                    Button {
                        Task { await model.addToHomeScreen(bundleID: model.customBundle, name: model.customName,
                                                            symbol: "app.dashed", tintHex: 0x0A84FF) }
                    } label: {
                        Label(L("Add to Home Screen"), systemImage: "plus.app")
                    }
                    .buttonStyle(SamaeActionStyle(prominent: true))
                    .buttonBorderShape(.capsule)
                    .disabled(model.busy || model.customBundle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            } header: {
                Text(L("Add any app by Bundle ID"))
            } footer: {
                Text(L("Works for any installed or built-in app. Open launches it; Add to Home Screen drops a launcher icon."))
                    .font(.footnote)
            }
            .themedCard()
        }
        .navigationTitle(L("System Apps"))
        .themedScreenBackground(themeID)
        .samaeSearch(text: $query, prompt: "Search system apps")
        .overlay { if model.busy { BusyOverlay(title: L("Adding…"), log: []) } }
        .alert(Brand.name, isPresented: Binding(
            get: { model.alert != nil },
            set: { if !$0 { model.alert = nil; model.offerRespring = false } }
        )) {
            if model.offerRespring {
                Button(L("Refresh SpringBoard")) { model.alert = nil; model.offerRespring = false; app.respring() }
                Button(L("Later"), role: .cancel) { model.alert = nil; model.offerRespring = false }
            } else {
                Button(L("OK")) { model.alert = nil }
            }
        } message: {
            Text(model.alert ?? "")
        }
    }

    @ViewBuilder
    private func row(name: String, bundleID: String, symbol: String, tintHex: UInt32) -> some View {
        SamaeAppRow(name: name, detail: bundleID) {
            SystemAppIconView(bundleID: bundleID, symbol: symbol, tintHex: tintHex, size: 46)
        } accessory: {
            HStack(spacing: 8) {
                Button {
                    model.open(bundleID)
                } label: {
                    Image(systemName: "arrow.up.forward.app").font(.title3)
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(L("Open"))
                Button {
                    Task { await model.addToHomeScreen(bundleID: bundleID, name: name, symbol: symbol, tintHex: tintHex) }
                } label: {
                    Image(systemName: "plus.app").font(.title3)
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(L("Add to Home Screen"))
                .disabled(model.busy)
            }
        }
    }
}

/// Shows an app's real Home-Screen icon when iOS can provide it, otherwise a
/// tinted SF Symbol tile.
private struct SystemAppIconView: View {
    let bundleID: String
    let symbol: String
    let tintHex: UInt32
    var size: CGFloat = 46
    @State private var real: UIImage?

    var body: some View {
        Group {
            if let real {
                Image(uiImage: real)
                    .resizable()
                    .scaledToFill()
                    .frame(width: size, height: size)
                    .clipShape(RoundedRectangle(cornerRadius: size * 0.225, style: .continuous))
            } else {
                Image(systemName: symbol)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: size, height: size)
                    .background(Color(red: Double((tintHex >> 16) & 0xFF) / 255,
                                      green: Double((tintHex >> 8) & 0xFF) / 255,
                                      blue: Double(tintHex & 0xFF) / 255))
                    .clipShape(RoundedRectangle(cornerRadius: size * 0.225, style: .continuous))
            }
        }
        .task(id: bundleID) { real = SamaeSystemAppIcon(bundleID) }
    }
}
