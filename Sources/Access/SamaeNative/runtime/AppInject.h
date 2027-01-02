//  AppInject.h - script tweaks inside ordinary apps (AppInject.m) and the "Apps" tab (AppsUI.m).
//
//  SpringBoard comes first: its engine keeps this app running in the background and opens the other app. Each app
//  that is entered gets an engine of its own (AppEngine/), so its hooks and scripts live beside SpringBoard's.
#import <UIKit/UIKit.h>

@interface TargetApp : NSObject
@property (nonatomic, copy) NSString *bundle, *name, *executable, *path, *container;
@end

NSArray<TargetApp *> *app_list(void);                       // the installed apps a user can see, by name (asks SpringBoard; empty before Inject)
BOOL app_is_running_tweaks(NSString *bundle);               // an engine of this run stands in that app
void app_inject(NSString *bundle, void (^done)(NSString *error));       // done on the main queue; nil = the tweaks run
NSArray<NSDictionary *> *app_tweaks(NSString *bundle);      // the installed packages with that "app"

// switches of a source tweak, whichever process it runs in
void tweak_script_set_active(NSString *identifier, BOOL on);
BOOL tweak_script_is_running(NSString *identifier);
BOOL tweak_script_is_loaded(NSString *identifier);
NSString *app_eval(NSString *code);                         // development: a line of JavaScript in the app entered last (Cmd.m)
NSString *app_hook_stats(void);
NSString *app_eval_in(NSString *bundle, NSString *code);       // the same in a certain app
extern NSString *const KeyboardApp;                         // the process that shows the keyboard of every app (KeyboardStyle.m)

@interface AppsViewController : UITableViewController
@end
