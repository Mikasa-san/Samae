// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusDeviceTweaksTool.swift
//  Samae
//
//  CarPlay without Siri, Powercuff, Carrier Alias and FastLockX Lite.

import SwiftUI

@MainActor
final class SamaeTerminusDeviceTweaksModel: ObservableObject {
    @Published var busy = false
    @Published var alertMessage: String?
    @Published var status = ""
    @Published var hotspotTTL: Int32?
    @Published var hotspotHopLimit: Int32?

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

    func applyCarPlayWithoutSiri() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyCarPlayWithoutSiri(&error)
            return ok
                ? (true, L("CarPlay now works without Siri until the car disconnects."))
                : (false, (error as String?) ?? "CarPlay did not accept the change.")
        }
    }

    func applyPowercuff(_ level: String) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyPowercuff(level, &error)
            return ok
                ? (true, L("Powercuff level applied."))
                : (false, (error as String?) ?? "Powercuff could not be applied.")
        }
    }

    func applyCarrierAlias(_ rules: [[String: String]]) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyCarrierAlias(rules, &error)
            return ok
                ? (true, rules.isEmpty
                    ? L("Carrier names restored.")
                    : L("Carrier names applied."))
                : (false, (error as String?) ?? "The carrier names could not be applied.")
        }
    }

    func stopCarrierAlias() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusStopCarrierAlias(&error)
            return ok
                ? (true, L("The real carrier names were restored."))
                : (false, (error as String?) ?? "The real carrier names could not be restored.")
        }
    }

    func enableFastLockX(diagnosticLogging: Bool, retryInterval: Double) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusEnableFastLockX(diagnosticLogging, retryInterval, &error)
            return ok
                ? (true, L("FastLockX Lite Always On is armed in SpringBoard until Disable or a respring."))
                : (false, (error as String?) ?? "FastLockX Lite could not arm its timers.")
        }
    }

    func disableFastLockX() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusDisableFastLockX(&error)
            return ok
                ? (true, L("FastLockX Lite Always On was disabled."))
                : (false, (error as String?) ?? "FastLockX Lite could not be disabled.")
        }
    }

    func probeFastLockX() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusProbeFastLockX(&error)
            return ok
                ? (true, L("FastLockX Lite found the required Lock Screen classes and selectors."))
                : (false, (error as String?) ?? "FastLockX Lite probe failed.")
        }
    }

    func refreshHotspotTTL() async {
        let outcome = await Task.detached(priority: .userInitiated) { () -> (Bool, Int32, Int32) in
            var ttl: Int32 = 0
            var hop: Int32 = 0
            let ok = SamaeTerminusHotspotTTLRead(&ttl, &hop)
            return (ok, ttl, hop)
        }.value
        if outcome.0 {
            hotspotTTL = outcome.1
            hotspotHopLimit = outcome.2
        } else {
            hotspotTTL = nil
            hotspotHopLimit = nil
        }
    }

    func applyHotspotTTL(_ target: Int32) async -> Bool {
        let applied = await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            var ttl: Int32 = -1
            var hop: Int32 = -1
            let ok = SamaeTerminusApplyHotspotTTL(target, &ttl, &hop, &error)
            return ok
                ? (true, L("The default IPv4 TTL and IPv6 Hop Limit are now \(target). A respring keeps them; a restart sets both back to 64."))
                : (false, (error as String?) ?? "The TTL and Hop Limit could not be changed.")
        }
        await refreshHotspotTTL()
        return applied
    }

    func testFastLockX(diagnosticLogging: Bool, retryInterval: Double) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusTestFastLockX(diagnosticLogging, retryInterval, &error)
            return ok
                ? (true, L("One FastLockX Lite pulse and unlock request completed."))
                : (false, (error as String?) ?? "The FastLockX Lite test failed.")
        }
    }
}

private struct SamaeCarrierRule: Identifiable, Codable, Equatable {
    var id = UUID()
    var carrier: String
    var shown: String
}

struct SamaeTerminusDeviceTweaksTool: View {
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = SamaeTerminusDeviceTweaksModel()

    @AppStorage("samae.terminus.powercuff.level") private var powercuffLevel = "nominal"
    @State private var carrierRules: [SamaeCarrierRule] = []
    @State private var seenCarriers: [String] = []
    @State private var showingRuleEditor = false
    @State private var editingRule: SamaeCarrierRule?
    @State private var draftCarrier = ""
    @State private var draftShown = ""

    @AppStorage("samae.terminus.fastLockX.retry") private var fastLockXRetry = 0.3
    @AppStorage("samae.terminus.fastLockX.diagnostics") private var fastLockXDiagnostics = true

    private let levels = ["off", "nominal", "light", "moderate", "heavy"]
    private let carrierRulesKey = "SamaeTerminusCarrierAliasRulesJSON"

    private var namedProcessSessionsSupported: Bool {
        SamaeTerminusNamedProcessSessionsSupported()
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "antenna.radiowaves.left.and.right", tint: .green,
                             title: L("Device Tweaks"),
                             detail: L("CarPlay, Powercuff, Carrier Alias and FastLockX Lite"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            if !model.status.isEmpty {
                Section {
                    ToolRow(icon: "info.circle", tint: .green, title: L("Status"), detail: model.status)
                }
                .themedCard()
            }

            Section {
                Text(L("CarPlay refuses to start while Siri is off. This lifts the CarPlay Siri check; Siri itself stays off."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                if namedProcessSessionsSupported {
                    Button {
                        Task { _ = await model.applyCarPlayWithoutSiri() }
                    } label: {
                        Label(L("Apply CarPlay Without Siri"), systemImage: "car.fill")
                    }
                    .disabled(model.busy || !app.isTerminusUser)
                } else {
                    Text(L("Requires a named Terminus target session; this route does not provide one."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } header: {
                Text(L("CarPlay without Siri"))
            } footer: {
                Text(L("Start CarPlay first, then apply while the car shows “CarPlay Not Available.” CarPlay should stay running after the car disconnects, until a restart. If the message comes back, apply again. Not tested in a car yet."))
            }
            .themedCard()

            Section {
                if namedProcessSessionsSupported {
                    Picker(L("Thermal level"), selection: $powercuffLevel) {
                        ForEach(levels, id: \.self) { level in
                            Text(level.capitalized).tag(level)
                        }
                    }
                    Button {
                        Task { _ = await model.applyPowercuff(powercuffLevel) }
                    } label: {
                        Label(L("Apply Powercuff Level"), systemImage: "thermometer.medium")
                    }
                    .disabled(model.busy || !app.isTerminusUser)
                } else {
                    Text(L("Requires a named Terminus target session; this route does not provide one."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } header: {
                Text(L("Powercuff"))
            } footer: {
                Text(L("Sets a simulated thermal level in thermalmonitord. The level lasts until that daemon restarts; “off” returns it to normal."))
            }
            .themedCard()

            Section {
                if seenCarriers.isEmpty {
                    Text(L("No carrier names have been observed yet. Apply once, or type the name shown by iOS in Settings."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else {
                    Text(L("Detected carriers: ") + seenCarriers.joined(separator: ", "))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                ForEach(carrierRules) { rule in
                    Button {
                        editingRule = rule
                        draftCarrier = rule.carrier
                        draftShown = rule.shown
                        showingRuleEditor = true
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(rule.carrier).foregroundStyle(.primary)
                                Text(rule.shown).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: "pencil")
                                .foregroundStyle(.tertiary)
                        }
                    }
                }
                .onDelete { offsets in
                    carrierRules.remove(atOffsets: offsets)
                    saveCarrierRules()
                }
                Button {
                    editingRule = nil
                    draftCarrier = seenCarriers.first ?? ""
                    draftShown = ""
                    showingRuleEditor = true
                } label: {
                    Label(L("Add Carrier Alias"), systemImage: "plus")
                }
                Button {
                    Task {
                        let cleaned = SamaeTerminusCleanedCarrierAliasRules(carrierRuleArray())
                        if await model.applyCarrierAlias(cleaned) {
                            refreshSeenCarriers()
                        }
                    }
                } label: {
                    Label(carrierRules.isEmpty ? L("Find Carrier Names") : L("Apply Carrier Names"),
                          systemImage: carrierRules.isEmpty ? "magnifyingglass" : "checkmark.circle")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    Task { _ = await model.stopCarrierAlias() }
                } label: {
                    Label(L("Restore Real Carrier Names"), systemImage: "arrow.uturn.backward")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("Carrier Alias"))
            } footer: {
                Text(L("Rules follow the carrier’s own name, not the SIM slot, so they keep working when eSIMs trade places. Only the displayed name changes."))
            }
            .themedCard()

            Section {
                Slider(value: $fastLockXRetry, in: 0.1...2.0, step: 0.1) {
                    Text(L("Retry interval"))
                } minimumValueLabel: { Text("0.1s") } maximumValueLabel: { Text("2.0s") }
                LabeledContent(L("Retry interval"), value: String(format: "%.1fs", fastLockXRetry))
                Toggle(L("Diagnostic logging"), isOn: $fastLockXDiagnostics)
                Button {
                    Task {
                        _ = await model.enableFastLockX(diagnosticLogging: fastLockXDiagnostics,
                                                        retryInterval: fastLockXRetry)
                    }
                } label: {
                    Label(L("Enable Always On"), systemImage: "lock.open.fill")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    Task { _ = await model.disableFastLockX() }
                } label: {
                    Label(L("Disable Always On"), systemImage: "lock.fill")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    Task { _ = await model.testFastLockX(diagnosticLogging: fastLockXDiagnostics,
                                                          retryInterval: fastLockXRetry) }
                } label: {
                    Label(L("Run One Test Pulse"), systemImage: "bolt.fill")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    Task { _ = await model.probeFastLockX() }
                } label: {
                    Label(L("Probe Lock Screen Support"), systemImage: "stethoscope")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("FastLockX Lite"))
            } footer: {
                Text(L("Always On keeps the Face ID retry pulse and unlock request armed in SpringBoard until Disable or a respring. Blockers for media, flashlight and Low Power Mode remain disabled. Samae does not mirror SpringBoard’s screen-state sync while it is closed."))
            }
            .themedCard()

            Section {
                if let ttl = model.hotspotTTL, let hop = model.hotspotHopLimit {
                    LabeledContent(L("Default IPv4 TTL"), value: "\\(ttl)")
                    LabeledContent(L("Default IPv6 Hop Limit"), value: "\\(hop)")
                } else {
                    Text(L("The two values were not read. Kernel access is needed."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Button {
                    Task { _ = await model.applyHotspotTTL(63) }
                } label: {
                    Label(L("Set Both to 63"), systemImage: "wifi")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button(role: .destructive) {
                    Task { _ = await model.applyHotspotTTL(64) }
                } label: {
                    Label(L("Restore Both to 64"), systemImage: "arrow.uturn.backward")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("Hotspot TTL / Hop Limit"))
            } footer: {
                Text(L("Sets the phone’s own default IPv4 TTL and IPv6 Hop Limit: 63 matches traffic forwarded from a tethered device, and 64 is the stock value. These affect only defaults for locally generated packets; they do not rewrite forwarded tether packets or in-transit ICMP/error packets. Both values are read back after writing. A respring keeps them; a restart resets both to 64."))
            }
            .themedCard()

            Section {
                Text(SamaeTerminusSessionReuseSupported()
                     ? L("Each action opens the SpringBoard or target-process session it needs. You can apply another without reopening Samae; a target process that ended its own session may need a fresh app launch.")
                     : L("This A13 build allows one SpringBoard or target-process session per Samae launch. Reopen Samae before applying another tweak."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .themedCard()
        }
        .navigationTitle(L("Device Tweaks"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if model.busy { BusyOverlay(title: L("Talking to Terminus…"), log: []) }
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
        .sheet(isPresented: $showingRuleEditor) {
            NavigationStack {
                Form {
                    Section {
                        TextField(L("Name shown by iOS"), text: $draftCarrier)
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled()
                        if !seenCarriers.isEmpty {
                            Menu {
                                ForEach(seenCarriers, id: \.self) { name in
                                    Button(name) { draftCarrier = name }
                                }
                            } label: {
                                Label(L("Use a detected carrier"), systemImage: "simcard.2")
                            }
                        }
                        TextField(L("Name to show instead"), text: $draftShown)
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled()
                    } footer: {
                        Text(L("Both names must be non-empty. Matching ignores capitalization and spaces."))
                    }
                }
                .navigationTitle(editingRule == nil ? L("Add Carrier Alias") : L("Edit Carrier Alias"))
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(L("Cancel")) { showingRuleEditor = false }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button(L("Save")) {
                            let carrier = draftCarrier.trimmingCharacters(in: .whitespacesAndNewlines)
                            let shown = draftShown.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !carrier.isEmpty, !shown.isEmpty else { return }
                            if let editingRule, let index = carrierRules.firstIndex(where: { $0.id == editingRule.id }) {
                                carrierRules[index].carrier = carrier
                                carrierRules[index].shown = shown
                            } else {
                                carrierRules.append(SamaeCarrierRule(carrier: carrier, shown: shown))
                            }
                            saveCarrierRules()
                            showingRuleEditor = false
                        }
                        .disabled(draftCarrier.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                  || draftShown.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
            }
        }
        .onAppear {
            loadCarrierRules()
            refreshSeenCarriers()
            Task { await model.refreshHotspotTTL() }
        }
    }

    private func carrierRuleArray() -> [[String: String]] {
        carrierRules.map { ["carrier": $0.carrier, "shown": $0.shown] }
    }

    private func loadCarrierRules() {
        guard let data = UserDefaults.standard.data(forKey: carrierRulesKey),
              let rules = try? JSONDecoder().decode([SamaeCarrierRule].self, from: data) else {
            carrierRules = []
            return
        }
        carrierRules = rules
    }

    private func saveCarrierRules() {
        guard let data = try? JSONEncoder().encode(carrierRules) else { return }
        UserDefaults.standard.set(data, forKey: carrierRulesKey)
    }

    private func refreshSeenCarriers() {
        seenCarriers = SamaeTerminusCarrierAliasSeenCarriers()
    }
}
