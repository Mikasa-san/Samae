#!/usr/bin/env python3
"""Unified Sources screen, removed duplicate source UIs and persistent backups."""
import json
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


sources_view = text(SRC / "App/SourcesView.swift")
sources_json = json.loads(text(SRC / "Resources/BuiltInSources.json"))["sources"]
sileo_browser = text(SRC / "App/SileoRepoBrowser.swift")
native_tool = text(SRC / "App/SamaeNativeSourcesTool.swift")
tools = text(SRC / "App/ToolsView.swift")
settings = text(SRC / "App/SettingsView.swift")
poster = text(SRC / "App/PosterTool.swift")
tendies = text(SRC / "Core/TendiesCatalog.swift")
app_source = text(SRC / "SamaeStudio/Helpers/AppSourceManager.swift")
native_header = text(SRC / "Access/SamaeNative/runtime/Sources.h")
native_ui = text(SRC / "Access/SamaeNative/runtime/SourcesUI.m")
runtime_h = text(SRC / "Access/SamaeNative/SamaeNativeRuntime.h")
runtime_m = text(SRC / "Access/SamaeNative/SamaeNativeRuntime.m")
bridge = text(SRC / "Access/CardFace-Bridging-Header.h")

by_id = {entry["id"]: entry for entry in sources_json}
check(set(by_id) == {"samae-app", "jinsb-native", "cyanide-terminus", "sileo-themes",
                     "f0nt-store"},
      "the built-in source list defines Samae, JinSB, companion app, theme and default font-store repositories")
check(by_id["samae-app"]["name"] == "Samae"
      and by_id["samae-app"]["kind"] == "app"
      and by_id["samae-app"]["purpose"] == "App updates"
      and "Mikasa-san/Samae/main/repo/apps.json" in by_id["samae-app"]["url"],
      "the Samae entry is labelled as this project's app-update source")
check(by_id["jinsb-native"]["name"] == "JinSB native tweaks"
      and by_id["jinsb-native"]["kind"] == "native"
      and by_id["jinsb-native"]["url"] == "samae://default"
      and "JinSB" in by_id["jinsb-native"]["description"]
      and "34306/jinsb" in by_id["jinsb-native"]["website"],
      "the JinSB entry is labelled as the native JavaScript tweak source")
check(by_id["cyanide-terminus"]["name"] == "Cyanide Terminus"
      and by_id["cyanide-terminus"]["kind"] == "app"
      and by_id["cyanide-terminus"]["purpose"] == "Companion app source"
      and "kolbicz/Cyanide-terminus/main/source.json" in by_id["cyanide-terminus"]["url"],
      "the Cyanide Terminus entry is labelled as a companion app source")
check(by_id["sileo-themes"]["name"] == "siieo.github.io"
      and by_id["sileo-themes"]["kind"] == "sileo"
      and by_id["sileo-themes"]["purpose"] == "Themes and fonts (.deb)"
      and by_id["sileo-themes"]["url"] == "https://siieo.github.io/",
      "the siieo entry is labelled as the theme and font .deb repository")
check(by_id["f0nt-store"]["name"] == "F0nt-Store"
      and by_id["f0nt-store"]["kind"] == "fontStore"
      and by_id["f0nt-store"]["purpose"] == "Font store"
      and by_id["f0nt-store"]["url"].endswith("/F0nt-Store/main/index.json"),
      "the F0nt-Store entry is the built-in default font source")

check("BuiltInSources" in sources_view and "SourceAddSheet" in sources_view
      and "SourcesModel" in sources_view and "Add Source" in sources_view,
      "the unified Sources screen loads the labelled built-in list and owns Add Source")
check(sources_view.count("showingAdd = true") == 1
      and sources_view.count('Label(L("Add Source")') == 1,
      "the Sources screen exposes one Add Source button")
check("sources_all()" in sources_view and "sources_add(" in sources_view
      and "sources_remove(" in sources_view and "sources_refresh(nil)" in sources_view,
      "native tweak sources are listed and managed through the native source manager")
check("sileo.addRepository" in sources_view and "sileo.removeRepository" in sources_view
      and "SileoPackageIndex.defaultRepository" in sources_view,
      "theme and font repositories are added and removed from the same source list")
check('UserDefaults.standard.set(value, forKey: "wallpaperRepoURL")' in sources_view
      and 'removeObject(forKey: "wallpaperRepoURL")' in sources_view
      and "Custom wallpaper feed" in sources_view,
      "the custom wallpaper feed is managed from the same source list")
check("case native" in sources_view and "case sileo" in sources_view
      and "case fontStore" in sources_view and "case wallpaper" in sources_view
      and "Native tweaks (JinSB format)" in sources_view
      and "Themes and fonts (.deb)" in sources_view and "Font store" in sources_view
      and "Wallpaper feed" in sources_view,
      "the single Add Source flow offers native tweaks, .deb repositories, font stores and wallpaper feeds")
check("AppSourceView()" in sources_view and "ExternalAppSourceView" in sources_view
      and "SamaeNativeSourcesTool()" in sources_view,
      "the unified list links to app updates, companion app details and the native tweak browser")
check("appSource.activeAltStoreRepoURL" in sources_view
      and "source.purpose" in sources_view and "source.description" in sources_view,
      "source rows show purpose, description and the live app source URL")
check("nativeSourcesSupported" in sources_view
      and "SamaeTerminusAccess.isSupported" in sources_view
      and 'model.builtIns.filter { $0.kind != "native" || nativeSourcesSupported }' in sources_view
      and ".filter { $0 != .native || allowsNative }" in sources_view
      and "if !allowsNative && kind == .native" in sources_view,
      "native JinSB sources and the native add option stay behind the iOS 27 gate")

check("SourcesView()" in settings and "AppSourceView()" not in settings
      and "App Source & Updates" not in settings,
      "Settings has one Sources entry and no second app-source entry")
check('ToolGroup(title: "Native Tweaks"' in tools
      and "SamaeNativeSourcesTool()" not in tools
      and "Tweak Sources" not in tools
      and "SamaeNativeTool()" in tools,
      "Tools no longer duplicates source management; the native runtime remains")
check("SourcesView()" in tools and "AppSourceView()" not in tools,
      "the update banner opens the unified Sources screen")
check("SamaeTerminusHiddenSpringBoardTool" not in tools
      and not (SRC / "Access/Terminus/UI/SamaeTerminusHiddenSpringBoardTool.swift").exists(),
      "Hidden SpringBoard Settings is gone from the Tools list and source tree")

check("Manage Sources" in sileo_browser and "NavigationLink" in sileo_browser
      and "SourcesView()" in sileo_browser and "Add Sileo Repository" not in sileo_browser
      and "showingAddRepository" not in sileo_browser and "Delete Repository" not in sileo_browser,
      "the .deb browser keeps browsing but sends source changes to the unified screen")
check("SamaeNativeRuntimeCreateSourcesBrowserViewController" in native_tool
      and "Open Sources" not in native_tool,
      "the native tweak browser no longer contains an add-source flow")
check("@property (nonatomic) BOOL readOnly;" in native_header
      and "if (!self.readOnly)" in native_ui and "!self.readOnly" in native_ui
      and "SamaeNativeRuntimeCreateSourcesBrowserViewController" in runtime_h
      and "sources.readOnly = YES;" in runtime_m,
      "native source browsing is read-only while Settings > Sources owns add and remove")
check("refreshSourceFromDefaults" in poster and "SourcesView()" in poster
      and "openSourceEditor" not in poster and "showSource" not in poster,
      "the wallpaper browser no longer edits a source and refreshes after the unified screen")
check("refreshSourceFromDefaults" in tendies
      and 'UserDefaults.standard.string(forKey: Self.repoKey)' in tendies,
      "the wallpaper browser picks up the feed selected in Sources")
check("addToSigningClient" in app_source and "sourceURL: String" in app_source,
      "app sources can be added to any signing tool from the unified list")
check("Sources.h" in bridge and "SamaeNativeRuntime.h" in bridge,
      "the Swift Sources screen can call both source managers")

# Persistent backup source checks.
backup = text(SRC / "Core/SamaePersistentBackups.swift")
card_app = text(SRC / "App/CardFaceApp.swift")
app_model = text(SRC / "App/AppModel.swift")
backups_view = text(SRC / "App/BackupsView.swift")
storage = text(SRC / "Core/StorageMigration.swift")
sileo_core = text(SRC / "Core/SileoPackageSupport.swift")

check('fileURLWithPath: "/private/var/mobile/Media/Samae/Backups"' in backup,
      "backups use a persistent folder outside the app container")
for item in [
    "Samae/StatusBarBackup", "Samae/PreferenceBackups", "Samae/ToneBackups",
    "Samae/ResolutionBackup", "Samae/ProfileBackups", "Samae/SystemActionsBackup",
    "Samae/DialerBackups", "Samae/CarPlayWallpaperBackups", "Samae/Badges/Backups",
    "Samae/IconTheme/Backups", "Samae/IconTheme/records.json",
    "Samae/PosterBoardBackups", "Samae/LayoutBackups", "Samae/ControlCenterBackups",
    "Samae/DaemonBackups", "CardFace/Backups", "CardFace/applied.json",
    "mobilegestalt-backup.plist", "ShortcutOptionsBackups",
    "SamaeTerminusClockFontOriginals", "SamaeTerminusKeyboardSkinOriginals",
    "KeypadArtworkOriginals", "Samae/AppSounds", "Samae/LaunchImages",
]:
    check(item in backup, f"backup item is persistent: {item}")
check("createSymbolicLink" in backup and "destinationOfSymbolicLink" in backup
      and "createSymbolicLink(at: local, withDestinationURL: remote)" in backup,
      "existing app-container backup paths are migrated and replaced by symlinks")
check("#if DEBUG" in backup and "testRootURL" in backup
      and "testDocumentsURL" in backup and "testApplicationSupportURL" in backup,
      "the migration helper has isolated host-side paths for its regression test")
check("SamaePersistentBackups.prepare()" in card_app
      and card_app.index("SamaePersistentBackups.prepare()")
      < card_app.index("AppDataReset.applyPending()"),
      "backup migration runs before app data reset and before tools can use backups")
check("SamaePersistentBackups.prepare()" in app_model
      and "SamaePersistentBackups.isPersistent" in app_model,
      "backup migration retries after the access route becomes available")
check("SamaePersistentBackups.rootURL.path" in backups_view
      and "Deleting and reinstalling Samae keeps them here" in backups_view,
      "the Backups screen explains and shows the persistent storage location")
check("model.ensureAccessReady()" in backups_view
      and "model.reloadBackups()" in backups_view
      and "func reloadBackups()" in app_model,
      "opening Backups establishes access, prepares the links and reloads card backups")
check("SamaePersistentBackups.removePersistentStore()" in storage
      and "if self == .everything" in storage and "DaemonBackups" in storage,
      "Reset Everything removes persistent backups while the normal reset keeps them")
check("if let builtIn = SileoPackageIndex.normalizeRepositoryURL" in sileo_core
      and "!saved.contains(builtIn)" in sileo_core,
      "the built-in siieo repository is restored if an older build removed it")

# A real migration test: compile the helper for macOS with its DEBUG-only path
# injection, then simulate an install, a merge, an app deletion and a full reset.
helper = SRC / "Core/SamaePersistentBackups.swift"
harness = ROOT / "tests/sources-backups/main.swift"
with tempfile.TemporaryDirectory(prefix="samae-persistent-backup-") as td:
    td = pathlib.Path(td)
    binary = td / "backup-migration-test"
    build = subprocess.run([
        "xcrun", "swiftc", "-D", "DEBUG", str(helper), str(harness), "-o", str(binary),
    ], capture_output=True, text=True, timeout=300)
    check(build.returncode == 0,
          "the persistent-backup migration test compiles")
    if build.returncode != 0:
        print(build.stderr[-2500:])
    else:
        root = td / "root"
        docs = td / "Documents"
        support = td / "Library/Application Support"
        for path in (root, docs, support):
            path.mkdir(parents=True, exist_ok=True)
        result = subprocess.run([str(binary), str(root), str(docs), str(support)],
                                capture_output=True, text=True, timeout=120)
        print(result.stdout, end="")
        if result.stderr:
            print(result.stderr[-1500:])
        check(result.returncode == 0 and "FAIL " not in result.stdout,
              "the persistent-backup migration test passes")

raise SystemExit(0 if ok else 1)
