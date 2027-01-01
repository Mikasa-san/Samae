#!/usr/bin/env python3
"""F0nt feature port: default F0nt-Store, system packs, synthesis and restore."""
import json
import pathlib
import subprocess
import tempfile
import zipfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


store = text(SRC / "Core/SamaeFontStore.swift")
backup = text(SRC / "Core/SamaeFontBackupStore.swift")
pack = text(SRC / "Core/SamaeFontPack.swift")
applier = text(SRC / "Core/SamaeFontPackApplier.swift")
synthesis = text(SRC / "Core/SamaeFontSynthesis.swift")
status_builder = text(SRC / "Core/SamaeStatusBarFontBuilder.swift")
woff2 = text(SRC / "Core/SamaeFontWoff2.swift")
store_view = text(SRC / "Access/Terminus/UI/SamaeFontStoreView.swift")
pack_tool = text(SRC / "Access/Terminus/UI/SamaeFontPacksTool.swift")
fonts_hub = text(SRC / "App/FontsHubView.swift")
font_tool = text(SRC / "Access/Terminus/UI/SamaeTerminusSystemFontTool.swift")
sources_view = text(SRC / "App/SourcesView.swift")
built_in = json.loads(text(SRC / "Resources/BuiltInSources.json"))["sources"]
tools = text(SRC / "App/ToolsView.swift")
persistent = text(SRC / "Core/SamaePersistentBackups.swift")
storage = text(SRC / "Core/StorageMigration.swift")
app = text(SRC / "App/CardFaceApp.swift")
about = text(SRC / "App/AboutView.swift")
notices = text(ROOT / "THIRD_PARTY_NOTICES.md")

# --- Default store and unified Sources -------------------------------------
by_id = {entry["id"]: entry for entry in built_in}
f0nt = by_id.get("f0nt-store", {})
check(f0nt.get("name") == "F0nt-Store"
      and f0nt.get("kind") == "fontStore"
      and f0nt.get("purpose") == "Font store"
      and f0nt.get("url") == "https://raw.githubusercontent.com/YangJiiii/F0nt-Store/main/index.json"
      and f0nt.get("website") == "https://github.com/YangJiiii/F0nt-Store",
      "F0nt-Store is a labelled built-in font-store source")
check("https://raw.githubusercontent.com/YangJiiii/F0nt-Store/main/index.json" in store
      and 'static let defaultName = "F0nt-Store"' in store
      and 'sourceKey = "samae.fontStore.indexURL"' in store,
      "the store client's default is F0nt-Store, with a separate saved override")
check('case "fontStore":' in sources_view
      and "SamaeFontStoreView()" in sources_view
      and "SamaeFontStore.hasCustomSource" in sources_view
      and "SamaeFontStore.setSource" in sources_view
      and "SamaeFontStore.resetSource" in sources_view
      and "customFontStoreRow" in sources_view
      and "case fontStore" in sources_view
      and "Font-store index URL" in sources_view,
      "the unified Sources screen opens, adds and removes font-store sources")
check("setFontStore" in sources_view and "removeFontStore" in sources_view
      and "Notification.Name" in sources_view
      and ".samaeFontStoreSourceChanged" in store_view,
      "changing the store source refreshes the browser")
check("Manage Sources" in store_view and "SourcesView()" in store_view
      and "Change source" not in store_view and "Store source" not in store_view,
      "store source editing stays in the one Sources screen")
check("FontsHubView()" in tools
      and "Font Store" in fonts_hub and "SamaeFontStoreView()" in fonts_hub
      and "System Font Packs" in fonts_hub and "SamaeFontPacksTool()" in fonts_hub
      and "Font Overwrite" in fonts_hub and "SamaeTerminusSystemFontTool()" in fonts_hub,
      "the Tools Fonts hub exposes the store, pack and system-font workflows")

# --- F0nt store client ------------------------------------------------------
check("CryptoKit" in store and "SHA256()" in store
      and "item.size" in store and "sizeMismatch" in store
      and "hashMismatch" in store and "supportedIndexVersion" in store
      and "maxPackSize = 300 * 1024 * 1024" in store,
      "downloads verify index version, byte size and SHA-256 with a 300 MB limit")
check("SamaeFontPackDownloader" in store and "didWriteData" in store
      and "cancel()" in store and "cacheSize()" in store and "clearCache()" in store
      and "withTaskCancellationHandler" in store,
      "downloads report progress, can be cancelled and have cache clearing")
check("func indexURL(from raw: String)" in store
      and 'https://github.com/" + text' in store
      and "raw.githubusercontent.com/\\(parts[0])/\\(repo)/\\(branch)/index.json" in store,
      "store sources accept an index URL, GitHub repo URL or owner/repository")
check("SamaeFontStoreError" in store and "unsupportedVersion" in store
      and "badSource" in store and "badIndex" in store and "http(" in store,
      "the store reports source, HTTP, index and version errors")
check("searchable" in store_view and "AsyncImage" in store_view
      and "SamaeFontStoreCard" in store_view and "SamaeFontStoreDetail" in store_view
      and "fullScreenCover" in store_view and "MagnifyGesture" in store_view
      and "Download & apply" in store_view and "SamaeFontStore.isCached" in store_view,
      "the store shows previews, search, zoom, download state and one-tap apply")
check("SamaeFontPackApplier.applyPack" in store_view
      and "SamaeFontPackApplier.applyEmojiFile" in store_view
      and "model.respring()" in store_view
      and 'AppStorage("samae.font.autoRespring")' in store_view,
      "the store applies packs or emoji and can respring automatically")
check("SamaeTerminusAccess.ensureAccess" in applier
      and "SamaeTerminusFileBackend.shared.stageOrWriteAsync" in applier
      and "wdb_overwrite_system_file" not in applier
      and "wdb_terminus" not in applier
      and "terminus_sbx_grant_path" not in applier,
      "all writes reuse Samae's Terminus file backend, not F0nt's kernel bridge")

# --- Synthesis, fitting and packs ------------------------------------------
check("enum SamaeFontSynthesis" not in synthesis
      and "enum SamaeClockFontBuilder" in synthesis
      and "enum SamaeStatusBarFontBuilder" in status_builder
      and "SamaeGvarTable" in synthesis and "SamaeGlyphCodec" in synthesis
      and "synthesizeWeight" in synthesis and "gvar" in status_builder,
      "TrueType animation tables, battery weights and clock synthesis are ported")
check("COMPRESSION_BROTLI" in woff2 and "0x774F4632" in woff2
      and "SamaeFontFitter" in woff2 and "woff2CoveringFile" in woff2
      and "compressCollection" in woff2,
      "larger fonts are encoded as WOFF2 (including TTC) and padded to the target")
check('"sfproroundedstatusbar.ttf"' in pack
      and "/System/Library/PrivateFrameworks/UIKitCore.framework/SFProRoundedStatusBar.ttf" in pack
      and "ZIP64" in pack and "encrypted entries" in pack
      and "maxEntrySize = 64 * 1024 * 1024" in pack
      and "normalizedRelativePath" in pack and "components.contains" in pack,
      "pack parsing rejects traversal, encryption, ZIP64 and oversized entries")
check("SamaeFontPack.plan" in applier and "SamaeFontPack.extract" in applier
      and "seenTargets" in applier and "SamaeAppliedFontStore.remember" in applier
      and "SamaeFontBackupStore.ensureBackup" in applier
      and "SamaeFontKeyboardCache.clear" in applier
      and "applyStatusBarFont(fromSFUI:" in applier and "applyClockFont(fromSFUI:" in applier,
      "packs map, back up, remember, pre-clear the keyboard and generate companions")
check("applySystemFontFiles" in applier and "applyEmojiFile" in applier
      and "AppleColorEmoji-160px.ttc" in applier
      and "/System/Library/Fonts/Core/AppleColorEmoji.ttc" in applier,
      "custom system-font and emoji imports are implemented")
check("SamaeSystemFontImportLibrary" in applier and "Apply ZIP Font Pack" in pack_tool
      and "Import System Font Files" in pack_tool and "Import Emoji File" in pack_tool
      and "Apply Imported Fonts" in pack_tool and "Apply Emoji" in pack_tool
      and "Re-apply Keyboard Font" in pack_tool and "Restore Default Fonts" in pack_tool
      and "autoRespring" in pack_tool,
      "the pack screen covers ZIP files, custom font files, emoji, keyboard re-apply and restore")

# --- Backups, re-apply and persistence -------------------------------------
check("enum SamaeFontBackupStore" in backup and "enum SamaeAppliedFontStore" in backup
      and "enum SamaeFontKeyboardCache" in backup
      and "SamaeTerminusGrantPath(directory" in backup
      and "_UIKeyboardCache" in backup,
      "per-build originals, applied records and keyboard cache clear are implemented")
check("stageOrWriteAsync" in backup and "restoreAll" in backup
      and "reapply()" in backup and "isReverted" in backup
      and "isKeyboardFont" in backup and "migrateLegacyBackups" in backup,
      "restore/re-apply uses Samae's writer and migrates the older Samae backups")
check("relativePath: \"FontBackup\"" in persistent
      and "relativePath: \"AppliedFonts\"" in persistent
      and "relativePath: \"SFUI-original.ttf\"" in persistent
      and "relativePath: \"PingFangUI-original.ttc\"" in persistent
      and "SamaeFontBackupStore.migrateLegacyBackups()" in app,
      "font originals and re-apply records live in the persistent backup store")
check('documents.appendingPathComponent("SystemFontImports")' in storage
      and '"FontStore"' in storage
      and "SamaePersistentBackups.removePersistentStore()" in storage,
      "reset clears imports and store cache while keep-backups preserves originals")
check("restoreAll()" in font_tool and "SamaeFontBackupStore.ensureBackup(of: t.systemPath)" in font_tool
      and "SamaeAppliedFontStore.remember" in font_tool
      and "SamaeFontPackApplier.applyStatusBarFont(fromSFUI: sfui)" in font_tool
      and "SamaeFontPackApplier.applyClockFont(fromSFUI: sfui)" in font_tool,
      "Font Overwrite uses the shared backups and regenerates the battery/clock companions")

# --- Attribution and licensing ---------------------------------------------
license_path = SRC / "Core/LICENSE-F0nt-GPL-3.0.txt"
check(license_path.is_file()
      and "GNU GENERAL PUBLIC LICENSE" in text(license_path)
      and "Version 3" in text(license_path),
      "the GPL-3.0 F0nt license ships with the adapted source")
check("Port" in synthesis and "F0nt" in synthesis and "YangJiiii" in synthesis
      and "Ported from F0nt" in pack and "Ported from F0nt" in woff2
      and "Port" in store,
      "adapted source files carry F0nt provenance")
check("**F0nt**" in notices and "GPL-3.0" in notices and "F0nt-Store" in notices
      and ("SamaeFontPackApplier" in notices or "SamaeFont*" in notices),
      "third-party notices credit F0nt and F0nt-Store")
check('name: "F0nt"' in about and "F0nt-Store (default font source)" in about
      and "WDBFontOverwrite (F0nt lineage)" in about,
      "Credits & Licenses surfaces F0nt, F0nt-Store and WDBFontOverwrite")

# --- Compiled host regression ------------------------------------------------
with tempfile.TemporaryDirectory(prefix="samae-f0nt-host-") as tmp:
    tmp_path = pathlib.Path(tmp)
    root = tmp_path / "fonts"
    (root / "Core").mkdir(parents=True)
    (root / "CoreUI").mkdir(parents=True)
    (root / "Core/SFUI.ttf").write_bytes(b"original-sfui")
    (root / "CoreUI/Keycaps.ttc").write_bytes(b"original-keycaps")
    archive_path = tmp_path / "pack.zip"
    with zipfile.ZipFile(archive_path, "w", zipfile.ZIP_DEFLATED) as archive:
        archive.writestr("Core/SFUI.ttf", b"pack-sfui-data" * 10)
        archive.writestr("CoreUI/Keycaps.ttc", b"pack-keycaps-data" * 10)
        archive.writestr("Flat/SFUI.ttf", b"duplicate-target")
        archive.writestr("../evil.ttf", b"evil")
        archive.writestr("Unknown/Nope.ttf", b"nope")
        archive.writestr("__MACOSX/Core/._SFUI.ttf", b"meta")
    host = tmp_path / "main.swift"
    host.write_text(
        "import Foundation\n"
        "let zipURL = URL(fileURLWithPath: \"" + str(archive_path) + "\")\n"
        "let root = \"" + str(root) + "\"\n"
        "let data = try Data(contentsOf: zipURL)\n"
        "let plan = try SamaeFontPack.plan(archiveData: data, fontsRoot: root, external: [:]) { FileManager.default.fileExists(atPath: $0) }\n"
        "print(\"plan jobs=\\(plan.jobs.count) skipped=\\(plan.skipped.count)\")\n"
        "for job in plan.jobs {\n"
        "    let out = try SamaeFontPack.extract(entry: job.entry, from: data)\n"
        "    print(\"extract \\(job.relativeName) \\(out.count)\")\n"
        "}\n"
        "print(\"traversal=\\(SamaeFontPack.normalizedRelativePath(\"../evil.ttf\") == nil) hidden=\\(SamaeFontPack.normalizedRelativePath(\"__MACOSX/Core/._SFUI.ttf\") == nil)\")\n"
        "let short = SamaeFontStore.indexURL(from: \"YangJiiii/F0nt-Store\")?.absoluteString ?? \"nil\"\n"
        "let tree = SamaeFontStore.indexURL(from: \"https://github.com/YangJiiii/F0nt-Store/tree/dev\")?.absoluteString ?? \"nil\"\n"
        "let http = SamaeFontStore.indexURL(from: \"http://example.com/index.json\")\n"
        "print(\"index short=\\(short)\")\n"
        "print(\"index tree=\\(tree) httpNil=\\(http == nil)\")\n"
        "let catalog = try JSONDecoder().decode(SamaeFontCatalog.self, from: Data(\"{\\\"version\\\":1,\\\"fonts\\\":[{\\\"id\\\":\\\"demo\\\",\\\"name\\\":\\\"Demo\\\",\\\"file\\\":\\\"fonts/demo/demo.zip\\\",\\\"size\\\":123,\\\"sha256\\\":\\\"00\\\",\\\"type\\\":\\\"emoji\\\",\\\"minIOS\\\":\\\"27.0\\\",\\\"maxIOS\\\":\\\"27.2.1\\\",\\\"description\\\":{\\\"en\\\":\\\"Demo font\\\",\\\"vi\\\":\\\"Font mau\\\"}}]}\".utf8))\n"
        "let item = catalog.fonts[0]\n"
        "print(\"catalog \\(item.id) emoji=\\(item.isEmoji) ios=\\(item.supports(iosVersion: \"27.1\")) older=\\(item.supports(iosVersion: \"26.6\")) newer=\\(item.supports(iosVersion: \"27.3\"))\")\n"
        "let sfns = try Data(contentsOf: URL(fileURLWithPath: \"/System/Library/Fonts/SFNS.ttf\"), options: [.mappedIfSafe])\n"
        "if case .success(let battery) = SamaeStatusBarFontBuilder.build(sfui: sfns, template: sfns, length: sfns.count) {\n"
        "    print(\"battery \\(battery.count == sfns.count) fvar=\\(battery.range(of: Data(\"fvar\".utf8)) != nil) gvar=\\(battery.range(of: Data(\"gvar\".utf8)) != nil)\")\n"
        "} else { print(\"battery failed\") }\n"
        "let ttc = try Data(contentsOf: URL(fileURLWithPath: \"/System/Library/Fonts/Helvetica.ttc\"), options: [.mappedIfSafe])\n"
        "if case .success(let clock) = SamaeClockFontBuilder.build(source: sfns, template: ttc) {\n"
        "    print(\"clock \\(clock.count == ttc.count) ttcf=\\(clock.starts(with: Data(\"ttcf\".utf8)))\")\n"
        "} else { print(\"clock failed\") }\n"
        "let arial = try Data(contentsOf: URL(fileURLWithPath: \"/System/Library/Fonts/Supplemental/Arial.ttf\"), options: [.mappedIfSafe])\n"
        "switch SamaeFontFitter.fit(arial, targetSize: 500_000) {\n"
        "case .fits(let fitted, let compressed):\n"
        "    print(\"woff2 \\(compressed) magic=\\(fitted.starts(with: Data(\"wOF2\".utf8))) declared=\\(fitted[8...11].reduce(0) { ($0 << 8) | Int($1) }) target=500000\")\n"
        "case .tooLarge: print(\"woff2 too-large\")\n"
        "}\n",
        encoding="utf-8")
    compiler = subprocess.run(
        [
            "xcrun", "swiftc", "-O",
            str(SRC / "Core/SamaeFontPack.swift"),
            str(SRC / "Core/SamaeFontSynthesis.swift"),
            str(SRC / "Core/SamaeStatusBarFontBuilder.swift"),
            str(SRC / "Core/SamaeFontWoff2.swift"),
            str(SRC / "Core/SamaeFontStore.swift"),
            str(host),
            "-o", str(tmp_path / "check"),
        ],
        capture_output=True, text=True)
    if compiler.returncode != 0:
        print("swiftc output:\n" + compiler.stderr[-4000:])
    check(compiler.returncode == 0, "the pure font core compiles on macOS")
    if compiler.returncode == 0:
        run = subprocess.run([str(tmp_path / "check")], capture_output=True, text=True)
        out = run.stdout + run.stderr
        print(out.rstrip())
        check(run.returncode == 0 and "plan jobs=2 skipped=1" in out,
              "host: ZIP packs map only existing targets and dedupe")
        check("extract Core/SFUI.ttf 140" in out
              and "extract CoreUI/Keycaps.ttc 170" in out
              and "traversal=true hidden=true" in out,
              "host: deflated entries extract and traversal/hidden paths are rejected")
        check("index short=https://raw.githubusercontent.com/YangJiiii/F0nt-Store/main/index.json" in out
              and "index tree=https://raw.githubusercontent.com/YangJiiii/F0nt-Store/dev/index.json" in out
              and "httpNil=true" in out,
              "host: store source URLs normalize and non-HTTPS sources are refused")
        check("catalog demo emoji=true ios=true older=false newer=false" in out,
              "host: the store index decodes emoji packs and enforces its iOS range")
        check("battery true fvar=true gvar=true" in out,
              "host: the battery builder keeps a variable weight axis")
        check("clock true ttcf=true" in out,
              "host: the Lock Screen clock builder produces a valid TTC")
        check("woff2 true magic=true declared=500000 target=500000" in out,
              "host: WOFF2 compression fits and declares the original target size")

print("SUMMARY", "PASS" if ok else "FAIL")
raise SystemExit(0 if ok else 1)
