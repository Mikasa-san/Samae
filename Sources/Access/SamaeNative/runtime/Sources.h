//  Sources.h - sources of tweaks (Sources.m) and the tab that shows them (SourcesUI.m).
//
//  A source is a folder on a web server:
//      repo.json                 { "name", "description", "icon", "packages": [ package, ... ] }
//      a package                 { "id", "name", "version", "author", "description", "section", "icon", "only" ("duo" / "bar"),
//                                  "file": "packages/<id>-<version>.json", "sha256": "<of that file>" }
//      the package file          the same fields, with "script" (the tweak's JavaScript, Script.m) and "prefs"
//  "icon" and "file" are relative to repo.json. A package can also carry "script" and "prefs" in repo.json itself
//  (and its icon as "iconData", base64 PNG): the source built into the app is one such file. tools/make_source.py
//  writes all of it from a folder of tweaks (source_template/).
#import <UIKit/UIKit.h>

extern NSString *const SourcesChanged;              // notification: sources, their packages or the installed set changed
extern NSString *const kDefaultSourceURL;           // the source inside the app

NSArray<NSDictionary *> *sources_all(void);         // { url, name, description, icon, iconData, packages, error, fetched }
NSString *sources_add(NSString *url);               // nil = added (and being fetched), else why not
void sources_remove(NSString *url);
void sources_refresh(void (^done)(void));           // fetches every source again

NSArray<NSDictionary *> *sources_installed(void);                   // installed package files
NSDictionary *sources_installed_package(NSString *identifier);
// the newest package with that id among the sources (nil = none); its source's url is in "source"
NSDictionary *sources_available_package(NSString *identifier);
void sources_install(NSDictionary *package, void (^done)(NSString *error));     // also an update
void sources_uninstall(NSString *identifier);
NSComparisonResult sources_compare_versions(NSString *a, NSString *b);
void sources_icon(NSDictionary *item, void (^done)(UIImage *image));           // of a source or a package; on the main queue
NSArray<NSDictionary *> *sources_prefs_schema(NSString *identifier);            // rows as Prefs.h wants them

@interface SourcesViewController : UITableViewController      // the "Sources" tab
/// When YES, the source list is for browsing only. Samae's unified Sources
/// screen owns add/remove so the app has one place to manage sources.
@property (nonatomic) BOOL readOnly;
@end
