//
//  SamaeTerminusCircleIcons.h
//  Samae
//
//  Circle Icons: round, or rounder, app and folder icons: on the home screen, in
//  the Dock, in open folders and in the App Library, each on its own.
//  Applied once; nothing runs afterwards. Derived from Cyanide-terminus Beta 12.
//

#ifndef SamaeTerminusCircleIcons_h
#define SamaeTerminusCircleIcons_h

#import <stdbool.h>

// How round, in percent: 100 is a circle, an icon's usual shape is about 52.
enum { SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN = 60, SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX = 100 };

// Where icons are round. Everywhere else they have their usual shape.
enum {
    SAMAETERMINUS_CIRCLE_ICONS_HOME = 1 << 0,
    SAMAETERMINUS_CIRCLE_ICONS_DOCK = 1 << 1,
    SAMAETERMINUS_CIRCLE_ICONS_FOLDERS = 1 << 2,
    SAMAETERMINUS_CIRCLE_ICONS_LIBRARY = 1 << 3,
    SAMAETERMINUS_CIRCLE_ICONS_EVERYWHERE =
        SAMAETERMINUS_CIRCLE_ICONS_HOME | SAMAETERMINUS_CIRCLE_ICONS_DOCK |
        SAMAETERMINUS_CIRCLE_ICONS_FOLDERS | SAMAETERMINUS_CIRCLE_ICONS_LIBRARY,
};

// Both need an open SpringBoard session.
bool SamaeTerminusCircleIconsApplyInSession(long roundness, unsigned places);
bool SamaeTerminusCircleIconsStopInSession(void);

#endif /* SamaeTerminusCircleIcons_h */
