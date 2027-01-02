// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeRootHelper
//  One-shot privileged file writer for Samae JB.
//
//  The app runs as mobile. Some supported data-volume files (for example the
//  configuration-profile plists) are root-owned, so a no-sandbox app still
//  cannot open them for writing. The app launches this helper with the root
//  persona when available, or uses the setuid-root copy installed by the
//  Debian maintainer scripts. It is not a daemon and exits after one write or
//  removal.
//
//  Only the SamaeJB executable inside the same bundle may invoke it. The check
//  uses the real helper path and the process executable path reported by the
//  kernel, not caller-controlled argv[0] text.
//

#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <mach-o/dyld.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/sysctl.h>
#include <sys/types.h>
#include <unistd.h>

enum {
    ROOT_HELPER_OK = 0,
    ROOT_HELPER_IO = 1,
    ROOT_HELPER_USAGE = 64,
    ROOT_HELPER_PARENT = 76,
    ROOT_HELPER_NOT_ROOT = 77,
};

static const uint32_t lockMask = (uint32_t)UF_IMMUTABLE | (uint32_t)UF_APPEND;
static const size_t maxInput = 32 * 1024 * 1024;
static const char *helperSuffix = "/Helpers/SamaeRootHelper";

static int failErrno(const char *what, const char *path, int error) {
    if (path) fprintf(stderr, "%s %s: %s\n", what, path, strerror(error));
    else fprintf(stderr, "%s: %s\n", what, strerror(error));
    return ROOT_HELPER_IO;
}

static int kernelParentExecutable(char *out, size_t outSize) {
    int mib[3] = { CTL_KERN, KERN_PROCARGS2, (int)getppid() };
    size_t size = 0;
    if (sysctl(mib, 3, NULL, &size, NULL, 0) != 0 || size < sizeof(int)) return -1;
    char *buffer = malloc(size);
    if (!buffer) return -1;
    if (sysctl(mib, 3, buffer, &size, NULL, 0) != 0) {
        free(buffer);
        return -1;
    }
    const char *path = buffer + sizeof(int);
    size_t remaining = size - sizeof(int);
    size_t length = strnlen(path, remaining);
    if (length == 0 || length >= outSize) {
        free(buffer);
        return -1;
    }
    memcpy(out, path, length);
    out[length] = '\0';
    free(buffer);
    return 0;
}

// The helper lives at <app>/Helpers/SamaeRootHelper and is only valid when the
// sponsoring executable is <app>/SamaeJB. Both paths are canonicalized so a
// RootHide jbroot symlink cannot alter the comparison.
static int parentIsSamaeJB(void) {
    char imagePath[PATH_MAX];
    uint32_t imageSize = (uint32_t)sizeof(imagePath);
    if (_NSGetExecutablePath(imagePath, &imageSize) != 0) return 0;
    char helperReal[PATH_MAX];
    if (!realpath(imagePath, helperReal)) return 0;
    size_t helperLength = strlen(helperReal);
    size_t suffixLength = strlen(helperSuffix);
    if (helperLength <= suffixLength
        || strcmp(helperReal + helperLength - suffixLength, helperSuffix) != 0) {
        return 0;
    }
    char expectedParent[PATH_MAX];
    int wrote = snprintf(expectedParent, sizeof(expectedParent), "%.*s/SamaeJB",
                         (int)(helperLength - suffixLength), helperReal);
    if (wrote <= 0 || (size_t)wrote >= sizeof(expectedParent)) return 0;

    char parent[PATH_MAX];
    if (kernelParentExecutable(parent, sizeof(parent)) != 0) return 0;
    char parentReal[PATH_MAX];
    if (!realpath(parent, parentReal)) return 0;
    return strcmp(expectedParent, parentReal) == 0;
}

static int readInput(unsigned char **bytes, size_t *length) {
    size_t capacity = 64 * 1024;
    size_t used = 0;
    unsigned char *buffer = malloc(capacity);
    if (!buffer) return ROOT_HELPER_IO;
    for (;;) {
        if (used == capacity) {
            if (capacity >= maxInput) {
                free(buffer);
                fprintf(stderr, "write: input is larger than %zu bytes\n", maxInput);
                return ROOT_HELPER_IO;
            }
            size_t next = capacity * 2;
            if (next > maxInput) next = maxInput;
            unsigned char *grown = realloc(buffer, next);
            if (!grown) {
                free(buffer);
                return ROOT_HELPER_IO;
            }
            buffer = grown;
            capacity = next;
        }
        ssize_t got = read(STDIN_FILENO, buffer + used, capacity - used);
        if (got > 0) {
            used += (size_t)got;
        } else if (got == 0) {
            break;
        } else if (errno != EINTR) {
            int error = errno;
            free(buffer);
            return failErrno("read stdin:", NULL, error);
        }
    }
    *bytes = buffer;
    *length = used;
    return ROOT_HELPER_OK;
}

static int writeAll(int fd, const unsigned char *bytes, size_t length) {
    size_t written = 0;
    while (written < length) {
        ssize_t count = write(fd, bytes + written, length - written);
        if (count > 0) {
            written += (size_t)count;
        } else if (count < 0 && errno != EINTR) {
            return -1;
        }
    }
    return 0;
}

static int restoreLockFlags(const char *path, uint32_t saved) {
    if (saved == 0) return 0;
    struct stat current;
    if (lstat(path, &current) != 0) return -1;
    uint32_t wanted = (uint32_t)current.st_flags | saved;
    if ((uint32_t)current.st_flags == wanted) return 0;
    return lchflags(path, wanted);
}

static int writeTarget(const char *path, int create) {
    struct stat before;
    int exists = 0;
    if (lstat(path, &before) == 0) {
        if (!S_ISREG(before.st_mode)) {
            fprintf(stderr, "write %s: not a regular file\n", path);
            return ROOT_HELPER_IO;
        }
        exists = 1;
    } else if (errno != ENOENT) {
        return failErrno("stat", path, errno);
    }
    if (!exists && !create) {
        fprintf(stderr, "write %s: No such file or directory\n", path);
        return ROOT_HELPER_IO;
    }

    uint32_t savedFlags = exists ? ((uint32_t)before.st_flags & lockMask) : 0;
    if (savedFlags != 0) {
        if (lchflags(path, (uint32_t)before.st_flags & ~lockMask) != 0) {
            return failErrno("unlock", path, errno);
        }
    }

    unsigned char *bytes = NULL;
    size_t length = 0;
    int result = readInput(&bytes, &length);
    if (result != ROOT_HELPER_OK) {
        restoreLockFlags(path, savedFlags);
        return result;
    }

    int flags = O_WRONLY | O_NOFOLLOW | O_TRUNC;
    if (!exists) flags |= O_CREAT;
    int fd = open(path, flags, 0644);
    if (fd < 0) {
        int error = errno;
        free(bytes);
        restoreLockFlags(path, savedFlags);
        return failErrno("open", path, error);
    }
    if (!exists && fchmod(fd, 0644) != 0) {
        int error = errno;
        close(fd);
        free(bytes);
        return failErrno("chmod", path, error);
    }
    if (writeAll(fd, bytes, length) != 0) {
        int error = errno;
        close(fd);
        free(bytes);
        restoreLockFlags(path, savedFlags);
        return failErrno("write", path, error);
    }
    if (fsync(fd) != 0) {
        int error = errno;
        close(fd);
        free(bytes);
        restoreLockFlags(path, savedFlags);
        return failErrno("fsync", path, error);
    }
    if (close(fd) != 0) {
        int error = errno;
        free(bytes);
        restoreLockFlags(path, savedFlags);
        return failErrno("close", path, error);
    }
    free(bytes);
    if (restoreLockFlags(path, savedFlags) != 0) {
        return failErrno("restore flags", path, errno);
    }
    return ROOT_HELPER_OK;
}

static int removeTarget(const char *path) {
    struct stat before;
    if (lstat(path, &before) != 0) {
        if (errno == ENOENT) return ROOT_HELPER_OK;
        return failErrno("stat", path, errno);
    }
    if (!S_ISREG(before.st_mode)) {
        fprintf(stderr, "remove %s: not a regular file\n", path);
        return ROOT_HELPER_IO;
    }
    uint32_t savedFlags = (uint32_t)before.st_flags & lockMask;
    if (savedFlags != 0
        && lchflags(path, (uint32_t)before.st_flags & ~lockMask) != 0) {
        return failErrno("unlock", path, errno);
    }
    if (unlink(path) != 0) return failErrno("unlink", path, errno);
    return ROOT_HELPER_OK;
}

int main(int argc, char *argv[]) {
    if (!parentIsSamaeJB()) {
        fprintf(stderr, "unauthorized caller\n");
        return ROOT_HELPER_PARENT;
    }
    if (geteuid() != 0) {
        fprintf(stderr, "not running as root\n");
        return ROOT_HELPER_NOT_ROOT;
    }
    if (argc < 2) {
        fprintf(stderr, "usage: SamaeRootHelper probe | write <path> <create|existing> | remove <path>\n");
        return ROOT_HELPER_USAGE;
    }
    if (strcmp(argv[1], "probe") == 0) {
        return ROOT_HELPER_OK;
    }
    if (argc < 3 || argv[2][0] != '/') {
        fprintf(stderr, "path must be absolute\n");
        return ROOT_HELPER_USAGE;
    }
    if (strcmp(argv[1], "write") == 0) {
        if (argc != 4 || (strcmp(argv[3], "create") != 0 && strcmp(argv[3], "existing") != 0)) {
            fprintf(stderr, "write requires create or existing\n");
            return ROOT_HELPER_USAGE;
        }
        return writeTarget(argv[2], strcmp(argv[3], "create") == 0);
    }
    if (strcmp(argv[1], "remove") == 0) {
        if (argc != 3) {
            fprintf(stderr, "remove takes one path\n");
            return ROOT_HELPER_USAGE;
        }
        return removeTarget(argv[2]);
    }
    fprintf(stderr, "unknown operation: %s\n", argv[1]);
    return ROOT_HELPER_USAGE;
}
