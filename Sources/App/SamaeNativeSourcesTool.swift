// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeNativeSourcesTool.swift
//
//  Browsing-only native tweak source list. Source add/remove now lives in the
//  single Settings > Sources screen; this view only shows the packages and
//  installed tweaks from the sources configured there.
//

import SwiftUI
import UIKit

private struct SamaeNativeSourcesController: UIViewControllerRepresentable {
    let onClose: () -> Void

    func makeUIViewController(context: Context) -> UIViewController {
        SamaeNativeRuntimeCreateSourcesBrowserViewController(onClose)
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

struct SamaeNativeSourcesTool: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        SamaeNativeSourcesController(onClose: { dismiss() })
            .ignoresSafeArea()
    }
}
