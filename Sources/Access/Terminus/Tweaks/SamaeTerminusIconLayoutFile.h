//
//  SamaeTerminusIconLayoutFile.h
//  Samae
//
//  Icon Layout Backup: the saved layout as a file to keep or to move to
//  another device. Works on the files themselves, without SpringBoard.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Whether SpringBoard's folder can be read and written. Blocking: off the main
// thread, as are the two below.
BOOL SamaeTerminusIconLayoutFileReady(void);
// The saved layout, or nil with the reason.
NSData * _Nullable SamaeTerminusIconLayoutFileRead(NSString * _Nullable * _Nullable problem);
// Keeps an imported layout next to the saved one; the next run can restore it.
// It doesn't take the saved one's place, which SpringBoard writes again each
// time an app opens. NO with the reason.
BOOL SamaeTerminusIconLayoutFileImport(NSData *data, NSString * _Nullable * _Nullable problem);
// Why this is not an icon layout, or nil if it is one.
NSString * _Nullable SamaeTerminusIconLayoutDataProblem(NSData *data);

NS_ASSUME_NONNULL_END
