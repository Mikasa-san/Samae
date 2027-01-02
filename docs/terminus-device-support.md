# Terminus device support

Samae runs the Terminus integration with the applicable fixes and tweaks from
upstream **Beta 12**, main at `0fa214e`, on top of its **Beta 11** baseline
`6b49e3a` (the Beta 9 base is `15ee928`; the
Beta 8 base is `e0576d6`; the Beta 7 base is `43efef8`; the Beta 6 base is
`620b70d`, which includes `test/beta-6-test2` at `599427b` and
`test/beta-6-test1` at `8fc7264`). Samae keeps its iOS 26 support; App Decrypt is included as a
Terminus-only Samae tool with the process-backed FairPlay pager path, while
upstream's remaining app surfaces and the iOS 27-only release floor are not
imported. Everything is under
`Sources/Access/Terminus`: `Engine/` contains the upstream ANE core,
`Engine/Resources/` holds the sealed model files, `TaskRop/` contains
RemoteCall, `Kernel/` contains the full exploit entry point, adapter,
persistence, device prober, target table and sandbox helpers, and `Tweaks/`
contains the SpringBoard actions Samae exposes.

Samae has also ported selected engine and tweak fixes from Cyanide-terminus
beta-12 (upstream `0fa214e`): the H18/iPhone 14 Pro guard snapshot fix, the
global `24A5390f` beta-4 one-map zero carrier, the A14
legacy H13 clone fallback, Duo session ready/stop bounds and stalled-session
handling, Duo worker listener recreation and stale-socket abort, worker
lifecycle logging, batched live-resolver reads and the sparse-thread kstackptr
proof. The corresponding tweak fixes are Locked App Previews, page dots after
Disable Today View, CarPlay keep-running, iPad Dock distance, Circle Icons
per-place options, Home Layout Extras badge scaling, Hide Dock Background
color, Spotlight Dismiss and Icon Layout file export/import.

**This is not the beta-12 device database.** Samae has not imported beta-12
dynamic file-tools/offset admission, Force Dynamic Offsets, dynamic promotion,
the kernel identity catalog, `iPad15,3`, or any new profile/matrix counts. The
profile count remains 897; the admission buckets stay 162 Supported, 323
Experimental, 383 beta file-tools and 29 blocked. Samae's helper-client path,
OS gate, hardware-validated A13 redirect plan, manual A18/M4 start rule and
early rejection of `24A5355q`/`24A5370h` are unchanged.

The newer Terminus upstream main (`7a53f14`) was reviewed after the vendored
`ab98ffe` core. Its post-baseline commits are a source-reduction, static-offset
and worker rewrite that drops APIs and ANE/legacy fallback paths Samae still
uses; the applicable KASLR memory-pressure improvement was already present.
Samae therefore keeps the current core rather than importing that rewrite.

## Target selection

- The exact machine/build allowlist in `Kernel/terminus_backend.m` is the
  default gate. A device is admitted only when both its kernel offsets and its
  RemoteCall/ANE geometry were ported for that exact build.
- The first run downloads and caches the exact kernelcache with libgrabkernel2.
  Terminus derives its carrier plan and KASLR slide from that kernelcache and
  the live kernel/ANE geometry, while remote tweaks still use fixed
  machine/build RemoteCall rows.
- The generated manifest is `Engine/Sources/KRW/kernel_manifest.h` and
  `Engine/Sources/KRW/target_profile.m` has one identity row per profile.
  There are **897 profile records** in `tools/terminus/device_profiles/` and
  **11 sealed HWX templates** in `Engine/Resources/`. The generated
  [support matrix](../SUPPORT-MATRIX.md) currently classifies:
  **162** pairs as admitted by default, **323** as Experimental, **383** beta
  pairs as kernel/file-tools only, and **29** as blocked before a carrier
  plan. The upstream Beta 10/Beta 11 work added the full iPhone/iPad target
  matrix, iPhone 18 Pro and iPad mini A20 Pro build support, exact offsets for
  29 more pairs, the iPad Pro 13-inch (M5) `24A5390f` layout and M5 iPad
  thread offsets. Most of the added pairs are iPads and are Experimental
  until the upstream project admits and validates them.
- **Experimental Terminus.** When a device has a manifest profile with a
  supported ANE plan but is not on the default allowlist, Settings → Access
  offers an opt-in. A run can fail or restart the iPhone; the normal Run
  Terminus confirmation and the A18/M4 manual-start rule still apply.
- **UI visibility.** Terminus access actions, every Terminus tool group and
  Samae Native Runtime are shown only on iOS **27.0–27.2.1**. The JinSB native
  source row and native-tweak add option in Settings → Sources follow the same
  gate; the Sources screen remains available there for app, `.deb` and
  wallpaper sources. On iOS 26 and iOS 27.3+ the Terminus and native surfaces
  are hidden and the app keeps its normal non-Terminus routes. The hard C gate
  in `Kernel/os_version_gate.h` enforces the same range even if a tool is
  opened another way.
- **iPhone 16 family on 27.2 and 27.2.1:** the engine now uses a write method
  that works there and needs less memory while acquiring kernel access.
  iPhone 16 on 27.2.1 uses the corrected two-map zero carrier, and the KASLR
  memory hold remains capped at 2560 MB for the 16/16 Plus/16e.
- **iPhone 15 Pro and 15 Pro Max on 27.2 and 27.2.1:** the needed value is
  discovered on the phone itself, so the Home Screen connection works again.
  The same change helps the iPhone 14 targets on 27.2.1.
- **iPhone 12 mini and 12 Pro Max on 27.0.1 (`24A446`):** both share the
  kernelcache and RemoteCall target with the iPhone 12 and 12 Pro, and are
  admitted by default. The iPhone 13 Pro Max `24A446` and iPhone 15 Pro
  `24B156` profiles carry their upstream device-validation records.
- **iPhone 12 on 27.0 RC/R1 (`24A435`/`24A437`):** the four iPhone 12 models
  alias the byte-identical `24A446` kernel and RemoteCall target, so those
  eight build pairs are admitted by default as well. When Terminus is the
  active route, the old iOS 26 RemoteCall engine is refused for every process
  including SpringBoard; a process without a named Duo session fails closed
  instead of using the legacy offsets.
- **iPhone 11 (`iPhone12,1`) on iOS 27.0.1 (`24A446`):** this kernel derives
  the redirected A13 plane geometry (reads 237/238, writes 93/94). The native
  H12 read model is baked for the legacy planes, so the redirect target uses
  the generic read graph, the H12 one-map zero graph, the H12 compiler-clone
  transport, max-write completion acceptance and the exact-write caller
  procedure at plane 163. This carrier set was validated on a physical
  iPhone 11: KRW became ready with the socket carrier, the kernel header was
  read and Terminus consumed its sandbox tokens. A failed start now reports
  the engine's actual error.
- **Hotspot TTL / Hop Limit:** the default IPv4 TTL (`ip_defttl`) and IPv6 Hop
  Limit (`ip6_defhlim`) addresses are derived from the exact kernelcache's
  sysctl table. Both must be found unambiguously; otherwise the Device Tweaks
  section reports that they were not resolved. Writes set both and verify both
  read-backs. A respring keeps the values and a restart restores 64. The
  addresses are serialized with the boot-bound layout cache (schema 5) and are
  also exposed to an older-helper-compatible backend op.
- **iPhone 11 on 27.2:** build `24B120`, the OTA build, reads the `24B119`
  kernelcache and offsets. **iPhone 16 Pro Max (`iPhone17,2`)** on 27.2 beta 2
  (`24B5089g`) has a runtime-validated RemoteCall target and supports tweaks.
- **Process lookup:** live `allproc`/PID-hash lookup covers the iPhone 13
  family again, and iPhone 17 (`iPhone18,3`) on 27.2.1 has its own `allproc`
  row. The A17 Pro SpringBoard shared-cache slide scan now also runs for
  iPhone 15 Pro and 15 Pro Max on `24B156`. Beta 7 corrects the iPhone 15
  Pro/Pro Max `24A446` allproc and kernproc anchors, the `24B119` allproc
  anchor and the iOS 27 `p_ucred` offset, adds iPhone 18 allproc anchors, and
  uses pointer-aware process-list decoding.
- **iPad Air 5 (M1, `iPad13,17`)** is admitted on iPadOS 27.0 and 27.0.1.
  Samae's shipping app target remains iPhone-only; the SBCustomizer source
  carries the upstream iPad landscape-grid change, but the Samae UI does not
  expose separate iPad landscape controls.
- iOS 27.0 through 27.2.1 are supported for kernel access. iOS 27.3 and later
  fixed the ANE parser bug and the KASLR disclosure; those builds keep the
  hotd0g/Splork fallback.
- iOS 27.0 through 27.2 beta builds get kernel access and file tools only,
  except the iPhone 16 Pro Max on 27.2 beta 2 noted above. SpringBoard tweaks
  stay unavailable on the other beta targets and report that clearly.
- Device builds must be **arm64e**, matching the Terminus core. `project.yml`
  and `scripts/build-ipa.sh` enforce that architecture because the Terminus
  and RemoteCall code uses arm64e/PAC paths.
- **A18, A18 Pro and M4** devices require a user-started fresh chain. Upstream
  documents a restart risk for a fresh run on those chips, so Samae never
  starts one automatically. Cached Terminus tokens are still used
  automatically for file access for the rest of the boot. An explicit **Run
  Terminus** or confirmed **Test Access** on these chips always establishes the
  kernel backend, even if cached tokens already exist.
- **After a respring**, Samae still releases the Terminus kernel/socket
  carrier first (leaving it installed can panic in `sbflush`). It stores the
  boot-scoped sandbox token strings in a protected, non-backed-up file and,
  when the app becomes active again, automatically re-consumes them and warms
  the kernel backend. A live kernel session cannot survive Samae's process
  being terminated; valid tokens are reused where iOS allows, otherwise the
  normal automatic route reacquires access without a manual Run Terminus tap.
- A13 targets (the iPhone 11 family and iPhone SE 2) use the 39-bit Legacy
  RemoteCall path. Newer targets use the 42-bit Duo session path.
- Unknown devices or builds fail before the ANE chain starts.

## Bundled pieces

- The Terminus core in `Engine/`: ANE read/write, socket carrier, KASLR
  resolver, exact kernelcache loader and target profiles. The 11 sealed `.hwx`
  templates live in `Engine/Resources/` and are unchanged from the upstream
  Beta 6/Beta 7 trees.
- The exploit layer in `Kernel/`: `kexploit_opa334.m`, `persistence.m`,
  `terminus_backend.m`, the live PID-hash lookup
  (`terminus_proc_lookup.h`), beta-build gate (`terminus_beta_build.h`),
  process and kernel helpers, the generated kernel manifest and the
  sandbox-extension/APFS ownership helpers.
- The device prober in `Kernel/terminus_prober.{h,m}`, including manifest
  and kernelcache SHA-256 identity output, and the `machine_info.h` CPU-family
  names.
- The analysis tooling, including all **560** device-profile JSON records, in
  `tools/terminus/`, and the VPhone debug bridge assets in `vphone-assets/`.
  The runtime does not load the profile JSON files at boot; its identity rows
  are compiled into `target_profile.m` and `kernel_manifest.h`.
- RemoteCall: the 42-bit Duo session, A13 legacy session, PAC and exception
  setup, and the remote Objective-C helpers used by the one-shot tweaks.
- **Ported tweaks:** SBCustomizer, App Switcher Grid, iPad Dock, Locked App
  Previews, StatBar, NSBar, NiceBar Lite, Hide Home Bar, the JIT Enabler,
  the one-shot switches (App Library, icon fly-in, new-app
  dots, Dock background, page dots, wake animation, backlight fade and
  Double-Tap to Lock), Drag Coefficient, and Home Layout Extras.
  Beta 7's Double-Tap Home gesture is included, and SBCustomizer carries its
  iPhone Duo floating-Dock fix. **CarPlay without Siri**, **Powercuff**,
  **FastLockX Lite**, **Carrier Alias** and the **live-tweaks mode** are
  exposed through the Samae **Device Tweaks** and **Live Tweaks** tools.
  **Process Viewer** and **Daemon Manager** are included. **App Decrypt** is a
  Terminus-only Samae tool; upstream's other app surfaces (installer, File
  Browser, Plist Editor, queue and log viewer) are not part of Samae's UI.
- **Cylinder:** the one-shot Samae tool vendors the 71-effect Cylinder library
  (9 built-in and 62 scripts) and its Lua 5.5.1 runtime. The engine and Lua
  sources are under `Tweaks/Cylinder`; effects bake in Samae and are installed
  through one RemoteCall session without hook code. The effect uses the
  launch's single SpringBoard session and disappears on a respring. Upstream
  has only a limited on-device validation of this full effect set, so treat
  Cylinder as experimental and respring to recover from a bad effect.
- **Live Tweaks:** one local Duo SpringBoard session is held open while
  StatBar, NSBar and NiceBar Lite are refreshed. The main-run-loop pump keeps
  SpringBoard responsive. A silent-audio keep-alive and
  `UIBackgroundModes=audio` are required while minimized. Terminus permits one
  SpringBoard session per Samae launch; stopping live mode uses it up, and
  force-quitting while it runs can freeze SpringBoard. CarPlay/Powercuff use
  named target sessions through the Duo engine where available and the A13
  legacy named-process path on A13; A13 legacy also supports SpringBoard-only
  FastLockX/Carrier Alias.
- **Native tweak sources:** user-added source addresses in Settings → Sources
  serve the Samae `source_template` format (`source.json` plus packages with
  `script` and `prefs`). The native source manager fetches, validates and
  caches packages. Installed JavaScript runs through Samae Native Runtime after
  injection, not through a Terminus RemoteCall session. Third-party source
  JavaScript runs with the same SpringBoard access as native hooks and should
  be treated like any other untrusted tweak code. The native tweak browser is
  read-only; adding and removing sources happens in the unified Sources
  screen. Upstream's single-file local QuickLoader UI is not included.
- **File-backed tools:** **Real App Icon** (CoreUI `Assets.car` writer),
  **Keyboard Skin**, the patched **System Font** tool, **Lock Screen Clock
  Font** and the icon-color sorter use the shared `SamaeTerminusFileBackend`.
  They use the active Terminus tokens and never start a fresh kernel chain.
  Live-ticking status-bar seconds are part of the existing SpringBoard
  RemoteCall tool and are opt-in.
- **Icon Themes real icons:** the engine searches the user-app containers
  first and `/Applications` and `/System/Applications` as fallbacks, so
  non-removable system apps such as Settings (`com.apple.Preferences`) can be
  themed. The real-icon apply path supplies the theme image for the dark
  appearance too. These system-app folders are written through the
  sealed-volume in-place path. An icon that fails is logged and reported
  without stopping the rest of the batch; successful records remain
  restorable.
- **SnowBoard Lite themer:** imported `.theme` folders and ZIPs are applied to
  SpringBoard's live icon views by an in-memory hook-based themer instead of
  rebuilding `Assets.car`. Phone (`com.apple.mobilephone`), Settings
  (`com.apple.preferences`) and other system apps with a matching icon are
  covered; the shared alias map resolves display names such as `Phone.png`
  and `Settings.png`. The themer merges every icon-model collection, supports
  icon classes that implement only some image methods, stages canonical
  bundle-ID copies of display-name aliases and recreates visible icon views
  after applying. The whole theme and its `HideLabels` option use one
  SpringBoard session, and **Restore Stock Icons** or a respring restores the
  stock icons. Theme staging is temporary and removed after use.
- **Samae Native Runtime:** the JinSB 2.3.2 runtime translates shared-cache
  addresses for apps whose system libraries load at another address, sleeps
  its call pump until SpringBoard wakes it, and rests compiled and JavaScript
  timers while the display is off. ANE model copies are purged after each
  kernel session. The native runtime's Log tab offers model cleanup plus
  Inject-when-runtime-opens and Return to Home Screen settings. The standalone
  background `Inject` Shortcuts action is not built because native mode is an
  explicit per-run choice. JinSB 2.3.2 adds the Fonts and KeyboardStyle native
  tweaks.
- The Terminus kernel core is GPL-3.0. The upstream Terminus integration and
  tweak sources are AGPL-3.0-only; see the README credits and the license file
  under `Sources/Access/Terminus/`. The Cylinder engine and Lua runtime notices
  are under `Tweaks/Cylinder/` and in THIRD_PARTY_NOTICES.md.

## Samae integration

- `SamaeTerminusAccess` starts the Terminus backend, then uses
  `terminus_sbx_escape()` to issue and consume read-write sandbox tokens for
  `/` and `/private/var`. Tokens are cached per boot by that helper.
- The Terminus-only tool groups are shown only while Terminus access is actually
  active. They disappear after a Terminus failure or hotd0g/Splork fallback.
- SpringBoard actions use `TerminusDuoGeneralSessionStart` on 42-bit targets
  and call `TerminusDuoGeneralSessionStop` immediately after the action. A Duo
  session holds SpringBoard's main thread between calls; leaving it open
  freezes SpringBoard. The A13 route uses the 39-bit legacy session.
- The Duo worker serves sequential SpringBoard sessions for the life of the app
  process. After a static SpringBoard tweak closes its session, another tweak,
  Live Tweaks run or App Decrypt can open its own session without reopening
  Samae. A worker that exited or was quarantined still needs a fresh app
  process. The applied tweak remains in SpringBoard. The A13 Legacy route
  allows one SpringBoard or target-process session per Samae launch; a second
  attempt is refused before touching the kernel, and the UI says to reopen
  Samae.
- **Device validation (3.9.5):** on an iPhone 11 / iOS 27.0.1 (`24A446`),
  the merged beta-11 engine reached KRW on the socket carrier, read the kernel
  header and reported the default IPv4 TTL and IPv6 Hop Limit as 64. The
  Hotspot tool set both to 63 and restored both to 64 with read-backs
  matching. The Duo sequential-session route and the iPad/iPhone Duo-only
  tweaks are compile and static checked only because the test device uses the
  A13 legacy session route.
- **Device validation (3.9.6):** on the same iPhone 11 / iOS 27.0.1
  (`24A446`), the SnowBoard Lite themer applied a three-icon theme covering
  Phone, Settings and Safari in 0.2 s through the alias map. The live
  status-bar publisher decoded a 1424-byte archive containing Hide Airplane
  Mode through the new direct-data path; the probe stopped before `setData:`
  so no live override was left on the device. The A13 gate refused a second
  session as intended. The Duo route remains compile and static checked only.
  The A13 Legacy session's teardown currently fails its `write64_exact`
  machine-flag rollback check and SpringBoard restarted after the themer
  session, so the in-memory theme did not stay for visual confirmation on this
  device. This is pre-existing A13 engine behavior, not the themer's class
  override; the one-session gate keeps it from retrying in the same launch.
- **One-Shot Tweaks** applies all selected toggles and the optional Drag
  Coefficient in one SpringBoard session. Turning a selection off puts that
  tweak back when its journal entry is still held. **Home Layout Extras**
  applies Home Screen and Dock padding plus per-icon scaling from the same
  tool, in its own SpringBoard session. Negative Home margins move icons
  outward and stop before the status bar, the screen edge and the bottom
  labels; the per-page fallback refuses outward movement. A respring restores
  both.
- The Terminus Extras page adds SBCustomizer, App Switcher Grid, iPad Dock
  (with recent-apps options), Locked App Previews, StatBar, NSBar (with a
  transparent mode), NiceBar Lite, Hide Home Bar and JIT Enabler. NiceBar
  Lite's engine carries the upstream Dynamic Island geometry, corner radius,
  offsets and background opacity, while Samae's UI keeps its default layout. On iOS 27 Hide Home Bar sets the MTLumaDodgePillSettings heights
  and relayouts the Lock Screen bar without a respring; it restores both in
  session and otherwise lasts until the next respring.
- The KASLR search caps iPhone 16/16 Plus/16e at 2560 MB, caps other 8 GB
  phones at 5 GB where no explicit limit exists, and releases up to 256 MB
  faster under memory pressure.
- Arrange Pages removes empty trailing Home Screen pages after redistributing
  icons, as in upstream commit `c38c2e2`.
- 3 App Bypass uses the APFS ownership helper. Font Overwrite uses the Terminus
  kernel write path and keeps a backup of the original font.
- Samae's automatic hotd0g/Splork fallback remains in place if Terminus fails.
- Before iOS can suspend or terminate Samae, the app stops the active Duo/A13
  SpringBoard session and restores the Terminus socket carrier through
  `kexploit_terminal_cleanup()`. Background cleanup runs after a ten-second
  grace period; termination cleanup is synchronous. The same cleanup also runs
  before a respring: SpringBoard is about to restart, so the app can be torn
  down before the background timer fires. Respring requests therefore show a
  preparing overlay until the kernel session is released. This is upstream's
  `2a79990` lifecycle fix, preventing the post-exit `sbflush`
  (`uipc_socket2.c`) kernel panic.
- Device entitlements mirror the upstream Terminus capability set while
  retaining Samae's App Group and Terminus/IOKit entitlements.
  Application/team identifiers and keychain groups are supplied by the signing
  profile.
- If two Terminus starts in one app build are interrupted, automatic starts
  pause instead of repeating a possible kernel crash. **Run Terminus** or
  **Test Access** clears that guard (with confirmation on A18/M4); a new app
  build also starts with a clean slate.
- `tests/terminus-profiles/test_profiles.py` verifies all 11 template hashes,
  all 897 profile identity rows, the generated manifest, and the generated
  support matrix.
