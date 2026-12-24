// SPDX-License-Identifier: GPL-3.0-only
//
//  CacheTokenAccess.m
//  Splork
//
//  Samae integration: keeps the latest unified acquisition route
//  (LiveContainer protection, crash-recoverable App Group race, legacy
//  Caches-symlink path). The standalone Splork read/test/write/restore PoC
//  helpers are intentionally omitted; Samae reads and writes through
//  MobileGestaltStore after the scope is consumed.

#import "CacheTokenAccess.h"
#import "Hotd0gShim.h"

#import <dlfcn.h>
#import <objc/message.h>
#import <errno.h>
#import <pthread.h>
#import <stdarg.h>
#import <string.h>
#import <sys/stat.h>
#import <time.h>
#import <unistd.h>
#import <xpc/xpc.h>

static NSString *const kMGContainer =
    @"/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache";
static NSString *const kMGCaches =
    @"/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches";
static NSString *const kMGAppGroupParent =
    @"/private/var/mobile/Containers/Shared/AppGroup";

static void MLog(NSMutableArray<NSString *> * _Nullable lines, NSString *format, ...) NS_FORMAT_FUNCTION(2, 3);
static void MLog(NSMutableArray<NSString *> * _Nullable lines, NSString *format, ...) {
    va_list arguments;
    va_start(arguments, format);
    NSString *line = [[NSString alloc] initWithFormat:format arguments:arguments];
    va_end(arguments);
    if (lines) [lines addObject:line];
}

typedef struct {
    void *(*q_create)(void);
    void (*q_free)(void *);
    void (*set_class)(void *, uint64_t);
    void (*set_groups)(void *, xpc_object_t);
    void (*set_flags)(void *, uint64_t);
    void (*set_part)(void *, uint64_t);
    int (*q_iter)(void *, id);
    char *(*c_tok)(void *);
    const char *(*o_path)(void *);
    int64_t (*consume)(const char *);
} MGAPI;

static MGAPI gAPI;
static BOOL gAPILoaded;
static NSLock *gAcquireLock;

static NSLock *MGLock(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{ gAcquireLock = [NSLock new]; });
    return gAcquireLock;
}

static BOOL MGLoadAPI(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        memset(&gAPI, 0, sizeof(gAPI));
        void *library = dlopen("/usr/lib/system/libsystem_containermanager.dylib", RTLD_NOW | RTLD_LOCAL);
        if (library) {
            gAPI.q_create = dlsym(library, "container_query_create");
            gAPI.q_free = dlsym(library, "container_query_free");
            gAPI.set_class = dlsym(library, "container_query_set_class");
            gAPI.set_groups = dlsym(library, "container_query_set_group_identifiers");
            gAPI.set_flags = dlsym(library, "container_query_operation_set_flags");
            gAPI.set_part = dlsym(library, "container_query_operation_set_part");
            gAPI.q_iter = dlsym(library, "container_query_iterate_results_sync");
            gAPI.c_tok = dlsym(library, "container_copy_sandbox_token");
            gAPI.o_path = dlsym(library, "container_object_get_path");
        }
        gAPI.consume = dlsym(RTLD_DEFAULT, "sandbox_extension_consume");
        gAPILoaded = gAPI.q_create && gAPI.q_free && gAPI.set_class && gAPI.set_groups &&
                     gAPI.set_flags && gAPI.set_part && gAPI.q_iter && gAPI.c_tok &&
                     gAPI.o_path && gAPI.consume;
    });
    return gAPILoaded;
}

static double MGNowUs(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1e6 + (double)ts.tv_nsec / 1e3;
}

static xpc_object_t MGXPCArray(NSArray<NSString *> *groups) {
    xpc_object_t array = xpc_array_create(NULL, 0);
    for (NSString *group in groups) {
        xpc_array_append_value(array, xpc_string_create(group.UTF8String));
    }
    return array;
}

static NSString *MGTokenPath(NSString *token) {
    for (NSString *piece in [token componentsSeparatedByString:@";"]) {
        if ([piece hasPrefix:@"/"]) return piece;
    }
    return @"";
}

static NSArray<NSString *> *MGQuery(NSString *group, uint64_t part, uint64_t flags,
                                    NSArray<NSString *> * _Nullable * _Nullable tokensOut) {
    if (!MGLoadAPI()) return @[];
    void *query = gAPI.q_create();
    if (!query) return @[];
    gAPI.set_class(query, 7);
    gAPI.set_groups(query, MGXPCArray(@[group]));
    gAPI.set_part(query, part);
    gAPI.set_flags(query, flags);
    NSMutableArray<NSString *> *paths = [NSMutableArray array];
    NSMutableArray<NSString *> *tokens = [NSMutableArray array];
    gAPI.q_iter(query, ^int(void *object) {
        const char *path = gAPI.o_path ? gAPI.o_path(object) : NULL;
        [paths addObject:path ? [NSString stringWithUTF8String:path] : @""];
        char *token = gAPI.c_tok ? gAPI.c_tok(object) : NULL;
        if (token) {
            [tokens addObject:[NSString stringWithUTF8String:token]];
            free(token);
        } else {
            [tokens addObject:@""];
        }
        return 1;
    });
    gAPI.q_free(query);
    if (tokensOut) *tokensOut = [tokens copy];
    return [paths copy];
}

static NSString * _Nullable MGContainerPath(NSString *group) {
    NSArray<NSString *> *paths = MGQuery(group, 0, 0x900000001ULL, nil);
    NSString *path = paths.count ? paths.firstObject : nil;
    if (!path.length) {
        path = [NSFileManager.defaultManager containerURLForSecurityApplicationGroupIdentifier:group].path;
    }
    return path.length ? path : nil;
}

static void MGEnsureRealCaches(NSString *container) {
    if (!container.length) return;
    NSString *library = [container stringByAppendingPathComponent:@"Library"];
    mkdir(library.fileSystemRepresentation, 0755);
    NSString *caches = [library stringByAppendingPathComponent:@"Caches"];
    struct stat st;
    if (lstat(caches.fileSystemRepresentation, &st) == 0 && S_ISLNK(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
    }
    if (lstat(caches.fileSystemRepresentation, &st) != 0) {
        mkdir(caches.fileSystemRepresentation, 0755);
    } else if (!S_ISDIR(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
        mkdir(caches.fileSystemRepresentation, 0755);
    }
}

static BOOL MGEnterCachesSymlink(NSString *container, NSString **backupOut, NSMutableArray<NSString *> *lines) {
    if (!container.length) return NO;
    NSString *library = [container stringByAppendingPathComponent:@"Library"];
    mkdir(library.fileSystemRepresentation, 0755);
    NSString *caches = [library stringByAppendingPathComponent:@"Caches"];
    NSString *backup = [caches stringByAppendingString:@".mgpoc_bak"];
    struct stat st;
    if (lstat(caches.fileSystemRepresentation, &st) == 0 && S_ISLNK(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
    }
    if (lstat(backup.fileSystemRepresentation, &st) == 0) {
        NSString *old = [library stringByAppendingPathComponent:
                         [NSString stringWithFormat:@".mgpoc_oldbak_%d_%d", getpid(), (int)(MGNowUs() / 1000) % 1000000]];
        rename(backup.fileSystemRepresentation, old.fileSystemRepresentation);
    }
    if (lstat(caches.fileSystemRepresentation, &st) != 0) {
        mkdir(caches.fileSystemRepresentation, 0755);
    } else if (!S_ISDIR(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
        mkdir(caches.fileSystemRepresentation, 0755);
    }
    if (rename(caches.fileSystemRepresentation, backup.fileSystemRepresentation) != 0) {
        MLog(lines, @"legacy caches rename errno=%d", errno);
        return NO;
    }
    if (symlink(kMGCaches.fileSystemRepresentation, caches.fileSystemRepresentation) != 0) {
        MLog(lines, @"legacy caches symlink errno=%d", errno);
        rename(backup.fileSystemRepresentation, caches.fileSystemRepresentation);
        return NO;
    }
    if (backupOut) *backupOut = backup;
    return YES;
}

static void MGRestoreCachesSymlink(NSString *container, NSString *backup) {
    if (!container.length) return;
    NSString *library = [container stringByAppendingPathComponent:@"Library"];
    NSString *caches = [library stringByAppendingPathComponent:@"Caches"];
    struct stat st;
    if (lstat(caches.fileSystemRepresentation, &st) == 0 && S_ISLNK(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
    }
    if (backup.length && lstat(backup.fileSystemRepresentation, &st) == 0) {
        rename(backup.fileSystemRepresentation, caches.fileSystemRepresentation);
    } else if (lstat(caches.fileSystemRepresentation, &st) != 0) {
        mkdir(caches.fileSystemRepresentation, 0755);
    }
}

static NSString *MGCanonicalPath(NSString *path) {
    if (![path isKindOfClass:NSString.class] || !path.length) return @"";
    NSString *p = [path stringByStandardizingPath];
    if ([p hasPrefix:@"/var/"]) p = [@"/private" stringByAppendingString:p];
    while (p.length > 1 && [p hasSuffix:@"/"]) p = [p substringToIndex:p.length - 1];
    return p;
}

static BOOL MGLiveContainerDetected(void) {
    if (getenv("LC_HOME_PATH") != NULL) return YES;
    if (NSClassFromString(@"LCSharedUtils") != nil) return YES;
    SEL sel = NSSelectorFromString(@"lcAppGroupPath");
    if ([NSUserDefaults respondsToSelector:sel]) return YES;
    return NO;
}

static NSString * _Nullable MGLiveContainerActiveGroup(void) {
    Class lcSharedUtils = NSClassFromString(@"LCSharedUtils");
    SEL sel = NSSelectorFromString(@"appGroupID");
    if (!lcSharedUtils || ![lcSharedUtils respondsToSelector:sel]) return nil;
    id value = ((id (*)(id, SEL))objc_msgSend)((id)lcSharedUtils, sel);
    if (![value isKindOfClass:NSString.class]) return nil;
    NSString *group = (NSString *)value;
    if (!group.length || [group isEqualToString:@"Unknown"]) return nil;
    return group;
}

static NSString * _Nullable MGLiveContainerAppGroupPath(void) {
    SEL sel = NSSelectorFromString(@"lcAppGroupPath");
    if (![NSUserDefaults respondsToSelector:sel]) return nil;
    id value = ((id (*)(id, SEL))objc_msgSend)((id)NSUserDefaults.class, sel);
    if (![value isKindOfClass:NSString.class]) return nil;
    NSString *path = (NSString *)value;
    return path.length ? path : nil;
}

static BOOL MGPlistContainsHostCertKeys(NSString *path) {
    NSData *data = [NSData dataWithContentsOfFile:path];
    if (!data.length) return NO;
    id plist = [NSPropertyListSerialization propertyListWithData:data options:NSPropertyListImmutable format:NULL error:nil];
    if (![plist isKindOfClass:NSDictionary.class]) return NO;
    NSDictionary *dict = (NSDictionary *)plist;
    for (NSString *key in @[@"LCCertificateData", @"LCCertificatePassword"]) {
        if (dict[key] != nil) return YES;
    }
    return NO;
}

static BOOL MGProtectedAppGroup(NSString *group, NSString * _Nullable containerPath) {
    NSString *lowerGroup = group.lowercaseString ?: @"";
    if ([lowerGroup containsString:@"livecontainer"]) return YES;
    BOOL inLC = MGLiveContainerDetected();
    if (!inLC && ([lowerGroup containsString:@"sidestore"] || [lowerGroup containsString:@"altstore"])) return YES;
    NSString *lcGroup = MGLiveContainerActiveGroup();
    if (lcGroup.length && [group isEqualToString:lcGroup]) return YES;

    NSString *canonical = MGCanonicalPath(containerPath);
    NSString *lcPath = MGCanonicalPath(MGLiveContainerAppGroupPath());
    if (lcPath.length && canonical.length &&
        ([canonical isEqualToString:lcPath] || [canonical hasPrefix:[lcPath stringByAppendingString:@"/"]])) {
        return YES;
    }
    if (!canonical.length) return NO;

    NSString *home = MGCanonicalPath(NSHomeDirectory());
    NSString *bundle = MGCanonicalPath(NSBundle.mainBundle.bundlePath);
    NSString *prefix = [canonical stringByAppendingString:@"/"];
    if ((home.length && ([home isEqualToString:canonical] || [home hasPrefix:prefix])) ||
        (bundle.length && ([bundle isEqualToString:canonical] || [bundle hasPrefix:prefix]))) {
        return YES;
    }

    NSFileManager *fm = NSFileManager.defaultManager;
    for (NSString *marker in @[@"LiveContainer", @"Apps", @"Database"]) {
        if ([fm fileExistsAtPath:[canonical stringByAppendingPathComponent:marker]]) return YES;
    }
    NSString *prefsDir = [canonical stringByAppendingPathComponent:@"Library/Preferences"];
    NSString *groupPlist = [prefsDir stringByAppendingPathComponent:[group stringByAppendingString:@".plist"]];
    if (MGPlistContainsHostCertKeys(groupPlist)) return YES;
    NSArray<NSString *> *prefFiles = [fm contentsOfDirectoryAtPath:prefsDir error:nil];
    for (NSString *name in prefFiles) {
        if (![name hasSuffix:@".plist"]) continue;
        if (MGPlistContainsHostCertKeys([prefsDir stringByAppendingPathComponent:name])) return YES;
        if (inLC) return YES;
    }

    if (inLC) {
        NSArray<NSString *> *rootEntries = [fm contentsOfDirectoryAtPath:canonical error:nil];
        for (NSString *name in rootEntries) {
            if ([name isEqualToString:@".com.apple.mobile_container_manager.metadata.plist"]) continue;
            if ([name isEqualToString:@"GestaltX"] || [name isEqualToString:@"Splork"]) continue;
            NSString *item = [canonical stringByAppendingPathComponent:name];
            BOOL isDir = NO;
            if (![fm fileExistsAtPath:item isDirectory:&isDir]) continue;
            if ([name isEqualToString:@"Library"]) {
                NSArray<NSString *> *libraryEntries = [fm contentsOfDirectoryAtPath:item error:nil];
                for (NSString *libName in libraryEntries) {
                    if ([libName isEqualToString:@"Caches"]) continue;
                    NSString *libItem = [item stringByAppendingPathComponent:libName];
                    if ([libName isEqualToString:@"Preferences"]) {
                        NSArray<NSString *> *prefs = [fm contentsOfDirectoryAtPath:libItem error:nil];
                        if (prefs.count == 0) continue;
                        return YES;
                    }
                    BOOL libIsDir = NO;
                    if ([fm fileExistsAtPath:libItem isDirectory:&libIsDir] && libIsDir) {
                        NSArray<NSString *> *sub = [fm contentsOfDirectoryAtPath:libItem error:nil];
                        if (sub.count == 0) continue;
                    }
                    return YES;
                }
                continue;
            }
            if (isDir) {
                NSArray<NSString *> *contents = [fm contentsOfDirectoryAtPath:item error:nil];
                if (contents.count == 0) continue;
            }
            return YES;
        }
    }
    return NO;
}

static BOOL MGLegacyNeedsRace(void) {
    NSOperatingSystemVersion os = NSProcessInfo.processInfo.operatingSystemVersion;
    return (os.majorVersion > 27) || (os.majorVersion == 27 && os.minorVersion >= 3);
}

static BOOL MGLegacyProtectedGroupAllowed(NSString *group, NSString * _Nullable containerPath) {
    if (!MGProtectedAppGroup(group, containerPath)) return YES;
    if (MGLegacyNeedsRace()) return NO;
    if (!MGLiveContainerDetected()) return NO;
    NSString *lcGroup = MGLiveContainerActiveGroup();
    if (!lcGroup.length || ![group isEqualToString:lcGroup]) return NO;
    if (containerPath.length) {
        NSString *lcPath = MGCanonicalPath(MGLiveContainerAppGroupPath());
        NSString *canonical = MGCanonicalPath(containerPath);
        if (!lcPath.length || !canonical.length || ![canonical isEqualToString:lcPath]) return NO;
    }
    return YES;
}

static NSArray<NSString *> *MGUsableAppGroups(void) {
    NSMutableArray<NSString *> *signedGroups = [NSMutableArray array];
    void *security = dlopen("/System/Library/Frameworks/Security.framework/Security", RTLD_LAZY | RTLD_LOCAL);
    if (security) {
        typedef CFTypeRef (*CreateTask)(CFAllocatorRef);
        typedef CFTypeRef (*CopyEntitlement)(CFTypeRef, CFStringRef, CFErrorRef *);
        CreateTask create = (CreateTask)dlsym(security, "SecTaskCreateFromSelf");
        CopyEntitlement copy = (CopyEntitlement)dlsym(security, "SecTaskCopyValueForEntitlement");
        if (create && copy) {
            CFTypeRef task = create(NULL);
            if (task) {
                CFTypeRef value = copy(task, CFSTR("com.apple.security.application-groups"), NULL);
                if (value) {
                    if (CFGetTypeID(value) == CFArrayGetTypeID()) {
                        for (id group in (__bridge NSArray *)value) {
                            if ([group isKindOfClass:NSString.class]) [signedGroups addObject:group];
                        }
                    }
                    CFRelease(value);
                }
                CFRelease(task);
            }
        }
        dlclose(security);
    }
    if (!signedGroups.count) {
        NSData *profile = [NSData dataWithContentsOfFile:
                           [NSBundle.mainBundle.bundlePath stringByAppendingPathComponent:@"embedded.mobileprovision"]];
        if (profile.length) {
            NSString *raw = [[NSString alloc] initWithData:profile encoding:NSISOLatin1StringEncoding];
            NSRange key = [raw rangeOfString:@"<key>com.apple.security.application-groups</key>"];
            if (key.location != NSNotFound) {
                NSRange array = [raw rangeOfString:@"<array>" options:0 range:NSMakeRange(key.location, raw.length - key.location)];
                NSRange end = [raw rangeOfString:@"</array>" options:0 range:NSMakeRange(array.location, raw.length - array.location)];
                if (array.location != NSNotFound && end.location != NSNotFound) {
                    NSString *sub = [raw substringWithRange:NSMakeRange(array.location, end.location - array.location)];
                    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"<string>([^<]+)</string>" options:0 error:nil];
                    for (NSTextCheckingResult *match in [regex matchesInString:sub options:0 range:NSMakeRange(0, sub.length)]) {
                        [signedGroups addObject:[sub substringWithRange:[match rangeAtIndex:1]]];
                    }
                }
            }
        }
    }
    NSString *lcActiveGroup = MGLiveContainerActiveGroup();
    NSMutableArray<NSString *> *usable = [NSMutableArray array];
    for (NSString *group in signedGroups) {
        if ([group hasPrefix:@"group."] &&
            (!lcActiveGroup || ![group isEqualToString:lcActiveGroup]) &&
            [NSFileManager.defaultManager containerURLForSecurityApplicationGroupIdentifier:group]) {
            [usable addObject:group];
        }
    }
    return usable;
}

static BOOL MGTestParentWrite(NSMutableArray<NSString *> *lines) {
    NSString *test = [kMGAppGroupParent stringByAppendingPathComponent:
                      [NSString stringWithFormat:@".mgpoc_perm_%d", getpid()]];
    unlink(test.fileSystemRepresentation);
    errno = 0;
    int result = symlink("/private/tmp", test.fileSystemRepresentation);
    int code = errno;
    unlink(test.fileSystemRepresentation);
    MLog(lines, @"parentWrite symlink=%d errno=%d", result == 0 ? 0 : code, code);
    return result == 0;
}

#pragma mark - race query thread

static NSString *gRaceGroup;
static uint64_t gRaceFlags;
static volatile int gRaceGo;
static volatile double gRaceStart;
static volatile double gRaceEnd;
static NSArray<NSString *> *gRacePaths;
static NSArray<NSString *> *gRaceTokens;
static int gRaceCount;

static void *MGQueryThread(void *argument) {
    (void)argument;
    @autoreleasepool {
        NSMutableArray<NSString *> *paths = [NSMutableArray array];
        NSMutableArray<NSString *> *tokens = [NSMutableArray array];
        void *query = gAPI.q_create();
        if (!query) {
            gRacePaths = @[];
            gRaceTokens = @[];
            gRaceCount = 0;
            gRaceStart = MGNowUs();
            gRaceEnd = gRaceStart;
            gRaceGo = 1;
            return NULL;
        }
        gAPI.set_class(query, 7);
        gAPI.set_groups(query, MGXPCArray(@[gRaceGroup]));
        gAPI.set_part(query, 3);
        gAPI.set_flags(query, gRaceFlags);
        gRaceStart = MGNowUs();
        gRaceGo = 1;
        gAPI.q_iter(query, ^int(void *object) {
            const char *path = gAPI.o_path ? gAPI.o_path(object) : NULL;
            [paths addObject:path ? [NSString stringWithUTF8String:path] : @""];
            char *token = gAPI.c_tok ? gAPI.c_tok(object) : NULL;
            if (token) {
                [tokens addObject:[NSString stringWithUTF8String:token]];
                free(token);
            } else {
                [tokens addObject:@""];
            }
            return 1;
        });
        gRaceEnd = MGNowUs();
        gRacePaths = [paths copy];
        gRaceTokens = [tokens copy];
        gRaceCount = (int)paths.count;
        gAPI.q_free(query);
    }
    return NULL;
}

static BOOL MGMergeDirectoryContents(NSString *sourceDir, NSString *destDir) {
    NSFileManager *fm = NSFileManager.defaultManager;
    NSArray<NSString *> *entries = [fm contentsOfDirectoryAtPath:sourceDir error:nil];
    if (!entries) return NO;
    NSError *error = nil;
    [fm createDirectoryAtPath:destDir withIntermediateDirectories:YES attributes:nil error:&error];
    if (error) return NO;
    BOOL allMoved = YES;
    for (NSString *name in entries) {
        NSString *src = [sourceDir stringByAppendingPathComponent:name];
        NSString *dst = [destDir stringByAppendingPathComponent:name];
        struct stat srcSt, dstSt;
        if (lstat(src.fileSystemRepresentation, &srcSt) != 0) { allMoved = NO; continue; }
        if (lstat(dst.fileSystemRepresentation, &dstSt) == 0) {
            if (S_ISDIR(srcSt.st_mode) && S_ISDIR(dstSt.st_mode)) {
                if (!MGMergeDirectoryContents(src, dst)) allMoved = NO;
                continue;
            }
            if (S_ISDIR(dstSt.st_mode)) {
                if (![fm removeItemAtPath:dst error:nil]) { allMoved = NO; continue; }
            } else {
                unlink(dst.fileSystemRepresentation);
            }
        }
        if (rename(src.fileSystemRepresentation, dst.fileSystemRepresentation) != 0) {
            NSError *moveError = nil;
            if (![fm moveItemAtPath:src toPath:dst error:&moveError]) {
                MLog(nil, @"restore move failed %@ -> %@: %@", src, dst, moveError.localizedDescription ?: @"unknown");
                allMoved = NO;
            }
        }
    }
    return allMoved;
}

static NSString *MGSwapBackupPath(NSString *containerPath) {
    if (!containerPath.length) return @"";
    return [kMGAppGroupParent stringByAppendingPathComponent:
            [NSString stringWithFormat:@".splork_swap_backup_%@", containerPath.lastPathComponent]];
}

static BOOL MGRestoreSwapBackupInternal(NSString *containerPath, BOOL logRestore) {
    if (!containerPath.length) return YES;
    NSString *backup = MGSwapBackupPath(containerPath);
    struct stat backupSt, containerSt;
    if (lstat(backup.fileSystemRepresentation, &backupSt) != 0) return YES;
    if (!S_ISDIR(backupSt.st_mode)) {
        MLog(nil, @"swap backup is not a directory: %@", backup);
        return NO;
    }
    BOOL exists = lstat(containerPath.fileSystemRepresentation, &containerSt) == 0;
    if (exists && S_ISLNK(containerSt.st_mode)) {
        if (unlink(containerPath.fileSystemRepresentation) != 0) return NO;
        exists = NO;
    }
    if (!exists) {
        if (rename(backup.fileSystemRepresentation, containerPath.fileSystemRepresentation) == 0) {
            if (logRestore) MLog(nil, @"swap recovery restored %@", containerPath);
            return YES;
        }
        NSError *moveError = nil;
        if ([[NSFileManager defaultManager] moveItemAtPath:backup toPath:containerPath error:&moveError]) {
            if (logRestore) MLog(nil, @"swap recovery moved backup to %@", containerPath);
            return YES;
        }
        MLog(nil, @"swap recovery restore failed %@ -> %@: %@", backup, containerPath,
             moveError.localizedDescription ?: @"unknown");
        return NO;
    }
    if (!S_ISDIR(containerSt.st_mode)) return NO;
    BOOL merged = MGMergeDirectoryContents(backup, containerPath);
    if (!merged) return NO;
    [[NSFileManager defaultManager] removeItemAtPath:backup error:nil];
    if (logRestore) MLog(nil, @"swap recovery merged backup into %@", containerPath);
    return YES;
}

static BOOL MGRestoreSwapBackup(NSString *containerPath) {
    return MGRestoreSwapBackupInternal(containerPath, YES);
}

static BOOL MGRestoreSwapBackupQuiet(NSString *containerPath) {
    return MGRestoreSwapBackupInternal(containerPath, NO);
}

static void MGRecoverPendingSwapBackups(void) {
    NSArray<NSString *> *entries = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:kMGAppGroupParent error:nil];
    if (!entries) return;
    for (NSString *name in entries) {
        if (![name hasPrefix:@".splork_swap_backup_"]) continue;
        NSString *containerName = [name substringFromIndex:[@".splork_swap_backup_" length]];
        if (!containerName.length || [containerName containsString:@"/"]) continue;
        MGRestoreSwapBackup([kMGAppGroupParent stringByAppendingPathComponent:containerName]);
    }
}

static void MGRecoverStaleCachesBackup(NSString *containerPath) {
    if (!containerPath.length) return;
    NSString *library = [containerPath stringByAppendingPathComponent:@"Library"];
    NSString *caches = [library stringByAppendingPathComponent:@"Caches"];
    NSString *backup = [caches stringByAppendingString:@".mgpoc_bak"];
    struct stat st;
    if (lstat(caches.fileSystemRepresentation, &st) == 0 && S_ISLNK(st.st_mode)) {
        unlink(caches.fileSystemRepresentation);
    }
    if (lstat(backup.fileSystemRepresentation, &st) == 0) {
        if (lstat(caches.fileSystemRepresentation, &st) != 0) {
            rename(backup.fileSystemRepresentation, caches.fileSystemRepresentation);
        } else if (S_ISDIR(st.st_mode)) {
            NSString *old = [library stringByAppendingPathComponent:
                             [NSString stringWithFormat:@".mgpoc_oldbak_%d", getpid()]];
            rename(backup.fileSystemRepresentation, old.fileSystemRepresentation);
        }
    }
}

static int64_t MGRaceTokenForGroup(NSString *group, NSMutableArray<NSString *> *lines,
                                   NSMutableDictionary<NSString *, id> *info) {
    if (MGProtectedAppGroup(group, nil)) {
        MLog(lines, @"race refused protected group=%@", group);
        return -1;
    }
    NSString *container = MGContainerPath(group);
    if (!container.length) return -1;
    if (MGProtectedAppGroup(group, container)) {
        MLog(lines, @"race refused protected container=%@ group=%@", container, group);
        return -1;
    }
    if (!MGRestoreSwapBackup(container)) return -1;
    MGRecoverStaleCachesBackup(container);
    MLog(lines, @"race group=%@ P=%@", group, container);
    const uint64_t flags = 0xA300000000ULL; // includePath|includeInfo|includeCreator|type3
    NSString *backup = MGSwapBackupPath(container);
    // 1.2.0-style race: sweep 0..240 us in 2 us steps with jitter.
    for (int attempt = 0; attempt < 120; attempt++) {
        struct stat current;
        if (lstat(container.fileSystemRepresentation, &current) != 0 || !S_ISDIR(current.st_mode)) {
            MLog(lines, @"race attempt%d aborted: container is not a real directory: %@", attempt, container);
            return -1;
        }
        if (lstat(backup.fileSystemRepresentation, &current) == 0 && !MGRestoreSwapBackup(container)) {
            MLog(lines, @"race attempt%d aborted: stale backup recovery failed", attempt);
            return -1;
        }
        MGEnsureRealCaches(container);
        int delay = attempt * 2 + (int)arc4random_uniform(2);
        NSString *symbolic = [kMGAppGroupParent stringByAppendingPathComponent:
                              [NSString stringWithFormat:@".splork_sw_%d_%d", getpid(), attempt]];
        struct stat linkTmp;
        if (lstat(symbolic.fileSystemRepresentation, &linkTmp) == 0 && S_ISLNK(linkTmp.st_mode)) {
            unlink(symbolic.fileSystemRepresentation);
        }
        if (symlink(kMGContainer.fileSystemRepresentation, symbolic.fileSystemRepresentation) != 0) {
            MLog(lines, @"race attempt%d symlink failed errno=%d", attempt, errno);
            break;
        }
        gRaceGroup = group;
        gRaceFlags = flags;
        gRaceGo = 0;
        gRaceStart = 0;
        gRaceEnd = 0;
        gRacePaths = nil;
        gRaceTokens = nil;
        gRaceCount = -1;
        pthread_t thread;
        if (pthread_create(&thread, NULL, MGQueryThread, NULL) != 0) {
            unlink(symbolic.fileSystemRepresentation);
            break;
        }
        while (!gRaceGo) usleep(50);
        double deadline = gRaceStart + delay;
        while (MGNowUs() < deadline) {}
        errno = 0;
        int moved = rename(container.fileSystemRepresentation, backup.fileSystemRepresentation);
        int movedError = errno;
        int linked = -1;
        int linkError = 0;
        if (moved == 0) {
            errno = 0;
            linked = rename(symbolic.fileSystemRepresentation, container.fileSystemRepresentation);
            linkError = errno;
        }
        pthread_join(thread, NULL);

        BOOL cleanupOK = YES;
        if (moved == 0) {
            if (linked == 0) {
                struct stat installedSt;
                if (lstat(container.fileSystemRepresentation, &installedSt) == 0) {
                    if (S_ISLNK(installedSt.st_mode)) {
                        if (unlink(container.fileSystemRepresentation) != 0) cleanupOK = NO;
                    } else {
                        MLog(lines, @"race attempt%d container was replaced by another object; refusing to delete", attempt);
                        cleanupOK = NO;
                    }
                } else if (errno != ENOENT) {
                    cleanupOK = NO;
                }
            }
            struct stat symbolSt;
            if (lstat(symbolic.fileSystemRepresentation, &symbolSt) == 0 && S_ISLNK(symbolSt.st_mode)) {
                unlink(symbolic.fileSystemRepresentation);
            }
            if (!MGRestoreSwapBackupQuiet(container)) cleanupOK = NO;
        } else {
            struct stat symbolSt;
            if (lstat(symbolic.fileSystemRepresentation, &symbolSt) == 0 && S_ISLNK(symbolSt.st_mode)) {
                unlink(symbolic.fileSystemRepresentation);
            }
        }
        if (!cleanupOK) {
            MLog(lines, @"race attempt%d cleanup failed; backup kept at %@", attempt, backup);
            return -1;
        }
        struct stat restoredSt;
        if (lstat(container.fileSystemRepresentation, &restoredSt) != 0 || !S_ISDIR(restoredSt.st_mode)) {
            MLog(lines, @"race attempt%d container was not restored; stopping", attempt);
            return -1;
        }

        NSArray<NSString *> *paths = gRacePaths ?: @[];
        NSArray<NSString *> *tokens = gRaceTokens ?: @[];
        int count = gRaceCount;
        double duration = gRaceEnd - gRaceStart;
        int found = 0;
        NSString *mgToken = nil;
        NSString *prefix = [container stringByAppendingString:@"/"];
        for (NSUInteger index = 0; index < paths.count; index++) {
            NSString *path = paths[index];
            NSString *token = index < tokens.count ? tokens[index] : @"";
            if ([path isEqualToString:container] || [path hasPrefix:prefix]) found = 1;
            if ([token rangeOfString:@"systemgroup.com.apple.mobilegestaltcache"].location != NSNotFound) {
                mgToken = token;
            }
        }
        MLog(lines, @"race attempt%d D=%d dur=%.0fus cnt=%d found=%d r1=%d(e%d) r2=%d(e%d)",
             attempt, delay, duration, count, found, moved, movedError, linked, linkError);
        if (mgToken.length) {
            NSString *tokenPath = MGTokenPath(mgToken);
            MLog(lines, @"RACE WIN tokenPath=%@", tokenPath);
            if (![tokenPath hasPrefix:kMGCaches]) {
                MLog(lines, @"race token path mismatch");
                continue;
            }
            int64_t handle = gAPI.consume(mgToken.UTF8String);
            if (handle >= 0) {
                info[@"raceWin"] = @YES;
                info[@"attempts"] = @(attempt + 1);
                info[@"raceDelay"] = @(delay);
                return handle;
            }
            MLog(lines, @"race consume failed handle=%lld errno=%d", (long long)handle, errno);
            return -1;
        }
        if (!found || count < 1) {
            MLog(lines, @"race attempt%d verify miss; retrying without moving container away", attempt);
            NSString *refreshed = MGContainerPath(group);
            if (!refreshed.length) {
                MLog(lines, @"race attempt%d verify miss; could not resolve current container", attempt);
                return -1;
            }
            if (![refreshed isEqualToString:container]) {
                if (MGProtectedAppGroup(group, refreshed)) {
                    MLog(lines, @"race attempt%d container drifted to protected path %@; stopping", attempt, refreshed);
                    return -1;
                }
                MLog(lines, @"race attempt%d containerPath switched %@ -> %@", attempt, container, refreshed);
                container = refreshed;
                backup = MGSwapBackupPath(container);
                if (!MGRestoreSwapBackup(container)) {
                    MLog(lines, @"race attempt%d new container pending backup recovery failed", attempt);
                    return -1;
                }
                MGRecoverStaleCachesBackup(container);
            }
        }
    }
    return -1;
}

static int64_t MGLegacyTokenForGroup(NSString *group, NSMutableArray<NSString *> *lines,
                                     NSMutableDictionary<NSString *, id> *info) {
    if (MGProtectedAppGroup(group, nil) && !MGLegacyProtectedGroupAllowed(group, nil)) {
        MLog(lines, @"legacy refused protected group=%@", group);
        return -1;
    }
    NSString *container = MGContainerPath(group);
    if (!container.length) return -1;
    if (MGProtectedAppGroup(group, container) && !MGLegacyProtectedGroupAllowed(group, container)) {
        MLog(lines, @"legacy refused protected container=%@ group=%@", container, group);
        return -1;
    }
    if (MGProtectedAppGroup(group, container)) {
        MLog(lines, @"legacy allowed LiveContainer Caches-only route group=%@ container=%@", group, container);
    }
    if (!MGRestoreSwapBackup(container)) return -1;
    MGRecoverStaleCachesBackup(container);
    MGEnsureRealCaches(container);
    NSString *backup = nil;
    if (!MGEnterCachesSymlink(container, &backup, lines)) return -1;
    // iOS 26.x uses alternate high query flag bits (0x0800000000 family)
    // instead of 0x8000000000; try the standard 27.x flags first, then the
    // iOS 26 variants.
    const uint64_t flagCandidates[] = {0x8100000000ULL, 0x0900000000ULL, 0x0800000000ULL};
    NSArray<NSString *> *paths = @[];
    NSString *token = nil;
    uint64_t usedFlags = 0;
    for (size_t flagIndex = 0; flagIndex < sizeof(flagCandidates) / sizeof(flagCandidates[0]); flagIndex++) {
        uint64_t flags = flagCandidates[flagIndex];
        NSArray<NSString *> *tokens = nil;
        paths = MGQuery(group, 3, flags, &tokens);
        token = (tokens.count && tokens.firstObject.length) ? tokens.firstObject : nil;
        MLog(lines, @"legacy query flags=0x%llx group=%@ count=%lu tok=%d",
             (unsigned long long)flags, group, (unsigned long)paths.count, token ? 1 : 0);
        if (token.length) {
            usedFlags = flags;
            break;
        }
    }
    MGRestoreCachesSymlink(container, backup);
    if (!token.length) return -1;
    NSString *tokenPath = MGTokenPath(token);
    if (![tokenPath hasPrefix:kMGCaches]) {
        MLog(lines, @"legacy token path mismatch: %@", tokenPath);
        return -1;
    }
    int64_t handle = gAPI.consume(token.UTF8String);
    if (handle < 0) {
        MLog(lines, @"legacy consume failed handle=%lld errno=%d", (long long)handle, errno);
        return -1;
    }
    info[@"legacyWin"] = @YES;
    info[@"legacyFlags"] = @(usedFlags);
    return handle;
}

/// Returns a consumed MobileGestalt Caches scope handle or -1. The caller holds
/// it for the lifetime of the process.
static int64_t MAAcquireToken(NSMutableArray<NSString *> *lines, NSMutableDictionary<NSString *, id> *info) {
    if (!MGLoadAPI()) {
        MLog(lines, @"container manager symbols unavailable");
        return -1;
    }
    NSArray<NSString *> *groups = MGUsableAppGroups();
    info[@"groups"] = groups;
    NSMutableArray<NSString *> *safeGroups = [NSMutableArray array];
    NSMutableArray<NSString *> *protectedGroups = [NSMutableArray array];
    for (NSString *group in groups) {
        NSString *container = MGContainerPath(group) ?: @"";
        if (MGProtectedAppGroup(group, container)) {
            [protectedGroups addObject:group];
            MLog(lines, @"refusing protected App Group %@ (%@) to protect LiveContainer/app data", group, container.length ? container : @"-");
        } else {
            [safeGroups addObject:group];
        }
    }
    NSOperatingSystemVersion os = NSProcessInfo.processInfo.operatingSystemVersion;
    BOOL needRace = (os.majorVersion > 27) || (os.majorVersion == 27 && os.minorVersion >= 3);
    info[@"os"] = [NSString stringWithFormat:@"%ld.%ld.%ld", (long)os.majorVersion, (long)os.minorVersion, (long)os.patchVersion];
    info[@"mode"] = needRace ? @"race" : @"legacy";
    NSMutableArray<NSString *> *legacyGroups = [safeGroups mutableCopy];
    if (!needRace && MGLiveContainerDetected()) {
        NSString *lcGroup = MGLiveContainerActiveGroup();
        NSString *lcPath = MGCanonicalPath(MGLiveContainerAppGroupPath());
        NSString *actualPath = lcGroup.length ? MGCanonicalPath(MGContainerPath(lcGroup) ?: @"") : @"";
        if (lcGroup.length && ![legacyGroups containsObject:lcGroup] &&
            lcPath.length && actualPath.length && [actualPath isEqualToString:lcPath]) {
            [legacyGroups addObject:lcGroup];
            MLog(lines, @"legacy route: allowing LiveContainer active App Group %@ for Caches-only swap on iOS < 27.3", lcGroup);
        }
    }
    if (protectedGroups.count) info[@"protectedGroups"] = protectedGroups;
    if (safeGroups.count) info[@"safeGroups"] = safeGroups;
    if (!legacyGroups.count) {
        MLog(lines, @"no usable signed App Group for mode=%@ (protected=%@)", info[@"mode"],
             protectedGroups.count ? [protectedGroups componentsJoinedByString:@","] : @"-");
        info[@"error"] = MGLiveContainerDetected() ? @"livecontainer_blocked" : @"no_group";
        return -1;
    }
    info[@"groups"] = legacyGroups;
    NSString *group = needRace ? safeGroups.firstObject : legacyGroups.firstObject;
    info[@"group"] = group ?: @"-";
    MLog(lines, @"unified cache: os=%@ mode=%@ groups=%@", info[@"os"], info[@"mode"],
         legacyGroups.count ? [legacyGroups componentsJoinedByString:@","] : @"-");

    BOOL canRace = NO;
    if (needRace) {
        NSDictionary *grant = hd_photos_grant(kMGAppGroupParent);
        BOOL ok = [grant[@"ok"] boolValue];
        info[@"parentGrant"] = @(ok);
        MLog(lines, @"hotd0g parent grant ok=%d token=%@ url=%@ error=%@", ok,
             grant[@"tokenClass"] ?: @"-", grant[@"url"] ?: @"-", grant[@"error"] ?: @"-");
        canRace = MGTestParentWrite(lines);
        if (canRace) MGRecoverPendingSwapBackups();
    }
    info[@"canRace"] = @(canRace);

    int64_t handle = -1;
    if (needRace && canRace) {
        for (NSString *candidate in safeGroups) {
            handle = MGRaceTokenForGroup(candidate, lines, info);
            if (handle >= 0) break;
        }
    }
    if (handle < 0 && !needRace) {
        MLog(lines, @"race did not produce token; trying legacy symlink route");
        for (NSString *candidate in legacyGroups) {
            handle = MGLegacyTokenForGroup(candidate, lines, info);
            if (handle >= 0) break;
        }
    }
    if (handle < 0) {
        MLog(lines, @"MobileGestalt token acquisition failed");
        return -1;
    }
    BOOL writable = access(kMGCaches.fileSystemRepresentation, W_OK) == 0;
    info[@"cachesWritable"] = @(writable);
    MLog(lines, @"granted handle=%lld cachesWritable=%d", (long long)handle, writable);
    return handle;
}

NSDictionary<NSString *, id> *hd_cache_acquire(void) {
    [MGLock() lock];
    NSMutableArray<NSString *> *lines = [NSMutableArray array];
    NSMutableDictionary<NSString *, id> *info = [NSMutableDictionary dictionary];
    int64_t handle = MAAcquireToken(lines, info);
    info[@"lines"] = [lines copy];
    info[@"handle"] = @(handle);
    info[@"ok"] = @(handle >= 0);
    NSDictionary<NSString *, id> *result = [info copy];
    [MGLock() unlock];
    return result;
}
