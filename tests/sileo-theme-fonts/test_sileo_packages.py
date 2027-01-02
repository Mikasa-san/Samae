#!/usr/bin/env python3
"""Sileo repositories and .deb packages for themes and fonts.

The shared package layer reads a Sileo Packages index (xz, gzip, bzip2 or
lzma), downloads theme/font .deb files, verifies their hashes, and extracts
.theme folders and font files. It keeps the original .deb, the .theme folders
in Documents/Themes and the fonts in Font Overwrite's local library so they can
be reused later.
"""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
CORE = ROOT / "Sources/Core/SileoPackageSupport.swift"
STORE = ROOT / "Sources/Core/SileoRepoStore.swift"
BROWSER = ROOT / "Sources/App/SileoRepoBrowser.swift"
SNOWBOARD = ROOT / "Sources/Access/Terminus/UI/SnowBoardThemeTool.swift"
ICON = ROOT / "Sources/App/IconThemeTool.swift"
FONT = ROOT / "Sources/Access/Terminus/UI/SamaeTerminusSystemFontTool.swift"
FONT_SUPPORT = ROOT / "Sources/Access/Terminus/UI/SamaeTerminusFontSupport.swift"
PROJECT = ROOT / "project.yml"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return path.read_text(errors="ignore")


core = text(CORE)
store = text(STORE)
browser = text(BROWSER)
snowboard = text(SNOWBOARD)
icon = text(ICON)
font = text(FONT)
font_support = text(FONT_SUPPORT)
project = text(PROJECT)

# Dependency and archive support.
check('SWCompression' in project and 'exactVersion: 4.9.1' in project
      and '- package: SWCompression' in project,
      "SWCompression 4.9.1 is a linked package dependency")
check('import SWCompression' in core and 'import CryptoKit' in core,
      "the package layer uses SWCompression and CryptoKit")
check('!<arch>\\n' in core and 'debian-binary' in core
      and 'control.tar' in core and 'data.tar' in core,
      "Debian ar members and both tar members are parsed")
check('hasSuffix(".xz")' in core and 'hasSuffix(".gz")' in core
      and 'hasSuffix(".bz2")' in core and 'hasSuffix(".lzma")' in core,
      "xz, gzip, bzip2 and lzma members are decompressed")
check('Zstandard (.zst) packages are not supported' in core,
      "unsupported zstd is reported clearly instead of failing silently")
check('SileoPackageError.packageHashMismatch' in core
      and 'SileoPackageError.packageSizeMismatch' in core
      and 'SHA256' in core and 'MD5sum' in core,
      "downloads verify repository size and checksums")

# Repository index.
check('defaultRepository = "https://siieo.github.io/"' in core,
      "siieo.github.io is the default Sileo source")
for variant in ["Packages.xz", "Packages.gz", "Packages.bz2", "Packages.lzma", "Packages"]:
    check(variant in core, f"the index reader tries {variant}")
check('DebianFields.stanzas' in core and 'line.firstIndex(of: ":")' in core
      and 'section.lowercased().contains("theme")' in core
      and 'value.hasPrefix("font")' in core,
      "Debian stanzas and theme/font sections are classified")
check('normalizeRepositoryURL' in core and 'packages.xz' in core
      and 'components.path' in core,
      "repository URLs are normalized and index filenames stripped")
check('SavedSileoPackage' in core and 'makeID' in core
      and 'repositoryURL' in core and 'debPath' in core,
      "saved package records include the repository and the local .deb path")

# Persistence and extraction destinations.
check('Samae/Packages' in core and 'themesRoot' in core and 'CustomFonts' in core,
      "original debs, .theme folders and fonts have persistent destinations")
check('themeFolders()' in core
      and 'lastPathComponent.lowercased().hasSuffix(".theme")' in core
      and 'IconBundles' in core,
      "theme folders with .theme names or IconBundles can be listed for reuse")
check('themes: result.themes.map' in store and 'fontNames: result.fonts.map' in store
      and 'upsert(record)' in store,
      "both themes and fonts are saved in package records")
check('savedPackagesKey' in core and 'repositoriesKey' in core
      and 'UserDefaults.standard' in core,
      "repositories and saved packages survive relaunches")
check('downloadedAt: Date()' in store and 'SileoPackageStorage.saveSavedPackages' in store,
      "downloaded packages are timestamped and persisted")
check('openSaved(_ record' in store and 'deleteSaved(_ record' in store
      and 'absoluteURL(forRelativePath: record.debPath)' in store,
      "saved packages can be reopened or deleted later")

# Theme/font extraction.
check('themeRoot(for components' in core and 'Library' in core and 'Themes' in core
      and '.theme' in core,
      "theme roots are found from Library/Themes, .theme names and IconBundles")
check('extractThemes(from: entries, to: paths.themesRoot)' in core
      and 'extractFonts(from: entries)' in core,
      "theme extraction writes to Documents/Themes and fonts to a local temp handoff")
check('fontExtensions: Set<String> = ["ttf", "ttc", "otf", "otc"]' in core
      and 'regularFiles(from: entries)' in core
      and '!components.contains(where:' in core,
      "font extraction covers font files and rejects unsafe paths")
check('noThemes' in core and 'noFonts' in core
      and 'No .ttf, .ttc or .otf fonts were found' in core,
      "empty theme/font packages report specific errors")
check('downloadAndExtract(package:' in core and 'importLocalDeb(_ source' in core
      and 'URLSession.shared.download(from: remote)' in core,
      "remote packages and local .deb files share one extraction path")

# Shared store and UI.
check('static let shared = SileoRepoStore()' in store
      and 'func addRepository' in store and 'func refresh() async' in store
      and 'Task.detached(priority: .userInitiated)' in store,
      "a shared store refreshes repositories and extracts packages off the main thread")
check('savedRecord(for package:' in store and 'savedPackages(for kind:' in store,
      "the store can match a package to its saved download and filter by kind")
check('SileoRepoBrowser' in browser and 'Import .deb File' in browser
      and 'Manage Sources' in browser and 'Saved Packages' in browser
      and 'NavigationLink {\n                SourcesView()' in browser
      and 'SamaeTerminusCopyDocumentPicker(types: [SileoDebType.deb]' in browser,
      "the shared browser browses saved packages, imports .deb files and links to the unified Sources screen")
check('SileoThemeChoiceSheet' in browser and 'result.themes.count > 1' in browser
      and 'onTheme?(theme)' in browser and 'onFonts?(result.fonts)' in browser,
      "multi-theme packages let the user choose; themes and fonts reach their callers")
check('The built-in siieo.github.io repository is always included' in browser
      and 'defaultRepository = "https://siieo.github.io/"' in core
      and 'if let builtIn = SileoPackageIndex.normalizeRepositoryURL' in core,
      "the default siieo repository is always kept and explained in the unified source flow")

# SnowBoard Lite.
check('Sileo Repositories & .deb' in snowboard
      and 'SileoRepoBrowser(kind: .theme)' in snowboard
      and 'SileoPackageStorage.themeFolders()' in snowboard,
      "SnowBoard Lite opens the shared Sileo browser and lists saved themes")
check('Downloaded .deb themes and .theme folders' in snowboard
      and 'removeSavedTheme' in snowboard,
      "extracted themes are offered again and can be removed from SnowBoard Lite")

# Icon Themes.
check('Browse Sileo theme packages' in icon
      and 'SileoRepoBrowser(kind: .theme)' in icon
      and 'readFolder(url)' in icon,
      "Icon Themes can apply a theme delivered by a Sileo repository or .deb")

# Font Overwrite.
check('Import Local Fonts (.ttf / .ttc / .otf / .deb)' in font
      and 'Browse Sileo Font Repositories' in font
      and 'SileoRepoBrowser(kind: .font)' in font,
      "Font Overwrite accepts .deb files and opens the Sileo font browser")
check('fontAndDebTypes' in font_support and 'SileoDebType.deb' in font_support
      and 'SamaeTerminusCopyDocumentPicker(types: SamaeTerminusFontTypes.fontAndDebTypes)' in font,
      "the local font picker includes the Debian package type")
check('sileo.importLocalDeb(url, kind: .font)' in font
      and 'importExtractedFonts' in font and 'catalog.importLocalFont(from: fontURL)' in font,
      "fonts extracted from a .deb are imported into the saved local font library")
check('Kept in Samae > Packages' in font or 'kept in Samae > Packages' in font,
      "Font Overwrite explains where the original font packages are kept")

# Sample packages must never be hard-coded.
check('05bc7ba7c1c03aa3720e70e3f8754dbc' not in core + store + browser
      and 'FelicityPro' not in core + store + browser
      and '/Users/hitori/Downloads' not in core + store + browser + font + snowboard + icon,
      "no sample package paths are compiled into the app")

# Release metadata.
changelog_json = json.loads(text(ROOT / "Sources/Resources/changelog.json"))
latest = changelog_json["versions"][0]
sileo = next(v for v in changelog_json["versions"] if v["version"] == "3.9.4")
previous_port = next(v for v in changelog_json["versions"] if v["version"] == "3.9.5")
snowboard = next(v for v in changelog_json["versions"] if v["version"] == "3.9.6")
release_397 = next(v for v in changelog_json["versions"] if v["version"] == "3.9.7")
release_398 = next(v for v in changelog_json["versions"] if v["version"] == "3.9.8")
release_3910 = next(v for v in changelog_json["versions"] if v["version"] == "3.9.10")
release_3911 = next(v for v in changelog_json["versions"] if v["version"] == "3.9.11")
release_3912 = next(v for v in changelog_json["versions"] if v["version"] == "3.9.12")
check(latest["version"] == "3.9.13"
      and "Profiles" in json.dumps(latest, ensure_ascii=False)
      and "root helper" in json.dumps(latest, ensure_ascii=False)
      and "Samae JB" in json.dumps(latest, ensure_ascii=False)
      and "Samae JB" in json.dumps(release_3912, ensure_ascii=False)
      and "rootless" in json.dumps(release_3912, ensure_ascii=False)
      and "RootHide" in json.dumps(release_3912, ensure_ascii=False)
      and "TrollStore" in json.dumps(release_3912, ensure_ascii=False)
      and "WebClips" in json.dumps(release_3911, ensure_ascii=False)
      and "Assets.car" in json.dumps(release_3911, ensure_ascii=False)
      and "carrier" in json.dumps(release_3911, ensure_ascii=False)
      and "Stop Terminus" in json.dumps(release_3910, ensure_ascii=False)
      and "JinSB 2.6.0" in json.dumps(release_3910, ensure_ascii=False)
      and "Beta 12" in json.dumps(release_3910, ensure_ascii=False)
      and "F0nt-Store" in json.dumps(release_398, ensure_ascii=False)
      and "F0nt" in json.dumps(release_398, ensure_ascii=False)
      and "Sources" in json.dumps(release_397, ensure_ascii=False)
      and "SnowBoard" in json.dumps(snowboard, ensure_ascii=False)
      and "upstream Terminus" in json.dumps(previous_port, ensure_ascii=False)
      and sileo["version"] == "3.9.4"
      and "Sileo" in json.dumps(sileo, ensure_ascii=False)
      and "3.9.4 (39)" in sileo["notes"] and sileo["items"],
      "in-app release notes list 3.9.13 Profiles root-helper fix, keep the 3.9.12 Samae JB for rootless/RootHide/TrollStore, 3.9.11 icon/WebClips recovery, 3.9.10 Stop Terminus/JinSB/Beta 12, 3.9.8 F0nt, 3.9.7 Sources, 3.9.6 SnowBoard and 3.9.5 Terminus notes, and still list the 3.9.4 Sileo/package features")
check('MARKETING_VERSION: "3.9.13"' in project
      and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
check("## 3.9.13" in text(ROOT / "CHANGELOG.md")
      and "source-3.9.13-blue" in text(ROOT / "README.md")
      and "What’s new in 3.9.13" in text(ROOT / "README.md"),
      "source release metadata is 3.9.13 (48)")
check((ROOT / "docs/sileo-packages.md").is_file()
      and "zstd" in text(ROOT / "docs/sileo-packages.md")
      and "Documents/Themes" in text(ROOT / "docs/sileo-packages.md"),
      "the Sileo/package documentation covers storage and format limits")

raise SystemExit(0 if ok else 1)
