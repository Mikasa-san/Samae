//
//  SamaeTerminusCircleIcons.h
//  Samae
//
//  Circle Icons: round, or rounder, app and folder icons on the home screen and in the Dock.
//  Applied once; nothing runs afterwards. Derived from Cyanide-terminus beta 11.
//

#ifndef SamaeTerminusCircleIcons_h
#define SamaeTerminusCircleIcons_h

#import <stdbool.h>

// How round, in percent: 100 is a circle, an icon's usual shape is about 52.
enum { SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN = 60, SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX = 100 };

// Both need an open SpringBoard session.
bool SamaeTerminusCircleIconsApplyInSession(long roundness);
bool SamaeTerminusCircleIconsStopInSession(void);

#endif /* SamaeTerminusCircleIcons_h */
