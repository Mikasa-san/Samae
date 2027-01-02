# Third-Party Notices

Samae incorporates ideas, protocols, or code adapted from the following open-source projects:

- **hotd0g** — Copyright (C) 2026 Simon Münch (`lostfnm`), licensed under **GPL-3.0**.
  - https://github.com/lostfnm/hotd0g
- **Splork** — hotd0g fork; latest unified MobileGestalt cache token, crash-recoverable App Group race, and LiveContainer App Group protection, licensed under **GPL-3.0**.
  - https://github.com/lostfnm/hotd0g
- **Terminus** — `0xjohnny`, `ecc521` and the Terminus team; ANE kernel read/write, KASLR/patchfinder, and sandbox token generation, licensed under **GPL-3.0**.
  - Bundled under `Sources/Access/Terminus` with its GPL-3.0 license at `Sources/Access/Terminus/Engine/LICENSE-Terminus-GPL-3.0.txt`.
- **F0nt** — YangJiiii, **GPL-3.0**, https://github.com/YangJiiii/F0nt. The font-store client, ZIP pack planner, WOFF2 fitting, TrueType variation synthesis, status-bar battery and Lock Screen clock builders, keyboard-cache re-apply logic, and backup/restore layout are adapted from F0nt under `Sources/Core/SamaeFont*` and `Sources/Core/SamaeStatusBarFontBuilder.swift`. Samae keeps its own Terminus engine, permission grants and file writer; F0nt's kernel bridge and grant code are not copied. A copy of F0nt's GPL-3.0 license is at `Sources/Core/LICENSE-F0nt-GPL-3.0.txt`.
  - F0nt builds on **WDBFontOverwrite** by `ginsudev` (https://github.com/ginsudev/WDBFontOverwrite), the original system-font project. Samae credits that lineage but does not bundle WDBFontOverwrite or F0nt's kernel bridge.
- **F0nt-Store** (https://github.com/YangJiiii/F0nt-Store) is the built-in default font source. Its index and font packs are fetched at runtime, not bundled in the app. The store repository declares no separate license in its tree; Samae only links to it and downloads the user-selected packs. The store index and packs remain the work of their authors and are not relicensed by Samae.
- **CameraClick** — `elixss`, **GPL-3.0**, https://github.com/elixss/CameraClick. The Camera Control one/two/three-click tweak is included as a built-in JavaScript source package (`com.hitori.samae.cameraclick`) under `source/tweaks/CameraClick`, with authorship and its GPL-3.0 credit preserved. Samae's native runtime executes it on supported iOS 27 devices; it is off until installed from the built-in source.
- **JinSB Terminus extensions** — `34306` (Little 34306), **GPL-3.0**, adapted in `Sources/Access/Terminus/Engine/Sources/KRW/SamaeTerminusStoreTiming.*` with calibrated waits in the KRW bulk, write, socket and transport paths, plus the 1.0.13 beta-build fixes to the function-start and host-statistics signature scans and the early rejection of iOS 27.0 beta 1/2.
  - https://github.com/34306/jinsb
- **PingFangUI_TTCMaker name fixture** — `skyxy13`, https://github.com/skyxy13/PingFangUI_TTCMaker. Its 232-face PingFangUI name table is bundled as `Sources/Resources/PingFangUI-names.json` for the Chinese Font Overwrite converter. The upstream repository declares no licence; this resource contains the Apple PingFang face metadata needed to name the generated system collection.
- **JinSB native runtime, source format and tweaks** — `34306` (Little 34306), version **2.6.0** (tag `388ee8c`, reviewed through main `b16602c`), adapted under `Sources/Access/SamaeNative` and compiled into the Samae app. Includes the native hook runtime (`Inject`, `Pump`, `Hook`, `Bridge`, `TweakRT`, `RLtweak` and supporting code), the app-target engine (`AppEngine`, `AppInject`, `AppsUI`), the source manager and JavaScript runtime, the source format/template, MilkyWay, Atria, DuoMirror, Dock5, 2nd, NetHUD, RealActionButton, ClipLog, Themes, Fonts, KeyboardStyle and the built-in JavaScript source (ClearDock, LabelFade, NoPageDots, Facebook Plus Lite, YouTube Lite, X Lite, TikTok Lite). The user confirmed the author's permission for these parts; upstream through 2.6.0 declares **no explicit licence** for the runtime, MilkyWay, DuoMirror, NetHUD, 2nd, Dock5, RealActionButton, ClipLog, Themes, Fonts, KeyboardStyle, the source format or the JavaScript source, so those are included on that stated permission and are not presented as GPL-licensed. Atria is **GPL-3.0**. JinSB's own Terminus snapshot and its native Cylinder/Lua copy were not copied: the runtime uses Samae's single Terminus engine and Samae's own existing Cylinder implementation. App-target engine copies and the runtime tabs are compiled into the Samae app; the notice lists those local changes. JinSB 2.4.0–2.6.0's KeepRunning/Resident persistence engine, background relaunch and Shortcuts action are not copied: Samae's native mode remains explicit and process-scoped. See `Sources/Access/SamaeNative/NOTICE-JinSB.txt` and the Atria licence in that folder.
  - https://github.com/34306/jinsb
- **Facebook Plus** — S. SHAJON, **GPL-3.0**. Facebook Plus Lite's hooked methods follow Facebook Plus. The Lite package credits the author in its metadata and script.
  - https://github.com/shajon-dev/Facebook-Plus
- **YouTube-X / YouMod** — YouTube-X by PoomSmart and YouMod by Tonwalter888. YouTube Lite's hooked methods follow those projects; their licences are stated upstream.
  - https://github.com/PoomSmart/YouTube-X
  - https://github.com/Tonwalter888/YouMod
- **NeoFreeBird** — **GPL-3.0**. X Lite's hooked methods follow NeoFreeBird; the package credits the author.
  - https://github.com/NeoFreeBird/app
- **BHTikTok** — BandarHL. TikTok Lite follows its ad marker; the package credits the author.
  - https://github.com/BandarHL/BHTikTok
- **FilzaJailed27** — Terminus bridge and sandbox-escape reference, licensed under **GPL-3.0**.
  - Adapted in `Sources/Access/Terminus/SamaeTerminusBridge.m`.
- **libgrabkernel2** — Copyright 2024 Alfie CG, MIT; bundled via Terminus.
- **partial** — Copyright (c) 2024 Dhinak G, MIT; bundled via Terminus.
- **GestaltX** — `huami1314`, unified MobileGestalt token route and capability key mappings, licensed under **GPL-3.0**.
  - https://github.com/huami1314/GestaltX
- **worse_query** — `Taj C` (`forcequitOS`), App Group container query and legacy symlink technique, licensed under **GPL-3.0**.
  - https://github.com/forcequitOS/worse_query
- **WQ Files** — `kolbicz`, LaunchServices container/name lookup, app icon fallback, and cache-cleaner reference, licensed under **GPL-3.0**.
  - https://github.com/kolbicz/WQFiles
- **blobswap** — `roooot` / `ruter`, carrier-bookmark FileProvider identifier forging, licensed under **GPL-3.0**.
  - https://github.com/rooootdev/blobswap
- **NeoSpring** — `rooootdev`, `neonmodder123`, `skadz108`, adapted via GestaltX, licensed under **GPL-3.0**.
  - https://github.com/rooootdev/neospring
- **AirBeep** — `LinkPass888`, call recording tone paths, silent audio assets, and hotd0g shim structure.
  - https://github.com/LinkPass888/AirBeep
- **Nugget / GoldenNugget** — `leminlimez` / `GoldensHQ`, status bar override structure and preference key references.
  - https://github.com/leminlimez/Nugget
- **Cylinder / Cylinder-Reborn** — Reed Weichler, Ryan Nair and the named effect contributors. The 62 scripted effects and the 9 built-in effects are licensed under **MIT**. The effect scripts are embedded in `Sources/Access/Terminus/Tweaks/CylinderScripts.json`; see `Sources/Access/Terminus/Tweaks/Cylinder/LICENSE-Cylinder`.
  - https://github.com/ryannair05/Cylinder-Reborn
- **Lua 5.5.1** — Copyright © 1994–2025 Lua.org, PUC-Rio, licensed under **MIT**. The complete runtime is vendored under `Sources/Access/Terminus/Tweaks/Cylinder/Lua`; see `LICENSE-Lua`.
  - https://www.lua.org/
- **Cylinder integration** — `vishalvinjapuri` and the upstream Cyanide contributors. The sampler, recorder glue, SpringBoard binder and UI adaptation are **AGPL-3.0-only**, adapted in `Sources/Access/Terminus/Tweaks/SamaeTerminusCylinder*` and `Sources/Access/Terminus/UI/SamaeTerminusCylinderTool.swift`.
  - https://github.com/vishalvinjapuri/ios-cylinder
- **SnowBoard-style icon themer and alias map** — `d1y` and the Cyanide contributors, **AGPL-3.0-only**, adapted in `Sources/Access/Terminus/Tweaks/SamaeTerminusIconThemer.*` and `Sources/Access/Terminus/Tweaks/SamaeTerminusIconThemeMap.*`. Samae added the image preflight, the SpringBoard session wiring, Restore Stock Icons and the Fonts/status-bar integrations.
  - https://github.com/d1y/cyanide-ios
- **App Decrypt** — `kolbicz` and the Cyanide contributors, **AGPL-3.0-only**, adapted in `Sources/Access/Terminus/Tweaks/SamaeTerminusAppDecrypt.*`. The original idea is from lara by `rooootdev`; the mremap approach is as used by flexdecrypt. Samae keeps the process-backed FairPlay pager path from the iOS 18+ implementation and does not expose custom bundle IDs. The output IPA is unsigned and is not signed or installed by Samae.
  - https://github.com/kolbicz/Cyanide-terminus
- **Process Viewer telemetry** — `kolbicz` and the Cyanide contributors, **AGPL-3.0-only**, adapted in `Sources/Access/Terminus/Utils/SamaeTerminusProcessTelemetry.*`; based on research from SysMetricMeasurement by `abooodix0` (https://github.com/abooodix0/SysMetricMeasurement). It reads Apple's MetricMeasurement trace and private MXM metrics; no kernel memory is read.
- **Daemon Manager catalog** — `kolbicz` and the Cyanide contributors, **AGPL-3.0-only**, adapted in `Sources/Access/Terminus/Tweaks/SamaeTerminusDaemonCatalog.*`, following the Nugget daemon list. Only labels in the catalog can be written to launchd's `disabled.plist`.
- **Powercuff** — original thermal simulation concept and naming by `rpetrich`; Samae's RemoteCall implementation is adapted through the Cyanide Terminus work, **AGPL-3.0-only**.

## ZIPFoundation

[ZIPFoundation](https://github.com/weichsel/ZIPFoundation) is used to read keypad theme archives.

MIT License

Copyright (c) 2017-2026 Thomas Zoechling (https://www.peakstep.com)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
