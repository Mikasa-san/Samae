# Samae — unified glass interface update

## Design system
- Shared glass icon badges, themed scroll panels and customizable action surfaces.
- Theme accent propagates to controls, nested pages and sheets.
- The Studio hub, Vault, Cloud, gallery previews, morph/video editors and
  installed wallpaper manager use the shared surface style.
- Wallpaper / crop / lock-screen content retains its original colors, so previews
  remain faithful to the artwork.
- Reduced Transparency and Reduced Motion remain supported.
- Studio focuses on creation. The Wallpapers tab links to Import, Vault, Cloud, Installed, and System.

## Search
Search uses the native iOS navigation-bar field, which remains visible while lists scroll.
Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches,
and the custom wallpaper catalogue support search alongside app pickers and per-app tools.

## Settings & credits
Removed the optional Re-assert tweak changes setting and its preference-driven
repeat-write branch. Removed the YangJiiii link from the token page.
Credits are grouped by GitHub account, sorted by project count then account name,
with profile links, avatars and fallback icons. Project and license links remain.

## App source
`repo/apps.json` is still the canonical feed. `repo/esign.json` provides flat
latest-release metadata; `repo.json` mirrors the canonical release history.
Run `python3 repo/generate_sources.py` after updating the canonical source.
The signing feeds list the published 2.7 release. The 3.0 source changes are documented in [the changelog](CHANGELOG.md). See [the feed instructions](repo/README.md).

## Release notes
The app reads highlights and release history from `Sources/Resources/changelog.json`.
Update [the changelog](CHANGELOG.md) alongside the bundled notes. Increase the
current release’s notes revision when an existing build should show updated
highlights again.
