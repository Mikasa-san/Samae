// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusLiveTweaksTool.swift
//  Samae
//
//  Opt-in live mode. One persistent Duo SpringBoard session with the
//  main-run-loop pump updates StatBar, NSBar and NiceBar Lite until stopped.

import SwiftUI

struct SamaeTerminusLiveTweaksTool: View {
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var live = SamaeTerminusLiveMode.shared

    @AppStorage("samae.live.statBar") private var useStatBar = false
    @AppStorage("samae.live.statCelsius") private var statCelsius = true
    @AppStorage("samae.live.statNetwork") private var statNetwork = true
    @AppStorage("samae.live.statCPU") private var statCPU = false
    @AppStorage("samae.live.statLabels") private var statLabels = true
    @AppStorage("samae.live.statNetworkOnly") private var statNetworkOnly = false
    @AppStorage("samae.live.nsBar") private var useNSBar = false
    @AppStorage("samae.live.nsBarPosition") private var nsBarPosition = 2
    @AppStorage("samae.live.nsBarTransparent") private var nsBarTransparent = false
    @AppStorage("samae.live.niceBar") private var useNiceBar = false

    @State private var busy = false
    @State private var alertMessage: String?
    @State private var confirmStart = false

    private var selectedCount: Int {
        [useStatBar, useNSBar, useNiceBar].filter { $0 }.count
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "bolt.horizontal.circle.fill", tint: .green,
                             title: L("Live Tweaks"),
                             detail: L("Keep status-bar overlays updating while you use other apps"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            Section {
                LabeledContent(L("Mode"), value: live.isActive ? L("Running") : L("Off"))
                if !live.status.isEmpty {
                    Text(live.status)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                if live.isActive {
                    Button(role: .destructive) {
                        live.stop()
                    } label: {
                        Label(L("Stop Live Tweaks"), systemImage: "stop.fill")
                    }
                    .disabled(busy)
                } else {
                    Button {
                        confirmStart = true
                    } label: {
                        Label(L("Start Live Tweaks"), systemImage: "play.fill")
                    }
                    .disabled(busy || !app.isTerminusUser || !live.isSupported || selectedCount == 0)
                }
            } header: {
                Text(L("Session"))
            } footer: {
                Text(live.isSupported
                     ? L("Live Tweaks keeps a SpringBoard session open while it runs. After you stop it, you can start again or use another Terminus session without reopening Samae.")
                     : L("Live Tweaks requires the local Duo SpringBoard session and its main-run-loop pump. It is unavailable on this device or route."))
            }
            .themedCard()

            Section {
                Toggle(L("StatBar"), isOn: $useStatBar)
                if useStatBar {
                    Toggle(L("Celsius"), isOn: $statCelsius)
                    Toggle(L("Network speed"), isOn: $statNetwork)
                    Toggle(L("CPU usage"), isOn: $statCPU)
                    Toggle(L("Labels"), isOn: $statLabels)
                    Toggle(L("Network only"), isOn: $statNetworkOnly)
                }
                Toggle(L("NSBar"), isOn: $useNSBar)
                if useNSBar {
                    Picker(L("NSBar position"), selection: $nsBarPosition) {
                        Text(L("Top left")).tag(0)
                        Text(L("Bottom left")).tag(1)
                        Text(L("Top right")).tag(2)
                        Text(L("Bottom right")).tag(3)
                        Text(L("Center")).tag(4)
                    }
                    Toggle(L("Transparent NSBar background"), isOn: $nsBarTransparent)
                }
                Toggle(L("NiceBar Lite (default layout)"), isOn: $useNiceBar)
                if useNiceBar {
                    Text(L("Clock top left, battery percent top right, and free RAM bottom left."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Text(L("Downloaded JavaScript tweaks are managed in Sources and run through Samae Native Runtime."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("Live Tweaks"))
            } footer: {
                Text(L("Changes here take effect when you start Live Tweaks. Stop Live Tweaks before changing the selection."))
            }
            .themedCard()

            Section {
                Label(L("Samae must stay running in the background."), systemImage: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
                Text(L("Live Tweaks uses a silent audio keep-alive and will use more battery. Turn it off before force-closing Samae. Force-quitting or crashing while it is on can leave SpringBoard frozen until iOS restarts it. Stop Live Tweaks or respring to remove the overlays."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .themedCard()
        }
        .navigationTitle(L("Live Tweaks"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if busy { BusyOverlay(title: L("Starting Live Tweaks…"), log: []) }
        }
        .animation(.easeInOut(duration: 0.18), value: busy)
        .confirmationDialog(L("Start Live Tweaks?"), isPresented: $confirmStart, titleVisibility: .visible) {
            Button(L("Start")) {
                Task { await start() }
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Live Tweaks keeps a connection into SpringBoard open. Samae must keep running in the background and will use more battery. Turn it off before force-closing Samae."))
        }
        .alert(Brand.name, isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button(L("OK")) { alertMessage = nil }
        } message: {
            Text(alertMessage ?? "")
        }
        .onAppear {
            live.syncWithNative()
        }
    }

    private func start() async {
        guard !busy else { return }
        busy = true
        let access = await Task.detached(priority: .userInitiated) {
            SamaeTerminusAccess.ensureAccess()
        }.value
        guard access else {
            busy = false
            alertMessage = SamaeTerminusAccess.statusText.isEmpty
                ? L("Terminus is not active.")
                : SamaeTerminusAccess.statusText
            return
        }
        let outcome = await live.start(
            statBar: useStatBar, statCelsius: statCelsius,
            statNetwork: statNetwork, statCPU: statCPU,
            statLabels: statLabels, statNetworkOnly: statNetworkOnly,
            nsBar: useNSBar, nsBarPosition: nsBarPosition,
            nsBarTransparent: nsBarTransparent, niceBar: useNiceBar)
        busy = false
        if !outcome.0 { alertMessage = outcome.1 }
    }
}
