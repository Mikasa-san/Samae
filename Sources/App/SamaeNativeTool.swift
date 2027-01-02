// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeNativeTool.swift
//  Opt-in native SpringBoard hook runtime (JinSB 2.6.0), compiled into
//  the Samae app and running on Samae's single Terminus engine.
//

import SwiftUI
import UIKit

private struct SamaeNativeController: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        SamaeNativeRuntimeCreateViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

private struct SamaeNativeHostView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var confirmClose = false

    var body: some View {
        NavigationStack {
            SamaeNativeController()
                .ignoresSafeArea(edges: .bottom)
                .navigationTitle(L("Samae Native"))
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(L("Close")) {
                            if SamaeNativeRuntimeReady() {
                                confirmClose = true
                            } else {
                                dismiss()
                            }
                        }
                    }
                }
                .alert(L("Native hooks are still active"), isPresented: $confirmClose) {
                    Button(L("Close Screen")) { dismiss() }
                    Button(L("Stay"), role: .cancel) {}
                } message: {
                    Text(L("The native runtime cannot remove its SpringBoard hook channel without ending this process. Close Samae from the app switcher to return to Samae's own Terminus mode. Keeping Samae running keeps the native tweaks active."))
                }
        }
    }
}

struct SamaeNativeTool: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var preparing = false
    @State private var showRuntime = false
    @State private var confirmStart = false

    private var supported: Bool { SamaeTerminusAccess.isSupported }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "bolt.fill", tint: .pink,
                             title: L("Samae Native Runtime"),
                             detail: L("Opt-in native SpringBoard hooks and app tweaks on Samae's Terminus engine"))
            }
            .samaeBannerRow()

            if model.isSamaeNativeMode {
                Section {
                    ToolRow(icon: "checkmark.shield.fill", tint: .orange,
                            title: L("Native mode is active"),
                            detail: L("Samae's Terminus engine is released for this run. Atria, MilkyWay, DuoMirror, 2nd, NetHUD, RealActionButton, ClipLog, Themes and the other native tweaks live in the runtime panel. Its Apps tab adds Facebook, YouTube, X and TikTok tweaks."))
                    Button {
                        showRuntime = true
                    } label: {
                        Label(L("Open Samae Native Runtime"), systemImage: "bolt.fill")
                    }
                } header: {
                    Text(L("Active"))
                } footer: {
                    Text(L("Stop Samae from the app switcher to remove the native hooks. Reopening Samae starts in normal mode with Samae's own Terminus route."))
                }
                .themedCard()
            }

            Section {
                Button {
                    confirmStart = true
                } label: {
                    HStack(spacing: 8) {
                        if preparing { ProgressView() }
                        Label(L("Start Native Hook Runtime"), systemImage: "bolt.fill")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SamaeActionStyle(prominent: true))
                .disabled(!supported || preparing || model.isSamaeNativeMode)
            } header: {
                Text(L("Native mode"))
            } footer: {
                if supported {
                    Text(L("This stops Samae's Terminus engine and its SpringBoard sessions before the native runtime's kernel engine and hook channel start. Samae's Terminus tools stay disabled for this app run. Wait for the kernel session to close; then use the runtime's Inject button on its Log tab. After SpringBoard is injected, the Apps tab can inject the Facebook, YouTube, X and TikTok tweaks."))
                } else {
                    Text(L("The native runtime requires iOS 27.0–27.2.1."))
                }
            }
            .themedCard()

            Section {
                Label(L("Experimental: native hook injection can freeze or restart SpringBoard if it fails. Keep Samae running; do not use Samae's respring while native tweaks are active."), systemImage: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
                Label(L("Signing: the IPA must keep the arm64e slice. A signer that converts it to plain arm64 cannot run the native runtime."), systemImage: "signature")
                    .foregroundStyle(.secondary)
                Label(L("Native runtime and tweaks from JinSB by 34306, included with permission: MilkyWay, Atria, DuoMirror, Dock5, NetHUD, 2nd, RealActionButton, ClipLog and Themes, plus the app tweak engine. The built-in app tweaks are in the Apps tab. See Credits."), systemImage: "shippingbox.fill")
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("Important"))
            }
            .themedCard()
        }
        .navigationTitle(L("Samae Native"))
        .themedScreenBackground(themeID)
        .disabled(preparing)
        .fullScreenCover(isPresented: $showRuntime, onDismiss: {
            model.leaveSamaeNativeModeIfIdle()
        }) {
            SamaeNativeHostView()
        }
        .alert(L("Start Samae Native mode?"), isPresented: $confirmStart) {
            Button(L("Start"), role: .destructive) {
                preparing = true
                Task {
                    await model.enterSamaeNativeMode()
                    preparing = false
                    showRuntime = true
                }
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Samae releases its Terminus kernel session first. The native runtime then opens its own engine and installs SpringBoard hooks. This is experimental and stays active until Samae is closed."))
        }
        .onAppear {
            if model.isSamaeNativeMode { SamaeNativeRuntimePrepare() }
        }
    }
}
