//
//  InstalledWallpapersView.swift
//  Samae
//
//  Visual system Lock Screen wallpaper manager backed by SystemPosterStore.
//

import SwiftUI
import UIKit

struct InstalledWallpapersView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @Environment(\.dynamicTypeSize) private var typeSize
    @ObservedObject private var store = SystemPosterStore.shared

    @State private var selectedSlot: SamaePosterSlot = .galleryTemplate
    @State private var onlySamaeInjected = false
    @State private var isSelecting = false
    @State private var openedPosterID: String?
    @State private var selectedIDs: Set<String> = []
    @State private var pendingDeleteTargets: [SystemPosterRecord] = []
    @State private var showDeleteConfirm = false
    @State private var showRespringAlert = false
    @State private var lastDeletedCount = 0
    @State private var errorAlertMessage: String?

    private var slotItems: [SystemPosterRecord] {
        store.records.filter { $0.slot == selectedSlot }
    }

    private var filteredItems: [SystemPosterRecord] {
        onlySamaeInjected ? slotItems.filter(\.isSamaeOrigin) : slotItems
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if !isSelecting {
                    SamaeTabHero(icon: "photo.stack.fill", tint: .indigo, title: L("Installed Wallpapers"),
                                 detail: L("Browse the gallery and your saved Lock Screens."))
                }
                filters
                installedContent
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .navigationDestination(item: $openedPosterID) { id in
            if let poster = store.records.first(where: { $0.id == id }) {
                WallpaperSnapshotView(poster: poster)
            } else {
                ContentUnavailableView(L("Wallpaper unavailable"), systemImage: "photo.stack")
            }
        }
        .themedScreenBackground(themeID)
        .navigationTitle(L("Installed Wallpapers"))
        .refreshable { await store.refresh() }
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    Task { await store.refresh() }
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
                .accessibilityLabel(L("Refresh"))
                .disabled(store.isScanning || store.isRemoving)

                Button(isSelecting ? L("Done") : L("Select")) {
                    withAnimation(.easeInOut(duration: 0.18)) {
                        isSelecting.toggle()
                        if !isSelecting {
                            selectedIDs.removeAll()
                        }
                    }
                }
                .disabled((!isSelecting && filteredItems.isEmpty) || store.isRemoving)
            }
        }
        .safeAreaInset(edge: .bottom) {
            if isSelecting {
                batchSelectionBar
            }
        }
        .overlay {
            if store.isRemoving {
                ZStack {
                    Color.black.opacity(0.28).ignoresSafeArea()
                    VStack(spacing: 12) {
                        ProgressView()
                            .controlSize(.large)
                        Text(L("Removing wallpapers…"))
                            .font(.subheadline.weight(.semibold))
                    }
                    .padding(24)
                    .background(.ultraThickMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
        }
        .confirmationDialog(
            L("Remove selected wallpapers?"),
            isPresented: $showDeleteConfirm,
            titleVisibility: .visible
        ) {
            Button(
                L("Remove (\(pendingDeleteTargets.count))"),
                role: .destructive
            ) {
                let targets = pendingDeleteTargets
                pendingDeleteTargets = []
                Task { await executeDelete(targets) }
            }
            Button(L("Cancel"), role: .cancel) {
                pendingDeleteTargets = []
            }
        } message: {
            Text(L("Removes the selected wallpapers from this device."))
        }
        .alert(L("Removed"), isPresented: $showRespringAlert) {
            Button(L("Respring Now")) {
                PosterBoardBridge.shared.triggerRespring()
            }
            Button(L("Open PosterBoard")) {
                SamaeShare.openPosterBoardApp()
            }
            Button(L("Later"), role: .cancel) {}
        } message: {
            Text(String(format: L("Removed %d wallpapers. Refresh SpringBoard to update the gallery."), lastDeletedCount))
        }
        .alert(L("Action Failed"), isPresented: Binding(
            get: { errorAlertMessage != nil },
            set: { if !$0 { errorAlertMessage = nil } }
        )) {
            Button(L("OK"), role: .cancel) {}
        } message: {
            Text(errorAlertMessage ?? "")
        }
        .task {
            if store.records.isEmpty {
                await store.refresh()
            }
        }
    }

    private var filters: some View {
        VStack(alignment: .leading, spacing: 12) {
            Picker(L("Collection"), selection: $selectedSlot) {
                ForEach(SamaePosterSlot.allCases) { slot in
                    let count = store.records.filter { $0.slot == slot }.count
                    Text("\(slot.shortLabel) (\(count))").tag(slot)
                }
            }
            .pickerStyle(.segmented)
            Divider()
            Toggle(L("Samae wallpapers only"), isOn: $onlySamaeInjected)
            if isSelecting && !filteredItems.isEmpty {
                let visibleIDs = Set(filteredItems.map(\.id))
                let allSelected = visibleIDs.isSubset(of: selectedIDs)
                Button(allSelected ? L("Deselect Visible") : L("Select All Visible")) {
                    if allSelected {
                        selectedIDs.subtract(visibleIDs)
                    } else {
                        selectedIDs.formUnion(visibleIDs)
                    }
                    SamaeHaptics.selection()
                }
            }
        }
        .padding(16)
        .samaePanel()
    }

    @ViewBuilder
    private var installedContent: some View {
        if store.isScanning && store.records.isEmpty {
            ProgressView(L("Scanning installed wallpapers…"))
                .frame(maxWidth: .infinity)
        } else if let err = store.lastError, filteredItems.isEmpty {
            ContentUnavailableView {
                Label(L("Couldn’t Load Installed Wallpapers"), systemImage: "exclamationmark.shield")
            } description: {
                Text(err)
            } actions: {
                Button(L("Retry Scan"), systemImage: "arrow.clockwise") {
                    Task { await store.refresh() }
                }
                .buttonStyle(SamaeActionStyle())
            }
        } else if store.records.isEmpty {
            ContentUnavailableView(L("No Installed Wallpapers"), systemImage: "photo.stack",
                                   description: Text(L("Pull down to refresh.")))
        } else if filteredItems.isEmpty {
            ContentUnavailableView(L("No Wallpapers Match Filter"), systemImage: "photo.stack",
                                   description: Text(L("Choose a different collection or turn off the Samae filter.")))
        } else {
            if let error = store.lastError {
                Text(error).font(.footnote).foregroundStyle(.orange)
            }
            Text(String(format: L("%d wallpapers"), filteredItems.count))
                .font(.headline)
                .foregroundStyle(.secondary)
                .accessibilityAddTraits(.isHeader)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: typeSize.isAccessibilitySize ? 260 : 140), spacing: 12)],
                      spacing: 12) {
                ForEach(filteredItems) { poster in
                    posterCard(poster)
                }
            }
        }
    }

    @ViewBuilder
    private func posterCard(_ poster: SystemPosterRecord) -> some View {
        if isSelecting {
            let selected = selectedIDs.contains(poster.id)
            Button {
                SamaeHaptics.selection()
                if selected {
                    selectedIDs.remove(poster.id)
                } else {
                    selectedIDs.insert(poster.id)
                }
            } label: {
                posterTile(poster, selected: selected)
            }
            .buttonStyle(.plain)
            .accessibilityAddTraits(selected ? .isSelected : [])
        } else {
            Button {
                openedPosterID = poster.id
            } label: {
                posterTile(poster, selected: false)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("wallpaper-card-" + poster.id)
            .contextMenu {
                Button(L("Copy UUID"), systemImage: "doc.on.doc") {
                    UIPasteboard.general.string = poster.uuid
                    SamaeHaptics.notify(.success)
                }
                Button(L("Delete from System"), systemImage: "trash", role: .destructive) {
                    requestDelete([poster])
                }
            }
        }
    }

    private func posterTile(_ poster: SystemPosterRecord, selected: Bool) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .aspectRatio(3.0 / 4.0, contentMode: .fit)
                .overlay {
                    if let data = poster.previewJPEG, let image = UIImage(data: data) {
                        Image(uiImage: image).resizable().scaledToFill()
                    } else {
                        ZStack {
                            LinearGradient(colors: [.accentColor.opacity(0.45), .indigo.opacity(0.22)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing)
                            Image(systemName: poster.symbolName)
                                .font(.largeTitle.weight(.light))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .clipped()
                .overlay(alignment: .topTrailing) {
                    if isSelecting {
                        Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(selected ? Color.accentColor : Color.primary)
                            .frame(width: 34, height: 34)
                            .background(.regularMaterial, in: Circle())
                            .padding(8)
                    }
                }
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {
                Text(poster.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(typeSize.isAccessibilitySize ? nil : 2)
                Text(poster.isSamaeOrigin ? Brand.name : poster.sectionTitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(typeSize.isAccessibilitySize ? nil : 1)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .samaePanel(20)
        .clipShape(.rect(cornerRadius: 20))
        .overlay {
            if selected {
                RoundedRectangle(cornerRadius: 20).strokeBorder(Color.accentColor, lineWidth: 2)
            }
        }
        .accessibilityElement(children: .combine)
        .contentShape(.rect(cornerRadius: 20))
    }

    private var batchSelectionBar: some View {
        let targets = filteredItems.filter { selectedIDs.contains($0.id) }
        return HStack {
            Text(L("\(targets.count) Selected"))
                .font(.subheadline.weight(.semibold))
            Spacer()
            Button(role: .destructive) {
                requestDelete(targets)
            } label: {
                Label(L("Delete Selected"), systemImage: "trash.fill")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(targets.isEmpty ? Color.gray.opacity(0.3) : Color.red, in: Capsule())
                    .foregroundStyle(.white)
            }
            .disabled(targets.isEmpty || store.isRemoving)
            .buttonStyle(SamaeTapButtonStyle())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
    }

    private func requestDelete(_ targets: [SystemPosterRecord]) {
        guard !targets.isEmpty else { return }
        SamaeHaptics.impact(.medium)
        pendingDeleteTargets = targets
        showDeleteConfirm = true
    }

    private func executeDelete(_ targets: [SystemPosterRecord]) async {
        do {
            let deleted = try await store.remove(targets)
            SamaeHaptics.notify(.success)
            let deletedSet = Set(targets.map(\.id))
            selectedIDs.subtract(deletedSet)
            if selectedIDs.isEmpty {
                isSelecting = false
            }
            lastDeletedCount = deleted
            showRespringAlert = true
        } catch {
            SamaeHaptics.notify(.error)
            errorAlertMessage = error.localizedDescription
        }
    }
}
