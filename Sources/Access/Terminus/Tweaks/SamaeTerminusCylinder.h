// SPDX-License-Identifier: AGPL-3.0-only
//
//  Adapted for Samae from the Cylinder implementation in
//  https://github.com/vishalvinjapuri/ios-cylinder by vishalvinjapuri,
//  itself adapted from Cyanide. The Cylinder effect scripts and Lua runtime
//  are MIT-licensed; see Cylinder/LICENSE-Cylinder and Cylinder/LICENSE-Lua.
//

//
//  SamaeTerminusCylinder.h
//  Samae
//
//  Cylinder: the home screen's pages move in 3D while you swipe. Applied once;
//  it then runs in SpringBoard by itself, with no code of ours there, until it
//  is turned off or SpringBoard restarts.
//

#ifndef SamaeTerminusCylinder_h
#define SamaeTerminusCylinder_h

#import <Foundation/Foundation.h>
#import <stdbool.h>
#import "SamaeTerminusCylinderRecorder.h"

// The setting is one effect's name (see cyl_all_effects), or several, one per
// line, to combine them. This is how to show it.
NSString *SamaeTerminusCylinderEffectSummary(NSString *setting);

// Both need an open SpringBoard session.
bool SamaeTerminusCylinderApplyInSession(NSString *setting);
bool SamaeTerminusCylinderStopInSession(void);
// The inner home screen of an iPhone Duo turns with the phone, and has other places
// for its icons then. After a turn, this makes the effect that is on for the new
// orientation too and leaves the other one's. Does nothing if both have it.
bool SamaeTerminusCylinderFitTurnedInSession(void);
bool SamaeTerminusCylinderMayTurn(void);      // whether there is any need to call that
void SamaeTerminusCylinderForgetRemoteState(void);

#endif /* SamaeTerminusCylinder_h */
