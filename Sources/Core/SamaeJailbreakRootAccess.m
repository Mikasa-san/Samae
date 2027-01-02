// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeJailbreakRootAccess.m
//  One-shot root helper launcher for Samae JB.
//

#import "SamaeJailbreakRootAccess.h"

#import <dlfcn.h>
#import <dispatch/dispatch.h>
#import <errno.h>
#import <signal.h>
#import <spawn.h>
#import <stdlib.h>
#import <string.h>
#import <sys/wait.h>
#import <unistd.h>

extern char **environ;

#define POSIX_SPAWN_PERSONA_FLAGS_OVERRIDE 1

typedef int (*SamaeSetPersonaFn)(const posix_spawnattr_t *, uid_t, uint32_t);
typedef int (*SamaeSetPersonaIDFn)(const posix_spawnattr_t *, uid_t);

static NSString *SamaeRootHelperErrorFromData(NSData *data, int status) {
    NSString *message = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    message = [message stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (message.length > 0) return message;
    return [NSString stringWithFormat:@"root helper exited with status %d", status];
}

static NSString *SamaeRootHelperPath(void) {
    return [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:@"Helpers/SamaeRootHelper"];
}

BOOL SamaeJailbreakRootHelperPresent(void) {
    NSString *path = SamaeRootHelperPath();
    return path.length > 0 && access(path.fileSystemRepresentation, X_OK) == 0;
}

// Returns YES when the child was spawned. status receives the helper exit code
// (or 128 + signal). error receives stderr when the helper or the spawn failed.
static BOOL SamaeRunRootHelper(NSArray<NSString *> *arguments, NSData * _Nullable input,
                               BOOL usePersona, int *status,
                               NSString * _Nullable * _Nullable error) {
    NSString *helper = SamaeRootHelperPath();
    if (access(helper.fileSystemRepresentation, X_OK) != 0) {
        if (error) *error = [NSString stringWithFormat:@"%@ is not executable", helper];
        return NO;
    }

    // A failed helper must not send SIGPIPE through the app when the input
    // pipe closes before the helper reads it.
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        signal(SIGPIPE, SIG_IGN);
    });

    NSMutableArray<NSString *> *all = [NSMutableArray arrayWithObject:helper];
    [all addObjectsFromArray:arguments];
    NSUInteger count = all.count;
    char **argv = calloc(count + 1, sizeof(char *));
    if (!argv) {
        if (error) *error = @"out of memory";
        return NO;
    }
    for (NSUInteger index = 0; index < count; index++) {
        argv[index] = strdup(all[index].UTF8String);
        if (!argv[index]) {
            for (NSUInteger prior = 0; prior < index; prior++) free(argv[prior]);
            free(argv);
            if (error) *error = @"out of memory";
            return NO;
        }
    }

    posix_spawnattr_t attributes;
    posix_spawnattr_init(&attributes);
    if (usePersona) {
        SamaeSetPersonaFn setPersona = (SamaeSetPersonaFn)dlsym(RTLD_DEFAULT,
            "posix_spawnattr_set_persona_np");
        SamaeSetPersonaIDFn setUID = (SamaeSetPersonaIDFn)dlsym(RTLD_DEFAULT,
            "posix_spawnattr_set_persona_uid_np");
        SamaeSetPersonaIDFn setGID = (SamaeSetPersonaIDFn)dlsym(RTLD_DEFAULT,
            "posix_spawnattr_set_persona_gid_np");
        if (!setPersona || !setUID || !setGID
            || setPersona(&attributes, 99, POSIX_SPAWN_PERSONA_FLAGS_OVERRIDE) != 0
            || setUID(&attributes, 0) != 0
            || setGID(&attributes, 0) != 0) {
            posix_spawnattr_destroy(&attributes);
            for (NSUInteger index = 0; index < count; index++) free(argv[index]);
            free(argv);
            if (error) *error = @"root persona is unavailable";
            return NO;
        }
    }

    int inputPipe[2] = { -1, -1 };
    int errorPipe[2] = { -1, -1 };
    if (pipe(inputPipe) != 0 || pipe(errorPipe) != 0) {
        int savedErrno = errno;
        if (inputPipe[0] >= 0) { close(inputPipe[0]); close(inputPipe[1]); }
        if (errorPipe[0] >= 0) { close(errorPipe[0]); close(errorPipe[1]); }
        posix_spawnattr_destroy(&attributes);
        for (NSUInteger index = 0; index < count; index++) free(argv[index]);
        free(argv);
        if (error) *error = [NSString stringWithFormat:@"could not create helper pipes: %s",
                             strerror(savedErrno)];
        return NO;
    }

    posix_spawn_file_actions_t actions;
    posix_spawn_file_actions_init(&actions);
    posix_spawn_file_actions_adddup2(&actions, inputPipe[0], STDIN_FILENO);
    posix_spawn_file_actions_adddup2(&actions, errorPipe[1], STDERR_FILENO);
    posix_spawn_file_actions_addclose(&actions, inputPipe[0]);
    posix_spawn_file_actions_addclose(&actions, inputPipe[1]);
    posix_spawn_file_actions_addclose(&actions, errorPipe[0]);
    posix_spawn_file_actions_addclose(&actions, errorPipe[1]);

    pid_t pid = 0;
    int spawnError = posix_spawn(&pid, helper.fileSystemRepresentation, &actions,
                                 &attributes, argv, environ);
    posix_spawn_file_actions_destroy(&actions);
    posix_spawnattr_destroy(&attributes);
    for (NSUInteger index = 0; index < count; index++) free(argv[index]);
    free(argv);
    close(inputPipe[0]);
    close(errorPipe[1]);
    if (spawnError != 0) {
        close(inputPipe[1]);
        close(errorPipe[0]);
        if (error) *error = [NSString stringWithFormat:@"could not launch the helper: %s",
                             strerror(spawnError)];
        return NO;
    }

    const unsigned char *bytes = input.bytes;
    size_t remaining = input.length;
    while (remaining > 0) {
        ssize_t written = write(inputPipe[1], bytes, remaining);
        if (written > 0) {
            bytes += written;
            remaining -= (size_t)written;
        } else if (written < 0 && errno != EINTR) {
            break;
        }
    }
    close(inputPipe[1]);

    NSMutableData *stderrData = [NSMutableData data];
    unsigned char buffer[4096];
    for (;;) {
        ssize_t got = read(errorPipe[0], buffer, sizeof(buffer));
        if (got > 0) {
            [stderrData appendBytes:buffer length:(NSUInteger)got];
        } else if (got < 0 && errno == EINTR) {
            continue;
        } else {
            break;
        }
    }
    close(errorPipe[0]);

    int waitStatus = 0;
    while (waitpid(pid, &waitStatus, 0) < 0 && errno == EINTR) {}
    int result;
    if (WIFEXITED(waitStatus)) {
        result = WEXITSTATUS(waitStatus);
    } else if (WIFSIGNALED(waitStatus)) {
        result = 128 + WTERMSIG(waitStatus);
    } else {
        result = 1;
    }
    if (status) *status = result;
    if (result != 0 && error) {
        *error = SamaeRootHelperErrorFromData(stderrData, result);
    }
    return YES;
}

// The Debian packages install the helper setuid-root as a fallback. TrollStore
// cannot set that bit, so the app's persona-management entitlement launches it
// as uid 0 there. Try the persona first, then the setuid copy when the helper
// reports that it did not get root.
static BOOL SamaeRunRootHelperWithFallback(NSArray<NSString *> *arguments,
                                           NSData * _Nullable input,
                                           NSString * _Nullable * _Nullable error) {
    int status = -1;
    NSString *firstError = nil;
    BOOL spawned = SamaeRunRootHelper(arguments, input, YES, &status, &firstError);
    if (spawned && status == 0) return YES;
    if (spawned && status == 76) {
        if (error) *error = firstError;
        return NO;
    }

    int plainStatus = -1;
    NSString *plainError = nil;
    BOOL plainSpawned = SamaeRunRootHelper(arguments, input, NO, &plainStatus, &plainError);
    if (plainSpawned && plainStatus == 0) return YES;
    if (error) *error = plainError.length > 0 ? plainError : firstError;
    return NO;
}

BOOL SamaeJailbreakRootProbe(NSString * _Nullable * _Nullable error) {
    return SamaeRunRootHelperWithFallback(@[@"probe"], [NSData data], error);
}

BOOL SamaeJailbreakRootWrite(NSString *path, NSData *data, BOOL create,
                             NSString * _Nullable * _Nullable error) {
    if (path.length == 0 || path.UTF8String[0] != '/') {
        if (error) *error = @"target path must be absolute";
        return NO;
    }
    return SamaeRunRootHelperWithFallback(@[@"write", path, create ? @"create" : @"existing"],
                                          data, error);
}

BOOL SamaeJailbreakRootRemove(NSString *path, NSString * _Nullable * _Nullable error) {
    if (path.length == 0 || path.UTF8String[0] != '/') {
        if (error) *error = @"target path must be absolute";
        return NO;
    }
    return SamaeRunRootHelperWithFallback(@[@"remove", path], [NSData data], error);
}
