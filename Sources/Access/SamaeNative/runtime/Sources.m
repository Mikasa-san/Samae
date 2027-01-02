//  Sources.m - see Sources.h.
#import "SamaeNativeBundle.h"
#import "Sources.h"
#import "Prefs.h"
#import "Bridge.h"
#import "Script.h"
#import "AppInject.h"
#import <CommonCrypto/CommonDigest.h>
#include <sys/stat.h>

NSString *const SourcesChanged = @"SourcesChanged";
NSString *const kDefaultSourceURL = @"samae://default";
static const NSUInteger kMaxIndex = 64 * 1024 * 1024, kMaxPackage = 2 * 1024 * 1024;

static NSString *folder(NSString *name) {
    NSString *base = [NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"sources"];
    NSString *path = name ? [base stringByAppendingPathComponent:name] : base;
    [NSFileManager.defaultManager createDirectoryAtPath:path withIntermediateDirectories:YES attributes:nil error:nil];
    return path;
}
static NSString *sha256(NSData *d) {
    unsigned char h[CC_SHA256_DIGEST_LENGTH]; CC_SHA256(d.bytes, (CC_LONG)d.length, h); NSMutableString *s = [NSMutableString string];
    for (int i = 0; i < CC_SHA256_DIGEST_LENGTH; i++) [s appendFormat:@"%02x", h[i]]; return s;
}
static NSString *text(id v) { return [v isKindOfClass:NSString.class] ? v : [v isKindOfClass:NSNumber.class] ? [v stringValue] : nil; }
// A package identifier names files and defaults keys: letters, digits, ".", "-", "_" only.
static BOOL valid_id(NSString *s) {
    if (!s.length || s.length > 100 || [s hasPrefix:@"."]) return NO;
    return [s rangeOfCharacterFromSet:[NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_"].invertedSet].location == NSNotFound;
}
static void changed(void) { dispatch_async(dispatch_get_main_queue(), ^{ [NSNotificationCenter.defaultCenter postNotificationName:SourcesChanged object:nil]; }); }

// ---------------- the list of sources ----------------
static NSMutableArray<NSMutableDictionary *> *gSources; static NSObject *gLock;
static NSURL *index_url(NSString *url) {
    NSURL *u = [NSURL URLWithString:url]; if (!u) return nil;
    return [u.pathExtension.lowercaseString isEqualToString:@"json"] ? u : [u URLByAppendingPathComponent:@"repo.json"];
}
static NSString *cache_path(NSString *url) { return [folder(@"index") stringByAppendingPathComponent:[sha256([url dataUsingEncoding:NSUTF8StringEncoding]) stringByAppendingString:@".json"]]; }
// What a fetched repo.json gives a source record. NO = not a source.
static BOOL apply_index(NSMutableDictionary *source, NSDictionary *j) {
    if (![j isKindOfClass:NSDictionary.class] || ![j[@"packages"] isKindOfClass:NSArray.class]) return NO;
    NSMutableArray *packages = [NSMutableArray array];
    for (NSDictionary *p in j[@"packages"]) {
        if (![p isKindOfClass:NSDictionary.class] || !valid_id(text(p[@"id"])) || !text(p[@"version"])) continue;
        NSMutableDictionary *m = [p mutableCopy]; m[@"id"] = text(p[@"id"]); m[@"source"] = source[@"url"]; m[@"name"] = text(p[@"name"]) ?: m[@"id"]; m[@"version"] = text(p[@"version"]);
        [packages addObject:m];
    }
    source[@"name"] = text(j[@"name"]) ?: source[@"url"]; source[@"description"] = text(j[@"description"]) ?: @"";
    if (text(j[@"icon"])) source[@"icon"] = j[@"icon"]; if (text(j[@"iconData"])) source[@"iconData"] = j[@"iconData"];
    source[@"packages"] = packages;
    return YES;
}
static id json(NSData *data, NSString **why) { NSError *e = nil; id j = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:&e] : nil; if (why) *why = e.userInfo[NSDebugDescriptionErrorKey] ?: e.localizedDescription; return j; }
static void save_list(void) {
    NSMutableArray *urls = [NSMutableArray array]; @synchronized (gLock) { for (NSDictionary *s in gSources) if (![s[@"url"] isEqualToString:kDefaultSourceURL]) [urls addObject:s[@"url"]]; }
    [NSUserDefaults.standardUserDefaults setObject:urls forKey:@"sources"];
}
// 3.8.6 used JinSB's default-source ids. Move the three bundled JavaScript
// packages to Samae ids and their per-package defaults, so an upgrade does not
// leave the same tweak installed twice or orphaned under the old prefix.
static void migrate_old_default_source(void) {
    static dispatch_once_t once; dispatch_once(&once, ^{
        NSFileManager *fm = NSFileManager.defaultManager;
        NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
        NSString *installed = folder(@"installed");
        NSDictionary *domain = [defaults persistentDomainForName:NSBundle.mainBundle.bundleIdentifier] ?: @{};
        for (NSString *name in @[ @"cleardock", @"labelfade", @"nopagedots" ]) {
            NSString *oldID = [@"com.34306." stringByAppendingString:name];
            NSString *newID = [@"com.hitori.samae." stringByAppendingString:name];
            NSString *oldPath = [installed stringByAppendingPathComponent:[oldID stringByAppendingString:@".json"]];
            NSString *newPath = [installed stringByAppendingPathComponent:[newID stringByAppendingString:@".json"]];
            if (![fm fileExistsAtPath:oldPath]) continue;
            if (![fm fileExistsAtPath:newPath]) {
                NSData *data = [NSData dataWithContentsOfFile:oldPath];
                NSDictionary *package = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
                if ([package isKindOfClass:NSDictionary.class]) {
                    NSMutableDictionary *migrated = [package mutableCopy];
                    migrated[@"id"] = newID;
                    if ([migrated[@"source"] isEqualToString:@"jinsb://default"]) migrated[@"source"] = kDefaultSourceURL;
                    NSData *json = [NSJSONSerialization dataWithJSONObject:migrated options:0 error:nil];
                    if (json) [json writeToFile:newPath atomically:YES];
                }
                id enabled = [defaults objectForKey:[@"tweak." stringByAppendingString:oldID]];
                if (enabled && ![defaults objectForKey:[@"tweak." stringByAppendingString:newID]])
                    [defaults setObject:enabled forKey:[@"tweak." stringByAppendingString:newID]];
                [defaults removeObjectForKey:[@"tweak." stringByAppendingString:oldID]];
                NSString *oldPrefix = [NSString stringWithFormat:@"pref.%@.", oldID];
                NSString *newPrefix = [NSString stringWithFormat:@"pref.%@.", newID];
                for (NSString *key in domain) {
                    if (![key hasPrefix:oldPrefix]) continue;
                    NSString *newKey = [newPrefix stringByAppendingString:[key substringFromIndex:oldPrefix.length]];
                    if (![defaults objectForKey:newKey]) [defaults setObject:domain[key] forKey:newKey];
                    [defaults removeObjectForKey:key];
                }
                [defaults synchronize];
            }
            [fm removeItemAtPath:oldPath error:nil];
        }
        [fm removeItemAtPath:cache_path(@"jinsb://default") error:nil];
    });
}
static void load(void) {
    static dispatch_once_t once; dispatch_once(&once, ^{
        gLock = [NSObject new]; gSources = [NSMutableArray array];
        migrate_old_default_source();
        NSMutableDictionary *own = [@{ @"url": kDefaultSourceURL, @"name": @"Samae", @"packages": @[] } mutableCopy];
        apply_index(own, json([NSData dataWithContentsOfFile:[samaeNativeResourceBundle() pathForResource:@"default_source" ofType:@"json"] ?: @""], NULL));
        [gSources addObject:own];
        for (NSString *url in [NSUserDefaults.standardUserDefaults arrayForKey:@"sources"]) {
            if (![url isKindOfClass:NSString.class]) continue;
            NSMutableDictionary *s = [@{ @"url": url, @"name": url, @"packages": @[] } mutableCopy];
            apply_index(s, json([NSData dataWithContentsOfFile:cache_path(url)], NULL));        // what the last fetch gave
            [gSources addObject:s];
        }
    });
}
NSArray<NSDictionary *> *sources_all(void) {
    load(); @synchronized (gLock) { NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *s in gSources) [a addObject:[s copy]]; return a; }
}

static NSURLSession *session(void) {
    static NSURLSession *s; static dispatch_once_t once;
    dispatch_once(&once, ^{ NSURLSessionConfiguration *c = [NSURLSessionConfiguration ephemeralSessionConfiguration]; c.timeoutIntervalForRequest = 20; c.requestCachePolicy = NSURLRequestReloadIgnoringLocalCacheData; s = [NSURLSession sessionWithConfiguration:c]; });
    return s;
}
static void get(NSURL *url, NSUInteger limit, void (^done)(NSData *data, NSString *error)) {
    if (!url || ![url.scheme isEqualToString:@"https"]) { done(nil, @"not an HTTPS web address"); return; }
    [[session() dataTaskWithURL:url completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        NSInteger code = [response isKindOfClass:NSHTTPURLResponse.class] ? ((NSHTTPURLResponse *)response).statusCode : 0;
        if (error) done(nil, error.localizedDescription);
        else if (code != 200) done(nil, [NSString stringWithFormat:@"the server answered %ld", (long)code]);
        else if (data.length > limit) done(nil, @"the file is too large");
        else done(data, nil);
    }] resume];
}
static void fetch(NSString *url, void (^done)(void)) {
    if ([url isEqualToString:kDefaultSourceURL]) { if (done) done(); return; }
    get(index_url(url), kMaxIndex, ^(NSData *data, NSString *error) {
        NSString *why = nil; id index = json(data, &why); BOOL good = NO;         // (read before the lock is taken: a long list takes its time, and the pages wait for the lock)
        const char *b = data.bytes; NSUInteger i = 0; while (i < data.length && strchr(" \t\r\n", b[i])) i++; BOOL mistake = data && !index && i < data.length && b[i] == '{';       // meant as a list, but with an error in it
        @synchronized (gLock) {
            for (NSMutableDictionary *s in gSources) { if (![s[@"url"] isEqualToString:url]) continue;
                if (data && apply_index(s, index)) { [s removeObjectForKey:@"error"]; s[@"fetched"] = NSDate.date; good = YES; }
                else if (mistake) s[@"error"] = [NSString stringWithFormat:T(@"its repo.json has a mistake: %@"), why];
                else s[@"error"] = !error || [error hasSuffix:@" 404"] ? T(@"not a Samae source (Cydia and Sileo repos do not work here)") : error; }
        }
        if (good) [data writeToFile:cache_path(url) atomically:YES];
        changed(); if (done) done();
    });
}
NSString *sources_add(NSString *url) {
    load(); url = [url stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (url.length && ![url containsString:@"://"]) url = [@"https://" stringByAppendingString:url];
    NSURL *u = [NSURL URLWithString:url];
    if (!u.host.length || ![u.scheme isEqualToString:@"https"]) return T(@"Sources must use HTTPS.");
    @synchronized (gLock) { for (NSDictionary *s in gSources) if ([index_url(s[@"url"]) isEqual:index_url(url)]) return T(@"That source is already in the list.");
        [gSources addObject:[@{ @"url": url, @"name": u.host, @"packages": @[] } mutableCopy]]; }
    save_list(); changed(); fetch(url, nil);
    return nil;
}
void sources_remove(NSString *url) {
    load(); if ([url isEqualToString:kDefaultSourceURL]) return;
    @synchronized (gLock) { for (NSMutableDictionary *s in [gSources copy]) if ([s[@"url"] isEqualToString:url]) [gSources removeObject:s]; }
    [NSFileManager.defaultManager removeItemAtPath:cache_path(url) error:nil]; save_list(); changed();
}
void sources_refresh(void (^done)(void)) {
    load(); NSArray *all = sources_all(); dispatch_group_t g = dispatch_group_create();
    for (NSDictionary *s in all) { dispatch_group_enter(g); fetch(s[@"url"], ^{ dispatch_group_leave(g); }); }
    dispatch_group_notify(g, dispatch_get_main_queue(), ^{ if (done) done(); });
}

// ---------------- installed packages ----------------
NSComparisonResult sources_compare_versions(NSString *a, NSString *b);
static NSString *installed_path(NSString *identifier) { return [folder(@"installed") stringByAppendingPathComponent:[identifier stringByAppendingString:@".json"]]; }
NSDictionary *sources_installed_package(NSString *identifier) {
    if (!valid_id(identifier)) return nil;
    // Every row of every list asks: the file is read again only when it has changed.
    static NSMutableDictionary<NSString *, NSArray *> *known; static dispatch_once_t once; dispatch_once(&once, ^{ known = [NSMutableDictionary dictionary]; });
    struct stat st; if (stat(installed_path(identifier).fileSystemRepresentation, &st)) { @synchronized (known) { [known removeObjectForKey:identifier]; } return nil; }
    NSString *stamp = [NSString stringWithFormat:@"%lld.%ld.%llu", (long long)st.st_mtimespec.tv_sec, st.st_mtimespec.tv_nsec, (unsigned long long)st.st_ino];
    @synchronized (known) { NSArray *k = known[identifier]; if ([k[0] isEqual:stamp]) return k[1]; }
    NSDictionary *p = json([NSData dataWithContentsOfFile:installed_path(identifier)], NULL);
    if (![p isKindOfClass:NSDictionary.class] || ![text(p[@"id"]) isEqualToString:identifier] || !text(p[@"script"])) return nil;
    @synchronized (known) { known[identifier] = @[stamp, p]; } return p;
}
// The tweaks for apps that come with Samae are there from the start: they do nothing until the user injects that app.
// One that the user removed stays away; one that is there gets the version of this Samae.
static void ready_made(void) {
    static dispatch_once_t once; dispatch_once(&once, ^{
        NSUserDefaults *d = NSUserDefaults.standardUserDefaults; NSMutableArray *given = [([d arrayForKey:@"readyMade"] ?: @[]) mutableCopy]; NSDictionary *own = sources_all().firstObject;
        for (NSDictionary *p in own[@"packages"]) {
            NSString *identifier = text(p[@"id"]); if (!text(p[@"app"]) || !text(p[@"script"]).length || !rl_device_fits(text(p[@"only"]))) continue;
            NSDictionary *have = sources_installed_package(identifier); BOOL first = ![given containsObject:identifier];
            if (have ? sources_compare_versions(p[@"version"], text(have[@"version"])) != NSOrderedDescending : !first) { if (first) [given addObject:identifier]; continue; }
            NSMutableDictionary *m = [p mutableCopy]; m[@"installed"] = @(NSDate.date.timeIntervalSince1970);
            NSData *json = [NSJSONSerialization dataWithJSONObject:m options:0 error:nil]; if (![json writeToFile:installed_path(identifier) atomically:YES]) continue;
            if (!have) rl_tweak_set(identifier, YES); if (first) [given addObject:identifier];
            rl_log(@"[SOURCES] %@ %@ comes with Samae", identifier, p[@"version"]);
        }
        [d setObject:given forKey:@"readyMade"];
    });
}
NSArray<NSDictionary *> *sources_installed(void) {
    ready_made(); NSMutableArray *a = [NSMutableArray array];
    for (NSString *file in [[NSFileManager.defaultManager contentsOfDirectoryAtPath:folder(@"installed") error:nil] sortedArrayUsingSelector:@selector(caseInsensitiveCompare:)]) {
        NSDictionary *p = [file hasSuffix:@".json"] ? sources_installed_package(file.stringByDeletingPathExtension) : nil; if (p) [a addObject:p]; }
    return [a sortedArrayUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y) { return [text(x[@"name"]) ?: x[@"id"] caseInsensitiveCompare:text(y[@"name"]) ?: y[@"id"]]; }];
}
NSComparisonResult sources_compare_versions(NSString *a, NSString *b) { return [a ?: @"" compare:b ?: @"" options:NSNumericSearch]; }
NSDictionary *sources_available_package(NSString *identifier) {
    NSDictionary *best = nil;
    for (NSDictionary *s in sources_all()) for (NSDictionary *p in s[@"packages"])
        if ([p[@"id"] isEqualToString:identifier] && (!best || sources_compare_versions(p[@"version"], best[@"version"]) == NSOrderedDescending)) best = p;
    return best;
}
static BOOL found(NSString *in, NSArray<NSString *> *words) { for (NSString *w in words) if (w.length && ![in localizedStandardContainsString:w]) return NO; return YES; }
BOOL sources_match(NSString *in, NSString *query) { return found(in, [query componentsSeparatedByCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet]); }
NSString *sources_words(NSDictionary *p) { NSMutableArray *a = [NSMutableArray array]; for (NSString *k in @[@"name", @"id", @"author", @"section", @"description"]) if (text(p[k]).length) [a addObject:text(p[k])]; return [a componentsJoinedByString:@"\n"]; }
NSArray<NSDictionary *> *sources_search(NSString *query, NSString *url) {
    NSMutableArray *named = [NSMutableArray array], *others = [NSMutableArray array];
    for (NSDictionary *s in sources_all()) { if (url && ![s[@"url"] isEqual:url]) continue;
        for (NSDictionary *p in s[@"packages"]) if (sources_match(p[@"name"], query)) [named addObject:p]; else if (sources_match(sources_words(p), query)) [others addObject:p]; }
    for (NSMutableArray *a in @[named, others]) [a sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y) { return [x[@"name"] localizedCaseInsensitiveCompare:y[@"name"]]; }];
    return [named arrayByAddingObjectsFromArray:others];
}
NSArray<NSDictionary *> *sources_updates(void) {
    NSMutableArray *a = [NSMutableArray array]; NSArray *all = sources_all();
    for (NSDictionary *have in sources_installed()) for (NSDictionary *s in all) { if (![s[@"url"] isEqual:have[@"source"]]) continue;       // (another source may use the same identifier for something else)
        NSDictionary *best = nil; for (NSDictionary *p in s[@"packages"]) if ([p[@"id"] isEqual:have[@"id"]] && rl_device_fits(text(p[@"only"])) && sources_compare_versions(p[@"version"], best ? best[@"version"] : text(have[@"version"])) == NSOrderedDescending) best = p;
        if (best) [a addObject:best]; }
    return a;
}
static void update_next(NSArray<NSDictionary *> *left, NSString *first, void (^done)(NSString *)) {
    if (!left.count) { if (done) done(first); return; }
    sources_install(left[0], ^(NSString *error) { update_next([left subarrayWithRange:NSMakeRange(1, left.count - 1)], first ?: (error ? [NSString stringWithFormat:@"%@: %@", left[0][@"name"], error] : nil), done); });
}
void sources_update_all(void (^done)(NSString *error)) { update_next(sources_updates(), nil, done); }
static NSMutableOrderedSet<NSString *> *waiting(void) { static NSMutableOrderedSet *s; static dispatch_once_t once; dispatch_once(&once, ^{ s = [NSMutableOrderedSet orderedSet]; }); return s; }
NSArray<NSString *> *sources_waiting(void) { NSMutableOrderedSet *w = waiting(); @synchronized (w) { return [w.array copy]; } }
void sources_install(NSDictionary *package, void (^done)(NSString *error)) {
    NSString *identifier = text(package[@"id"]); void (^finish)(NSString *) = ^(NSString *error) { changed(); dispatch_async(dispatch_get_main_queue(), ^{ if (done) done(error); }); };
    if (!valid_id(identifier)) { finish(T(@"The package has no usable identifier.")); return; }
    if (!rl_device_fits(text(package[@"only"]))) { finish(T(@"This tweak is made for another kind of device.")); return; }
    void (^store)(NSDictionary *) = ^(NSDictionary *file) {
        if (![file isKindOfClass:NSDictionary.class] || !text(file[@"script"]).length) { finish(T(@"The package has no script.")); return; }
        if (text(file[@"id"]) && ![text(file[@"id"]) isEqualToString:identifier]) { finish(T(@"The package file is for another tweak.")); return; }
        NSMutableDictionary *m = [package mutableCopy]; [m addEntriesFromDictionary:file]; m[@"id"] = identifier; m[@"installed"] = @(NSDate.date.timeIntervalSince1970);
        NSDictionary *have = sources_installed_package(identifier); BOOL old = tweak_script_is_loaded(identifier) && ![text(have[@"version"]) isEqualToString:text(m[@"version"])];
        // the icon stays with the package, so that it shows without its source
        NSData *json = [NSJSONSerialization dataWithJSONObject:m options:0 error:nil];
        if (!json || ![json writeToFile:installed_path(identifier) atomically:YES]) { finish(T(@"The package could not be saved.")); return; }
        rl_tweak_set(identifier, YES); rl_log(@"[SOURCES] installed %@ %@%@", identifier, m[@"version"], old ? @" (the old version runs until Samae is closed)" : @"");
        if (old) { NSMutableOrderedSet *w = waiting(); @synchronized (w) { [w addObject:identifier]; } }
        if (g_rl_ready) dispatch_async(rl_tweak_queue(), ^{ if (!tweak_script_is_running(identifier)) tweak_script_set_active(identifier, YES); });
        finish(nil);
    };
    if (text(package[@"script"]).length) { store(package); return; }
    NSString *file = text(package[@"file"]), *source = text(package[@"source"]); NSURL *base = index_url(source);
    NSURL *url = file && base ? [NSURL URLWithString:file relativeToURL:base] : nil;
    if (!url) { finish(T(@"The source does not say where the package is.")); return; }
    get(url.absoluteURL, kMaxPackage, ^(NSData *data, NSString *error) {
        if (!data) { finish([NSString stringWithFormat:T(@"The package could not be downloaded: %@."), error]); return; }
        NSString *want = text(package[@"sha256"]).lowercaseString;
        if (want.length && ![want isEqualToString:sha256(data)]) { finish(T(@"The downloaded package is not the one the source lists (checksum mismatch).")); return; }
        store([NSJSONSerialization JSONObjectWithData:data options:0 error:nil]);
    });
}
void sources_uninstall(NSString *identifier) {
    if (!valid_id(identifier)) return;
    tweak_script_set_active(identifier, NO);
    [NSFileManager.defaultManager removeItemAtPath:installed_path(identifier) error:nil];
    NSMutableOrderedSet *w = waiting(); @synchronized (w) { [w removeObject:identifier]; }
    rl_log(@"[SOURCES] removed %@", identifier); changed();
}

// ---------------- icons ----------------
void sources_icon(NSDictionary *item, void (^done)(UIImage *)) {
    static NSCache *cache; static NSMutableSet *none; static dispatch_once_t once; dispatch_once(&once, ^{ cache = [NSCache new]; none = [NSMutableSet set]; });
    NSString *inl = text(item[@"iconData"]), *icon = text(item[@"icon"]), *source = text(item[@"source"]) ?: text(item[@"url"]);
    NSString *key = inl.length ? inl : [NSString stringWithFormat:@"%@|%@", source, icon];
    UIImage *hit = [cache objectForKey:key]; if (hit) { done(hit); return; }
    void (^give)(NSData *) = ^(NSData *d) { UIImage *image = d.length && d.length < 4 * 1024 * 1024 ? [UIImage imageWithData:d] : nil;
        CGFloat most = image ? MAX(image.size.width, image.size.height) * image.scale : 0; if (most > 180) image = [image imageByPreparingThumbnailOfSize:CGSizeMake(image.size.width * image.scale * 180 / most, image.size.height * image.scale * 180 / most)] ?: image;       // (a row shows 52 pt)
        if (image) [cache setObject:image forKey:key];
        dispatch_async(dispatch_get_main_queue(), ^{ done(image); }); };
    if (inl.length) { dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ give([[NSData alloc] initWithBase64EncodedString:inl options:NSDataBase64DecodingIgnoreUnknownCharacters]); }); return; }
    NSURL *base = source ? index_url(source) : nil, *url = icon.length && base ? [NSURL URLWithString:icon relativeToURL:base] : nil;
    if (!url) { done(nil); return; } @synchronized (none) { if ([none containsObject:key]) { done(nil); return; } }        // (it is not there: asked once in a run)
    get(url.absoluteURL, 4 * 1024 * 1024, ^(NSData *data, NSString *error) { if ([error hasSuffix:@" 404"]) @synchronized (none) { [none addObject:key]; } give(data); });
}

// ---------------- settings ----------------
NSArray<NSDictionary *> *sources_prefs_schema(NSString *identifier) {
    NSArray *rows = sources_installed_package(identifier)[@"prefs"]; if (![rows isKindOfClass:NSArray.class] || !rows.count) return nil;
    NSDictionary *kinds = @{ @"switch": @(PrefSwitch), @"slider": @(PrefSlider), @"text": @(PrefText), @"choice": @(PrefChoice), @"note": @(PrefNote) };
    NSMutableArray *out = [NSMutableArray array];
    for (NSDictionary *r in rows) {
        if (![r isKindOfClass:NSDictionary.class]) continue;
        NSNumber *kind = kinds[text(r[@"kind"]) ?: @""]; NSString *title = text(r[@"title"]) ?: text(r[@"key"]); if (!kind || !title) continue;
        NSMutableDictionary *m = [@{ @"key": text(r[@"key"]) ?: @"", @"title": title, @"kind": kind } mutableCopy];
        if (kind.integerValue != PrefNote && ![m[@"key"] length]) continue;
        id def = r[@"default"];
        switch ((PrefKind)kind.integerValue) {
            case PrefSwitch: m[@"default"] = @([def respondsToSelector:@selector(boolValue)] && [def boolValue]); break;
            case PrefSlider: { double lo = [r[@"min"] respondsToSelector:@selector(doubleValue)] ? [r[@"min"] doubleValue] : 0, hi = [r[@"max"] respondsToSelector:@selector(doubleValue)] ? [r[@"max"] doubleValue] : 1;
                if (hi <= lo) continue; double step = [r[@"step"] respondsToSelector:@selector(doubleValue)] ? [r[@"step"] doubleValue] : 0; if (step <= 0) step = (hi - lo) / 100;
                double d = [def respondsToSelector:@selector(doubleValue)] ? [def doubleValue] : lo; m[@"min"] = @(lo); m[@"max"] = @(hi); m[@"step"] = @(step); m[@"default"] = @(MIN(hi, MAX(lo, d))); break; }
            case PrefText: m[@"default"] = text(def) ?: @""; break;
            case PrefChoice: { NSMutableArray *options = [NSMutableArray array]; if ([r[@"options"] isKindOfClass:NSArray.class]) for (id o in r[@"options"]) if (text(o)) [options addObject:text(o)];
                if (!options.count) continue; m[@"options"] = options; m[@"default"] = text(def) && [options containsObject:text(def)] ? text(def) : options[0]; break; }
            case PrefNote: m[@"default"] = @""; break;
        }
        [out addObject:m];
    }
    return out.count ? out : nil;
}
