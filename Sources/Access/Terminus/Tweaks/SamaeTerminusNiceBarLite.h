//
//  SamaeTerminusNiceBarLite.h
//  NiceBar Lite: status-bar text slots.
//  Adapted from the upstream status-bar overlay implementation (AGPL-3.0).
//

#ifndef SamaeTerminusNiceBarLiteH
#define SamaeTerminusNiceBarLiteH

#import <stdbool.h>
#import <stdint.h>
#ifdef __OBJC__
#import <Foundation/Foundation.h>
#endif

typedef enum {
    NiceBarLiteSlotTopLeft = 0,
    NiceBarLiteSlotTopRight = 1,
    NiceBarLiteSlotBottomLeft = 2,
    NiceBarLiteSlotBottomRight = 3,
    NiceBarLiteSlotBottomCenter = 4,
    NiceBarLiteSlotCount = 5
} NiceBarLiteSlot;

typedef enum {
    NiceBarLiteContentOff = 0,
    NiceBarLiteContentCustomText = 1,
    NiceBarLiteContentSystem = 2,
    NiceBarLiteContentTimeFormat = 3,
    NiceBarLiteContentWeather = 4
} NiceBarLiteContentKind;

typedef enum {
    NiceBarLiteSystemBatteryTemp = 0,
    NiceBarLiteSystemFreeRAM = 1,
    NiceBarLiteSystemBatteryPercent = 2,
    NiceBarLiteSystemNetworkSpeed = 3,
    NiceBarLiteSystemUptime = 4,
    NiceBarLiteSystemDate = 5,
    NiceBarLiteSystemLunarDate = 6,
    NiceBarLiteSystemTodayTraffic = 7,
    NiceBarLiteSystemCurrentIP = 8,
    NiceBarLiteSystemFreeDisk = 9,
    NiceBarLiteSystemThermalState = 10,
    NiceBarLiteSystemLast = NiceBarLiteSystemThermalState
} NiceBarLiteSystemItem;

typedef struct {
    int kind;
    int systemItem;
    const char *customText;
    const char *timeFormat;
    const char *weatherText;
    const char *systemLanguage;
    // Extra movement for this label, on top of the shared row layout.
    double xOffset;
    double yOffset;
} NiceBarLiteSlotConfig;

typedef struct {
    NiceBarLiteSlotConfig slots[NiceBarLiteSlotCount];
    bool celsius;
    uint32_t updateMask;
    double topSideInsetOffset;
    double bottomSideInsetOffset;
    double topYOffset;
    double bottomYOffset;
    double centerXOffset;
    // Background pill opacity, 0 (fully transparent) to 1 (opaque).
    double backgroundOpacity;
} NiceBarLiteConfig;

bool SamaeTerminusNiceBarLiteApplyInSession(NiceBarLiteConfig config);
bool SamaeTerminusNiceBarLiteStopInSession(void);
void SamaeTerminusNiceBarLiteForgetRemoteState(void);

#ifdef __OBJC__
NSString *SamaeTerminusNiceBarLiteFormatTrafficBytes(uint64_t bytes);
NSString *SamaeTerminusNiceBarLiteTrafficStorePath(void);
NSDictionary<NSString *, NSString *> *SamaeTerminusNiceBarLiteTrafficHistorySnapshot(void);
#endif

#endif /* SamaeTerminusNiceBarLiteH */
