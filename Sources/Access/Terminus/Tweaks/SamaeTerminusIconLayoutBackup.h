//
//  SamaeTerminusIconLayoutBackup.h
//  Samae
//
//  Icon Layout Backup: SpringBoard saves the home screen's icon layout to a
//  file of ours each time an app opens or the device locks, also with Samae
//  closed. After a respring or restart nothing saves any more, so the file
//  keeps the layout from before, and the next run can put it back. Derived
//  from Cyanide-terminus beta 11.
//

#ifndef SamaeTerminusIconLayoutBackup_h
#define SamaeTerminusIconLayoutBackup_h

#import <stdbool.h>

// All of these need an open SpringBoard session.

// Whether there is a saved layout to restore.
bool SamaeTerminusIconLayoutBackupHasBackupInSession(void);

// Puts the saved layout back or, with `undo`, the one from before the last
// restore. On false nothing has moved, or the log says what happened.
bool SamaeTerminusIconLayoutBackupRestoreInSession(bool undo);

// Saves the layout as it is now and, from here on, whenever an app opens or
// the device locks.
bool SamaeTerminusIconLayoutBackupSaveAndWatchInSession(void);

// No more saves. The files stay.
bool SamaeTerminusIconLayoutBackupStopInSession(void);

#endif /* SamaeTerminusIconLayoutBackup_h */
