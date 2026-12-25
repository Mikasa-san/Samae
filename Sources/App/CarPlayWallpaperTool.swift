// SPDX-License-Identifier: GPL-3.0-only
//
//  CarPlayWallpaperTool.swift
//  Replace the CarPlay wallpapers by overwriting their .cpbitmap cache files.
//

import SwiftUI
import PhotosUI
import UIKit

struct CarPlayWallpaperTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var app: AppModel
    @AppStorage("Samae.carplay.channelOrder") private var channelOrderRaw = CPBitmapTemplate.ChannelOrder.bgra.rawValue
    @AppStorage("Samae.carplay.seenGuide") private var seenGuide = false

    @State private var items: [CarPlayWallpaperItem] = []
    @State private var previews: [String: UIImage] = [:]
    @State private var loading = true
    @State private var busy = false
    @State private var loadError: String?
    @State private var pickingFor: CarPlayWallpaperItem?
    @State private var pickerItem: PhotosPickerItem?
    @State private var showPicker = false
    @State private var showGuide = false
    @State private var alert: AlertKind?
    @State private var cropImage: UIImage?
    @State private var cropTarget: CarPlayWallpaperItem?
    @State private var cropTargetSize: CGSize = .zero
    @State private var showCrop = false

    private enum AlertKind: Identifiable {
        case done(String), error(String)
        var id: String { switch self { case .done(let m): return "d"+m; case .error(let m): return "e"+m } }
    }
    private var order: CPBitmapTemplate.ChannelOrder {
        CPBitmapTemplate.ChannelOrder(rawValue: channelOrderRaw) ?? .bgra
    }

    var body: some View {
        List {
            Section {
                Button { showGuide = true } label: {
                    Label(L("Quick Start"), systemImage: "sparkles")
                }
            } footer: {
                Text(L("Pick a photo for a wallpaper slot, crop and position it, then Apply. Reconnect CarPlay to see it."))
            }
            .themedCard()

            if loading {
                Section { HStack { ProgressView(); Text(L("Loading…")) } }
                .themedCard()
            } else if let loadError {
                Section {
                    VStack(spacing: 10) {
                        Image(systemName: "car").font(.largeTitle).foregroundStyle(.secondary)
                        Text(loadError).font(.footnote).foregroundStyle(.secondary).multilineTextAlignment(.center)
                        Button(L("Try Again")) { Task { await load() } }.buttonStyle(SamaeActionStyle(prominent: true))
                    }.frame(maxWidth: .infinity).padding(.vertical, 8)
                }
                .themedCard()
            } else if items.isEmpty {
                Section { Text(L("No CarPlay wallpaper cache was found yet. Connect to CarPlay once so it generates the wallpapers.")).foregroundStyle(.secondary) }
                .themedCard()
            } else {
                Section {
                    ForEach(items) { item in row(item) }
                } header: {
                    Text(L("Wallpaper slots"))
                } footer: {
                    Text(L("Dark and Light are the two CarPlay appearances. Each slot keeps a backup you can restore."))
                }
                .themedCard()
            }

            Section {
                Picker(L("Channel order"), selection: $channelOrderRaw) {
                    ForEach(CPBitmapTemplate.ChannelOrder.allCases) { o in
                        Text(o.label).tag(o.rawValue)
                    }
                }
                .pickerStyle(.segmented)
            } header: {
                Text(L("Settings"))
            } footer: {
                Text(L("If the applied wallpaper's colors look swapped (red/blue), switch the channel order and apply again."))
            }
            .themedCard()
        }
        .navigationTitle(L("CarPlay Wallpaper"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay { if busy { ProgressView().padding(20).background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12)) } }
        .task { await load(); if !seenGuide { showGuide = true } }
        .photosPicker(isPresented: $showPicker, selection: $pickerItem, matching: .images)
        .onChange(of: pickerItem) { _, newItem in
            guard let newItem, let target = pickingFor else { return }
            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self),
                   let ui = UIImage(data: data) {
                    let size = await Task.detached(priority: .utility) {
                        (try? CarPlayWallpaperStore.pixelSize(of: target)) ?? .zero
                    }.value
                    if size.width >= 1, size.height >= 1 {
                        cropImage = ui; cropTarget = target; cropTargetSize = size; showCrop = true
                    } else {
                        // Couldn't read the slot size: fall back to the automatic
                        // center-crop so a pick never silently does nothing.
                        await apply(data, to: target)
                    }
                }
                pickerItem = nil; pickingFor = nil
            }
        }
        .sheet(isPresented: $showCrop) {
            if let img = cropImage, let target = cropTarget, cropTargetSize.width >= 1 {
                CarPlayCropView(image: img, targetSize: cropTargetSize,
                                onCancel: { cropImage = nil; cropTarget = nil },
                                onConfirm: { data in
                                    let t = target
                                    cropImage = nil; cropTarget = nil
                                    Task { await apply(data, to: t) }
                                })
            }
        }
        .sheet(isPresented: $showGuide) { guideSheet }
        .alert(item: $alert) { kind in
            switch kind {
            case .done(let m): return Alert(title: Text(Brand.name), message: Text(m), dismissButton: .default(Text(L("OK"))))
            case .error(let m): return Alert(title: Text(Brand.name), message: Text(m), dismissButton: .default(Text(L("OK"))))
            }
        }
    }

    @ViewBuilder private func row(_ item: CarPlayWallpaperItem) -> some View {
        HStack(spacing: 12) {
            Group {
                if let img = previews[item.fileName] {
                    Image(uiImage: img).resizable().scaledToFill()
                } else {
                    Image(systemName: "photo").foregroundStyle(.secondary)
                }
            }
            .frame(width: 54, height: 36).clipShape(RoundedRectangle(cornerRadius: 6))
            .background(Color.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 6))
            VStack(alignment: .leading, spacing: 2) {
                Text(item.appearance == .dark ? L("Dark") : (item.appearance == .light ? L("Light") : item.fileName))
                Text(verbatim: item.fileName).font(.caption2.monospaced()).foregroundStyle(.secondary).lineLimit(1)
            }
            Spacer()
            if CarPlayWallpaperStore.hasBackup(item.fileName) {
                Button { Task { await restore(item) } } label: { Image(systemName: "arrow.uturn.backward") }
                    .buttonStyle(.borderless).tint(.orange).disabled(busy)
            }
            Button(L("Pick")) { pickingFor = item; showPicker = true }
                .buttonStyle(SamaeActionStyle()).disabled(busy)
        }
    }

    private var guideSheet: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    guideStep("car.fill", L("Connect to CarPlay once"), L("Plug into your car (or wireless CarPlay) so iOS generates the wallpaper cache. Then come back here."))
                    guideStep("photo.on.rectangle", L("Pick your images"), L("Tap Pick next to the Dark and/or Light slot, choose a photo, then crop and position it to fit the slot."))
                    guideStep("checkmark.seal", L("Apply"), L("Your photo overwrites that wallpaper's cache file. The original is backed up so you can restore it any time."))
                    guideStep("arrow.clockwise", L("Reconnect CarPlay"), L("Disconnect and reconnect CarPlay (or restart the head unit) to see the new wallpaper."))
                }.padding(20)
            }
            .navigationTitle(L("Quick Start"))
            .navigationBarTitleDisplayMode(.inline)
            .themedScreenBackground(themeID)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button(L("Done")) { seenGuide = true; showGuide = false } } }
        }
    }

    @ViewBuilder private func guideStep(_ icon: String, _ title: String, _ body: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon).font(.body.weight(.semibold)).foregroundStyle(.tint)
                .frame(width: 34, height: 34).background(.tint.opacity(0.12), in: Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.subheadline.weight(.semibold))
                Text(body).font(.footnote).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }

    private func load() async {
        loading = true; loadError = nil
        let result: Result<[CarPlayWallpaperItem], Error> = await Task.detached(priority: .userInitiated) {
            do { return .success(try CarPlayWallpaperStore.list { SamaeLog.shared.append("[carplay] \($0)") }) }
            catch { return .failure(error) }
        }.value
        loading = false
        switch result {
        case .success(let list):
            items = list
            for item in list {
                let img = await Task.detached(priority: .utility, operation: { CarPlayWallpaperStore.preview(of: item) }).value
                if let img { previews[item.fileName] = img }
            }
        case .failure(let error):
            items = []; loadError = error.localizedDescription
        }
    }

    private func apply(_ data: Data, to item: CarPlayWallpaperItem) async {
        guard !busy else { return }
        busy = true
        let ord = order
        let result: Result<Void, Error> = await Task.detached(priority: .userInitiated) {
            do { try CarPlayWallpaperStore.apply(imageData: data, to: item, order: ord) { SamaeLog.shared.append("[carplay] \($0)") }; return .success(()) }
            catch { return .failure(error) }
        }.value
        busy = false
        switch result {
        case .success:
            if let img = await Task.detached(priority: .utility, operation: { CarPlayWallpaperStore.preview(of: item) }).value {
                previews[item.fileName] = img
            }
            alert = .done(L("Applied. Reconnect CarPlay to see the new wallpaper."))
        case .failure(let error):
            alert = .error(error.localizedDescription)
        }
    }

    private func restore(_ item: CarPlayWallpaperItem) async {
        guard !busy else { return }
        busy = true
        let result: Result<Void, Error> = await Task.detached(priority: .userInitiated) {
            do { try CarPlayWallpaperStore.restore(item) { SamaeLog.shared.append("[carplay] \($0)") }; return .success(()) }
            catch { return .failure(error) }
        }.value
        busy = false
        if case .failure(let error) = result { alert = .error(error.localizedDescription); return }
        if let img = await Task.detached(priority: .utility, operation: { CarPlayWallpaperStore.preview(of: item) }).value {
            previews[item.fileName] = img
        }
        alert = .done(L("Restored. Reconnect CarPlay to see the original."))
    }
}


// MARK: - Position & crop

private struct CarPlayCropView: View {
    let image: UIImage
    let targetSize: CGSize
    let onCancel: () -> Void
    let onConfirm: (Data) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var scale: CGFloat = 1
    @State private var lastScale: CGFloat = 1
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero
    @State private var boxW: CGFloat = 0
    @State private var boxH: CGFloat = 0

    private var aspect: CGFloat { max(targetSize.width, 1) / max(targetSize.height, 1) }

    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let cropW = max(geo.size.width - 32, 1)
                let cropH = cropW / aspect
                let baseFill = max(cropW / image.size.width, cropH / image.size.height)
                let dispW = image.size.width * baseFill * scale
                let dispH = image.size.height * baseFill * scale
                VStack {
                    Spacer(minLength: 0)
                    Image(uiImage: image)
                        .resizable()
                        .frame(width: dispW, height: dispH)
                        .offset(offset)
                        .frame(width: cropW, height: cropH)
                        .clipped()
                        .overlay(Rectangle().stroke(.white.opacity(0.9), lineWidth: 2))
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture()
                                .onChanged { v in
                                    offset = clamp(CGSize(width: lastOffset.width + v.translation.width,
                                                          height: lastOffset.height + v.translation.height),
                                                   cropW: cropW, cropH: cropH)
                                }
                                .onEnded { _ in lastOffset = offset }
                        )
                        .simultaneousGesture(
                            MagnificationGesture()
                                .onChanged { v in
                                    scale = min(max(lastScale * v, 1), 6)
                                    offset = clamp(offset, cropW: cropW, cropH: cropH)
                                }
                                .onEnded { _ in lastScale = scale; lastOffset = offset }
                        )
                    Spacer(minLength: 0)
                    Text(L("Pinch to zoom, drag to move"))
                        .font(.footnote).foregroundStyle(.secondary)
                        .padding(.bottom, 10)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onAppear { boxW = cropW; boxH = cropH }
                .onChange(of: geo.size.width) { _, _ in boxW = cropW; boxH = cropH }
            }
            .navigationTitle(L("Position & Crop"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { onCancel(); dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Use Photo")) { confirm() }.fontWeight(.semibold)
                }
                ToolbarItem(placement: .bottomBar) {
                    Button(L("Reset")) {
                        withAnimation { scale = 1; lastScale = 1; offset = .zero; lastOffset = .zero }
                    }
                }
            }
        }
    }

    private func clamp(_ o: CGSize, cropW: CGFloat, cropH: CGFloat) -> CGSize {
        let baseFill = max(cropW / image.size.width, cropH / image.size.height)
        let dispW = image.size.width * baseFill * scale
        let dispH = image.size.height * baseFill * scale
        let maxX = max((dispW - cropW) / 2, 0)
        let maxY = max((dispH - cropH) / 2, 0)
        return CGSize(width: min(max(o.width, -maxX), maxX),
                      height: min(max(o.height, -maxY), maxY))
    }

    private func confirm() {
        guard let data = renderCrop() else { onCancel(); dismiss(); return }
        onConfirm(data); dismiss()
    }

    /// Reproduces the on-screen crop window as a source-image sub-rect and
    /// renders it to the slot's exact pixel size. The result already matches the
    /// slot aspect, so the store's aspect-fill becomes an identity scale.
    private func renderCrop() -> Data? {
        let n = image.normalizedUpScale1()
        guard let cg = n.cgImage, boxW > 0, boxH > 0 else { return nil }
        let iw = n.size.width, ih = n.size.height
        let baseFill = max(boxW / iw, boxH / ih)
        let ppx = baseFill * scale
        guard ppx > 0 else { return nil }
        var w = boxW / ppx
        var h = boxH / ppx
        var x = iw / 2 - (boxW / 2 + offset.width) / ppx
        var y = ih / 2 - (boxH / 2 + offset.height) / ppx
        w = min(w, iw); h = min(h, ih)
        x = min(max(x, 0), max(iw - w, 0))
        y = min(max(y, 0), max(ih - h, 0))
        guard let cropped = cg.cropping(to: CGRect(x: x, y: y, width: w, height: h)) else { return nil }
        let tw = max(Int(targetSize.width.rounded()), 1)
        let th = max(Int(targetSize.height.rounded()), 1)
        let fmt = UIGraphicsImageRendererFormat.default()
        fmt.scale = 1; fmt.opaque = true
        let out = UIGraphicsImageRenderer(size: CGSize(width: tw, height: th), format: fmt).image { _ in
            UIImage(cgImage: cropped).draw(in: CGRect(x: 0, y: 0, width: tw, height: th))
        }
        return out.pngData()
    }
}

private extension UIImage {
    /// Returns an orientation-normalized, scale-1 copy so cgImage pixel
    /// coordinates line up with `size`.
    func normalizedUpScale1() -> UIImage {
        if imageOrientation == .up && scale == 1 { return self }
        let fmt = UIGraphicsImageRendererFormat.default()
        fmt.scale = 1; fmt.opaque = false
        return UIGraphicsImageRenderer(size: size, format: fmt).image { _ in
            draw(in: CGRect(origin: .zero, size: size))
        }
    }
}
