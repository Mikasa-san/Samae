#ifndef terminus_bridge_h
#define terminus_bridge_h

#include <stdbool.h>
#import <Foundation/Foundation.h>

// iOS 27.0 - 27.2.1 path: Terminus (ANE kernel read/write, kernel
// patchfinder) instead of the Darksword exploit.
//
// The bridge is adapted from FilzaJailed27's Terminus integration. It keeps
// the cached sandbox tokens private (Application Support) instead of putting
// them in the user-visible Documents directory. Status and the crash-attempt
// counter remain in Documents for diagnostics/recovery.

// True on builds 24Axxx / 24Bxxx (27.0 through 27.2.1). 27.3 fixed both the
// ANE parser bug and the KASLR disclosure.
bool terminus_os_supported(void);

// Consume the sandbox tokens cached by an earlier run in this boot. Returns
// true when the process can now write outside its container. Cheap: no
// kernel work at all.
bool terminus_consume_cached_tokens(void);

// Full run: kernel read/write, read-write sandbox extension tokens for "/"
// and the data volume, consume them, cache them for the rest of the boot.
// Returns 0 on success.
//
// Only file access is provided on this path. The kernel-write helpers used
// on older systems (apfs_own, sandbox_elevate_to_root) stay off: Terminus'
// non-zero store is not safe on MTE-tagged heap objects.
int terminus_sandbox_escape(void);

// Root paths (typically "/" and "/private/var") whose tokens were consumed by
// the most recent successful cached/full run. Empty before a successful run.
NSArray<NSString *> *terminus_consumed_paths(void);

// Last bridge status line ("OK: ...", "krw_init failed ...", "disabled: ...").
// Empty before a run.
NSString *terminus_last_status(void);

#endif
