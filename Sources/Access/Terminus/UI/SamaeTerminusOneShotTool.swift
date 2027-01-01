// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusOneShotTool.swift
//  Samae
//
//  One-shot SpringBoard tweaks: the one-shot switches, animation speed
//  and Home Layout Extras. Selections are kept in AppStorage and applied as a
//  set in one SpringBoard session. The Terminus Duo worker serves sequential
//  sessions, so a second Apply or Restore can open its own session.

import SwiftUI

@MainActor
final class SamaeTerminusOneShotModel: ObservableObject {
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

    func applyOneShot(
        disableAppLibrary: Bool, disableIconFlyIn: Bool, hideNewAppDots: Bool,
        zeroWakeAnimation: Bool, zeroBacklightFade: Bool, doubleTapToLock: Bool,
        hideDockBackground: Bool, hidePageDots: Bool, hidePageDotsEmpty: Bool,
        disableTodayView: Bool, circleIconsEnabled: Bool, circleIconsRoundness: Int,
        dragEnabled: Bool, dragCoefficient: Double
    ) async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyOneShotTweaks(
                disableAppLibrary, disableIconFlyIn, hideNewAppDots,
                zeroWakeAnimation, zeroBacklightFade, doubleTapToLock,
                hideDockBackground, hidePageDots, hidePageDotsEmpty,
                disableTodayView, circleIconsEnabled, circleIconsRoundness,
                dragEnabled, dragCoefficient, &error)
            return ok
                ? (true, L("One-shot tweaks applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept the tweaks.")
        }
    }

    func undoOneShot() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusUndoOneShotTweaks(&error)
            return ok
                ? (true, L("One-shot tweaks restored."))
                : (false, (error as String?) ?? "SpringBoard did not restore the tweaks.")
        }
    }

    func saveIconLayoutBackup() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusIconLayoutBackupSaveAndWatch(&error)
            return ok
                ? (true, L("Icon layout saved. It will save again when an app opens or the device locks."))
                : (false, (error as String?) ?? "SpringBoard did not save the icon layout.")
        }
    }

    func restoreIconLayoutBackup() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusIconLayoutBackupRestore(&error)
            return ok
                ? (true, L("Saved icon layout restored."))
                : (false, (error as String?) ?? "SpringBoard did not restore the icon layout.")
        }
    }

    func restorePreviousIconLayoutBackup() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusIconLayoutBackupRestorePrevious(&error)
            return ok
                ? (true, L("Icon layout from before the last restore is back."))
                : (false, (error as String?) ?? "SpringBoard did not restore the previous layout.")
        }
    }

    func stopIconLayoutBackup() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusIconLayoutBackupStop(&error)
            return ok
                ? (true, L("Icon layout saving stopped. The saved files stay."))
                : (false, (error as String?) ?? "SpringBoard did not stop saving the icon layout.")
        }
    }

    func applyLayout(
        homeExtraLeft: Int, homeExtraRight: Int, homeExtraTop: Int,
        homeExtraBottom: Int, dockExtraLeft: Int, dockExtraRight: Int,
        homeScalePercent: Int, dockScalePercent: Int
    ) async -> Bool {
        // The layout code reads UIScreen and UIDevice; upstream requires this on
        // the main thread before the SpringBoard-side resize starts.
        SamaeTerminusPrepareLayoutExtras()
        return await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusApplyLayoutExtras(
                Double(homeExtraLeft), Double(homeExtraRight),
                Double(homeExtraTop), Double(homeExtraBottom),
                Double(dockExtraLeft), Double(dockExtraRight),
                Double(homeScalePercent) / 100.0,
                Double(dockScalePercent) / 100.0, &error)
            return ok
                ? (true, L("Home layout extras applied."))
                : (false, (error as String?) ?? "SpringBoard did not accept the layout.")
        }
    }

    func restoreLayout() async -> Bool {
        await run {
            if let errorText = self.ensureTerminus() { return (false, errorText) }
            var error: NSString?
            let ok = SamaeTerminusRestoreLayoutExtras(&error)
            return ok
                ? (true, L("Home layout restored."))
                : (false, (error as String?) ?? "SpringBoard did not restore the layout.")
        }
    }
}

struct SamaeTerminusOneShotTool: View {
    @EnvironmentObject private var app: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @StateObject private var model = SamaeTerminusOneShotModel()

    @AppStorage("Samae.oneShot.disableAppLibrary") private var disableAppLibrary = false
    @AppStorage("Samae.oneShot.disableIconFlyIn") private var disableIconFlyIn = false
    @AppStorage("Samae.oneShot.hideNewAppDots") private var hideNewAppDots = false
    @AppStorage("Samae.oneShot.zeroWakeAnimation") private var zeroWakeAnimation = false
    @AppStorage("Samae.oneShot.zeroBacklightFade") private var zeroBacklightFade = false
    @AppStorage("Samae.oneShot.doubleTapToLock") private var doubleTapToLock = false
    @AppStorage("Samae.oneShot.hideDockBackground") private var hideDockBackground = false
    @AppStorage("Samae.oneShot.hidePageDots") private var hidePageDots = false
    @AppStorage("Samae.oneShot.hidePageDotsEmpty") private var hidePageDotsEmpty = false
    @AppStorage("Samae.oneShot.disableTodayView") private var disableTodayView = false
    @AppStorage("Samae.oneShot.circleIconsEnabled") private var circleIconsEnabled = false
    @AppStorage("Samae.oneShot.circleIconsRoundness") private var circleIconsRoundness = 100
    @AppStorage("Samae.oneShot.dragEnabled") private var dragEnabled = false
    @AppStorage("Samae.oneShot.dragCoefficient") private var dragCoefficient = 0.5

    @AppStorage("Samae.oneShot.homeExtraLeft") private var homeExtraLeft = 0
    @AppStorage("Samae.oneShot.homeExtraRight") private var homeExtraRight = 0
    @AppStorage("Samae.oneShot.homeExtraTop") private var homeExtraTop = 0
    @AppStorage("Samae.oneShot.homeExtraBottom") private var homeExtraBottom = 0
    @AppStorage("Samae.oneShot.dockExtraLeft") private var dockExtraLeft = 0
    @AppStorage("Samae.oneShot.dockExtraRight") private var dockExtraRight = 0
    @AppStorage("Samae.oneShot.homeScalePercent") private var homeScalePercent = 100
    @AppStorage("Samae.oneShot.dockScalePercent") private var dockScalePercent = 100
    @State private var confirmIconLayoutRestore = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "wand.and.stars", tint: .orange,
                             title: L("One-Shot Tweaks"),
                             detail: L("App Library, dots, wake, layout and animation speed"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: app.isTerminusUser)

            if !model.status.isEmpty {
                Section {
                    ToolRow(icon: "info.circle", tint: .orange,
                            title: L("Status"), detail: model.status)
                }
                .themedCard()
            }

            Section {
                Toggle(L("Disable App Library"), isOn: $disableAppLibrary)
                Toggle(L("Disable Icon Fly-In"), isOn: $disableIconFlyIn)
                Toggle(L("Hide New App Dots"), isOn: $hideNewAppDots)
                Toggle(L("Hide Dock Background"), isOn: $hideDockBackground)
                Toggle(L("Hide Page Dots"), isOn: $hidePageDots)
                if hidePageDots {
                    Toggle(L("Keep the empty page slider"), isOn: $hidePageDotsEmpty)
                }
                Toggle(L("Disable Today View"), isOn: $disableTodayView)
                Toggle(L("Circle Icons"), isOn: $circleIconsEnabled)
                if circleIconsEnabled {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(L("Roundness"))
                            Spacer()
                            Text("\(circleIconsRoundness)%")
                                .monospacedDigit()
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: Binding(
                            get: { Double(circleIconsRoundness) },
                            set: { circleIconsRoundness = Int($0) }
                        ), in: 60...100, step: 5)
                    }
                    Text(L("100% is a full circle; 60% is only slightly rounder than the usual icon shape."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Toggle(L("Zero Wake Animation"), isOn: $zeroWakeAnimation)
                Toggle(L("Zero Backlight Fade"), isOn: $zeroBacklightFade)
                Toggle(L("Double-Tap to Lock"), isOn: $doubleTapToLock)
                Toggle(L("Drag Coefficient"), isOn: $dragEnabled)
                if dragEnabled {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(L("Animation speed"))
                            Spacer()
                            Text(String(format: "%.2f", dragCoefficient))
                                .monospacedDigit()
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $dragCoefficient, in: 0.01...2.0, step: 0.01)
                    }
                    Text(L("1.00 is stock speed; 0.50 is about twice as fast."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Button {
                    Task {
                        _ = await model.applyOneShot(
                            disableAppLibrary: disableAppLibrary,
                            disableIconFlyIn: disableIconFlyIn,
                            hideNewAppDots: hideNewAppDots,
                            zeroWakeAnimation: zeroWakeAnimation,
                            zeroBacklightFade: zeroBacklightFade,
                            doubleTapToLock: doubleTapToLock,
                            hideDockBackground: hideDockBackground,
                            hidePageDots: hidePageDots,
                            hidePageDotsEmpty: hidePageDotsEmpty,
                            disableTodayView: disableTodayView,
                            circleIconsEnabled: circleIconsEnabled,
                            circleIconsRoundness: circleIconsRoundness,
                            dragEnabled: dragEnabled,
                            dragCoefficient: dragCoefficient)
                    }
                } label: {
                    Label(L("Apply Selected Tweaks"), systemImage: "wand.and.stars")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("SpringBoard One-Shots"))
            } footer: {
                Text(SamaeTerminusSessionReuseSupported()
                     ? L("Applied to SpringBoard for this session; a respring resets them. You can apply again or restore without reopening Samae.")
                     : L("Applied to SpringBoard for this session; a respring resets them. This A13 build allows one SpringBoard session per Samae launch, so reopen Samae before another Apply or Restore."))
            }
            .themedCard()

            Section {
                Button(role: .destructive) {
                    Task { _ = await model.undoOneShot() }
                } label: {
                    Label(L("Restore One-Shot Tweaks"), systemImage: "arrow.uturn.backward")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } footer: {
                Text(L("Puts back every one-shot tweak that is still held in SpringBoard."))
            }
            .themedCard()

            Section {
                Button {
                    Task { _ = await model.saveIconLayoutBackup() }
                } label: {
                    Label(L("Save Layout and Keep Saving"), systemImage: "square.and.arrow.down.on.square")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    confirmIconLayoutRestore = true
                } label: {
                    Label(L("Restore Saved Layout"), systemImage: "arrow.uturn.backward.circle")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button {
                    Task { _ = await model.restorePreviousIconLayoutBackup() }
                } label: {
                    Label(L("Restore Layout From Before the Last Restore"), systemImage: "clock.arrow.circlepath")
                }
                .disabled(model.busy || !app.isTerminusUser)
                Button(role: .destructive) {
                    Task { _ = await model.stopIconLayoutBackup() }
                } label: {
                    Label(L("Stop Saving Layout"), systemImage: "stop.circle")
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("Icon Layout Backup"))
            } footer: {
                Text(L("SpringBoard saves the Home Screen layout to Samae's file when an app opens or the device locks, even if Samae is closed. After a respring or restart, restore the saved layout before applying anything else. The current layout is saved before a restore so it can be brought back. Saving stops after a respring or restart."))
            }
            .themedCard()

            Section {
                Stepper(value: $homeExtraLeft, in: -40...300) {
                    LabeledContent(L("Home extra left"), value: "\(homeExtraLeft) pt")
                }
                Stepper(value: $homeExtraRight, in: -40...300) {
                    LabeledContent(L("Home extra right"), value: "\(homeExtraRight) pt")
                }
                Stepper(value: $homeExtraTop, in: -40...400) {
                    LabeledContent(L("Home extra top"), value: "\(homeExtraTop) pt")
                }
                Stepper(value: $homeExtraBottom, in: -40...400) {
                    LabeledContent(L("Home extra bottom"), value: "\(homeExtraBottom) pt")
                }
                Stepper(value: $dockExtraLeft, in: 0...200) {
                    LabeledContent(L("Dock extra left"), value: "\(dockExtraLeft) pt")
                }
                Stepper(value: $dockExtraRight, in: 0...200) {
                    LabeledContent(L("Dock extra right"), value: "\(dockExtraRight) pt")
                }
                Stepper(value: $homeScalePercent, in: 25...250) {
                    LabeledContent(L("Home icon scale"), value: "\(homeScalePercent)%")
                }
                Stepper(value: $dockScalePercent, in: 25...250) {
                    LabeledContent(L("Dock icon scale"), value: "\(dockScalePercent)%")
                }
                HStack {
                    Button {
                        Task {
                            _ = await model.applyLayout(
                                homeExtraLeft: homeExtraLeft, homeExtraRight: homeExtraRight,
                                homeExtraTop: homeExtraTop, homeExtraBottom: homeExtraBottom,
                                dockExtraLeft: dockExtraLeft, dockExtraRight: dockExtraRight,
                                homeScalePercent: homeScalePercent,
                                dockScalePercent: dockScalePercent)
                        }
                    } label: {
                        Label(L("Apply Layout"), systemImage: "square.dashed.inset.filled")
                    }
                    Spacer()
                    Button(role: .destructive) {
                        Task { _ = await model.restoreLayout() }
                    } label: {
                        Label(L("Restore"), systemImage: "arrow.uturn.backward")
                    }
                }
                .disabled(model.busy || !app.isTerminusUser)
            } header: {
                Text(L("Home Layout Extras"))
            } footer: {
                Text(L("Adds padding around the Home Screen and Dock and scales icons. Negative Home extra values move icons toward the edge; they stop before leaving the screen. A respring restores the stock layout. If Circle Icons is on, apply it again after changing the layout."))
            }
            .themedCard()
        }
        .navigationTitle(L("One-Shot Tweaks"))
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
        .alert(L("Restore saved icon layout?"), isPresented: $confirmIconLayoutRestore) {
            Button(L("Restore"), role: .destructive) {
                Task { _ = await model.restoreIconLayoutBackup() }
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("The current layout is saved first, so Restore Layout From Before the Last Restore can bring it back."))
        }
    }
}
