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
NSArray<NSDictionary *> *sources_search(NSString *query, NSString *url);   // packages that hold every word of the query, those with it in the name first; url: of that source only
BOOL sources_match(NSString *in, NSString *query);
NSString *sources_words(NSDictionary *package);                     // what a search looks at
NSArray<NSDictionary *> *sources_updates(void);                     // newer versions of installed packages, each from the source it was installed from
void sources_update_all(void (^done)(NSString *error));             // one after the other; error: the first one
NSArray<NSString *> *sources_waiting(void);                         // identifiers of tweaks that were updated while their old version runs
NSComparisonResult sources_compare_versions(NSString *a, NSString *b);
void sources_icon(NSDictionary *item, void (^done)(UIImage *image));           // of a source or a package; on the main queue
NSArray<NSDictionary *> *sources_prefs_schema(NSString *identifier);            // rows as Prefs.h wants them

// The menu of a row (touch and hold): copy or share the address of a source. nil for the source inside the app.
UIContextMenuConfiguration *source_menu(NSString *url, UIViewController *from, UIView *row);

UISearchController *search_field(UIViewController *page, UIViewController *results, id<UISearchResultsUpdating> updater, NSString *placeholder);       // puts a search field on a page

@interface SourcesViewController : UITableViewController      // the "Sources" tab
/// When YES, the source list is for browsing only. Samae's unified Sources
/// screen owns add/remove so the app has one place to manage sources.
@property (nonatomic) BOOL readOnly;
@end
