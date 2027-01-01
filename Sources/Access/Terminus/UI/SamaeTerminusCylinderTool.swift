// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusCylinderTool.swift
//  Samae
//
//  One-shot Cylinder effect picker. The engine and effect scripts are
//  AGPL-3.0-only / MIT; see the notices in Tweaks/Cylinder.

import SwiftUI

@MainActor
final class SamaeTerminusCylinderModel: ObservableObject {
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

    func apply(_ effect: String) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyCylinder(effect, &error)
            return ok
                ? (true, L("Cylinder is on. Swipe between Home Screen pages."))
                : (false, (error as String?) ?? "Cylinder could not install the effect on this Home Screen.")
        }
    }

    func stop() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusStopCylinder(&error)
            return ok
                ? (true, L("Cylinder was removed. Home Screen pages scroll normally again."))
                : (false, (error as String?) ?? "Cylinder could not be removed. A respring clears it.")
        }
    }
}

struct SamaeTerminusCylinderTool: View {
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = SamaeTerminusCylinderModel()

    @State private var effects: [String] = []
    @State private var selected: [String] = []
    @State private var combining = false
    @State private var query = ""
    @AppStorage("samae.terminus.cylinder.effect") private var savedEffect = "Cube"

    private var filtered: [String] {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return effects }
        return effects.filter { $0.localizedCaseInsensitiveContains(text) }
    }

    private var authors: [String] {
        var order: [String] = []
        for effect in filtered {
            let author = SamaeTerminusCylinderAuthorForEffect(effect)
            if !order.contains(author) { order.append(author) }
        }
        return order
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "cube.transparent", tint: .purple,
                             title: L("Cylinder"),
                             detail: L("3D page effects for the Home Screen"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            Section {
                Label(L("Experimental"), systemImage: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
                Text(L("Cylinder uses private Home Screen layout APIs. Upstream has tested only a limited subset on a device. A failed effect can leave the previous one removed; respring to recover."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .themedCard()

            if !model.status.isEmpty {
                Section {
                    ToolRow(icon: "info.circle", tint: .purple, title: L("Status"), detail: model.status)
                }
                .themedCard()
            }

            Section {
                if combining {
                    Text(L("Combined: ") + selected.map(effectTitle).joined(separator: " + "))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else {
                    Text(L("Choose one effect, or turn on Combine to run several in the order you pick them."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Toggle(L("Combine effects"), isOn: $combining)
                    .onChange(of: combining) { _, newValue in
                        if !newValue && selected.count > 1 {
                            selected = Array(selected.prefix(1))
                            saveSelection()
                        }
                    }
                Button {
                    Task { _ = await model.apply(selectionString) }
                } label: {
                    Label(L("Apply Cylinder Effect"), systemImage: "cube.transparent")
                }
                .disabled(model.busy || !app.isTerminusUser || selected.isEmpty)
                Button {
                    Task { _ = await model.stop() }
                } label: {
                    Label(L("Remove Cylinder Effect"), systemImage: "arrow.uturn.backward")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("Page Effect"))
            } footer: {
                Text(SamaeTerminusSessionReuseSupported()
                     ? L("Applying or removing opens its own SpringBoard session, so you can change the effect again without reopening Samae. The effect lasts until removed or SpringBoard restarts; a failed re-apply can remove the old effect.")
                     : L("Applying or removing uses the one SpringBoard session this A13 build allows per Samae launch. Reopen Samae before changing the effect again. The effect lasts until removed or SpringBoard restarts."))
            }
            .themedCard()

            if effects.isEmpty {
                Section {
                    Text(L("No Cylinder effects are available in this build."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .themedCard()
            }
            ForEach(authors, id: \.self) { author in
                Section {
                    ForEach(filtered.filter { SamaeTerminusCylinderAuthorForEffect($0) == author }, id: \.self) { effect in
                        Button {
                            choose(effect)
                        } label: {
                            HStack {
                                Text(effectTitle(effect)).foregroundStyle(.primary)
                                Spacer()
                                if let place = selected.firstIndex(of: effect) {
                                    if combining && selected.count > 1 {
                                        Text("\(place + 1)")
                                            .font(.caption.monospacedDigit())
                                            .foregroundStyle(.secondary)
                                    }
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.purple)
                                }
                            }
                        }
                    }
                } header: {
                    Text(author)
                } footer: {
                    if author == authors.last {
                        Text(L("Cylinder effects are by Reed Weichler, Ryan Nair and the contributors named in CylinderScripts.json. Built-in effects are included with the MIT-licensed Cylinder scripts and Lua runtime. This integration is AGPL-3.0-only; see Credits & Licenses."))
                    }
                }
            }
        }
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always),
                    prompt: Text(L("Search effects")))
        .navigationTitle(L("Cylinder"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if model.busy { BusyOverlay(title: L("Baking Cylinder effect…"), log: []) }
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
        .onAppear {
            if effects.isEmpty {
                effects = SamaeTerminusCylinderEffectNames()
                loadSelection()
            }
        }
    }

    private var selectionString: String {
        selected.isEmpty ? savedEffect : selected.joined(separator: "\n")
    }

    private func effectTitle(_ effect: String) -> String {
        effect.split(separator: "/").last.map(String.init) ?? effect
    }

    private func choose(_ effect: String) {
        if combining {
            if let index = selected.firstIndex(of: effect) {
                if selected.count > 1 { selected.remove(at: index) }
            } else {
                selected.append(effect)
            }
        } else {
            selected = [effect]
        }
        saveSelection()
    }

    private func loadSelection() {
        let names = savedEffect.components(separatedBy: "\n").filter { effects.contains($0) }
        selected = names.isEmpty ? Array(effects.prefix(1)) : names
        combining = selected.count > 1
    }

    private func saveSelection() {
        guard !selected.isEmpty else { return }
        savedEffect = selected.joined(separator: "\n")
    }
}
