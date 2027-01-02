//  PrefsUI.m - the "Tweaks" tab: every tweak compiled into the app with its switch, and a page of settings for the
//  tweaks that have some (Prefs.m).
#import "Prefs.h"
#import "Bridge.h"
#import "Sources.h"
#import "Script.h"
#import "AppInject.h"

// ---------------- one tweak's settings ----------------
@interface TweakPrefsViewController () <UITextFieldDelegate>
@property (nonatomic, copy) NSString *tweak;
@end

@implementation TweakPrefsViewController { NSArray<NSDictionary *> *_rows; }
- (instancetype)initWithTweak:(NSString *)tweak {
    if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) { _tweak = [tweak copy]; _rows = prefs_schema(tweak) ?: @[]; self.title = tweak; }
    return self;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:T(@"Defaults") style:UIBarButtonItemStylePlain target:self action:@selector(defaults)];
}
- (void)defaults {
    [self.view endEditing:YES]; UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Reset all settings of this tweak?") message:nil preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Reset") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) { prefs_reset(self->_tweak); [self.tableView reloadData]; }]];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (NSArray<NSDictionary *> *)settings { return [_rows filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSDictionary *r, id b) { return [r[@"kind"] integerValue] != PrefNote; }]]; }
- (NSString *)notes { NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *r in _rows) if ([r[@"kind"] integerValue] == PrefNote) [a addObject:T(r[@"title"])]; return [a componentsJoinedByString:@"\n"]; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return 1; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return [self settings].count; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s { return [self notes]; }
static NSString *number_text(double v, double step) {       // as many decimals as the step has
    int n = 0; for (double s = step; n < 3 && fabs(s - round(s)) > 1e-6; s *= 10) n++;
    return [NSString stringWithFormat:@"%.*f", n, v];
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSDictionary *r = [self settings][ip.row]; NSString *key = r[@"key"]; PrefKind kind = [r[@"kind"] integerValue]; id value = prefs_get(_tweak, key);
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone; cell.textLabel.text = T(r[@"title"]); cell.textLabel.numberOfLines = 0;
    __weak typeof(self) me = self; NSString *tweak = _tweak;
    if (kind == PrefSwitch) {
        UISwitch *sw = [UISwitch new]; sw.on = [value boolValue];
        [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { prefs_set(tweak, key, @(((UISwitch *)a.sender).on)); }] forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
    } else if (kind == PrefSlider) {
        // title and value on the first line, the slider under them
        double lo = [r[@"min"] doubleValue], hi = [r[@"max"] doubleValue], step = [r[@"step"] doubleValue] ?: 1;
        cell.textLabel.text = nil;
        UILabel *title = [UILabel new], *shown = [UILabel new]; UISlider *slider = [UISlider new];
        title.text = T(r[@"title"]); title.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody]; title.numberOfLines = 0;
        shown.text = number_text([value doubleValue], step); shown.textColor = UIColor.secondaryLabelColor; shown.font = [UIFont monospacedDigitSystemFontOfSize:17 weight:UIFontWeightRegular];
        [shown setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        slider.minimumValue = lo; slider.maximumValue = hi; slider.value = [value doubleValue];
        [slider addAction:[UIAction actionWithHandler:^(UIAction *a) { UISlider *s = a.sender; double v = round(s.value / step) * step; v = MIN(hi, MAX(lo, v));
            if (fabs(v - [prefs_get(tweak, key) doubleValue]) < 1e-6) return;
            shown.text = number_text(v, step); prefs_set(tweak, key, @(v)); }] forControlEvents:UIControlEventValueChanged];
        [slider addAction:[UIAction actionWithHandler:^(UIAction *a) { UISlider *s = a.sender; [s setValue:[prefs_get(tweak, key) doubleValue] animated:YES]; }] forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside];
        UIStackView *top = [[UIStackView alloc] initWithArrangedSubviews:@[title, shown]]; top.spacing = 8;
        UIStackView *all = [[UIStackView alloc] initWithArrangedSubviews:@[top, slider]]; all.axis = UILayoutConstraintAxisVertical; all.spacing = 6; all.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:all]; UILayoutGuide *g = cell.contentView.layoutMarginsGuide;
        [NSLayoutConstraint activateConstraints:@[[all.topAnchor constraintEqualToAnchor:g.topAnchor constant:2], [all.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-2],
            [all.leadingAnchor constraintEqualToAnchor:g.leadingAnchor], [all.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
    } else if (kind == PrefText) {
        UITextField *field = [[UITextField alloc] initWithFrame:CGRectMake(0, 0, 190, 34)]; field.text = [value description]; field.placeholder = [r[@"default"] description];
        field.textAlignment = NSTextAlignmentRight; field.autocorrectionType = UITextAutocorrectionTypeNo; field.autocapitalizationType = UITextAutocapitalizationTypeNone; field.spellCheckingType = UITextSpellCheckingTypeNo;
        field.returnKeyType = UIReturnKeyDone; field.clearButtonMode = UITextFieldViewModeWhileEditing; field.delegate = self; field.textColor = UIColor.secondaryLabelColor;
        [field addAction:[UIAction actionWithHandler:^(UIAction *a) { UITextField *f = a.sender; prefs_set(tweak, key, f.text.length ? f.text : nil); if (!f.text.length) f.text = [prefs_get(tweak, key) description]; }] forControlEvents:UIControlEventEditingDidEnd];
        cell.accessoryView = field;
    } else if (kind == PrefChoice) {
        // a pop-up button: the options as a menu, the chosen one as its title
        NSMutableArray *items = [NSMutableArray array]; NSString *now = [value description];
        UIButtonConfiguration *conf = [UIButtonConfiguration plainButtonConfiguration]; conf.contentInsets = NSDirectionalEdgeInsetsMake(6, 6, 6, 0);
        UIButton *button = [UIButton buttonWithConfiguration:conf primaryAction:nil];
        for (NSString *option in r[@"options"]) { UIAction *a = [UIAction actionWithTitle:T(option) image:nil identifier:nil handler:^(UIAction *act) { prefs_set(tweak, key, option); [me.tableView reloadData]; }];
            a.state = [option isEqualToString:now] ? UIMenuElementStateOn : UIMenuElementStateOff; [items addObject:a]; }
        button.menu = [UIMenu menuWithChildren:items]; button.showsMenuAsPrimaryAction = YES; button.changesSelectionAsPrimaryAction = YES;
        [button sizeToFit]; CGRect f = button.frame; f.size.width = MIN(MAX(f.size.width, 60), 220); f.size.height = 36; button.frame = f;
        cell.accessoryView = button;
    }
    return cell;
}
- (BOOL)textFieldShouldReturn:(UITextField *)field { [field resignFirstResponder]; return YES; }
@end

// ---------------- the list of tweaks ----------------
// The tweaks that are on, and under them one row that opens the list of those that are off. Both hold the tweaks compiled
// into the app and the ones installed from sources (Sources.m). A tweak of the second kind is known by its package
// identifier; its row shows the package's name and icon.
static NSString *const kShowOff = @"showTweaksThatAreOff";
static UIImage *tweak_icon(UIImage *image) {        // 32 pt; nil: a placeholder, so that all names begin at the same place
    CGRect r = CGRectMake(0, 0, 32, 32);
    return [[[UIGraphicsImageRenderer alloc] initWithSize:r.size] imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [[UIBezierPath bezierPathWithRoundedRect:r cornerRadius:7] addClip]; if (image) { [image drawInRect:r]; return; }
        [UIColor.tertiarySystemFillColor setFill]; UIRectFill(r);
        UIImage *s = [[UIImage systemImageNamed:@"puzzlepiece.extension" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:15]] imageWithTintColor:UIColor.secondaryLabelColor];
        [s drawAtPoint:CGPointMake((32 - s.size.width) / 2, (32 - s.size.height) / 2)]; }];
}
@interface TweaksViewController () <UISearchResultsUpdating>
@end
@implementation TweaksViewController { NSArray<NSString *> *_names, *_on, *_off; NSArray<NSDictionary *> *_installed; NSDictionary<NSString *, NSDictionary *> *_packages; NSString *_query; }
- (instancetype)init { return [super initWithStyle:UITableViewStyleInsetGrouped]; }
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = T(@"Tweaks");
    NSMutableArray *a = [NSMutableArray array]; for (NSString *n in rl_tweak_names()) if (![n isEqualToString:@"selftest"] && rl_tweak_fits(n)) [a addObject:n]; _names = a;
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil];
    UISearchController *s = search_field(self, nil, self, T(@"Search installed tweaks")); self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    for (NSString *arg in NSProcessInfo.processInfo.arguments) if ([arg hasPrefix:@"search="]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ s.active = YES; s.searchBar.text = [arg substringFromIndex:7]; });
}
- (void)updateSearchResultsForSearchController:(UISearchController *)s {
    NSString *q = [s.searchBar.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet]; if ([q isEqual:_query ?: @""]) return; _query = q.length ? q : nil; [self sort]; [self.tableView reloadData]; }
// Turning everything off and on again: to find out whether a tweak causes a problem. What was on is kept until then.
static NSString *const kWereOn = @"tweaksWereOn";
- (NSArray<NSString *> *)shown { return [_names arrayByAddingObjectsFromArray:[_installed valueForKey:@"id"] ?: @[]]; }
- (NSArray<NSString *> *)on { return [[self shown] filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return rl_tweak_on(n); }]]; }
- (NSDictionary *)package:(NSString *)name { return name ? _packages[name] : nil; }
- (NSString *)title:(NSString *)name { return [self package:name][@"name"] ?: name; }
- (void)sort {
    NSArray *all = [[self shown] sortedArrayUsingComparator:^NSComparisonResult(NSString *a, NSString *b) { return [[self title:a] localizedCaseInsensitiveCompare:[self title:b]]; }];
    if (_query) all = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { NSDictionary *p = [self package:n]; return sources_match(p ? sources_words(p) : n, self->_query); }]];
    _on = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return rl_tweak_on(n); }]];
    _off = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return !rl_tweak_on(n); }]];
}
- (void)moved {            // a switch was changed: its row goes to the other list
    NSArray *on = _on, *off = _off; [self sort]; if ([on isEqual:_on] && [off isEqual:_off]) return;
    [UIView transitionWithView:self.tableView duration:0.25 options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction animations:^{ [self.tableView reloadData]; } completion:nil];
}
- (BOOL)open { return _query || !_on.count || [NSUserDefaults.standardUserDefaults boolForKey:kShowOff]; }       // (nothing is on: nothing to hide the others for)
- (NSString *)tweakAt:(NSIndexPath *)ip { return !ip.section ? (_on.count ? _on[ip.row] : nil) : ip.row ? _off[ip.row - 1] : nil; }      // nil: the row that opens the list, or "no tweak is on"
- (void)showAllButton {
    BOOL any = [self on].count > 0, back = !any && [NSUserDefaults.standardUserDefaults arrayForKey:kWereOn].count > 0;
    self.navigationItem.rightBarButtonItem = any || back ? [[UIBarButtonItem alloc] initWithTitle:any ? T(@"Turn All Off") : T(@"Turn Back On") style:UIBarButtonItemStylePlain target:self action:any ? @selector(allOff) : @selector(backOn)] : nil;
}
- (void)set:(NSArray<NSString *> *)names on:(BOOL)on {
    NSArray *scripts = [_installed valueForKey:@"id"];
    for (NSString *n in names) { rl_tweak_set(n, on); BOOL script = [scripts containsObject:n]; dispatch_async(rl_tweak_queue(), ^{ if (script) tweak_script_set_active(n, on); }); }
    [self reload];
}
- (void)allOff {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Turn off all tweaks?") message:T(@"Built-in tweaks that are already running stay until Samae is closed. You can turn the same tweaks back on here.") preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Turn All Off") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { NSArray *on = [self on]; [NSUserDefaults.standardUserDefaults setObject:on forKey:kWereOn]; [self set:on on:NO]; }]];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (void)backOn {
    NSArray *shown = [self shown]; NSMutableArray *names = [NSMutableArray array]; for (NSString *n in [NSUserDefaults.standardUserDefaults arrayForKey:kWereOn]) if ([shown containsObject:n]) [names addObject:n];
    [NSUserDefaults.standardUserDefaults removeObjectForKey:kWereOn]; [self set:names on:YES];
}
- (void)reload {
    NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *p in sources_installed()) if (rl_device_fits(p[@"only"]) && !p[@"app"]) [a addObject:p];       // (tweaks for an app: "Apps" tab)
    _installed = a; _packages = [NSDictionary dictionaryWithObjects:a forKeys:[a valueForKey:@"id"]]; [self sort]; [self.tableView reloadData]; [self showAllButton];
}
- (void)viewWillAppear:(BOOL)animated { [super viewWillAppear:animated]; [self reload]; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return _off.count ? 2 : 1; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return s ? ([self open] ? _off.count + 1 : 1) : MAX(1, _on.count); }
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return s ? nil : T(@"On"); }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (s != [self numberOfSectionsInTableView:tv] - 1) return nil;
    return T(@"Built-in tweaks start with the next Inject and run until Samae is closed. Tweaks from sources start and stop with their switch. Swipe one of those to remove it.");
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSString *name = [self tweakAt:ip]; if (!name) {
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:nil];
        if (!ip.section) { cell.textLabel.text = !_query ? T(@"No tweak is on") : _off.count ? T(@"None of them is on") : T(@"Nothing found."); cell.textLabel.textColor = UIColor.secondaryLabelColor; cell.selectionStyle = UITableViewCellSelectionStyleNone; return cell; }
        BOOL open = [self open]; cell.textLabel.text = T(@"Off"); cell.detailTextLabel.text = @(_off.count).stringValue; if (!_on.count || _query) { cell.selectionStyle = UITableViewCellSelectionStyleNone; return cell; }
        UIImageView *arrow = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:open ? @"chevron.down" : @"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightSemibold]]];
        arrow.tintColor = UIColor.tertiaryLabelColor; cell.accessoryView = arrow; cell.accessibilityTraits |= UIAccessibilityTraitButton; cell.accessibilityValue = [NSString stringWithFormat:@"%lu, %@", (unsigned long)_off.count, open ? T(@"expanded") : T(@"collapsed")]; return cell; }
    NSDictionary *package = [self package:name]; BOOL settings = prefs_schema(name).count > 0;
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    cell.textLabel.text = package ? (package[@"name"] ?: name) : name;
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@%@", package ? package[@"version"] ?: @"" : T(@"Built in"), settings ? [@" · " stringByAppendingString:T(@"Settings")] : @""]; cell.detailTextLabel.textColor = UIColor.secondaryLabelColor; cell.imageView.image = tweak_icon(nil);
    cell.selectionStyle = settings ? UITableViewCellSelectionStyleDefault : UITableViewCellSelectionStyleNone;
    if (package) { __weak UITableViewCell *weak = cell; sources_icon(package, ^(UIImage *image) { if (image) weak.imageView.image = tweak_icon(image); }); }
    UISwitch *sw = [UISwitch new]; sw.on = rl_tweak_on(name);
    __weak typeof(self) me = self;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { BOOL on = ((UISwitch *)a.sender).on; rl_tweak_set(name, on); [me showAllButton];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [me moved]; });       // (once the switch has moved)
        dispatch_async(rl_tweak_queue(), ^{ if (package) tweak_script_set_active(name, on); }); }] forControlEvents:UIControlEventValueChanged];
    if (settings) {          // the switch, and a chevron beside it
        UIImageView *chevron = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightSemibold]]];
        chevron.tintColor = UIColor.tertiaryLabelColor;
        UIStackView *both = [[UIStackView alloc] initWithArrangedSubviews:@[sw, chevron]]; both.spacing = 10; both.alignment = UIStackViewAlignmentCenter;
        CGSize size = [both systemLayoutSizeFittingSize:UILayoutFittingCompressedSize]; both.frame = (CGRect){CGPointZero, size}; cell.accessoryView = both;
    } else cell.accessoryView = sw;
    return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES]; NSString *name = [self tweakAt:ip];
    if (!name) { if (!ip.section || !_on.count || _query) return; [NSUserDefaults.standardUserDefaults setBool:![self open] forKey:kShowOff]; [tv reloadSections:[NSIndexSet indexSetWithIndex:1] withRowAnimation:UITableViewRowAnimationFade]; return; }
    if (!prefs_schema(name).count) return;
    TweakPrefsViewController *page = [[TweakPrefsViewController alloc] initWithTweak:name]; page.title = [self title:name];
    [self.navigationController pushViewController:page animated:YES];
}
- (UIContextMenuConfiguration *)tableView:(UITableView *)tv contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)ip point:(CGPoint)point {
    return source_menu([self package:[self tweakAt:ip]][@"source"], self, [tv cellForRowAtIndexPath:ip]);
}
- (BOOL)tableView:(UITableView *)tv canEditRowAtIndexPath:(NSIndexPath *)ip { return [self package:[self tweakAt:ip]] != nil; }
- (UISwipeActionsConfiguration *)tableView:(UITableView *)tv trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)ip {
    NSString *identifier = [self package:[self tweakAt:ip]][@"id"]; if (!identifier) return nil;
    return [UISwipeActionsConfiguration configurationWithActions:@[[UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:T(@"Remove") handler:^(UIContextualAction *a, UIView *v, void (^done)(BOOL)) { sources_uninstall(identifier); done(YES); }]]];
}
@end
