// SPDX-License-Identifier: GPL-3.0-only
//
//  StatusBarTool.swift
//

import SwiftUI

struct StatusBarTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var model: StatusBarModel
    @EnvironmentObject private var app: AppModel
    @EnvironmentObject private var preferences: SpringBoardModel
    @State private var showAdvanced = false

    private var preferenceKeys: Set<String> { Set(StatusBarPreferenceCatalog.tweaks.map(\.key)) }
    private var preferenceDomains: Set<PlistDomain> { Set(StatusBarPreferenceCatalog.tweaks.map(\.domain)) }
    private var isBusy: Bool { model.busy || preferences.busy }
    private var alertMessage: String? { model.alertMessage ?? preferences.alertMessage }

    var body: some View {
        List {
            Section {
                StatusBarPreview(config: model.config)
            } header: {
                Text(L("Preview"))
            }
            .samaeBannerRow()

            StatusPresets()
            Section {
                Toggle(L("Carrier name"), isOn: $model.config.carrierOn)
                if model.config.carrierOn {
                    TextField(L("Carrier text"), text: $model.config.carrier)
                        .textInputAutocapitalization(.never)
                }
                Toggle(L("Second SIM name"), isOn: $model.config.secondaryCarrierOn)
                if model.config.secondaryCarrierOn {
                    TextField(L("Carrier text"), text: $model.config.secondaryCarrier)
                        .textInputAutocapitalization(.never)
                }
                if model.usesArchive {
                    Picker(L("Network type"), selection: $model.config.cellularType) {
                        Text("5G").tag(10)
                        Text("5GA").tag(15)
                        Text("5G+").tag(11)
                        Text("5G UW").tag(12)
                        Text("5G UC").tag(13)
                        Text("5GE").tag(7)
                        Text("4G").tag(5)
                        Text("LTE").tag(6)
                        Text("LTE-A").tag(8)
                        Text("LTE+").tag(9)
                        Text("3G").tag(4)
                        Text("EDGE").tag(3)
                        Text("GPRS").tag(2)
                        Text("1x").tag(1)
                        Text(L("Satellite")).tag(14)
                    }
                }
            } header: {
                Text(L("Carrier"))
            } footer: {
                Text(L("Override the cellular name shown in the status bar. The second SIM only appears on a dual-SIM device."))
            }
            .themedCard()

            Section(L("Clock & Battery")) {
                Toggle(L("Clock text"), isOn: $model.config.timeOn)
                if model.config.timeOn {
                    TextField(L("Clock text"), text: $model.config.time)
                }
                Toggle(L("Battery percentage"), isOn: $model.config.batteryOn)
                if model.config.batteryOn {
                    Stepper(value: $model.config.battery, in: 0...100) {
                        LabeledContent(L("Shown value"), value: "\(model.config.battery)%")
                    }
                }
            }
            .themedCard()

            Section(L("Signal Strength")) {
                Toggle(L("Cellular bars"), isOn: $model.config.gsmOn)
                if model.config.gsmOn {
                    Stepper(value: $model.config.gsmBars, in: 0...4) {
                        LabeledContent(L("Bars"), value: "\(model.config.gsmBars)")
                    }
                }
                Toggle(L("Second SIM bars"), isOn: $model.config.secondaryGsmOn)
                if model.config.secondaryGsmOn {
                    Stepper(value: $model.config.secondaryGsmBars, in: 0...4) {
                        LabeledContent(L("Bars"), value: "\(model.config.secondaryGsmBars)")
                    }
                }
                Toggle(L("Wi-Fi bars"), isOn: $model.config.wifiOn)
                if model.config.wifiOn {
                    Stepper(value: $model.config.wifiBars, in: 0...3) {
                        LabeledContent(L("Bars"), value: "\(model.config.wifiBars)")
                    }
                }
            }
            .themedCard()

            if model.usesArchive {
                Section(L("Hide Icons")) {
                    Toggle(L("Hide Airplane Mode"), isOn: $model.config.hideAirplane)
                    Toggle(L("Hide VPN"), isOn: $model.config.hideVPN)
                    Toggle(L("Hide Location"), isOn: $model.config.hideLocation)
                    Toggle(L("Hide Rotation Lock"), isOn: $model.config.hideRotationLock)
                    Toggle(L("Hide Alarm"), isOn: $model.config.hideAlarm)
                    Toggle(L("Hide Silent Bell"), isOn: $model.config.hideRingerSilence)
                    Toggle(L("Hide Focus"), isOn: $model.config.hideQuietMode)
                    Toggle(L("Hide Bluetooth"), isOn: $model.config.hideBluetooth)
                    Toggle(L("Hide Wi-Fi"), isOn: $model.config.hideWiFi)
                    Toggle(L("Hide Cellular"), isOn: $model.config.hideCellular)
                    Toggle(L("Hide Battery"), isOn: $model.config.hideBattery)
                    Toggle(L("Hide Clock"), isOn: $model.config.hideClock)
                    Toggle(L("Hide Personal Hotspot"), isOn: $model.config.hideTethering)
                }
                .themedCard()
            }

            Section(L("Appearance")) {
                preferenceRows(StatusBarPreferenceCatalog.appearance)
            }
            .themedCard()

            Section(L("UIKit Apps")) {
                preferenceRows(StatusBarPreferenceCatalog.appAppearance)
            }
            .themedCard()

            Section(L("Behavior")) {
                preferenceRows(StatusBarPreferenceCatalog.behavior)
            }
            .themedCard()

            Section {
                DisclosureGroup(L("Advanced"), isExpanded: $showAdvanced) {
                    preferenceRows(StatusBarPreferenceCatalog.advanced)
                }
                Button {
                    Task { await preferences.apply(domains: preferenceDomains, keys: preferenceKeys) }
                } label: {
                    Label(L("Apply Preferences"), systemImage: "checkmark.circle")
                }
                .disabled(!preferences.loaded || !preferences.isDirty(for: preferenceDomains, keys: preferenceKeys))
            }
            .themedCard()

            Section {
                if preferences.hasBackup(for: preferenceDomains, keys: preferenceKeys) {
                    Button(role: .destructive) {
                        Task { await preferences.restoreOriginal(domains: preferenceDomains, keys: preferenceKeys) }
                    } label: {
                        Label(L("Restore original preferences"), systemImage: "arrow.uturn.backward")
                    }
                    .disabled(!preferences.loaded)
                }
                Button(role: .destructive) {
                    Task { await model.restoreOriginal() }
                } label: {
                    Label(L("Restore original status bar"), systemImage: "arrow.uturn.backward")
                }
                .disabled(model.busy)
                Button(role: .destructive) {
                    Task { await model.resetArchive() }
                } label: {
                    Label(L("Reset status bar"), systemImage: "trash")
                }
                .disabled(model.busy)
            } footer: {
                Text(L("Reset fully deletes the status bar override file so iOS falls back to the real status bar."))
            }
            .themedCard()
        }
        .disabled(isBusy)
        .navigationTitle(L("Status Bar"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Apply")) { Task { await model.apply() } }
                    .fontWeight(.semibold)
                    .disabled(isBusy || !model.canApply)
            }
        }
        .task { await preferences.load() }
        .overlay {
            if model.busy {
                BusyOverlay(title: model.busyTitle, log: model.log)
            } else if preferences.busy {
                BusyOverlay(title: preferences.busyTitle, log: preferences.log)
            }
        }
        .animation(.easeInOut(duration: 0.18), value: isBusy)
        .alert(Brand.name, isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { clearAlert() } }
        )) {
            if model.offerRespring || preferences.suggestRespring {
                Button(L("Restart SpringBoard")) { clearAlert(); app.respring() }
                Button(L("Later"), role: .cancel) { clearAlert() }
            } else {
                Button(L("OK")) { clearAlert() }
            }
        } message: {
            Text(alertMessage ?? "")
        }
    }

    private func clearAlert() {
        model.alertMessage = nil
        model.offerRespring = false
        preferences.alertMessage = nil
        preferences.suggestRespring = false
    }

    private func preferenceRows(_ tweaks: [SBTweak]) -> some View {
        let available = SBCatalog.availableTweaks.map(\.key)
        return ForEach(tweaks.filter { available.contains($0.key) }) { tweak in
            Toggle(isOn: Binding(
                get: { preferences.state[tweak.key] ?? false },
                set: { preferences.state[tweak.key] = $0 }
            )) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(L(tweak.titleKey))
                    Text(L(tweak.detailKey))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .disabled(!preferences.loaded)
        }
    }
}

private struct StatusBarPreview: View {
    let config: StatusBarConfig

    var body: some View {
        HStack(spacing: 8) {
            if !config.hideClock {
                Text(config.timeOn && !config.time.isEmpty ? config.time : "9:41")
                    .fontWeight(.semibold)
                    .monospacedDigit()
                    .lineLimit(1)
            }
            Spacer(minLength: 4)
            if config.carrierOn || config.secondaryCarrierOn {
                VStack(alignment: .trailing, spacing: 2) {
                    if config.carrierOn && !config.carrier.isEmpty {
                        Text(config.carrier).lineLimit(1)
                    }
                    if config.secondaryCarrierOn && !config.secondaryCarrier.isEmpty {
                        Text(config.secondaryCarrier).lineLimit(1)
                    }
                }
                .layoutPriority(-1)
            }
            if !config.hideCellular {
                signalBars(config.gsmOn ? config.gsmBars : 4, label: L("Cellular bars"))
                if config.secondaryGsmOn {
                    signalBars(config.secondaryGsmBars, label: L("Second SIM bars"))
                }
            }
            if !config.hideWiFi {
                let count = config.wifiOn ? config.wifiBars : 3
                Image(systemName: count == 0 ? "wifi.slash" : "wifi", variableValue: Double(count) / 3)
                    .accessibilityLabel(Text(L("Wi-Fi bars")))
                    .accessibilityValue(Text("\(count)"))
                    .opacity(count == 0 ? 0.45 : 1)
            }
            if !config.hideBattery {
                if config.batteryOn {
                    Text(Double(config.battery) / 100, format: .percent)
                        .monospacedDigit()
                }
                Image(systemName: batterySymbol)
                    .accessibilityLabel(Text(L("Battery percentage")))
            }
        }
        .font(.subheadline)
        .padding(16)
        .frame(minHeight: 58)
        .samaePanel(22)
        .accessibilityElement(children: .combine)
    }

    private func signalBars(_ filled: Int, label: String) -> some View {
        HStack(alignment: .bottom, spacing: 2) {
            ForEach(0..<4, id: \.self) { index in
                Capsule()
                    .fill(Color.primary.opacity(index < filled ? 1 : 0.22))
                    .frame(width: 3, height: CGFloat(4 + index * 3))
            }
        }
        .accessibilityLabel(Text(label))
        .accessibilityValue(Text("\(filled)"))
    }

    private var batterySymbol: String {
        guard config.batteryOn else { return "battery.100percent" }
        let level = min(100, max(0, ((config.battery + 12) / 25) * 25))
        return "battery.\(level)percent"
    }
}
