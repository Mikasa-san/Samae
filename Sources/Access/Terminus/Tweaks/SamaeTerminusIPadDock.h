//
//  SamaeTerminusIPadDock.h
//  Terminus
//
//  iPad Dock: SpringBoard's own iPad-style ("floating") Dock with the App
//  Library button, on iPhone. Ported from the upstream iPad Dock implementation (by Banana,
//  AGPL-3.0). In memory for the current SpringBoard session; Clean Up or a
//  respring brings the stock Dock back.
//

#ifndef SamaeTerminusIPadDockH
#define SamaeTerminusIPadDockH

#import <stdbool.h>

// Between the Dock and the bottom of the screen, in points. The least is the
// iPad's own; the iPhone's own Dock is about as far away as the default.
enum { SAMAETERMINUS_IPAD_DOCK_DISTANCE_MIN = 8,
       SAMAETERMINUS_IPAD_DOCK_DISTANCE_MAX = 30,
       SAMAETERMINUS_IPAD_DOCK_DISTANCE_DEFAULT = 16 };

bool SamaeTerminusIPadDockApplyInSession(void);
// Needs an iPad Dock that is set up.
bool SamaeTerminusIPadDockSetDistanceInSession(long points);
// Something to restore: set up in this launch, or a saved session.
bool SamaeTerminusIPadDockHasState(void);
bool SamaeTerminusIPadDockStopInSession(void);
// Sizes and lays out the iPad Dock for its current icons again: SBCustomizer
// changes the Dock's icons (count, apps moved in) after the iPad Dock exists,
// and the iPad Dock keeps the slots it was built with.
bool SamaeTerminusIPadDockRelayoutInSession(void);
void SamaeTerminusIPadDockForgetRemoteState(void);

#endif /* SamaeTerminusIPadDockH */
