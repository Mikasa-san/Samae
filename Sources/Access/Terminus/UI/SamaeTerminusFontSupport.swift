// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusFontSupport.swift
//  Samae
//
//  Shared font types and a copy-mode document picker for the Terminus font
//  tools. asCopy makes iOS copy a chosen file into the app container, so the
//  bytes remain readable even when the source belongs to another app.

import SwiftUI
import UniformTypeIdentifiers

enum SamaeTerminusFontTypes {
    static let fontTypes: [UTType] = {
        var types: [UTType] = [.font]
        if let ttc = UTType(filenameExtension: "ttc") { types.append(ttc) }
        if let otf = UTType(filenameExtension: "otf") { types.append(otf) }
        return types
    }()

    /// F0nt-style batch imports also accept WOFF2, and keep the original file
    /// name so it can select the matching system font target.
    static let packFontTypes: [UTType] = {
        var types = fontTypes
        if let woff2 = UTType(filenameExtension: "woff2") { types.append(woff2) }
        return types
    }()

    static let fontArchiveTypes: [UTType] = [.zip]

    /// Local Fonts also accepts Debian packages from Sileo repositories. The
    /// picker copies them into the app container before extraction.
    static let fontAndDebTypes: [UTType] = {
        var types = fontTypes
        types.append(SileoDebType.deb)
        return types
    }()
}

struct SamaeTerminusCopyDocumentPicker: UIViewControllerRepresentable {
    let types: [UTType]
    var allowsMultipleSelection: Bool = true
    let onPick: ([URL]) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(onPick: onPick) }

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
        picker.allowsMultipleSelection = allowsMultipleSelection
        picker.shouldShowFileExtensions = true
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController,
                                context: Context) {}

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        private let onPick: ([URL]) -> Void
        private var done = false

        init(onPick: @escaping ([URL]) -> Void) { self.onPick = onPick }

        func documentPicker(_ controller: UIDocumentPickerViewController,
                            didPickDocumentsAt urls: [URL]) {
            guard !done else { return }
            done = true
            onPick(urls)
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            guard !done else { return }
            done = true
            onPick([])
        }
    }
}
