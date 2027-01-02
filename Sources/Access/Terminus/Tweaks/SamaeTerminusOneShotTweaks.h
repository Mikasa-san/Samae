//
//  SamaeTerminusOneShotTweaks.h
//

#ifndef SamaeTerminusOneShotTweaksH
#define SamaeTerminusOneShotTweaksH

#import <stdbool.h>
#import <stdint.h>

bool SamaeTerminusTweakDisableAppLibraryInSession(void);
bool SamaeTerminusTweakDisableIconFlyInInSession(void);
bool SamaeTerminusTweakZeroWakeAnimationInSession(void);
bool SamaeTerminusTweakZeroBacklightFadeInSession(void);
bool SamaeTerminusTweakDoubleTapToLockInSession(void);
// Sizes the Home Screen tap catchers to their pages again; run after layout.
bool SamaeTerminusTweakDoubleTapRefitInSession(void);
// Diagnostic, changes nothing: logs per Home Screen page whether the tap
// catcher is still there and whether taps reach it ([LOCKCHECK]).
void SamaeTerminusTweakDoubleTapCheckInSession(const char *when);
// No blue "new" dot next to the names of newly installed or updated apps:
// clears the existing ones (SpringBoard's own clear, which also drops their
// stored state) and makes SBApplication report none until the next respring.
bool SamaeTerminusTweakHideNewAppDotsInSession(void);
// No glass or blur behind the dock's icons, until the next respring. On iOS 27
// the icons sit inside the glass view, so they move to a plain one that takes
// its place; before that the background is a separate view and is hidden.
bool SamaeTerminusTweakHideDockBackgroundInSession(void);
// After that one: a color where the background was. Red, green, blue and
// opacity, 0 to 1; NULL for none.
bool SamaeTerminusTweakColorDockInSession(const double *rgba);
// No page dots on the Home Screen, until the next respring. Only the dots: the
// control around them stays, because the Search button's tap goes through it.
// showSlider keeps the empty slider visible, as SpringBoard does while editing.
bool SamaeTerminusTweakHidePageDotsInSession(bool showSlider);
// No Today View (widgets) page left of the first Home Screen page, until the
// next respring. The Lock Screen's own one stays.
bool SamaeTerminusTweakDisableTodayViewInSession(void);
// The Home Screen pages have moved by one because of it since the last call.
bool SamaeTerminusTweakTodayViewMovedPages(void);
// Going home from an app opened in Spotlight shows the Home Screen, not the
// search again, until the next respring. iPhone only: iPads never return to it.
bool SamaeTerminusTweakNoSpotlightReturnInSession(void);

// Extends the lock-screen idle timer (the short "dim then sleep" countdown
// that is separate from Settings > Auto-Lock) to the given number of seconds.
bool SamaeTerminusTweakExtendLockscreenDurationInSession(long long seconds);

// Reads the currently-configured lock-screen floor (SBMinimumLockscreenIdleTime
// in com.apple.springboard). Returns the seconds value, 0 if unset (stock), or
// -1 on failure. Must run inside SpringBoard via RemoteCall.
long long SamaeTerminusTweakReadLockscreenDurationInSession(void);

// Undo. Every memory write and method swap a tweak makes is journaled with
// the value it replaced, per SpringBoard process and kept across Terminus
// launches, so one tweak can be reverted by itself without a respring. A
// location two tweaks both patched (Zero Wake Animation and Zero Backlight
// Fade share one) is put back only when the last of them is undone.
typedef enum {
    SamaeTerminusTweakAppLibrary = 0,
    SamaeTerminusTweakIconFlyIn,
    SamaeTerminusTweakNewAppDots,
    SamaeTerminusTweakWakeAnimation,
    SamaeTerminusTweakBacklightFade,
    SamaeTerminusTweakDoubleTapLock,
    SamaeTerminusTweakDragCoefficient,
    SamaeTerminusTweakDockBackground,
    SamaeTerminusTweakPageDots,
    SamaeTerminusTweakTodayView,
    SamaeTerminusTweakSpotlightReturn,
    SamaeTerminusTweakCount
} SamaeTerminusTweak;

// Journals the writes and swaps that follow for this tweak (session open).
void SamaeTerminusJournalBegin(SamaeTerminusTweak tweak);
// Records the value at addr (1, 4 or 8 bytes) before it is overwritten with
// newValue. obj/cls, when given, let the undo check the object is still there.
void SamaeTerminusJournalWrite(uint64_t addr, const void *newValue, int size,
                             uint64_t obj, uint64_t cls);
// True when the tweak has changes to put back in a SpringBoard that is still
// running. No kernel access needed.
bool SamaeTerminusTweakUndoPending(SamaeTerminusTweak tweak);
// Puts the tweak's changes back (session open). True when nothing is left.
bool SamaeTerminusTweakUndoInSession(SamaeTerminusTweak tweak);

bool SamaeTerminusOneShotTweaksApplyInSession(bool disableAppLibrary,
                                       bool disableIconFlyIn,
                                       bool zeroWakeAnimation,
                                       bool zeroBacklightFade,
                                       bool doubleTapToLock);

#endif
