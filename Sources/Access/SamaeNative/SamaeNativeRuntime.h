// SamaeNativeRuntime.h - facade for the embedded JinSB 2.1.2 native runtime.
#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN

/// Builds the runtime's log, tweak and source tabs. The returned controller is retained
/// by the caller; the runtime itself is process-scoped.
FOUNDATION_EXPORT UIViewController *SamaeNativeRuntimeCreateViewController(void);

/// Browsing-only source list. Add/remove is handled by Samae's Settings >
/// Sources screen, so this controller hides its add button and swipe actions.
/// The optional block runs when the caller's Close button is tapped; the
/// returned navigation controller is retained by the caller.
FOUNDATION_EXPORT UIViewController *SamaeNativeRuntimeCreateSourcesBrowserViewController(
    void (^ _Nullable onClose)(void));

/// YES once the native runtime has installed its SpringBoard hook channel.
FOUNDATION_EXPORT BOOL SamaeNativeRuntimeReady(void);

/// Loads the settings copy. Safe to call more than once.
FOUNDATION_EXPORT void SamaeNativeRuntimePrepare(void);

/// Removes the hook gate on app termination. The process exit releases the
/// hook channel; the dead-man timer is the fallback for a force quit.
FOUNDATION_EXPORT void SamaeNativeRuntimeApplicationWillTerminate(void);

NS_ASSUME_NONNULL_END
