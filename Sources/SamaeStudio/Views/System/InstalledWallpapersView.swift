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
    @ObservedObject private var localization = SamaeLocalization.shared
    @ObservedObject private var store = SystemPosterStore.shared

    @State private var selectedSlot: SamaePosterSlot = .galleryTemplate
    @State private var onlySamaeInjected = false
    @State private var isSelecting = false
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
        List {
            if !isSelecting {
                Section {
                    SamaeTabHero(icon: "photo.stack.fill", tint: .indigo, title: L("PosterBoard Wallpapers"),
                                 detail: L("Browse the gallery and active Lock Screen wallpapers."))
                }
                .samaeBannerRow()
            }
            filters
            installedContent
        }
        .themedScreenBackground(themeID)
        .navigationTitle(L("PosterBoard Wallpapers"))
        .refreshable { await store.refresh() }
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    Task { await store.refresh() }
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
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
                        Text(L("Removing posters and pruning indexes…"))
                            .font(.subheadline.weight(.semibold))
                    }
                    .padding(24)
                    .background(.ultraThickMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
        }
        .confirmationDialog(
            L("Remove selected PosterBoard wallpapers?"),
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
            Text(L("Removes the selected wallpapers from PosterBoard."))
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
            Text(L("Removed \(lastDeletedCount) Lock Screen(s) and refreshed GalleryCache. Respring to update system UI."))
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
        Section(L("Filter")) {
            Picker(L("Collection"), selection: $selectedSlot) {
                ForEach(SamaePosterSlot.allCases) { slot in
                    let count = store.records.filter { $0.slot == slot }.count
                    Text("\(slot.shortLabel) (\(count))").tag(slot)
                }
            }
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
        .themedCard()
    }

    @ViewBuilder
    private var installedContent: some View {
        if store.isScanning && store.records.isEmpty {
            Section {
                ProgressView(L("Scanning PosterBoard wallpapers…"))
                    .padding(.vertical, 8)
            }
            .themedCard()
        } else if let err = store.lastError, filteredItems.isEmpty {
            ContentUnavailableView {
                Label(L("Couldn’t Read PosterBoard Wallpapers"), systemImage: "exclamationmark.shield")
            } description: {
                Text(err)
            } actions: {
                Button(L("Retry Scan"), systemImage: "arrow.clockwise") {
                    Task { await store.refresh() }
                }
                .buttonStyle(SamaeActionStyle())
            }
            .listRowBackground(Color.clear)
        } else if filteredItems.isEmpty {
            ContentUnavailableView(L("No Wallpapers Match Filter"), systemImage: "photo.stack",
                                   description: Text(L("Choose a different collection or turn off the Samae filter.")))
                .listRowBackground(Color.clear)
        } else {
            if let error = store.lastError {
                Section { Text(error).font(.footnote).foregroundStyle(.orange) }
                    .themedCard()
            }
            Section(String(format: L("%d wallpapers"), filteredItems.count)) {
                ForEach(filteredItems) { poster in
                    posterRow(poster)
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            if !isSelecting {
                                Button(role: .destructive) {
                                    requestDelete([poster])
                                } label: {
                                    Label(L("Delete"), systemImage: "trash")
                                }
                            }
                        }
                        .contextMenu {
                            Button {
                                UIPasteboard.general.string = poster.uuid
                                SamaeHaptics.notify(.success)
                            } label: {
                                Label(L("Copy UUID"), systemImage: "doc.on.doc")
                            }
                            if !isSelecting {
                                Button(role: .destructive) {
                                    requestDelete([poster])
                                } label: {
                                    Label(L("Delete from System"), systemImage: "trash")
                                }
                            }
                        }
                }
            }
            .themedCard()
        }
    }

    private func posterRow(_ poster: SystemPosterRecord) -> some View {
        let isSelected = selectedIDs.contains(poster.id)

        return HStack(spacing: 12) {
            if isSelecting {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
            }

            posterThumbnail(poster)

            VStack(alignment: .leading, spacing: 6) {
                Text(poster.title).font(.headline)
                Label(poster.sectionTitle, systemImage: poster.symbolName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(poster.isSamaeOrigin ? Brand.name : L("System"))
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(poster.updatedAt.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 4)

            if !isSelecting {
                Button(role: .destructive) {
                    requestDelete([poster])
                } label: {
                    Image(systemName: "trash")
                        .font(.subheadline)
                        .foregroundStyle(.red.opacity(0.85))
                        .padding(8)
                        .background(Color.red.opacity(0.1), in: Circle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            guard isSelecting else { return }
            SamaeHaptics.selection()
            if isSelected {
                selectedIDs.remove(poster.id)
            } else {
                selectedIDs.insert(poster.id)
            }
        }
    }

    private func posterThumbnail(_ poster: SystemPosterRecord) -> some View {
        ZStack {
            if let data = poster.previewJPEG, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 50, height: 102)
                    .clipped()
            } else {
                LinearGradient(
                    colors: poster.isSamaeOrigin
                        ? [Color.accentColor.opacity(0.45), Color.indigo.opacity(0.55)]
                        : [Color(.systemGray4), Color(.systemGray5)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(width: 50, height: 102)
                .overlay {
                    VStack(spacing: 4) {
                        Text("09:41")
                            .font(.system(size: 10, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.88))
                        Image(systemName: poster.symbolName)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.8))
                    }
                }
            }
        }
        .frame(width: 50, height: 102)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color.primary.opacity(0.12), lineWidth: 0.5)
        )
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
