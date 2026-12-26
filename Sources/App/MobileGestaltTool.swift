// SPDX-License-Identifier: GPL-3.0-only
//
//  MobileGestaltTool.swift
//  Edit MobileGestalt capability flags (iOS 26.0 – 27.4 beta 1). A full
//  power-off restart is required after Apply; a respring is not enough.
//

import SwiftUI

@MainActor
final class MGModel: ObservableObject {
    @Published var enabled: [String: Bool] = [:]
    @Published var regionID = ""
    @Published var prodType = ""
    @Published var modelNumber = ""
    @Published var aiSpoofID = ""
    @Published var productVersion = ""
    @Published var buildVersion = ""
    @Published var artworkSubtype = 0
    @Published var currentSubtype = 0
    @Published var originalSubtype = 0
    @Published var hasArtwork = false
    @Published var isiPhone = false
    private var loadedArtwork: [String: Any] = [:]
    @Published var expEnabled: [String: Bool] = [:]
    @Published var busy = false
    @Published var loaded = false
    @Published var log: [String] = []
    @Published var alert: String?
    @Published var hasBackup = false
    @Published var confirmRestore = false
    // User-defined custom keys + the inline add-form draft.
    @Published var customKeys: [MGCustomKey] = []
    @Published var draftName = ""
    @Published var draftKind: MGCustomKey.Kind = .string
    @Published var draftText = ""
    @Published var draftFlag = false
    static let customDefaultsKey = "samae.mg.customKeys"
    static let customAppliedKey = "samae.mg.customApplied"
    /// Toggles as loaded from the device and the pre-Samae CacheExtra, so Apply
    /// only changes capabilities the user actually flipped.
    private var loadedEnabled: [String: Bool] = [:]
    private var loadedExp: [String: Bool] = [:]
    private var originalExtra: [String: Any] = [:]
    private var loadedIdentity = IdentityFields()
    private struct IdentityFields {
        var region = ""
        var product = ""
        var model = ""
        var ai = ""
        var version = ""
        var build = ""
    }

    func binding(for key: String) -> Binding<Bool> {
        Binding(get: { self.enabled[key] ?? false },
                set: { self.enabled[key] = $0 })
    }

    func expBinding(for key: String) -> Binding<Bool> {
        Binding(get: { self.expEnabled[key] ?? false },
                set: { self.expEnabled[key] = $0 })
    }

    func loadCustom() {
        if let data = UserDefaults.standard.data(forKey: Self.customDefaultsKey),
           let arr = try? JSONDecoder().decode([MGCustomKey].self, from: data) {
            customKeys = arr
        }
    }

    private func saveCustom() {
        if let data = try? JSONEncoder().encode(customKeys) {
            UserDefaults.standard.set(data, forKey: Self.customDefaultsKey)
        }
    }

    func addCustomKey() {
        let name = draftName.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { return }
        customKeys.append(MGCustomKey(name: name, kind: draftKind, text: draftText, flag: draftFlag))
        saveCustom()
        draftName = ""; draftText = ""; draftFlag = false; draftKind = .string
    }

    func removeCustom(_ offsets: IndexSet) {
        customKeys.remove(atOffsets: offsets)
        saveCustom()
    }

    func load() async {
        let result = await Task.detached(priority: .userInitiated) {
            Result { try MobileGestaltStore.readCacheExtra() }
        }.value
        let extra: [String: Any]
        switch result {
        case .success(let values): extra = values
        case .failure(let error):
            loaded = false
            alert = L("Couldn't read MobileGestalt: ") + error.localizedDescription
            return
        }
        originalExtra = MobileGestaltStore.originalCacheExtra() ?? extra
        var en: [String: Bool] = [:]
        for g in MGGroup.allCases {
            for t in MobileGestalt.tweaks(in: g) {
                en[t.key] = MobileGestalt.liveEnabled(t, extra: extra)
            }
        }
        enabled = en
        loadedEnabled = en
        var exp: [String: Bool] = [:]
        for k in MGExperimental.keys {
            exp[k.key] = MobileGestalt.liveEnabledRaw(name: k.name, key: k.key, extra: extra)
        }
        expEnabled = exp
        loadedExp = exp
        let code = extra[MobileGestalt.regionCode] as? String ?? ""
        regionID = MobileGestalt.regionPresets.first(where: { $0.code == code })?.id ?? ""
        prodType = extra[MobileGestalt.prodType] as? String ?? ""
        modelNumber = extra[MobileGestalt.modelNumber] as? String ?? ""
        productVersion = extra[MobileGestalt.productVersion] as? String ?? ""
        buildVersion = extra[MobileGestalt.buildVersion] as? String ?? ""
        // Device artwork subtype (ArtworkDeviceSubType, nested in ArtworkTraits).
        if let art = extra[MobileGestalt.artwork] as? [String: Any] {
            loadedArtwork = art
            currentSubtype = (art[MobileGestalt.artworkSubTypeKey] as? NSNumber)?.intValue ?? 0
            hasArtwork = true
        } else {
            loadedArtwork = [:]
            currentSubtype = 0
            hasArtwork = false
        }
        artworkSubtype = currentSubtype
        originalSubtype = ((originalExtra[MobileGestalt.artwork] as? [String: Any])?[MobileGestalt.artworkSubTypeKey] as? NSNumber)?.intValue ?? currentSubtype
        isiPhone = (extra[MobileGestalt.deviceClass] as? String ?? "iPhone").contains("iPhone")
        let hw = extra[MobileGestalt.hwModel] as? String ?? ""
        aiSpoofID = MobileGestalt.aiSpoofPresets.first(where: { !$0.hw.isEmpty && $0.hw == hw })?.id ?? ""
        hasBackup = MobileGestaltStore.hasBackup
        loadCustom()
        loadedIdentity = IdentityFields(region: regionID, product: prodType, model: modelNumber,
                                       ai: aiSpoofID, version: productVersion, build: buildVersion)
        loaded = true
    }

    func apply() async {
        guard !busy else { return }
        busy = true; log = []
        let en = enabled, rid = regionID, pt = prodType, mn = modelNumber
        let identity = loadedIdentity
        let aiID = aiSpoofID, pvIn = productVersion, bvIn = buildVersion
        let subtype = artworkSubtype, curSubtype = currentSubtype
        let artBase = loadedArtwork, haveArt = hasArtwork
        let loaded = loadedEnabled
        let enExp = expEnabled
        let loadedExpSnap = loadedExp
        let original = originalExtra
        let customSnap = customKeys
        let appliedCustom = Set(UserDefaults.standard.stringArray(forKey: Self.customAppliedKey) ?? [])
        let currentCustom = Set(customKeys.compactMap { c -> String? in
            let nm = c.name.trimmingCharacters(in: .whitespaces)
            return (!nm.isEmpty && c.plistValue != nil) ? MobileGestalt.cacheKey(forName: nm) : nil
        })
        let result: Result<Bool, Error> = await Task.detached(priority: .userInitiated) {
            do {
                // Keys still required by any capability the user has enabled.
                var needed: Set<String> = []
                for g in MGGroup.allCases {
                    for t in MobileGestalt.tweaks(in: g) where en[t.key] == true {
                        needed.insert(t.key)
                        needed.formUnion(t.companions)
                    }
                }
                for k in MGExperimental.keys where enExp[k.key] == true { needed.insert(k.key) }

                var set: [String: Any] = [:]
                var remove: Set<String> = []

                // Explicitly turn off a capability that was enabled by the device.
                // Restore companion fields to their original state.
                // This avoids deleting unrelated fields the system still expects.
                for g in MGGroup.allCases {
                    for t in MobileGestalt.tweaks(in: g) {
                        guard loaded[t.key] == true, en[t.key] != true else { continue }
                        for key in [t.key] + t.companions where !needed.contains(key) {
                            if key == t.key, t.key != MobileGestalt.siriOnDevice, t.value is NSNumber {
                                let enabledValue = (t.value as? NSNumber)?.intValue
                                set[key] = NSNumber(value: enabledValue == 0 ? 1 : 0)
                            } else if let originalValue = original[key] {
                                set[key] = originalValue
                            } else {
                                remove.insert(key)
                            }
                        }
                    }
                }

                // Turned-on capabilities. This second pass lets an enabled
                // capability win over a shared companion key.
                for g in MGGroup.allCases {
                    for t in MobileGestalt.tweaks(in: g) where en[t.key] == true && loaded[t.key] != true {
                        set[t.key] = t.value
                        for c in t.companions { set[c] = NSNumber(value: 1) }
                    }
                }
                // Experimental raw keys: enable writes 1; disable restores the
                // original value if the key existed, otherwise removes it.
                for k in MGExperimental.keys {
                    let want = enExp[k.key] == true
                    let was = loadedExpSnap[k.key] == true
                    if want && !was {
                        set[k.key] = NSNumber(value: 1)
                    } else if !want && was && !needed.contains(k.key) {
                        if let orig = original[k.key] { set[k.key] = orig }
                        else { remove.insert(k.key) }
                    }
                }
                // User-defined custom keys: write each typed value; remove ones
                // the user deleted (restore the original value if it existed).
                for c in customSnap {
                    let nm = c.name.trimmingCharacters(in: .whitespaces)
                    guard !nm.isEmpty, let v = c.plistValue else { continue }
                    set[MobileGestalt.cacheKey(forName: nm)] = v
                }
                for ck in appliedCustom where !currentCustom.contains(ck) && set[ck] == nil {
                    if let orig = original[ck] { set[ck] = orig } else { remove.insert(ck) }
                }
                remove.subtract(set.keys)

                // Capabilities the user did not touch are left completely alone.
                // "Keep Current"/"Off" must not delete existing RegionCode,
                // RegionInfo, ProductType or ModelNumber fields.
                if rid != identity.region,
                   let r = MobileGestalt.regionPresets.first(where: { $0.id == rid }), !r.code.isEmpty {
                    set[MobileGestalt.regionCode] = r.code
                    set[MobileGestalt.regionSysconfig] = r.info
                }
                if pt != identity.product, !pt.isEmpty { set[MobileGestalt.prodType] = pt }
                if mn != identity.model, !mn.isEmpty { set[MobileGestalt.modelNumber] = mn }
                // Device artwork subtype: rewrite only ArtworkDeviceSubType inside
                // the existing ArtworkTraits dictionary, preserving its other keys.
                if haveArt, subtype != curSubtype {
                    var art = artBase
                    art[MobileGestalt.artworkSubTypeKey] = NSNumber(value: subtype)
                    set[MobileGestalt.artwork] = art
                }
                // AI device spoof overrides ProductType and adds Hardware/CPU/Regulatory.
                if aiID != identity.ai, aiID.isEmpty {
                    for key in [MobileGestalt.prodType, MobileGestalt.hwModel, MobileGestalt.cpuModel, MobileGestalt.regulatory] {
                        if let value = original[key] { set[key] = value }
                        else { remove.insert(key) }
                    }
                }
                if aiID != identity.ai,
                   let ai = MobileGestalt.aiSpoofPresets.first(where: { $0.id == aiID }), !ai.product.isEmpty {
                    set[MobileGestalt.prodType] = ai.product
                    set[MobileGestalt.hwModel] = ai.hw
                    set[MobileGestalt.cpuModel] = ai.cpu
                    set[MobileGestalt.regulatory] = ai.reg
                }
                let pv = pvIn.trimmingCharacters(in: .whitespaces)
                if pvIn != identity.version, !pv.isEmpty {
                    set[MobileGestalt.productVersion] = pv
                    set[MobileGestalt.humanVersion] = pv
                }
                let bv = bvIn.trimmingCharacters(in: .whitespaces)
                if bvIn != identity.build, !bv.isEmpty { set[MobileGestalt.buildVersion] = bv }
                let ok = try MobileGestaltStore.apply(set: set, remove: remove) { line in
                    SamaeLog.shared.append("[gestalt] " + line)
                }
                return .success(ok)
            } catch {
                return .failure(error)
            }
        }.value
        busy = false
        switch result {
        case .success(true):
            UserDefaults.standard.set(Array(currentCustom), forKey: Self.customAppliedKey)
            alert = L("Applied. Power your device fully off and on to load the change — a respring is not enough.")
        case .success(false):
            alert = L("The change didn't stick. The MobileGestalt cache rejected the write.")
        case .failure(let e):
            alert = L("Couldn't apply: ") + "\(e.localizedDescription)"
        }
        await load()
    }

    func restore() async {
        guard !busy else { return }
        busy = true; log = []
        let result: Result<Bool, Error> = await Task.detached(priority: .userInitiated) {
            do {
                let ok = try MobileGestaltStore.restore { line in
                    SamaeLog.shared.append("[gestalt] " + line)
                }
                return .success(ok)
            } catch {
                return .failure(error)
            }
        }.value
        busy = false
        switch result {
        case .success(true):
            alert = L("Restored to the original values. Power your device fully off and on to load the change.")
        case .success(false):
            alert = L("Restore didn't stick. The MobileGestalt cache rejected the write.")
        case .failure(let e):
            alert = L("Couldn't restore: ") + "\(e.localizedDescription)"
        }
        await load()
    }
}

struct MobileGestaltTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = MGModel()
    @State private var expExpanded = false
    @State private var search = ""

    private var term: String { search.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        let groups = MGGroup.allCases.map { (group: $0, tweaks: filteredTweaks($0)) }
        let expKeys = filteredExpKeys()
        let customKeys = model.customKeys.filter { matches(L("Custom keys"), $0.name) }
        let showCustom = matches(L("Custom keys")) || !customKeys.isEmpty
        let showRegion = matches(L("Region"))
        let showModel = matches(L("Spoof ProductType"), L("Model identifier"), L("Model number"))
        let showArtwork = model.isiPhone && model.hasArtwork && matches(L("Device artwork"), "subtype")
        let showAI = matches(L("AI device spoof"))
        let showVersion = matches(L("Spoof iOS version"), L("Build"), "ProductVersion", "BuildVersion")
        let showBackup = matches(L("Backup"), L("Restore original values"))

        return List {
            // Prominent warning banner — always visible so the user knows a
            // backup is taken and what the risks of editing MobileGestalt are.
            Section {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 10) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.title3).foregroundStyle(.orange)
                        Text(L("Important — read before editing"))
                            .font(.headline)
                    }
                    Text(L("Samae saves an automatic backup of your original values before the very first change, so you can tap Restore any time. A full power-off restart is required for any change to apply — a respring is not enough. Spoofing capabilities your device doesn't really have may cause instability; if that happens, use Restore and restart."))
                        .font(.footnote).foregroundStyle(.secondary)
                    HStack(spacing: 6) {
                        Image(systemName: model.hasBackup ? "checkmark.shield.fill" : "shield")
                            .foregroundStyle(model.hasBackup ? .green : .orange)
                        Text(model.hasBackup
                             ? L("Backup saved — Restore is available.")
                             : L("No backup yet — one will be created automatically on your first Apply."))
                            .font(.footnote)
                    }
                }
                .padding(.vertical, 4)
            }
            .themedCard()

            if !model.loaded {
                Section {
                    Button(L("Retry"), systemImage: "arrow.clockwise") { Task { await model.load() } }
                        .disabled(model.busy)
                }
                .themedCard()
            }

            ForEach(groups, id: \.group) { entry in
                if !entry.tweaks.isEmpty {
                    Section(L(entry.group.rawValue)) {
                        ForEach(entry.tweaks) { tweak in
                            Toggle(isOn: model.binding(for: tweak.key)) {
                                VStack(alignment: .leading, spacing: 2) {
                                    HStack(spacing: 6) {
                                        Text(L(tweak.titleKey))
                                        if tweak.caution {
                                            Image(systemName: "exclamationmark.triangle.fill")
                                                .font(.caption2).foregroundStyle(.orange)
                                        }
                                    }
                                    Text(L(tweak.detailKey))
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                            }
                            .disabled(model.busy || !model.loaded)
                        }
                    }
                    .themedCard()
                }
            }

            if showCustom {
                Section {
                    ForEach(customKeys) { c in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(c.name).font(.callout)
                            Text(verbatim: "\(L(c.kind.label)) \u{00B7} \(customValueLabel(c))")
                                .font(.caption2).foregroundStyle(.secondary)
                        }
                    }
                    .onDelete { offsets in
                        let ids = Set(offsets.map { customKeys[$0].id })
                        let original = model.customKeys.indices.filter { ids.contains(model.customKeys[$0].id) }
                        model.removeCustom(IndexSet(original))
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        TextField(L("Key name (e.g. DeviceSupportsXYZ)"), text: $model.draftName)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                        Picker(L("Value type"), selection: $model.draftKind) {
                            ForEach(MGCustomKey.Kind.allCases) { k in Text(L(k.label)).tag(k) }
                        }
                        .pickerStyle(.segmented)
                        if model.draftKind == .bool {
                            Toggle(L("Value"), isOn: $model.draftFlag)
                        } else {
                            TextField(model.draftKind == .int ? L("Value (number)") : L("Value (text)"),
                                      text: $model.draftText)
                                .keyboardType(model.draftKind == .int ? .numbersAndPunctuation : .default)
                                .autocorrectionDisabled()
                        }
                        Button {
                            model.addCustomKey()
                        } label: {
                            Label(L("Add custom key"), systemImage: "plus.circle.fill")
                        }
                        .disabled(model.draftName.trimmingCharacters(in: .whitespaces).isEmpty
                                  || model.busy || !model.loaded)
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text(L("Custom keys"))
                } footer: {
                    Text(L("Add any MobileGestalt key by its exact name and set a value. Samae hashes the name to its cache key for you. For keys not covered above \u{2014} spoofing capabilities your device doesn\u{2019}t have can cause instability; keep the backup."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if showRegion {
                Section {
                    Picker(L("Region"), selection: $model.regionID) {
                        ForEach(MobileGestalt.regionPresets) { r in
                            Text(L(r.titleKey)).tag(r.id)
                        }
                    }
                    .disabled(model.busy || !model.loaded)
                } header: {
                    Text(L("Region"))
                } footer: {
                    Text(L("Switches RegionCode and RegionInfo. Keep Current leaves it alone.")).font(.footnote)
                }
                .themedCard()
            }

            if showModel {
                Section {
                    Picker(L("Model identifier"), selection: $model.prodType) {
                        Text(L("Off")).tag("")
                        ForEach(MobileGestalt.productTypes, id: \.self) { id in
                            Text(id).tag(id)
                        }
                    }
                    .disabled(model.busy || !model.loaded)
                    Picker(L("Model number"), selection: $model.modelNumber) {
                        ForEach(MobileGestalt.modelNumbers) { m in
                            Text(m.id.isEmpty ? L(m.label) : m.label).tag(m.id)
                        }
                    }
                    .disabled(model.busy || !model.loaded)
                } header: {
                    Text(L("Spoof ProductType"))
                } footer: {
                    Text(L("Reports a different device model identifier and model A-number. Use with care."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if showArtwork {
                Section {
                    Picker(L("Device artwork (subtype)"), selection: $model.artworkSubtype) {
                        Text("\(L("Original")) (\(model.originalSubtype))").tag(model.originalSubtype)
                        if model.currentSubtype != model.originalSubtype,
                           !MobileGestalt.subtypePresets.contains(where: { $0.id == model.currentSubtype }) {
                            Text("\(L("Current")) (\(model.currentSubtype))").tag(model.currentSubtype)
                        }
                        ForEach(MobileGestalt.subtypePresets.filter {
                            $0.minMajor <= ProcessInfo.processInfo.operatingSystemVersion.majorVersion
                                && $0.id != model.originalSubtype
                        }) { p in
                            Text(p.label).tag(p.id)
                        }
                    }
                    .disabled(model.busy || !model.loaded)
                } header: {
                    Text(L("Device artwork"))
                } footer: {
                    Text(L("Spoofs ArtworkDeviceSubType inside the ArtworkTraits dictionary to relocate the Dynamic Island or change the device's artwork. iPhone only. A full power-off restart is required."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if showAI {
                Section {
                    Picker(L("AI device spoof"), selection: $model.aiSpoofID) {
                        ForEach(MobileGestalt.aiSpoofPresets) { p in
                            Text(p.id.isEmpty ? L("Restore device identity") : p.label).tag(p.id)
                        }
                    }
                    .disabled(model.busy || !model.loaded)
                } header: {
                    Text(L("AI device spoof"))
                } footer: {
                    Text(L("Spoofs ProductType, HardwareModel and CPUModel together so Apple Intelligence and Siri checks see a supported device. Can temporarily break Face ID and stability — keep the backup."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if showVersion {
                Section {
                    TextField(L("Marketing version (e.g. 27.2)"), text: $model.productVersion)
                        .disabled(model.busy || !model.loaded)
                    TextField(L("Build (e.g. 24B115)"), text: $model.buildVersion)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .disabled(model.busy || !model.loaded)
                } header: {
                    Text(L("Spoof iOS version"))
                } footer: {
                    Text(L("Writes ProductVersion and BuildVersion into MobileGestalt. Apps and system components will see these values; OTA/update behavior may break. Leave empty to keep current."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if !expKeys.isEmpty {
                Section {
                    DisclosureGroup(isExpanded: expDisclosure) {
                        ForEach(expKeys) { k in
                            Toggle(isOn: model.expBinding(for: k.key)) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(k.name).font(.callout)
                                    Text(verbatim: "iOS \(k.ios) \u{00B7} \(k.key)")
                                        .font(.caption2).foregroundStyle(.secondary)
                                }
                            }
                            .disabled(model.busy || !model.loaded)
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "flask")
                            Text(verbatim: "\(L("Experimental")) \u{00B7} \(expKeys.count)")
                        }
                        .font(.headline)
                    }
                } footer: {
                    Text(L("Every known MobileGestalt capability key from iOS 14 onward. Enabling writes the value 1; disabling restores the original value or removes the key. Most of these are not simple on/off flags \u{2014} spoofing capabilities your device doesn\u{2019}t have can cause instability. Keep the backup and use Restore if needed."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if showBackup {
                Section {
                    if model.hasBackup {
                        Button(role: .destructive) {
                            model.confirmRestore = true
                        } label: {
                            Label(L("Restore original values"), systemImage: "arrow.uturn.backward")
                        }
                        .disabled(model.busy || !model.loaded)
                    } else {
                        Label(L("No backup yet"), systemImage: "externaldrive.badge.xmark")
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text(L("Backup"))
                } footer: {
                    Text(L("A backup of your original MobileGestalt values is saved automatically before the first change. Restore brings them back."))
                        .font(.footnote)
                }
                .themedCard()
            }

            if !term.isEmpty, groups.allSatisfy({ $0.tweaks.isEmpty }), expKeys.isEmpty,
               !showCustom, !showRegion, !showModel, !showArtwork, !showAI, !showVersion, !showBackup {
                ContentUnavailableView.search(text: term)
                    .listRowBackground(Color.clear)
            }
        }
        .samaeSearch(text: $search, prompt: "Search MobileGestalt")
        .navigationTitle(L("MobileGestalt"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Apply")) { Task { await model.apply() } }
                    .fontWeight(.semibold)
                    .disabled(model.busy || !model.loaded)
            }
        }
        .overlay { if model.busy { BusyOverlay(title: L("Applying…"), log: model.log) } }
        .task { await model.load() }
        .alert(L("MobileGestalt"), isPresented: Binding(
            get: { model.alert != nil }, set: { if !$0 { model.alert = nil } }
        )) {
            Button(L("OK")) { model.alert = nil }
        } message: {
            Text(model.alert ?? "")
        }
        .alert(L("Restore original values?"), isPresented: $model.confirmRestore) {
            Button(L("Cancel"), role: .cancel) { }
            Button(L("Restore"), role: .destructive) { Task { await model.restore() } }
        } message: {
            Text(L("This reverts every MobileGestalt change back to how your device was before Samae edited it. A power-off restart is required."))
        }
    }

    private func filteredTweaks(_ group: MGGroup) -> [MGTweak] {
        MobileGestalt.tweaks(in: group).filter {
            matches(L(group.rawValue), L($0.titleKey), L($0.detailKey), $0.key,
                    MobileGestalt.keyNames[$0.key] ?? "")
        }
    }

    private func customValueLabel(_ c: MGCustomKey) -> String {
        switch c.kind {
        case .bool: return c.flag ? L("On") : L("Off")
        default:    return c.text
        }
    }

    // Experimental list stays collapsed by default; a search auto-opens it.
    private var expDisclosure: Binding<Bool> {
        Binding(get: { !term.isEmpty || expExpanded },
                set: { expExpanded = $0 })
    }

    private func filteredExpKeys() -> [MGExpKey] {
        MGExperimental.keys.filter { matches(L("Experimental"), $0.name, $0.key, "iOS " + $0.ios) }
    }

    private func matches(_ fields: String...) -> Bool {
        term.isEmpty || fields.contains { $0.localizedCaseInsensitiveContains(term) }
    }
}
