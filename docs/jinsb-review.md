# JinSB integration and Samae Native Runtime

Initially reviewed [34306/jinsb](https://github.com/34306/jinsb) at tag **1.0.13**
(`6a774cb`); the native runtime is now updated through version **2.6.0** (tag `388ee8c`, reviewed through main `b16602c`). The project describes iOS 27.0–27.2.1 and the betas from
27.0 beta 3 to 27.2.

## JinSB 2.0.1 through 2.3.2: the previous native runtime

The native runtime has followed JinSB through its **2.3.2** tag
(`f1e25e5ee4fb78f3885a9bccd2a8663400762269`). The earlier 2.0.1-2.1.2 port is
recorded below; later tags added:

- **2.2** (`7f29777`): the standalone app fetches its kernelcache again when
  iOS has emptied the caches. Not copied: Samae's Terminus engine downloads
  the exact kernelcache before it opens a session, so the runtime has no
  kernelcache of its own to refresh. `make_fat.sh` dropping debug symbols is
  a build-script change for JinSB's own app and is not used here.
- **2.2.1** (`b112d9c`): the runtime reads SpringBoard's view lists from a
  copy taken in one turn, so a list changing during the walk cannot corrupt
  it. `Bridge.m` now uses the renamed `walk_t.all` array.
- **2.2.2** (`6cf0d4d`): layout constraints iOS would refuse are left out
  instead of raising an exception.
- **2.3.0** (`31eaece`): two new native tweaks. **Fonts** replaces
  SpringBoard's font with another font iOS has or a font the user imports into
  `On My iPhone > Samae > Fonts`. **KeyboardStyle** gives the keyboard a black
  background, a picture behind the keys, or a colour in every app; pictures are
  imported into `On My iPhone > Samae > Keyboard`. The runtime gains `Fonts.m`,
  `KeyboardStyle.m`, their tweak assemblies, InputUI injection for the
  keyboard, and the two preference schemas. Both are compiled into the Samae
  app and listed in the runtime's Tweaks tab.
- **2.3.1** (`7da18b5`): KeyboardStyle accepts a keyboard process whose
  thread carries a debug flag.
- **2.3.2** (`f1e25e5`): KeyboardStyle's keys work again with a picture or
  colour, and the picture also covers the row of suggestions.

Samae changes for this port: the Fonts assembly calls the Samae-named
`samae_font` helper, and the generated assembly no longer links
CydiaSubstrate (the runtime's own `Hook.m` supplies the API), as with the
other compiled tweaks. Not copied: JinSB's kernelcache refetch, the
`make_fat.sh` symbol change, and JinSB's standalone app shell. Samae keeps its
single Terminus engine, its own app shell and its native-runtime selection
flow.

## JinSB 2.4.0 through 2.6.0: LastCall, sources and compiled tweaks

The runtime now follows JinSB through **2.6.0** (`388ee8c`, tag
`2.6.0`), reviewed through main `b16602c`; `b16602c` only adds Logos-to-JS
authoring tools after the 2.6.0 tag. The earlier 2.0.1–2.3.2 history is
above.

- **2.4.0** (`d43604f`): MilkyWay shows an app in a window with its keyboard.
  The new `MilkyWay_MWKeyboard.s` and the updated `MilkyWay_Tweak.s` and
  `MilkyWay_MWWindowView.s` are compiled into Samae. The upstream
  `tweak_sources/` sources for this work are not carried; Samae imports the
  generated assemblies. The assemblies use the existing runtime only and need
  the usual Samae `samae_timer_handler` rename.
- **2.5.0** (`671463e`): ClipLog and Themes stay scripts follow JinSB's
  Documents folder after an update. That path applies only to the Resident
  scripts, which Samae does not port; the compiled ClipLog and Themes still
  use Samae's app container. The AppInject UITextView test helper is not
  copied.
- **2.6.0** (`388ee8c`): source search, installed-tweak search, update and
  Update All, the waiting list for a script updated while its old version is
  running, 64 MB source indexes, parsed-index fetching and a stat-cached
  installed package. All are ported with Samae's HTTPS-only rule,
  `samae://default`, Samae names, old-ID migration and read-only source
  browser preserved.

Other ported changes from the range:

- **LastCall** (app-side only): script calls are recorded around the bridge
  call, a SpringBoard that ends during a call is reported at the next launch
  or when the app sees it, and the Log tab offers to turn that tweak off. The
  Resident stay-record functions and the `last_call_stay` file are not
  copied.
- **Script APIs**: `setPref()` and `script_is_loaded()`; `always()` and
  `filter()` were already present. `traffic()` and `post()` are not added:
  their only users in this range are Resident built-in scripts.
- **TweakRT**: stable ivar lookup (`tl_last` save/restore), larger ivar token
  name/type buffers, the remote-object guard in `rl_object_getIvar`, and
  `rl_setIvarObject()`. **Hook**: the hook-alias name is reclaimed with
  `class_replaceMethod` so a later injection can reuse it.
- **Compiled tweaks**: 2nd reads a copy of its tracked clocks; Atria's
  hide-labels settings use the grid layout's own `showsLabels` setting; ClipLog
  gains the iOS paste question handling and late reads. CydiaSubstrate is
  still stripped and `_jinsb_timer_handler` is renamed to
  `_samae_timer_handler` in the new 2nd and MilkyWay assemblies.
- **LabelFade**: the script clamps `opacity` and falls back to 100 for a missing
  value.

Not copied from 2.4.0–2.6.0:

- **KeepRunning/KeepRules** (`KeepRunning.h/.m`, `KeepRules.h`), the AppDelegate
  background-URL-session and launch callbacks, `kernel_busy`, and the
  background `inject_in_background_until`/`inject_is_busy` helpers. Keeping
  Samae unswipable and re-injecting it in the background would contradict the
  explicit, process-scoped native mode and its requirement to release the
  Terminus session before leaving. Samae also has no background Shortcuts
  action.
- **Resident** (`Resident.h/.m`, `resident.js`, `stay.json`,
  `tweak_sources/*/stay.js`, `AE*_Resident.m` and the `make_stay.py` build
  step). Script hooks would remain in SpringBoard after Samae exits, bypassing
  `rl_hooks_remove_all` and the termination cleanup that releases Samae's
  kernel session. The Resident engine would also have to be added to
  `tools/make_app_engine.py`; Samae keeps that file without Resident.
- **Shortcuts action** (`Shortcuts.swift` and its bridging header, the
  `prefs_switches()` helper) and the upstream standalone-app Settings/UI
  additions.
- The upstream `tweak_sources/` sources and Logos authoring tools; Samae keeps
  generated `.s` assemblies.

The native runtime remains process-scoped: terminating Samae removes its
hooks, and the single Terminus engine's kernel session is released before
native mode starts and on SIGTERM. `tools/make_app_engine.py` still generates
three copies from Pump, Inject, Bridge, Hook, TweakRT and Script only.

## 3.8.7: one Terminus, Samae naming, native sources

Samae previously carried two Terminus engines: its own newer core and the
older snapshot inside the embedded JinSB runtime. That duplication is gone.

- **No second Terminus.** The JinSB `terminus/` tree is not compiled. The only
  part of the runtime that needed it, `Kernel.m`, is now
  `Sources/Access/SamaeNative/runtime/SamaeNativeKernel.m`. It opens Samae's
  engine through `terminus_warm_kernel_backend()`, gets the root sandbox
  extensions through `terminus_sbx_escape()`, and uses the engine's own
  `krw_*`, `proc_self()`/`task_self()` and pointer-decoding helpers. After the
  hook runs it closes the session through `SamaeTerminusReleaseKernelSession()`,
  matching JinSB's original "inject once, close the kernel session" flow.
- **One app binary.** The native runtime is compiled into the Samae app target
  instead of an embedded framework. Its tweak tables are found through the
  app's Mach-O header and its resources (`default_source.json`,
  `respring.html`) live in the app bundle. The build no longer signs or embeds
  a second framework.
- **No duplicate Cylinder.** JinSB's native Cylinder implementation and its
  `cylinder_lua` copy were removed. Samae's existing Cylinder implementation,
  scripts and Lua runtime remain the single Cylinder path until that tool is
  ported to native hooks in a later pass.
- **Samae naming.** Runtime paths and identifiers now use `SamaeNativeRuntime`,
  `SamaeNativeKernel`, `SamaeNativeBundle` and `Sources/Access/SamaeNative`.
  The Tools entry is **Samae Native Runtime**; the standalone source screen is
  **Tweak Sources**. Built-in source/package identifiers use the
  `com.hitori.samae` prefix and the source name **Samae**.
- **JinSB stays credited.** The original JinSB attribution is kept in
  `Sources/Access/SamaeNative/NOTICE-JinSB.txt`, `THIRD_PARTY_NOTICES.md`,
  the README and the in-app Credits screen. Upstream tags 1.0.13 and 1.0.14 do not declare
  an explicit licence for the runtime, MilkyWay, DuoMirror, NetHUD, 2nd, Dock5,
  the source format or the JavaScript source. Those parts are included on the
  author's permission, confirmed by the user, and are not presented as GPL.
  Atria is GPL-3.0.
- **Native sources.** Tweak Sources now uses JinSB's source manager and
  JavaScript runtime: `source.json` plus `tweaks/<Name>/package.json`,
  `tweak.js` and an optional `icon.png`. The repository includes a Samae
  `source_template/`, a `source/` folder for the built-in tweaks and
  `tools/make_source.py` to build either an inline source or a folder source.
  Installed JavaScript tweaks run through the native hook runtime after
  injection. Samae's RemoteCall Live Tweaks screen no longer offers its old
  "Run downloaded JavaScript tweaks" mode.
- **Built-in RemoteCall tools remain.** StatBar, NSBar, NiceBar Lite,
  SBCustomizer, Layout Extras, App Switcher Grid, Locked Previews, Hide Home
  Bar, Carrier Alias, FastLockX, Powercuff, OneShot, Cylinder and the other
  existing Terminus actions are unchanged for this pass. Converting those to
  native hooks is a separate, larger project.
- **Not device-validated.** This build has compile and static validation only.
  The injector installs hooks inside SpringBoard, so a bad hook can freeze or
  restart SpringBoard. It needs arm64e and iOS 27.0–27.2.1. Native mode is
  process-scoped; terminate Samae to return to its own Terminus route.

## 3.8.8: JinSB 1.0.14 runtime fix

JinSB tag **1.0.14** (`4c60d89`) fixes a freeze when the app is closed while
SpringBoard is inside one of its hooks and shortens the injector's lock hold.
Only `Hook.m` and `Inject.m` changed; the Terminus, source-format and bundled
tweaks were untouched. Both files are ported into
`Sources/Access/SamaeNative/runtime`.

- **Closing inside a hook.** The dead-man switch now arms a process-exit
  source and keeps a prepared "run on unchanged" reply for the exception the
  app was working on. A hook call returns through a per-depth gate entry
  instead of the invalid `FA_RET` address. If the app ends first, SpringBoard
  opens the gate and runs on; a late return is forwarded to the hooked
  method's caller instead of leaving SpringBoard's main thread waiting.
- **Shorter injection lock.** The injector polls the helper lock every 3 ms
  instead of 50 ms, remembers the previous stack slot so later injections
  find the helper faster, limits the candidate threads from seven to three,
  and logs how long the lock was held.
- **Larger hook names.** The selector buffer in a hook entry grows from 128
  to 768 bytes, with generation tracking for gate re-arming and a lost-thread
  path if SpringBoard runs on by itself.
- **Same local boundary.** The 1.0.14 changes are in JinSB's hook/injector
  layer, not its Terminus. They therefore apply unchanged to Samae's single
  Terminus engine and keep Samae's naming and permission attribution.
- **Not device-validated.** The build has compile and static verification
  only. The freeze scenario addressed by 1.0.14 still needs a physical device
  to confirm.

## 3.9.0: JinSB 2.0 app targets and injector safety

JinSB tag **2.0** (`83559cc`) adds tweaks inside ordinary apps and further
injection safety. Samae carries the runtime and source format, not JinSB's
Terminus tree or its native Cylinder.

- **App-target engine.** `AppInject` and `AppsUI` add an **Apps** tab to the
  native runtime. After SpringBoard is injected, it can enter Facebook,
  YouTube, X or TikTok and run the packages installed for that app. Three
  generated copies of Pump, Inject, Bridge, Hook, TweakRT and Script live in
  `runtime/AppEngine`, each with `RL_EP`/`RL_APP_ENGINE` symbol prefixes and
  state. The host app's own hooks are unchanged, and the app's tweaks last
  until that app is closed.
- **Script API and sources.** Scripts gain `always()` for a constant answer
  and `filter()` for an `NSPredicate` over an array argument. A package with
  `"app": "<bundle id>"` is loaded only in that app's engine. The built-in
  source adds Facebook Plus Lite 1.1, YouTube Lite 1.0, X Lite 1.0 and
  TikTok Lite 1.0; `ready_made` installs those packages on first use. The
  SpringBoard tweak list and its switches skip app packages, and
  `tools/make_source.py`, `source_template/` and `Sources.h` carry the field.
- **Injector safety.** The helper thread is marked `TH_OPT_IDLE` while the
  task lock is held, so `proc_pid_rusage` cannot freeze the phone during the
  exception-port swap. The stack depth of the last successful swap is saved
  in defaults. Injection refuses a build whose arm64e slice differs from the
  iPhone's system binaries, checks only idle candidate threads, and stops a
  target app while its threads are examined. The later 1a2378f change stops
  busy and ending threads from being read. `inj_state_flags` handles the
  plain-arm64 target state flags.
- **Liveness and log bounds.** A pump waits for an app that is asleep in the
  background, stopped apps are continued on failure, the app hook thread
  notices when the target ends, and the SpringBoard pump notices a vanished
  target. The log rotates after 4 MB to `samae_native_log_old.txt` and the
  in-memory copy is capped.
- **One engine.** App targets use the same Samae Native Kernel adapter and
  Samae's single Terminus engine. JinSB's own Terminus, native Cylinder and
  Lua copy remain absent.
- **UI gate.** All Terminus tool groups, Tweak Sources and Samae Native
  Runtime entries are shown only on iOS 27.0–27.2.1; the C kernel gate is
  unchanged and remains the hard limit.

Device validation was not possible. The app-target engine and the safety
changes are covered by compile and static checks only.

## 3.9.3: JinSB 2.0.1 through 2.1.2

JinSB's 2.0.1–2.1.2 work and its later main commits are now on Samae's
newer Terminus engine. The standalone `jinsb` app shell is still not built;
Samae's native runtime remains an explicit, process-scoped mode.

- **Shared-cache address.** `Pump` gains `inj_delta`, `inj_there()`, `inj_here()`
  and `pump_own()`. When the target maps its system libraries at another
  address (WeChat on A15 and later), selectors, classes, constants, IMPs,
  invoking trampolines and exception state are translated in both directions.
  `Bridge`, `Hook`, `Inject`, `Script` and the app engines use the
  translation. `Inject` discovers the target's shared-region base and logs the
  difference; app injection now finds the target's system libraries on those
  targets. The injector also checks that the first loaded image is this app,
  so a run inside LiveContainer or a similar loader is refused early.
- **Faster and safer injection.** The signer thread now sleeps on an ulock and
  is woken with `__ulock_wake`; the lock swap checks the known 27.0.1 stack
  depth (`0x39e8`) before a full scan, and the selector/IMP constants in the
  pager and exception paths pass through the shared-cache translation.
- **Pump and battery.** A pump turn's last slot calls
  `os_sync_wake_by_address_all()` in the target, and `pump_run()` sleeps on
  that result word until woken, with a three-failure fallback to polling.
  Tweak assembly and JavaScript periodic timers are redirected to
  `samae_timer_handler`, which parks their dispatch blocks while
  `com.apple.iokit.hid.displayStatus` says the display is off. The argument
  is `Samae Native`; upstream's symbol was renamed rather than kept. The
  keep-alive assertion adds RunningBoard termination-resistance and
  jetsam-priority grants.
- **ANE model copies.** The KRW transport remembers loaded and compiled
  models and exports `KRWExtPurgeLoadedModels()`. Samae's kernel adapter calls
  it after every native kernel session, on a utility queue. The native Log
  tab gains a trash button that asks `_DASScheduler` to force
  `com.apple.aned.danglingModelsGC`, reports that copies younger than a day
  stay, and logs free space for ten minutes. The early 27.0 beta
  `Program load failure (0x10004)` text is accepted as the pinned post-store
  reject in the transport and the ANE self-test; those retries stop at once.
- **Compiled tweaks.** RealActionButton, ClipLog and Themes are added; Atria's
  label/welcome/weather switches and App Library provider fallback are in the
  compiled assembly and the Tweaks schema. `2nd` preserves two-line clock
  text, and NetHUD applies the last colour of a tight one-line update burst.
  ClipLog's later commits put pasteboard reads off SpringBoard's main thread
  and keep picked images without their file address. The new tweaks use
  `rl_pref*` and Samae's shared runtime; no second engine or hook runtime is
  introduced.
- **Runtime controls.** The Log tab's gear settings add inject-when-runtime-
  opens and Return to Home Screen, and the trash action starts model cleanup.
  The idle timer is disabled only while injecting or when no keep-alive is
  held. The background `Inject` Shortcuts action and app-wide inject-on-launch
  are **not ported**: both assume JinSB is always a native-mode process. Samae
  must first release Terminus and enter native mode, so its per-runtime
  settings cover the applicable behavior.
- **Device validation was not possible.** This is covered by compile and
  static checks only.

## Permission and the two engines

The native hook engine and Samae's Terminus core both use SpringBoard's
exception/hook channel. They are never active at the same time. Starting native
mode stops Samae Live Tweaks, releases Samae's Terminus kernel session and
keeps Samae's Terminus routes disabled for the rest of that process run. The
native runtime runs on Samae's single Terminus engine for kernel work; it no
longer carries a second Terminus.

## What else was ported into Samae's Terminus (GPL-3.0)

1. **Terminus store-visibility timing** from `jinsb/terminus/krw/krw_ext.{h,m}`
   (GPL-3.0). After the bulk acknowledgement cache is frozen, Terminus probes
   three unsigned-max stores through `host_statistics64`. Only if all three
   probes complete does it replace the fixed waits:

   - a two-map exact store settle of 1.2 s becomes zero when stores are
     visible on return, otherwise three times the worst measured time plus
     20 ms, capped by the original 1.2 s;
   - the 1.5 s transport unload delay becomes the same calibrated bound when
     available.

   Missing or inconclusive probes keep the original fixed waits. The launch
   argument `--no-store-calibration` disables calibration entirely. Samae
   implementation: `Sources/Access/Terminus/Engine/Sources/KRW/SamaeTerminusStoreTiming.*`.
2. **Socket receive-tail visibility wait.** A two-map socket install now waits
   for the tail store before the next `send()`; previously it could consume a
   stale tail.
3. **Complete 5 App Dock path.** The standalone action uses SBCustomizer's
   all-scene dock patch for counts 4–7, so the iPhone Duo's per-scene floating
   Docks are reached. The Home Screen grid is untouched.
4. **Terminus beta-build fixes** from 1.0.13. The KASLR function-start scan
   accepts directly-called functions without a `bti c` landing pad, the host
   statistics scan recognises the 27.0-beta `umaddl` signature, and the engine
   rejects the first two iOS 27.0 beta builds before kernel work because their
   ANE driver takes two more objects from the forged context.

Samae's Terminus core was not replaced. It has newer device manifests, derived
RemoteCall layouts, MTE handling, Duo sessions, A13 legacy support and sandbox
grants. JinSB's app was faster because it injects a small set of native hooks
once, not because its older KRW primitive is newer. The native hook layer has
now been adopted on top of Samae's newer engine.

## Feature coverage

| JinSB feature | Samae status |
|---|---|
| Native runtime / hooks | Adapted into the app and running on Samae's single Terminus engine. |
| Apps / tweaks inside apps | Added in 3.9.0: the runtime's Apps tab injects app-target engines into Facebook, YouTube, X and TikTok. |
| MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, RealActionButton, ClipLog, Themes | Included as native tweaks; enabled from the Samae Native Runtime panel. |
| Fonts, KeyboardStyle | Added from JinSB 2.3.2; compile into the app and are enabled from the runtime's Tweaks tab. |
| App-wide inject on launch / background `Inject` Shortcut | Not ported; Samae native mode is explicit per run. Its runtime Settings offers inject-when-runtime-opens and Return to Home Screen. |
| `always()` / `filter()` | Added in 3.9.0; `filter()` runs in app targets, `always()` works on every thread. |
| App tweaks | Facebook Plus Lite, YouTube Lite, X Lite and TikTok Lite are installed from the Samae default source. |
| Cylinder | Samae's existing implementation remains on RemoteCall for now; JinSB's duplicate native Cylinder and Lua copy were removed. |
| Source format and source manager | Adopted as Samae's Tweak Sources format; `source_template/` and `source/` are included. |
| ClearDock, LabelFade, NoPageDots | Included as SpringBoard JavaScript source packages under the Samae source. |
| Tweak Sources UI | Samae's old RepoTweaks JSON-feed engine was removed; the native source manager/UI is used. |

## The runtime was deferred in 3.8.4 and 3.8.5

Those releases did not copy the native runtime because upstream tag 1.0.13 had
no explicit licence for it and the hook channel was a separate high-risk
architecture. That permission was confirmed by the user for 3.8.6. The 3.8.6
build embedded the runtime as a separate framework with its own copy of
Terminus; 3.8.7 removes that duplication and keeps only Samae's engine.

## 1.0.13 runtime updates included

The embedded runtime includes JinSB 1.0.13's forwarded-method type lookup for
hosted scenes, faster Atria slider updates, JavaScript pointer pass-through,
settings backup, MilkyWay's "Open in Window" action and landscape orientation
fix, NetHUD's top-line persistence and 2nd's clock matching for seconds.
