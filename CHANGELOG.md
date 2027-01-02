# Samae changelog

## 3.9.13 (2027-01-02)

Fixes **Configuration Profiles** in the jailbreak edition. Reading `CloudConfigurationDetails.plist` worked through direct `no-sandbox` access, but writing it failed with “Read/write failed: Permission denied” because the SystemGroup file is root-owned and the app runs as mobile.

- **Profiles fix.** `ProfileStore` writes through `Hotd0g.write`, `writeCreating` or `remove`. In the jailbreak target, a direct open that fails with `EACCES`/`EPERM` now falls back to a bundled one-shot root helper. The helper opens the regular file with `O_NOFOLLOW`, preserves owner and mode, clears and restores the immutable/append flags, writes the bytes and fsyncs. Restoration and footnote creation/removal use the same path. Ordinary own-file writes still take the direct syscall route.
- **Root helper.** `SamaeJB.app/Helpers/SamaeRootHelper` is a small arm64e C executable, not a daemon. It accepts one `write` (create or existing) or `remove` operation, rejects non-regular/symlink targets, caps input at 32 MB, and exits immediately. It refuses to run unless its real helper path is `<app>/Helpers/SamaeRootHelper` and the kernel-reported parent executable is `<app>/SamaeJB`; it also requires effective uid 0.
- **Bundle and entitlement changes.** `SamaeJB.entitlements` gains `com.apple.private.persona-mgmt`; the widget and helper do not. The app first launches the helper with the root persona (the TrollStore path), then falls back to a normal spawn when the helper reported that it was not root. The rootless and RootHide `postinst` scripts chown the helper to `0:0` and chmod it `4755`, installing a setuid-root fallback for bootstraps that do not allow persona adoption. The helper itself has its own minimal entitlements.
- **Packaging.** `build-jailbreak.sh` compiles the helper with the iOS SDK for arm64e (`-Wall -Wextra -Werror`), ldid-signs it, embeds it at `Helpers/SamaeRootHelper`, verifies its signed entitlements, and includes it in the rootless `.deb`, RootHide `.deb` and TrollStore `.tipa`. RootHide also gets a `Helpers/.jbroot` loader link. The normal IPA target is unchanged and keeps its existing Terminus/hotd0g routes.
- **Diagnostics.** **Test Access** now performs a root-helper probe after the direct checks. The report shows `Root helper` as working when it can launch the helper as root; if the helper, persona or setuid fallback is unavailable, that line reports the specific reason. The helper probe is the same parent-checked binary; it is a no-op after the uid check.
- **Validation.** **40 test files / 1,321 checks** pass, including the Profiles/root-helper checks. The normal Release IPA and the rootless `.deb`, RootHide `.deb` and TrollStore `.tipa` build, sign and verify. No phone operations were performed; runtime behavior on iOS is compile and static checked only.

## Build

- Version **3.9.13 (48)**, arm64e. The normal IPA and all three Samae JB packages are rebuilt at this version.

## 3.9.12 (2027-01-02)

Adds a separate jailbreak edition, **Samae JB**, with direct filesystem access. The same app is packaged for **rootless** jailbreaks, **RootHide** and **TrollStore**, while the normal Samae IPA and its Terminus/hotd0g routes remain unchanged.

- **Separate app and identity.** A `SamaeJB` target and `SamaeJBWidgets` extension compile the same sources with `SAMAESP_JAILBREAK`. They use the new `com.hitori.samae.jb` app and `com.hitori.samae.jb.Widgets` widget IDs, display name **Samae JB**, and App Group `group.com.hitori.samae.jb`. The normal IPA keeps its `Samae` name and identity. Control widget kinds are derived from the widget's bundle ID, so normal Samae and Samae JB can be installed together without Control Center kind collisions. The separate edition does not offer the normal IPA as an in-app update; it points users to their package manager or TrollStore.
- **Direct access only.** The jailbreak target never starts Terminus, even on iOS 27.0–27.2.1. `SamaeTerminusAccess.isSupported` is false for that target, launch skips both the Terminus and hotd0g/Splork branches, `forceEstablishAccess` returns the direct no-sandbox probe result, and MobileGestalt fails closed instead of running Splork if the entitlement is missing. In the jailbreak build, `Hotd0g.grant`, file reads/writes and grants require direct access and do not fall back to XPC; the ordinary hotd0g wrapper is still used as the local file API where it already has a direct syscall fast path.
- **Jailbreak signing.** `SamaeJB.entitlements` declares `platform-application`, `no-sandbox`, `storage.AppBundles`, `storage.AppDataContainers`, the WebClips/status-bar capabilities and the edition's App Group. It intentionally omits `no-container`, `jb.pmap_cs_custom_trust`, H11ANE/ANE and the Terminus IOKit set so the app keeps a normal data container. The widget has its own direct-access entitlement set. Neither package installs a setuid helper, root daemon or uid-0 spawn path.
- **Direct-only UI and diagnostics.** Settings shows **Access Connected / Direct Access Unavailable** with no carrier button, hides Sandbox Token and gates Experimental Terminus by the support predicate; Run/Stop Terminus and native-runtime entries are hidden through the existing support gates. **Test Access** uses direct syscalls and reports representative locations, the App Group and the MobileGestalt cache without connecting to hotd0g. Font store, font replacement, clock/keyboard and SnowBoard screens that need Terminus stay browsable/importable, but their notices say **Unavailable in Samae JB** and apply/restore remains disabled; they never start Terminus. Icon Themes uses direct WebClips, and icon/Liquid Glass failures explain that the jailbreak or TrollStore signature must be reinstalled instead of asking for a carrier or helper.
- **Rootless package.** `scripts/build-jailbreak.sh` builds the arm64e **SamaeJB** app, `ldid`-signs the widget first and then the app with the new entitlements, checks the resulting entitlements, and builds an xz-compressed Debian package with payload `var/jb/Applications/SamaeJB.app`. Its control uses `Package: com.hitori.samae.jb`, `Architecture: iphoneos-arm64`, `Depends: firmware (>= 26.0), uikittools`; `postinst` calls `uicache -p /var/jb/Applications/SamaeJB.app`.
- **RootHide package.** The RootHide package ships the same signed app at `Applications/SamaeJB.app` (unprefixed), declares `Architecture: iphoneos-arm64e`, and includes relative `.jbroot` links (`../..` for the app and `../../../..` for the embedded widget). Its `postinst` uses the bootstrap's `/Applications` view for `uicache`. This package is only for a RootHide bootstrap; the rootless package is only for `/var/jb`.
- **TrollStore package.** The `.tipa` contains `Payload/SamaeJB.app`, with the same `ldid`-signed binaries and direct-access entitlements. It is intended only for TrollStore's arbitrary-entitlement signer and does not use TrollStore's optional root helper.
- **Build and CI.** `scripts/build-jailbreak.sh [rootless|roothide|trollstore|all]` also verifies the app/widget bundle IDs, display names, version, arm64e slice, PingFang resource, signed entitlements and package layouts. The Build IPA workflow installs `dpkg`/`ldid`, builds all three packages and uploads them as artifacts and release assets alongside the normal IPA.
- **Validation.** **40 test files / 1,315 checks** pass, including the new `tests/jailbreak-edition` suite. The normal Release IPA compiles, and the rootless `.deb`, RootHide `.deb` and TrollStore `.tipa` build, sign, verify and contain the same arm64e binaries. No phone operations were performed; runtime behavior on iOS is compile and static checked only.

## Build

- Version **3.9.12 (47)**, arm64e. The normal IPA keeps its route; Samae JB packages build from the same commit for their respective installers.

## 3.9.11 (2027-01-02)

Icon Themes on iOS versions without Terminus (iOS 26 and iOS 27.3–27.4 beta 1) no longer tries the Terminus-only Assets.car engine. It now stays on the WebClips route and recovers from a stale carrier that leaves the hotd0g helper XPC interrupted.

- **No Assets.car attempt on non-Terminus iOS.** The Icon Themes apply path already selected Terminus real icons only when Terminus was available; now the Advanced **Real App Icon** row is also hidden when `SamaeTerminusAccess.isSupported` is false. The Icon Themes screen explains that on those versions it creates WebClips through the hotd0g helper and does not modify `Assets.car`. The Terminus real-icon path on supported iOS 27.0–27.2.1 builds and the A18/M4 manual-start rule are unchanged.
- **Stale carrier recovery.** A helper grant that fails with an interrupted or invalidated XPC connection (the screenshot's `grant: blobswap: ...; hotd0g: ...` error) now triggers `Hotd0g.refreshCarrierForHelper()`. It temporarily forgets the saved carrier, removes and recreates the visible `Samae.carrier` file in the app's Documents folder so iOS gives it a new FileProvider identifier, retries discovery up to five times while it is indexed, clears the storage-class grant/refusal cache on success, and retries the grant once. If every attempt fails the previous carrier bookmark is restored, so a manual carrier is never silently lost. A 20-second cooldown prevents a failed large batch from repeating the refresh for every icon.
- **Recovery is non-Terminus only.** The refresh is skipped when Terminus owns the route and when a direct/WebClips-entitled build does not need the helper. Icon Theme file grants and storage-class grants all use the recovery wrapper.
- **Actionable helper errors.** An unrecovered interrupted XPC error now tells the user to choose a carrier folder under **On My iPhone** in **Settings → Access**, and if it still fails, to re-sign Samae with a profile whose application identifier matches the bundle ID. The app no longer presents the raw interrupted-helper failure as if it were an icon/Assets.car error.
- **Validation.** **39 test files / 1,273 checks** pass, including a new helper-recovery suite and updated icon-engine/UI checks. No phone operations were performed; runtime behavior on iOS is compile and static checked only.

## Build

- Version **3.9.11 (46)**, arm64e.

## 3.9.10 (2027-01-02)

A safety and upstream-sync release: a safe **Stop Terminus** action for issue #80, the resident-free parts of **JinSB 2.6.0**, selected **Cyanide-terminus Beta 12** engine and tweak fixes, and GitHub contributor credit for elixss.

### Stop Terminus (issue #80)

- **Immediate safe stop.** **Settings → Access** now shows **Stop Terminus** while a Terminus kernel session is live. After confirmation, Samae waits for any in-flight warm-up, stops Live Tweaks and its silent-audio keep-alive, and calls the existing safe teardown to release the Duo/A13 SpringBoard session, kernel/ANE access and socket carrier. File-access tokens stay valid until Samae quits.
- **Restart control.** Stopping shows **Run Terminus** again. A stopped session suppresses automatic re-warming and is not automatically resumed by Samae's own respring; explicit Run Terminus or Test Access clears the stopped state. This lets a user release the carrier before quitting instead of relying on the ten-second background grace period.
- **Safety unchanged.** A18, A18 Pro and M4 still require a manual start, and the carrier is still always released before a respring.

### JinSB 2.6.0 runtime

- **Script API and runtime fixes.** `setPref()` changes a known script setting as if the user had changed it; `script_is_loaded` distinguishes a loaded tweak from a running one. App-side LastCall crash attribution records the script and selector and names them if SpringBoard ended during a message. Pump detects SpringBoard ending early, aliases now use `class_replaceMethod` so a later injection can reclaim an old alias, and stable ivar lookup plus `rl_setIvarObject` are included.
- **Sources and Tweaks UI.** Source search, Updates/Update All, a 64 MB source index, parsed-index fetching, selected-package stat caching and normalized duplicate-source checks are ported while keeping Samae's HTTPS-only rule, `samae://default`, package migration and read-only source browser. The Tweaks page gains search, on/off grouping and Turn All Off/Back On; PrefsUI gains decimal-aware sliders and reset confirmation; sources gain a share/copy menu and an “updated but old version running” notice.
- **Tweaks and scripts.** LabelFade clamps a missing or invalid opacity. ClipLog gains the late/allow paste options and updated assembly. MilkyWay gains keyboard-in-a-window support and its new MWKeyboard assembly. Updated 2nd, Atria (manager, IconView, MainLayout) and ClipLog assemblies are imported with the Samae timer/Fonts renames and without CydiaSubstrate.
- **Not copied.** JinSB's `KeepRunning`, `KeepRules`, `Resident`, `resident.js`, `stay.json`, `stay.js`, background relaunch/URLSession wakeups, Shortcuts action, `prefs_switches`, `traffic()`/`post()` and Logos authoring tools are not part of Samae. The “tweaks stay after jinsb is closed” engine would leave hooks running in SpringBoard after Samae exits and would bypass Samae's explicit, process-scoped native mode and Terminus carrier cleanup.

### Cyanide-terminus Beta 12

- **Engine correctness.** Ported the H18 guard snapshot fix (exact/socket carriers restore the quiescent snapshot; max-store carriers stay strict), the global 24A5390f one-map zero carrier, and the A14 legacy H13 clone fallback while keeping Samae's hardware-validated A13 plan and its earlier rejection of iOS 27.0 beta 1/2. The validated device matrix is unchanged: **897 profiles**, 162 default, 323 Experimental, 383 beta file-tools and 29 blocked.
- **Duo sessions and recovery.** Duo general sessions now have bounded connect, handshake, ready and stop waits, a stalled-session flag used by `TerminusDuoSessionUsedUp`, worker lifecycle logging, stale-fd closing, and listener recreation with `SO_REUSEADDR` after accept/wait failures. The Duo self-test and default session logger expose wait/problem state.
- **Resolver and proof fixes.** Live resolver reads are batched (thread snapshot, thread_ro headers, slide block and saved state), the TRO scan and shared-cache slide window are widened and page-bounded, and the kstackptr proof handles sparse thread lists. File offsets remain static; the removed candidate file/vnode proof is not restored.
- **Tweak fixes and options.** Locked App Previews finds iOS 27 locked apps through `isLocked` and tag-aware candidate filtering; Disable Today View corrects page-dot count and undo; CarPlay without Siri keeps its patched process alive with an `os_transaction`; Circle Icons can select Home Screen, Dock, folders and App Library; iPad Dock gains an 8–30 pt bottom distance; Home Layout Extras scales badges; Hide Dock Background accepts a colour; Spotlight Dismiss is added; Icon Layout Backup exports/imports validated layout files. The new options live in existing sections, with experimental notes where unconfirmed. CC Toggles, Force 120 Hz, Clear Backgrounds, Landscape Lock, PlsDontCrack/Cylinder Duo, Tendies/PosterBoard changes and new device profiles are skipped for this pass.

### Contributor credit

- PR #74 by **elixss** is merged into main history. The CameraClick source files were already byte-identical in 3.9.8, so no code changed; the authored commit now lets GitHub credit elixss in the repository contributor list. Credit remains in the package, Credits & Licenses, README and third-party notices.

### Validation

- **38 test files / 1,257 checks** pass. New coverage includes Beta 12 engine/tweak fixes, the resident-free JinSB 2.6.0 runtime and source/UI changes, Stop Terminus, and the earlier Cylinder/Terminus speed work. `gen_kernel_manifest.py --check` and `gen_support_matrix.py --check` pass.
- A clean Mac Release device build compiles. No phone operations were performed; runtime behavior on iOS is compile and static checked only.

## Build

- Version **3.9.10 (45)**, arm64e.

## 3.9.9 (2027-01-01)

A speed release for Cylinder and Terminus. The effect picker, Tools layout and safety rules are unchanged.

- **Cylinder records a page faster.** The recorder now uses 512 sampling steps and a 0.5-point fit tolerance (previously 1024 steps and 0.3 points). In the Simulator benchmark of all 71 effects on a 393×760 page with 24 icons, recording all effects took **1.296 s instead of 0.666 s** and averaged **617.3 keyframes instead of 720.5**. Only recording was timed; SpringBoard installation was not.
- **Cylinder does not re-record identical pages.** A page whose icons already fill the full layout reuses that recording, so a full grid no longer runs every script a second time for the page. Identical page layouts still share one recording as before.
- **Cylinder caching.** A per-process cache holds up to 32 recordings or 24,000 keyframes, keyed by effects, geometry (including looseness), icon frames, `onIcons`, and the sampling constants. It covers both Home Screens, repeated Apply after Remove, and pages with different icon sets. The cache keeps a private copy and returns fresh keyframe animation objects; page-crossing mutations by one caller cannot affect another. Only successful recordings are stored.
- **Cylinder retry preserved.** The existing looseness retry still re-records with four times the tolerance when a Home Screen would exceed the keyframe budget.
- **Terminus warm-up is idempotent.** `terminus_warm_kernel_backend()` checks whether the backend is ready before and after taking its lock and returns immediately when it is. It no longer calls `offsets_init()` itself; every iOS 27 acquisition path still calls it. The full `kexploit_opa334()` path still handles a backend that is not ready.
- **Terminus warms from cached access.** Starting Terminus while boot tokens are already active now warms the kernel backend immediately. `ensureAccessReady()` also warms through the shared helper after new access and on its ready fast path, which covers foreground recovery after the background lifecycle released the carrier. Only one warm-up runs at a time.
- **Guarded background warm-up.** A failed automatic warm has a 30-second cooldown so tool navigation cannot retry the ANE chain on every tap. Test Access, Run Terminus and return from Samae's respring clear the cooldown. A18, A18 Pro and M4 still require a manual start, Samae Native mode never auto-warms, and an active kernel/live session is skipped.
- **Respring waits for a running warm-up.** If a background warm is in flight when respring is requested, Samae waits for it to finish and then runs the normal kernel/socket-carrier release before restarting SpringBoard. This prevents a new warm-up from opening the carrier after the cleanup check. The carrier is still always released before respring.
- **Validation.** **35 test files / 1,089 checks** pass. The new checks cover the ready fast path, the single guarded warm helper, the cooldown, respring coordination, cache bounds and copy isolation, and same-layout bake reuse. The Simulator benchmark builds the app's recorder and vendored Lua scripts and records all 71 effects (0 failures). No phone operations were performed; device behavior is compile/static checked only.

## Build

- Version **3.9.9 (44)**, arm64e.

## 3.9.8 (2027-01-01)

F0nt's font features are ported into Samae, with F0nt-Store as the built-in default store and every write going through Samae's existing Terminus grants and file writer.

- **F0nt-Store default.** Settings → Sources gains a built-in **F0nt-Store** row. The new **Font Store** browser reads its `index.json` from `https://raw.githubusercontent.com/YangJiiii/F0nt-Store/main/index.json` by default. A custom HTTPS index, GitHub repository URL or `owner/repository` overrides it through the existing Add Source flow; removing the custom source restores F0nt-Store. F0nt's separate store-source alert is not carried over.
- **Store browser.** Preview grid, search across name/author/description/tags, full-screen pinch zoom, author and license details, iOS range, keyboard indicator, download progress and cancellation, cache size and clear, and one-tap download/apply. The store verifies index version, HTTP status, pack byte size and SHA-256. Cached packs are hashed again before applying.
- **System font packs.** A secure ZIP planner accepts F0nt's `Core/SFUI.ttf` / `CoreUI/Keycaps.ttc` layout, maps every font only to an existing system target, dedupes targets and reports unmatched entries. Path traversal, hidden metadata, encrypted entries, ZIP64, oversized entries and unsupported compression are rejected. Fonts larger than the target are encoded to WOFF2 with Apple's Brotli encoder, including TTC collections, and padded to the original size.
- **Companion fonts.** Applying `SFUI.ttf` regenerates UIKitCore's status-bar battery font from the applied outlines, including the light/bold weight axis, and the Lock Screen clock collection from the device's original face names and axes. The pack's explicit battery or clock files win when present. Font Overwrite's Regular target and System Font Packs use the same companion path.
- **Custom font and emoji imports.** System Font Packs accepts individual `.ttf`, `.ttc`, `.otf` and `.woff2` files by system-font filename, keeps them in `Samae > SystemFontImports`, and applies the batch. Emoji mode imports one collection and applies it to both AppleColorEmoji copies. Files can be deleted from the list.
- **Keyboard font.** Keyboard targets are written through the same page-cache backend after clearing `/private/var/mobile/Library/Caches/com.apple.keyboards` with Samae's existing path grant and UIKit's `_UIKeyboardCache` purge. Exact written bytes are remembered per iOS build; **Re-apply Keyboard Font** rewrites keyboard fonts and any font iOS evicted, without another import or respring.
- **Backups and restore.** Per-build originals are captured before the first overwrite for every target, including battery, clock, keyboard, emoji and custom-path fonts. They live under Application Support and are migrated with `SamaePersistentBackups` into `/private/var/mobile/Media/Samae/Backups`, so they survive deleting Samae. The older SFUI, PingFang, clock and standalone clock-font backups are imported into the shared store without overwriting. Font Overwrite's Restore Default Fonts now restores every changed font through this store.
- **Automatic respring.** Font Store and System Font Packs can apply and respring in one step. **Respring after applying** can be disabled to review the result first; manual Refresh SpringBoard remains available. No device operations were performed for this release.
- **Cleaner Tools.** The Tools catalog now has 25 rows in 8 sorted groups instead of 38 rows in 10 groups. One **Fonts** hub contains Font Store, Font Overwrite, System Font Packs, Lock Screen Clock Font and Keyboard Skin. One **SpringBoard Tweaks** hub contains the dock/label/one-shot, remote/extra/live, effects and device/service tools; the Terminus Maintenance group is folded into it. SnowBoard Lite and Real App Icon moved from Tools into **Themes → Icon Themes**. App Tweaks keeps only 3 App Bypass and App Decrypt, and groups such as Display, System, Updates and Maintenance are sorted.
- **Terminus resumes itself after respring.** The safety rule is unchanged: Samae releases the kernel/socket carrier before NeoSpring so iOS cannot panic in `sbflush`. It now records the respring with the current `kern.bootsessionuuid`, keeps the boot-scoped token strings in `Application Support/Samae/TerminusRootFileTokens.plist` with file protection and no iCloud backup, migrates the old UserDefaults copy, and clears stale tokens. When the app returns, it re-consumes valid tokens, warms the kernel backend and refreshes the access state automatically. A live kernel session cannot survive Samae being terminated; valid boot tokens are reused where iOS permits, otherwise the normal auto-start reacquires access without a manual Run Terminus tap.
- **Settings and Phone icon theming.** The SpringBoard icon themer now unions `leafIcons`, `applicationIcons`, `allIcons` and `icons` from each icon model, accepts icon classes that implement only some image methods, stages canonical `com.apple.Preferences` / `com.apple.mobilephone` filenames from Settings/Phone theme aliases, and recreates visible icon image views after a theme pass. These changes target the two system icons that stayed stock after SnowBoard-style theming; they remain compile/static checked only on this Mac.
- **CameraClick built in (PR #74).** The built-in source gains CameraClick by elixss: one, two and three Camera Control clicks each run the Action Button's action (for example a shortcut), the flashlight, the camera or Silent Mode, including on the Lock Screen and with the display off. It needs the native runtime and an iPhone with Camera Control; set iOS Settings › Camera › Camera Control to None so iOS does not also open its own app. The package is off until installed from the source. elixss and GPL-3.0 are preserved in the package, credit screens, README and third-party notices; the other seven packages are unchanged.
- **Licensing.** F0nt is GPL-3.0. It and F0nt-Store are credited in the app's Credits & Licenses, README and THIRD_PARTY_NOTICES, and F0nt's GPL-3.0 license ships at `Sources/Core/LICENSE-F0nt-GPL-3.0.txt`. F0nt's kernel bridge, permission grants and second Terminus copy are not included.
- **Validation.** **34 test files / 1,064 checks** pass. A compiled macOS host test runs the ZIP planner against a synthetic pack, parses an index with iOS range and emoji type, builds a variable battery font and a Lock Screen clock TTC from real macOS fonts, and checks WOFF2 fitting and padding. A Release device build compiles. No phone was touched for this batch; runtime behavior on iOS remains unverified here.

## Build

- Version **3.9.8 (43)**, arm64e.

## 3.9.7 (2027-01-01)

One Sources screen for every repository, persistent backups that survive reinstalling Samae, and Hidden SpringBoard Settings removed.

- **One Sources screen.** Settings now opens a single Sources screen listing built-in sources with a purpose and URL: Samae (this project's app-update source), JinSB native tweaks, the Cyanide Terminus companion app source and the default siieo.github.io theme/font repository. Native tweak sources, Sileo repositories and the custom wallpaper feed appear in the same list. One Add Source flow adds a JinSB-format native tweak source, a theme/font `.deb` repository or a wallpaper feed.
- **Duplicate source controls removed.** The Tools tab no longer has a separate Tweak Sources row, and Settings no longer has a separate App Source & Updates row. The Samae app source detail remains inside Sources for update checks and signing-tool links. The Sileo browsers in SnowBoard Lite, Icon Themes and Font Overwrite keep browsing, saved packages and local `.deb` import but link to Sources for add/remove. The native tweak browser is read-only. The custom wallpaper catalogue no longer edits its own feed and refreshes from Sources. The built-in siieo repository is always kept.
- **Native source gate.** The JinSB native source and the native-tweak add option are shown only on iOS 27.0–27.2.1. The Sources screen itself remains available on iOS 26 and 27.3+ for app sources, `.deb` repositories and wallpaper feeds.
- **Persistent backups.** Backup folders moved to `/private/var/mobile/Media/Samae/Backups`, outside the app container. Existing backups in Documents and Application Support are migrated on launch and the old paths become symlinks, so deleting Samae removes only the links. After reinstalling Samae, the Backups screen lists and restores the same originals. Covered backups include status bar, preference, tone, resolution, profile, system actions, dialer, CarPlay wallpaper, badge, icon-theme (including its restore records), PosterBoard, layout, Control Center, daemon, Wallet card, MobileGestalt, shortcut options, Clock Font, Keyboard Skin, keypad, App Sounds and Launch Images. "Reset Everything Including Backups" deletes the persistent tree; "Reset App Data and Keep Backups" keeps it.
- **Hidden SpringBoard Settings removed.** Its two-switch page and Tools entry are gone.
- **Validation.** **31 test files / 1,002 checks** pass, including a compiled host test that migrates real backup directories, simulates deleting the app container and verifies the links and data after reinstall. No device testing was performed in this batch; runtime behavior is compile and static checked only. The Release IPA is built with arm64e.

## Build

- Version **3.9.7 (42)**, arm64e.

## 3.9.6 (2027-01-01)

SnowBoard Lite themes now run through SpringBoard and cover Phone and Settings; Fonts gains Apply All; the status bar gains Hide Airplane Mode; issues #71, #72, #73 and #75 are addressed.

- **SnowBoard Lite theming through SpringBoard.** Icons from `.theme` folders and ZIPs are applied to SpringBoard's live icon views (Phone, Settings, Safari and other system apps included) instead of rebuilding app `Assets.car` files. The shared icon map resolves bundle IDs, display names such as `Phone.png`/`Settings.png` and common aliases; one apply session covers the whole theme, so a respring restores the stock icons. **Restore Stock Icons** returns them immediately. `HideLabels` from `IconOptions.plist` is applied in the same session. Staging folders are removed when a theme is replaced or the screen closes.
- **Icon Themes (issue #71).** Real-icon mode now passes the theme image as both the light and dark rendition, so themes apply in dark appearance too. Its installed-app list searches `/Applications` and `/System/Applications` as well as app containers, so Phone and Settings can be selected. This builds on 3.9.2's batch continuation and failure report.
- **A13 session safety (issue #75).** The A13 Legacy route allows one SpringBoard or target-process session per Samae launch. A second attempt is refused before the kernel is touched, and the UI disables theme Apply/Restore and explains the rule. On the test iPhone 11 the Legacy session's teardown also restarted SpringBoard, so the in-memory theme did not persist there. The Duo worker still serves sequential sessions, so Duo devices can apply another status-bar or SpringBoard change without reopening Samae. The A13 limitation is now explicit instead of failing half-way.
- **Fonts Apply All.** Font Overwrite gains **Apply to all text targets** for local fonts. One apply replaces Regular, Mono and Italic, plus Chinese when the font has Chinese glyphs; Emoji is left alone.
- **Hide Airplane Mode (issue #72).** The status bar's Hide Icons section gains a Hide Airplane Mode switch. It writes a disabled `airplaneModeEntry` and is included in portable settings and reset.
- **Status bar live update (issue #73).** The Terminus fallback no longer asks SpringBoard to re-read `StatusBarOverrides.archive`. Samae sends the archive bytes it already built into SpringBoard, uses an owned buffer there, retains the decoded record across remote calls and releases everything after `setData:`. This fixes the decode failure seen on iOS 27.2.1 and avoids racing SpringBoard's own archiver writer.
- **Validation.** Final Release build and **30 test files / 930 checks** pass. On a physical iPhone 11 running iOS 27.0.1 (`24A446`), the SnowBoard Lite themer applied a three-icon theme covering Phone, Settings and Safari in 0.2 s, the live status-bar publisher decoded a 1424-byte archive containing Hide Airplane Mode through the new direct-data path, and the A13 gate refused a second session. The status-bar probe ran decode-only so no live status-bar override was left behind. The A13 Legacy session's pre-existing teardown failure (`write64_exact` during machine-flag restore) restarted SpringBoard after the themer session, so the in-memory theme did not survive for visual confirmation on A13; the Duo path remains compile and static checked only because no Duo test device was available.

## Build

- Version **3.9.6 (41)**, arm64e.

## 3.9.5 (2027-01-01)

Cyanide-terminus beta-10/beta-11 and JinSB 2.3.2: more devices, sequential SpringBoard sessions, new Home Screen tweaks and two new native tweaks.

- **Terminus engine and device support.** Synced the bundled Terminus integration to Cyanide-terminus beta-11 (`6b49e3a`) on top of the beta-9 port. The profile database now has **897 exact device/build profiles** (up from 560), the full iPhone/iPad target matrix, iPhone 18 Pro and iPad mini A20 Pro build support, exact offsets for 29 more pairs, the iPad Pro 13-inch (M5) / `24A5390f` layout and M5 iPad thread offsets. Derived-layout diagnostics are in the shareable log, and the device prober reports the live ANE subtype. The support matrix lists 162 Supported, 323 Experimental, 383 beta file-tools and 29 blocked pairs. Samae keeps its hardware-validated iPhone 11 A13 redirect plan (generic read graph, H12 one-map zero, H12 clone transport, max-write completion, caller plane 163) instead of the upstream H13 candidate.
- **Sequential SpringBoard sessions.** The in-process Duo worker keeps its listener alive and serves sessions one after another, restores the socket carrier's mach-guard fields and reopens a retained handler when only a reopen is needed. After a tweak, Live Tweaks or App Decrypt finishes you can start another without reopening Samae; UI text and errors say so. A quarantined or exited worker still asks for a new app process.
- **Personal Hotspot TTL / Hop Limit.** New Device Tweaks section sets XNU's default IPv4 TTL and IPv6 Hop Limit to 63 or restores 64. Their addresses are resolved from the exact kernelcache's sysctl table (both or neither) and each write is read back; the tool reports the read-back values if a write was incomplete. A respring keeps them; a restart resets both to 64.
- **More Home Screen and Dock tweaks.** Circle Icons with a 60 to 100 percent roundness; Disable Today View; an option to keep the empty page slider when hiding page dots; Icon Layout Backup (save and keep saving, restore, restore the layout from before the last restore); iPad Dock recent-apps count (1-8) and switches for recent apps and the App Library button; SBCustomizer applies the grid to both screens of an iPhone Duo. Hide Dock Background now hooks the Duo platter's glass methods before swapping views, so both screens work.
- **Cylinder on iPhone Duo.** The new upstream Cylinder handles the inner Duo screen in both orientations, moved icons, the first page while pulled aside and editing; page positions follow visible pages and the icon grid. Samae keeps Arrange Pages and Home Layout Extras.
- **Status bar, overlays and fixes.** NiceBar Lite's layout engine takes the upstream geometry: Dynamic Island top constants, display corner radius, corner-aware side margins, per-slot offsets and a background opacity. Samae's default layout keeps its slots, uses 0.92 opacity and leaves the new offsets at zero. NSBar gains a transparent text-only mode, both for one apply and Live Tweaks. Font Overwrite keeps a color font's COLR and CPAL tables, and Locked App Previews and RemoteObjC fall back to CoreFoundation symbol lookup when dlsym is unavailable (as in LiveContainer). FastLockX Lite no longer unlocks on a stale authentication state after wake.
- **JinSB 2.3.2.** **Fonts** replaces SpringBoard's font with a system font or one imported into `On My iPhone > Samae > Fonts`; **KeyboardStyle** gives the keyboard black, picture or colour keys in every app and covers the suggestion row. The runtime reads SpringBoard's view lists from a copy made in one turn and leaves out layout constraints iOS would refuse. JinSB's kernelcache refetch is not copied: Samae's Terminus engine downloads the exact kernelcache first. Fonts' helper uses the Samae-named `samae_font` symbol and generated assemblies still do not link CydiaSubstrate.
- **Not ported.** Cyanide's own app UI, installer, queue bar, source entries, telemetry and auto-apply Launch Options (the Hotspot tool is a manual Device Tweaks section). Its removal of Arrange Pages and its live-tweak retirement are specific to its architecture; Samae keeps both. The upstream A13 H13 redirect candidate is not used because Samae's H12 plan is validated on hardware. Circle Icons is not refitted automatically after an SBCustomizer or Home Layout change; the UI asks you to apply it again.
- **Validation.** Final Release build and **29 test files / 871 checks** pass. On a physical iPhone 11 running iOS 27.0.1 (`24A446`), the merged engine reached KRW on the socket carrier and read the kernel header. A device probe read the default IPv4 TTL and IPv6 Hop Limit as 64, set both to 63 and restored both to 64, confirming every read-back. The Duo sequential-session path, the iPad/iPhone Duo-only tweaks and the automatic Cylinder refit are compile and static checked only; the iPhone 11 uses the legacy A13 session route.

## Build

- Version **3.9.5 (40)**, arm64e.

## 3.9.4 (2026-12-31)

Sileo repositories and Debian packages for themes and fonts, with saved downloads for later.

- **Sileo repository browser.** Add a repository by its root URL; `https://siieo.github.io/` is included by default. Samae reads `Packages` indexes compressed as xz, gzip, bzip2 or lzma, parses Debian stanzas, and shows only theme and font packages. The repository list is stored in the app's defaults.
- **Install `.deb` themes.** SnowBoard Lite and Icon Themes both open the shared browser, which downloads a package or imports a local `.deb`. Every `.theme` folder in the package is extracted, including packages with several variants such as FelicityPro, and saved under `On My iPhone > Samae > Themes`. The native Themes tweak reads the same folder. The original `.deb` is verified against the repository's size and SHA-256/MD5 and kept in `Samae > Packages`.
- **Install `.deb` fonts.** Font Overwrite's local import accepts `.deb` files, and its toolbar/buttons open the Sileo font browser. `.ttf`, `.ttc`, `.otf` and `.otc` files are extracted and added to the persistent local font library, where they can be previewed and applied to any target. The source `.deb` stays in `Samae > Packages`.
- **Saved downloads.** Package records, the repository list, and the original `.deb` files persist across relaunches. Saved packages can be opened again without downloading again, and can be deleted from the browser. Downloaded themes also remain in the SnowBoard Lite `Saved Themes` list and can be removed there.
- **Validation:** on a physical iPhone 11, the Nezuko repository returned 240 packages (25 theme, 42 font); Stacks downloaded, extracted `Stacks.theme`, and produced 124 Icon Themes-compatible icons; Galaxy Font extracted `ADTTime.ttc` into Font Overwrite; the local FelicityPro `.deb` produced six themes; and three saved records were still present after a fresh launch. Terminus reached a live KRW session and consumed its sandbox tokens during the same test session.
- **Limits:** zstd-compressed packages report a specific unsupported-archive error; xz, gzip, bzip2 and lzma package members are supported. Only theme and font packages are listed; Sileo tweaks are not installed.

## Build

- Version **3.9.4 (39)**, arm64e.

## 3.9.3 (2026-12-31)

Port JinSB 2.0.1 through 2.1.2 onto Samae Native Runtime; keep 3.9.2's Icon Themes fixes.

- **New compiled tweaks.** Add **RealActionButton** (one and two Action-button presses, with separate app/shortcut targets), **ClipLog** (copied-text/image history opened from the keyboard or the Action button) and **Themes** (SnowBoard/Anemone icon themes from `Documents/Themes`). Add their schemas to the Tweaks tab and regenerate the app engines. ClipLog reads the pasteboard off SpringBoard's main thread, preserves picked images without a file address, and the new tweaks use the shared timer and preference runtime.
- **Atria, 2nd and NetHUD.** Atria gets Home Screen/folder/App Library label switches plus welcome-text and weather-icon switches. Its App Library falls back to the stock layout provider when the tweak arrives late. 2nd leaves two-line clock text alone; NetHUD applies the last colour of a quick burst instead of the first.
- **Injection on a different shared-cache address.** App targets that map the system libraries elsewhere (WeChat on A15 and later) now get relocated shared-cache pointers in both directions, and app injection finds their system libraries. The 27.0.1 lock swap checks the known stack depth first, cutting the time the task lock is held. Early 27.0 beta ANE errors reported as `Program load failure (0x10004)` are accepted as the pinned post-store reject.
- **Lower battery use.** The call pump waits on the result word for the target's wake-up instead of polling every 0.5 ms, with fallback if wake-ups fail. Tweak and JavaScript timers rest while the display is off. The keep-alive assertion asks RunningBoard for stronger termination resistance and a jetsam priority.
- **Model-copy cleanup.** Remember models loaded or compiled with an ANE statistics mask and purge their copies through the ANE client after the kernel session. The native Log tab gains a trash button that asks iOS to run its dangling-model cleanup, warns that it can take minutes, and logs free space at one, three, five and ten minutes. iOS keeps copies younger than a day.
- **Runtime Settings.** The native Log tab gains a gear button with **Inject when runtime opens** and **Return to Home Screen**; failed or partially installed runs still wait for an explicit Inject. The idle-timer override now lasts only while injection runs or while a keep-alive is absent.
- **Not ported.** JinSB's standalone app-wide auto-injection and background Shortcuts `Inject` action. Samae's native runtime is an explicit per-run choice and must release its Terminus session first; there is no always-native app shell. The runtime settings cover the safe per-runtime part.
- **Terminus on iPhone 11 (`iPhone12,1`) / iOS 27.0.1 (`24A446`).** The exact kernel derives redirected A13 planes (reads 237/238, writes 93/94), but the native H12 read model is baked for the legacy planes. The redirect target now uses the generic read graph, the H12 one-map zero graph, the H12 compiler-clone transport and max-write completion acceptance, with the exact-write caller procedure at plane 163. This was the missing path: without the clone transport the max-write model failed with ANE error 53 ("no memory"), so the acknowledgement cache never redirected. It now reaches a live KRW session and the Terminus sandbox tokens on a physical iPhone 11. A failed start reports the engine's actual error instead of only the generic kernelcache/network suggestion.
- **Chinese Font Overwrite restored.** `PingFangUI-names.json` (232 face name sets) is now a bundled app resource. It was missing from the 3.8.8 and 3.9.1 IPAs, so Chinese conversion always stopped before writing. Preparation now reports a specific missing, unreadable or invalid resource error, and the build verifies the resource inside the archived IPA before upload.
- **Kept from 3.9.2.** The Icon Themes lookup now includes `/Applications` and `/System/Applications`, `/Applications` uses the sealed-volume in-place writer, failed icons do not abort a batch, the final alert lists every failure, and CoreUI icon-engine errors are English.
- **Validation:** added JinSB 2.1.2, compiled-tweak, model-cleanup, A13 redirect and release-metadata checks. Terminus kernel access on iPhone 11 / `24A446` was validated on a physical device (KRW ready, kernel header read and Terminus sandbox tokens consumed). The rest of the release has compile and static checks only.

## Build

- Version **3.9.3 (38)**, arm64e.

## 3.9.2 (2026-12-31)

Icon Themes: reach non-removable system apps and finish a batch after one icon is skipped.

- **Settings and other `/Applications` apps.** The real-icon engine only searched `/private/var/containers/Bundle/Application`. Settings (`com.apple.Preferences`, `Preferences.app`) is a non-removable system app in `/Applications`, so the batch failed at 23/37 and never reached the remaining icons. App lookup now searches the container roots first and then `/Applications` and `/System/Applications` for `Assets.car`, bundle paths and icon loading. A container copy still wins when both exist.
- **The batch continues.** A failed icon no longer aborts the rest of the batch. Each failure is logged and reported, progress uses the real position, successful icons stay recorded, and a partial batch still offers Refresh SpringBoard. The final alert shows the applied count plus every failed app.
- **Clearer errors.** The CoreUI icon engine's failure details are now English instead of a mix of English titles and Chinese detail.
- **System writes.** `/Applications` is treated as sealed system-volume storage, so the real-icon writer uses the kernel in-place mapping. If a rebuilt `Assets.car` is larger than the original file, that app is reported as failed and the batch continues.
- **Validation:** new icon-batch coverage; compile and static checks only, with no physical device available.

## Build

- Version **3.9.2 (37)**, arm64e.

## 3.9.1 (2026-12-31)

Fix the duplicate Tools row reported on 3.8.8.

- **No duplicate Tools rows.** Tools rows used only their SF Symbol as the SwiftUI identity. In App Tweaks, "Real App Icon" and "3 App Bypass" both use `app.badge.checkmark`, so SwiftUI could draw Real App Icon twice and leave 3 App Bypass out. Row identity now includes icon, title and detail; all 39 tools across 10 sections appear once.
- **Distinct credit rows.** Credits project rows now identify by name and URL. Contributors whose projects share one repository link (34306 and kolbicz) no longer share a row identity.
- **Checks.** Added a catalog audit covering every Tools section, the seven App Tweaks rows and the credit-project identities. No runtime behavior changed in this patch.

## Build

- Version **3.9.1 (36)**, arm64e.

## 3.9.0 (2026-12-31)

JinSB 2.0 native runtime with tweaks inside apps, and a strict iOS 27.0–27.2.1 gate for every Terminus surface.

- **Tweaks inside apps.** Samae Native Runtime now has JinSB 2.0's Apps tab. After SpringBoard is injected, choose Facebook, YouTube, X or TikTok and tap Inject to run installed source tweaks inside that app. Each entered app gets its own isolated engine copy (three per run), and the tweaks last until the app is closed.
- **Built-in app tweaks.** The built-in source adds Facebook Plus Lite 1.1, YouTube Lite 1.0, X Lite 1.0 and TikTok Lite 1.0. The script API adds `always()` and `filter()`; `package.json` accepts an `app` bundle identifier, and `tools/make_source.py` and `source_template` carry it.
- **Safer injection.** The runtime marks its sleeping helper thread `TH_OPT_IDLE` before taking the task lock, so an iOS CPU-time query cannot freeze the phone. It remembers the deepest stack slot where the lock swap last succeeded and checks that the app's arm64e slice matches the phone's system binaries. Entering an app now stops it while its threads are examined, arms only idle candidate threads, and handles a target that ends. Hook thread-state flags use `inj_state_flags` on arm64 targets.
- **Smaller log.** The native log rotates at 4 MB to `samae_native_log_old.txt`; the in-memory log is capped at 1.5 MB.
- **Terminus UI gate.** Samae now hides every Terminus tool group, the Tweak Sources entry and the Samae Native Runtime entry whenever the iOS version/build is outside 27.0–27.2.1. The C kernel gate remains the hard limit. iOS 26 and 27.3+ keep their non-Terminus access routes.
- **Credits and notices.** JinSB 2.0, the app engine and the app tweak sources are credited in the notice, third-party notices, README and in-app credits.
- **Device validation:** compile and static checks only; no physical device was available. The native runtime remains experimental and can freeze or restart SpringBoard or an app.

## Build

- Version **3.9.0 (35)**, arm64e.

## 3.8.9 (2026-12-31)

Terminus and tweak fixes from Cyanide-terminus after 3.8.8 (`8301691` through beta-9).

- **RemoteCall safety.** When Terminus is the active route, the iOS 26 legacy RemoteCall engine is refused for every process, SpringBoard included. Without a named Duo target the old engine would have written the A13 `task_exc_guard` offset and armed threads with iOS 26 layout offsets. SpringBoard tweaks now fail closed on builds without a Duo target instead.
- **iPhone 12 on the iOS 27 release builds.** `iPhone13,1`–`iPhone13,4` on `24A435` and `24A437` alias the byte-identical `24A446` RemoteCall target, and the iPhone 12 Duo target selects through the same build alias. The support matrix admits eight more pairs by default (161 supported, 11 Experimental).
- **Hide Home Bar without a respring.** On iOS 27 the bar's height comes from `MTLumaDodgePillSettings`; Samae sets the phone and iPad heights to 0 in SpringBoard, relayouts the Lock Screen affordance, and restores both in session. The old MaterialKit page-zeroing path and the unused kernel file-page zero helper are removed.
- **Negative Home Screen margins.** Home Layout Extras accepts negative Home extra values down to -40 pt and clamps them so the top row stays under the status bar, the sides keep 8 pt and the bottom labels stay above the search button. The per-page fallback refuses outward movement because it cannot read the stock margins.
- **A13 Powercuff and CarPlay without Siri.** The A13 legacy path opens named per-process sessions for CarPlay and thermalmonitord. thermalmonitord targets its main thread, and Powercuff skips the Duo thread override there. The device-tweaks UI offers both tools whenever a named session route exists.
- **Cylinder updates.** Cylinder takes the Cylinder-Reborn v1.2.1 engine: it finds every Home Screen view, reads the real cell grid, defers per-page icon work until a swipe starts, handles tilted effects and restores edge antialiasing, with the faster flick path. The Suck script clamps before the square root and icon_random guards a one-icon list; scripts update to upstream commit `bb6198e9`.
- **Not ported:** Cyanide's own UI, localization, log-color and LiveWP/Gravity Lite work, plus commits that depend on its separate architecture. Samae's Live Tweaks are Duo-only, so the A13 Live Tweaks removal does not apply.
- **Device validation:** compile and static checks only; no physical device was available. Terminus tweaks remain experimental.

## Build

- Version **3.8.9 (34)**, arm64e.

## 3.8.8 (2026-12-31)

JinSB 1.0.14 runtime safety and speed fix for Samae Native Runtime.

- Pulled JinSB tag 1.0.14 (`4c60d89`) into the Samae Native Runtime's `Hook.m` and `Inject.m`. If Samae is closed while SpringBoard is inside a hook, the dead-man switch now completes the held exception and SpringBoard runs on instead of waiting for the app. Hook returns go through a per-depth gate so a late return reaches the hooked method's caller.
- The injector holds its helper lock for less time: lock polling drops from 50 ms to 3 ms, the previous stack slot is reused for later injections, and candidate threads are limited from seven to three.
- Hook-name storage grows from 128 to 768 bytes, with gate generation tracking and a lost-thread path.
- JinSB 1.0.14 changes only the hook/injector layer. Samae's single Terminus engine, Samae naming, native source system and credits are unchanged.
- **Experimental:** still needs arm64e and iOS 27.0–27.2.1, and still has no physical-device validation. Existing built-in RemoteCall tools are unchanged.

## Build

- Version **3.8.8 (33)**, arm64e.

## 3.8.7 (2026-12-31)

One Terminus, Samae naming and native sources.

- Removed JinSB's duplicate `terminus/` engine and its templates. The native runtime's `Kernel.m` is now `SamaeNativeKernel.m`; it opens and closes Samae's single newer Terminus engine with `terminus_warm_kernel_backend`, `terminus_sbx_escape` and `SamaeTerminusReleaseKernelSession`. Reads, writes, pointer decoding and proc/task lookup use Samae's engine, including its MTE-aware path.
- Merged the native runtime into the Samae app. There is no `JinSBNative.framework` and no second set of Terminus resources. Paths and identifiers use `SamaeNativeRuntime`, `SamaeNativeKernel`, `SamaeNativeBundle` and `Sources/Access/SamaeNative`; the Tools entry is **Samae Native Runtime**.
- Removed JinSB's duplicate native Cylinder implementation and its Lua copy. Samae's existing Cylinder implementation, scripts and Lua remain.
- Tweak Sources now uses JinSB's source manager and JavaScript runtime with the `source_template` format. Added `source_template/`, the built-in `source/` folder (ClearDock, LabelFade, NoPageDots) and `tools/make_source.py`. Built-in package IDs use the `com.hitori.samae` prefix and the source is named Samae. Samae's old RepoTweaks JSON-feed engine and the Live Tweaks "Run downloaded JavaScript tweaks" toggle were removed.
- Installed copies of the three bundled JavaScript tweaks are migrated from the old JinSB package IDs to the Samae IDs on first load, so upgrading does not leave duplicate or orphaned tweaks.
- Existing built-in Terminus RemoteCall tools remain unchanged for this pass.
- JinSB attribution and the user-confirmed permission statement remain in `Sources/Access/SamaeNative/NOTICE-JinSB.txt`, `THIRD_PARTY_NOTICES.md`, the README and in-app credits. JinSB's older Terminus and native Cylinder/Lua are not copied.
- **Experimental:** the native runtime still installs hooks inside SpringBoard. It needs arm64e and iOS 27.0–27.2.1; a bad hook can freeze or restart SpringBoard. No physical-device validation was possible. 3.8.6 and earlier fixes are unchanged.

## Build

- Version **3.8.7 (32)**, arm64e.

## 3.8.6 (2026-12-31)

JinSB 1.0.13 embedded as an opt-in native hook runtime.

- Added JinSB's native SpringBoard hook runtime and its native tweaks (MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD and Cylinder) plus the built-in JavaScript source (ClearDock, LabelFade, NoPageDots) as a separate embedded `JinSBNative.framework`. Samae's own Terminus core is unchanged.
- The runtime is opt-in: **Tools → Tweaks & Sources → JinSB Native Runtime**. Starting it releases Samae's Terminus kernel session and disables Samae's Terminus routes for the rest of the run, because both use SpringBoard's exception/hook channel.
- Native mode is process-scoped. JinSB cannot remove its hook channel without ending the Samae process, so closing the JinSB screen after injection does not remove the hooks. To return to normal Samae/Terminus, terminate Samae; the next launch starts in normal mode. `applicationWillTerminate` asks JinSB to remove its hooks first.
- The embedded runtime is built as a framework with its own Mach-O header and resource bundle, so its tweak sections and resources do not collide with Samae's. The CydiaSubstrate linker options were removed from its generated tweak assembly.
- The six Objective-C classes that Samae's Terminus tree and JinSB both define are prefixed in the embedded copy, and its `NSValue` category is renamed, so the two runtimes cannot replace each other's classes. JinSB's SIGTERM cleanup is installed when native mode is prepared; termination removes the hooks too.
- Included under the JinSB author's stated permission, confirmed by the user. Upstream tag 1.0.13 declares no explicit licence for the runtime, MilkyWay, DuoMirror, NetHUD, 2nd, Dock5 or the JavaScript source. Atria (GPL-3.0), Terminus (GPL-3.0), Cylinder (AGPL-3.0), the Cylinder scripts and Lua (MIT) and libgrabkernel2/partial (MIT) retain their licences. See `Sources/Access/SamaeNative/NOTICE-JinSB.txt`.
- **Experimental:** the runtime installs hooks inside SpringBoard. It needs arm64e and iOS 27.0–27.2.1 (the build range JinSB 1.0.13 targets). A broken hook can freeze or restart SpringBoard. No physical-device validation was possible for this build.
- 3.8.5 and earlier fixes are unchanged.

## Build

- Version **3.8.6 (31)**, arm64e.

## 3.8.5 (2026-12-31)

JinSB 1.0.13 pulled; Terminus beta-build fixes ported.

- Ported the GPL-3.0 Terminus beta-signature fixes from JinSB 1.0.13. KASLR now recognises directly-called functions without a `bti c` landing pad, and the host-statistics scan accepts the iOS 27.0 beta `umaddl` pattern.
- iOS 27.0 beta 1 and beta 2 (`24A5355q`, `24A5370h`) are rejected before any kernel work. Their ANE driver takes two more objects from the forged context; earlier builds should not try them.
- JinSB 1.0.9–1.0.13 runtime changes were reviewed but not imported in 3.8.5. 3.8.6 adds the native hook runtime, MilkyWay, Atria and DuoMirror as an opt-in embedded framework after the author's permission was confirmed.

## Build

- Version **3.8.5 (30)**, arm64e.

## 3.8.4 (2026-12-30)

Terminus store timing and the JinSB porting audit.

- Ported the GPL-3.0 Terminus store-visibility calibration from JinSB. After freezing the acknowledgement cache, Samae probes three stores and measures the device's real visibility delay. Only a three-probe success may shorten the fixed 1.2 s store wait or the 1.5 s unload delay; any missing or inconclusive probe keeps the original waits. The launch argument `--no-store-calibration` disables it.
- Added the missing visibility wait after installing the socket receive tail, so the kernel's next send cannot consume a stale tail.
- The standalone **5 App Dock** action now uses SBCustomizer's all-scene dock patch for counts 4–7. This reaches the iPhone Duo's per-scene floating Docks without changing the Home Screen grid.
- **JinSB audit:** Samae already had Cylinder, ClearDock, NoPageDots, the floating-dock five-icon path, status-bar network speed, and most Atria-style layout setters under other names. JinSB's Terminus is an older base than Samae's and was not imported. MilkyWay, DuoMirror Reachability, exact two-line 2nd and partial LabelFade need JinSB's unlicensed native hook runtime, which 3.8.4 did not bundle; 3.8.6 adds it as an opt-in embedded runtime. See `docs/jinsb-review.md`.

## Build

- Version **3.8.4 (29)**, arm64e.

## 3.8.3 (2026-12-30)

PosterBoard stays on Terminus when the Terminus route is active.

- `SamaeAccess`, the shared grant used by PosterBoard's Studio bridge and the C/CSStore reader, now checks an active Terminus session before any hotd0g carrier discovery. It also reports the effective route to Objective-C instead of hardcoding `hotd0g`.
- The native `PosterStore` `.tendies` importer, remover and reset paths use the same token-first storage while Terminus is active. No separate PosterBoard access stack or direct hotd0g XPC calls are used.
- PosterBoard imports now log the route, for example `(access: Terminus sandbox)`, so the active path is visible in the session log.
- No change to the Terminus fallback: when Terminus cannot run, PosterBoard still uses the shared hotd0g/Splork route.

## Build

- Version **3.8.3 (28)**, arm64e.

## 3.8.2 (2026-12-30)

Terminus-first access and a Terminus app-icon route when WebClips is unavailable.

## Access

- Wallet, Call Recording Tones, status bar and preference diagnostics now report **Terminus sandbox** when Terminus tokens cover the paths. Ordinary reads and writes were already using the consumed tokens; the remaining hotd0g labels made them look like helper-service operations.
- Icon Themes no longer depends on the hotd0g/VoiceShortcuts XPC grant when Terminus is active. If the signed app cannot directly open Apple's WebClips storage class, Samae uses its existing Terminus-native real-app-icon engine instead. A new switch lets you opt back into WebClips.
- The WebClips storage-class entitlements are now declared in the app. If your installer preserves them, custom icons still use WebClips directly without the helper. If it strips them, Terminus icon mode is used by default instead of failing with an interrupted XPC connection.
- Terminus real icons are recorded separately from WebClips, so Restore and Remove custom icons restore the right original. Existing WebClip icons must be restored before switching that app to a real icon; Samae does not silently overwrite that state.

## Compatibility

- Terminus real-icon mode replaces each app's actual icon and therefore cannot use Hide labels. Apps without an Assets.car cannot be themed in this mode. Turn the switch off to keep the WebClips behavior.

## Build

- Version **3.8.2 (27)**, arm64e.

## 3.8.1 (2026-12-30)

Status bar reset/restore crash fix for iOS 27.3.

- Fixed a use-after-free in the in-app SystemStatus publisher helper. When the live refresh failed, its local autorelease pool freed the returned NSError before the Swift caller read it, so Reset status bar and Restore original status bar could crash. The helper now returns a valid error and asks for a reboot when the live refresh is unavailable.
- Added an entitlement preflight for the in-app publisher. If the signed app lacks the status-bar publisher permissions, Samae skips the in-process attempt instead of reporting a false success. Terminus devices on iOS 27.0–27.2.1 still fall back to SpringBoard's entitled publisher.
- On iOS 27.3 without those entitlements, reset/restore completes the file cleanup and tells you to reboot; Restart SpringBoard is offered only when the live domain can actually be refreshed.

## Build

- Version **3.8.1 (26)**, arm64e.

## 3.8.0 (2026-12-30)

Applicable Terminus Beta 8 updates, plus the 3.7.3 status bar fix.

## Stability

- Ported the Beta 8 Live Tweaks fix for the cooperative PAC signer. It now sleeps between requests instead of spinning a CPU core, and an early-returning SpringBoard run loop is retried within the hold limit. The old spin could make iOS kill Samae while kernel access was open and restart the device.
- Ported the FastLockX Lite Beta 8 gate and auto-unlock fix. It now checks the awake/locked state correctly after Face ID authentication and uses the native SpringBoard auto-dismiss engine, with the unlock-options over-release removed. This path remains experimental and needs device validation.
- Checked current Terminus main after the vendored `ab98ffe` baseline. Its newer commits are a source-reduction and worker/offset rewrite that removes APIs and fallback paths Samae uses. The one clear reliability change, dynamic KASLR memory-pressure limiting, is already in Samae, so the Terminus core is unchanged on this pass.

## Fixes

- Call Recording Tones now generate silence that matches each device tone's container, sample rate, channel count and duration, verify that the written file still decodes as silence, and restore only a tone that is still silent. A newer stock tone installed by an iOS update is left alone.
- Carrier Alias now matches user rules across a trailing line break and adds the exact raw carrier name SpringBoard requires.
- MobileGestalt region edits now change only a RegionInfo key that already exists in the cache. They never add a missing key, which could make iOS 27 rebuild the cache at boot.
- Hide Dock Background now finds every floating Dock and works on both iPhone Duo screens.
- The iPhone 12 mini and iPhone 12 Pro Max are admitted on 27.0.1 (24A446). The iPhone 13 Pro Max `24A446` and iPhone 15 Pro `24B156` profiles now carry their upstream validation records.

## Build

- Version **3.8.0 (25)**, arm64e.

## 3.7.3 (2026-12-30)

Status bar hide/restore fix for iOS 26 through 27.3.

- iOS 26 now uses `StatusBarOverrides.archive`; Hide Icons is available on iOS 26 as well as iOS 27.
- Applying, restoring or resetting now replaces or clears the live status-bar-overrides domain before restarting SpringBoard. Previously the old live hide won SpringBoard's startup merge, so turning a hide off or deleting the archive could bring the hidden icon back.
- Samae publishes the archive directly to SystemStatus when its signing profile grants the publisher entitlements. On Terminus builds without those entitlements, Samae uses SpringBoard's own already-entitled publisher as a fallback.
- The apply, restore and reset alerts now offer **Restart SpringBoard** when the live update succeeded. If the live domain cannot be refreshed, Samae asks for a full reboot instead of offering a respring that would restore the old override.
- The SpringBoard, UIKit and SystemStatus cfprefsd caches are flushed after every status-bar change.
- Signing note: the direct publisher needs `com.apple.systemstatus.domains` and `com.apple.systemstatus.publisher.domains` for `status-bar-overrides`, plus `com.apple.UIKit.status-bar-override-allow`. These are declared in `Samae.entitlements`. If the signer removes them, the Terminus SpringBoard fallback is used on iOS 27.0–27.2.1; other routes require a reboot.

## Build

- Version **3.7.3 (24)**, arm64e.

## 3.7.2 (2026-12-30)

MobileGestalt write fix for Terminus devices.

- MobileGestalt cache writes on the Terminus route now go through the shared Terminus file backend instead of the direct helper write. The backend requests the exact SystemGroup sandbox extension, clears lock flags, uses the APFS ownership helper only when the cache is not writable, and restores the original owner afterwards.
- Removed the process-lifetime failure cache for SystemGroup path grants. A failed grant no longer blocks every later retry in the same Samae launch; after Test Access or returning to the foreground, the next write can request the extension again.
- A failed write now reports the specific Terminus/file error. The backend also restores ownership when a write fails after a temporary APFS ownership change, and reports the failure if the restore itself does not stick.
- The 3.5 SystemGroup extension is still required. Builds from 3.2.1 and earlier cannot write the MobileGestalt cache on Terminus; update to 3.7.2.

## Build

- Version **3.7.2 (23)**, arm64e.

## 3.7.1 (2026-12-30)

SpringBoard key cleanup.

- Removed nine duplicate quick switches from **Hidden SpringBoard Settings** that already exist in **System Tweaks**: Show Touches, Show Build Version, Metal HUD in All Apps, Disable Low Battery Alerts, Disable Breadcrumbs, Disable Lock After Respring, Play Sound on Paste, System Paste Notifications and App Store Debug Gesture. Notes Debug Mode and Reduce Motion remain on that page because they aren't in the central catalog.
- Gave the Feedback Assistant and Performance Trace visibility switches unique internal IDs while preserving their real `SBIconVisibility` preference key and domains. This removes the duplicate SpringBoard catalog identifier without changing what is written to disk.
- Added regression coverage for duplicate SpringBoard identifiers and for accidental overlap between the hidden quick switches and the central catalog.

## Build

- Version **3.7.1 (22)**, arm64e.

## 3.7 (2026-12-30)

Process Viewer, Daemon Manager and App Decrypt, ported as native SwiftUI tools.

## Process Viewer

- A userspace process list with CPU, memory, thread count, PID and process-kind filters. It reads Apple's MetricMeasurement trace and the private MXM live-metrics API; it never reads kernel memory.
- The list has search, sorting, auto-refresh, pull-to-refresh and a compact CPU baseline. CPU is the delta between two snapshots; the first capture is followed by a second one so the list is not all dashes.
- Each process has a detail screen with memory and scheduling, CPU time, cumulative I/O, thread states and on-demand live metrics. A fresh capture, the usage sampler and the detail metrics all stay off the main actor where they do real work.
- Available on every Samae-supported iOS version. Force Quit is not included; there is no kernel process manager in this release.

## Daemon Manager

- A modern launchd daemon manager backed by a vetted catalog. Search everyday and advanced groups, toggle a whole group or individual services, and stage a batch before saving.
- Only catalog-approved labels can be changed. Force-enabled jobs, missing jobs and legacy recovery-only labels are shown with their limits. The Software Updates group disappears when iOS force-enables the jobs it needs.
- Saving needs a live Terminus kernel session. It re-reads launchd's `disabled.plist`, keeps the original bytes in `Documents/Samae/DaemonBackups`, and replaces the file as XML with a cloned new inode. Owner, mode and protection class are restored, launchd's folder is narrowed again, and a crash-interrupted folder-mode restore is journaled and retried.
- A first-use safety warning, per-service detail, a staged-change bar and an explicit restart reminder are included. Samae never stops a running daemon, resprings or reboots.
- The tool is hidden until Terminus is active. A18/M4 devices must run Terminus manually first.

## App Decrypt

- A picker of installed App Store apps with search, icons and versions, followed by a non-dismissible progress sheet and an IPA library with share and delete.
- App Decrypt reads the target app's FairPlay-backed pages from its running process through the kernel. Only the main app and frameworks loaded in that process are decrypted. App extensions, Watch apps and frameworks that were not loaded are left out or fail; the result is never signed or installed.
- The supported routes are iOS 27.0–27.2.1 Terminus devices with a local Duo SpringBoard session or the A13 legacy session. Helper-proxied Duo sessions, file-tools-only betas and a used-up Duo session are refused with a reason.
- The decrypt holds the SpringBoard session and its main-run-loop pump for the whole run, then closes both on every exit path. A silent-audio keep-alive and disabled auto-lock protect the session while the operation runs. There is no safe cancel; the UI says so.
- Output is `<Name>_<version>_decrypted.ipa` in `Documents/Decrypted`. Custom bundle IDs are not exposed in v1. The IPA is unsigned and must be re-signed before installation.

## Engine and quality

- Backported the App Decrypt VM hardening: the shmem helper takes a protection argument, object-range mappings are read-only, and the iOS 27 entry-size, alignment and refcount checks run before kernel writes.
- Process Viewer's sampler runs on a serial background queue, captures coalesce instead of being skipped, and hidden views no longer capture.
- New static coverage for all three tools, the daemon atomic writer, the App Decrypt process-backed engine and the VM prerequisite.

## Build

- Version **3.7 (21)**, arm64e.

## 3.6 (2026-12-30)

Device-level tweaks, live sessions, third-party tweak sources and Cylinder.

## Device tweaks

- **CarPlay without Siri.** Lifts CarPlay's Siri lock-out for the current connection. Siri itself stays off; apply again for each new connection.
- **Powercuff.** Sets thermalmonitord's simulated thermal level to off, nominal, light, moderate or heavy until that daemon restarts.
- **Carrier Alias.** Shows different names for carriers in the status bar, Lock Screen and Control Center. Rules follow the carrier's own name, not the SIM slot.
- **FastLockX Lite.** Arms the SpringBoard-side Face ID retry pulse and unlock request timers until disabled or SpringBoard restarts, with a retry interval, diagnostics, a test pulse and a support probe.
- CarPlay and Powercuff need Terminus's Duo engine; Carrier Alias and FastLockX Lite also use A13 legacy or Duo SpringBoard sessions. All four live in the new **Device Tweaks** tool.

## Live Tweaks

- A new **Live Tweaks** tool keeps one local Duo SpringBoard session open and refreshes **StatBar**, **NSBar** and **NiceBar Lite** every second while you use other apps.
- Live Tweaks also keeps the SpringBoard main run loop moving between calls, so holding the session does not freeze the Home Screen.
- A silent-audio keep-alive, background-audio declaration, audio-interruption handling and lifecycle cleanup are included. Live mode stops before every respring and is released on termination.
- Live Tweaks can also run installed **downloaded JavaScript tweaks** for the lifetime of the session.
- The tool warns that Samae must stay running in the background, that live mode uses more battery, and that force-quitting it can freeze SpringBoard until iOS restarts it. Terminus allows one SpringBoard session per Samae launch.

## Tweak Sources and installer queue

- New **Tweak Sources** tool: add HTTPS repository JSON sources, refresh them, browse packages by source, search their metadata, and remove sources you no longer want.
- Installing a package downloads its current JavaScript file into the source cache. Updates are offered when the feed version changes. The queue supports install, update and removal intents.
- The queue uses a safe-area bottom bar and a review sheet, applied to either one queued package or the whole queue. Successful rows leave the queue; failed downloads stay for retry.
- Downloaded scripts run only from **Live Tweaks → Run downloaded JavaScript tweaks** and only after an explicit warning that third-party JavaScript has Terminus SpringBoard privileges. Install/uninstall is blocked while a live session is using scripts.
- The upstream source fetch and script execution engine is included with its HTTPS-only, size-bounded validation and Samae naming for the facade. The single-file local QuickLoader UI is intentionally not included.

## Cylinder

- New **Cylinder** tool with 71 Home Screen page effects: 9 built-in and 62 scripted effects, authored by the Cylinder community. Search, pick one or combine several in order.
- The one-shot Apply/Remove implementation bakes Core Animation keyframes in Samae and installs them into SpringBoard through one RemoteCall session; no hook code is injected. The live main-run-loop pump is enabled during the bake where supported.
- Applying or removing consumes the launch's SpringBoard session. The effect lasts until removed or SpringBoard restarts; a failed re-apply can remove the previous effect.
- Cylinder engine, Lua 5.5.1 runtime, effect scripts and their MIT/AGPL notices are vendored under `Tweaks/Cylinder`.

## Terminus Beta 7 engine additions

- Named-target Duo sessions for CarPlay and thermalmonitord; A13 legacy named-target start for the guarded CarPlay path; process-list lookup now walks newer processes.
- RemoteCall refuses unsupported non-SpringBoard Terminus targets and named targets fail closed when a helper client is attached.

## Build

- Version **3.6 (20)**, arm64e.

## 3.5 (2026-12-30)

Terminus Beta 7 reliability update, plus fixes to Samae's file-based tools.

## Terminus Beta 7 engine

- Updated the bundled Terminus integration with the applicable fixes from upstream Beta 7 (`43efef8`), while keeping Samae's iOS 26 support and its existing fallback routes. Upstream-only new tools and iOS 27-only release-floor changes are not included.
- Fixed the iOS 27 `p_ucred` offset (`0x30`) so the sandbox-label walk no longer fails.
- Updated the iPhone 15 Pro and iPhone 15 Pro Max `24A446` process anchors and the `24B119` `allproc` anchor, and added the iPhone 18 anchors from upstream. This addresses the restart reported on iPhone 15 Pro models running iOS 27.0.1.
- RemoteCall now keeps the canonical NO_PTRAUTH path on hosts without working local PAC signing, such as an arm64-hosted LiveContainer install. The standalone arm64e path is unchanged.
- Terminus process lookups now decode `le_next` and `le_prev` through the pointer-aware reader.

## File access

- The 3-App Bypass, Configuration Profiles (including Supervision) and MobileGestalt cache now request a sandbox extension for their protected path when the broad root tokens do not cover it.
- Immutable and append file flags are cleared and restored around 3-App Bypass and configuration-profile writes, so those files no longer fail with EPERM.
- 3-App Bypass restores the original owner, mode and flags after the marker removal.

## Tweaks

- Double-Tap to Lock now installs its recognizer on the whole Home Screen, with page-level catchers as a fallback, and removes the old catchers. It keeps working after installing apps.
- SBCustomizer now finds the Dock through the root, folder and floating-Dock views on iPhone Duo, patches the portrait and landscape layout providers, and refreshes every Scene's floating Dock.

## Build

- Version **3.5 (19)**, arm64e.

## 3.4 (2026-12-29)

A new set of icon, keyboard, font, clock and Home Screen tools, all with SamaeTerminus naming.

## Real App Icon

- Replace an app's actual Home Screen icon by rebuilding its `Assets.car` with CoreUI. Light and dark icons can be set separately, and a dark icon is synthesized when the app does not ship one.
- iOS 26 layered icons are detected and flagged as possibly unsupported. Apps whose icon is a loose PNG are reported instead of being written blindly.
- Originals are backed up automatically and can be restored. Changes batch: apply several icons, then refresh the Home Screen once. Flat internal-link AppIcon renditions are handled too.

## Keyboard Skin

- New Keyboard Skin tool for the WeType input method: recolor the keyboard, replace key and toolbar icons, import `.zip` skin packs, and keep separate light and dark appearances.
- Original files are backed up before the first change and can be restored. The tool only overwrites files that already exist in the keyboard extension.

## System Font

- The Font Overwrite tool now uses a font patcher that adapts ordinary fonts for iOS system-font use while keeping the system font's names and weight axes.
- Adds a Chinese target alongside Regular, Mono, Italic and Emoji. Importing a Chinese font selects the Chinese target automatically.
- Local font import uses a copy-mode document picker so fonts supplied by other apps can be selected. Fonts can also be applied to a custom system path.
- Includes a local font catalog, preview text, font repositories, and restore-default-fonts support.

## Lock Screen Clock Font

- Import a font to restyle the Lock Screen clock digits while keeping every clock style working. Size and spacing are adjustable with a live preview.
- The original clock collection is backed up automatically and can be restored.

## Home Screen and clock

- **Sort by icon color** is a new option in Layout & Sorting. It analyzes each app icon's dominant color and places apps in a color order; folders stay intact, and icon artwork is cached.
- **Live-ticking seconds** is an opt-in switch for the Terminus status-bar time format. It is off by default because a per-second status-bar refresh costs battery and can make SpringBoard feel laggy. Applying a non-live format cancels the ticker started earlier in that SpringBoard lifetime.

## Hidden SpringBoard Settings

- New quick switches for Show Touches, Show Build Version, Metal HUD in All Apps, Low Battery alerts, breadcrumbs, lock after respring, paste sound and notifications, App Store and Notes debug gestures, and Reduce Motion.
- Values are read from cfprefsd where possible. Plist writes are verified and use an atomic replacement when the filesystem allows.

## Naming

- New files and symbols use `SamaeTerminus...` names. Upstream source and license notices remain.

## Build

- Version **3.4 (18)**, arm64e.

## 3.3 (2026-12-29)

A major Terminus update with more confirmed devices, Experimental device support, and a new set of one-shot SpringBoard tweaks.

## Terminus Beta 6 engine

- Synced the bundled Terminus integration to upstream Beta 6 (main at `620b70d`), including **560 exact device/build profiles** and a kernel manifest. The default allowlist admits 151 pairs; 21 more can be tried through Experimental; beta builds get kernel access and file tools only.
- **iPhone 16, 16 Plus and 16 Pro Max** on iOS 27.2.1 get the new write method and lower memory use while getting kernel access.
- **iPhone 15 Pro and 15 Pro Max** on 27.2 and 27.2.1 can reach the Home Screen again; the engine finds the required value on the phone itself.
- **iPhone 11 on 27.2** (build `24B120`) uses the `24B119` kernelcache and offsets. **iPhone 16 Pro Max** on 27.2 beta 2 (`24B5089g`) now has a runtime-validated RemoteCall target and supports tweaks.
- **iPhone 13** models resolve their live process list again, iPhone 17 on 27.2.1 has its own `allproc` row, and the **A17 Pro shared-cache slide** fix covers 27.0.1.
- The sealed model set is now **11 HWX templates**; the iPad Air 5/M1 profile is admitted on iPadOS 27.0 and 27.0.1.
- Terminus kernel access remains limited to iOS 27.0–27.2.1. iOS 27.3 and later keep the hotd0g/Splork route.

## Experimental devices

- **Settings → Access** now has an **Experimental Terminus** switch when the device has a provisional manifest profile that is not on the default allowlist yet. Enabling it can make a run fail or restart the iPhone; the existing **Run Terminus** confirmation still applies.
- Devices that the upstream project has not confirmed can now be tried without waiting for a new Samae build.

## One-Shot Tweaks

- New **One-Shot Tweaks** tool: Disable App Library, Disable Icon Fly-In, Hide New App Dots, Hide Dock Background, Hide Page Dots, Zero Wake Animation, Zero Backlight Fade, Double-Tap to Lock, and Drag Coefficient.
- **Home Layout Extras** adds Home Screen and Dock padding and per-icon scaling, including smaller icons.
- **iPad Dock** now works on iOS 27. The installed Dock and SBCustomizer include the upstream Beta 6 fixes.
- One Apply handles all selected one-shot tweaks in a single SpringBoard session. Terminus still allows one session per launch, so reopen Samae before another Apply or Restore.

## Names and cleanup

- App-visible names, errors, logs, localization and release history now use **Samae** and **Terminus** instead of third-party names. Upstream source and license notices remain.
- The Terminus tree is reorganized for clarity: TitleCase folders (`Tweaks`, `Kernel`, `Utils`, `Research`, `Engine/Sources`, `Engine/Resources`, `Engine/ThirdParty`) and `SamaeTerminus...` names for Samae-owned files and symbols. Legacy third-party internal identifiers are gone; the bundled AGPL license file is `LICENSE-AGPL-3.0.txt`.

## Build

- Version **3.3 (17)**, arm64e.


## 3.2.1 (2026-12-29)

Fixes a regression in 3.2 where changing the resolution rebooted the device instead of applying the new size.

## Change Resolution

- **Resolution changes no longer reboot the device.** Samae now releases the Terminus kernel/ANE session and restores its socket carrier before starting the NeoSpring respring. iOS can no longer tear the app down with the modified socket still open, so the resolution persists and is applied after SpringBoard restarts.
- **Custom dimensions work again.** Enter any width from 320–4096 and height from 480–4096; values above the current device's native resolution (for example, larger than an iPhone Pro Max preset) produce smaller UI elements. The existing device presets are unchanged.

## Respring safety

- Every respring request now stops the active Duo/A13 SpringBoard session and runs the terminal kernel cleanup before the respring begins. A “Refreshing SpringBoard…” overlay is shown while cleanup finishes, which can take a few seconds.
- This completes the `sbflush` lifecycle fix from 3.2. Background and termination cleanup were already covered, but a respring could end Samae before the ten-second background timer fired.

## Build

- Version **3.2.1 (15)**, arm64e.

## 3.2 (2026-12-29)

A Terminus reliability release: the Test 2 Terminus engine, SpringBoard tweaks that hand SpringBoard back as soon as they finish, and kernel-access cleanup before the app leaves the foreground.

## Terminus engine

- Synced with the upstream **test/beta-6-test2** (commit `599427b`, including **test/beta-6-test1** at `8fc7264`): full exploit entry point, persistence, device prober, live PID-hash process lookup, RemoteCall and A13 session code, all 108 exact target rows and 13 sealed HWX templates.
- **iPhone 16 / 16 Plus / 16e** KASLR memory holds are capped at 2560 MB, memory is released faster under pressure, and iPhone 16 on iOS 27.2.1 uses the corrected two-map zero carrier.
- **iPhone 15 Pro on iOS 27.2.1** offsets and **iPad Air 5 / M1** Terminus and RemoteCall support, including the iPadOS 27.0 `24A437` profile.
- iOS 27.0–27.2 **beta iPhones** get kernel access and file tools only; SpringBoard tweaks remain unavailable and say why.
- **Run Terminus** on A18, A18 Pro and M4 always starts a fresh backend, even when cached sandbox tokens already exist. Automatic starts still never open a fresh chain on those chips.
- **Arrange Pages** removes trailing empty Home Screen pages.

## SpringBoard freeze fix

- **5 App Dock**, Hide Labels and the other one-shot SpringBoard actions now release the Duo SpringBoard session as soon as the action finishes. The open session had left SpringBoard's main thread held, freezing the device a second or two after the tweak applied.
- Terminus's Duo worker allows one session per process, so **reopen Samae before running another SpringBoard tweak**. Applied tweaks persist after the session closes.

## Socket-carrier cleanup

- Samae stops the active Duo or A13 SpringBoard session and releases the Terminus ANE/KRW socket carrier **synchronously on termination**, and about **10 seconds after entering the background**. This mirrors the upstream `2a79990` fix for the `sbflush` (`uipc_socket2.c`) kernel panic when the app exits with the socket carrier open.
- Cached file-access tokens keep working after the kernel session is released, and **Run Terminus** starts a fresh backend when needed.

## Device safety and diagnostics

- **iPhone Duo (`iPhone19,4`)**: MobileGestalt's **Enable iPadOS UI** is disabled because enabling it can boot-loop this model. The switch cannot be re-enabled, and Apply removes an existing iPadOS UI override.
- Session logs name the real model, for example **iPhone 16 (iPhone17,3)**, instead of just “iPhone”.

## Build

- Version **3.2 (14)**, arm64e.

## 3.1 (2026-12-29)

Block OS updates with an Apple TV profile, a new Control Center tool, Home Screen layout sorting with real icons, a System Caches cleaner, and WebClips fixes — plus a reliability pass so every change applies live, full localization across all 14 languages, and a reworked Terminus engine.

## Software Updates
- **Block updates with an Apple TV profile** — the OTA tool can point MobileAsset at a tvOS seed catalog (with the matching seed and audience keys) so iOS finds no applicable update.
- Every key in the profile — MobileAsset audience, the four asset server URLs, seed group, seed program and the Feedback Assistant flag — is now individually editable in the Software Updates section.

## Control Center
- New **Control Center** tool: arrange controls, try presets, and adjust module options, with a live layout preview and the legacy module list.

## Home Screen
- New **Layout & Sorting**: sort and preview your Home Screen pages. The preview now shows **real app icons**, and **WebClips appear by name with their icon** instead of a hex folder ID.

## Maintenance
- New **System Caches** cleaner frees space from system cache folders, with re-downloadable or re-indexable folders flagged before you clean.

## WebClips
- WebClips are resolved by their title and icon. **Icon Themes** renews the WebClips grant and retries a denied create, and storage-class paths are requested from the Terminus helper service.

## Reliability
- **Everything applies live.** Every Apply and Restore now flushes cfprefsd and posts the domain's reload notifications, so changes take effect without a reboot.
- **UIKit** apply now refreshes cfprefsd too and offers a **Refresh SpringBoard** button.

## Languages
- **Full localization** — every screen and message across the app is now translated in all **14 languages**.

## Under the hood
- The **Terminus** access engine was reorganized and expanded with new device support.
- Removed the in-app update checker.
- Launch Images, the Cloud gallery, and the Morph/Video editors and Vault received fixes and polish.

## 3.0.4 (2026-12-28)

### Languages

- **Italian** is now a fully supported language across the app and the widget, bringing Samae to 14 languages.
- Every language is back in sync: the status-bar hide toggles and the dialer-import strings are now translated in all of them.

### Status Bar

- New hide toggles for the **Wi-Fi**, **Cellular**, **Battery**, **Clock** and **Personal Hotspot** icons, alongside the existing Bluetooth toggle.

### Dialer & Passcode Themes

- Dialer themes now take separate **Light and Dark** key artwork, detected automatically on import.
- Importing accepts a **.passthm**, a **ZIP**, or a **folder** of key images; the same import fix was applied to Passcode themes.

### Tweaks

- Added **Software Update** settings keys (Coming Soon tip, update UI state, advanced & testing) and a **Screen longevity dim interval** control under Power.

### UIKit

- UIKit options are now split into an **All apps (global)** section for `com.apple.UIKit` keys and a per-**app** section with its own picker, so global switches and app-specific ones no longer mix.
- Added 12 new UIKit keys across both scopes.

### SpringBoard

- New **Home Screen** keys: large icons, disable Live Icons, wallpaper dimming, pinned sidebar, and App Library in the dock.
- New **Power** keys: disable idle sleep, allow screen-longevity auto-dim, and a low-battery level slider.
- **Status bar** can show the ringer state, and **Display** gets a main-display darkening slider.

### Liquid Glass & Control Center (iOS 27.3)

- **18 new Liquid Glass tuning keys** — display-angle reflections, outer refraction, tint mask, enhanced speculars, diffusion, hierarchical style, clearer and larger refraction, luma tracking, perceptual backdrop, low-memory path, sidebar accent opacity, and camera & keyboard glass styles.
- **Control Center:** icon baseline and text-line alignment, vertical offset, and font weight, plus a subdued widget-rendering toggle.
- **Lock Screen:** show Control Center and widget complication data even while the device is passcode-locked.
- These are experimental iOS 27.3 DesignLibrary keys; some may have no visible effect depending on your build.

## 3.0.2 (2026-12-27)

### Automatic Terminus fallback

- On iOS 27.0–27.2.1, if Terminus fails to open, Samae now switches to hotd0g/blobswap file access and Splork's legacy MobileGestalt cache token automatically in the same process. A fresh launch tries Terminus again.
- The effective route is used consistently by file grants, direct I/O, UIKit/CSStore, MobileGestalt, TwitterGlass, Settings, and Test Access. No relaunch or reinstall is required.
- A failed Terminus run is latched as the fallback for that process, and Session Log records the switch. Test Access retries Terminus before probing the hotd0g carrier, XPC connection, Splork token, and representative paths.
- If automatic carrier discovery also fails, Settings → Access falls back to the On My iPhone folder picker instead of showing Terminus-only guidance.

### Builds

- Added `scripts/build-ipa.sh` for local and CI builds: release compilation, ad-hoc signing of the widget and app with their entitlements, signature verification, and `Samae.ipa` packaging.
- Rebuilds reuse a persistent DerivedData path and default to incremental Swift compilation, with the index store disabled and dSYM generation skipped. A cold build still compiles everything. Override `SWIFT_COMPILATION_MODE`, `DEBUG_INFORMATION_FORMAT`, `DERIVED_DATA_PATH`, `MARKETING_VERSION`, or `IPA_PATH` when needed.
- GitHub Actions now restores and saves the same DerivedData plus Xcode's shared SDK/module caches, skips installing XcodeGen when it is already present, and uses the shared build script for the signed release IPA.

## 3.0.1 (2026-12-27)

- Installed Wallpapers resolves the newest versioned PosterBoard snapshot and can save or share the HEIC originals.
- App Caches shows real app names and icons from the LaunchServices records instead of UUIDs.
- hotd0g no longer requires the Siri entitlement; iOS 27.3 App Group limits documented.
- The Cloud gallery's **Camlo Official** channel loads from the public Camlo wallpaper repo again, alongside CAPlayground, Nugget and the built-in landscapes.
- Localization: the new Wallpapers, Studio, Cloud and Settings screens are now fully translated across all 13 languages.

## 3.0 (2026-12-26)

### Search

- Search uses the native iOS navigation-bar field, with the system keyboard and clear controls.
- Search is available in Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches, and the custom wallpaper catalogue. Existing app pickers and per-app tools use the same field.
- MobileGestalt search finds built-in options, experimental entries, and saved custom entries. Resolution presets can be searched by device name or pixel dimensions.

### Access

- iOS 27.0–27.2.1 (builds 24A/24B) now uses Terminus automatically: ANE kernel read/write issues sandbox tokens for `/` and `/private/var`, giving full file access and covering the MobileGestalt cache without a carrier folder.
- iOS 27.3–27.4 beta 1 uses hotd0g file access with an automatic carrier: a visible file in the app's own Documents supplies the FileProvider identifier, so no On My iPhone folder has to be selected. The Splork App Group race is used only for the MobileGestalt cache.
- iOS 27.3 tests confirmed that `com.apple.developer.siri` and the VoiceShortcuts mach-lookup exception are not required for the hotd0g connection or the App Group parent grant. `Samae.entitlements` no longer declares either; the App Group remains required for Samae's MobileGestalt tools.
- The App Group-free MobileGestalt write routes tested on iOS 27.3 (legacy class-13 and class-2 container queries, direct LocalStorage `fid`, and the MobileHouseArrest code-signing identity) are patched or denied; see `docs/27.3-app-group-test-notes.md`.
- iOS 26 keeps the hotd0g/blobswap carrier route and Splork's MobileGestalt cache token.
- Test Access shows the active access method, Terminus status, covered roots, and checks `/Applications` in addition to the protected data paths on the Terminus route.
- Terminus sandbox tokens are cached privately per boot; the first run may download the exact kernelcache. Two unfinished runs disable Terminus until `Documents/.terminus_attempts` is deleted.

### Appearance and Settings

- Settings shows the Samae icon and uses consistent row sizes for Support and App Source. Manual update checks live in **Settings → App Source & Updates**.
- Cards follow the selected theme by default and support a custom color override. Banners default to 20% opacity and have their own opacity control, and resolution preset rows follow the current theme.
- **Settings → What’s New** opens the release highlights, full notes, and earlier releases.

### App lists and local data

- App Badges, App Launch Images, App Sound Files, App Caches, and app pickers share a consistent row layout. App Caches is available under Apps. Scans show inline progress and group results by app data, shared app groups, and extensions. Select a category to see its total or clean its results.
- App Caches now resolves containers from the LaunchServices records (and the container identifier attributes) instead of showing UUIDs. Extension rows show the parent app name plus the extension label, App Group rows say “App Group”, and the cleaner skips Samae's own container.
- App icons now fall back through App Group/extension parent bundle IDs, try the system icon API for installed and built-in apps, and use the App Store only when no local icon is available.
- App Sound Files and App Launch Images scan readable folders first, list matching apps, and let you scan again.
- Backups has a clearer overview and confirmation before deleting saved originals. Settings can schedule a local reset with or without keeping backups.
- Test Access shows a plain-language result. Credits identify Facet as huami1314’s project.
- Transfer Settings and Session Log live in Settings. Session Log also contains the system-log scan and cleanup controls.
- Software Updates has clearer option groups and fields.

### Wallpapers and Studio

- Studio has a new layout for Morph & Depth, Video Wallpaper, and landscape presets.
- The wallpaper file picker accepts videos as well as local `.tendies` and ZIP files. Packs can be queued or saved to Vault. Custom feeds are available in Import, and built-in catalogues are available in Cloud.
- The video loop setting is visible on the Import page. Installed Wallpapers uses a gallery grid. Open a wallpaper to preview its Lock Screen and Home Screen snapshots plus the highest installed `versions/<N>` copy of `Original.heic` and `portrait-layer_background.HEIC`; each image can be saved to Photos, and snapshots or HEIC files can be downloaded/shared. The old hard-coded `versions/0` lookup is gone.
- PosterBoard App Data Backup automatically scans the configured PosterBoard container and restores saved data after confirmation. Vault supports deleting selected saved packs together.

### Themes

- Passcode Theme and Dialer Theme share a glass keypad editor with matching artwork controls. Tap a key to pick its image and preview it before applying.
- Browse searchable online and saved themes in a grid or list. The repository editor opens when needed, and theme imports and single-app edits have their own sections.

### Wallet Card Face and UIKit

- Use the Wallet artwork editor to crop a photo, add multiline text, adjust its size, color, and position, and export the result as a PNG.
- UIKit shows readable option names and descriptions. The app chooser has search, a global option, and a field for a custom bundle ID.

### Builds and releases

- GitHub Actions builds with Xcode 27.1 on the `xcode-27` runner, matching Terminus's iOS 27.1 SDK checks.
- Manual **Build IPA** runs accept a version number and an optional **Create or update GitHub Release** toggle. The IPA, app version, artifact name, and release tag use the chosen version.

[Earlier release notes](Sources/Resources/changelog.json)
