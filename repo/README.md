# Samae — App Source

Universal source (AltStore, SideStore, Feather and compatible clients):

    https://raw.githubusercontent.com/Mikasa-san/Samae/main/repo/apps.json

ESign source (legacy flat latest-version metadata):

    https://raw.githubusercontent.com/Mikasa-san/Samae/main/repo/esign.json

Compatibility fallback (same release history as the universal source):

    https://raw.githubusercontent.com/Mikasa-san/Samae/main/repo.json

The source of truth is `repo/apps.json`. Its latest listed release is 2.7.
The other two files are generated from it; they are not separate releases.

For each published release:
1. Upload the actual signed/distributable IPA to the project's GitHub Release.
2. Add a new first entry to the app's `versions` array with the exact version,
   release date, release notes, asset URL, byte size, and supported OS versions.
3. From the repository root, run `python3 repo/generate_sources.py`.
4. Commit the three JSON files together. Verify the raw URLs and adding each
   source in the appropriate signing client.

Do not advertise an unreleased IPA or guess its byte size. The generated source
files require publishing to GitHub before they can be opened in signing clients.
