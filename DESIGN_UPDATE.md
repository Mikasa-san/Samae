# Samae — unified glass interface update

## Design system
- Shared glass icon badges, themed scroll panels and customizable action surfaces.
- Theme accent propagates to controls, nested pages and sheets.
- The Studio hub, Vault, Cloud, gallery previews, morph/video editors and
  installed wallpaper manager use the shared surface style.
- Wallpaper / crop / lock-screen content retains its original colors, so previews
  remain faithful to the artwork.
- Reduced Transparency and Reduced Motion remain supported.
- Studio status and View in Vault buttons now navigate to actual destinations.

## Search
Only app-specific search fields remain: per-app cache cleaner, app badges,
icon app picker, UIKit app picker, system apps, launch images and app sounds.
The main Tools, Apps and Themes navigation and non-app wallpaper/system search
fields no longer show search bars.

## Settings & credits
Removed the optional Re-assert tweak changes setting and its preference-driven
repeat-write branch. Removed the YangJiiii link from the token page.
Credits are grouped by GitHub account, sorted by project count then account name,
with profile links, avatars and fallback icons. Project and license links remain.

## App source
`repo/apps.json` is still the canonical feed. `repo/esign.json` provides flat
latest-release metadata; `repo.json` mirrors the canonical release history.
Run `python3 repo/generate_sources.py` after updating the canonical source.
The feeds deliberately retain the real latest listed release (2.7), not the
unpublished source project version (2.8). See `repo/README.md`.

## Validation
- Reviewed the SwiftUI navigation/background inventory.
- Checked modified Swift files for balanced delimiters and the remaining search
  modifiers for app-only scope.
- Verified both generated JSON feeds against canonical release data.
- These are source-level checks, not Xcode compilation. Test on macOS with the
  iOS 26+ SDK, then run through each tab in light/dark mode and check the custom
  background, large Dynamic Type, all button styles and signing-app deep links.
- New localization keys use English fallback until the corresponding translations
  are added. GitHub profile avatars require an internet connection.
