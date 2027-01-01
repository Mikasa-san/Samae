//
//  SamaeTerminusDockRecents.h
//  Samae
//
//  Options of the iPad Dock tweak: how many recent apps it shows, and whether
//  it shows them and the App Library button at all. Derived from
//  Cyanide-terminus beta 11.
//

#ifndef SamaeTerminusDockRecents_h
#define SamaeTerminusDockRecents_h

#import <stdbool.h>

enum {
    SAMAETERMINUS_DOCK_RECENTS_MIN = 1,
    SAMAETERMINUS_DOCK_RECENTS_MAX = 8,
    SAMAETERMINUS_DOCK_RECENTS_DEFAULT = 3
};

// Both need an open SpringBoard session. Apply fails when there is no
// iPad-style Dock.
bool SamaeTerminusDockRecentsApplyInSession(long count, bool showRecents, bool showLibrary);
bool SamaeTerminusDockRecentsStopInSession(void);
// The two switches are SpringBoard preferences and outlive a respring: true
// while one of them still has to be put back.
bool SamaeTerminusDockRecentsHasState(void);

#endif /* SamaeTerminusDockRecents_h */
