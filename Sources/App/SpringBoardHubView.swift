// SPDX-License-Identifier: GPL-3.0-only
//
//  SpringBoardHubView.swift
//  Samae
//
//  The SpringBoard tools used to be eight adjacent Tools rows plus a separate
//  Terminus Maintenance group. They now live here, sorted by what they change.
//

import SwiftUI

struct SpringBoardHubView: View {
    @EnvironmentObject private var model: AppModel
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    var body: some View {
        List {
            Section {
                SamaeTabHero(
                    icon: "square.stack.3d.up.fill", tint: .indigo,
                    title: L("SpringBoard Tweaks"),
                    detail: L("Home Screen, clock and overlays, effects and device behavior"))
            }
            .samaeBannerRow()

            SamaeTerminusAccessNotice(isActive: model.isTerminusUser)

            Section {
                NavigationLink {
                    SamaeTerminusSpringBoardTweakTool(kind: .fiveAppDock)
                } label: {
                    ToolRow(icon: "rectangle.bottomthird.inset.filled", tint: .blue,
                            title: L("5 App Dock"), detail: L("Put five icons in the Dock"))
                }
                NavigationLink {
                    SamaeTerminusSpringBoardTweakTool(kind: .hideLabels)
                } label: {
                    ToolRow(icon: "eye.slash", tint: .pink,
                            title: L("Hide Labels"), detail: L("Hide the labels under Home Screen icons"))
                }
                NavigationLink {
                    SamaeTerminusOneShotTool()
                } label: {
                    ToolRow(icon: "wand.and.stars", tint: .orange,
                            title: L("One-Shot Tweaks"),
                            detail: L("App Library, dots, wake, layout and animation speed"))
                }
            } header: {
                Text(L("Home Screen"))
            }
            .themedCard()

            Section {
                NavigationLink {
                    SamaeTerminusRemoteTweaksTool()
                } label: {
                    ToolRow(icon: "wrench.and.screwdriver.fill", tint: .indigo,
                            title: L("Terminus Remote Tweaks"),
                            detail: L("Clock format, grid, rotation and HUD"))
                }
                NavigationLink {
                    SamaeTerminusExtrasTool()
                } label: {
                    ToolRow(icon: "square.stack.3d.up.fill", tint: .teal,
                            title: L("Terminus Extras"),
                            detail: L("SBCustomizer, StatBar, NSBar, NiceBar and Home Bar"))
                }
                NavigationLink {
                    SamaeTerminusLiveTweaksTool()
                } label: {
                    ToolRow(icon: "bolt.horizontal.circle.fill", tint: .green,
                            title: L("Live Tweaks"),
                            detail: L("Keep StatBar, NSBar and NiceBar updating"))
                }
            } header: {
                Text(L("Clock, Grid & Overlays"))
            } footer: {
                Text(L("These overlays are runtime changes; refreshing SpringBoard or restarting removes them."))
            }
            .themedCard()

            Section {
                NavigationLink {
                    SamaeTerminusCylinderTool()
                } label: {
                    ToolRow(icon: "cube.transparent", tint: .purple,
                            title: L("Cylinder"),
                            detail: L("3D Home Screen page effects"))
                }
            } header: {
                Text(L("Effects"))
            }
            .themedCard()

            Section {
                NavigationLink {
                    SamaeTerminusDeviceTweaksTool()
                } label: {
                    ToolRow(icon: "antenna.radiowaves.left.and.right", tint: .green,
                            title: L("Device Tweaks"),
                            detail: L("CarPlay, Powercuff, Carrier Alias and FastLockX Lite"))
                }
                NavigationLink {
                    SamaeDaemonManagerTool()
                } label: {
                    ToolRow(icon: "gearshape.2.fill", tint: .indigo,
                            title: L("Daemon Manager"),
                            detail: L("Choose which launchd services start after a restart"))
                }
            } header: {
                Text(L("Device & Services"))
            }
            .themedCard()
        }
        .navigationTitle(L("SpringBoard Tweaks"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
    }
}
