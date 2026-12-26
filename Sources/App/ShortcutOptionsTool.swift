// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

struct ShortcutOptionsTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var app: AppModel
    @State private var busy = false
    @State private var count: Int?
    @State private var scanError: String?
    @State private var notice: Notice?
    @State private var bannerBackups = 0
    @State private var clipBackups = 0

    private let store = ShortcutOptionsStore()

    private enum Notice: Identifiable {
        case confirm(ShortcutOptionsStore.Option, restore: Bool)
        case result(String, respring: Bool)

        var id: String {
            switch self {
            case .confirm(let option, let restore): return option.rawValue + String(restore)
            case .result: return "result"
            }
        }
    }

    var body: some View {
        List {
            Section {
                Label(L("WebClip options"), systemImage: "app.badge")
                    .font(.headline)
                if busy {
                    ProgressView(L("Processing WebClips…"))
                } else if let count {
                    Text(String(format: L("%d WebClips found"), count))
                        .font(.footnote).foregroundStyle(.secondary)
                } else if let scanError {
                    Text(scanError).font(.footnote).foregroundStyle(.secondary)
                }
                Button(L("Refresh"), systemImage: "arrow.clockwise") { Task { await scan() } }
            } footer: {
                Text(L("Changes affect existing WebClips on this device. Samae backs up each original setting before changing it."))
            }
            .themedCard()

            optionSection(.banners, title: L("Disable Shortcut Banners"), icon: "rectangle.slash",
                          description: L("Removes ShortcutIdentifier from app-linked WebClips to hide the Shortcuts banner."),
                          backups: bannerBackups)
            optionSection(.appClips, title: L("Turn Shortcuts into App Clips"), icon: "app.badge",
                          description: L("Sets the IsAppClip flag on existing WebClips. This does not install a native App Clip."),
                          backups: clipBackups)
        }
        .disabled(busy)
        .navigationTitle(L("Shortcut Options"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task { await scan() }
        .alert(item: $notice) { item in
            switch item {
            case .confirm(let option, let restore):
                return Alert(title: Text(restore ? L("Restore shortcut settings?") : L("Apply shortcut option?")),
                             message: Text(restore ? L("Restore this option's original values from Samae's backups.")
                                                   : L("This changes existing WebClip settings. A backup is saved before each change.")),
                             primaryButton: .default(Text(restore ? L("Restore") : L("Apply"))) {
                                 Task { await perform(option, restore: restore) }
                             }, secondaryButton: .cancel(Text(L("Cancel"))))
            case .result(let message, let respring):
                if respring {
                    return Alert(title: Text(L("Shortcut Options")), message: Text(message),
                                 primaryButton: .default(Text(L("Respring"))) { app.respring() },
                                 secondaryButton: .cancel(Text(L("Later"))))
                }
                return Alert(title: Text(L("Shortcut Options")), message: Text(message),
                             dismissButton: .default(Text(L("OK"))))
            }
        }
    }

    private func optionSection(_ option: ShortcutOptionsStore.Option, title: String, icon: String,
                               description: String, backups: Int) -> some View {
        Section {
            Label(title, systemImage: icon).font(.headline)
            Text(description).font(.footnote).foregroundStyle(.secondary)
            Button(L("Apply"), systemImage: "checkmark.circle") {
                notice = .confirm(option, restore: false)
            }
            Button(L("Restore"), systemImage: "arrow.uturn.backward") {
                notice = .confirm(option, restore: true)
            }
            .disabled(backups == 0)
        } footer: {
            Text(String(format: L("%d backups"), backups))
        }
        .themedCard()
    }

    private func scan() async {
        busy = true
        let store = store
        let result = await Task.detached { Result { try store.webClipCount() } }.value
        bannerBackups = store.backupCount(.banners)
        clipBackups = store.backupCount(.appClips)
        switch result {
        case .success(let n): count = n; scanError = nil
        case .failure(let error): count = nil; scanError = error.localizedDescription
        }
        busy = false
    }

    private func perform(_ option: ShortcutOptionsStore.Option, restore: Bool) async {
        busy = true
        let store = store
        let result = await Task.detached {
            Result { try restore ? store.restore(option) : store.apply(option) }
        }.value
        await scan()
        switch result {
        case .success(let report):
            var message = String(format: L("Changed %d WebClips. Unchanged %d."), report.changed, report.unchanged)
            if !report.failures.isEmpty {
                message += "\n\n" + report.failures.prefix(8).joined(separator: "\n")
                if report.failures.count > 8 { message += "\n…" }
                SamaeLog.shared.append("[shortcuts] " + report.failures.joined(separator: "; "))
            }
            notice = .result(message, respring: report.changed > 0)
        case .failure(let error):
            notice = .result(error.localizedDescription, respring: false)
        }
    }
}
