# Sileo repositories and `.deb` packages

Samae can read theme and font packages from a Sileo repository or a local
`.deb` file. It does not install arbitrary tweaks and it does not run package
maintainer scripts.

## Adding a repository

Open **Settings → Sources** and tap **Add Source**, then choose **Themes and
fonts (.deb)**. The same repository list is available from the Sileo browsers:

- **Icon Themes → SnowBoard Lite → Sileo Repositories & .deb**
- **Icon Themes → Browse Sileo theme packages**
- **Font Overwrite → Browse Sileo Font Repositories** or **Import Local Fonts**
  for a local `.deb`

Enter the repository root, for example `https://siieo.github.io/`. The
`siieo.github.io` repository is always included. The Sileo browsers keep their
**Manage Sources** link, which opens the same Sources screen; they no longer
have a separate add or swipe-to-delete repository control. A repository list
and the downloaded-package records are saved in the app's defaults.

Samae reads the repository's `Packages` index, trying xz, gzip, bzip2, lzma and
then the uncompressed file. Only packages whose Section is a theme or font
section are shown. Repository URLs must use HTTP or HTTPS.

## Theme packages

Icon Themes contains SnowBoard Lite, and both use the same browser. A theme package can
contain one `.theme` folder or several variants (FelicityPro, for example,
contains six). Samae extracts every one of them:

- `Library/Themes/<name>.theme/…`
- rootless `var/jb/Library/Themes/<name>.theme/…`
- `.theme` folders stored elsewhere in the package
- folders that contain an `IconBundles` directory without a `.theme` suffix

Extracted themes are saved to `On My iPhone > Samae > Themes`. SnowBoard Lite
lists them under **Saved Themes**, where they can be opened again or deleted.
Icon Themes can apply the selected theme immediately. The native **Themes**
tweak reads the same folder, so a downloaded theme is also available there
after the app reloads its tweak list.

## Font packages

Font Overwrite accepts local `.deb` files in its local import picker, and its
**Browse Sileo Font Repositories** button opens the same package browser used by
themes. Font files with `.ttf`, `.ttc`, `.otf` and `.otc` extensions are
extracted from any directory in the package and added to the persistent local
font library. That is the same library used by the regular font import flow, so
they can be previewed and applied to Regular, Chinese, Mono, Italic or Emoji.

## What is saved

| Content | Location |
| --- | --- |
| Original `.deb` files | `Documents/Samae/Packages/<repository>/` |
| Local `.deb` files | `Documents/Samae/Packages/Local/` |
| Extracted themes | `Documents/Themes/<name>.theme/` |
| Imported fonts | `Documents/CustomFonts/` |
| Repository list and package records | App preferences (`UserDefaults`) |

Downloaded packages appear in **Saved Packages** in the browser. Opening a saved
package reuses the cached `.deb`, so it works offline. Swipe to delete a saved
download; this removes the cached `.deb` and its record, but does not remove
already-extracted themes or fonts.

## Format support and safety

- Debian `ar` archives with `debian-binary`, `control.tar.*` and `data.tar.*`
  members.
- xz, gzip, bzip2 and lzma compressed tar members are supported.
- zstd-compressed package members are rejected with a specific error.
  The sample Nezuko repository uses xz; the supplied FelicityPro package uses
  gzip.
- Repository downloads are checked against the `Size` field and the SHA-256 or
  MD5 checksum from the package index when present.
- Archive paths containing `..` are rejected. Only regular files are written;
  symlinks are not followed. Extraction is limited in uploaded and expanded
  size.
- A `.deb` may contain a `preinst`, `postinst` or other maintainer script.
  Samae never executes these scripts. Only `.theme` folders and font files are
  extracted.

## Validation

The path was checked on a physical iPhone 11 running iOS 27.0.1 (24A446):

- `https://siieo.github.io/` returned 240 packages, including 25 theme packages
  and 42 font packages.
- Stacks downloaded and extracted `Stacks.theme`; Icon Themes recognized 124
  bundle-ID icons in it.
- Galaxy Font downloaded and extracted `ADTTime.ttc`, which was imported into
  Font Overwrite's local font library.
- A local FelicityPro `.deb` extracted six themes.
- Three saved-package records were still present after a fresh launch, along
  with the repository list and themes on disk.

The packages in these tests use xz or gzip. Test additional repositories and
packages on your own device before relying on them.
