// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI

struct StudioHomeView: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var presetColumns: [GridItem] {
        [GridItem(.adaptive(minimum: dynamicTypeSize.isAccessibilitySize ? 280 : 152), spacing: 12)]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SamaeTabHero(icon: "wand.and.stars", tint: .purple,
                             title: L("Samae Studio"), detail: L("Create depth, morph & video wallpapers"))

                VStack(spacing: 10) {
                    NavigationLink {
                        MorphEditorView()
                    } label: {
                        creationRow(icon: "rectangle.on.rectangle.angled", tint: .purple,
                                    title: L("Morph & Depth"), detail: L("Create a transition between two photos."))
                    }
                    NavigationLink {
                        VideoEditorView()
                    } label: {
                        creationRow(icon: "film", tint: .cyan,
                                    title: L("Video Wallpaper"), detail: L("Turn a short clip into a moving Lock Screen."))
                    }
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 12) {
                    Text(L("Landscape Presets"))
                        .font(.title3.bold())
                        .accessibilityAddTraits(.isHeader)
                    LazyVGrid(columns: presetColumns, alignment: .leading, spacing: 12) {
                        ForEach(SampleArtGenerator.allDemos) { demo in
                            NavigationLink {
                                MorphEditorView(initialDemo: demo)
                            } label: {
                                StudioPresetTile(demo: demo)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .frame(maxWidth: 700)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
        }
        .samaeScreen()
        .navigationTitle(L("Samae Studio"))
        .navigationBarTitleDisplayMode(.inline)
    }

    private func creationRow(icon: String, tint: Color, title: String, detail: String) -> some View {
        HStack(spacing: 8) {
            ToolRow(icon: icon, tint: tint, title: title, detail: detail)
            Image(systemName: "chevron.forward")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 6)
        .samaePanel()
        .contentShape(RoundedRectangle(cornerRadius: 18))
    }
}

private struct StudioPresetTile: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    let demo: BuiltInDemoPack
    @State private var lock: UIImage?
    @State private var unlock: UIImage?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 2) {
                thumbnail(lock, label: L("Lock"))
                thumbnail(unlock, label: L("Unlock"))
            }
            .clipShape(RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 4) {
                Group {
                    if dynamicTypeSize.isAccessibilitySize {
                        Text(demo.title)
                    } else {
                        Text(demo.title).lineLimit(2, reservesSpace: true)
                    }
                }
                .font(.subheadline.bold())
                .foregroundStyle(.primary)
                Text(demo.recommendedPreset.title)
                    .font(.caption).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(8)
        .samaePanel()
        .contentShape(RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
        .task(id: demo.id) {
            let id = demo.id
            let images = await Task.detached(priority: .userInitiated) {
                (SampleArtGenerator.loadThumbnailImage(named: "\(id)_thumb_lock.jpg"),
                 SampleArtGenerator.loadThumbnailImage(named: "\(id)_thumb_unlock.jpg"))
            }.value
            guard !Task.isCancelled else { return }
            (lock, unlock) = images
        }
    }

    private func thumbnail(_ image: UIImage?, label: String) -> some View {
        Rectangle()
            .fill(.secondary.opacity(0.12))
            .aspectRatio(0.64, contentMode: .fit)
            .overlay {
                if let image { Image(uiImage: image).resizable().scaledToFill() }
            }
            .clipped()
            .overlay(alignment: .bottom) {
                Text(label)
                    .font(.caption2.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 5)
                    .padding(.vertical, 3)
                    .background(.black.opacity(0.65), in: Capsule())
                    .padding(4)
            }
            .accessibilityHidden(true)
    }
}
