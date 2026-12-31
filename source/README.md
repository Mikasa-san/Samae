# Samae built-in source

This folder is the source of the JavaScript tweaks bundled with Samae:

- ClearDock
- LabelFade
- NoPageDots
- CameraClick
- Facebook Plus Lite (Facebook)
- YouTube Lite (YouTube)
- X Lite (X)
- TikTok Lite (TikTok)

The package identifiers use the `com.hitori.samae` prefix and the source is named Samae. The JavaScript and
package descriptions come from [JinSB](https://github.com/34306/jinsb) by 34306, used with permission. CameraClick is by
[elixss](https://github.com/elixss/CameraClick) (GPL-3.0). The app tweaks credit their upstream sources in each package.

Rebuild the copy that ships in the app with:

    python3 tools/make_source.py source --inline Sources/Access/SamaeNative/runtime/default_source.json

The built-in source uses the same format as `source_template`.
