// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusTweaks.h
//  Samae
//
//  Small, on-demand Terminus actions used by the Terminus-only tool sections.
//  Actions reuse the live Terminus backend and open Terminus's SpringBoard
//  session for that action: the Duo general session on current targets, or the
//  legacy RemoteCall session on the A13/39-bit route. The Duo session is
//  released as soon as the action finishes; keeping it open freezes SpringBoard
//  because it holds SpringBoard's main thread.

#import <Foundation/Foundation.h>
#import <sys/types.h>
#import "Tweaks/SamaeTerminusCircleIcons.h"

NS_ASSUME_NONNULL_BEGIN

/// Applies a dock icon count (5 for the 5 App Dock tool) through SpringBoard
/// RemoteCall. Returns NO and fills `error` on failure.
FOUNDATION_EXPORT BOOL SamaeTerminusSetDockIcons(NSInteger count,
                                                 NSString * _Nullable * _Nullable error);

/// Hides Home Screen icon labels through SpringBoard RemoteCall.
FOUNDATION_EXPORT BOOL SamaeTerminusHideIconLabels(
    NSString * _Nullable * _Nullable error);

/// Replaces a read-only system file through its vnode-backed mapping. Used by
/// Font Overwrite; the target file must exist and be at least as large as
/// `data`. Returns NO and fills `error` on failure.
FOUNDATION_EXPORT BOOL SamaeTerminusOverwriteFile(
    NSString *path, NSData *data,
    NSString * _Nullable * _Nullable error);

/// Sets uid/gid on a file through its APFS fsnode. Used only as a fallback
/// when a sideloaded app bundle is not writable as the current user.
FOUNDATION_EXPORT BOOL SamaeTerminusSetFileOwner(
    NSString *path, uid_t uid, gid_t gid,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusGrantPath(
    NSString *path, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusSetFileMode(
    NSString *path, mode_t mode, NSString * _Nullable * _Nullable error);

/// Atomically replaces launchd's disabled.plist with an XML property list.
/// Requires a live Terminus kernel session. Only entries in `changedEntries`
/// are verified after the rename; their values are the expected values, or
/// NSNull when the key was removed. The original owner, mode and protection
/// class are preserved. A successful write may still set `warningOut` when
/// launchd's folder mode could not be restored.
FOUNDATION_EXPORT BOOL SamaeTerminusWriteDaemonPlist(
    NSDictionary<NSString *, id> *plist,
    NSDictionary<NSString *, id> *changedEntries,
    NSString * _Nullable * _Nullable warningOut,
    NSString * _Nullable * _Nullable errorOut);

/// True when a previous write could not narrow launchd's folder again. Call
/// SamaeTerminusRetryPendingDaemonDirRestore once kernel access returns.
FOUNDATION_EXPORT BOOL SamaeTerminusDaemonDirRestorePending(void);
FOUNDATION_EXPORT BOOL SamaeTerminusRetryPendingDaemonDirRestore(
    NSString * _Nullable * _Nullable error);

/// Additional Terminus SpringBoard RemoteCall actions. These reuse the live
/// Terminus backend and open a SpringBoard session for the action, releasing it
/// when the action finishes. A later tweak opens its own session; the Duo
/// worker keeps serving them until this app process exits.
FOUNDATION_EXPORT BOOL SamaeTerminusSetStatusBarTimeFormat(
    NSString *format, NSString * _Nullable * _Nullable error);
/// Same as above, with an opt-in one-second SpringBoard timer when the format
/// contains seconds. Leave `liveSeconds` off for the low-power minute update.
FOUNDATION_EXPORT BOOL SamaeTerminusSetStatusBarTimeFormatLive(
    NSString *format, BOOL liveSeconds, NSString * _Nullable * _Nullable error);
/// Publishes StatusBarOverrides.archive to SpringBoard's status-bar-overrides
/// publisher, or clears it when `archivePath` is nil/empty. This uses the
/// already-running SpringBoard process and is only available on Terminus.
FOUNDATION_EXPORT BOOL SamaeTerminusPublishStatusBarLiveArchive(
    NSString * _Nullable archivePath, NSString * _Nullable * _Nullable error);
/// Publishes archive bytes that Samae already built. This variant does not ask
/// SpringBoard to read the file again, so it cannot race SpringBoard's own
/// StatusBarOverrides.archive writer. `archiveData` must be non-empty; pass a
/// nil archivePath to the function above to clear the live domain.
FOUNDATION_EXPORT BOOL SamaeTerminusPublishStatusBarLiveArchiveData(
    NSData *archiveData, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusSetHomeScreenGrid(
    NSInteger columns, NSInteger rows, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusEnableUpsideDown(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusEnableDebugOverlay(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT NSInteger SamaeTerminusGetPerformanceHUD(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusSetPerformanceHUD(
    NSInteger selection, NSString * _Nullable * _Nullable error);

/// Terminus SpringBoard tweaks driven through a per-action Terminus SpringBoard
/// session (Duo on current targets, legacy RemoteCall on A13).
FOUNDATION_EXPORT BOOL SamaeTerminusApplySBCustomizer(
    NSInteger dockIcons, NSInteger columns, NSInteger rows, BOOL hideLabels,
    BOOL arrangePages, NSInteger firstPageIcons, NSInteger otherPageIcons,
    BOOL autoDockApp, NSString * _Nullable dockAppBundleID,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyAppSwitcherGrid(
    BOOL enable, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyFloatingDock(
    BOOL enable, NSString * _Nullable * _Nullable error);
/// iPad Dock plus its recent-apps/App Library options in one SpringBoard
/// session. optionsEnabled applies the options after the Dock is built.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyFloatingDockWithOptions(
    BOOL enable, long recentsCount, BOOL showRecents, BOOL showLibrary,
    BOOL optionsEnabled, NSString * _Nullable * _Nullable error);
/// Sets the iPad Dock's distance from the bottom of the screen, in points.
/// The Dock must already be set up in the current SpringBoard session.
FOUNDATION_EXPORT BOOL SamaeTerminusSetIPadDockDistance(
    long points, NSString * _Nullable * _Nullable error);
/// Applies or stops the recent-apps options without rebuilding the Dock.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyDockRecents(
    long recentsCount, BOOL showRecents, BOOL showLibrary,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopDockRecents(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyLockedPreviews(
    BOOL enable, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyStatBar(
    BOOL celsius, BOOL showNetwork, BOOL showCPU, BOOL showLabels,
    BOOL networkOnly, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopStatBar(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyNSBar(
    NSInteger position, BOOL transparent, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopNSBar(
    NSString * _Nullable * _Nullable error);

/// Personal Hotspot TTL: XNU's default IPv4 TTL (ip_defttl) and IPv6 Hop
/// Limit (ip6_defhlim). The addresses come from the exact kernelcache's
/// sysctl table; zero when it could not identify both unambiguously.
FOUNDATION_EXPORT BOOL SamaeTerminusHotspotTTLResolved(void);
FOUNDATION_EXPORT BOOL SamaeTerminusHotspotTTLRead(
    int32_t * _Nullable ttl, int32_t * _Nullable hopLimit);
/// Sets both to target (1 to 255), then reads both back. The out values
/// report what was read back even when the write is incomplete.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyHotspotTTL(
    int32_t target, int32_t * _Nullable ttlOut, int32_t * _Nullable hopLimitOut,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyHideHomeBar(
    BOOL enable, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusApplyNiceBarLiteDefault(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopNiceBarLite(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusEnableJIT(
    NSString *bundleID, NSString * _Nullable * _Nullable error);

/// Lifts CarPlay's "Siri is off" lock-out for the current CarPlay connection.
/// CarPlay must be connected; it has to be applied again for each connection.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyCarPlayWithoutSiri(
    NSString * _Nullable * _Nullable error);

/// Sets thermalmonitord's thermal simulation level: off, nominal, light,
/// moderate or heavy. The setting lasts until thermalmonitord restarts.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyPowercuff(
    NSString *level, NSString * _Nullable * _Nullable error);
/// CarPlay and Powercuff target another process. They use named Duo sessions
/// where available, or the A13 legacy named-process path.
FOUNDATION_EXPORT BOOL SamaeTerminusNamedProcessSessionsSupported(void);

/// Applies carrier display-name rules. Pass an empty array to restore the
/// network's real names. Rules are keyed by the carrier's own name, not slot.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyCarrierAlias(
    NSArray<NSDictionary<NSString *, NSString *> *> *rules,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopCarrierAlias(
    NSString * _Nullable * _Nullable error);
/// Carrier names observed by the last apply, for the rule editor.
FOUNDATION_EXPORT NSArray<NSString *> *SamaeTerminusCarrierAliasSeenCarriers(void);
FOUNDATION_EXPORT NSArray<NSDictionary<NSString *, NSString *> *> *
    SamaeTerminusCleanedCarrierAliasRules(
        NSArray<NSDictionary<NSString *, NSString *> *> *rules);

/// Enables FastLockX Lite's SpringBoard-side Face ID retry pulse and unlock
/// request timers. It stays active until disabled or SpringBoard restarts.
FOUNDATION_EXPORT BOOL SamaeTerminusEnableFastLockX(
    BOOL diagnosticLogging, double retryIntervalSeconds,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusDisableFastLockX(
    NSString * _Nullable * _Nullable error);
/// Reports whether the Lock Screen classes and unlock selectors are available.
FOUNDATION_EXPORT BOOL SamaeTerminusProbeFastLockX(
    NSString * _Nullable * _Nullable error);
/// Runs one pulse/unlock attempt without arming Always On timers.
FOUNDATION_EXPORT BOOL SamaeTerminusTestFastLockX(
    BOOL diagnosticLogging, double retryIntervalSeconds,
    NSString * _Nullable * _Nullable error);

/// All Cylinder effects available in this build, in picker order.
FOUNDATION_EXPORT NSArray<NSString *> *SamaeTerminusCylinderEffectNames(void);
FOUNDATION_EXPORT NSString *SamaeTerminusCylinderAuthorForEffect(NSString *effect);
/// Bakes and installs one effect (or a newline-separated combination) on the
/// Home Screen. It persists in SpringBoard until removed or SpringBoard
/// restarts. Opens a SpringBoard session for the action.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyCylinder(
    NSString *effect, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopCylinder(
    NSString * _Nullable * _Nullable error);

/// Applies a SnowBoard-style theme from a folder of PNG icons named by bundle
/// identifier (common icon names and aliases are resolved) by subclassing
/// SpringBoard's icon objects in memory. Every app with a matching icon is
/// covered, including Phone and Settings. One SpringBoard session; a respring
/// restores the stock icons. When `hideLabels` is true the theme's HideLabels
/// option is applied in that same session.
FOUNDATION_EXPORT BOOL SamaeTerminusApplySnowBoardTheme(
    NSString *folderPath, BOOL hideLabels,
    NSString * _Nullable * _Nullable error);
/// Gives every icon its stock image back.
FOUNDATION_EXPORT BOOL SamaeTerminusRestoreStockIcons(
    NSString * _Nullable * _Nullable error);

/// Keeps one SpringBoard Duo session open and refreshes the selected live
/// overlays every second. Available only on the local Duo engine with the
/// main-run-loop pump. Stopping uses up this launch's session.
FOUNDATION_EXPORT BOOL SamaeTerminusLiveTweaksSupported(void);
FOUNDATION_EXPORT BOOL SamaeTerminusLiveTweaksActive(void);
FOUNDATION_EXPORT BOOL SamaeTerminusLiveTweaksHealthy(void);
FOUNDATION_EXPORT BOOL SamaeTerminusStartLiveTweaks(
    BOOL statBar, BOOL statCelsius, BOOL statNetwork, BOOL statCPU,
    BOOL statLabels, BOOL statNetworkOnly,
    BOOL nsBar, NSInteger nsBarPosition, BOOL nsBarTransparent, BOOL niceBar,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT void SamaeTerminusStopLiveTweaks(void);

/// Applies Samae's one-shot SpringBoard tweaks in a single SpringBoard session.
/// Tweak selections that are off are put back when they still hold a journal
/// entry, so the toggles behave like a selection rather than an accumulation.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyOneShotTweaks(
    BOOL disableAppLibrary, BOOL disableIconFlyIn, BOOL hideNewAppDots,
    BOOL zeroWakeAnimation, BOOL zeroBacklightFade, BOOL doubleTapToLock,
    BOOL hideDockBackground, BOOL dockColorEnabled,
    double dockColorRed, double dockColorGreen, double dockColorBlue,
    double dockColorAlpha,
    BOOL hidePageDots, BOOL hidePageDotsEmpty,
    BOOL disableTodayView, BOOL spotlightDismiss,
    BOOL circleIconsEnabled, long circleIconsRoundness,
    unsigned circleIconsPlaces,
    BOOL dragCoefficientEnabled, double dragCoefficient,
    NSString * _Nullable * _Nullable error);

/// Rounds icons in the selected places, in a SpringBoard session. Roundness is
/// 60 to 100 percent; 100 is a full circle. `places` is a mask of
/// SAMAETERMINUS_CIRCLE_ICONS_HOME/DOCK/FOLDERS/LIBRARY.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyCircleIcons(
    long roundness, unsigned places, NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusStopCircleIcons(
    NSString * _Nullable * _Nullable error);

/// Icon Layout Backup. Save and watch installs SpringBoard's own layout saver;
/// the saved layout can then be restored after a respring or restart.
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupSaveAndWatch(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupRestore(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupRestorePrevious(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupRestoreImported(
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupStop(
    NSString * _Nullable * _Nullable error);
// Export/import the saved layout as a file, outside SpringBoard.
FOUNDATION_EXPORT NSData * _Nullable SamaeTerminusIconLayoutBackupRead(
    NSString * _Nullable * _Nullable problem);
FOUNDATION_EXPORT BOOL SamaeTerminusIconLayoutBackupImport(
    NSData *data, NSString * _Nullable * _Nullable problem);

/// Undoes every one-shot tweak that still has a journal entry in SpringBoard.
FOUNDATION_EXPORT BOOL SamaeTerminusUndoOneShotTweaks(
    NSString * _Nullable * _Nullable error);

/// Applies or restores Home Layout Extras (padding and icon scale) in one
/// SpringBoard session. Scale values are fractions: 1.0 is the stock size.
FOUNDATION_EXPORT BOOL SamaeTerminusApplyLayoutExtras(
    double homeExtraLeft, double homeExtraRight,
    double homeExtraTop, double homeExtraBottom,
    double dockExtraLeft, double dockExtraRight,
    double homeScale, double dockScale,
    double homeBadgeScale, double dockBadgeScale,
    NSString * _Nullable * _Nullable error);
FOUNDATION_EXPORT BOOL SamaeTerminusRestoreLayoutExtras(
    NSString * _Nullable * _Nullable error);

/// Reads the device type and screen scale used by Home Layout Extras. Call on
/// the main thread before applying the layout.
FOUNDATION_EXPORT void SamaeTerminusPrepareLayoutExtras(void);

/// True while this process has a live Terminus kernel/ANE session or a
/// SpringBoard RemoteCall session that depends on it.
FOUNDATION_EXPORT BOOL SamaeTerminusKernelSessionActive(void);
/// True when another SpringBoard or target-process session can be opened in
/// this app process. The Duo route usually allows it; the A13 Legacy route
/// allows only one session per launch, so the UI can tell the user to reopen.
FOUNDATION_EXPORT BOOL SamaeTerminusSessionReuseSupported(void);

/// Stop SpringBoard's Terminus session and release the ANE/KRW socket carrier.
/// The socket queue must be restored before iOS suspends or terminates Samae,
/// otherwise the kernel can panic in sbflush (uipc_socket2.c).
FOUNDATION_EXPORT void SamaeTerminusReleaseKernelSession(void);

NS_ASSUME_NONNULL_END
