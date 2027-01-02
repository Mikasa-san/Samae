// SamaeNativeBundle.h - keeps the embedded runtime's image and resources separate
// from the host app's main executable and bundle.
#ifndef SAMAENATIVE_BUNDLE_H
#define SAMAENATIVE_BUNDLE_H
#import <Foundation/Foundation.h>
#import <mach-o/loader.h>

// The upstream runtime tag embedded in this framework.
#define SAMAENATIVE_RUNTIME_VERSION @"2.6.0"
#ifdef __cplusplus
extern "C" {
#endif
NSBundle *samaeNativeResourceBundle(void);
const struct mach_header_64 *samaeNativeOwnHeader(void);
#ifdef __cplusplus
}
#endif
#endif
