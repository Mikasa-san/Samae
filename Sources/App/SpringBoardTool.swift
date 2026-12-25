// SPDX-License-Identifier: GPL-3.0-only
//
//  SpringBoardTool.swift
//

import SwiftUI
import UIKit

struct SpringBoardTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var model: SpringBoardModel
    @EnvironmentObject private var app: AppModel
    var domains: Set<PlistDomain> = [.globalPreferences]
    var titleKey: String = "System Tweaks"
    var hiddenGroups: Set<String> = []
    /// When set, only these groups are shown (used by the Experimental page).
    var onlyGroups: Set<String>? = nil
    /// When true, groups render flat (no collapsible drop-down). Used by single-group tools like Camera.
    var flatGroups: Bool = false
    @State private var expanded: Set<String> = []
    @State private var query = ""

    private var softwareUpdatesLayout: Bool { domains == [.softwareUpdateServices] }

    private var term: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }

    private var results: [(group: String, tweaks: [SBTweak])] {
        SBCatalog.availableGroups(for: domains)
            .filter { !hiddenGroups.contains($0) && (onlyGroups?.contains($0) ?? true) }
            .compactMap { group in
                let tweaks = SBCatalog.tweaks(in: group, domains: domains)
                let hits = term.isEmpty || L(group).localizedCaseInsensitiveContains(term) ? tweaks : tweaks.filter {
                    L($0.titleKey).localizedCaseInsensitiveContains(term)
                        || L($0.detailKey).localizedCaseInsensitiveContains(term)
                        || $0.key.localizedCaseInsensitiveContains(term)
                }
                return hits.isEmpty ? nil : (group, hits)
            }
    }

    var body: some View {
        List {
            if term.isEmpty, softwareUpdatesLayout {
                Section {
                    SamaeTabHero(icon: "arrow.triangle.2.circlepath.circle", tint: .green,
                                 title: L("Software Updates"), detail: L("Review options for iOS updates and installation."))
                }
                .samaeBannerRow()
            } else if term.isEmpty {
                Section {
                    Text(L("Not every key here is guaranteed to work \u{2014} many are included in case they take effect on your device or iOS version. Glass keys in particular mostly have no effect yet."))
                        .font(.caption).foregroundStyle(.secondary)
                }
                .themedCard()
            }
            let matches = results
            ForEach(matches, id: \.group) { entry in
                Section {
                    if softwareUpdatesLayout && term.isEmpty {
                        DisclosureGroup(isExpanded: expandedBinding(for: entry.group)) {
                            groupBody(entry.group, tweaks: entry.tweaks)
                        } label: {
                            ToolRow(icon: icon(for: entry.group), tint: .green, title: L(entry.group),
                                    detail: String(format: L("%d options"), entry.tweaks.count))
                        }
                    } else if flatGroups || !term.isEmpty {
                        Label(L(entry.group), systemImage: icon(for: entry.group))
                            .font(.headline)
                        groupBody(entry.group, tweaks: entry.tweaks)
                    } else {
                        DisclosureGroup(isExpanded: expandedBinding(for: entry.group)) {
                            groupBody(entry.group, tweaks: entry.tweaks)
                        } label: {
                            Label(L(entry.group), systemImage: icon(for: entry.group))
                                .font(.headline)
                        }
                    }
                }
                .themedCard()
            }
            if !term.isEmpty && matches.isEmpty {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            }

            Section {
                if model.hasBackup(for: domains) {
                    Button(role: .destructive) {
                        Task { await model.restoreOriginal(domains: domains) }
                    } label: {
                        Label(L("Restore original preferences"), systemImage: "arrow.uturn.backward")
                    }
                    .disabled(model.busy)
                }
            }
            .themedCard()
        }
        .samaeSearch(text: $query, prompt: "Search options")
        .navigationTitle(L(titleKey))
        .navigationBarTitleDisplayMode(softwareUpdatesLayout ? .automatic : .inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Apply")) { Task { await model.apply(domains: domains) } }
                    .fontWeight(.semibold)
                    .disabled(model.busy || !model.isDirty(for: domains))
            }
        }
        .task { await model.load() }
        .overlay { if model.busy { BusyOverlay(title: model.busyTitle, log: model.log) } }
        .animation(.easeInOut(duration: 0.18), value: model.busy)
        .alert(Brand.name, isPresented: Binding(
            get: { model.alertMessage != nil },
            set: { if !$0 { model.alertMessage = nil; model.suggestRespring = false } }
        )) {
            if model.suggestRespring {
                Button(L("Refresh SpringBoard")) { model.alertMessage = nil; model.suggestRespring = false; app.respring() }
                Button(L("Later"), role: .cancel) { model.alertMessage = nil; model.suggestRespring = false }
            } else {
                Button(L("OK")) { model.alertMessage = nil }
            }
        } message: {
            Text(model.alertMessage ?? "")
        }
    }

    @ViewBuilder
    private func groupBody(_ group: String, tweaks: [SBTweak]) -> some View {
                        ForEach(tweaks) { tweak in
                            VStack(alignment: .leading, spacing: 8) {
                                if tweak.textField {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(L(tweak.titleKey))
                                            .font(softwareUpdatesLayout ? .headline : .body)
                                        Text(L(tweak.detailKey))
                                            .font(.caption).foregroundStyle(.secondary)
                                        if let options = tweak.stringOptions {
                                            let picker = Picker(L(tweak.titleKey), selection: textBinding(for: tweak.key)) {
                                                ForEach(options, id: \.self) { opt in
                                                    Text(L(opt.capitalized)).tag(opt)
                                                }
                                            }
                                            if softwareUpdatesLayout {
                                                picker.pickerStyle(.menu)
                                            } else {
                                                picker.pickerStyle(.segmented).labelsHidden()
                                            }
                                        } else if softwareUpdatesLayout {
                                            TextField(L(tweak.placeholderKey ?? "Value"), text: textBinding(for: tweak.key))
                                                .textFieldStyle(.plain)
                                                .padding(12)
                                                .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                                                .autocorrectionDisabled()
                                                .textInputAutocapitalization(.never)
                                                .accessibilityLabel(L(tweak.titleKey))
                                        } else {
                                            TextField(L(tweak.placeholderKey ?? "Value"), text: textBinding(for: tweak.key))
                                                .textFieldStyle(.roundedBorder)
                                                .autocorrectionDisabled(true)
                                                .textInputAutocapitalization(.words)
                                        }
                                    }
                                } else if tweak.explicitTriState {
                                    HStack(alignment: .top, spacing: 12) {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(L(tweak.titleKey))
                                            Text(L(tweak.detailKey))
                                                .font(.caption).foregroundStyle(.secondary)
                                        }
                                        Spacer(minLength: 0)
                                        if softwareUpdatesLayout {
                                            Picker(L(tweak.titleKey), selection: Binding(
                                                get: { model.explicitState[tweak.key] ?? "unset" },
                                                set: { model.explicitState[tweak.key] = $0 }
                                            )) {
                                                Text(L("Default")).tag("unset")
                                                Text(L("On")).tag("true")
                                                Text(L("Off")).tag("false")
                                            }
                                            .pickerStyle(.menu)
                                            .labelsHidden()
                                        } else {
                                            let state = model.explicitState[tweak.key] ?? "unset"
                                            Button {
                                                // Cycle: unset → true → false → unset.
                                                model.explicitState[tweak.key] =
                                                    state == "unset" ? "true" : (state == "true" ? "false" : "unset")
                                            } label: {
                                                Text(verbatim: state == "unset" ? "—" : state)
                                                    .font(.caption.monospaced().weight(.semibold))
                                                    .frame(minWidth: 52)
                                            }
                                            .buttonStyle(SamaeActionStyle())
                                            .buttonBorderShape(.capsule)
                                            .tint(state == "true" ? .green : (state == "false" ? .red : .secondary))
                                            .fixedSize()
                                        }
                                    }
                                } else {
                                Toggle(isOn: binding(for: tweak.key)) {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(L(tweak.titleKey))
                                            .font(softwareUpdatesLayout ? .headline : .body)
                                        Text(L(tweak.detailKey))
                                            .font(.caption).foregroundStyle(.secondary)
                                        if tweak.internalOnly {
                                            Text(L("iOS 27 gates this key to internal builds; customer builds may ignore it."))
                                                .font(.caption2).foregroundStyle(.orange)
                                        }
                                    }
                                }
                                }
                                if let spec = tweak.slider, model.state[tweak.key] == true {
                                    HStack {
                                        Slider(value: sliderBinding(for: tweak.key, spec: spec),
                                               in: spec.minValue...spec.maxValue, step: spec.step)
                                        Text(spec.isFloat
                                             ? String(format: "%.2f", model.sliderValues[tweak.key] ?? spec.defaultValue)
                                                 + (spec.unitKey.isEmpty ? "" : " " + L(spec.unitKey))
                                             : "\(Int((model.sliderValues[tweak.key] ?? spec.defaultValue).rounded())) \(L(spec.unitKey))")
                                            .font(.caption.monospacedDigit())
                                            .foregroundStyle(.secondary)
                                            .frame(width: 64, alignment: .trailing)
                                    }
                                }
                            }
                        }
                        if group == "Liquid Glass" {
                            Text(L("Most Liquid Glass keys currently have no effect and are kept here just in case they work on some builds."))
                                .font(.caption).foregroundStyle(.orange)
                        }
                        if group == "Experimental" {
                            Text(L("These keys are from iOS 27.3. They are unlocked here for every user to try, but may have no effect on earlier versions."))
                                .font(.caption).foregroundStyle(.orange)
                        }
                        if group == "Control Center" {
                            Text(L("Experimental — these Control Center icon-layout values may have no effect on some builds. Enable a key, adjust it, then Apply, then Refresh SpringBoard."))
                                .font(.caption).foregroundStyle(.orange)
                        }
                        if group == "Demo Mode" {
                            Text(L("Dangerous — Apple Store demo-mode flags. They can lock your Home Screen, block Control Center and delete web clips on reboot. Only enable if you know what you are doing. To undo, turn every demo key off, Apply, then Refresh SpringBoard."))
                                .font(.caption).foregroundStyle(.red)
                        }
                        if group == "Phone" {
                            Text(L("Hidden Phone options. Most Phone toggles already live in Settings › Phone, or are handled by background call services — only a few extra ones apply here. Relaunch Phone to apply."))
                                .font(.caption).foregroundStyle(.orange)
                        }
    }

    private func textBinding(for key: String) -> Binding<String> {
        Binding(
            get: { model.textValues[key] ?? "" },
            set: { model.textValues[key] = $0 }
        )
    }

    private func expandedBinding(for group: String) -> Binding<Bool> {
        Binding(
            get: { expanded.contains(group) },
            set: { if $0 { expanded.insert(group) } else { expanded.remove(group) } }
        )
    }

    private func icon(for group: String) -> String {
        switch group {
        case "Dynamic Island": return "capsule.portrait"
        case "Lock Screen": return "lock"
        case "Power": return "bolt"
        case "Date & Time": return "clock"
        case "Status Bar": return "rectangle.topthird.inset.filled"
        case "AirDrop": return "dot.radiowaves.left.and.right"
        case "Writing Direction": return "text.alignright"
        case "Liquid Glass": return "drop"
        case "Animations": return "wand.and.stars"
        case "Experimental": return "flask"
        case "Gestures": return "hand.tap"
        case "Diagnostics": return "waveform.path.ecg"
        case "Camera": return "camera"
        case "Control Center": return "slider.horizontal.3"
        case "Demo Mode": return "storefront"
        case "Display": return "display"
        case "Safari": return "safari"
        case "Clipboard": return "doc.on.clipboard"
        case "Accessibility": return "accessibility"
        case "Developer": return "hammer"
        case "Wi-Fi": return "wifi"
        case "Data Access": return "externaldrive"
        case "Hang Tracer": return "hourglass"
        case "Wallet & Identity": return "wallet.pass"
        case "Bluetooth Logging": return "antenna.radiowaves.left.and.right"
        case "Push & Connections": return "bell.badge"
        case "Siri & Voice Logging": return "mic"
        case "Telephony Logging": return "phone"
        case "Performance & Power": return "gauge.with.dots.needle.67percent"
        case "Location Logging": return "location"
        case "Thread Network": return "point.3.connected.trianglepath.dotted"
        case "Spotlight": return "magnifyingglass"
        case "Hardware Buttons": return "button.programmable"
        case "Notifications": return "bell.badge"
        case "Home Screen": return "apps.iphone"
        case "Alerts": return "bell.slash"
        case "Hidden Apps": return "eye.slash"
        default: return "gearshape"
        }
    }

    private func sliderBinding(for key: String, spec: SBSliderSpec) -> Binding<Double> {
        Binding(
            get: { model.sliderValues[key] ?? spec.defaultValue },
            set: { model.sliderValues[key] = $0 }
        )
    }

    private func binding(for key: String) -> Binding<Bool> {
        Binding(
            get: { model.state[key] ?? false },
            set: { model.state[key] = $0 }
        )
    }
}
