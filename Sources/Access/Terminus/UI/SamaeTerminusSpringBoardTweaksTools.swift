// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusSpringBoardTweaksTools.swift
//  Samae
//
//  Terminus's 5 App Dock and Hide Labels features, driven through Terminus's
//  SpringBoard RemoteCall engine. Both changes live in SpringBoard's runtime
//  state, so a respring resets them.

import SwiftUI

enum SamaeTerminusSpringBoardTweakKind {
    case fiveAppDock
    case hideLabels

    var title: String {
        switch self {
        case .fiveAppDock: return L("5 App Dock")
        case .hideLabels: return L("Hide Labels")
        }
    }

    var detail: String {
        switch self {
        case .fiveAppDock: return L("Put five icons in the Dock")
        case .hideLabels: return L("Hide the labels under Home Screen icons")
        }
    }

    var icon: String {
        switch self {
        case .fiveAppDock: return "rectangle.bottomthird.inset.filled"
        case .hideLabels: return "eye.slash"
        }
    }

    var applyTitle: String {
        switch self {
        case .fiveAppDock: return L("Apply 5 App Dock")
        case .hideLabels: return L("Hide Labels")
        }
    }

    var busyTitle: String {
        switch self {
        case .fiveAppDock: return L("Applying the 5 App Dock…")
        case .hideLabels: return L("Hiding icon labels…")
        }
    }

    var successMessage: String {
        switch self {
        case .fiveAppDock:
            return L("The Dock now uses five icons.")
        case .hideLabels:
            return L("Home Screen icon labels are hidden.")
        }
    }

    var note: String {
        switch self {
        case .fiveAppDock:
            return L("This changes SpringBoard at runtime. Apply it again after SpringBoard restarts or you respring.")
        case .hideLabels:
            return L("This changes SpringBoard at runtime. Labels return after SpringBoard restarts or you respring; run it again then.")
        }
    }
}

@MainActor
final class SpringBoardTweakModel: ObservableObject {
    let kind: SamaeTerminusSpringBoardTweakKind
    @Published var busy = false
    @Published var alertMessage: String?

    init(kind: SamaeTerminusSpringBoardTweakKind) {
        self.kind = kind
    }

    func apply() async {
        guard !busy else { return }
        busy = true
        let kind = self.kind
        let outcome = await Task.detached(priority: .userInitiated) { () -> (Bool, String) in
            guard SamaeTerminusAccess.ensureAccess() else {
                return (false, SamaeTerminusAccess.statusText.isEmpty
                    ? "Terminus is not active." : SamaeTerminusAccess.statusText)
            }
            var error: NSString?
            let ok: Bool
            switch kind {
            case .fiveAppDock:
                ok = SamaeTerminusSetDockIcons(5, &error)
            case .hideLabels:
                ok = SamaeTerminusHideIconLabels(&error)
            }
            if ok { return (true, kind.successMessage) }
            let message = (error as String?) ?? "SpringBoard did not accept the change."
            return (false, message)
        }.value
        busy = false
        alertMessage = outcome.1
    }
}

struct SamaeTerminusSpringBoardTweakTool: View {
    let kind: SamaeTerminusSpringBoardTweakKind
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model: SpringBoardTweakModel

    init(kind: SamaeTerminusSpringBoardTweakKind) {
        self.kind = kind
        _model = StateObject(wrappedValue: SpringBoardTweakModel(kind: kind))
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: kind.icon, tint: .indigo,
                             title: kind.title, detail: kind.detail)
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            Section(L("Preview")) {
                SpringBoardAppearancePreview(kind: kind)
            }
            .samaeBannerRow()

            Section {
                Button {
                    Task { await model.apply() }
                } label: {
                    Label(kind.applyTitle, systemImage: kind.icon)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
                .disabled(model.busy || !app.isTerminusUser)
            } footer: {
                Text(kind.note)
            }
            .themedCard()
        }
        .navigationTitle(kind.title)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if model.busy { BusyOverlay(title: kind.busyTitle, log: []) }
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
    }
}

struct SamaeTerminusAccessNotice: View {
    let isActive: Bool

    var body: some View {
        if !isActive {
            Section {
                ToolRow(icon: "exclamationmark.triangle.fill", tint: .orange,
                        title: SamaeJailbreak.isJailbreakEdition
                            ? L("Unavailable in Samae JB") : L("Terminus Access"),
                        detail: SamaeJailbreak.isJailbreakEdition
                            ? SamaeJailbreak.terminusOnlyFeatureMessage
                            : L("This tool is available only while Terminus access is active."))
            }
            .themedCard()
        }
    }
}

private struct SpringBoardAppearancePreview: View {
    let kind: SamaeTerminusSpringBoardTweakKind
    @Environment(\.samaeInterfaceSize) private var interfaceSize

    private let symbols = ["phone.fill", "message.fill", "safari.fill", "music.note", "camera.fill"]
    private let colors: [Color] = [.green, .mint, .blue, .pink, .indigo]

    var body: some View {
        let isDock: Bool = {
            switch kind {
            case .fiveAppDock: return true
            case .hideLabels: return false
            }
        }()
        ViewThatFits(in: .horizontal) {
            HStack(spacing: interfaceSize.points(8)) {
                icons(count: isDock ? 5 : 4)
            }
            .fixedSize(horizontal: true, vertical: false)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: interfaceSize.points(42)))], spacing: 8) {
                icons(count: isDock ? 5 : 4)
            }
        }
        .padding(14)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 22))
        .padding(16)
        .frame(maxWidth: .infinity)
        .samaePanel(24)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(kind.title)
    }

    private func icons(count: Int) -> some View {
        ForEach(0..<count, id: \.self) { index in
            SamaeIconBadge(icon: symbols[index], tint: colors[index], size: 42)
        }
    }
}
