// SPDX-License-Identifier: GPL-3.0-only
//
//  WalletCardTool.swift
//  Wallet pass artwork replacement, card detail page, and interactive crop.
//

import SwiftUI
import PhotosUI
import UIKit

struct WalletCardTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var model: AppModel
    @State private var artworkPhoto: PhotosPickerItem?
    @State private var artwork: UIImage?
    @State private var showArtworkEditor = false
    @State private var loadingArtwork = false
    @State private var artworkError = false

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "creditcard.fill", tint: .indigo,
                             title: L("Wallet Card Face"), detail: L("Design card artwork with your photos and text."))
            }
            .samaeBannerRow()

            Section {
                PhotosPicker(selection: $artworkPhoto, matching: .images) {
                    HStack {
                        ToolRow(icon: "photo.badge.plus", tint: .pink, title: L("Create Card Artwork"),
                                detail: L("Add text to a photo and export a PNG"))
                        if loadingArtwork { ProgressView().controlSize(.small) }
                    }
                }
                .buttonStyle(.plain)
                .disabled(loadingArtwork)
            }
            .themedCard()

            if let error = model.errorText {
                Section {
                    Text(error).font(.callout).foregroundStyle(.secondary)
                    Button(L("Retry")) { Task { await model.rescan() } }
                } header: {
                    Label(L("Not connected"), systemImage: "exclamationmark.triangle")
                        .foregroundStyle(.orange)
                }
                .themedCard()
            }

            if !model.cards.isEmpty {
                Section {
                    ForEach(model.cards) { card in
                        NavigationLink {
                            CardDetailView(cardID: card.id)
                        } label: {
                            CardRowContent(card: card)
                        }
                    }
                } header: {
                    Text(L("Cards"))
                }
                .themedCard()

                Section {
                    NavigationLink {
                        CardGalleryView()
                    } label: {
                        ToolRow(icon: "rectangle.stack.badge.plus", tint: .purple, title: L("Design Gallery"),
                                detail: L("Browse built-in card designs"))
                    }
                    NavigationLink {
                        SkinPacksView()
                    } label: {
                        ToolRow(icon: "archivebox", tint: .teal, title: L("Skin Packs"),
                                detail: L("Manage your saved card designs"))
                    }
                } header: {
                    Text(L("Designs"))
                }
                .themedCard()
            } else if model.errorText == nil {
                Section {
                    ToolRow(icon: "creditcard", tint: .secondary, title: L("No Wallet cards found"),
                            detail: L("Use Create Card Artwork to design an image from your photos."))
                }
                .themedCard()
            }
        }
        .onChange(of: artworkPhoto) { _, item in
            guard let item else { return }
            loadingArtwork = true
            Task {
                defer { artworkPhoto = nil; loadingArtwork = false }
                guard let data = try? await item.loadTransferable(type: Data.self), let image = UIImage(data: data) else {
                    artworkError = true
                    return
                }
                artwork = image
                showArtworkEditor = true
            }
        }
        .sheet(isPresented: $showArtworkEditor, onDismiss: { artwork = nil }) {
            if let artwork { SkinPreviewSheet(image: artwork) }
        }
        .alert(L("Could not open that photo."), isPresented: $artworkError) {
            Button(L("OK"), role: .cancel) {}
        }
        .navigationTitle(L("Wallet Card Face"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { Task { await model.rescan() } } label: {
                    Image(systemName: "arrow.clockwise")
                }
                .disabled(model.busy)
            }
        }
        .overlay { if model.busy { BusyOverlay(title: model.busyTitle, log: model.log) } }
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

// MARK: - Card detail (second-level page)

struct CardDetailView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let cardID: String

    @EnvironmentObject private var model: AppModel
    @State private var pickerItem: PhotosPickerItem?
    @State private var showPicker = false
    @State private var pickedImage: IdentifiableImage?
    @State private var pendingRestore: BackupEntry?

    struct IdentifiableImage: Identifiable {
        let id = UUID()
        let image: UIImage
    }

    private var card: WalletCard? {
        model.cards.first { $0.id == cardID }
    }

    private var cardBackups: [BackupEntry] {
        model.backups.filter { $0.cardID == cardID }
    }

    /// Earliest backup for this card (its original artwork before the first edit).
    private var originalBackup: BackupEntry? {
        cardBackups.last
    }

    var body: some View {
        List {
            if let card {
                Section {
                    Color.clear
                        .aspectRatio(Skins.cardSize.width / Skins.cardSize.height, contentMode: .fit)
                        .samaePanel(18)
                        .overlay {
                            if let data = card.thumbnailPNG, let image = UIImage(data: data) {
                                Image(uiImage: image).resizable().scaledToFill()
                            } else {
                                Image(systemName: "creditcard")
                                    .font(.system(size: 40, weight: .light))
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
                    )
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }
                .themedCard()

                Section {
                    Button {
                        showPicker = true
                    } label: {
                        ToolRow(icon: "photo.on.rectangle", tint: .pink, title: L("Change Card Face"),
                                detail: L("Pick a photo, crop it, and add your own text"))
                    }
                    .buttonStyle(.plain)
                    .disabled(model.busy)

                    if let original = originalBackup {
                        Button(role: .destructive) {
                            pendingRestore = original
                        } label: {
                            Label(L("Restore Original Card Face"), systemImage: "arrow.uturn.backward")
                        }
                        .disabled(model.busy)
                    }
                }
                .themedCard()

                Section(L("Card Info")) {
                    LabeledContent(L("Name"), value: card.displayName)
                    if !card.subtitle.isEmpty {
                        LabeledContent(L("Subtitle"), value: card.subtitle)
                    }
                    if !card.passType.isEmpty {
                        LabeledContent(L("Type"), value: card.passType)
                    }
                    LabeledContent(L("Backups"), value: "\(cardBackups.count)")
                }
                .themedCard()

                if cardBackups.count > 1 {
                    Section(L("Backup History")) {
                        ForEach(cardBackups) { entry in
                            Button {
                                pendingRestore = entry
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(entry.createdAt, style: .date)
                                            .font(.subheadline)
                                            .foregroundStyle(.primary)
                                        Text(entry.createdAt, style: .time)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Text(L("Restore"))
                                        .font(.subheadline)
                                        .foregroundStyle(.blue)
                                }
                            }
                            .disabled(model.busy)
                        }
                    }
                    .themedCard()
                }

                if card.organization.contains("Apple") {
                    Section {
                        Label(L("Apple Card and Apple Cash render in real time with Metal and have no static artwork, so a replacement will not show."), systemImage: "exclamationmark.circle")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle(card?.displayName ?? L("Card"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .photosPicker(isPresented: $showPicker, selection: $pickerItem, matching: .images)
        .onChange(of: pickerItem) { _, item in
            guard let item else { return }
            Task {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    pickedImage = IdentifiableImage(image: image)
                }
                pickerItem = nil
            }
        }
        .sheet(item: $pickedImage) { payload in
            if let card {
                SkinPreviewSheet(image: payload.image, card: card) { png in
                    Task { await model.apply(pngData: png, to: card) }
                }
            }
        }
        .alert(L("Restore this backup?"), isPresented: Binding(
            get: { pendingRestore != nil },
            set: { if !$0 { pendingRestore = nil } }
        )) {
            Button(L("Restore"), role: .destructive) {
                if let entry = pendingRestore {
                    pendingRestore = nil
                    Task { await model.restore(entry) }
                }
            }
            Button(L("Cancel"), role: .cancel) { pendingRestore = nil }
        } message: {
            if let entry = pendingRestore {
                Text(entry.cardName)
            }
        }
        .overlay { if model.busy { BusyOverlay(title: model.busyTitle, log: model.log) } }
        .animation(.easeInOut(duration: 0.18), value: model.busy)
        .background(
            Color.clear.alert(Brand.name, isPresented: Binding(
                get: { model.alertMessage != nil },
                set: { if !$0 { model.alertMessage = nil } }
            )) {
                Button(L("OK")) { model.alertMessage = nil }
            } message: {
                Text(model.alertMessage ?? "")
            }
        )
    }
}

struct CardRowContent: View {
    let card: WalletCard

    var body: some View {
        HStack(spacing: 14) {
            CardThumbnail(data: card.thumbnailPNG)
            VStack(alignment: .leading, spacing: 3) {
                Text(card.displayName)
                    .font(.body.weight(.medium))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                let sub = card.subtitle.isEmpty ? card.passType : card.subtitle
                if !sub.isEmpty {
                    Text(sub).font(.caption).foregroundStyle(.secondary).lineLimit(1)
                }
            }
            Spacer(minLength: 8)
        }
        .padding(.vertical, 6)
    }
}

struct CardThumbnail: View {
    let data: Data?

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(uiColor: .secondarySystemFill))
            if let data, let image = UIImage(data: data) {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                Image(systemName: "creditcard")
                    .font(.system(size: 20, weight: .light))
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 100, height: 63)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
        )
    }
}

// MARK: - Interactive crop & write

struct SkinPreviewSheet: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let image: UIImage
    var card: WalletCard? = nil
    var onApply: ((Data) -> Void)? = nil

    @Environment(\.dismiss) private var dismiss
    @State private var normalized: UIImage?
    @State private var zoom: CGFloat = 1.0
    @State private var lastZoom: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero
    @State private var viewportSize: CGSize = .zero
    @State private var isInteracting = false
    @State private var rendering = false
    @State private var export: TemporaryExport?
    @State private var renderError = false
    @State private var overlayText = ""
    @State private var overlaySize: CGFloat = 110
    @State private var overlayColor: Color = .white
    @State private var overlayPosition: TextOverlayPosition = .bottom
    @State private var overlayPreview: UIImage?

    private struct Caption: Equatable {
        let text: String
        let size: CGFloat
        let color: Color
        let position: TextOverlayPosition
    }

    private var caption: Caption {
        Caption(text: overlayText, size: overlaySize, color: overlayColor, position: overlayPosition)
    }

    private let minZoom: CGFloat = 1.0
    private let maxZoom: CGFloat = 5.0
    private let cardAspect: CGFloat = 1536.0 / 969.0

    var body: some View {
        NavigationStack {
            List {
                Section {
                    GeometryReader { geo in
                        let vp = geo.size
                        ZStack {
                            Color(uiColor: .secondarySystemBackground)
                            if let img = normalized {
                                let base = max(vp.width / img.size.width, vp.height / img.size.height)
                                let w = img.size.width * base * zoom
                                let h = img.size.height * base * zoom
                                Image(uiImage: img)
                                    .resizable()
                                    .frame(width: w, height: h)
                                    .offset(offset)
                            } else {
                                ProgressView()
                            }

                            if let overlayPreview {
                                Image(uiImage: overlayPreview)
                                    .resizable()
                                    .frame(width: vp.width, height: vp.height)
                                    .accessibilityHidden(true)
                                    .allowsHitTesting(false)
                            }

                            if isInteracting {
                                CropGridOverlay()
                            }
                        }
                        .frame(width: vp.width, height: vp.height)
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .strokeBorder(Color.primary.opacity(isInteracting ? 0.35 : 0.12), lineWidth: 1)
                        )
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    isInteracting = true
                                    let candidate = CGSize(
                                        width: lastOffset.width + value.translation.width,
                                        height: lastOffset.height + value.translation.height
                                    )
                                    offset = clampedOffset(candidate, zoom: zoom, viewport: vp)
                                }
                                .onEnded { _ in
                                    lastOffset = offset
                                    isInteracting = false
                                }
                        )
                        .simultaneousGesture(
                            MagnificationGesture()
                                .onChanged { value in
                                    isInteracting = true
                                    let nextZoom = min(maxZoom, max(minZoom, lastZoom * value))
                                    zoom = nextZoom
                                    offset = clampedOffset(offset, zoom: nextZoom, viewport: vp)
                                }
                                .onEnded { _ in
                                    lastZoom = zoom
                                    lastOffset = offset
                                    isInteracting = false
                                }
                        )
                        .onGeometryChange(for: CGSize.self) { $0.size } action: { resizeViewport(to: $0) }
                    }
                    .aspectRatio(cardAspect, contentMode: .fit)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                } footer: {
                    Text(L("Drag to reposition and pinch to zoom."))
                }
                .themedCard()

                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        LabeledContent(L("Zoom"), value: String(format: "%.1f×", zoom))
                            .monospacedDigit()
                        Slider(value: Binding(
                            get: { zoom },
                            set: { next in
                                zoom = next
                                lastZoom = next
                                offset = clampedOffset(offset, zoom: next, viewport: viewportSize)
                                lastOffset = offset
                            }
                        ), in: minZoom...maxZoom) { Text(L("Zoom")) }
                    }

                    if zoom > 1.001 || offset != .zero {
                        Button(L("Reset Crop")) {
                            withAnimation(.easeOut(duration: 0.2)) {
                                zoom = 1.0
                                lastZoom = 1.0
                                offset = .zero
                                lastOffset = .zero
                            }
                        }
                    }

                } header: {
                    Text(L("Crop"))
                }
                .themedCard()

                Section {
                    TextField(L("Type anything"), text: $overlayText, axis: .vertical)
                        .lineLimit(2...5)
                        .textInputAutocapitalization(.sentences)

                    if !overlayText.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            LabeledContent(L("Text size"), value: "\(Int(overlaySize))")
                                .monospacedDigit()
                            Slider(value: $overlaySize, in: 48...220) { Text(L("Text size")) }
                        }
                        ColorPicker(L("Text color"), selection: $overlayColor, supportsOpacity: false)
                        Picker(L("Text position"), selection: $overlayPosition) {
                            ForEach(TextOverlayPosition.allCases) { position in
                                Text(L(position.rawValue)).tag(position)
                            }
                        }
                    }
                } header: {
                    Text(L("Text Overlay"))
                }
                .themedCard()

                if let card, card.organization.contains("Apple") {
                    Section {
                        Label(L("Apple Card and Apple Cash render in real time with Metal and have no static artwork, so a replacement will not show."), systemImage: "exclamationmark.circle")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                    .themedCard()
                }
            }
            .navigationTitle(L("Artwork"))
            .navigationBarTitleDisplayMode(.inline)
            .themedScreenBackground(themeID)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { dismiss() }.disabled(rendering)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(onApply == nil ? L("Export PNG") : L("Apply Artwork")) { renderArtwork() }
                        .fontWeight(.semibold)
                        .disabled(normalized == nil || rendering || viewportSize == .zero)
                }
            }
        }
        .sheet(item: $export) { ShareSheet(export: $0) }
        .alert(L("Could not render the artwork."), isPresented: $renderError) {
            Button(L("OK"), role: .cancel) {}
        }
        .task(id: caption) { [caption] in
            guard !caption.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                overlayPreview = nil
                return
            }
            let color = UIColor(caption.color)
            let preview = await Task.detached(priority: .userInitiated) {
                CardTextOverlay.preview(text: caption.text, fontSize: caption.size,
                                        color: color, position: caption.position)
            }.value
            if !Task.isCancelled { overlayPreview = preview }
        }
        .task {
            let prep = await Task.detached(priority: .userInitiated) {
                Skins.normalize(image)
            }.value
            normalized = prep
        }
    }

    private func renderArtwork() {
        guard let normalized, !rendering, viewportSize != .zero else { return }
        rendering = true
        let zoom = zoom, offset = offset, viewport = viewportSize
        let text = overlayText, size = overlaySize, position = overlayPosition
        let color = UIColor(overlayColor)
        Task {
            defer { rendering = false }
            let png = await Task.detached(priority: .userInitiated) {
                Skins.cropAndRender(normalized, zoom: zoom, offset: offset, viewportSize: viewport,
                                    outputSize: Skins.cardSize) {
                    CardTextOverlay.draw(text: text, fontSize: size, color: color, position: position)
                }
            }.value
            guard let png else { renderError = true; return }
            if let onApply {
                onApply(png)
                dismiss()
            } else {
                export = try? TemporaryExport(data: png, name: "Samae-Card-Artwork.png")
                renderError = export == nil
            }
        }
    }

    private func resizeViewport(to size: CGSize) {
        guard size.width > 0, size.height > 0 else { return }
        let previous = viewportSize
        viewportSize = size
        guard previous.width > 0, previous.height > 0 else { return }
        // Preserve the crop center when the fixed-aspect preview changes size.
        let scaled = CGSize(width: offset.width * size.width / previous.width,
                            height: offset.height * size.height / previous.height)
        offset = clampedOffset(scaled, zoom: zoom, viewport: size)
        lastOffset = offset
    }

    private func clampedOffset(_ proposed: CGSize, zoom: CGFloat, viewport: CGSize) -> CGSize {
        guard let img = normalized,
              img.size.width > 0, img.size.height > 0,
              viewport.width > 0, viewport.height > 0 else { return .zero }
        let base = max(viewport.width / img.size.width, viewport.height / img.size.height)
        let displayedW = img.size.width * base * zoom
        let displayedH = img.size.height * base * zoom
        let maxX = max(0, (displayedW - viewport.width) / 2)
        let maxY = max(0, (displayedH - viewport.height) / 2)
        return CGSize(
            width: min(maxX, max(-maxX, proposed.width)),
            height: min(maxY, max(-maxY, proposed.height))
        )
    }
}

private struct CropGridOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            Path { path in
                for i in 1...2 {
                    let x = w * CGFloat(i) / 3
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: h))
                    let y = h * CGFloat(i) / 3
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: w, y: y))
                }
            }
            .stroke(Color.white.opacity(0.45), lineWidth: 0.75)
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Busy overlay

struct BusyOverlay: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let title: String
    let log: [String]

    var body: some View {
        ZStack {
            Color.black.opacity(0.35).ignoresSafeArea()
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    ProgressView()
                    Text(title).font(.subheadline.weight(.medium))
                }
                if !log.isEmpty {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 3) {
                            ForEach(Array(log.enumerated()), id: \.offset) { _, line in
                                Text(line).font(.caption2.monospaced()).foregroundStyle(.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(maxHeight: 150)
                }
            }
            .padding(18)
            .frame(maxWidth: 300, alignment: .leading)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .padding(.horizontal, 16)
        }
    }
}
