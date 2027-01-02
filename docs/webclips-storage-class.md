# WebClips storage class and the Terminus route

Device: iPhone19,4, iOS 27.2.1, build 24B91034, Samae 3.0.2 on the Terminus
route. The same failure was reported on an iPhone 18 Pro Max on iOS 27.2.1.

These notes record why Icon Themes failed with "Operation not permitted" on
the Terminus route and why WebClips access goes through the helper service.
They are research notes, not a warranty that a future iOS build behaves the
same way.

## Symptom

```text
[terminus] OK: cached sandbox tokens consumed
[icons] granted /private/var/mobile/Library/WebClips
[icons] WebClips stat: uid=501 gid=501 mode=755 flags=0x0
[icons] Failed: com.apple.AppStore · mkdir /private/var/mobile/Library/WebClips/<id>.webclip: Operation not permitted
```

`mkdir` returns EPERM (errno 1) with euid 501. The directory is owned by
uid 501, mode 755, no file flags, so Unix permissions are not the cause.
Test Access passes and Safari's Add to Home Screen still works.

## Cause

The sandbox kext maps `~/Library/WebClips` to a storage class named
`WebClips`. Its string table carries the class together with the
entitlements that open it:

```text
WebClips
com.apple.rootless.storage.WebClips
com.apple.private.WebClips.read-write
com.apple.private.security.storage.WebClips
```

| Kernelcache | Build | `WebClips` storage class |
| --- | --- | --- |
| iPhone17,2, iOS 18.5 | 22F76 | Present |
| iPhone17,2, iOS 26.1 | 23B85 | Present |
| iPhone17,2, iOS 27.0 | 24A437 | Present |
| iPhone19,4, iOS 27.2.1 | 24B91034 | Present |

The check is `strings` on the decompressed kernelcache, for example
`ipsw download ipsw --device iPhone19,4 --build 24B91034 --kernel` followed by
`strings -a kernelcache.release.iPhone19,4 | grep WebClips`.

So the protection is not new in iOS 27. What changed in Samae 3.0 is the
route. Terminus issues `com.apple.app-sandbox.read-write` tokens for `/` and
`/private/var` from inside the app. They cover WebClips by path prefix, and
`Hotd0g.grant` therefore returned early for it, but a token this process
issued to itself does not open a storage class the process has no entitlement
for.

Icon Themes was written against the hotd0g route, where the helper service
issues the extension for the WebClips path itself. That is the reason
`IconThemeStore.apply` grants WebClips directly before `mkdir` instead of
relying on the `Library` lease. That a helper-issued extension opens the
class is inferred from this history; the kernel side was not reversed.

## Change

- `Hotd0g.grant`, `readOptional` and `write` send storage-class paths to the
  helper service while Terminus is active, instead of returning on token
  coverage. The grant is cached per path for the process; a refusal is
  remembered for 20 seconds so a batch does not wait once per icon.
- Carrier discovery has a variant without the broad-token and Terminus
  shortcuts, because the helper grant needs a carrier even on the Terminus
  route. If none is found, the error says so and the Settings access row
  opens the On My iPhone folder picker.
- `IconThemeStore` renews the grant and retries once when creating the clip
  directory or its files is refused with EPERM or EACCES, and logs the route.

Other paths keep the Terminus fast path unchanged.

## Update in 3.8.2

The signed app now declares both WebClips capabilities. `Hotd0g` asks
`SecTaskCopyValueForEntitlement` before routing a storage-class path to the
helper, so a build that keeps the entitlements writes WebClips directly and
never touches the VoiceShortcuts XPC service. An unsandboxed build does the
same.

When the signing method strips those private entitlements — for example a
profile whose application identifier belongs to another app — Terminus root
tokens still do not open WebClips. For that case Icon Themes now defaults to
the existing Terminus real-app-icon engine (`Assets.car` through the kernel
file backend) instead of calling the helper. The record stores which engine
was used, so Restore follows the same route. A switch in Icon Themes turns
the real-icon engine off and restores the older WebClips behavior; WebClips
will then require a working helper grant or a carrier.

Implications:

- Terminus real-icon mode replaces the app's actual icon. It does not create
  a separate WebClip, so Hide labels and Hide original do not apply.
- Apps whose icons are loose PNGs rather than renditions inside `Assets.car`
  cannot use real-icon mode.
- Existing WebClip icon records are never silently converted. Restore the
  WebClip first, then apply the Terminus real icon.
- Other WebClips-based tools (for example Shortcut Options and Home Screen
  WebClip labels) still require either the signed WebClips entitlements or a
  working helper grant. A Terminus token alone is not sufficient.

## Update in 3.9.11: non-Terminus iOS 26 and 27.3+

On versions without Terminus, Icon Themes cannot use the real-app-icon engine.
It stays on the WebClips route. If the hotd0g helper returns an interrupted or
invalidated XPC connection (the `blobswap: ...; hotd0g: ...` grant error), the
saved carrier bookmark may outlive the FileProvider identifier it was created
for. `Hotd0g.refreshCarrierForHelper()` removes and recreates the visible
`Samae.carrier` file in the app's Documents, retries discovery up to five times
while iOS indexes it, clears the storage-class refusal cache, and retries the
grant once. The previous bookmark is restored when recovery fails, and a
20-second cooldown prevents a large icon batch from repeating the refresh for
every icon. If recovery still fails, the error asks for an On My iPhone carrier
folder and a signing profile whose application identifier matches the bundle
ID.
