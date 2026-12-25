//
//  VaultView.swift
//  Samae
//
//  Visual .tendies Wallpaper Vault with multi-select batch apply (safe descriptor cap),
//  X-Ray inspection and share export.
//

import SwiftUI
import UIKit

struct VaultView: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var localization = SamaeLocalization.shared
    @ObservedObject private var vault = TendiesVaultStore.shared
    @ObservedObject private var bridge = PosterBoardBridge.shared

    @State private var inspectingItem: TendiesVaultItem?
    @State private var showHighCountConfirm = false
    @State private var pendingDeletion: [TendiesVaultItem] = []

    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    @State private var showOpenPB = false

    private var selectedItems: [TendiesVaultItem] {
        vault.items.filter(\.isSelected)
    }

    private var selectedDescriptorCount: Int {
        selectedItems.reduce(0) { $0 + max(1, $1.resolvedDescriptorEntries.count) }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                SamaeTabHero(icon: "sparkles.rectangle.stack.fill", tint: .purple,
                             title: L("Vault"), detail: L("Preview, share, and apply your saved wallpaper packs."))
                if vault.items.isEmpty {
                    emptyVaultState
                } else {
                    LazyVGrid(columns: [
                        GridItem(.adaptive(minimum: dynamicTypeSize.isAccessibilitySize ? 270 : 158), spacing: 14)
                    ], spacing: 14) {
                        ForEach(vault.items) { item in
                            vaultCard(for: item)
                        }
                    }
                }
            }
            .padding(16)
        }
        .safeAreaInset(edge: .bottom) {
            if !vault.items.isEmpty { batchApplyBar }
        }
        .themedScreenBackground(themeID)
        .navigationTitle(L("Tendies Vault"))
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                if !vault.items.isEmpty {
                    Button {
                        let allSelected = vault.items.allSatisfy(\.isSelected)
                        for idx in vault.items.indices {
                            vault.items[idx].isSelected = !allSelected
                        }
                        vault.saveCatalog()
                        SamaeHaptics.selection()
                    } label: {
                        Text(vault.items.allSatisfy(\.isSelected)
                             ? L("Deselect All")
                             : L("Select All"))
                            .font(.subheadline.weight(.medium))
                    }
                }
            }
        }
        .sheet(item: $inspectingItem) { item in
            TendiesDetailSheet(item: item)
        }
        .confirmationDialog(L("Delete selected wallpapers?"), isPresented: Binding(
            get: { !pendingDeletion.isEmpty }, set: { if !$0 { pendingDeletion = [] } }
        ), titleVisibility: .visible, presenting: pendingDeletion) { items in
            Button(String(format: L("Delete %d wallpaper(s)"), items.count), role: .destructive) {
                let failures = vault.delete(items)
                pendingDeletion = []
                if !failures.isEmpty {
                    showOpenPB = false
                    alertTitle = L("Some wallpapers couldn’t be deleted")
                    alertMessage = failures.joined(separator: "\n")
                    showAlert = true
                }
            }
            Button(L("Cancel"), role: .cancel) { pendingDeletion = [] }
        } message: { _ in
            Text(L("This removes the saved packs from Vault. Installed wallpapers can be managed in Installed."))
        }
        .alert(L("Many Wallpapers Selected"), isPresented: $showHighCountConfirm) {
            Button(L("Cancel"), role: .cancel) {}
            Button(L("Apply Anyway (\(selectedDescriptorCount))")) {
                executeBatchApply()
            }
        } message: {
            Text(L("Injecting more than 5 animated descriptors at once may slow down PosterBoard gallery loading. Proceed?"))
        }
        .alert(alertTitle, isPresented: $showAlert) {
            if showOpenPB {
                Button(L("Respring Now to Reload (Recommended)")) {
                    bridge.triggerRespring()
                }
                Button(L("Open PosterBoard (Swipe Up to Close)")) {
                    SamaeShare.openPosterBoardApp()
                }
            }
            Button(L("Later"), role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Subviews

    private var emptyVaultState: some View {
        VStack(spacing: 12) {
            Text(L("Your Tendies Vault Is Empty"))
                .font(.headline)
            Text(L("Create a wallpaper in Studio or send a pack here from Import to preview, share, or apply it."))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button {
                seedSampleIntoVault()
            } label: {
                Label(L("Load 6 Landscape Presets"), systemImage: "wand.and.stars")
            }
            .buttonStyle(SamaeActionStyle())
        }
        .padding(18)
        .frame(maxWidth: .infinity)
        .samaePanel()
    }

    private func vaultCard(for item: TendiesVaultItem) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                Group {
                    if let thumb = vault.thumbnailImage(for: item) {
                        Color.clear
                            .frame(maxWidth: .infinity)
                            .frame(height: 238)
                            .overlay {
                                Image(uiImage: thumb)
                                    .resizable()
                                    .scaledToFill()
                            }
                            .clipped()
                    } else {
                        LinearGradient(
                            colors: [Color(red: 0.18, green: 0.20, blue: 0.44), Color(red: 0.42, green: 0.22, blue: 0.58)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .overlay(
                            Image(systemName: item.kind.symbol)
                                .font(.largeTitle)
                                .foregroundStyle(.white.opacity(0.8))
                        )
                    }
                }
                .frame(height: 238)
                .frame(maxWidth: .infinity)
                .clipped()
                .overlay(alignment: .bottomLeading) {
                    HStack(spacing: 4) {
                        Image(systemName: item.kind.symbol)
                            .font(.system(size: 10, weight: .bold))
                        Text(item.kind.badgeText)
                            .font(.system(size: 10, weight: .bold))
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.ultraThinMaterial, in: Capsule())
                    .padding(8)
                }

                // Selection Checkbox Pill
                Button {
                    vault.toggleSelection(for: item.id)
                    SamaeHaptics.selection()
                } label: {
                    Image(systemName: item.isSelected ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 23, weight: .semibold))
                        .foregroundStyle(item.isSelected ? Color.accentColor : .white)
                        .background(Circle().fill(item.isSelected ? Color.white : Color.black.opacity(0.32)))
                        .padding(8)
                }
                .buttonStyle(SamaeTapButtonStyle())
            }
            .frame(height: 238)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .clipped()
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .onTapGesture {
                inspectingItem = item
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(item.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(2)
                Text(item.subtitleSummary)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 4)
        }
        .padding(8)
        .samaePanel(20)
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(item.isSelected ? Color.accentColor.opacity(0.85) : .clear, lineWidth: 2)
                .allowsHitTesting(false)
        }
        .contextMenu {
            Button {
                inspectingItem = item
            } label: {
                Label(L("X-Ray Inspect"), systemImage: "cpu")
            }

            Button {
                let res = bridge.applyTendiesItems([item])
                presentApplyOutcome(
                    res,
                    count: max(1, item.resolvedDescriptorEntries.count),
                    destinationHint: PosterBoardBridge.galleryDestinationHint(for: [item])
                )
            } label: {
                Label(L("Apply to Lock Screen"), systemImage: "iphone.and.arrow.forward")
            }

            Button {
                if let url = try? vault.exportTendiesFile(for: item) {
                    SamaeShare.presentShareSheet(for: url)
                }
            } label: {
                Label(L("Export & Share .tendies"), systemImage: "square.and.arrow.up")
            }

            Divider()

            Button(role: .destructive) {
                vault.delete(item)
                SamaeHaptics.impact(.medium)
            } label: {
                Label(L("Delete"), systemImage: "trash")
            }
        }
    }

    private var batchApplyBar: some View {
        let tooMany = selectedDescriptorCount > 15
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 10))
            : AnyLayout(HStackLayout(spacing: 12))
        return layout {
            VStack(alignment: .leading, spacing: 2) {
                Text(L("\(selectedItems.count) selected (\(selectedDescriptorCount) descriptors)"))
                    .font(.subheadline.bold())
                Text(tooMany
                     ? L("Exceeds 15-descriptor safety limit")
                     : L("Ready for 1-tap PosterBoard injection"))
                    .font(.caption)
                    .foregroundStyle(tooMany ? .red : .secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button(role: .destructive) {
                pendingDeletion = selectedItems
            } label: {
                Label(L("Delete Selected"), systemImage: "trash")
                    .labelStyle(.iconOnly)
            }
            .buttonStyle(SamaeActionStyle())
            .disabled(selectedItems.isEmpty)

            Button {
                if selectedDescriptorCount > 5 {
                    showHighCountConfirm = true
                } else {
                    executeBatchApply()
                }
            } label: {
                Text(L("Apply Selected"))
            }
            .buttonStyle(SamaeActionStyle(prominent: true))
            .disabled(selectedItems.isEmpty || tooMany)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .samaePanel(20)
        .padding(.horizontal, 14)
        .padding(.bottom, 10)
    }

    // MARK: - Actions

    private func executeBatchApply() {
        let res = bridge.applyTendiesItems(selectedItems)
        presentApplyOutcome(
            res,
            count: selectedDescriptorCount,
            destinationHint: PosterBoardBridge.galleryDestinationHint(for: selectedItems)
        )
    }

    private func presentApplyOutcome(_ res: (Bool, String), count: Int, destinationHint: String) {
        if res.0 {
            SamaeHaptics.notify(.success)
            showOpenPB = true
            alertTitle = L("Applied \(count) Wallpaper(s)")
            alertMessage = L("Injected into PosterBoard (\(destinationHint)). Tap 'Respring Now' (or swipe away PosterBoard), then long-press Lock Screen -> '+' to pick it.")
            showAlert = true
        } else {
            SamaeHaptics.notify(.error)
            showOpenPB = false
            alertTitle = L("Apply Failed")
            alertMessage = res.1
            showAlert = true
        }
    }

    private func seedSampleIntoVault() {
        for demo in SampleArtGenerator.allDemos.reversed() {
            if vault.items.contains(where: { $0.title == demo.title }) { continue }
            let imgs = demo.buildImages()
            let spec = MorphCompileSpec(
                title: demo.title,
                lockImage: imgs.lock,
                unlockImage: imgs.unlock,
                customSleepImage: nil,
                lockSubjectCutout: imgs.lockCutout,
                unlockSubjectCutout: imgs.unlockCutout,
                preset: demo.recommendedPreset,
                durationSeconds: 0.75,
                springBounce: 0.30,
                particlePreset: demo.recommendedParticles
            )
            _ = try? vault.createMorphPackage(spec: spec)
        }
        SamaeHaptics.notify(.success)
    }
}
