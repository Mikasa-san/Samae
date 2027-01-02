// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusTweaks.m
//  Samae
//
//  Terminus-only actions on Terminus's Terminus engine. SpringBoard actions
//  use Terminus's Duo general session on current targets (legacy RemoteCall on
//  the A13 route), releasing the session after the action so SpringBoard's main
//  thread is not left held. Files use Terminus's APFS helpers.

#import "SamaeTerminusTweaks.h"
#import "SamaeTerminusBridge.h"
#import <UIKit/UIKit.h>

#import "Kernel/terminus_backend.h"
#import "Kernel/terminus_a13_legacy.h"
#import "Kernel/terminus_duo_selftest.h"
#import "Kernel/offsets.h"
#import "Kernel/kutils.h"
#import "Kernel/terminus_sbx.h"
#import "Kernel/kexploit_opa334.h"
#import "TaskRop/VM.h"
#import "Tweaks/SamaeTerminusRemoteCallShim.h"
#import "Tweaks/SamaeTerminusSpringBoardActions.h"
#import "Tweaks/SamaeTerminusSBCustomizer.h"
#import "Tweaks/SamaeTerminusAppSwitcherGrid.h"
#import "Tweaks/SamaeTerminusIPadDock.h"
#import "Tweaks/SamaeTerminusDockRecents.h"
#import "Tweaks/SamaeTerminusLockedPreviews.h"
#import "Tweaks/SamaeTerminusStatBar.h"
#import "Tweaks/SamaeTerminusNSBar.h"
#import "Tweaks/SamaeTerminusHideHomeBar.h"
#import "Tweaks/SamaeTerminusNiceBarLite.h"
#import "Tweaks/SamaeTerminusRemoteObjC.h"
#import "Tweaks/SamaeTerminusOneShotTweaks.h"
#import "Tweaks/SamaeTerminusLayoutExtras.h"
#import "Tweaks/SamaeTerminusDragCoefficient.h"
#import "Tweaks/SamaeTerminusCarPlaySiri.h"
#import "Tweaks/SamaeTerminusPowercuff.h"
#import "Tweaks/SamaeTerminusCarrierAlias.h"
#import "Tweaks/SamaeTerminusFastLockX.h"
#import "Tweaks/SamaeTerminusCylinder.h"
#import "Tweaks/SamaeTerminusIconThemer.h"
#import "Tweaks/SamaeTerminusCircleIcons.h"
#import "Tweaks/SamaeTerminusIconLayoutBackup.h"
#import "Tweaks/SamaeTerminusIconLayoutFile.h"
#import "SamaeTerminusAppDecrypt.h"

#import <fcntl.h>
#import <mach/mach.h>
#import <errno.h>
#import <string.h>
#import <sys/mman.h>
#import <sys/stat.h>
#import <sys/clonefile.h>
#import <unistd.h>
#import <pthread.h>
#import <stdatomic.h>

static const uint64_t kEntryFlagsOffset = 0x38;
static const uint32_t kEntryProtMask = 0x70;
static const uint32_t kEntryMaxProtMask = 0xf00;
static const uint32_t kVMProtRead = 0x1;
static const uint32_t kVMProtWrite = 0x2;

static NSRecursiveLock *TweakLock(void) {
    static NSRecursiveLock *lock;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        lock = [NSRecursiveLock new];
        lock.name = @"Samae.TerminusTweaks";
    });
    return lock;
}

static _Atomic(int) gSamaeLiveActive = 0;
static _Atomic(int) gSamaeLiveStop = 0;
static _Atomic(int) gSamaeLiveFailed = 0;
static _Atomic(int) gSamaeLiveThreadRunning = 0;
static _Atomic(int) gSamaeLiveThreadStarted = 0;
static pthread_t gSamaeLiveThread;
static BOOL gSamaeLiveStatBar = NO;
static BOOL gSamaeLiveStatCelsius = NO;
static BOOL gSamaeLiveStatNetwork = NO;
static BOOL gSamaeLiveStatCPU = NO;
static BOOL gSamaeLiveStatLabels = NO;
static BOOL gSamaeLiveStatNetworkOnly = NO;
static BOOL gSamaeLiveNSBar = NO;
static NSInteger gSamaeLiveNSBarPosition = 0;
static BOOL gSamaeLiveNSBarTransparent = NO;
static BOOL gSamaeLiveNiceBar = NO;

static void SetError(NSString **error, NSString *message) {
    if (error) *error = message;
}

static BOOL EnsureBackend(NSString **error) {
    if (!terminus_backend_target_supported()) {
        SetError(error, @"This iOS 27 build does not have a supported Terminus target.");
        return NO;
    }
    // Cached sandbox tokens make file access work after an app relaunch, but
    // they do not authorise a new kernel chain. On A18/M4 only the explicit
    // Run Terminus action (which leaves the backend ready in this process) may
    // start one.
    if (terminus_requires_manual_start() && !terminus_backend_is_ready()) {
        SetError(error, @"A18/M4 requires a manual Terminus start. "
            @"Open Settings → Access → Run Terminus.");
        return NO;
    }
    if (!terminus_warm_kernel_backend()) {
        SetError(error, @"Terminus kernel access is not ready.");
        return NO;
    }
    return YES;
}

static BOOL BeginSession(NSString **error) {
    if (atomic_load(&gSamaeLiveActive)) {
        SetError(error, @"Live Tweaks mode is active. Stop it before running another Terminus tweak.");
        return NO;
    }
    [TweakLock() lock];
    if (!EnsureBackend(error)) {
        [TweakLock() unlock];
        return NO;
    }
    return YES;
}

// Terminus uses the Duo general session for SpringBoard on current targets.
// The legacy init_remote_call path is kept only for devices where the Duo
// session is unavailable (the A13/39-bit Legacy route).
static BOOL EnsureDuoSpringBoardSession(NSString **error) {
    if (TerminusDuoGeneralSessionActive()) return YES;
    NSString *duoError = nil;
    if (!TerminusDuoGeneralSessionStart(&duoError)) {
        SetError(error, duoError.length
            ? [NSString stringWithFormat:
                @"Terminus could not open a SpringBoard Duo session: %@", duoError]
            : @"Terminus could not open a SpringBoard Duo session.");
        return NO;
    }
    return YES;
}

static BOOL SessionSlotAvailable(NSString **error);

static RemoteCall *OpenSpringBoardCall(NSString **error) {
    if (!SessionSlotAvailable(error)) return nil;
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"SpringBoard tweaks are not available on iOS 27 beta "
            @"builds. Terminus still provides file access.");
        return nil;
    }
    if (TerminusDuoRemoteCallSupported()) {
        if (!EnsureDuoSpringBoardSession(error)) return nil;
        return [RemoteCall duoSessionCall];
    }

    RemoteCall *proc = [[RemoteCall alloc] initWithProcess:@"SpringBoard"
                                       useMigFilterBypass:NO];
    if (!proc) {
        const char *reason = remote_call_init_failure_description(
            remote_call_last_init_failure());
        SetError(error, [NSString stringWithFormat:
            @"Terminus could not open a SpringBoard RemoteCall session (%s).",
            reason ?: "unknown"]);
    }
    return proc;
}

static void EndSession(void) {
    [TweakLock() unlock];
}

BOOL SamaeTerminusKernelSessionActive(void) {
    return terminus_backend_is_active() ||
           TerminusDuoGeneralSessionActive() ||
           TerminusA13LegacySessionActive();
}

BOOL SamaeTerminusSessionReuseSupported(void) {
    if (TerminusA13LegacyDevice()) {
        return !TerminusA13LegacySessionActive() &&
               !TerminusA13LegacySessionUsed();
    }
    if (TerminusDuoRemoteCallSupported()) return !TerminusDuoSessionUsedUp();
    return YES;
}

// The A13 Legacy carrier cannot install a second exception-port session in the
// same app launch. Refuse before the kernel write instead of failing half-way.
static BOOL SessionSlotAvailable(NSString **error) {
    if (TerminusA13LegacyDevice() && TerminusA13LegacySessionUsed()) {
        SetError(error, @"This A13 build allows one SpringBoard or target-process session per Samae launch. Reopen Samae before another tweak.");
        return NO;
    }
    return YES;
}

void SamaeTerminusReleaseKernelSession(void) {
    if (atomic_load(&gSamaeLiveActive)) {
        SamaeTerminusStopLiveTweaks();
    }
    [TweakLock() lock];
    if (TerminusDuoGeneralSessionActive()) {
        TerminusDuoGeneralSessionStop();
    }
    if (TerminusA13LegacySessionActive()) {
        TerminusA13LegacySessionStop();
    }
    if (terminus_backend_is_active()) {
        // The full Terminus cleanup restores the Terminus socket queue and
        // clears its backend-mode flag. Never leave the socket carrier open
        // for iOS to tear down after the process is killed.
        (void)kexploit_terminal_cleanup();
        if (terminus_backend_is_active()) {
            (void)terminus_backend_shutdown();
        }
        kutils_reset_self_cache();
    }
    [TweakLock() unlock];
}

static BOOL RunSpringBoardAction(BOOL hideLabels, NSInteger count,
                                 NSString **error) {
    if (!SessionSlotAvailable(error)) return NO;
    if (TerminusDuoRemoteCallSupported() && TerminusDuoSessionUsedUp()) {
        SetError(error, @"The SpringBoard worker has exited, so reopen Samae before another SpringBoard tweak.");
        return NO;
    }
    if (!BeginSession(error)) return NO;

    RemoteCall *proc = OpenSpringBoardCall(error);
    if (!proc) {
        EndSession();
        return NO;
    }

    // The 5 App Dock entry point used only the classic dock list. Route the
    // 4-7 icon cases through the SBCustomizer dock patch, which also reaches
    // the iPhone Duo's per-scene floating Dock, without touching the grid.
    int result = hideLabels ? SamaeTerminusSpringBoardHideIconLabels(proc)
                            : ((count >= 4 && count <= 7)
                               ? (SamaeTerminusSBCustomizerSetDockIconsInSession((int)count) ? 0 : -1)
                               : SamaeTerminusSpringBoardSetDockIconCount(proc, (int)count));
    (void)[proc destroyRemoteCall];
    EndSession();

    if (hideLabels) {
        if (result > 0) return YES;
        SetError(error, @"SpringBoard did not accept the Hide Labels change.");
        return NO;
    }
    if (result == 0) return YES;
    SetError(error, @"SpringBoard did not accept the Dock icon count change.");
    return NO;
}

BOOL SamaeTerminusSetDockIcons(NSInteger count, NSString **error) {
    if (count < 1) count = 1;
    if (count > 50) count = 50;
    return RunSpringBoardAction(NO, count, error);
}

BOOL SamaeTerminusHideIconLabels(NSString **error) {
    return RunSpringBoardAction(YES, 0, error);
}

static BOOL RunSpringBoardHandler(int (^handler)(RemoteCall *proc),
                                  NSString **error) {
    if (!SessionSlotAvailable(error)) return NO;
    if (TerminusDuoRemoteCallSupported() && TerminusDuoSessionUsedUp()) {
        SetError(error, @"The SpringBoard worker has exited, so reopen Samae before another SpringBoard tweak.");
        return NO;
    }
    if (!BeginSession(error)) return NO;

    RemoteCall *proc = OpenSpringBoardCall(error);
    if (!proc) {
        EndSession();
        return NO;
    }

    int result = handler(proc);
    (void)[proc destroyRemoteCall];
    EndSession();

    if (result != 0) {
        SetError(error, [NSString stringWithFormat:
            @"SpringBoard did not accept the change (%d).", result]);
        return NO;
    }
    return YES;
}

BOOL SamaeTerminusSetStatusBarTimeFormat(NSString *format, NSString **error) {
    return SamaeTerminusSetStatusBarTimeFormatLive(format, NO, error);
}

BOOL SamaeTerminusSetStatusBarTimeFormatLive(NSString *format, BOOL liveSeconds,
                                             NSString **error) {
    if (!format.length) {
        SetError(error, @"A date format is required.");
        return NO;
    }
    NSString *value = [format copy];
    return RunSpringBoardHandler(^int(RemoteCall *proc) {
        return SamaeTerminusSpringBoardStatusBarTimeFormat(proc, value.UTF8String,
            liveSeconds) ? 0 : -2;
    }, error);
}

/// SpringBoard's own status-bar archiver also writes this file. Feeding it
/// bytes that Samae already built avoids a race where the file is replaced
/// between the verified write and SpringBoard's read, and avoids relying on
/// SpringBoard's sandbox view of the path at all.
static BOOL PublishStatusBarLiveArchiveData(NSData *archiveData,
                                            NSString **error) {
    NSData *payloadData = [archiveData copy];
    __block NSString *failure = nil;
    BOOL ran = RunSpringBoardHandler(^int(RemoteCall *proc) {
        uint64_t pubClass = remote_getClass(proc, "STStatusBarOverridesStatusDomainPublisher");
        uint64_t appClass = remote_getClass(proc, "UIApplication");
        uint64_t mutableDataClass = remote_getClass(proc, "NSMutableData");
        uint64_t unarchiverClass = remote_getClass(proc, "NSKeyedUnarchiver");
        uint64_t recordClass = remote_getClass(
            proc, "_SBSystemStatusStatusBarOverridesArchiveRecord");
        if (!pubClass || !appClass || !mutableDataClass || !unarchiverClass || !recordClass) {
            failure = @"The status-bar-overrides SystemStatus classes are unavailable.";
            return -1;
        }

        uint64_t app = remote_msg(proc, appClass, remote_sel(proc, "sharedApplication"),
                                  0, 0, 0, 0);
        uint64_t aggregator = app ? remote_msg(
            proc, app, remote_sel(proc, "statusBarStateAggregator"), 0, 0, 0, 0) : 0;
        uint64_t archiver = aggregator ? remote_msg(
            proc, aggregator, remote_sel(proc, "statusBarOverridesObserver"),
            0, 0, 0, 0) : 0;
        if (!archiver) {
            failure = @"SpringBoard's status-bar-overrides archiver is unavailable.";
            return -1;
        }

        uint64_t key = remote_NSString(proc, "overridesPublisher");
        uint64_t publisher = remote_msg(
            proc, archiver, remote_sel(proc, "valueForKey:"), key, 0, 0, 0);
        if (key) RemoteArbCall(proc, CFRelease, key);
        if (!publisher) {
            failure = @"SpringBoard's status-bar-overrides publisher is unavailable.";
            return -1;
        }

        uint64_t emptyData = remote_msg(
            proc, pubClass, remote_sel(proc, "emptyData"), 0, 0, 0, 0);
        if (!emptyData) {
            failure = @"The status-bar-overrides publisher has no empty data.";
            return -1;
        }

        uint64_t releaseSelector = remote_sel(proc, "release");
        uint64_t mutableData = remote_msg(
            proc, emptyData, remote_sel(proc, "mutableCopy"), 0, 0, 0, 0);
        if (!mutableData || !releaseSelector) {
            failure = @"The status-bar domain data could not be prepared.";
            return -1;
        }

        if (payloadData.length > 0) {
            // Allocate an owned buffer inside SpringBoard, copy the archive in
            // once, and decode it there. Ownership matters: the target thread is
            // held across these calls, but the objects must still not depend on
            // an autorelease pool that SpringBoard can drain between them.
            uint64_t allocated = remote_msg(
                proc, mutableDataClass, remote_sel(proc, "alloc"), 0, 0, 0, 0);
            uint64_t data = allocated ? remote_msg(
                proc, allocated, remote_sel(proc, "initWithLength:"),
                payloadData.length, 0, 0, 0) : 0;
            uint64_t bytes = data ? remote_msg(
                proc, data, remote_sel(proc, "mutableBytes"), 0, 0, 0, 0) : 0;
            if (!data || !bytes ||
                !remote_write(bytes, payloadData.bytes, payloadData.length)) {
                if (data) remote_msg(proc, data, releaseSelector, 0, 0, 0, 0);
                remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);
                failure = @"SpringBoard could not receive StatusBarOverrides.archive.";
                return -1;
            }
            uint64_t record = remote_msg(
                proc, unarchiverClass,
                remote_sel(proc, "unarchivedObjectOfClass:fromData:error:"),
                recordClass, data, 0, 0);
            if (!record) {
                remote_msg(proc, data, releaseSelector, 0, 0, 0, 0);
                remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);
                failure = @"SpringBoard could not decode StatusBarOverrides.archive.";
                return -1;
            }
            uint64_t retainedRecord = remote_msg(
                proc, record, remote_sel(proc, "retain"), 0, 0, 0, 0);
            if (retainedRecord) record = retainedRecord;
            uint64_t applySelector = remote_sel(
                proc, "_sbApplySystemStatusStatusBarOverridesArchiveRecord:");
            if (!applySelector) {
                if (retainedRecord) remote_msg(proc, retainedRecord, releaseSelector, 0, 0, 0, 0);
                remote_msg(proc, data, releaseSelector, 0, 0, 0, 0);
                remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);
                failure = @"The status-bar domain record could not be applied.";
                return -1;
            }
            remote_msg(proc, mutableData, applySelector, record, 0, 0, 0);
            if (retainedRecord) remote_msg(proc, retainedRecord, releaseSelector, 0, 0, 0, 0);
            remote_msg(proc, data, releaseSelector, 0, 0, 0, 0);
        }

        uint64_t setSelector = remote_sel(proc, "setData:");
        if (!setSelector) {
            remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);
            failure = @"The status-bar-overrides publisher cannot set data.";
            return -1;
        }
        remote_msg(proc, publisher, setSelector, mutableData, 0, 0, 0);
        remote_msg(proc, mutableData, releaseSelector, 0, 0, 0, 0);
        return 0;
    }, error);
    if (!ran && failure.length) SetError(error, failure);
    return ran;
}

BOOL SamaeTerminusPublishStatusBarLiveArchive(NSString *archivePath,
                                              NSString **error) {
    if (!archivePath.length) return PublishStatusBarLiveArchiveData(nil, error);
    NSData *data = [NSData dataWithContentsOfFile:archivePath];
    if (!data.length) {
        SetError(error, @"Could not read StatusBarOverrides.archive.");
        return NO;
    }
    return PublishStatusBarLiveArchiveData(data, error);
}

BOOL SamaeTerminusPublishStatusBarLiveArchiveData(NSData *archiveData,
                                                  NSString **error) {
    if (!archiveData.length) {
        SetError(error, @"The status-bar archive data is empty.");
        return NO;
    }
    return PublishStatusBarLiveArchiveData(archiveData, error);
}

BOOL SamaeTerminusSetHomeScreenGrid(NSInteger columns, NSInteger rows,
                                    NSString **error) {
    if (columns < 1 || columns > 10 || rows < 1 || rows > 10) {
        SetError(error, @"Home Screen rows and columns must be between 1 and 10.");
        return NO;
    }
    __block BOOL applied = NO;
    BOOL ran = RunSpringBoardHandler(^int(RemoteCall *proc) {
        applied = SamaeTerminusSpringBoardPatchHomeScreenGrid(proc, (int)columns, (int)rows);
        return applied ? 0 : -1;
    }, error);
    return ran && applied;
}

BOOL SamaeTerminusEnableUpsideDown(NSString **error) {
    return RunSpringBoardHandler(^int(RemoteCall *proc) {
        return SamaeTerminusSpringBoardEnableUpsideDown(proc);
    }, error);
}

BOOL SamaeTerminusEnableDebugOverlay(NSString **error) {
    return RunSpringBoardHandler(^int(RemoteCall *proc) {
        return SamaeTerminusSpringBoardEnableDebugOverlay(proc);
    }, error);
}

NSInteger SamaeTerminusGetPerformanceHUD(NSString **error) {
    __block NSInteger value = -1;
    BOOL ran = RunSpringBoardHandler(^int(RemoteCall *proc) {
        value = SamaeTerminusSpringBoardGetPerformanceHUD(proc);
        return 0;
    }, error);
    return ran ? value : -1;
}

BOOL SamaeTerminusSetPerformanceHUD(NSInteger selection, NSString **error) {
    return RunSpringBoardHandler(^int(RemoteCall *proc) {
        return SamaeTerminusSpringBoardSetPerformanceHUD(proc, (int)selection);
    }, error);
}

BOOL SamaeTerminusOverwriteFile(NSString *path, NSData *data,
                                NSString **error) {
    if (!path.length || !data.length) {
        SetError(error, @"The target path and replacement data are required");
        return NO;
    }
    if (!BeginSession(error)) return NO;

    BOOL succeeded = NO;
    int fd = open(path.fileSystemRepresentation, O_RDONLY);
    if (fd < 0) {
        SetError(error, [NSString stringWithFormat:@"Could not open %@: %s",
            path.lastPathComponent, strerror(errno)]);
        EndSession();
        return NO;
    }
    off_t targetSize = lseek(fd, 0, SEEK_END);
    if (targetSize <= 0 || (uint64_t)targetSize < (uint64_t)data.length) {
        SetError(error, [NSString stringWithFormat:
            @"%@ is not large enough for the replacement data",
            path.lastPathComponent]);
        close(fd);
        EndSession();
        return NO;
    }

    void *mapped = mmap(NULL, (size_t)targetSize, PROT_READ, MAP_SHARED, fd, 0);
    if (mapped == MAP_FAILED) {
        SetError(error, [NSString stringWithFormat:@"Could not map %@: %s",
            path.lastPathComponent, strerror(errno)]);
        close(fd);
        EndSession();
        return NO;
    }

    uint64_t selfProc = proc_self();
    uint64_t selfTask = selfProc ? proc_task(selfProc) : 0;
    uint64_t vmMap = selfTask ? task_get_vm_map(selfTask) : 0;
    __block uint64_t entry = 0;
    if (vmMap) {
        vm_map_iterate_entries(vmMap, ^(uint64_t start, uint64_t end,
                                        uint64_t candidate, BOOL *stop) {
            if ((uint64_t)(uintptr_t)mapped >= start &&
                (uint64_t)(uintptr_t)mapped < end) {
                entry = candidate;
                *stop = YES;
            }
        });
    }
    if (!entry) {
        SetError(error, @"Could not resolve the file mapping's VM map entry");
        munmap(mapped, (size_t)targetSize);
        close(fd);
        EndSession();
        return NO;
    }

    uint32_t flags = 0;
    if (terminus_backend_read(entry + kEntryFlagsOffset, &flags, sizeof(flags)) != 0) {
        SetError(error, @"Could not read the file mapping's protection");
        munmap(mapped, (size_t)targetSize);
        close(fd);
        EndSession();
        return NO;
    }
    uint32_t desired = (flags & ~(kEntryProtMask | kEntryMaxProtMask)) |
        (((kVMProtRead | kVMProtWrite) & 0x7) << 4) |
        (((kVMProtRead | kVMProtWrite) & 0xf) << 8);
    if (desired != flags) {
        if (terminus_backend_write(entry + kEntryFlagsOffset, &desired,
                                   sizeof(desired)) != 0) {
            SetError(error, @"Could not mark the file mapping writable");
            munmap(mapped, (size_t)targetSize);
            close(fd);
            EndSession();
            return NO;
        }
        uint32_t readback = 0;
        if (terminus_backend_read(entry + kEntryFlagsOffset, &readback,
                                  sizeof(readback)) != 0 ||
            readback != desired) {
            SetError(error, @"The file mapping protection did not stick");
            munmap(mapped, (size_t)targetSize);
            close(fd);
            EndSession();
            return NO;
        }
    }

    memcpy(mapped, data.bytes, data.length);
    if ((uint64_t)data.length < (uint64_t)targetSize) {
        memset((uint8_t *)mapped + data.length, 0,
               (size_t)targetSize - data.length);
    }
    munmap(mapped, (size_t)targetSize);
    sync();

    uint8_t *check = malloc(data.length);
    BOOL verified = NO;
    if (check) {
        ssize_t got = pread(fd, check, data.length, 0);
        verified = got == (ssize_t)data.length &&
            memcmp(check, data.bytes, data.length) == 0;
        free(check);
    }
    close(fd);
    if (!verified) {
        SetError(error, @"The file write did not read back correctly");
    } else {
        succeeded = YES;
    }
    EndSession();
    return succeeded;
}

BOOL SamaeTerminusSetFileOwner(NSString *path, uid_t uid, gid_t gid,
                               NSString **error) {
    if (!path.length) {
        SetError(error, @"A path is required");
        return NO;
    }
    if (!BeginSession(error)) return NO;
    int result = terminus_apfs_chown(path.fileSystemRepresentation, uid, gid);
    EndSession();
    if (result != 0) {
        SetError(error, @"Could not update the file's ownership record");
        return NO;
    }
    return YES;
}

BOOL SamaeTerminusGrantPath(NSString *path, NSString **error) {
    if (!path.length) {
        SetError(error, @"A path is required.");
        return NO;
    }
    return terminus_sbx_grant_path(path.fileSystemRepresentation, error);
}

BOOL SamaeTerminusSetFileMode(NSString *path, mode_t mode, NSString **error) {
    if (!path.length) {
        SetError(error, @"A path is required.");
        return NO;
    }
    if (!BeginSession(error)) return NO;
    int result = terminus_apfs_chmod(path.fileSystemRepresentation, mode);
    EndSession();
    if (result != 0) {
        SetError(error, @"Could not update the file's mode record");
        return NO;
    }
    return YES;
}

// MARK: - launchd disabled.plist

// launchd keeps the inode it opened at boot and can write its cached overrides
// back at shutdown. A normal in-place write therefore does not reliably stick.
// The replacement below clones the original (which keeps its data-protection
// class), writes XML, restores the original owner and mode, and renames a new
// inode over the path. The folder is widened to allow the new inode and always
// narrowed again, with a journal entry retaining the mode across a crash.
static NSString * const SamaeDaemonPlistDirectory = @"/private/var/db/com.apple.xpc.launchd";
static NSString * const kSamaeDaemonDirRestorePendingKey = @"SamaeDaemonDirModeRestorePending";
static NSString * const kSamaeDaemonDirRestoreModeKey = @"SamaeDaemonDirModeRestoreMode";

static BOOL SamaeDaemonDirectoryHasMode(mode_t mode)
{
    struct stat st = {0};
    return stat(SamaeDaemonPlistDirectory.fileSystemRepresentation, &st) == 0 &&
           S_ISDIR(st.st_mode) && (st.st_mode & 07777) == (mode & 07777);
}

static void SamaeSetDaemonDirRestoreRecord(BOOL pending, mode_t mode)
{
    NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
    if (pending) {
        [defaults setBool:YES forKey:kSamaeDaemonDirRestorePendingKey];
        [defaults setInteger:(NSInteger)mode forKey:kSamaeDaemonDirRestoreModeKey];
    } else {
        [defaults removeObjectForKey:kSamaeDaemonDirRestorePendingKey];
        [defaults removeObjectForKey:kSamaeDaemonDirRestoreModeKey];
    }
    [defaults synchronize];
}

static mode_t SamaePendingDaemonDirRestoreMode(void)
{
    NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
    if (![defaults boolForKey:kSamaeDaemonDirRestorePendingKey]) return 0;
    mode_t mode = (mode_t)[defaults integerForKey:kSamaeDaemonDirRestoreModeKey];
    if (!S_ISDIR(mode)) {
        SamaeSetDaemonDirRestoreRecord(NO, 0);
        return 0;
    }
    return mode;
}

static BOOL SamaeRestoreDaemonDirectoryMode(mode_t mode, NSString **error)
{
    if (!SamaeDaemonDirectoryHasMode(mode)) {
        (void)terminus_apfs_chmod(SamaeDaemonPlistDirectory.fileSystemRepresentation, mode);
    }
    if (SamaeDaemonDirectoryHasMode(mode)) {
        SamaeSetDaemonDirRestoreRecord(NO, 0);
        return YES;
    }
    SamaeSetDaemonDirRestoreRecord(YES, mode);
    SetError(error, [NSString stringWithFormat:
        @"The launchd folder's permissions could not be restored (wanted %04o). "
        @"Keep Samae open and save again before restarting the device.", mode & 07777]);
    return NO;
}

static BOOL SamaeWriteAllBytes(int fd, const uint8_t *bytes, NSUInteger length)
{
    NSUInteger total = 0;
    while (total < length) {
        ssize_t written = write(fd, bytes + total, length - total);
        if (written < 0 && errno == EINTR) continue;
        if (written <= 0) return NO;
        total += (NSUInteger)written;
    }
    return YES;
}

BOOL SamaeTerminusDaemonDirRestorePending(void)
{
    return SamaePendingDaemonDirRestoreMode() != 0;
}

BOOL SamaeTerminusRetryPendingDaemonDirRestore(NSString **error)
{
    mode_t pending = SamaePendingDaemonDirRestoreMode();
    if (!pending) return YES;
    if (!SamaeTerminusKernelSessionActive()) {
        SetError(error, @"The launchd folder's permissions still need to be restored. "
            @"Run Terminus in Settings → Access first.");
        return NO;
    }
    if (atomic_load(&gSamaeLiveActive)) {
        SetError(error, @"Stop Live Tweaks before restoring launchd's folder permissions.");
        return NO;
    }
    [TweakLock() lock];
    BOOL ok = SamaeRestoreDaemonDirectoryMode(pending, error);
    [TweakLock() unlock];
    return ok;
}

// plist is the complete new dictionary. changedEntries contains only the keys
// this save changed; its values are the expected values (or NSNull for a
// removed key). Only those entries are verified after the atomic rename, so a
// concurrent launchd write to an unrelated label is not mistaken for failure.
BOOL SamaeTerminusWriteDaemonPlist(NSDictionary<NSString *, id> *plist,
                                    NSDictionary<NSString *, id> *changedEntries,
                                    NSString * _Nullable * _Nullable warningOut,
                                    NSString * _Nullable * _Nullable errorOut)
{
    if (![plist isKindOfClass:NSDictionary.class] ||
        ![changedEntries isKindOfClass:NSDictionary.class]) {
        SetError(errorOut, @"The daemon list is invalid.");
        return NO;
    }
    if (!SamaeTerminusKernelSessionActive()) {
        SetError(errorOut, @"Writing launchd's list needs a live Terminus kernel session. "
            @"Open Settings → Access → Run Terminus first.");
        return NO;
    }
    if (atomic_load(&gSamaeLiveActive)) {
        SetError(errorOut, @"Stop Live Tweaks before changing daemons.");
        return NO;
    }
    if (!terminus_backend_is_active() || !terminus_backend_is_ready()) {
        SetError(errorOut, @"The Terminus kernel backend isn't ready. "
            @"Open Settings → Access → Run Terminus before changing daemons.");
        return NO;
    }

    [TweakLock() lock];
    BOOL ok = NO;
    NSString *warning = nil;
    NSString *failure = nil;
    int fd = -1;
    BOOL dirModeChanged = NO;
    mode_t originalDirMode = 0;
    NSString *tempPath = [SamaeDaemonPlistDirectory
        stringByAppendingPathComponent:@"disabled.plist.samae.tmp"];
    NSString *targetPath = [SamaeDaemonPlistDirectory
        stringByAppendingPathComponent:@"disabled.plist"];

    do {
        struct stat dirInfo = {0};
        if (lstat(SamaeDaemonPlistDirectory.fileSystemRepresentation, &dirInfo) != 0 ||
            !S_ISDIR(dirInfo.st_mode)) {
            failure = @"launchd's plist folder isn't available at the expected path.";
            break;
        }

        // A crash between widening the folder and narrowing it again leaves a
        // record. Never start another write until it is proven restored.
        mode_t pending = SamaePendingDaemonDirRestoreMode();
        if (pending && !SamaeRestoreDaemonDirectoryMode(pending, &failure)) break;

        struct stat fileInfo = {0};
        BOOL existed = NO;
        if (lstat(targetPath.fileSystemRepresentation, &fileInfo) == 0) {
            existed = YES;
            if (!S_ISREG(fileInfo.st_mode)) {
                failure = @"disabled.plist isn't a regular file; refusing to replace it.";
                break;
            }
            if (fileInfo.st_flags & (UF_IMMUTABLE | UF_APPEND | SF_IMMUTABLE | SF_APPEND)) {
                failure = @"disabled.plist is locked by the system; it was not changed.";
                break;
            }
        } else if (errno != ENOENT) {
            failure = [NSString stringWithFormat:@"disabled.plist could not be inspected (errno %d).", errno];
            break;
        }

        NSData *outData = [NSPropertyListSerialization
            dataWithPropertyList:plist format:NSPropertyListXMLFormat_v1_0 options:0 error:nil];
        if (!outData.length || outData.length > 8 * 1024 * 1024) {
            failure = @"The daemon list couldn't be encoded as an XML property list.";
            break;
        }

        mode_t originalMode = existed ? (fileInfo.st_mode & 07777) : 0644;
        mode_t writableDir = (dirInfo.st_mode & 07777) | S_IWOTH | S_IXOTH;
        originalDirMode = dirInfo.st_mode;
        if ((dirInfo.st_mode & 07777) != writableDir) {
            dirModeChanged = YES;
            // Recorded before widening: a crash from here on is recoverable.
            SamaeSetDaemonDirRestoreRecord(YES, originalDirMode);
            (void)terminus_apfs_chmod(SamaeDaemonPlistDirectory.fileSystemRepresentation,
                                      originalDirMode | S_IWOTH | S_IXOTH);
            if (!SamaeDaemonDirectoryHasMode(originalDirMode | S_IWOTH | S_IXOTH)) {
                failure = @"launchd's plist folder couldn't be made writable for the replacement.";
                break;
            }
        }

        unlink(tempPath.fileSystemRepresentation);
        if (existed) {
            if (clonefile(targetPath.fileSystemRepresentation,
                          tempPath.fileSystemRepresentation, CLONE_NOFOLLOW) != 0) {
                failure = [NSString stringWithFormat:
                    @"The original list couldn't be cloned (errno %d). Refusing to write a new inode "
                    @"because its protection class would be lost.", errno];
                break;
            }
            // A clone inherits the original root ownership. Hand the clone to
            // this process only for the write, then restore it exactly.
            if (terminus_apfs_chown(tempPath.fileSystemRepresentation, getuid(), getgid()) != 0) {
                failure = @"The cloned list couldn't be made writable for this session.";
                break;
            }
            if (chmod(tempPath.fileSystemRepresentation,
                      originalMode | S_IWUSR) != 0) {
                failure = [NSString stringWithFormat:
                    @"The cloned list's mode couldn't be prepared (errno %d).", errno];
                break;
            }
        } else {
            fd = open(tempPath.fileSystemRepresentation,
                      O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
            if (fd < 0) {
                failure = [NSString stringWithFormat:
                    @"A temporary list couldn't be created (errno %d).", errno];
                break;
            }
        }

        if (fd < 0) {
            fd = open(tempPath.fileSystemRepresentation, O_WRONLY | O_CLOEXEC);
        }
        if (fd < 0) {
            failure = [NSString stringWithFormat:
                @"The temporary list couldn't be opened (errno %d).", errno];
            break;
        }
        if (!SamaeWriteAllBytes(fd, outData.bytes, outData.length)) {
            failure = [NSString stringWithFormat:
                @"Writing the temporary list failed (errno %d).", errno];
            break;
        }
        if (ftruncate(fd, (off_t)outData.length) != 0 || fsync(fd) != 0) {
            failure = [NSString stringWithFormat:
                @"The temporary list couldn't be flushed (errno %d).", errno];
            break;
        }
        if (fchmod(fd, originalMode) != 0) {
            failure = [NSString stringWithFormat:
                @"The temporary list's mode couldn't be set (errno %d).", errno];
            break;
        }
        if (close(fd) != 0) {
            fd = -1;
            failure = [NSString stringWithFormat:
                @"The temporary list couldn't be closed (errno %d).", errno];
            break;
        }
        fd = -1;

        uid_t finalUid = existed ? fileInfo.st_uid : 0;
        gid_t finalGid = existed ? fileInfo.st_gid : 0;
        if (terminus_apfs_chown(tempPath.fileSystemRepresentation,
                                finalUid, finalGid) != 0) {
            failure = [NSString stringWithFormat:
                @"The replacement list's owner couldn't be restored to %u:%u.",
                finalUid, finalGid];
            break;
        }
        struct stat check = {0};
        if (lstat(tempPath.fileSystemRepresentation, &check) == 0 &&
            check.st_uid == finalUid && check.st_gid == finalGid &&
            (check.st_mode & 07777) != originalMode) {
            // A chown can clear setuid/setgid bits. Put the exact recorded
            // mode back through the same APFS helper and verify again.
            (void)terminus_apfs_chmod(tempPath.fileSystemRepresentation, originalMode);
            (void)lstat(tempPath.fileSystemRepresentation, &check);
        }
        if (lstat(tempPath.fileSystemRepresentation, &check) != 0 ||
            check.st_uid != finalUid || check.st_gid != finalGid ||
            (check.st_mode & 07777) != originalMode) {
            failure = @"The replacement list's owner or mode didn't verify.";
            break;
        }

        if (rename(tempPath.fileSystemRepresentation, targetPath.fileSystemRepresentation) != 0) {
            failure = [NSString stringWithFormat:
                @"The replacement list couldn't be put in place (errno %d).", errno];
            break;
        }

        int dirfd = open(SamaeDaemonPlistDirectory.fileSystemRepresentation,
                         O_RDONLY | O_DIRECTORY | O_CLOEXEC);
        if (dirfd >= 0) {
            (void)fsync(dirfd);
            close(dirfd);
        }

        // Verify only the entries this save touched. The path now names a new
        // inode, so launchd's cached write-back lands in the old, unlinked one.
        NSData *readback = [NSData dataWithContentsOfFile:targetPath];
        NSDictionary *parsed = readback
            ? [NSPropertyListSerialization propertyListWithData:readback
                                                         options:0 format:nil error:nil] : nil;
        BOOL verified = [parsed isKindOfClass:NSDictionary.class];
        if (verified) {
            for (NSString *label in changedEntries) {
                id wanted = plist[label];
                id actual = parsed[label];
                if (!(wanted == nil ? actual == nil : [wanted isEqual:actual])) {
                    verified = NO;
                    break;
                }
            }
        }
        if (!verified) {
            failure = @"disabled.plist was replaced but its readback didn't match. "
                @"Reopen Daemon Manager to check the saved state.";
            break;
        }
        ok = YES;
    } while (0);

    if (fd >= 0) close(fd);
    if (!ok) unlink(tempPath.fileSystemRepresentation);

    if (dirModeChanged) {
        NSString *restoreError = nil;
        if (!SamaeRestoreDaemonDirectoryMode(originalDirMode, &restoreError)) {
            if (ok) warning = restoreError;
            else if (!failure) failure = restoreError;
        }
    }

    [TweakLock() unlock];
    if (!ok) {
        SetError(errorOut, failure.length ? failure : @"The daemon list couldn't be written.");
    }
    if (warningOut) *warningOut = warning;
    return ok;
}

// MARK: - Terminus SpringBoard tweaks

static BOOL RunSpringBoardSessionWithProc(BOOL (^work)(RemoteCall *proc),
                                          NSString **error) {
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"SpringBoard tweaks are not available on iOS 27 beta "
            @"builds. Terminus still provides file access.");
        return NO;
    }
    if (!SessionSlotAvailable(error)) return NO;
    if (!BeginSession(error)) return NO;
    if (TerminusDuoRemoteCallSupported()) {
        if (!EnsureDuoSpringBoardSession(error)) {
            EndSession();
            return NO;
        }
        RemoteCall *proc = [RemoteCall duoSessionCall];
        BOOL ok = work(proc);
        TerminusDuoGeneralSessionStop();
        EndSession();
        if (!ok) SetError(error, @"SpringBoard did not accept the tweak.");
        return ok;
    }
    RemoteCallSession *session = [[RemoteCallSession alloc]
        initWithProcess:@"SpringBoard" useMigFilterBypass:NO];
    if (!session) {
        EndSession();
        const char *reason = remote_call_init_failure_description(
            remote_call_last_init_failure());
        SetError(error, [NSString stringWithFormat:
            @"Terminus could not open a SpringBoard RemoteCall session (%s).",
            reason ?: "unknown"]);
        return NO;
    }
    RemoteCall *proc = [[RemoteCall alloc] initWithWrappedSession:session];
    __block BOOL ok = NO;
    remote_call_with_session(session, ^{
        ok = work(proc);
    });
    (void)[session destroyRemoteCall];
    EndSession();
    if (!ok) SetError(error, @"SpringBoard did not accept the tweak.");
    return ok;
}

static BOOL RunSpringBoardSession(BOOL (^work)(void), NSString **error) {
    return RunSpringBoardSessionWithProc(^BOOL(RemoteCall *proc) {
        (void)proc;
        return work();
    }, error);
}

// Cylinder bakes its keyframes in this process while SpringBoard is parked.
// Let the target main run loop run in short slices during that work so the
// Home Screen stays responsive, then turn the pump off before closing.
static BOOL RunCylinderSession(BOOL (^work)(void), NSString **error) {
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"SpringBoard tweaks are not available on iOS 27 beta "
            @"builds. Terminus still provides file access.");
        return NO;
    }
    if (!SessionSlotAvailable(error)) return NO;
    if (!BeginSession(error)) return NO;
    if (TerminusDuoRemoteCallSupported()) {
        if (!EnsureDuoSpringBoardSession(error)) {
            EndSession();
            return NO;
        }
        const BOOL canPump = TerminusDuoLiveSessionSupported();
        if (canPump) remote_call_set_live_main_loop_pump(YES, 25);
        BOOL ok = work();
        if (canPump) remote_call_set_live_main_loop_pump(NO, 0);
        TerminusDuoGeneralSessionStop();
        EndSession();
        if (!ok) SetError(error, @"Cylinder could not install the effect on this Home Screen.");
        return ok;
    }
    RemoteCallSession *session = [[RemoteCallSession alloc]
        initWithProcess:@"SpringBoard" useMigFilterBypass:NO];
    if (!session) {
        EndSession();
        const char *reason = remote_call_init_failure_description(
            remote_call_last_init_failure());
        SetError(error, [NSString stringWithFormat:
            @"Terminus could not open a SpringBoard RemoteCall session (%s).",
            reason ?: "unknown"]);
        return NO;
    }
    __block BOOL ok = NO;
    remote_call_with_session(session, ^{
        ok = work();
    });
    (void)[session destroyRemoteCall];
    EndSession();
    if (!ok) SetError(error, @"Cylinder could not install the effect on this Home Screen.");
    return ok;
}

// MARK: - App Decrypt session

// App Decrypt needs SpringBoard for its whole run: launch is dispatched to
// SpringBoard's main run loop and the rest of the operation reads the target
// app's FairPlay-backed pages through the kernel. The Duo session therefore
// stays open and its main-run-loop pump runs until the decrypt finishes; the
// A13 route uses a scoped legacy RemoteCallSession instead.
NSString *SamaeTerminusDecryptApp(NSDictionary *app,
                                  SamaeTerminusAppDecryptProgress progress,
                                  NSString **warningOut, NSString **errorOut)
{
    if (warningOut) *warningOut = nil;
    if (errorOut) *errorOut = nil;
    if (![app isKindOfClass:NSDictionary.class]) {
        SetError(errorOut, @"No app was selected.");
        return nil;
    }
    NSString *reason = nil;
    if (!SamaeTerminusAppDecryptAvailable(&reason)) {
        SetError(errorOut, reason.length ? reason : @"App Decrypt isn't available on this device.");
        return nil;
    }
    if (!BeginSession(errorOut)) return nil;
    if (progress) progress(SamaeTerminusAppDecryptPhasePrepare,
                           @"Opening a SpringBoard session", 0);

    const BOOL useDuo = TerminusDuoRemoteCallSupported() &&
                        !terminus_backend_is_helper_client();
    if (useDuo) {
        if (!EnsureDuoSpringBoardSession(errorOut)) {
            EndSession();
            return nil;
        }
        const BOOL canPump = TerminusDuoLiveSessionSupported();
        if (canPump) remote_call_set_live_main_loop_pump(YES, 25);
        NSString *ipa = SamaeTerminusAppDecryptMakeIPA(app, nil, progress,
                                                        warningOut, errorOut);
        if (canPump) remote_call_set_live_main_loop_pump(NO, 0);
        TerminusDuoGeneralSessionStop();
        EndSession();
        return ipa;
    }

    RemoteCallSession *session = [[RemoteCallSession alloc]
        initWithProcess:@"SpringBoard" useMigFilterBypass:NO];
    if (!session) {
        EndSession();
        const char *failure = remote_call_init_failure_description(
            remote_call_last_init_failure());
        SetError(errorOut, [NSString stringWithFormat:
            @"Terminus could not open a SpringBoard RemoteCall session (%s).",
            failure ?: "unknown"]);
        return nil;
    }
    __block NSString *ipa = nil;
    remote_call_with_session(session, ^{
        ipa = SamaeTerminusAppDecryptMakeIPA(app, nil, progress, warningOut, errorOut);
    });
    (void)[session destroyRemoteCall];
    EndSession();
    return ipa;
}

NSArray<NSString *> *SamaeTerminusCylinderEffectNames(void) {
    return SamaeTerminusCylinderAllEffects();
}

NSString *SamaeTerminusCylinderAuthorForEffect(NSString *effect) {
    return SamaeTerminusCylinderEffectAuthor(effect);
}

static _Atomic(BOOL) gSamaeCylinderApplied = NO;
static _Atomic(unsigned) gSamaeCylinderTurnGeneration = 0;
static dispatch_once_t gSamaeCylinderTurnOnce;

// The Duo's inner Home Screen turns with the phone. When the effect has been
// made for one width, turn it into the other after the phone settles. The
// effect stays applied and each turn opens its own (short) SpringBoard
// session, so Live Tweaks and other tweaks are left alone.
static void SamaeTerminusCylinderWatchTurns(void) {
    dispatch_once(&gSamaeCylinderTurnOnce, ^{
        dispatch_async(dispatch_get_main_queue(), ^{
            [UIDevice.currentDevice beginGeneratingDeviceOrientationNotifications];
            [NSNotificationCenter.defaultCenter
                addObserverForName:UIDeviceOrientationDidChangeNotification
                            object:nil
                             queue:NSOperationQueue.mainQueue
                        usingBlock:^(__unused NSNotification *note) {
                const unsigned turn =
                    atomic_fetch_add(&gSamaeCylinderTurnGeneration, 1) + 1;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC),
                               dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
                    if (!atomic_load(&gSamaeCylinderApplied)) return;
                    if (turn != atomic_load(&gSamaeCylinderTurnGeneration)) return;
                    if (atomic_load(&gSamaeLiveActive)) return;
                    if (!SamaeTerminusCylinderMayTurn()) return;
                    if (TerminusDuoSessionUsedUp()) return;
                    NSString *turnError = nil;
                    const BOOL ok = RunCylinderSession(^BOOL {
                        return SamaeTerminusCylinderFitTurnedInSession();
                    }, &turnError);
                    printf("[CYLINDER] refit after turning: %s%s%s\n",
                           ok ? "ok" : "failed",
                           turnError ? " - " : "",
                           turnError ? turnError.UTF8String : "");
                });
            }];
        });
    });
}

BOOL SamaeTerminusApplyCylinder(NSString *effect, NSString **error) {
    NSString *setting = [effect copy] ?: @"";
    const BOOL ok = RunCylinderSession(^BOOL {
        return SamaeTerminusCylinderApplyInSession(setting);
    }, error);
    if (ok) {
        const BOOL mayTurn = SamaeTerminusCylinderMayTurn();
        atomic_store(&gSamaeCylinderApplied, mayTurn);
        if (mayTurn) SamaeTerminusCylinderWatchTurns();
    } else {
        atomic_store(&gSamaeCylinderApplied, NO);
    }
    return ok;
}

BOOL SamaeTerminusStopCylinder(NSString **error) {
    const BOOL ok = RunCylinderSession(^BOOL {
        return SamaeTerminusCylinderStopInSession();
    }, error);
    atomic_store(&gSamaeCylinderApplied, NO);
    return ok;
}

BOOL SamaeTerminusApplySnowBoardTheme(NSString *folderPath, BOOL hideLabels,
                                      NSString **error) {
    NSString *folder = [folderPath copy] ?: @"";
    return RunSpringBoardSessionWithProc(^BOOL(RemoteCall *proc) {
        if (!SamaeTerminusThemerApplyInSession(folder.fileSystemRepresentation))
            return NO;
        if (hideLabels && SamaeTerminusSpringBoardHideIconLabels(proc) <= 0)
            return NO;
        return YES;
    }, error);
}

BOOL SamaeTerminusRestoreStockIcons(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusThemerRestoreStockInSession();
    }, error);
}

BOOL SamaeTerminusApplySBCustomizer(
    NSInteger dockIcons, NSInteger columns, NSInteger rows, BOOL hideLabels,
    BOOL arrangePages, NSInteger firstPageIcons, NSInteger otherPageIcons,
    BOOL autoDockApp, NSString *dockAppBundleID, NSString **error) {
    NSString *bundleID = [dockAppBundleID copy];
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusSBCustomizerApplyInSession((int)dockIcons, (int)columns,
            (int)rows, 0, 0, hideLabels, arrangePages, (int)firstPageIcons,
            (int)otherPageIcons, autoDockApp, bundleID.UTF8String);
    }, error);
}

BOOL SamaeTerminusApplyAppSwitcherGrid(BOOL enable, NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return enable ? SamaeTerminusAppSwitcherGridApplyInSession()
                      : SamaeTerminusAppSwitcherGridStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyFloatingDockWithOptions(
    BOOL enable, long recentsCount, BOOL showRecents, BOOL showLibrary,
    BOOL optionsEnabled, NSString **error) {
    if (recentsCount < SAMAETERMINUS_DOCK_RECENTS_MIN)
        recentsCount = SAMAETERMINUS_DOCK_RECENTS_MIN;
    if (recentsCount > SAMAETERMINUS_DOCK_RECENTS_MAX)
        recentsCount = SAMAETERMINUS_DOCK_RECENTS_MAX;
    return RunSpringBoardSession(^BOOL {
        if (enable) {
            BOOL ok = SamaeTerminusIPadDockApplyInSession();
            if (ok && optionsEnabled) {
                ok = SamaeTerminusDockRecentsApplyInSession(
                    recentsCount, showRecents, showLibrary);
            }
            return ok;
        }
        if (SamaeTerminusDockRecentsHasState()) {
            (void)SamaeTerminusDockRecentsStopInSession();
        }
        return SamaeTerminusIPadDockStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyFloatingDock(BOOL enable, NSString **error) {
    return SamaeTerminusApplyFloatingDockWithOptions(
        enable, SAMAETERMINUS_DOCK_RECENTS_DEFAULT, YES, YES, NO, error);
}

BOOL SamaeTerminusSetIPadDockDistance(long points, NSString **error) {
    if (points < SAMAETERMINUS_IPAD_DOCK_DISTANCE_MIN ||
        points > SAMAETERMINUS_IPAD_DOCK_DISTANCE_MAX)
        points = SAMAETERMINUS_IPAD_DOCK_DISTANCE_DEFAULT;
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIPadDockSetDistanceInSession(points);
    }, error);
}

BOOL SamaeTerminusApplyDockRecents(long recentsCount, BOOL showRecents,
                                   BOOL showLibrary, NSString **error) {
    if (recentsCount < SAMAETERMINUS_DOCK_RECENTS_MIN)
        recentsCount = SAMAETERMINUS_DOCK_RECENTS_MIN;
    if (recentsCount > SAMAETERMINUS_DOCK_RECENTS_MAX)
        recentsCount = SAMAETERMINUS_DOCK_RECENTS_MAX;
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusDockRecentsApplyInSession(
            recentsCount, showRecents, showLibrary);
    }, error);
}

BOOL SamaeTerminusStopDockRecents(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusDockRecentsStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyLockedPreviews(BOOL enable, NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return enable ? SamaeTerminusLockedPreviewsApplyInSession()
                      : SamaeTerminusLockedPreviewsStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyStatBar(BOOL celsius, BOOL showNetwork, BOOL showCPU,
                               BOOL showLabels, BOOL networkOnly,
                               NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusStatBarApplyInSession(celsius, showNetwork, showCPU,
                                        showLabels, networkOnly);
    }, error);
}

BOOL SamaeTerminusStopStatBar(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusStatBarStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyNSBar(NSInteger position, BOOL transparent, NSString **error) {
    NSBarPosition pos = NSBarPositionTopLeft;
    switch (position) {
        case 1: pos = NSBarPositionBottomLeft; break;
        case 2: pos = NSBarPositionTopRight; break;
        case 3: pos = NSBarPositionBottomRight; break;
        case 4: pos = NSBarPositionCenter; break;
        default: break;
    }
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusNSBarApplyInSession(pos, transparent);
    }, error);
}

BOOL SamaeTerminusStopNSBar(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusNSBarStopInSession();
    }, error);
}

// MARK: - Hotspot TTL / Hop Limit

BOOL SamaeTerminusHotspotTTLResolved(void) {
    return terminus_backend_ip_defttl_address() != 0 &&
           terminus_backend_ip6_defhlim_address() != 0;
}

BOOL SamaeTerminusHotspotTTLRead(int32_t *ttlOut, int32_t *hopLimitOut) {
    const uint64_t ttlAddress = terminus_backend_ip_defttl_address();
    const uint64_t hopAddress = terminus_backend_ip6_defhlim_address();
    if (!ttlAddress || !hopAddress || !terminus_backend_is_active()) return NO;
    int32_t ttl = 0, hop = 0;
    if (terminus_backend_read(ttlAddress, &ttl, sizeof(ttl)) != 0) return NO;
    if (terminus_backend_read(hopAddress, &hop, sizeof(hop)) != 0) return NO;
    if (ttlOut) *ttlOut = ttl;
    if (hopLimitOut) *hopLimitOut = hop;
    return YES;
}

BOOL SamaeTerminusApplyHotspotTTL(int32_t target, int32_t *ttlOut,
                                  int32_t *hopLimitOut, NSString **error) {
    if (target < 1 || target > 255) {
        SetError(error, @"The TTL and Hop Limit must be between 1 and 255.");
        return NO;
    }
    const uint64_t ttlAddress = terminus_backend_ip_defttl_address();
    const uint64_t hopAddress = terminus_backend_ip6_defhlim_address();
    if (!ttlAddress || !hopAddress) {
        SetError(error, @"This kernel image did not give both a default IPv4 TTL and a default IPv6 Hop Limit. Nothing was changed.");
        return NO;
    }
    if (!terminus_backend_is_active()) {
        SetError(error, @"Kernel access is not active.");
        return NO;
    }
    const int ttlWriteRC = terminus_backend_write(ttlAddress, &target, sizeof(target));
    const int hopWriteRC = terminus_backend_write(hopAddress, &target, sizeof(target));
    int32_t ttl = -1, hop = -1;
    const int ttlReadRC = terminus_backend_read(ttlAddress, &ttl, sizeof(ttl));
    const int hopReadRC = terminus_backend_read(hopAddress, &hop, sizeof(hop));
    if (ttlOut) *ttlOut = ttl;
    if (hopLimitOut) *hopLimitOut = hop;
    if (ttlWriteRC != 0 || hopWriteRC != 0 || ttlReadRC != 0 || hopReadRC != 0 ||
        ttl != target || hop != target) {
        SetError(error, [NSString stringWithFormat:
            @"Could not set both to %d. Read back IPv4 TTL %d and IPv6 Hop Limit %d. Nothing else was changed.",
            target, ttl, hop]);
        return NO;
    }
    return YES;
}

BOOL SamaeTerminusApplyHideHomeBar(BOOL enable, NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return enable ? SamaeTerminusHideHomeBarApplyInSession()
                      : SamaeTerminusHideHomeBarRestoreInSession();
    }, error);
}

BOOL SamaeTerminusApplyNiceBarLiteDefault(NSString **error) {
    NiceBarLiteConfig cfg;
    memset(&cfg, 0, sizeof(cfg));
    cfg.celsius = true;
    cfg.updateMask = UINT32_MAX;
    // Upstream's defaults registration uses 92% background opacity. Slot
    // offsets default to zero, which the memset above already provides.
    cfg.backgroundOpacity = 0.92;
    for (int i = 0; i < NiceBarLiteSlotCount; i++) {
        cfg.slots[i].customText = "";
        cfg.slots[i].timeFormat = "HH:mm";
        cfg.slots[i].weatherText = "Weather --";
        cfg.slots[i].systemLanguage = "en";
    }
    cfg.slots[NiceBarLiteSlotTopLeft].kind = NiceBarLiteContentTimeFormat;
    cfg.slots[NiceBarLiteSlotTopRight].kind = NiceBarLiteContentSystem;
    cfg.slots[NiceBarLiteSlotTopRight].systemItem = NiceBarLiteSystemBatteryPercent;
    cfg.slots[NiceBarLiteSlotBottomLeft].kind = NiceBarLiteContentSystem;
    cfg.slots[NiceBarLiteSlotBottomLeft].systemItem = NiceBarLiteSystemFreeRAM;
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusNiceBarLiteApplyInSession(cfg);
    }, error);
}

BOOL SamaeTerminusStopNiceBarLite(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusNiceBarLiteStopInSession();
    }, error);
}

static int JITPIDForBundleString(uint64_t bundleString) {
    uint64_t predicateClass = r_class("RBSProcessPredicate");
    uint64_t handleClass = r_class("RBSProcessHandle");
    if (!r_is_objc_ptr(predicateClass) || !r_is_objc_ptr(handleClass)) return 0;
    uint64_t predicate = r_msg2(predicateClass,
        "predicateMatchingBundleIdentifier:", bundleString, 0, 0, 0);
    if (!r_is_objc_ptr(predicate)) return 0;
    uint64_t handle = r_msg2(handleClass, "handleForPredicate:error:",
                             predicate, 0, 0, 0);
    if (!r_is_objc_ptr(handle)) return 0;
    return (int)(r_msg2(handle, "rbs_pid", 0, 0, 0, 0) & 0xffffffffULL);
}

BOOL SamaeTerminusEnableJIT(NSString *bundleID, NSString **error) {
    if (!bundleID.length) {
        SetError(error, @"Choose an app to enable JIT for.");
        return NO;
    }
    NSString *identifier = [bundleID copy];
    __block int status = 0;
    BOOL ran = RunSpringBoardSession(^BOOL {
        uint64_t bundleString = r_cfstr(identifier.UTF8String);
        if (!bundleString) { status = ENOMEM; return NO; }
        int pid = JITPIDForBundleString(bundleString);
        uint64_t workspaceClass = r_class("LSApplicationWorkspace");
        uint64_t workspace = r_is_objc_ptr(workspaceClass)
            ? r_msg2(workspaceClass, "defaultWorkspace", 0, 0, 0, 0) : 0;
        if (pid <= 0) {
            if (!r_is_objc_ptr(workspace)) { status = ESRCH; return NO; }
            r_msg2_main(workspace, "openApplicationWithBundleID:",
                        bundleString, 0, 0, 0);
            for (int i = 0; i < 25 && pid <= 0; i++) {
                usleep(200000);
                pid = JITPIDForBundleString(bundleString);
            }
            if (pid <= 0) { status = ESRCH; return NO; }
        }
        if (pid == getpid()) { status = EPERM; return NO; }
        int rc = (int)r_dlsym_call(R_TIMEOUT, "ptrace", 14 /* PT_ATTACHEXC */,
                                   (uint64_t)pid, 0, 0, 0, 0, 0, 0);
        if (rc == -1 || !r_last_call_ok()) { status = EPERM; return NO; }
        usleep(100000);
        rc = (int)r_dlsym_call(R_TIMEOUT, "ptrace", 11 /* PT_DETACH */,
                               (uint64_t)pid, 0, 0, 0, 0, 0, 0);
        if (rc == -1 || !r_last_call_ok()) { status = EIO; return NO; }
        if (r_is_objc_ptr(workspace)) {
            r_msg2_main(workspace, "openApplicationWithBundleID:",
                        bundleString, 0, 0, 0);
        }
        return YES;
    }, error);
    if (!ran) {
        if (status != 0 && error) {
            SetError(error, [NSString stringWithFormat:
                @"JIT could not be enabled (error %d). The app must be signed with get-task-allow.", status]);
        }
    }
    return ran;
}

BOOL SamaeTerminusApplyCarPlayWithoutSiri(NSString **error) {
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"CarPlay tweaks are not available on iOS 27 beta builds.");
        return NO;
    }
    if (!BeginSession(error)) return NO;
    SamaeTerminusCarPlaySiriResult result = SamaeTerminusCarPlaySiriFailed;
    @try {
        result = SamaeTerminusCarPlaySiriApply();
    } @catch (NSException *exception) {
        printf("[CARPLAY] exception: %s\n", exception.reason.UTF8String);
        result = SamaeTerminusCarPlaySiriFailed;
    } @finally {
        EndSession();
    }
    if (result == SamaeTerminusCarPlaySiriApplied) return YES;
    if (result == SamaeTerminusCarPlaySiriNotConnected) {
        SetError(error, @"CarPlay isn't connected right now. Apply again while the car shows \"CarPlay Not Available\".");
    } else if (result == SamaeTerminusCarPlaySiriUnsupported) {
        SetError(error, @"This iOS version has no CarPlay Siri check that Samae knows. Nothing changed.");
    } else {
        SetError(error, @"CarPlay didn't accept the change. Check the session log for details.");
    }
    return NO;
}

BOOL SamaeTerminusApplyPowercuff(NSString *level, NSString **error) {
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"Powercuff is not available on iOS 27 beta builds.");
        return NO;
    }
    static NSSet<NSString *> *valid;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        valid = [NSSet setWithArray:@[@"off", @"nominal", @"light", @"moderate", @"heavy"]];
    });
    NSString *value = level.lowercaseString;
    if (![valid containsObject:value]) {
        SetError(error, @"Choose a Powercuff level: off, nominal, light, moderate or heavy.");
        return NO;
    }
    if (!BeginSession(error)) return NO;
    BOOL ok = NO;
    @try {
        ok = SamaeTerminusPowercuffApply(value.UTF8String);
    } @catch (NSException *exception) {
        printf("[POWERCUFF] exception: %s\n", exception.reason.UTF8String);
        ok = NO;
    } @finally {
        EndSession();
    }
    if (!ok) {
        SetError(error, @"thermalmonitord didn't accept the Powercuff level. Check the session log.");
    }
    return ok;
}

BOOL SamaeTerminusNamedProcessSessionsSupported(void) {
    return (TerminusDuoRemoteCallSupported() || TerminusA13LegacyDevice()) &&
           !terminus_backend_file_tools_only();
}

BOOL SamaeTerminusApplyCarrierAlias(NSArray<NSDictionary<NSString *, NSString *> *> *rules,
                                    NSString **error) {
    NSArray *copy = rules ? [rules copy] : @[];
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusCarrierAliasApplyInSession(copy);
    }, error);
}

BOOL SamaeTerminusStopCarrierAlias(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusCarrierAliasStopInSession();
    }, error);
}

static SamaeTerminusFastLockXConfig SamaeTerminusFastLockXConfigMake(
    BOOL pulse, BOOL unlock, BOOL diagnosticLogging, double retryIntervalSeconds) {
    if (!isfinite(retryIntervalSeconds) || retryIntervalSeconds <= 0.0) {
        retryIntervalSeconds = 0.3;
    }
    if (retryIntervalSeconds < 0.1) retryIntervalSeconds = 0.1;
    if (retryIntervalSeconds > 2.0) retryIntervalSeconds = 2.0;
    SamaeTerminusFastLockXConfig config = {
        .pulseBiometricRetry = pulse,
        .attemptUnlock = unlock,
        .blockOnMusic = false,
        .blockOnFlashlight = false,
        .blockOnLowPowerMode = false,
        .diagnosticLogging = diagnosticLogging,
        .retryIntervalSeconds = retryIntervalSeconds,
    };
    return config;
}

BOOL SamaeTerminusEnableFastLockX(BOOL diagnosticLogging,
                                  double retryIntervalSeconds,
                                  NSString **error) {
    SamaeTerminusFastLockXConfig config =
        SamaeTerminusFastLockXConfigMake(YES, YES, diagnosticLogging,
                                         retryIntervalSeconds);
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusFastLockXEnableAlwaysOnInSession(config);
    }, error);
}

BOOL SamaeTerminusDisableFastLockX(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusFastLockXDisableAlwaysOnInSession();
    }, error);
}

BOOL SamaeTerminusProbeFastLockX(NSString **error) {
    __block BOOL available = NO;
    BOOL ran = RunSpringBoardSession(^BOOL {
        available = SamaeTerminusFastLockXProbeInSession();
        return YES;
    }, error);
    if (!ran) return NO;
    if (!available) {
        SetError(error, @"FastLockX Lite couldn't find the required Lock Screen classes or unlock selectors on this iOS build.");
        return NO;
    }
    return YES;
}

BOOL SamaeTerminusTestFastLockX(BOOL diagnosticLogging,
                                double retryIntervalSeconds,
                                NSString **error) {
    SamaeTerminusFastLockXConfig config =
        SamaeTerminusFastLockXConfigMake(YES, YES, diagnosticLogging,
                                         retryIntervalSeconds);
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusFastLockXRunInSession(config);
    }, error);
}

NSArray<NSDictionary<NSString *, NSString *> *> *
SamaeTerminusCleanedCarrierAliasRules(NSArray<NSDictionary<NSString *, NSString *> *> *rules) {
    return SamaeTerminusCarrierAliasCleanRules(rules ?: @[]);
}

// MARK: - One-shot SpringBoard tweaks

typedef bool (*SamaeTerminusTweakApplyFunction)(void);

BOOL SamaeTerminusApplyOneShotTweaks(
    BOOL disableAppLibrary, BOOL disableIconFlyIn, BOOL hideNewAppDots,
    BOOL zeroWakeAnimation, BOOL zeroBacklightFade, BOOL doubleTapToLock,
    BOOL hideDockBackground, BOOL dockColorEnabled,
    double dockColorRed, double dockColorGreen, double dockColorBlue,
    double dockColorAlpha,
    BOOL hidePageDots, BOOL hidePageDotsEmpty,
    BOOL disableTodayView, BOOL spotlightDismiss,
    BOOL circleIconsEnabled, long circleIconsRoundness,
    unsigned circleIconsPlaces,
    BOOL dragCoefficientEnabled, double dragCoefficient,
    NSString **error) {
    if (dragCoefficient < 0.01) dragCoefficient = 0.01;
    if (dragCoefficient > 2.0) dragCoefficient = 2.0;
    if (circleIconsRoundness < SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN)
        circleIconsRoundness = SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN;
    if (circleIconsRoundness > SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX)
        circleIconsRoundness = SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX;
    static const struct {
        SamaeTerminusTweak tweak;
        SamaeTerminusTweakApplyFunction apply;
    } tweaks[] = {
        { SamaeTerminusTweakAppLibrary,    SamaeTerminusTweakDisableAppLibraryInSession },
        { SamaeTerminusTweakIconFlyIn,     SamaeTerminusTweakDisableIconFlyInInSession },
        { SamaeTerminusTweakNewAppDots,    SamaeTerminusTweakHideNewAppDotsInSession },
        { SamaeTerminusTweakWakeAnimation, SamaeTerminusTweakZeroWakeAnimationInSession },
        { SamaeTerminusTweakBacklightFade, SamaeTerminusTweakZeroBacklightFadeInSession },
        { SamaeTerminusTweakDoubleTapLock, SamaeTerminusTweakDoubleTapToLockInSession },
        { SamaeTerminusTweakDockBackground, SamaeTerminusTweakHideDockBackgroundInSession },
        { SamaeTerminusTweakTodayView,    SamaeTerminusTweakDisableTodayViewInSession },
        { SamaeTerminusTweakSpotlightReturn, SamaeTerminusTweakNoSpotlightReturnInSession },
    };
    // Blocks cannot capture C arrays, so keep the selection in a scalar mask.
    uint32_t selectionMask =
        (disableAppLibrary ? (1u << 0) : 0u) |
        (disableIconFlyIn ? (1u << 1) : 0u) |
        (hideNewAppDots ? (1u << 2) : 0u) |
        (zeroWakeAnimation ? (1u << 3) : 0u) |
        (zeroBacklightFade ? (1u << 4) : 0u) |
        (doubleTapToLock ? (1u << 5) : 0u) |
        (hideDockBackground ? (1u << 6) : 0u) |
        (disableTodayView ? (1u << 7) : 0u) |
        (spotlightDismiss ? (1u << 8) : 0u);
    return RunSpringBoardSession(^BOOL {
        BOOL ok = YES;
        for (NSUInteger i = 0; i < sizeof(tweaks) / sizeof(tweaks[0]); i++) {
            if (selectionMask & (1u << i)) {
                if (!tweaks[i].apply()) ok = NO;
            } else if (SamaeTerminusTweakUndoPending(tweaks[i].tweak)) {
                if (!SamaeTerminusTweakUndoInSession(tweaks[i].tweak)) ok = NO;
            }
        }
        if (hidePageDots) {
            if (!SamaeTerminusTweakHidePageDotsInSession(hidePageDotsEmpty)) ok = NO;
        } else if (SamaeTerminusTweakUndoPending(SamaeTerminusTweakPageDots)) {
            if (!SamaeTerminusTweakUndoInSession(SamaeTerminusTweakPageDots)) ok = NO;
        }
        if (hideDockBackground) {
            const double rgba[4] = {
                dockColorRed, dockColorGreen, dockColorBlue, dockColorAlpha
            };
            if (!SamaeTerminusTweakColorDockInSession(dockColorEnabled ? rgba : NULL))
                ok = NO;
        }
        if (dragCoefficientEnabled) {
            if (!SamaeTerminusDragCoefficientApply(dragCoefficient)) ok = NO;
        } else if (SamaeTerminusTweakUndoPending(SamaeTerminusTweakDragCoefficient)) {
            if (!SamaeTerminusTweakUndoInSession(SamaeTerminusTweakDragCoefficient)) ok = NO;
        }
        if (circleIconsEnabled) {
            if (!SamaeTerminusCircleIconsApplyInSession(circleIconsRoundness,
                                                         circleIconsPlaces)) ok = NO;
        } else {
            (void)SamaeTerminusCircleIconsStopInSession();
        }
        return ok;
    }, error);
}

BOOL SamaeTerminusUndoOneShotTweaks(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        BOOL ok = YES;
        for (int i = 0; i < SamaeTerminusTweakCount; i++) {
            SamaeTerminusTweak tweak = (SamaeTerminusTweak)i;
            if (SamaeTerminusTweakUndoPending(tweak) &&
                !SamaeTerminusTweakUndoInSession(tweak)) {
                ok = NO;
            }
        }
        (void)SamaeTerminusCircleIconsStopInSession();
        return ok;
    }, error);
}

BOOL SamaeTerminusApplyCircleIcons(long roundness, unsigned places, NSString **error) {
    if (roundness < SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN)
        roundness = SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN;
    if (roundness > SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX)
        roundness = SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX;
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusCircleIconsApplyInSession(roundness, places);
    }, error);
}

BOOL SamaeTerminusStopCircleIcons(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusCircleIconsStopInSession();
    }, error);
}

BOOL SamaeTerminusIconLayoutBackupSaveAndWatch(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIconLayoutBackupSaveAndWatchInSession();
    }, error);
}

BOOL SamaeTerminusIconLayoutBackupRestore(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIconLayoutBackupRestoreInSession(false);
    }, error);
}

BOOL SamaeTerminusIconLayoutBackupRestorePrevious(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIconLayoutBackupRestoreInSession(true);
    }, error);
}

BOOL SamaeTerminusIconLayoutBackupRestoreImported(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIconLayoutBackupRestoreImportedInSession();
    }, error);
}

NSData *SamaeTerminusIconLayoutBackupRead(NSString **problem) {
    if (!SamaeTerminusIconLayoutFileReady()) {
        if (problem) *problem = @"The icon layout folder could not be opened.";
        return nil;
    }
    return SamaeTerminusIconLayoutFileRead(problem);
}

BOOL SamaeTerminusIconLayoutBackupImport(NSData *data, NSString **problem) {
    if (!SamaeTerminusIconLayoutFileReady()) {
        if (problem) *problem = @"The icon layout folder could not be opened.";
        return NO;
    }
    return SamaeTerminusIconLayoutFileImport(data, problem);
}

BOOL SamaeTerminusIconLayoutBackupStop(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusIconLayoutBackupStopInSession();
    }, error);
}

BOOL SamaeTerminusApplyLayoutExtras(
    double homeExtraLeft, double homeExtraRight,
    double homeExtraTop, double homeExtraBottom,
    double dockExtraLeft, double dockExtraRight,
    double homeScale, double dockScale,
    double homeBadgeScale, double dockBadgeScale,
    NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusLayoutExtrasApplyInSession(
            homeExtraLeft, homeExtraRight, homeExtraTop, homeExtraBottom,
            dockExtraLeft, dockExtraRight, homeScale, dockScale,
            homeBadgeScale, dockBadgeScale);
    }, error);
}

BOOL SamaeTerminusRestoreLayoutExtras(NSString **error) {
    return RunSpringBoardSession(^BOOL {
        return SamaeTerminusLayoutExtrasRestoreInSession();
    }, error);
}

void SamaeTerminusPrepareLayoutExtras(void) {
    SamaeTerminusLayoutExtrasPrepareDeviceInfo();
}

// MARK: - Live Tweaks session

static NiceBarLiteConfig SamaeTerminusLiveDefaultNiceBarConfig(void) {
    NiceBarLiteConfig cfg;
    memset(&cfg, 0, sizeof(cfg));
    cfg.celsius = true;
    cfg.updateMask = UINT32_MAX;
    // Keep live tweaks in step with the default apply path (upstream default).
    cfg.backgroundOpacity = 0.92;
    for (int i = 0; i < NiceBarLiteSlotCount; i++) {
        cfg.slots[i].customText = "";
        cfg.slots[i].timeFormat = "HH:mm";
        cfg.slots[i].weatherText = "Weather --";
        cfg.slots[i].systemLanguage = "en";
    }
    cfg.slots[NiceBarLiteSlotTopLeft].kind = NiceBarLiteContentTimeFormat;
    cfg.slots[NiceBarLiteSlotTopRight].kind = NiceBarLiteContentSystem;
    cfg.slots[NiceBarLiteSlotTopRight].systemItem = NiceBarLiteSystemBatteryPercent;
    cfg.slots[NiceBarLiteSlotBottomLeft].kind = NiceBarLiteContentSystem;
    cfg.slots[NiceBarLiteSlotBottomLeft].systemItem = NiceBarLiteSystemFreeRAM;
    return cfg;
}

static void *SamaeTerminusLiveTweaksLoop(void *argument) {
    (void)argument;
    int failures = 0;
    while (!atomic_load(&gSamaeLiveStop)) {
        if (!remote_call_duo_session_active()) {
            atomic_store(&gSamaeLiveFailed, 1);
            break;
        }
        BOOL roundOK = YES;
        if (gSamaeLiveStatBar) {
            roundOK &= SamaeTerminusStatBarApplyInSession(gSamaeLiveStatCelsius,
                gSamaeLiveStatNetwork, gSamaeLiveStatCPU, gSamaeLiveStatLabels,
                gSamaeLiveStatNetworkOnly);
        }
        if (gSamaeLiveNSBar) {
            roundOK &= SamaeTerminusNSBarApplyInSession(
                (NSBarPosition)gSamaeLiveNSBarPosition,
                gSamaeLiveNSBarTransparent);
        }
        if (gSamaeLiveNiceBar) {
            NiceBarLiteConfig cfg = SamaeTerminusLiveDefaultNiceBarConfig();
            roundOK &= SamaeTerminusNiceBarLiteApplyInSession(cfg);
        }
        if (roundOK) {
            failures = 0;
        } else if (++failures >= 3) {
            atomic_store(&gSamaeLiveFailed, 1);
            break;
        }
        for (int i = 0; i < 10 && !atomic_load(&gSamaeLiveStop); i++) {
            usleep(100000);
        }
    }
    atomic_store(&gSamaeLiveThreadRunning, 0);
    return NULL;
}

BOOL SamaeTerminusLiveTweaksSupported(void) {
    return TerminusDuoLiveSessionSupported() ? YES : NO;
}

BOOL SamaeTerminusLiveTweaksActive(void) {
    return atomic_load(&gSamaeLiveActive) != 0;
}

BOOL SamaeTerminusLiveTweaksHealthy(void) {
    return atomic_load(&gSamaeLiveActive) != 0 &&
           !atomic_load(&gSamaeLiveFailed) &&
           atomic_load(&gSamaeLiveThreadStarted) != 0;
}

BOOL SamaeTerminusStartLiveTweaks(
    BOOL statBar, BOOL statCelsius, BOOL statNetwork, BOOL statCPU,
    BOOL statLabels, BOOL statNetworkOnly,
    BOOL nsBar, NSInteger nsBarPosition, BOOL nsBarTransparent, BOOL niceBar,
    NSString **error) {
    if (atomic_load(&gSamaeLiveActive)) {
        SetError(error, @"Live Tweaks mode is already running.");
        return NO;
    }
    if (!statBar && !nsBar && !niceBar) {
        SetError(error, @"Select at least one live tweak to run.");
        return NO;
    }
    if (terminus_backend_file_tools_only()) {
        SetError(error, @"SpringBoard tweaks are not available on iOS 27 beta builds.");
        return NO;
    }
    if (!TerminusDuoLiveSessionSupported()) {
        SetError(error, @"Live Tweaks needs the local Duo SpringBoard session and its main-run-loop pump.");
        return NO;
    }
    if (!BeginSession(error)) return NO;
    if (TerminusDuoSessionUsedUp()) {
        EndSession();
        SetError(error, @"The SpringBoard worker has exited, so reopen Samae before starting Live Tweaks.");
        return NO;
    }
    if (!EnsureDuoSpringBoardSession(error)) {
        EndSession();
        return NO;
    }

    gSamaeLiveStatBar = statBar;
    gSamaeLiveStatCelsius = statCelsius;
    gSamaeLiveStatNetwork = statNetwork;
    gSamaeLiveStatCPU = statCPU;
    gSamaeLiveStatLabels = statLabels;
    gSamaeLiveStatNetworkOnly = statNetworkOnly;
    gSamaeLiveNSBar = nsBar;
    gSamaeLiveNSBarPosition = nsBarPosition;
    gSamaeLiveNSBarTransparent = nsBarTransparent;
    gSamaeLiveNiceBar = niceBar;
    atomic_store(&gSamaeLiveStop, 0);
    atomic_store(&gSamaeLiveFailed, 0);
    atomic_store(&gSamaeLiveActive, 1);
    remote_call_set_live_main_loop_pump(YES, 25);

    BOOL initialOK = YES;
    if (statBar) {
        initialOK &= SamaeTerminusStatBarApplyInSession(statCelsius, statNetwork,
            statCPU, statLabels, statNetworkOnly);
    }
    if (nsBar) {
        initialOK &= SamaeTerminusNSBarApplyInSession(
            (NSBarPosition)nsBarPosition, nsBarTransparent);
    }
    if (niceBar) {
        NiceBarLiteConfig cfg = SamaeTerminusLiveDefaultNiceBarConfig();
        initialOK &= SamaeTerminusNiceBarLiteApplyInSession(cfg);
    }
    if (!initialOK) {
        if (nsBar) (void)SamaeTerminusNSBarStopInSession();
        if (niceBar) (void)SamaeTerminusNiceBarLiteStopInSession();
        if (statBar) (void)SamaeTerminusStatBarStopInSession();
        remote_call_set_live_main_loop_pump(NO, 0);
        TerminusDuoGeneralSessionStop();
        atomic_store(&gSamaeLiveActive, 0);
        EndSession();
        SetError(error, @"SpringBoard did not accept the selected live tweaks.");
        return NO;
    }
    atomic_store(&gSamaeLiveThreadRunning, 1);
    if (pthread_create(&gSamaeLiveThread, NULL,
                       SamaeTerminusLiveTweaksLoop, NULL) != 0) {
        atomic_store(&gSamaeLiveThreadRunning, 0);
        if (nsBar) (void)SamaeTerminusNSBarStopInSession();
        if (niceBar) (void)SamaeTerminusNiceBarLiteStopInSession();
        if (statBar) (void)SamaeTerminusStatBarStopInSession();
        remote_call_set_live_main_loop_pump(NO, 0);
        TerminusDuoGeneralSessionStop();
        atomic_store(&gSamaeLiveActive, 0);
        EndSession();
        SetError(error, @"Live Tweaks could not start its update loop.");
        return NO;
    }
    atomic_store(&gSamaeLiveThreadStarted, 1);
    EndSession();
    return YES;
}

void SamaeTerminusStopLiveTweaks(void) {
    if (!atomic_load(&gSamaeLiveActive)) return;
    atomic_store(&gSamaeLiveStop, 1);
    // Wait for the update thread to finish its current tick. The thread does
    // not hold TweakLock while it works, so join it before taking the lock.
    if (atomic_load(&gSamaeLiveThreadStarted)) {
        (void)pthread_join(gSamaeLiveThread, NULL);
        atomic_store(&gSamaeLiveThreadStarted, 0);
    }
    atomic_store(&gSamaeLiveThreadRunning, 0);
    [TweakLock() lock];
    if (TerminusDuoGeneralSessionActive()) {
        if (gSamaeLiveNSBar) (void)SamaeTerminusNSBarStopInSession();
        if (gSamaeLiveNiceBar) (void)SamaeTerminusNiceBarLiteStopInSession();
        if (gSamaeLiveStatBar) (void)SamaeTerminusStatBarStopInSession();
    }
    remote_call_set_live_main_loop_pump(NO, 0);
    if (TerminusDuoGeneralSessionActive()) {
        TerminusDuoGeneralSessionStop();
    }
    atomic_store(&gSamaeLiveActive, 0);
    atomic_store(&gSamaeLiveFailed, 0);
    atomic_store(&gSamaeLiveStop, 0);
    [TweakLock() unlock];
}
