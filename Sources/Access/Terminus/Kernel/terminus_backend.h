//
//  terminus_backend.h
//  Terminus
//
//  Optional iOS 27 ANE kernel R/W backend (Revealer-team/Terminus).
//  This is an alternate exploit path to the the legacy ICMPv6 chain used on
//  iOS 17-26. It is selected only for exact machine/build pairs Terminus has
//  a validated profile for AND whose Terminus offsets have been ported.
//

#ifndef SAMAETERMINUS_BACKEND_H
#define SAMAETERMINUS_BACKEND_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <sys/types.h>

// True when the running machine/build is an iOS 27 target we have both a
// Terminus profile and Terminus offsets for, or an iOS 27 beta (see
// terminus_backend_file_tools_only). Cheap: two sysctls plus a table lookup.
// Used by the version/device gates before the exploit starts.
bool terminus_backend_target_supported(void);
// Admission levels for the run gates and the "Not Supported" screen.
enum {
    TerminusSupportNone = 0,         // blocked
    TerminusSupportExperimental = 1, // manifest profile with a supported plan, opt-in missing
    TerminusSupportSupported = 2,    // allowlist or opted-in experimental
    TerminusSupportBetaFilesOnly = 3, // iOS beta: kernel access and file tools, no tweaks
};
// True when the running pair has an imported or own manifest profile within
// iOS 27.0 to 27.2.1 whose ANE carrier plan is supported, but Terminus's
// allowlist does not list it yet.
bool terminus_backend_experimental_available(void);
// User opt-in (Settings, NSUserDefaults key SamaeTerminusExperimental).
bool terminus_backend_experimental_enabled(void);
void terminus_backend_set_experimental_enabled(bool enabled);
// Manifest identifier behind the experimental offer, e.g. "iphone14,2-24a446".
const char *terminus_backend_experimental_identifier(void);
// True when the experimental profile was imported from ios-offsets-db rather
// than one of Terminus's own profiles.
bool terminus_backend_experimental_imported(void);
int terminus_backend_support_level(void);
// True on an iOS 27.0 to 27.2 beta: kernel access and the tools that change
// files, but no session in another app, because Terminus has no thread and
// memory layout for these builds.
bool terminus_backend_file_tools_only(void);
// Whether the legacy launchd RemoteCall path (helper install, Force Quit/root
// reads) can be used. Never on iOS 27; use the local Duo SpringBoard session.
bool terminus_backend_launchd_remote_call_supported(void);
// Whether the Duo SpringBoard session can open on this phone. Not on A13
// (iPhone 11 family, SE 2): it fails, stalls or panics there.
bool terminus_backend_springboard_session_supported(void);

// Reopens the fast read session after a SpringBoard session closed it. Without
// it every kernel read takes about ten seconds. Takes ~5 s when it has to
// reopen, returns at once otherwise. False: restart before another run.
bool terminus_backend_resume_bulk_reads(void);

// True once krw_init succeeded in this process. Cheap; no kernel round-trip.
bool terminus_backend_is_active(void);

// Authoritative liveness check (one kernel read).
bool terminus_backend_is_ready(void);

// Resolve KASLR and bring up the primitive. Returns 0 on success. The first
// call may cache the KASLR slide and return non-zero, in which case a second
// call finishes initialization (mirrors Terminus's SlideStaged contract).
int terminus_backend_start(void);

// True when nothing but a device restart lets a run work again: an earlier
// bulk session of this boot never closed, or SpringBoard still holds the
// exception handler of an earlier session. Cheap; no kernel access.
bool terminus_backend_needs_restart(void);

// True when the last start attempt failed at KASLR disclosure because it
// found no unambiguous slide. A retry in the same boot is likely to fail the
// same way; the user should restart the device first.
bool terminus_backend_kaslr_restart_required(void);

// True when the next SpringBoard session needs a new Samae process, not a
// device restart: either the in-process worker has exited, or a retained
// handler only needs a reopen. False while a session is open, and when the
// cleanup needs a restart.
bool terminus_backend_needs_reopen(void);

// The last start stopped because this model and iOS build have no confirmed
// kernel plan. Trying again gives the same result.
bool terminus_backend_build_not_ready(void);

// Tear the primitive down and restore the carrier's kernel state. Returns
// true when Terminus reported a clean teardown.
bool terminus_backend_shutdown(void);

// Kernel reads/writes. Return 0 on success, non-zero on failure. These take
// Terminus's process-wide lock internally.
int terminus_backend_read(uint64_t address, void *output, size_t size);
int terminus_backend_write(uint64_t address, const void *input, size_t size);

// Terminus's H12/H18 carriers. The max store requires both 32-bit lanes of the
// qword to be nonzero; the exact store is the only reliable way to write zero.
int terminus_backend_kmax64(uint64_t address, uint64_t value);
int terminus_backend_kwrite64_exact(uint64_t address, uint64_t value);

// Exact-build profile name (e.g. "iphone12,3-24B156"), or NULL.
const char *terminus_backend_profile_name(void);

// Kernel image base and slide as reported by Terminus. `kernelBase` points at
// the com.apple.kernel image header (0x8000 above the container's outer
// MH_FILESET header). On iOS 27 the outer header was not readable at runtime,
// so kexploit_opa334.m uses this address directly after probing it.
uint64_t terminus_backend_kernel_base(void);
uint64_t terminus_backend_kernel_slide(void);

// Runtime addresses of XNU's default IPv4 TTL and IPv6 hop-limit globals for
// the active target. Resolved from the exact kernelcache's sysctl_oid table;
// zero when the lookup was absent or ambiguous.
uint64_t terminus_backend_ip_defttl_address(void);
uint64_t terminus_backend_ip6_defhlim_address(void);

// Runtime address of the kernel's allproc list head for the current Terminus
// profile, or 0 when the profile has no recorded address. Used as the
// Terminus-mode replacement anchor for Terminus's own-proc lookup.
uint64_t terminus_backend_allproc(void);

// Runtime address of the kernel's PID hash descriptor, resolved by the core from
// the exact kernelcache, or 0 when it isn't available (see terminus_proc_lookup.h).
uint64_t terminus_backend_pid_hash_descriptor(void);

// Runtime address of the kernel's `kernproc` global (the allproc sentinel),
// or 0 for profiles without a recorded address. proc_find_by_name uses it to
// walk backward from launchd; SpringBoard is normally one hop away.
uint64_t terminus_backend_kernproc_global(void);

// --- Terminus persistence helper -------------------------------------------
//
// The Terminus ANE carrier cannot be handed to launchd as a fileport the way
// the old ICMPv6 KRW could. Persistence therefore uses a small helper process
// (the app binary in --terminus-helper mode) that owns the ANE/KRW and serves
// the same narrow terminus_backend_* interface over a local socket. The app
// process proxies those calls while a helper is running.
//
// The helper is installed by the app through the existing launchd-root warm
// session and is started as a launchd job. It waits for the app that installed
// it to exit before bringing up the ANE chain, so two Terminus chains never
// overlap in one boot.

bool terminus_backend_is_helper_process(void);
bool terminus_backend_is_helper_client(void);
bool terminus_backend_helper_available(void);
bool terminus_backend_helper_attach(void);
bool terminus_backend_helper_waiting_for_self(void);
const char *terminus_backend_helper_socket_path(void);
bool terminus_backend_helper_process_requested(int argc, char **argv);
int terminus_backend_helper_process_main(int argc, char **argv);

// Implemented in SettingsViewController.m (the launchd-root warm session lives
// there). Installs/loads the launchd job on first use. Returns true when a
// helper is already running or was successfully installed.
bool terminus_backend_install_helper(void);
bool terminus_backend_install_helper_with_handoff(bool handoff);
bool terminus_backend_transition_to_helper(void);

#ifdef __OBJC__
#import <Foundation/Foundation.h>

// Remote/target session (Duo general session) hosted by the helper. The app
// attaches to the helper's target session and proxies target calls/read/write
// through it instead of starting its own SpringBoard target session.
bool terminus_backend_helper_duo_start(pid_t *pid, uint64_t *generation,
                                       NSString **error);
bool terminus_backend_helper_duo_stop(void);
bool terminus_backend_helper_duo_active(void);
bool terminus_backend_helper_duo_pid(pid_t *pid);
bool terminus_backend_helper_duo_generation(uint64_t *generation);
bool terminus_backend_helper_duo_call_name(const char *name,
                                           const uint64_t *args,
                                           uint64_t *result,
                                           NSString **error);
bool terminus_backend_helper_duo_call_address(uint64_t address,
                                              const uint64_t *args,
                                              uint64_t *result,
                                              NSString **error);
bool terminus_backend_helper_duo_read(uint64_t address, void *buffer,
                                      size_t size, NSString **error);
bool terminus_backend_helper_duo_write(uint64_t address, const void *buffer,
                                       size_t size, NSString **error);
#endif

#endif /* SAMAETERMINUS_BACKEND_H */
