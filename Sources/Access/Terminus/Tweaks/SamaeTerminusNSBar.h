//
//  SamaeTerminusNSBar.h
//  NSBar: Network Speed Bar - displays real-time network speed in status bar area
//  Adapted from the upstream status-bar overlay implementation (AGPL-3.0).
//

#ifndef SamaeTerminusNSBarH
#define SamaeTerminusNSBarH

#import <stdbool.h>

typedef enum {
    NSBarPositionTopLeft = 0,
    NSBarPositionBottomLeft = 1,
    NSBarPositionTopRight = 2,
    NSBarPositionBottomRight = 3,
    NSBarPositionCenter = 4
} NSBarPosition;

// transparent: text with a soft shadow instead of the black pill.
bool SamaeTerminusNSBarApplyInSession(NSBarPosition position, bool transparent);
bool SamaeTerminusNSBarStopInSession(void);
void SamaeTerminusNSBarForgetRemoteState(void);

#endif
