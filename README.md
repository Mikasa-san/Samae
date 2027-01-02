<p align="center">
  <img src="docs/icon-rounded.png" alt="Samae" width="112" height="112">
</p>

<h1 align="center">Samae</h1>

<p align="center"><b>Your iPhone. Your look. No jailbreak required.</b></p>

<p align="center">
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/source-3.9.13-blue" alt="Source version 3.9.13"></a>
  <a href="#install"><img src="https://img.shields.io/badge/iOS-26.0%20%E2%80%93%2027.4%20beta%201-black?logo=apple" alt="Supports iOS 26.0 through 27.4 beta 1"></a>
  <a href="#install"><img src="https://img.shields.io/badge/jailbreak-not%20required-success" alt="No jailbreak required"></a>
  <a href="#jailbreak-edition"><img src="https://img.shields.io/badge/jailbreak-rootless%20%C2%B7%20RootHide%20%C2%B7%20TrollStore-brightgreen" alt="Rootless, RootHide and TrollStore jailbreak editions"></a>
  <a href="https://github.com/Mikasa-san/Samae"><img src="https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift" alt="SwiftUI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPLv3-blue" alt="License"></a>
</p>

<p align="center">
  <a href="https://www.paypal.me/hitoris">
    <img src="https://img.shields.io/badge/%F0%9F%92%96%20Donate-Keep%20this%20project%20up-ff5fa2?style=for-the-badge&logo=paypal&logoColor=white&labelColor=ff8fc7" alt="Donate via PayPal" height="46">
  </a>
</p>

<p align="center"><b>💖 Love Samae? A little donation helps keep this project up! 💖</b></p>

**Samae is a no-jailbreak customization toolbox for your iPhone.** It brings wallpaper creation, app icons and themes, hidden system preference editors, per-app artwork and sounds, cache cleanup, status bar controls, and backups together in one SwiftUI app. A separate **Samae JB** app is also available for **rootless jailbreaks, RootHide and TrollStore**; it uses direct jailbreak filesystem access, falls back to a one-shot root helper for protected data-volume files, and never starts Terminus, the hotd0g helper or Splork.

Version **3.9.13** fixes **Configuration Profiles** in Samae JB. Root-owned data-volume files such as `CloudConfigurationDetails.plist` are now written through a tightly scoped one-shot root helper after a direct protected-file open is denied, instead of stopping with “Read/write failed: Permission denied”. The 3.9.12 Samae JB app, its rootless `.deb`, RootHide `.deb` and TrollStore `.tipa` remain; this release rebuilds and updates all of them. See [the changelog](CHANGELOG.md) for every source change.

Version **3.9.12** added the separate **Samae JB** app. It gets its file access directly from the signed jailbreak/TrollStore entitlements, disables Terminus/hotd0g/Splork startup, removes the helper access controls, hides the native runtime, and can be installed alongside normal Samae. Terminus-only font and SnowBoard screens stay browsable but are marked unavailable.

Version **3.9.11** fixed **Icon Themes** on iOS versions without Terminus (iOS 26 and 27.3–27.4 beta 1). Icon Themes stays on the WebClips route there instead of attempting the Terminus-only Assets.car engine; the Real App Icon row is hidden, and an interrupted hotd0g helper connection now triggers a fresh visible-carrier refresh and one retry. If the helper still cannot connect, the app explains the carrier-folder and matching-signing fixes. The 3.9.10 Stop Terminus action and JinSB 2.6.0 / Terminus Beta 12 updates, 3.9.9 Cylinder/Terminus speed work, 3.9.8 F0nt features and clean hubs are kept.

**3.9.3**'s JinSB 2.0.1–2.1.2 port (now advanced through **JinSB 2.0.1 through 2.6.0**), the **iPhone 11 / `24A446` Terminus** fix, the missing **PingFangUI-names.json** resource check and the 3.9.2 **Icon Themes** fixes are kept.

Samae keeps its opt-in native mode: the runtime remains on its single newer Terminus engine, `Inject when runtime opens` is available in the native runtime's Settings, and the standalone JinSB background `Inject` Shortcuts action is not included because Samae must release Terminus and enter native mode explicitly. It keeps 3.9.1's duplicate Tools-row fix and 3.9.0's **JinSB 2.0** Apps tab, which injects source tweaks into Facebook, YouTube, X and TikTok. Every Terminus tool group and Samae Native Runtime are shown only on **iOS 27.0–27.2.1**; the rest of Samae supports **iOS 26.0 through 27.4 beta 1**, with automatic Terminus file access on 27.0–27.2.1 (A18/M4 chips require a manual Run Terminus) and automatic carrier setup on 27.3+. The unified Sources screen is available on every supported version, with its JinSB native row and native add option shown only in that range. The native runtime needs arm64e and iOS 27.0–27.2.1.

See [the changelog](CHANGELOG.md) for every source change. In the app, open **Settings → What’s New** for highlights, the full release notes, and earlier releases.

[Install](#install) · [Jailbreak edition](#jailbreak-edition) · [What's new](#whats-new-in-3913) · [Screenshots](#screenshots) · [Features](#feature-tour) · [Access](#access-modes) · [Releases](#releases) · [Troubleshooting](#troubleshooting)

## What’s new in 3.9.13

- **Configuration Profiles writes work again.** The Profiles editor could read `CloudConfigurationDetails.plist` but applying `IsSupervised` or another switch ended with “Read/write failed: Permission denied”. The file is in a root-owned SystemGroup container, so `no-sandbox` alone was insufficient. Samae JB now falls back to a bundled one-shot root helper when a direct `open(O_WRONLY)` is denied with `EACCES`/`EPERM`.
- **One-shot root helper.** `SamaeJB.app/Helpers/SamaeRootHelper` runs as uid 0 only for the duration of one write, create or remove and then exits. It accepts only absolute regular-file paths, refuses symlinks, bounds input size and preserves owner, mode and immutable/append flags. The helper refuses to run unless its parent executable resolves to `SamaeJB` in the same app bundle. It is not a daemon and exposes no shell.
- **Works across distribution formats.** The app requests `com.apple.private.persona-mgmt` and launches the helper with the root persona, which is the TrollStore path. The Debian `postinst` also installs the helper as setuid-root as a fallback for rootless/RootHide bootstraps that do not allow persona adoption. The helper still enforces its parent check in both paths.
- **Existing direct access stays direct.** The fallback is only used after a direct protected-file open is denied. Ordinary own-container writes, App Group writes and every reader keep using direct syscalls. **Test Access** now also reports whether the root helper is ready.
- **Normal IPA unchanged.** The normal Samae target keeps its Terminus/hotd0g routes, and the 3.9.12 Samae JB identities and packaging remain. Only the jailbreak output version changes to 3.9.13.
- **Validation.** **40 test files / 1,321 checks** pass. The normal IPA and all three jailbreak packages build, sign and verify. No phone was touched. No phone was touched.

## What’s new in 3.9.12

- **A separate jailbreak app.** **Samae JB** is a new target with its own `com.hitori.samae.jb` bundle ID, **Samae JB** display name and matching widget bundle. It can coexist with normal Samae; each app has its own containers, preferences and App Group. The persistent backups under `/private/var/mobile/Media/Samae/Backups` are shared.
- **Three jailbreak packages.** The same arm64e app is packaged for **rootless** (`/var/jb/Applications`, `iphoneos-arm64`), **RootHide** (unprefixed payload in the randomized jbroot, `iphoneos-arm64e`) and **TrollStore** (`.tipa`). RootHide packages include the relative `.jbroot` loader links for the app and widget; both Debian packages register the app through `uicache` in `postinst`.
- **Direct filesystem access.** The jailbreak target is signed with `platform-application`, `no-sandbox`, `storage.AppBundles`, `storage.AppDataContainers` and its own App Group. It keeps a normal app container. It never tries Terminus, the hotd0g helper, a carrier folder or Splork, even on an iOS build where Terminus would otherwise be available.
- **Terminus/native tools handled explicitly.** The compile-time edition gate makes **Test Access** report the direct route and hides carrier setup, Sandbox Token, Run/Stop/Experimental Terminus, Real App Icon and the native runtime. Terminus-only font, clock, keyboard and SnowBoard screens stay available for browsing/importing but are marked **Unavailable in Samae JB** and cannot apply changes. Icon Themes uses direct WebClips instead of `Assets.car`, and access failures explain that this edition expects a jailbreak/TrollStore signature rather than offering helper fixes.
- **No root daemon.** The edition does not install a setuid helper or spawn commands as uid 0. It runs as the jailbroken app's user and direct file access, so Unix ownership and iOS permissions still apply to system-owned paths. It is not a way to gain root.
- **Mac validation.** **40 test files / 1,315 checks** pass. The normal IPA and all three jailbreak outputs are built from their own targets, signed with `ldid` where required, and verified. No phone was touched.

## What’s new in 3.9.11

- **Icon Themes on non-Terminus iOS.** On iOS 26 and iOS 27.3–27.4 beta 1, Icon Themes no longer uses the Terminus real-icon engine or tries to open `Assets.car`. The Advanced **Real App Icon** row is hidden there, and the screen explains that Icon Themes creates WebClips through the hotd0g helper. The A18/M4 Terminus start rule and the Terminus real-icon path on supported 27.0–27.2.1 builds are unchanged.
- **Stale carrier recovery.** If the hotd0g helper reports an interrupted or invalidated XPC connection, Samae refreshes the visible `Samae.carrier` file in its Documents folder, retries carrier discovery while iOS indexes it, clears the storage-class refusal cache, and retries the icon grant once. The previous carrier bookmark is restored if no replacement is found. A 20-second cooldown prevents a failed 54-icon batch from repeating the refresh for every icon.
- **Clearer errors.** If the helper still cannot connect, the error now says to choose a carrier folder under **On My iPhone** in **Settings → Access**, and if it still fails, to re-sign Samae with a profile whose application identifier matches the bundle ID. This is the remaining signing limitation on those iOS versions, not an Assets.car attempt.
- **Validation.** 39 test files and **1,273 checks** pass. No phone was touched for this fix; runtime behavior on iOS is compile and static checked only.

## What’s new in 3.9.10

- **Stop Terminus (issue #80).** When a Terminus kernel session is live, **Settings → Access** now shows **Stop Terminus**. After confirmation, Samae waits for any in-flight warm-up, stops Live Tweaks and its audio keep-alive, releases the kernel/ANE and SpringBoard session immediately, and keeps the boot-scoped file-access tokens until Samae quits. **Run Terminus** reappears so the session can be restarted. A stopped session is not automatically warmed again and is not resumed after Samae's respring. This gives users a safe way to release the socket carrier before quitting instead of relying on the ten-second background grace period.
- **JinSB 2.6.0 runtime.** Updated the embedded runtime from JinSB 2.3.2 through 2.6.0: `setPref()` for scripts, `script_is_loaded`, LastCall crash attribution that names the script and selector when SpringBoard ends, Pump early-end detection, the Hook alias replacement fix, stable ivar lookup and `rl_setIvarObject`, source search, Update All and a 64 MB source index, selected-package stat caching and normalized duplicate-source checks, Tweaks search/on-off sections with Turn All Off/Back On, ClipLog's late/allow paste options, source sharing, decimal sliders, the LabelFade clamp fix, MilkyWay's keyboard-in-a-window support, and updated Atria, 2nd and ClipLog assemblies. JinSB's KeepRunning/Resident “stay running after closing” engine, background relaunch/injection, Shortcuts action and its authoring tooling are intentionally not copied: Samae's native mode stays explicit, process-scoped, and must release Terminus before exiting.
- **Cyanide-terminus Beta 12 engine fixes.** Ported the H18 guard snapshot fix, the global 24A5390f one-map zero carrier, the A14 legacy H13 clone fallback (keeping Samae's hardware-validated A13 plan), bounded Duo connect/handshake/session/stop waits, worker listener recreation and stale-fd cleanup, stalled-session handling, batch live-resolver reads and the sparse kstackptr proof. The validated device matrix is unchanged: **897 profiles**, with 162 on the default allowlist, 323 Experimental, 383 beta file-tools and 29 blocked pairs. Dynamic file-tools/offset admission, Force Dynamic Offsets, the kernel identity catalog and new device profiles such as iPad15,3 are not part of this update.
- **Beta 12 tweak fixes and options.** Locked App Previews now finds locked apps on iOS 27; Disable Today View also corrects the page-dot count; CarPlay without Siri keeps its patched process running; Circle Icons can choose Home Screen, Dock, open folders and App Library; iPad Dock can set its distance from the bottom; Home Layout Extras can scale badges; Hide Dock Background accepts a colour; Spotlight Dismiss is new; and Icon Layout Backup can export/import a layout file. These live inside the existing SpringBoard sections with experimental notes where not yet confirmed; CC Toggles, Force 120 Hz, Clear Backgrounds, Landscape Lock, PlsDontCrack/Cylinder Duo and the Tendies/PosterBoard changes are not ported in this pass.
- **elixss is a credited contributor.** PR #74 is merged into main history; its CameraClick source files were already identical in 3.9.8, so no code changed, but the authored commit now lets GitHub list elixss in the repository's contributor list.
- **Validation.** 38 test files and **1,257 checks** pass. A clean Release device build compiles. No phone was touched for this batch; runtime behavior on iOS is compile and static checked only.

## What’s new in 3.9.9

- **Cylinder bakes faster.** The recorder now samples 512 steps with a 0.5-point fit tolerance instead of 1024 steps and 0.3 points. In a Simulator benchmark of all 71 effects on a 393×760 page with 24 icon frames, recording fell from **1.296 s to 0.666 s** and average keyframes from **720.5 to 617.3**. The simulator measured recording only, not the SpringBoard install.
- **Cylinder reuses recordings.** A page that already has every place of the full layout reuses that recording instead of running its scripts again, and identical pages are recorded once. A bounded cache (32 recordings / 24,000 keyframes) keeps recordings for repeated Apply and multiple Home Screens, and hands each caller fresh animation objects so the page-crossing step cannot corrupt it.
- **Terminus reuses a ready backend.** The warm-up returns immediately when the kernel backend is already serving, and no longer repeats `offsets_init()` or the acquisition entry point. Tools that open after the first one skip that setup.
- **Terminus warms at the right time.** Cached boot tokens start the kernel warm-up as soon as access is active, including foreground recovery and the launch path. A failed automatic warm has a 30-second cooldown so opening tools does not retry the ANE chain on every tap; Test Access and Run Terminus bypass it. A respring waits for an in-flight warm-up before releasing the carrier.
- **Safety stays the same.** A18, A18 Pro and M4 still require a manual Run Terminus start, and Samae still releases the kernel/socket carrier before every respring because leaving it installed can panic iOS in `sbflush`. Native mode and manual-start devices never receive the automatic warm-up.
- **Validation.** 35 test files and 1,089 checks pass. The Simulator recorder benchmark is compiled from the app's own recorder and the vendored Lua scripts. No phone was touched for this batch; runtime behavior on iOS is compile and static checked only.

## What’s new in 3.9.8

- **F0nt-Store is the default font store.** **Settings → Sources** gains a built-in **F0nt-Store** row that opens the new **Font Store**. It was ported from F0nt's store UI and server contract, with Samae's Sources screen as the only place to change the index URL. A custom HTTPS index, GitHub repository or `owner/repository` can override the default; removing it restores F0nt-Store.
- **Preview, search and one-tap apply.** Font Store shows each pack's preview, author, license, size, file count, keyboard indicator and supported iOS range. Downloads show progress and can be cancelled; packs are checked against the index's byte size and SHA-256 and cached locally. A cached pack is verified again before applying. The detail sheet supports fullscreen preview and pinch zoom.
- **System font packs.** Packs use the F0nt folder layout (`Core/SFUI.ttf`, `CoreUI/Keycaps.ttc`, …). Every entry is matched to an existing system font before writing, so packs cannot create arbitrary files. ZIP path traversal, hidden metadata, encrypted entries, ZIP64 and oversized entries are rejected. Fonts larger than their target are encoded as WOFF2, including TTC collections, and padded to the original file size.
- **All F0nt font targets.** A pack or matching font file can replace the system font, keyboard fonts, emoji, and the other files in the system Fonts folders. Applying an SFUI font also generates the status-bar battery font with its light and bold weights and the Lock Screen clock collection unless the pack supplies those files. Samae's existing Chinese, Mono, Italic, custom-path and local-font tools remain available.
- **Custom imports.** **System Font Packs** imports `.ttf`, `.ttc`, `.otf` and `.woff2` files and keeps them in `Samae > SystemFontImports`; the original file name selects the system target. Apple Color Emoji can be imported separately and is applied to both emoji collections. Imported files and emoji can be removed individually.
- **Keyboard font after respring.** Before a keyboard font is written, Samae clears the pre-rendered keyboard cache through its existing Terminus path grant. The exact bytes written are remembered per iOS build, and **Re-apply Keyboard Font** restores keyboards and any other font iOS evicted from the page cache without re-importing it.
- **Backups now cover every font target.** Originals are saved once per iOS build before the first write, including the battery and clock companions, keyboard files and emoji. They live under the persistent `/private/var/mobile/Media/Samae/Backups` tree and survive deleting and reinstalling Samae. Existing SFUI, PingFang, clock and source-font backups are migrated into the shared store without replacing newer files. Restore writes every changed original back through Samae's Terminus writer.
- **Automatic respring, with a choice.** Font Store and System Font Packs can apply a pack and respring in one step, like F0nt. **Respring after applying** can be turned off to review the result first. Samae keeps its existing permission grants, kernel session cleanup and file writer; F0nt's second kernel bridge and grant code are not copied.
- **No second source editor.** F0nt's store-source alert is not carried over. **Manage Sources** and the built-in/custom font-store rows live in the existing **Settings → Sources** screen, alongside Samae, JinSB, companion-app and theme/font sources.
- **Cleaner Tools.** Tools goes from 38 top-level rows in 10 groups to 25 rows in 8 sorted groups. **Fonts** contains Font Store, Font Overwrite, System Font Packs, Lock Screen Clock Font and Keyboard Skin. **SpringBoard Tweaks** groups Home Screen, Clock/Grid/Overlays, Effects and Device/Services. **SnowBoard Lite** and **Real App Icon** now live under **Icon Themes** in the Themes tab; the separate Tools rows and the Terminus Maintenance group are gone.
- **Terminus resumes itself after respring.** Samae still releases the kernel/socket carrier before every respring because leaving it installed can panic iOS in `sbflush`. It now records the respring for the current boot, stores the boot-scoped sandbox token strings in a protected file instead of relying on preferences, and automatically re-consumes them and warms the kernel backend when the app becomes active again. The manual **Run Terminus** tap is no longer needed after Samae's own respring; if iOS has ended the process, the normal launch route resumes automatically.
- **Settings and Phone icon theming.** The SpringBoard themer now merges every available icon-model collection, accepts icon classes that implement only some of the image methods, stages canonical `com.apple.Preferences` and `com.apple.mobilephone` files from Settings/Phone aliases, and recreates visible icon views after applying. This targets the two system icons that stayed stock; it is compile/static checked only on this Mac.
- **CameraClick is built in.** The built-in source now includes **CameraClick** by **elixss** (GPL-3.0): one, two and three presses of Camera Control each run the Action Button's action, the flashlight, the camera or Silent Mode, including on the Lock Screen and with the display off. It is off until installed from the built-in source and needs the native runtime plus an iPhone with Camera Control. In iOS Settings › Camera › Camera Control, choose **None** so iOS does not also open its own app. elixss remains credited in **Credits & Licenses**, the README and THIRD_PARTY_NOTICES.
- **Validation.** 34 test files and 1,064 checks pass, including a compiled macOS host test for ZIP mapping, catalog parsing, the battery weight axis, the Lock Screen clock TTC and WOFF2 fitting. No device testing was done for this batch; runtime behavior is compile and static checked only.

## What’s new in 3.9.7

- **One Sources screen.** **Settings → Sources** lists built-in sources with their purpose and URL: **Samae** (app updates), **JinSB** (native JavaScript tweaks), **Cyanide Terminus** (companion app source) and **siieo.github.io** (theme and font `.deb` packages). Your native tweak sources, Sileo repositories and custom wallpaper feed appear in the same list. One **Add Source** flow adds a JinSB-format native tweak source, a theme/font `.deb` repository or a wallpaper feed.
- **No duplicate source editors.** Tweak Sources and App Source & Updates are no longer separate entries. The Sileo browsers in SnowBoard Lite, Icon Themes and Font Overwrite keep browsing, saved packages and local `.deb` import but link to **Manage Sources**; the native tweak browser is read-only; the custom wallpaper catalogue refreshes from the feed set in Sources. The built-in siieo repository is always kept. The JinSB native row and native add option remain hidden outside iOS 27.0–27.2.1.
- **Backups survive reinstalling Samae.** Backup folders now live in `/private/var/mobile/Media/Samae/Backups`, outside the app container. Existing backups are moved there on launch and the old paths become symlinks. Deleting Samae removes only the links; reinstall Samae and the Backups screen finds the same originals again. The normal reset keeps backups; **Reset Everything Including Backups** deletes the persistent folder.
- **Hidden SpringBoard Settings removed.** The two-switch page and its Tools entry are gone.
- **Validation.** 31 test files and 1,002 checks pass, including a compiled host test that simulates deleting the app container and verifies the backup links and data after reinstall. No device testing was done for this batch.

## What’s new in 3.9.6

- **SnowBoard Lite themes through SpringBoard.** Imported `.theme` folders and ZIPs now apply to SpringBoard's live icon views instead of rebuilding app `Assets.car` files. Phone (`com.apple.mobilephone`), Settings (`com.apple.preferences`) and other system apps are covered, including files named `Phone.png` and `Settings.png`; one apply session covers the whole theme, and a three-icon test on an iPhone 11 finished in 0.2 s. **Restore Stock Icons** brings the originals back immediately, and `HideLabels` from `IconOptions.plist` is applied in the same session. A respring restores the stock icons.
- **Icon Themes (issue #71).** Real-icon mode now passes the theme image as the dark rendition too, so it works in dark appearance. Its installed-app list includes `/Applications` and `/System/Applications`, so Phone and Settings can be selected. The 3.9.2 batch and failure-reporting fixes remain.
- **A13 one-session limit (issue #75).** The A13 Legacy route allows one SpringBoard or target-process session per Samae launch. A second attempt is refused before touching the kernel; theme Apply and Restore are disabled and the UI explains why. On the test iPhone 11 the Legacy session's teardown also restarted SpringBoard, so the in-memory theme did not persist there. Duo devices keep sequential sessions and can apply another SpringBoard or status-bar change without reopening Samae.
- **Fonts Apply All.** Font Overwrite's local font rows gain **Apply to all text targets**. It replaces Regular, Mono and Italic with the chosen font, plus Chinese when the font has Chinese glyphs; Emoji stays unchanged.
- **Hide Airplane Mode (issue #72).** The status bar's Hide Icons section gains a Hide Airplane Mode switch. It writes `airplaneModeEntry` as a disabled entry and is included in portable settings and reset.
- **Status bar live update (issue #73).** The Terminus fallback no longer asks SpringBoard to re-read `StatusBarOverrides.archive`. Samae sends the bytes it already built into SpringBoard, uses an owned buffer there, and keeps the decoded record alive across the remote calls. This fixes the decode failure on iOS 27.2.1 and avoids racing SpringBoard's own archiver writer.
- **Validation.** 30 test files and 930 checks pass. On a physical iPhone 11 running iOS 27.0.1 (`24A446`), the SnowBoard Lite themer applied Phone, Settings and Safari in 0.2 s, the status-bar publisher decoded a 1424-byte archive containing Hide Airplane Mode through the new direct-data path, and the A13 gate refused a second session. The status-bar probe ran decode-only so no live override was left on the device. The A13 Legacy session's pre-existing teardown failure (`write64_exact` during machine-flag restore) restarted SpringBoard after the themer session, so the in-memory theme did not survive for visual confirmation on A13; the Duo path remains compile and static checked only because no Duo test device was available.

## What’s new in 3.9.5

- **Terminus devices and engine.** Cyanide-terminus beta-10/beta-11 brings **897 device/build profiles**, the full iPhone/iPad target matrix, iPhone 18 Pro and iPad mini A20 Pro build support, exact offsets for 29 more pairs, the iPad Pro 13-inch (M5) `24A5390f` layout, M5 iPad thread offsets and derived-layout diagnostics. The support matrix lists 162 Supported, 323 Experimental, 383 beta file-tools and 29 blocked pairs. Samae keeps its hardware-validated iPhone 11 A13 redirect plan rather than upstream's unverified H13 candidate.
- **More than one SpringBoard session per launch.** The in-process Duo worker keeps serving sessions, so a second tweak, Live Tweaks run or App Decrypt can open its own session without reopening Samae. The worker restores the socket carrier's mach-guard fields and reopens a retained handler that only needs a reopen.
- **Hotspot TTL / Hop Limit.** Device Tweaks gains a section that sets the default IPv4 TTL and IPv6 Hop Limit to 63 or restores 64. The two addresses come from the exact kernelcache's sysctl table, and every write is read back. A respring keeps the values; a restart resets both to 64.
- **Home Screen and Dock tweaks.** **Circle Icons** (60–100% roundness), **Disable Today View**, an empty page-slider option for **Hide Page Dots**, **Icon Layout Backup**, the **iPad Dock** recent-apps count (1–8) and its recent-apps/App Library switches, and the **SBCustomizer** grid on both screens of an iPhone Duo. **Hide Dock Background** now works on both Duo screens.
- **Cylinder.** Handles the inner Duo screen in both orientations, moved icons, the first page while pulled aside and editing; page positions follow the visible pages and the real icon grid.
- **Status bar and overlays.** **NiceBar Lite**'s layout engine gets upstream's Dynamic Island geometry, display corner radius, corner-aware margins, per-slot offsets and background opacity; Samae's default layout keeps its slots, uses 0.92 opacity and leaves the offsets at zero. **NSBar** gets a transparent text-only mode. Font Overwrite keeps color fonts' COLR/CPAL tables. FastLockX Lite no longer unlocks on stale authentication after wake, and Locked App Previews/RemoteObjC fall back to CoreFoundation symbol lookup when dlsym is unavailable.
- **JinSB 2.3.2.** New **Fonts** (another SpringBoard font, including imported fonts in `On My iPhone > Samae > Fonts`) and **KeyboardStyle** (black, picture or colour keyboard in every app, covering the suggestion row) native tweaks. SpringBoard lists are read from a copy made in one turn, and layout constraints iOS would refuse are left out. JinSB's kernelcache refetch is not copied because Samae's Terminus engine downloads the exact kernelcache first.
- **Not ported.** Cyanide's own app UI, installer, queue bar, source entries, telemetry and auto-apply Launch Options. Its removal of Arrange Pages and its live-tweak retirement are specific to its architecture; Samae keeps both. Circle Icons is not refitted automatically after a grid or icon-scale change; apply it again.

- **Validation.** 29 test files and 871 checks pass. On a physical iPhone 11 with iOS 27.0.1 and `24A446`, Terminus reached KRW on the socket carrier and read the kernel header. A device probe read the default IPv4 TTL and IPv6 Hop Limit as 64, set both to 63 and restored both to 64 with matching read-backs. The Duo sequential-session route, iPad and iPhone Duo-only tweaks and the automatic Cylinder refit are compile and static checked only.
## What’s new in 3.9.4

- **Sileo repositories.** Add any repository root URL. `https://siieo.github.io/` is included by default. Samae reads the Packages index (xz, gzip, bzip2 or lzma) and lists only theme and font packages.
- **Install themes from `.deb`.** Import a local `.deb` or download one from a repository. Every `.theme` folder is extracted, including packages with several variants such as FelicityPro. The folders are saved to `On My iPhone > Samae > Themes` and can be opened by SnowBoard Lite and Icon Themes; the native Themes tweak reads the same folder.
- **Install fonts from `.deb`.** Font Overwrite accepts local `.deb` files and has its own Sileo browser. `.ttf`, `.ttc`, `.otf` and `.otc` fonts are extracted into its local font library, ready to preview and apply.
- **Saved downloads.** The original `.deb` files are kept in `Samae > Packages`. The browser lists saved packages so you can reuse them without downloading again; the repository list and saved-package records survive relaunches. Swipe to delete a download or an extracted theme.
- **Validated on iPhone 11.** The Nezuko repository returned 240 packages (25 themes, 42 fonts). Stacks extracted `Stacks.theme` with 124 Icon Themes-compatible icons; Galaxy Font produced `ADTTime.ttc` for Font Overwrite; the local FelicityPro `.deb` produced six themes; and three saved records survived a relaunch. Terminus reached a live KRW session and consumed its sandbox tokens during the same tests.
- **Limit.** Packages compressed with zstd report a specific unsupported-archive error. The sample repository and all supplied packages use xz or gzip.

## What’s new in 3.9.3

- **Three new compiled tweaks.** **RealActionButton** chooses actions for one and two presses of the Action button while holding it keeps the iOS action. **ClipLog** keeps copied text and images, opened by a swipe up from the keyboard or the Action button. **Themes** applies SnowBoard/Anemone icon themes from `Documents/Themes`. Their settings are in the runtime's Tweaks tab.
- **Atria and the status tweaks.** Atria adds switches for hiding icon names on the Home Screen, in folders and in the App Library, plus the welcome text and weather icon. Its App Library now falls back to the stock list-layout provider when the tweak arrives late. 2nd keeps large clock text from being restyled, and NetHUD records the final colour in a burst of one-line updates.
- **Injection fixes.** App injection finds system libraries when the target maps its shared cache elsewhere (WeChat on A15 and later), and relocates every shared-cache address sent to or received from that target. The lock swap checks the known 27.0.1 stack depth first, shortening the time the lock is held. The early iOS 27.0 beta ANE post-store reject (`0x10004`) is accepted and retried correctly.
- **Terminus on iPhone 11 (`iPhone12,1`) / `24A446`.** The exact kernel derives redirected A13 planes (reads 237/238, writes 93/94), but the native H12 read model is baked for the legacy planes. The redirect target now uses the generic read graph, the H12 one-map zero graph, the H12 compiler-clone transport and max-write completion acceptance, with the exact-write caller procedure at plane 163. It reaches a live KRW session and the Terminus sandbox tokens on a physical iPhone 11 running iOS 27.0.1. A failed start also reports the engine's actual error instead of only the generic kernelcache/network suggestion.
- **Lower battery use.** The call pump sleeps on the result word until the target wakes it instead of polling every 0.5 ms. Tweak timers and JavaScript `every()` timers rest while the display is off. The keep-alive assertion asks for termination resistance and a jetsam rank so background tweaks are less likely to be ended.
- **Leftover model cleanup.** The engine remembers loaded and compiled ANE models and purges their copies after the kernel session. The native runtime's trash button asks iOS to run its dangling-model cleanup, and logs free space for ten minutes. Models younger than a day are kept by iOS.
- **Native runtime settings.** The Log tab has a gear button with **Inject when runtime opens** and **Return to Home Screen**. These apply after you start Samae Native mode. The native runtime remains opt-in.
- **Not ported:** the standalone JinSB app-wide auto-injection and background Shortcuts action. Samae has no separate always-native app shell; it must release Terminus and enter native mode first. The per-runtime settings above cover the safe part of those commits.
- **Chinese Font Overwrite restored.** The 232-face PingFang name table required by the Chinese converter is now bundled as `PingFangUI-names.json`; it can no longer be omitted without failing the IPA build. A missing, unreadable or invalid table now reports that specific problem instead of the generic conversion error.
- **Icon Themes fix retained.** 3.9.2's `/Applications` and `/System/Applications` lookup, sealed-volume writes, batch continuation, failure reporting and English CoreUI errors are still included.
- **Validation.** Terminus kernel access on iPhone 11 / `24A446` was validated on a physical device. The rest of 3.9.3 remains compile and static checked only; the native runtime is still experimental and can freeze or restart SpringBoard or an app.

## What’s new in 3.9.2

- **Settings and other `/Applications` apps.** Non-removable system app bundles live directly in `/Applications` or `/System/Applications`; the real-icon engine now searches both after the user-app containers. This resolves `com.apple.Preferences` and keeps container copies preferred when both exist.
- **A batch finishes.** One failed icon is logged and reported instead of aborting the remaining apps. Progress shows the real position, successful icons stay recorded, and a partial batch still offers Refresh SpringBoard. The alert shows the applied count and every failed app.
- **Clear errors.** The CoreUI icon engine's failure details are now English instead of mixed English and Chinese.
- **System files.** `/Applications` uses the sealed-volume in-place writer. If a rebuilt `Assets.car` cannot fit in the original file, that app is reported as failed and the batch continues.
- **Still device-unvalidated.** Compile and static verification only; no physical device was available.

## What’s new in 3.9.1

- **No duplicate Tools rows.** App Tweaks has two rows that share the `app.badge.checkmark` symbol: **Real App Icon** and **3 App Bypass**. The tools list used only that symbol as each row's SwiftUI identity, so one row could be drawn twice and the other left out (reported on 3.8.8). The identity now includes icon, title and detail; all 39 tools across 10 sections show once.
- **Distinct credit rows.** Credits project rows now identify by name and URL, so contributors whose projects share one repository link (34306 and kolbicz) keep every row.
- **Checked.** Added a catalog audit covering every Tools section, the seven App Tweaks rows and every credit-project ID. No runtime behavior changed in this patch.

## What’s new in 3.9.0

- **Tweaks inside apps.** Samae Native Runtime now carries JinSB 2.0's **Apps** tab. After SpringBoard is injected, choose Facebook, YouTube, X or TikTok and tap **Inject** to run its source tweaks inside that app. Each entered app gets an isolated engine copy (three per run), and its tweaks last until the app is closed.
- **Built-in app tweaks.** The built-in source adds **Facebook Plus Lite 1.1**, **YouTube Lite 1.0**, **X Lite 1.0** and **TikTok Lite 1.0**. The script API adds `always()` and `filter()`, and `package.json` now accepts an `app` bundle identifier. The source builder and template carry the new field.
- **Safer injection.** The sleeping helper thread is marked `TH_OPT_IDLE` so an iOS CPU-time query cannot freeze the phone, the lock-swap stack depth is remembered, and the app's arm64e slice must match the phone's system binaries. Entering an app now stops it while its threads are examined, arms only idle threads, and handles an app that ends early.
- **Smaller log.** The native log rotates at 4 MB to `samae_native_log_old.txt`; the in-memory log is capped at 1.5 MB.
- **Terminus shown only on 27.0–27.2.1.** On iOS 26 and iOS 27.3+, Samae hides every Terminus tool group, Tweak Sources and Samae Native Runtime. The C kernel gate still enforces the same range; non-Terminus access routes keep working.
- **Device-unvalidated.** Compile and static verification only; no physical device was available. The native runtime remains experimental and can freeze or restart SpringBoard or an app.

## What’s new in 3.8.9

- **RemoteCall fails closed.** On a Terminus target the old iOS 26 engine is no longer used for any process, SpringBoard included. A build without a named Duo target now refuses SpringBoard tweaks instead of writing the A13 `task_exc_guard` slot or arming threads with iOS 26 layout offsets.
- **iPhone 12 on the release builds.** iPhone 12 mini, 12, 12 Pro and 12 Pro Max on 27.0 RC/R1 (`24A435`/`24A437`) alias the byte-identical `24A446` RemoteCall target and are admitted by default. The support matrix now lists 161 supported pairs and 11 Experimental pairs.
- **Hide Home Bar, no respring.** On iOS 27 Samae sets `MTLumaDodgePillSettings` phone and iPad heights to 0, relayouts the Lock Screen affordance and restores both in session. The old MaterialKit page-zeroing path and the unused kernel file-page zero helper are gone.
- **Negative Home margins.** Home Layout Extras accepts Home extra values down to -40 pt. Outward movement stops at the status bar, an 8 pt side margin and the bottom labels above the search button; the per-page fallback refuses outward movement because it cannot read the stock margins.
- **A13 Powercuff and CarPlay without Siri.** CarPlay and thermalmonitord open named A13 legacy sessions; thermalmonitord targets its main thread, and Powercuff skips the Duo thread override. The device-tweaks UI now offers both tools whenever a named session route exists.
- **Cylinder-Reborn v1.2.1.** Cylinder finds every Home Screen view, reads the real cell grid, defers per-page icon work until a swipe starts, handles tilted effects and restores edge antialiasing, with the faster flick path. The Suck and icon_random Lua scripts get their upstream edge-case fixes.
- **Scope.** Cyanide's own UI, localization, log-color and LiveWP/Gravity Lite work is not ported, and the A13 Live Tweaks removal does not apply because Samae's Live Tweaks are Duo-only.
- **Device-unvalidated.** Compile and static verification only; no physical device was available. Terminus tweaks remain experimental.

## What’s new in 3.8.8

- **Freeze fix when closing inside a hook.** JinSB 1.0.14's dead-man change now answers the exception SpringBoard was working on if Samae disappears, and hook calls return through a per-depth gate. A late return reaches the hooked method's caller instead of waiting on an invalid address.
- **Shorter injection lock.** Helper-lock polling drops from 50 ms to 3 ms, a previous stack slot is reused for later injections, and the candidate thread limit drops from seven to three.
- **Hook-name safety.** Hook selector storage grows from 128 to 768 bytes and gains gate-generation and lost-thread handling.
- **No architecture change.** 1.0.14 only changes the hook/injector layer. The single Terminus engine, Samae naming, native Tweak Sources, source IDs and JinSB credits remain as in 3.8.7.
- **Experimental and device-unvalidated.** Still needs arm64e and iOS 27.0–27.2.1; a bad hook can freeze or restart SpringBoard. No physical-device validation was possible.

## What’s new in 3.8.7

- **One Terminus.** JinSB's older `terminus/` snapshot is gone. The native runtime's kernel adapter opens Samae's single Terminus engine, then closes the session after injection. There is no second engine, no second set of templates and no duplicate kernel setup.
- **Samae Native Runtime.** The runtime is now part of the Samae app instead of a separate `JinSBNative.framework`. Paths, facades and UI use Samae naming. It is opt-in at **Tools → Tweaks & Sources → Samae Native Runtime**; starting it releases Samae's Terminus session and keeps Samae's Terminus routes off for the rest of the run.
- **Cleaner native tweaks.** The duplicate native Cylinder and its Lua copy were removed. Samae's existing Cylinder remains. The native runtime keeps MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, and the built-in JavaScript tweaks.
- **Tweak Sources on native hooks.** Sources now use the `source_template` format (`source.json`, `package.json`, `tweak.js`) and the native JavaScript runtime. The repository includes `source_template/`, the built-in `source/` folder and `tools/make_source.py`. Samae's old RepoTweaks JSON-feed engine and the Live Tweaks downloaded-JS toggle were removed; existing built-in RemoteCall tools remain.
- **Credits.** JinSB's runtime, native tweaks, source format and JavaScript tweaks are included with the author's permission. Attribution remains in the app credits, README, third-party notices and the [JinSB notice](Sources/Access/SamaeNative/NOTICE-JinSB.txt).
- **Experimental and device-unvalidated.** The native runtime still installs hooks inside SpringBoard. It needs arm64e and iOS 27.0–27.2.1; a bad hook can freeze or restart SpringBoard. This build has compile/static verification only.

## What’s new in 3.8.6

- **Native hook runtime, opt-in.** **Tools → Tweaks & Sources → JinSB Native Runtime** opens JinSB's log, tweak and source tabs in an embedded framework. MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, Cylinder and the built-in JavaScript source (ClearDock, LabelFade, NoPageDots) are included. It needs arm64e and iOS 27.0–27.2.1.
- **One hook channel at a time.** Starting native mode stops Samae Live Tweaks and releases Samae's Terminus kernel session. Samae's Terminus routes stay disabled for the rest of the run, because both engines use SpringBoard's exception/hook channel.
- **Process-scoped.** JinSB cannot remove its hooks without ending the Samae process. Closing the JinSB screen after injection does not remove them. Terminate Samae to return to normal Samae/Terminus; the next launch starts in normal mode.
- **Experimental.** Hooks run inside SpringBoard, so a faulty hook can freeze or restart it. The runtime is built as its own framework with its own Mach-O header and resources. This build has no physical-device validation.
- **Permission and licences.** The unlicensed runtime and MilkyWay/DuoMirror are included under the JinSB author's stated permission, confirmed by the user. GPL-3.0/AGPL-3.0/MIT components keep their licences; see [JinSB native notice](Sources/Access/SamaeNative/NOTICE-JinSB.txt) and [third-party notices](THIRD_PARTY_NOTICES.md).

## What’s new in 3.8.5

- **JinSB 1.0.13 pulled.** Its GPL-3.0 Terminus beta-build changes are now in Samae: the KASLR function-start scan handles direct-only functions without a `bti c` landing pad, and the host-statistics scan recognises the iOS 27.0 beta `umaddl` signature.
- **Unsafe betas blocked.** iOS 27.0 beta 1 and beta 2 (`24A5355q`, `24A5370h`) are rejected before kernel work. Their ANE driver takes two more objects from the forged context.
- **Native hook runtime deferred.** 3.8.5 did not include the native hook runtime, MilkyWay, Atria or DuoMirror. 3.8.6 adds them as an opt-in embedded framework after the author's permission was confirmed. See [JinSB review](docs/jinsb-review.md).

## What’s new in 3.8.4

- **Faster when the device permits it.** Samae now measures whether Terminus' kernel stores are visible when the write returns. Only after three successful probes does it shorten the fixed 1.2 s settle and 1.5 s unload waits; otherwise the original waits remain. `--no-store-calibration` disables the measurement.
- **Socket install safety.** The socket receive tail is now confirmed visible before the kernel's next send can use it.
- **5 App Dock covers the Duo.** The standalone action now uses SBCustomizer's all-scene Dock patch for counts 4–7, so per-scene floating Docks are handled without changing the Home Screen grid.
- **JinSB audit:** Samae already had Cylinder, ClearDock, NoPageDots, network speed, Atria-style layout setters and the floating-Dock five-icon path. Samae's Terminus core is newer than JinSB's and was kept. MilkyWay, DuoMirror Reachability, exact two-line 2nd and partial LabelFade require JinSB's native hook runtime, which 3.8.4 did not bundle; 3.8.6 adds it as an opt-in embedded runtime. Details: [JinSB review](docs/jinsb-review.md).

## What’s new in 3.8.3

- **PosterBoard follows Terminus.** Its native `.tendies` importer, remove/reset actions, Studio PosterBoard Bridge, installed-poster manager and C/CSStore reader all use Samae's shared access path. When Terminus is active, PosterBoard reads and writes through the Terminus tokens instead of the hotd0g XPC service.
- **Accurate route reporting.** The C/CSStore bridge no longer labels every grant as hotd0g. PosterBoard imports now log the active route as `(access: Terminus sandbox)`.
- **Fallback unchanged.** If Terminus cannot run, PosterBoard still uses the shared hotd0g/Splork route.

## What’s new in 3.8.2

- **Terminus-first access.** Wallet, Call Recording Tones, the status bar and preference tools now report **Terminus sandbox** when Terminus tokens cover their files. The I/O was already using those tokens; it is no longer mislabeled as hotd0g.
- **Icon Themes works without the hotd0g XPC grant.** Apple's `Library/WebClips` storage class is not opened by an ordinary Terminus root token. When the signed app lacks WebClips access, Icon Themes now uses Samae's Terminus-native real-app-icon engine instead of waiting for a VoiceShortcuts XPC connection that can be interrupted by a mismatched signing profile.
- **A visible choice.** Each Icon Themes screen shows whether it is using Terminus real icons or WebClips. Real-icon mode replaces the app's actual icon; Hide labels and Hide original do not apply in that mode. Apps without an `Assets.car` cannot use it. Turn the switch off to keep WebClips.
- **WebClips entitlements included.** The app declares both WebClips capabilities. If your signer preserves them, WebClips works directly without the helper. If it strips them, Terminus real-icon mode is the default instead of an XPC failure.

## What’s new in 3.8.1

- **Reset and Restore no longer crash on iOS 27.3.** The in-app SystemStatus helper was returning an NSError that its own autorelease pool had already freed. The helper now returns a valid error.
- **Accurate Restart SpringBoard prompt.** Samae checks for the status-bar publisher entitlements before trying the in-process update. If the signed app has them, a successful refresh offers **Restart SpringBoard**. If it does not — or the refresh fails — Samae tells you to reboot instead of offering a restart that would not clear the live override. On Terminus devices, the SpringBoard fallback still runs first for iOS 27.0–27.2.1.
- **Signing:** to use the in-app live refresh on iOS 27.3, the signed app must carry `com.apple.systemstatus.domains` and `com.apple.systemstatus.publisher.domains` for `status-bar-overrides`, plus `com.apple.UIKit.status-bar-override-allow`. If your signer strips those private entitlements, reset/restore will safely ask for a reboot instead.

## What’s new in 3.8.0

- **Live Tweaks stability.** The cooperative PAC signer stops using a full CPU core while idle, and an interrupted SpringBoard run loop is retried within the hold limit. This is the Beta 8 fix for the heat and restarts that could appear while Live Tweaks stayed open in the background.
- **FastLockX Lite.** The screen-state gate is corrected, and Face ID authentication can dismiss the cover sheet from inside SpringBoard without waiting for another host round trip. This path stays experimental.
- **Call Recording Tones.** Silence now matches the device's own tone and is verified by decoding it back. Restore leaves a newer stock tone from an iOS update untouched instead of overwriting it with an old backup.
- **Carrier names with a line break.** Carrier Alias now builds the exact raw-name rule SpringBoard requires for carriers that report a trailing line break.
- **MobileGestalt region safety.** Region changes edit only an existing RegionInfo key and never add a missing one, avoiding a cache rebuild at boot.
- **iPhone Duo.** Hide Dock Background now handles the floating Dock on both screens.
- **More supported devices.** iPhone 12 mini and 12 Pro Max on 27.0.1 (24A446) are admitted by default, with upstream validation records for the iPhone 13 Pro Max 24A446 and iPhone 15 Pro 24B156 profiles.
- **Terminus main reviewed.** The newer Terminus main is a source-reduction/offset rewrite that would remove APIs and fallback paths Samae uses; its KASLR memory-pressure improvement is already present. No core regression is imported.

## What’s new in 3.7.3

- **Hide and unhide now stick.** Applying status bar changes writes the archive and replaces the live status-bar-overrides domain, so a previously hidden battery, Wi-Fi, signal, clock or other icon is removed instead of winning SpringBoard's next merge.
- **Restore and reset clear the live state.** Deleting the archive or restoring the original status bar now clears the live domain too, so the old override does not come back after a respring.
- **Restart SpringBoard, not a dead-end refresh.** When the live update succeeds, Samae offers **Restart SpringBoard**. If the live domain could not be refreshed, it asks for a full reboot instead of suggesting a respring that would restore the old state.
- **iOS 26 is covered.** The archive format is now used starting with iOS 26, and Hide Icons is exposed there as well.
- **cfprefsd refresh.** SpringBoard, UIKit, GlobalPreferences and SystemStatus caches are flushed after each status-bar change.
- **Signing note:** the direct publisher needs the status-bar-overrides SystemStatus entitlements declared in `Samae.entitlements`. A Terminus build without them uses SpringBoard's entitled publisher as a fallback on iOS 27.0–27.2.1.

## What’s new in 3.7.2

- **MobileGestalt writes fixed on Terminus.** Cache writes now use the shared Terminus file backend, which requests the exact SystemGroup sandbox extension, clears lock flags, and uses the APFS ownership helper only when the cache is not writable. The original owner is restored afterwards.
- **Retries after access is restored.** A failed SystemGroup path grant is no longer cached for the rest of the launch, so the next write after Test Access or returning to the foreground can acquire the extension.
- **Clearer failures.** A write error reports the specific Terminus/file reason, and a failed ownership restore is reported instead of being treated as success.
- **Older builds:** the protected-path extension was added in 3.5. Builds from 3.2.1 and earlier need to update to 3.7.2.

## What’s new in 3.7.1

- **Duplicate SpringBoard switches removed.** **Hidden SpringBoard Settings** no longer repeats nine quick toggles that **System Tweaks** already exposes. Notes Debug Mode and Reduce Motion remain there because they aren't in the central catalog.
- **Unique catalog identifiers.** The Feedback Assistant and Performance Trace visibility switches now use unique internal IDs while still writing the real `SBIconVisibility` preference key to their existing domains.
- **Regression coverage.** Tests now check for duplicate SpringBoard catalog keys and accidental overlap between the hidden quick switches and the central catalog.

## What’s new in 3.7

- **Process Viewer.** A userspace process list with CPU, memory, thread count, PID and process-kind filters, plus per-process detail with scheduling, CPU time, I/O, threads and live metrics. It reads Apple's MetricMeasurement trace and the private MXM metrics API; it never reads kernel memory. Force Quit is not included.
- **Daemon Manager.** A modern launchd manager with search, advanced groups, group and per-service toggles, a first-use warning and a staged save bar. Saving needs a live Terminus kernel session, re-reads launchd's list, backs up the original, and replaces it as XML with a cloned new inode. Only catalog-approved labels can change; Samae never stops or restarts a running daemon.
- **App Decrypt.** Pick an installed App Store app, follow a non-dismissible progress sheet, and share or delete the unsigned IPA from the library. It reads the target's FairPlay-backed pages from its running process, so it covers the main app and loaded frameworks; extensions, Watch apps and unloaded frameworks are left out or fail. Requires iOS 27.0–27.2.1 Terminus with a local Duo or A13 legacy SpringBoard session.
- **Engine and quality.** Read-only object-range VM mappings and the iOS 27 entry/refcount guard are prerequisites for App Decrypt. Process Viewer sampling runs off the main actor, captures coalesce, and hidden views no longer capture. New static coverage covers the writer, engine and gating.

## What’s new in 3.6

- **Device Tweaks.** New **CarPlay without Siri**, **Powercuff**, **Carrier Alias** and **FastLockX Lite** tools, with editors and warnings. CarPlay and Powercuff need the Duo engine; Carrier Alias and FastLockX Lite also work on the A13 legacy SpringBoard path.
- **Live Tweaks.** An opt-in mode that keeps one SpringBoard session open and refreshes **StatBar**, **NSBar** and **NiceBar Lite** while you use other apps. It includes a background-audio keep-alive, a main-run-loop pump so SpringBoard stays responsive, and stops before every respring. It can also run installed downloaded JavaScript tweaks. The Duo worker serves sequential sessions, so after stopping you can start again without reopening Samae; force-quitting live mode can freeze SpringBoard, so the UI warns and offers an explicit Stop action.
- **Tweak Sources and Install Queue.** Add HTTPS repository sources, refresh and browse packages, and queue installs, updates and removals. Applying a queue row downloads the JavaScript file; applying all only clears successful rows. Downloads run only from Live Tweaks and never while a live session is already using scripts.
- **Cylinder (experimental).** 71 Home Screen page effects (9 built-in and 62 scripted), with search and ordered combination. The effect is baked in Samae and installed once through RemoteCall; no hooks are injected. Cylinder and Lua notices are included.
- **Terminus Beta 7 engine additions.** Named Duo sessions for CarPlay and thermalmonitord, A13 named-target support for the guarded CarPlay path, newer-process lookup, and safer RemoteCall target checks.

## What’s new in 3.5

- **Terminus Beta 7 engine fixes.** The bundled Terminus integration now includes the applicable Beta 7 changes: the corrected iOS 27 `p_ucred` offset, iPhone 15 Pro/Pro Max `24A446` process anchors, iPhone 18 anchor data, pointer-aware process-list lookups, and a no-PAC fallback that keeps the canonical NO_PTRAUTH path on arm64-hosted installs. Samae keeps its iOS 26 support and existing fallback routes.
- **Protected-path file access.** The 3-App Bypass, Configuration Profiles (including Supervision) and MobileGestalt cache request a Terminus sandbox extension for their exact SystemGroup or bundle path when the broad tokens are insufficient. Immutable and append flags are cleared and restored around the affected writes, and 3-App Bypass restores each bundle’s original owner, mode and flags.
- **Double-Tap to Lock.** The gesture now attaches to the whole Home Screen, keeps page-level catchers as a fallback, and removes old catchers. It should keep working after you install apps.
- **iPhone Duo Dock.** SBCustomizer resolves the Dock through the root, folder and floating-Dock views, patches portrait and landscape layout providers, and refreshes the floating Dock in every Scene.
- **Build 3.5 (19).** arm64e, with the earlier 3.4 tools unchanged.

## What’s new in 3.4

- **Real App Icon.** Replace an app's actual Home Screen icon by rebuilding its `Assets.car`, with separate light and dark icons, automatic backups and restore. Apply several icons and refresh the Home Screen once; apps with iOS 26 layered icons are flagged, and flat internal-link icon renditions are handled.
- **Keyboard Skin.** Recolor the WeType keyboard, replace its key and toolbar icons, import `.zip` skin packs, and keep light and dark appearances apart. Originals are backed up and can be restored.
- **System Font.** The Font Overwrite tool now has a Chinese target alongside Regular, Mono, Italic and Emoji, a font patcher that adapts ordinary fonts for iOS, copy-mode font import from other apps, a local font catalog and repositories, automatic Chinese-target selection, and custom system-path replacement. **Apply to all text targets** replaces Regular, Mono and Italic with one font, plus Chinese when it has glyphs; Emoji stays unchanged.
- **Lock Screen Clock Font.** Import a font to restyle the Lock Screen clock digits while keeping the selected style; adjust size and spacing with a live preview and restore the original at any time.
- **Home Screen and clock extras.** Sort apps by icon color in **Layout & Sorting**, with folders kept intact. **Live-ticking seconds** is available as an opt-in, off-by-default toggle in Terminus Remote Tweaks because a per-second refresh can make SpringBoard lag.
- **Hidden SpringBoard Settings.** Quick switches for normally hidden preference keys, including Show Touches, Show Build Version, Metal HUD, Low Battery alerts, breadcrumbs, lock after respring, paste sounds and notifications, App Store and Notes debug gestures, and Reduce Motion.
- **SamaeTerminus internals.** The new engines, tools and files use `SamaeTerminus...` names. Legal and license notices remain.

## What’s new in 3.3

- **Terminus Beta 6 engine.** Synced to upstream main at `620b70d`: 560 exact device/build profiles, 151 on the default allowlist, 21 available through Experimental, and 11 sealed HWX templates. iPhone 16, 16 Plus and 16 Pro Max on 27.2.1 use the new write method; iPhone 15 Pro and 15 Pro Max reach the Home Screen again on 27.2 and 27.2.1; iPhone 11 on 27.2 (`24B120`) uses the `24B119` kernelcache; iPhone 16 Pro Max on 27.2 beta 2 (`24B5089g`) gets a validated RemoteCall target.
- **Experimental Terminus.** Settings → Access can opt in when a device has a provisional manifest profile that is not on the default allowlist. Run Terminus keeps its restart warning; a failed or restarted run is possible.
- **One-Shot Tweaks.** New tool with Disable App Library, Disable Icon Fly-In, Hide New App Dots, Hide Dock Background, Hide Page Dots, Zero Wake Animation, Zero Backlight Fade, Double-Tap to Lock and Drag Coefficient. All selected tweaks apply in one SpringBoard session.
- **Home Layout Extras.** Home Screen and Dock padding and per-icon scaling, including smaller icons and negative Home margins that stop before leaving the screen. iPad Dock now works on iOS 27 and SBCustomizer carries the Beta 6 iPad fixes.
- **Samae and Terminus naming throughout.** App-visible labels, errors, logs and localization use Samae and Terminus. Samae-owned Terminus files and symbols use `SamaeTerminus...` names, the Terminus tree uses TitleCase folders (`Tweaks`, `Kernel`, `Utils`, `Research`), and legacy third-party internal identifiers are gone. Upstream source and license notices remain.

## What’s new in 3.0.2

- **Automatic Terminus fallback.** On **iOS 27.0–27.2.1 (24A/24B)**, if Terminus fails to open, Samae automatically switches to **hotd0g/blobswap file access** and **Splork’s legacy MobileGestalt cache token** in the same process. No relaunch or reinstall is needed. On devices where fresh runs are automatic, a fresh launch tries Terminus again.
- **One effective route everywhere.** File grants, direct I/O, UIKit/CSStore, MobileGestalt, TwitterGlass, Settings, and Test Access now all follow the active route. If the Terminus fallback also cannot discover a carrier, Settings → Access falls back to the **On My iPhone** folder picker instead of showing Terminus-only guidance.
- **Better diagnostics.** A failed Terminus run is recorded in Session Log with the automatic switch to hotd0g/Splork. **Settings → Access → Test Access** checks the Terminus route, then probes the hotd0g carrier, XPC connection, Splork token, and representative system paths. It also has a **Share Logs** button that exports the report, saved Terminus state, and the full Session Log in one file.
- **Terminus build and A18 safety.** Device builds are **arm64e**, matching the Terminus core, because the Terminus/RemoteCall paths use arm64e pointer-authentication paths. On **A18, A18 Pro and M4** devices a fresh Terminus chain is never started automatically: a run can restart the iPhone. Use **Settings → Access → Run Terminus**, which asks for confirmation. Test Access asks for the same confirmation before starting an inactive A18/M4 chain. An explicit run always establishes the kernel backend even when cached sandbox tokens exist; cached tokens alone only keep file access working for the rest of the boot.
- **Complete Terminus integration.** Samae now carries the upstream Terminus source from Beta 6 (main at `620b70d`): full exploit entry point, persistence layer, device prober, live PID-hash process lookup, beta-build gate, RemoteCall and A13 session code, 560 exact profile rows and 11 sealed HWX templates. The analysis tools and 560 device-profile records are in `tools/terminus`, and the VPhone debug bridge assets are in `vphone-assets`. SpringBoard tools use the **Duo general session** on 42-bit targets; A13 keeps the legacy 39-bit path. The Duo session is released as soon as each one-shot tweak finishes, so SpringBoard's main thread is not left held.
- **iPhone 16 and test-branch fixes.** The KASLR search now limits iPhone 16, 16 Plus and 16e to 2560 MB held (and other 8 GB phones to 5 GB where needed), releases memory faster under pressure, and uses the corrected two-map zero carrier for iPhone 16 on 27.2.1. Live process lookup replaces recorded addresses as the primary path, iOS 27.0–27.2 beta iPhones get kernel/file tools only, iPad Air 5/M1 profiles and the iPadOS 27.0 alias are included, and Arrange Pages removes empty trailing pages.
- **Socket-carrier shutdown on background/exit.** Samae now stops the Duo SpringBoard session and releases the Terminus ANE/KRW socket carrier synchronously when terminating, about ten seconds after entering the background, and **before every respring**. This mirrors the upstream `sbflush` fix and prevents iOS from closing the modified socket after the app process is gone or while SpringBoard is restarting.
- **Clearer device identity in logs.** Every new session header now names the actual model instead of just “iPhone”, for example **iPhone 16 (iPhone17,3)**.
- **iPhone Duo safety.** MobileGestalt's **Enable iPadOS UI** switch is disabled on iPhone Duo (`iPhone19,4`) because enabling those capabilities can boot-loop that model. The option stays disabled and cannot be re-enabled from the tool, and Apply removes an existing iPadOS UI override if one is present. Other models are unchanged.
- **Faster rebuilds.** The new [build-ipa.sh](scripts/build-ipa.sh) keeps a reusable DerivedData path, defaults to incremental Swift compilation, disables the index store, and skips dSYM generation. It also ad-hoc signs the widget and app with their entitlements before packaging. GitHub Actions uses the same script and caches its DerivedData plus Xcode's shared module caches between runs; the first cold build still compiles everything.

## What’s new in 3.0

- **Automatic access on iOS 27.** On **iOS 27.0–27.2.1 (24A/24B)**, Terminus runs automatically on non-A18/M4 devices and issues sandbox tokens for `/` and `/private/var`, covering full file access and the MobileGestalt cache with no carrier folder. On A18/M4, tap **Run Terminus** to start a fresh chain. On **iOS 27.3–27.4 beta 1**, hotd0g creates its FileProvider carrier from a file in Samae’s own Documents, so there is no *On My iPhone* folder to pick. iOS 26 keeps hotd0g/blobswap and Splork.
- **A rebuilt wallpaper suite.** **Samae Studio** gets a new layout for **Morph & Depth**, **Video Wallpaper**, and **Landscape Presets**. The Cloud gallery carries **Camlo Official, CAPlayground, and Nugget** channels plus built-in landscapes. Import accepts video and custom feeds, Vault previews and shares packs, and **Installed Wallpapers** shows the device’s actual Lock Screen and Home Screen snapshots and original HEIC artwork.
- **Native search where you need it.** The iOS navigation-bar search field now appears in **Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches, and the wallpaper catalogue**, as well as the app pickers and per-app tools. It uses the system keyboard and clear control.
- **Better app data tools.** **App Caches** resolves real app names and icons from LaunchServices, scans with inline progress, groups results by app data, shared App Groups, and extensions, and lets you inspect or clean a category. App icons also fall back through App Group and extension parents before asking the App Store.
- **More editing tools.** **UIKit** shows readable option names and descriptions, with per-app and global editing, app search, and a custom bundle ID field. The **Wallet artwork editor** crops photos, adds multiline text, and exports a PNG. Passcode and Dialer themes share a new glass keypad editor.
- **A more personal Samae.** The **Appearance & Themes** screen supports custom card and banner colors, opacity, a background photo, button styles, and glass tool icons. Settings has a new layout with **What’s New**, manual update checks under **App Source & Updates**, clearer backups, and a choice of reset options.
- **13 languages.** English, العربية, 简体中文, 繁體中文, 日本語, Русский, Français, Deutsch, Español, हिन्दी, 한국어, Filipino, and Հայերեն.

**3.0.1** resolves the newest installed `versions/<N>` PosterBoard snapshot, can save and share the original HEICs, shows real app names and icons in App Caches, restores the **Camlo Official** cloud channel, fully translates the new Wallpapers, Studio, Cloud, and Settings screens, and removes the Siri entitlement requirement from the hotd0g path.

## Screenshots

<p align="center"><sub>Captured from Samae 3.0 in the light appearance.</sub></p>

<table align="center">
  <tr>
    <td align="center"><img src="docs/screenshots/01-tools.jpg" alt="Samae Tools tab with native search and grouped system tools" width="220"><br><b>Tools</b></td>
    <td align="center"><img src="docs/screenshots/02-studio.jpg" alt="Samae Studio with Morph and Depth, Video Wallpaper, and Landscape Presets" width="220"><br><b>Samae Studio</b></td>
    <td align="center"><img src="docs/screenshots/03-wallpapers.jpg" alt="Wallpapers tab with Studio, Cloud, Import, Vault, Installed Wallpapers, CarPlay, and System" width="220"><br><b>Wallpapers</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/04-import.jpg" alt="Import wallpaper packs and videos from Files or a catalogue" width="220"><br><b>Import</b></td>
    <td align="center"><img src="docs/screenshots/05-vault.jpg" alt="Vault for saved wallpaper packs" width="220"><br><b>Vault</b></td>
    <td align="center"><img src="docs/screenshots/06-settings.jpg" alt="Samae 3.0 Settings with personalization, access, language, and maintenance" width="220"><br><b>Settings</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/07-appearance.jpg" alt="Appearance and Themes with color themes, light and dark modes, cards, and banners" width="220"><br><b>Appearance &amp; Themes</b></td>
    <td align="center"><img src="docs/screenshots/08-system-tweaks.jpg" alt="System Tweaks categories in Samae 3.0" width="220"><br><b>System Tweaks</b></td>
    <td align="center"><img src="docs/screenshots/09-uikit.jpg" alt="UIKit editor with readable option names and descriptions" width="220"><br><b>UIKit</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/10-mobilegestalt.jpg" alt="MobileGestalt capability editor with native search and automatic backups" width="220"><br><b>MobileGestalt</b></td>
    <td align="center"><img src="docs/screenshots/11-wallet-card-face.jpg" alt="Wallet Card Face artwork controls" width="220"><br><b>Wallet Card Face</b></td>
    <td align="center"><img src="docs/screenshots/12-wallet-artwork.jpg" alt="Wallet artwork editor with crop, text, and export controls" width="220"><br><b>Wallet Artwork</b></td>
  </tr>
</table>

## Feature tour

### Wallpapers & Samae Studio

| Feature | What it does |
| --- | --- |
| **Samae Studio** | Create a **Morph & Depth** transition from two photos, turn a short clip into a moving **Video Wallpaper** for the Lock Screen, or start from a built-in **Landscape Preset**. The 3.0 layout puts creation tools and presets together. Save the result as a pack. |
| **Cloud gallery** | Browse **Camlo Official**, **CAPlayground**, **Nugget Custom**, and **Apple Collections**, plus built-in landscapes. Search the wallpaper catalogue and download packs to Vault. |
| **Import** | Add local `.tendies` and ZIP wallpaper packs, or videos, from Files. Queue files or save packs to Vault. The video loop setting and custom feeds live here. |
| **Vault** | Preview and share saved packs, load landscape presets, and delete selected packs together. |
| **Installed Wallpapers** | Browse the wallpapers installed on the device in a gallery. Open one to preview its Lock Screen and Home Screen snapshots, the newest installed `versions/<N>` copy of `Original.heic`, and `portrait-layer_background.HEIC`. Save images to Photos, or download and share the snapshots and HEIC originals. |
| **CarPlay** | Replace the Light and Dark CarPlay wallpapers from a photo. Crop and position the image for each slot; every slot keeps a backup that can be restored. Reconnect CarPlay to see the change. |
| **PosterBoard & System** | Check PosterBoard status and run **PosterBoard App Data Backup**, which scans the configured container and restores saved data after confirmation. |

### Apps & local data

| Feature | What it does |
| --- | --- |
| **App Badges** | Set a custom number or text badge on an app, or clear all red Home Screen badges at once. |
| **Settings & Phone** | Open hidden option lists for the Settings and Phone apps. |
| **App Launch Images** | Replace per-app launch artwork. Samae scans readable folders first, lists matching installed apps, and lets you scan again. |
| **App Sound Files** | Replace bundled sounds for individual apps. Scans list the matching apps and can be run again. |
| **App Caches** | Scan app caches with inline progress. Results are grouped into app data, shared App Groups, and extensions, with real names and icons from LaunchServices. Select a category to see its total or clean it. Samae skips its own container. |
| **System Apps** | Open hidden system apps or add them to the Home Screen. |

### System & interface

| Feature | What it does |
| --- | --- |
| **Change Resolution** | Set a custom render resolution from searchable device and pixel-dimension presets, or enter dimensions manually (width 320–4096, height 480–4096; values above native make the UI smaller). The original plist is backed up first, the write is verified, and **Restore original resolution** is available. Respringing releases the Terminus kernel session first, so the new size applies instead of rebooting the device. |
| **Status Bar** | Customize the carrier name (including dual-SIM), signal bars, clock text, battery percentage, Wi-Fi, and hidden system icons, including Hide Airplane Mode. Save and switch status bar presets, with one-tap restore. Terminus Remote Tweaks adds an opt-in live-ticking seconds mode, off by default. |
| **Liquid Glass** | Dedicated switches for Liquid Glass behavior across the system, including glass dock, buttons, and Lock Screen appearance. |
| **System Tweaks** | A large set of hidden preference toggles grouped across animations, display, Safari, clipboard, accessibility, writing direction, AirDrop, Dynamic Island, Lock Screen, power, date and time, and more. Search the full list. |
| **Device Tweaks** | CarPlay without Siri, Powercuff thermal levels, Carrier Alias names and FastLockX Lite Always On. CarPlay and Powercuff work through the Duo engine and the A13 legacy named-process path; Carrier Alias and FastLockX Lite also work through the A13 legacy SpringBoard path. |
| **Live Tweaks** | Keep StatBar, NSBar and NiceBar Lite updating while you use other apps. Holds one local Duo SpringBoard session with a main-run-loop pump and a background-audio keep-alive. One session per Samae launch. Downloaded JavaScript tweaks run through Samae Native Runtime. |
| **Cylinder** | Experimental 71-effect Home Screen page animation picker, with search and ordered combination. Effects are baked in Samae and installed once through RemoteCall; the effect is removed by Apply/Remove or a respring. |
| **Experimental** | Diagnostic profile keys and experimental toggles, including iOS 27.3 keys that can be tried on other versions. |
| **UIKit** | Edit private UIKit keys per app or globally. Options now show readable names and descriptions; the app chooser has search, a global entry, and a custom bundle ID field. |
| **MobileGestalt** | Enable or disable device capability flags across built-in, experimental, and saved custom entries. Search the list; an automatic backup is created before the first change, and changes require a full restart. |
| **Shortcut Options** | Hide the Shortcuts banner by removing `ShortcutIdentifier` from app-linked web clips, and turn Shortcuts into App Clips. |
| **Camera** | Toggle hidden native Camera features, including histogram, zoom picture-in-picture, shutter speed and white balance, and dual video. |
| **Software Updates** | Software update and beta controls with grouped options and clearer fields. |
| **OTA Update** | Block or restore iOS software updates. |
| **System Actions** | Maintenance actions for Screen Time and watchOS compatibility. |
| **Configuration Profiles** | Edit device restriction and supervision switches stored in configuration profiles and user settings. Search the switches, back up originals before the first edit, and restore them later. **UserSettings** changes apply after a reboot. |
| **Call Recording Tones** | Silence the call-recording start and stop beeps, with backup and restore. |

### Themes & personalization

| Feature | What it does |
| --- | --- |
| **Icon Themes** | Set custom icons per app or apply full themes from a grid/list browser. SnowBoard Lite `.theme`/ZIP imports and **Real App Icon** live inside this hub, so they are no longer separate Tools rows. Use online repositories, saved themes, a theme folder named by bundle ID, or rebuild an app's actual `Assets.car`. Phone and Settings are found in the system locations; Clock and Calendar can be left alone. |
| **Fonts** | One hub for every font feature: **Font Store** (F0nt-Store previews, search and verified one-tap packs), **Font Overwrite** (Regular, Chinese, Mono, Italic and Emoji from local files or repositories), **System Font Packs** (ZIPs, `.ttf`/`.ttc`/`.otf`/`.woff2`, emoji, WOFF2 fitting, keyboard re-apply and restore), **Lock Screen Clock Font**, and **Keyboard Skin**. Regular fonts also regenerate the status-bar battery and clock fonts. |
| **Home Screen layout & sorting** | Sort Home Screen pages by name, Apple-first order, first letter or icon color, with a live preview. Folders and the Dock are kept intact. |
| **Home Screen Presets** | Save the whole Home Screen layout together with the applied theme, then restore that look later. |
| **Passcode Theme** | Replace the Lock Screen passcode key artwork from a ZIP/`.passthm` set or an online theme repository. The new glass keypad editor lets you tap a key, choose its image, and preview it before applying. Original artwork is backed up. |
| **Dialer Theme** | Replace the Phone dialpad key artwork using the shared glass keypad editor and matching artwork controls. |
| **Wallet Card Face** | Replace artwork for supported Wallet passes and card faces, with backup history so the original can be restored. |
| **Wallet artwork editor** | Crop a photo, add multiline text, adjust its size, color, and position, then export the artwork as a PNG. |
| **Appearance & Themes** | Choose from built-in color themes and automatic, light, or dark appearance. Override card and banner colors and opacity, set a background photo, style buttons, and switch tool icons between glass and solid styles. |

### Search, settings & maintenance

| Feature | What it does |
| --- | --- |
| **Search** | Use the native search field in the navigation bar in Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches, and the custom wallpaper catalogue. Existing app pickers and per-app tools use the same field. |
| **Backups** | Snapshot and restore settings, with a confirmation before deleting saved originals. System-font originals and applied-font records are included. Backups live in `/private/var/mobile/Media/Samae/Backups` and survive deleting Samae. **Transfer settings** imports or exports settings and presets. |
| **Language** | Switch between 13 languages in **Settings → Language**. Quit and reopen Samae to apply the new language. |
| **What’s New** | Read the current release highlights, the full release notes, and earlier releases from **Settings → What’s New**. |
| **Sources** | Open **Settings → Sources** for all app, JinSB native tweak, theme/font `.deb`, font-store and wallpaper repositories. Built-in rows label **Samae**, **JinSB**, **Cyanide Terminus**, **siieo.github.io** and **F0nt-Store**; one Add Source flow adds a native tweak source, a `.deb` repository, a font-store index or a wallpaper feed. |
| **Access & diagnostics** | **Settings → Access** shows the connected method, **Test Access**, and **Sandbox Token**. **Diagnostics** and **Credits & Licenses** live in the same area. |
| **Samae Native Runtime** | Experimental, opt-in native SpringBoard hooks (MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, RealActionButton, ClipLog and Themes) on Samae's single Terminus engine, plus an **Apps** tab that injects source tweaks into Facebook, YouTube, X and TikTok. Starting it releases Samae's Terminus session and keeps Samae's Terminus routes off for the rest of the process. Requires arm64e and iOS 27.0–27.2.1. A bad hook can freeze or restart SpringBoard or an app. |
| **CameraClick** | JavaScript tweak of the built-in source: one, two and three clicks of Camera Control each run the Action button's action, the flashlight, the camera or Silent Mode, also on the Lock Screen. Needs the native runtime and an iPhone with Camera Control. |
| **Session Log** | View diagnostic logs, and run the system-log scan and cleanup controls. |
| **Reset App Data** | Schedule a local reset when Samae next opens. Choose to keep backups or remove everything; changes already applied to iOS remain in effect. |
| **Accessibility** | Adds Reduce Transparency and Dynamic Type support across the interface, including adaptive layouts and pickers. |

### Process, daemon & app tools

| Feature | What it does |
| --- | --- |
| **Process Viewer** | A userspace process list with search, CPU/memory/thread sorting, a second-snapshot CPU baseline, process-kind filters and per-process live metrics. No kernel memory access; no Force Quit. |
| **Daemon Manager** | Terminus-only editor for launchd's `disabled.plist`, with a vetted catalog, per-service controls, a first-use warning and an atomic XML writer that preserves owner/mode/protection class. A restart is required. |
| **App Decrypt** | Terminus-only builder of an unsigned decrypted IPA for an installed App Store app. It decrypts the main app and loaded frameworks through the running app's FairPlay pages; extensions/Watch apps and unloaded frameworks are omitted or fail. Re-sign before installing. |

## Install

1. Download the IPA from [Releases](https://github.com/Mikasa-san/Samae/releases), or build it with the [Build IPA workflow](#releases), and sideload it with SideStore, AltStore, LiveContainer, or your own signing service. No pairing file is needed.
2. Launch Samae. It chooses the access route for your iOS version automatically. On iOS 27.0–27.2.1, Terminus starts without a folder and automatically switches to hotd0g/Splork if it fails; on A18/M4 chips, tap **Run Terminus** for a fresh chain. On iOS 27.3–27.4 beta 1, hotd0g creates the carrier automatically. If a folder is requested, pick any folder under **On My iPhone**; its contents are never read.
3. Open **Settings → Access → Test Access** to confirm which route is active and which system locations Samae can read. Read **Settings → What’s New** for the current release highlights.

> When self-signing, make sure the app’s bundle ID matches your provisioning profile, or use a wildcard profile. A signed `application-identifier` for a different app can make the helper refuse the connection with error 4097.

> **Jailbroken devices:** the IPA above is the normal Terminus/hotd0g edition. To use direct jailbreak access, install the matching **Samae JB** package from [Jailbreak edition](#jailbreak-edition) instead. Do not sideload the `.deb` or `.tipa` as a normal IPA.

## Jailbreak edition

**Samae JB** is a separate app for jailbroken devices that already provide a rootless or RootHide bootstrap, or for TrollStore. It does not use Terminus, the hotd0g helper, a carrier folder or Splork. Its signed jailbreak/TrollStore entitlements provide direct filesystem access; it keeps a normal app data container and its own App Group.

| Release asset | Install on | Installed location |
| --- | --- | --- |
| `SamaeJB_3.9.13_rootless_iphoneos-arm64.deb` | A standard rootless jailbreak (for example Dopamine), through Sileo, Zebra or Filza | `/var/jb/Applications/SamaeJB.app` |
| `SamaeJB_3.9.13_roothide_iphoneos-arm64e.deb` | A RootHide bootstrap, through its Sileo/package manager. Do not use this on a plain rootless bootstrap | `Applications/SamaeJB.app` inside RootHide's randomized jbroot |
| `SamaeJB_3.9.13_TrollStore.tipa` | Open in a TrollStore build that supports your iOS version | TrollStore's normal application container, not `/var/jb` |

The jailbreak and TrollStore builds use the same arm64e app code:

- **Separate identity.** Samae JB uses `com.hitori.samae.jb` with display name **Samae JB**. Its widget is `com.hitori.samae.jb.Widgets`, its App Group is `group.com.hitori.samae.jb`, and its Control Center widget kinds are namespaced by the widget bundle ID. It can be installed alongside normal Samae. App settings, containers and App Groups are separate; the persistent backup tree under `/private/var/mobile/Media/Samae/Backups` is shared.
- **Direct access with a root fallback.** The app is signed with `platform-application`, `no-sandbox`, `storage.AppBundles`, `storage.AppDataContainers` and the jailbreak/TrollStore web-clip entitlements. It never tries Terminus, Splork or the hotd0g helper, even on an iOS build where the normal IPA would be able to do so. **Test Access** runs direct-only location checks and does not ask for a carrier.
- **Terminus/native UI.** Run/Stop/Experimental Terminus, the carrier picker, Sandbox Token, Real App Icon and the native runtime are not shown. Font store, font replacement, clock/keyboard and SnowBoard screens that need Terminus remain available for browsing/importing, but show **Unavailable in Samae JB** and disable apply/restore. Icon Themes uses WebClips directly and does not modify `Assets.car`.
- **One-shot root helper.** Configuration Profiles and other root-owned data-volume files can be written by `SamaeJB.app/Helpers/SamaeRootHelper`, which runs as uid 0 for a single write/create/remove and exits. It refuses symlinks, bounds input and verifies that its parent executable is `SamaeJB` in the same bundle. The app has `com.apple.private.persona-mgmt` for TrollStore persona spawning; the Debian `postinst` also installs the helper setuid-root for rootless/RootHide bootstraps that reject persona adoption. It is not a daemon and provides no shell. The app itself still runs as mobile, so unrelated system-owned files and sealed system-volume paths keep their normal restrictions.
- **TrollStore archive.** The `.tipa` is the same archive format as an IPA (`Payload/SamaeJB.app`) but carries the `ldid`-embedded entitlements TrollStore preserves. Use it only with TrollStore; use the normal Samae IPA for sideloading services.

The RootHide package ships the app unprefixed and includes the relative `.jbroot` links for the app, widget and helper directory, because RootHide moves the bootstrap to a randomized path. The rootless package places everything under `/var/jb`. Both Debian packages list `uikittools`, call `uicache` in `postinst` to register the app, and set the helper's setuid fallback.

To build all three from this checkout, install XcodeGen, `ldid` and `dpkg-deb`, then run:

```sh
./scripts/build-jailbreak.sh all
```

The default outputs are in `build/`. The script builds the **SamaeJB** scheme once, compiles the arm64e helper, verifies bundle IDs/display name/version and `PingFangUI-names.json`, signs the helper, widget and app with `ldid`, verifies the signed entitlements, and packages the three formats. GitHub Actions runs the same builder and attaches all three assets to releases.

## Access modes

The normal Samae IPA picks its access route from the iOS version at launch. All of those routes are no-jailbreak, need no pairing file, and leave Unix permissions in place. The separate Samae JB edition skips every route below and uses direct filesystem access.

| iOS version | Access route | Carrier / folder | Notes |
| --- | --- | --- | --- |
| **Jailbreak edition** (rootless, RootHide, TrollStore) | **Direct filesystem access, with a one-shot root fallback for protected files** | None | Samae JB uses its signed no-sandbox entitlements. Terminus, hotd0g and Splork never start. A bundled helper runs as uid 0 only for a single denied data-volume write/create/remove and then exits. |
| **27.0–27.2.1** (24A/24B) | **Terminus, with automatic hotd0g/Splork fallback** | None while Terminus works; automatic carrier on fallback | Terminus runs automatically on non-A18/M4 devices (A18/M4 require a manual **Run Terminus**) and issues sandbox tokens for `/` and `/private/var`, giving full file access and covering the MobileGestalt cache. If Terminus fails to open, the same process switches to hotd0g/blobswap file access and Splork’s legacy MobileGestalt cache token. |
| **27.3–27.4 beta 1** | **hotd0g + automatic carrier** | Automatic, no folder picker | A visible file in Samae’s own Documents supplies the FileProvider identifier. Splork and its App Group race are used only for the MobileGestalt cache. |
| **iOS 26** | **hotd0g/blobswap + Splork** | Automatic when available; folder fallback | Same automatic carrier discovery, with the legacy Splork MobileGestalt cache route. Pick a folder under **On My iPhone** only if automatic setup fails. |

- **Bundled Terminus:** Synced to Cyanide-terminus beta-12 (`0fa214e`), keeping the validated **897 exact machine/build profiles**, with 162 on the default allowlist, 323 more available through **Experimental Terminus**, 383 beta pairs for file tools and 29 without an ANE carrier plan. This update carries Beta 12's engine correctness fixes (H18 guard, global 24A5390f zero carrier, A14 legacy clone fallback, bounded Duo sessions and listener recovery, batch resolver reads and sparse kstackptr proof) plus the tweak fixes and options for Locked App Previews, page dots, CarPlay keep-running, Circle Icons, iPad Dock distance, badge scaling, dock colour, Spotlight Dismiss and icon-layout files. Beta 12's dynamic offset/file-tools admission, Force Dynamic Offsets, kernel identity catalog, iPad15,3/new device profiles and new CC Toggles/Force 120 Hz/Clear Backgrounds/Landscape Lock/PlsDontCrack suite are not ported. Samae keeps its hardware-validated iPhone 11 A13 plan instead of upstream's unverified H13 candidate, its single engine, Arrange Pages and Live Tweaks. App Decrypt, Process Viewer, Daemon Manager, CarPlay without Siri, Powercuff, FastLockX Lite, Carrier Alias, live-tweaks mode, the source/queue UI and Cylinder remain. The native runtime is JinSB 2.6.0 with its Fonts and KeyboardStyle tweaks, updated Atria/MilkyWay/ClipLog/2nd assemblies, LastCall crash attribution and source search/Update All; JinSB's KeepRunning/Resident persistence engine is not copied. Every Terminus and native-runtime UI surface is shown only on iOS 27.0–27.2.1, matching the C kernel gate. See [Terminus device support](docs/terminus-device-support.md). The device-profile database is in `tools/terminus/device_profiles` and the generated [support matrix](SUPPORT-MATRIX.md).
- **Automatic fallback:** A failed Terminus run—whether the target is unsupported, the kernelcache is unavailable, initialization fails, or the unfinished-attempt limit is reached—latches hotd0g/blobswap and Splork as the process route. iOS 27.3 and builds without a Terminus target never start the ANE chain. File and MobileGestalt code check that effective route instead of retrying Terminus on every operation. On other supported devices the launch path retries Terminus once automatically before using the fallback. **Test Access** is also an explicit retry path: it clears the unfinished-run guard and, after confirmation on A18/M4, tries Terminus again.
- **Automatic full access at launch:** Samae starts the route for the current iOS version immediately, then performs the old Test Access setup in the background: open the hotd0g carrier and XPC connection, grant Library, FrontBoard, Caches, SplashBoard, CallServices, app data/bundle containers and shared app groups, and warm the Terminus kernel backend when Terminus is active. System Caches, App Launch Images, App Sounds and Call Recording Tones wait for that setup instead of requiring a manual Test Access press.
- **Terminus notes:** The first run for a new machine/build may need network access to download the exact kernelcache. Sandbox tokens are cached privately per boot. If two Terminus starts in the same app build do not finish, automatic starts pause until the next app update or an explicit **Test Access** retry; the old manual `Documents/.terminus_attempts` lockout is retired. Terminus provides sandbox file access, **not** uid 0/root, so root-owned paths can still be denied by Unix permissions.
- **Terminus RemoteCall tools:** While Terminus is active, the Tools tab exposes one **SpringBoard Tweaks** hub under Home Screen and one **App Tweaks** group (3 App Bypass, App Decrypt). The hub sorts 5 App Dock, Hide Labels and One-Shot Tweaks under Home Screen; Terminus Remote Tweaks, Terminus Extras and Live Tweaks under Clock/Grid/Overlays; Cylinder under Effects; and Device Tweaks plus Daemon Manager under Device/Services. Every SpringBoard action uses one general session on Duo or the one-session Legacy route on A13 and closes it immediately after the action.
  Font Store, Font Overwrite, System Font Packs, Lock Screen Clock Font and Keyboard Skin are under the single **Fonts** hub. SnowBoard Lite and Real App Icon are inside **Themes → Icon Themes**. Samae still releases the Terminus kernel/socket carrier before its own respring (leaving it installed can panic in `sbflush`), but it now caches the boot-scoped access tokens in a protected file and automatically restores access plus warms the kernel backend when the app returns. A respring cannot preserve a live kernel session through process termination; cached access is reused when iOS allows it. These sections disappear if Terminus falls back to hotd0g/Splork.
- **Storage-class folders:** `Library/WebClips` (custom icons) is guarded by a sandbox storage class that Terminus root tokens do not open. Samae now declares the WebClips entitlements; when the signed app keeps them, the files are written directly. When they were stripped, Icon Themes uses its Terminus real-app-icon engine instead of the hotd0g helper. You can turn that off to keep WebClips and its helper/carrier requirement. See `docs/webclips-storage-class.md`.
- **MobileGestalt and the App Group:** On the Splork path, MobileGestalt tools need `com.apple.security.application-groups` with `group.com.hitori.samae` in the signed entitlements and the provisioning profile must grant that group. The App Group-free MobileGestalt write routes tested on iOS 27.3 (legacy class-13 and class-2 container queries, direct LocalStorage `fid`, and the MobileHouseArrest code-signing identity) are patched or denied. If no safe App Group is available, MobileGestalt access stays blocked rather than risking app data. See [the iOS 27.3 App Group test notes](docs/27.3-app-group-test-notes.md).
- **Faster Splork launches:** On iOS 27.3–27.4 beta 1 the App Group race for the MobileGestalt cache no longer blocks app launch. It warms in the background after the UI appears and is still acquired on demand when a MobileGestalt tool opens.
- **Siri is no longer required:** iOS 27.3 tests confirmed that the hotd0g connection and the App Group parent grant do not need `com.apple.developer.siri` or the VoiceShortcuts mach-lookup exception. `Samae.entitlements` declares neither. The App Group still is required for the MobileGestalt tools.
- **Scope:** The Splork token covers the MobileGestalt cache; it does not grant arbitrary raw paths such as `/private/var/mobile/Library`. Those paths still need a signature whose `application-identifier` matches the bundle ID (or a wildcard profile), or the Terminus route. On iOS 27.3+, `Test Access` checks `/Applications` in addition to the protected data paths.
- **Signing parity:** `Samae.entitlements` includes the upstream Terminus device capability set (`get-task-allow`, `task_for_pid-allow`, `no-container`, `no-sandbox`, `jb.pmap_cs_custom_trust`) alongside Samae's App Group and Terminus/IOKit entitlements. It also declares the status-bar-overrides SystemStatus publisher entitlements for the direct live-domain update; if the signer drops them, Terminus uses SpringBoard's publisher and other routes fall back to a reboot prompt. Private entitlements only take effect when the provisioning profile or signing method permits them; application and team identifiers and keychain groups remain supplied by signing.
- **LiveContainer:** On iOS 27.0–27.2.1, access comes from Terminus, not Splork. On iOS 27.3+, Splork needs an additional empty, non-active App Group; the active, non-empty, or certificate-holding LiveContainer container is refused. With only one App Group under LiveContainer, MobileGestalt access is blocked on iOS 27.3+ by design. Add a second empty App Group to the entitlements and profile, import a MobileGestalt scope token through **Settings → Sandbox Token**, or install Samae standalone. On iOS 26, LiveContainer’s active App Group is used only for the Caches-only swap.

## Releases

GitHub Actions builds Samae with **Xcode 27.1** on the `xcode-27` runner. It uses [build-ipa.sh](scripts/build-ipa.sh) with incremental Release compilation, caches DerivedData and the shared Xcode module caches between runs, and ad-hoc signs the widget and app with their entitlements. It also runs [build-jailbreak.sh](scripts/build-jailbreak.sh) to build the separate SamaeJB target and produce the rootless `.deb`, RootHide `.deb` and TrollStore `.tipa`. Device builds target **arm64e**, the same architecture the Terminus core uses. No Apple Developer certificate is needed for the ad-hoc IPA; a sideloading tool still signs it with your own certificate and profile. The jailbreak packages use `ldid` and are built for their package manager; nothing is installed on a device by the workflow.

1. Open **Actions → Build IPA → Run workflow**.
2. Pick the branch, tag, or commit to build.
3. Enter a **Version** such as `3.3.0` (blank uses `project.yml`).
4. Check **Create or update GitHub Release** to create the `<version>` tag and release for the checked-out commit, generate release notes, and upload `Samae_<version>.ipa`, both Samae JB `.deb` packages and the TrollStore `.tipa`. Leave it unchecked to build only the workflow artifacts.

Pushing a version tag such as `3.3.0` or `v3.3.0` does the same automatically and takes the app version from the tag. Manual release runs use the version number as the tag, matching existing releases such as `2.7.1`; `v`-prefixed tags are supported too.

Builds are available from the repository’s [Actions tab](https://github.com/Mikasa-san/Samae/actions/workflows/build.yml), and published IPAs, jailbreak `.deb` packages and TrollStore `.tipa` archives from [Releases](https://github.com/Mikasa-san/Samae/releases).

### Local build

Run the same builder from the repository root:

```sh
./scripts/build-ipa.sh
```

This produces **`Samae.ipa`** and reuses **`build/`** as DerivedData, so the first build is cold and later builds only redo what changed. The script ad-hoc signs the embedded widget and the app with their respective entitlements and verifies the result before zipping.

Build the jailbreak edition separately:

```sh
./scripts/build-jailbreak.sh all
```

This produces `build/SamaeJB_<version>_rootless_iphoneos-arm64.deb`, `build/SamaeJB_<version>_roothide_iphoneos-arm64e.deb` and `build/SamaeJB_<version>_TrollStore.tipa`. The script requires `ldid` and `dpkg-deb`; `xcodegen` is run when available. Use `rootless`, `roothide` or `trollstore` instead of `all` to build one format.

ZIPFoundation stays a remote Swift package pinned to **0.9.21**. The generated project's [WorkspaceSettings.xcsettings](Samae.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings) sets `iOSPackagesShouldBuildARM64e`, which is required so SwiftPM package targets build arm64e alongside the app. Without it, a direct `xcodebuild` builds ZIPFoundation only for arm64 and fails with an incompatible Swift module. `xcodegen generate` preserves this workspace setting; `build-ipa.sh` also passes `ARCHS=arm64e` explicitly.

Useful overrides:

| Variable | Default | Purpose |
| --- | --- | --- |
| `MARKETING_VERSION` | `project.yml` | Set the app version. |
| `DERIVED_DATA_PATH` | `build` | Choose the reusable build cache/output path. |
| `IPA_PATH` | `Samae.ipa` | Choose the output IPA. |
| `SWIFT_COMPILATION_MODE` | `incremental` | Use `wholemodule` for maximum optimization, at the cost of slower rebuilds. |
| `DEBUG_INFORMATION_FORMAT` | `dwarf` | Use `dwarf-with-dsym` if you need crash symbols. |
| `JAILBREAK_OUTPUT_DIR` | `build` | Choose the output directory for the Samae JB packages. |
| `JAILBREAK_DERIVED_DATA_PATH` | `build/JailbreakDerivedData` | Choose the DerivedData path for the Samae JB build. |

For example, to produce a whole-module build with dSYMs at a custom path:

```sh
SWIFT_COMPILATION_MODE=wholemodule DEBUG_INFORMATION_FORMAT=dwarf-with-dsym \
DERIVED_DATA_PATH=/tmp/SamaeDD IPA_PATH=/tmp/Samae.ipa ./scripts/build-ipa.sh
```

## Troubleshooting

| Problem | Try this |
| --- | --- |
| A System Tweak didn’t take effect | Apply it, open **Settings → Accessibility → Motion**, turn **Reduce Motion** on and then off, and **reboot** the device. |
| The folder picker rejects a folder, or “Set Up Access” keeps appearing | On iOS 27.3+ Samae normally creates its carrier from Documents automatically, so no folder is needed. On iOS 26 or if setup falls back to the picker, choose a folder under **On My iPhone** in Files — not iCloud Drive or a third-party provider. On iOS 27.0–27.2.1, Terminus normally replaces the folder route; if Terminus fails, the automatic hotd0g fallback uses the same carrier setup. |
| Samae JB Configuration Profiles says “Read/write failed” | Use 3.9.13 or later. It falls back to the bundled one-shot root helper for root-owned data-volume files. Check **Settings → Access → Test Access** for the **Root helper** line. If it is unavailable, reinstall the matching Samae JB `.deb` or `.tipa`; the Debian packages install the helper setuid-root. |
| Samae JB says “Direct Access Unavailable” | The package's `platform-application`/`no-sandbox` signature was not preserved. Reinstall the matching Samae JB `.deb` or `.tipa`; do not sideload it as a normal IPA. This build never falls back to Terminus, hotd0g, a carrier or Splork, so it reports the missing direct entitlement instead of trying them. |
| The RootHide package does not appear after installing the rootless package | Install the RootHide build (`iphoneos-arm64e`, unprefixed `Applications/SamaeJB.app`) only in a RootHide bootstrap. The standard rootless package uses `/var/jb` and is for non-RootHide rootless jailbreaks. Use the matching package manager and make sure `uikittools` is installed. |
| Samae JB's update check does not offer the normal IPA | This is intentional. Update Samae JB through the jailbreak package manager or TrollStore; the normal IPA has a different bundle ID and signing model. |
| Helper service refuses the connection (4097) / “Could not obtain access” | Check **Settings → Access**. The signed `application-identifier` may not match the bundle ID. Re-sign with a provisioning profile whose App ID matches `com.hitori.samae`, or a wildcard profile. `com.apple.developer.siri` and the VoiceShortcuts mach-lookup exception are no longer required. |
| MobileGestalt access fails on iOS 27.3+ | The Splork race needs a signed, usable App Group and a matching application-identifier. Check **Settings → Access**. Under LiveContainer, add an empty extra App Group, import a MobileGestalt scope token, or install standalone. |
| Terminus access fails on iOS 27.0–27.2.1 | Samae automatically switches to hotd0g/Splork when Terminus cannot open. On A18/M4, open **Settings → Access → Run Terminus** for a fresh, confirmed run. **Test Access** checks both routes, clears the unfinished-run guard, and prompts before starting an inactive A18/M4 chain. The first run for a new machine/build may need network access for the signed profile. If the fallback asks for a carrier, pick any folder under **On My iPhone**. Terminus grants file access, not root; Unix permissions still apply to root-owned paths. |
| SpringBoard tweaks fail on an iOS 27 beta | The upstream integration admits iOS 27.0–27.2 beta iPhones for kernel access and file tools only. File access, Font Overwrite, 3 App Bypass and other file-changing tools work; SpringBoard tweaks deliberately report that they are unavailable on beta builds. Exception: iPhone 16 Pro Max (`iPhone17,2`) on 27.2 beta 2 (`24B5089g`) has a runtime-validated RemoteCall target. This does not affect iOS 27.0.1 / `24A446`, where SpringBoard tools use the Duo session. |
| A Terminus run restarts the iPhone on A18/M4 | This is the known risk of a fresh chain on those chips. Samae never starts one automatically. Open **Settings → Access → Run Terminus** to try again; the confirmation warns first. A finished run's sandbox tokens are reused for the rest of the boot. |
| A custom icon shows up next to the original | Keep **Auto-hide original** on, then **Refresh SpringBoard** or reboot. Only installed apps are themed. |
| I want my original icons back | Open **Themes → Icon Themes → Restore All & Original Layout**, or use **Restore icon layout from backup**. |
| The app is stuck in the wrong language | Go to **Settings → Language**, choose a language, quit Samae, and reopen it. |
| A change didn’t stick after Apply | Reboot the device. Some keys are only read on a fresh boot. |
| A Configuration Profiles switch didn’t change anything | **UserSettings** changes only apply after a full reboot. Use **Restore original** in that editor to undo a change. |
| A wallpaper preview won’t animate, or the page feels heavy | Turn off **Animate previews** from the **⋯** menu. |
| Installed Wallpapers is empty or misses an original | Apply or install a wallpaper, then reopen **Wallpapers → Installed Wallpapers** to rescan. Samae selects the newest `versions/<N>` snapshot rather than assuming `versions/0`. |
| Anything else | [Open an issue on GitHub](https://github.com/Mikasa-san/Samae/issues). |

## Support

- **Donate:** [paypal.me/hitoris](https://www.paypal.me/hitoris) — optional and always appreciated.
- **Report a bug or request a feature:** [GitHub Issues](https://github.com/Mikasa-san/Samae/issues)
- **Chat and updates:** [Discord](https://discord.gg/RXvDMtuXsD)
- **Source changes:** [CHANGELOG.md](CHANGELOG.md)

## Credits

- [huami1314 — Facet (base project)](https://github.com/huami1314/Facet) — base app architecture; the Real App Icon, Keyboard Skin, System Font, Lock Screen Clock Font, icon-color sorting, hidden SpringBoard settings and live clock-seconds work
- [lostfnm / Simon Münch — hotd0g](https://github.com/lostfnm/hotd0g)
- Splork — hotd0g fork; unified MobileGestalt cache token/App Group race
- [huami1314 — GestaltX](https://github.com/huami1314/GestaltX) — unified MobileGestalt token route and capability key mappings
- [forcequitOS/worse_query](https://github.com/forcequitOS/worse_query) — App Group container query / legacy symlink technique
- [kolbicz — WQ Files](https://github.com/kolbicz/WQFiles) — LaunchServices container/name lookup and cache-cleaner reference
- Terminus — 0xjohnny, ecc521, forcequitOS, and the Terminus team; ANE kernel read/write, KASLR/patchfinder, sandbox tokens, and the SpringBoard RemoteCall demo
- FilzaJailed27 — Terminus bridge and sandbox-escape reference
- libgrabkernel2 — Alfie CG (MIT); partial — Dhinak G (MIT), bundled with Terminus
- [rooootdev — blobswap](https://github.com/rooootdev/blobswap)
- [rooootdev — NeoSpring](https://github.com/rooootdev/neospring)
- [rooootdev — Lara](https://github.com/rooootdev/lara) — the App Decrypt idea, 5 App Dock, 3 App Bypass, Font Overwrite, and Hide Labels reference
- [Ping-2o — lara-f2](https://github.com/Ping-2o/lara-f2) — the SpringBoard clock-format, grid, rotation, debug-overlay and HUD tweak behaviour retained in Samae
- [Terminus — Revealer-team](https://github.com/Revealer-team/Terminus) — the ANE kernel read/write core, KASLR resolver, sockets, RemoteCall and sealed templates
- [YangJiiii — F0nt](https://github.com/YangJiiii/F0nt) — the GPL-3.0 font-store client, ZIP pack format, WOFF2 fitting, TrueType variation synthesis, battery/clock builders and keyboard re-apply pattern adapted into Samae
- [YangJiiii — F0nt-Store](https://github.com/YangJiiii/F0nt-Store) — the built-in default font source; its index and packs are downloaded on demand and are not bundled
- [ginsudev — WDBFontOverwrite](https://github.com/ginsudev/WDBFontOverwrite) — the original system-font overwrite project behind F0nt's ideas
- [elixss — CameraClick](https://github.com/elixss/CameraClick) — one, two and three Camera Control clicks, included in Samae's built-in source with its GPL-3.0 credit preserved
- [skyxy13 — PingFangUI_TTCMaker](https://github.com/skyxy13/PingFangUI_TTCMaker) — the 232-face PingFangUI name-table fixture used by the Chinese Font Overwrite converter
- [34306 — jinsb](https://github.com/34306/jinsb) — the GPL-3.0 Terminus store-visibility calibration and iOS 27 beta-build signature fixes, plus the native hook runtime, JavaScript source manager, `source_template` format and MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, RealActionButton, ClipLog and Themes tweaks (included with the author's permission; Atria is GPL-3.0)
- [kolbicz — Cyanide](https://github.com/kolbicz/Cyanide-terminus) — Terminus integration, exact-build target table, RemoteCall orchestration, sandbox-token path, SBCustomizer, StatBar, NSBar, NiceBar Lite, Locked App Previews, iPad Dock, Hide Home Bar, Process Viewer telemetry, Daemon Manager catalog and App Decrypt
- [kolbicz — DarkSword-Tweaks](https://github.com/kolbicz/DarkSword-Tweaks) — one-shot App Library, icon fly-in, new-app dots, Dock/page dots, wake/backlight, Double-Tap to Lock, Drag Coefficient and Home Layout Extras
- [d1y — cyanide-ios](https://github.com/d1y/cyanide-ios) — SBCustomizer, StatBar, NSBar, NiceBar Lite, SnowBoard Lite sources and the SpringBoard icon themer/alias map adapted by Cyanide
- [LinkPass888 — AirBeep](https://github.com/LinkPass888/AirBeep)
- [ichitaso — Regitela](https://github.com/ichitaso/Regitela) — matched call-recording silence and the RegionInfo-key safety fix
- [leminlimez — Nugget](https://github.com/leminlimez/Nugget)
- [vishalvinjapuri — ios-cylinder](https://github.com/vishalvinjapuri/ios-cylinder) — Cylinder integration, effect recorder and Home Screen animation binder
- [Reed Weichler / Ryan Nair — Cylinder and Cylinder-Reborn](https://github.com/ryannair05/Cylinder-Reborn) and the named effect authors — the 62 MIT-licensed scripted effects and the 9 built-in effects
- [Lua 5.5.1](https://www.lua.org/) — the vendored MIT-licensed runtime used to bake Cylinder effects
- `rpetrich` — original Powercuff idea and thermal-simulation behaviour
- [abooodix0 — SysMetricMeasurement](https://github.com/abooodix0/SysMetricMeasurement) — research behind the Process Viewer’s MetricMeasurement trace and MXM metrics

## License

Released under the **GNU GPL v3**. See [LICENSE](LICENSE).

The Terminus kernel core in `Sources/Access/Terminus/Engine` is GPL-3.0
with its own notices. The adapted Cyanide and lara-f2 tweak sources under
`Sources/Access/Terminus` are **AGPL-3.0-only**; any distribution that includes
them must also comply with the AGPL-3.0. See the upstream repositories for the
full license texts. The Real App Icon, keyboard-skin, font-patcher, Lock Screen
clock-font, icon-color-sort, hidden-SpringBoard and live-clock-seconds code is
**GPL-3.0-only** and is adapted from the referenced upstream projects.
