# Samae changelog

## 3.0 (unreleased)

### Search

- Search uses the native iOS navigation-bar field, with the system keyboard and clear controls.
- Search is available in Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches, and the custom wallpaper catalogue. Existing app pickers and per-app tools use the same field.
- MobileGestalt search finds built-in options, experimental entries, and saved custom entries. Resolution presets can be searched by device name or pixel dimensions.

### Access

- iOS 27.0–27.2.1 (builds 24A/24B) now uses Terminus automatically: ANE kernel read/write issues sandbox tokens for `/` and `/private/var`, giving full file access and covering the MobileGestalt cache without a carrier folder.
- iOS 27.3–27.4 beta 1 and iOS 26 keep the hotd0g/blobswap carrier route and Splork's MobileGestalt cache token.
- Test Access shows the active access method, Terminus status, covered roots, and checks `/Applications` in addition to the protected data paths on the Terminus route.
- Terminus sandbox tokens are cached privately per boot; the first run may download the exact kernelcache. Two unfinished runs disable Terminus until `Documents/.terminus_attempts` is deleted.

### Appearance and Settings

- Settings shows the Samae icon and uses consistent row sizes for Support and App Source. Manual update checks live in **Settings → App Source & Updates**.
- Cards follow the selected theme by default and support a custom color override. Banners default to 20% opacity and have their own opacity control, and resolution preset rows follow the current theme.
- **Settings → What’s New** opens the release highlights, full notes, and earlier releases.

### App lists and local data

- App Badges, App Launch Images, App Sound Files, App Caches, and app pickers share a consistent row layout. App Caches is available under Apps. Scans show inline progress and group results by app data, shared app groups, and extensions. Select a category to see its total or clean its results.
- App Sound Files and App Launch Images scan readable folders first, list matching apps, and let you scan again.
- Backups has a clearer overview and confirmation before deleting saved originals. Settings can schedule a local reset with or without keeping backups.
- Test Access shows a plain-language result. Credits identify Facet as huami1314’s project.
- Transfer Settings and Session Log live in Settings. Session Log also contains the system-log scan and cleanup controls.
- Software Updates has clearer option groups and fields.

### Wallpapers and Studio

- Studio has a new layout for Morph & Depth, Video Wallpaper, and landscape presets.
- The wallpaper file picker accepts videos as well as local `.tendies` and ZIP files. Packs can be queued or saved to Vault. Custom feeds are available in Import, and built-in catalogues are available in Cloud.
- The video loop setting is visible on the Import page. Installed Wallpapers uses a gallery grid. Open a wallpaper to automatically preview its Lock Screen and Home Screen snapshots and save them to Photos.
- PosterBoard App Data Backup automatically scans the configured PosterBoard container and restores saved data after confirmation. Vault supports deleting selected saved packs together.

### Themes

- Passcode Theme and Dialer Theme share a glass keypad editor with matching artwork controls. Tap a key to pick its image and preview it before applying.
- Browse searchable online and saved themes in a grid or list. The repository editor opens when needed, and theme imports and single-app edits have their own sections.

### Wallet Card Face and UIKit

- Use the Wallet artwork editor to crop a photo, add multiline text, adjust its size, color, and position, and export the result as a PNG.
- UIKit shows readable option names and descriptions. The app chooser has search, a global option, and a field for a custom bundle ID.

[Earlier release notes](Sources/Resources/changelog.json)
