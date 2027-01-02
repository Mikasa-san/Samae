// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusExtrasTool.swift
//  Samae
//
//  Terminus-only Terminus tweaks: SBCustomizer, springboard extras, and the
//  StatBar/NSBar status bar overlays.

import SwiftUI

@MainActor
final class SamaeTerminusExtrasModel: ObservableObject {
    @Published var busy = false
    @Published var alertMessage: String?
    @Published var status = ""

    private func run(_ operation: @escaping () -> (Bool, String)) async -> Bool {
        guard !busy else { return false }
        busy = true
        let outcome = await Task.detached(priority: .userInitiated) {
            operation()
        }.value
        busy = false
        if outcome.0 {
            status = outcome.1
        } else {
            alertMessage = outcome.1
        }
        return outcome.0
    }

    private func ensureTerminus() -> String? {
        guard SamaeTerminusAccess.ensureAccess() else {
            return SamaeTerminusAccess.statusText.isEmpty
                ? "Terminus is not active." : SamaeTerminusAccess.statusText
        }
        return nil
    }

    func applySBCustomizer(dockIcons: Int, columns: Int, rows: Int,
                           hideLabels: Bool, arrangePages: Bool,
                           firstPageIcons: Int, otherPageIcons: Int,
                           autoDockApp: Bool, dockBundleID: String) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplySBCustomizer(
                dockIcons, columns, rows, hideLabels, arrangePages,
                firstPageIcons, otherPageIcons, autoDockApp,
                dockBundleID.isEmpty ? nil : dockBundleID, &error)
            return ok
                ? (true, L("Home Screen settings were applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept SBCustomizer.")
        }
    }

    func setAppSwitcherGrid(_ enabled: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyAppSwitcherGrid(enabled, &error)
            return ok
                ? (true, enabled ? L("App Switcher Grid enabled.") : L("App Switcher Grid disabled."))
                : (false, (error as String?) ?? "SpringBoard did not accept App Switcher Grid.")
        }
    }

    func setFloatingDock(_ enabled: Bool, recentsCount: Int, showRecents: Bool,
                         showLibrary: Bool, optionsTouched: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyFloatingDockWithOptions(
                enabled, recentsCount, showRecents, showLibrary,
                optionsTouched, &error)
            return ok
                ? (true, enabled ? L("iPad Dock enabled.") : L("iPad Dock disabled."))
                : (false, (error as String?) ?? "SpringBoard did not accept iPad Dock.")
        }
    }

    func applyDockRecents(recentsCount: Int, showRecents: Bool,
                          showLibrary: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyDockRecents(
                recentsCount, showRecents, showLibrary, &error)
            return ok
                ? (true, L("iPad Dock options applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept the iPad Dock options.")
        }
    }

    func setDockDistance(_ points: Int) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusSetIPadDockDistance(Int(points), &error)
            return ok
                ? (true, L("iPad Dock distance applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept the iPad Dock distance.")
        }
    }

    func setLockedPreviews(_ enabled: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyLockedPreviews(enabled, &error)
            return ok
                ? (true, enabled ? L("Locked App Previews enabled.") : L("Locked App Previews disabled."))
                : (false, (error as String?) ?? "SpringBoard did not accept Locked App Previews.")
        }
    }

    func setHideHomeBar(_ enabled: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyHideHomeBar(enabled, &error)
            return ok
                ? (true, enabled ? L("Home bar hidden until the next respring.") : L("The home bar is back."))
                : (false, (error as String?) ?? "The Home Bar tweak failed.")
        }
    }

    func applyStatBar(celsius: Bool, showNetwork: Bool, showCPU: Bool,
                      showLabels: Bool, networkOnly: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyStatBar(celsius, showNetwork, showCPU,
                                               showLabels, networkOnly, &error)
            return ok
                ? (true, L("StatBar applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept StatBar.")
        }
    }

    func stopStatBar() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusStopStatBar(&error)
            return ok
                ? (true, L("StatBar stopped."))
                : (false, (error as String?) ?? "SpringBoard did not stop StatBar.")
        }
    }

    func applyNSBar(position: Int, transparent: Bool) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyNSBar(position, transparent, &error)
            return ok
                ? (true, L("NSBar applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept NSBar.")
        }
    }

    func stopNSBar() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusStopNSBar(&error)
            return ok
                ? (true, L("NSBar stopped."))
                : (false, (error as String?) ?? "SpringBoard did not stop NSBar.")
        }
    }

    func applyNiceBarLiteDefault() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyNiceBarLiteDefault(&error)
            return ok
                ? (true, L("NiceBar Lite applied with the default layout."))
                : (false, (error as String?) ?? "SpringBoard did not accept NiceBar Lite.")
        }
    }

    func stopNiceBarLite() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusStopNiceBarLite(&error)
            return ok
                ? (true, L("NiceBar Lite stopped."))
                : (false, (error as String?) ?? "SpringBoard did not stop NiceBar Lite.")
        }
    }

    func enableJIT(_ bundleID: String) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusEnableJIT(bundleID, &error)
            return ok
                ? (true, L("JIT enabled for the app."))
                : (false, (error as String?) ?? "JIT could not be enabled.")
        }
    }
}

struct SamaeTerminusExtrasTool: View {
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = SamaeTerminusExtrasModel()

    @State private var dockIcons = 4
    @State private var columns = 4
    @State private var rows = 6
    @State private var hideLabels = false
    @State private var arrangePages = false
    @State private var firstPageIcons = 4
    @State private var otherPageIcons = 4
    @State private var autoDockApp = false
    @State private var dockBundleID = ""

    @State private var appSwitcherGrid = false
    @State private var floatingDock = false
    @AppStorage("Samae.extras.dockRecents") private var dockRecents = 3
    @AppStorage("Samae.extras.dockShowRecents") private var dockShowRecents = true
    @AppStorage("Samae.extras.dockShowLibrary") private var dockShowLibrary = true
    @AppStorage("Samae.extras.dockOptionsTouched") private var dockOptionsTouched = false
    @AppStorage("Samae.extras.dockDistance") private var dockDistance = 16
    @State private var lockedPreviews = false
    @State private var hideHomeBar = false

    @State private var statCelsius = true
    @State private var statNetwork = true
    @State private var statCPU = false
    @State private var statLabels = true
    @State private var statNetworkOnly = false

    @State private var nsBarPosition = 2
    @AppStorage("Samae.extras.nsBarTransparent") private var nsBarTransparent = false
    @State private var jitBundleID = ""

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "square.stack.3d.up.fill", tint: .indigo,
                             title: L("Terminus Extras"),
                             detail: L("SBCustomizer, springboard extras and status bar overlays"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            if !model.status.isEmpty {
                Section {
                    ToolRow(icon: "info.circle", tint: .indigo, title: L("Status"), detail: model.status)
                }
                .themedCard()
            }

            Section {
                Stepper(value: $dockIcons, in: 4...7) {
                    LabeledContent(L("Dock icons"), value: "\(dockIcons)")
                }
                Stepper(value: $columns, in: 1...10) {
                    LabeledContent(L("Home Screen columns"), value: "\(columns)")
                }
                Stepper(value: $rows, in: 1...10) {
                    LabeledContent(L("Home Screen rows"), value: "\(rows)")
                }
                Toggle(L("Hide Home Screen labels"), isOn: $hideLabels)
                SamaeTerminusHomeGridPreview(columns: columns, rows: rows, dockIcons: dockIcons, hideLabels: hideLabels)
                    .listRowSeparator(.hidden)
                Toggle(L("Arrange pages"), isOn: $arrangePages)
                if arrangePages {
                    Stepper(value: $firstPageIcons, in: 1...10) {
                        LabeledContent(L("First page icons"), value: "\(firstPageIcons)")
                    }
                    Stepper(value: $otherPageIcons, in: 1...10) {
                        LabeledContent(L("Other pages icons"), value: "\(otherPageIcons)")
                    }
                }
                Toggle(L("Move an app to the Dock"), isOn: $autoDockApp)
                if autoDockApp {
                    TextField(L("App bundle ID"), text: $dockBundleID)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                Button {
                    Task {
                        _ = await model.applySBCustomizer(
                            dockIcons: dockIcons, columns: columns, rows: rows,
                            hideLabels: hideLabels, arrangePages: arrangePages,
                            firstPageIcons: firstPageIcons, otherPageIcons: otherPageIcons,
                            autoDockApp: autoDockApp, dockBundleID: dockBundleID)
                    }
                } label: {
                    Label(L("Apply Home Screen Settings"), systemImage: "square.grid.3x3")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("SBCustomizer"))
            } footer: {
                Text(L("Changes SpringBoard's Home Screen for this session; a respring may reset it. If Circle Icons is on, apply it again after changing the grid."))
            }
            .themedCard()

            Section {
                Toggle(L("App Switcher Grid"), isOn: Binding(
                    get: { appSwitcherGrid },
                    set: { newValue in
                        appSwitcherGrid = newValue
                        Task {
                            if !(await model.setAppSwitcherGrid(newValue)) {
                                appSwitcherGrid = !newValue
                            }
                        }
                    }))
                Toggle(L("iPad Dock"), isOn: Binding(
                    get: { floatingDock },
                    set: { newValue in
                        floatingDock = newValue
                        Task {
                            if !(await model.setFloatingDock(
                                newValue, recentsCount: dockRecents,
                                showRecents: dockShowRecents,
                                showLibrary: dockShowLibrary,
                                optionsTouched: dockOptionsTouched)) {
                                floatingDock = !newValue
                            }
                        }
                    }))
                Stepper(value: $dockRecents, in: 1...8) {
                    LabeledContent(L("Recent apps in the Dock"), value: "\(dockRecents)")
                }
                Toggle(L("Show recent apps"), isOn: $dockShowRecents)
                Toggle(L("Show the App Library button"), isOn: $dockShowLibrary)
                if floatingDock {
                    Stepper(value: Binding(
                        get: { dockDistance },
                        set: { newValue in
                            dockDistance = newValue
                            Task { _ = await model.setDockDistance(newValue) }
                        }), in: 8...30) {
                        LabeledContent(L("Dock distance from bottom"), value: "\(dockDistance) pt")
                    }
                    Button {
                        dockOptionsTouched = true
                        Task {
                            _ = await model.applyDockRecents(
                                recentsCount: dockRecents,
                                showRecents: dockShowRecents,
                                showLibrary: dockShowLibrary)
                        }
                    } label: {
                        Label(L("Apply iPad Dock Options"), systemImage: "slider.horizontal.3")
                    }
                    .disabled(model.busy || !app.isTerminusUser)
                }
                Toggle(L("Locked App Previews"), isOn: Binding(
                    get: { lockedPreviews },
                    set: { newValue in
                        lockedPreviews = newValue
                        Task {
                            if !(await model.setLockedPreviews(newValue)) {
                                lockedPreviews = !newValue
                            }
                        }
                    }))
                Toggle(L("Hide Home Bar"), isOn: Binding(
                    get: { hideHomeBar },
                    set: { newValue in
                        hideHomeBar = newValue
                        Task {
                            if !(await model.setHideHomeBar(newValue)) {
                                hideHomeBar = !newValue
                            }
                        }
                    }))
            } header: {
                Text(L("SpringBoard Extras"))
            } footer: {
                Text(L("App Switcher Grid and iPad Dock are runtime changes. Locked App Previews lets notification previews follow the normal preview settings. Hide Home Bar works immediately and lasts until the next respring. The iPad Dock distance is experimental and not yet confirmed on a device."))
            }
            .themedCard()
            .disabled(model.busy || !app.isTerminusUser)

            Section {
                Toggle(L("Celsius"), isOn: $statCelsius)
                Toggle(L("Network traffic"), isOn: $statNetwork)
                Toggle(L("CPU usage"), isOn: $statCPU)
                Toggle(L("Labels"), isOn: $statLabels)
                Toggle(L("Network only"), isOn: $statNetworkOnly)
                HStack {
                    Button {
                        Task {
                            _ = await model.applyStatBar(
                                celsius: statCelsius, showNetwork: statNetwork,
                                showCPU: statCPU, showLabels: statLabels,
                                networkOnly: statNetworkOnly)
                        }
                    } label: {
                        Label(L("Apply StatBar"), systemImage: "thermometer.medium")
                    }
                    Spacer()
                    Button(role: .destructive) {
                        Task { _ = await model.stopStatBar() }
                    } label: {
                        Label(L("Stop"), systemImage: "stop.circle")
                    }
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("StatBar"))
            } footer: {
                Text(L("Shows battery temperature, free RAM, network and CPU in the status bar."))
            }
            .themedCard()

            Section {
                Picker(L("Position"), selection: $nsBarPosition) {
                    Text(L("Top Left")).tag(0)
                    Text(L("Bottom Left")).tag(1)
                    Text(L("Top Right")).tag(2)
                    Text(L("Bottom Right")).tag(3)
                    Text(L("Center")).tag(4)
                }
                Toggle(L("Transparent background"), isOn: $nsBarTransparent)
                HStack {
                    Button {
                        Task {
                            _ = await model.applyNSBar(
                                position: nsBarPosition,
                                transparent: nsBarTransparent)
                        }
                    } label: {
                        Label(L("Apply NSBar"), systemImage: "network")
                    }
                    Spacer()
                    Button(role: .destructive) {
                        Task { _ = await model.stopNSBar() }
                    } label: {
                        Label(L("Stop"), systemImage: "stop.circle")
                    }
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("NSBar"))
            } footer: {
                Text(L("Shows real-time network speed in a status bar text slot."))
            }
            .themedCard()

            Section {
                HStack {
                    Button {
                        Task { _ = await model.applyNiceBarLiteDefault() }
                    } label: {
                        Label(L("Apply Default NiceBar Lite"), systemImage: "textformat.size")
                    }
                    Spacer()
                    Button(role: .destructive) {
                        Task { _ = await model.stopNiceBarLite() }
                    } label: {
                        Label(L("Stop"), systemImage: "stop.circle")
                    }
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("NiceBar Lite"))
            } footer: {
                Text(L("Uses Samae's default layout: clock at top left, battery percent at top right, and free RAM at bottom left."))
            }
            .themedCard()

            Section {
                TextField(L("App bundle ID"), text: $jitBundleID)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                Button {
                    Task { _ = await model.enableJIT(jitBundleID.trimmingCharacters(in: .whitespacesAndNewlines)) }
                } label: {
                    Label(L("Enable JIT for App"), systemImage: "hammer")
                }
                .disabled(model.busy || !app.isTerminusUser || jitBundleID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            } header: {
                Text(L("JIT Enabler"))
            } footer: {
                Text(L("The app must be signed with get-task-allow (a development profile). Samae briefly attaches SpringBoard to it as a debugger, which enables JIT until the app quits."))
            }
            .themedCard()

        }
        .navigationTitle(L("Terminus Extras"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if model.busy { BusyOverlay(title: L("Talking to SpringBoard…"), log: []) }
        }
        .animation(.easeInOut(duration: 0.18), value: model.busy)
        .alert(Brand.name, isPresented: Binding(
            get: { model.alertMessage != nil },
            set: { if !$0 { model.alertMessage = nil } }
        )) {
            Button(L("OK")) { model.alertMessage = nil }
        } message: {
            Text(model.alertMessage ?? "")
        }
        .onChange(of: dockRecents) { _ in dockOptionsTouched = true }
        .onChange(of: dockShowRecents) { _ in dockOptionsTouched = true }
        .onChange(of: dockShowLibrary) { _ in dockOptionsTouched = true }
    }
}

private struct SamaeTerminusHomeGridPreview: View {
    let columns: Int
    let rows: Int
    let dockIcons: Int
    let hideLabels: Bool
    @Environment(\.samaeInterfaceSize) private var interfaceSize

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L("Preview")).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 0), spacing: 4), count: columns), spacing: 5) {
                ForEach(0..<(rows * columns), id: \.self) { index in
                    VStack(spacing: 3) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(index.isMultiple(of: 2) ? Color.indigo.opacity(0.42) : Color.cyan.opacity(0.42))
                            .aspectRatio(1, contentMode: .fit)
                            .frame(maxWidth: 24)
                        if !hideLabels {
                            Capsule().fill(Color.secondary.opacity(0.45)).frame(width: 8, height: 2)
                        }
                    }
                }
            }
            HStack(spacing: 5) {
                ForEach(0..<dockIcons, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 5)
                        .fill(index.isMultiple(of: 2) ? Color.indigo.opacity(0.55) : Color.cyan.opacity(0.55))
                        .frame(maxWidth: 24, minHeight: 18, maxHeight: 18)
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))
        }
        .frame(maxWidth: interfaceSize.points(238))
        .padding(12)
        .frame(maxWidth: .infinity)
        .samaePanel()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(L("Layout Preview"))
    }
}
