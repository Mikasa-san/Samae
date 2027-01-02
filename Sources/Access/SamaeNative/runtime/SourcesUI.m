//  SourcesUI.m - the "Sources" tab: the list of sources, a source's packages, one package.
#import "Sources.h"
#import "Prefs.h"
#import "Bridge.h"

static UIImage *rounded(UIImage *image, CGFloat side) {
    UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(side, side)];
    return [r imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, side, side) cornerRadius:side * 0.225] addClip]; [image drawInRect:CGRectMake(0, 0, side, side)]; }];
}
static UIImage *placeholder(NSString *symbol, CGFloat side) {
    UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(side, side)];
    return [r imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, side, side) cornerRadius:side * 0.225] addClip];
        [UIColor.tertiarySystemFillColor setFill]; UIRectFill(CGRectMake(0, 0, side, side));
        UIImage *s = [[UIImage systemImageNamed:symbol withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:side * 0.45 weight:UIImageSymbolWeightRegular]] imageWithTintColor:UIColor.secondaryLabelColor];
        [s drawAtPoint:CGPointMake((side - s.size.width) / 2, (side - s.size.height) / 2)]; }];
}

// A font that follows the text size of the Settings app.
static UIFont *scaled(CGFloat size, UIFontWeight weight, UIFontTextStyle style) { return [[UIFontMetrics metricsForTextStyle:style] scaledFontForFont:[UIFont systemFontOfSize:size weight:weight]]; }

// A row with an icon, a title, one or two grey lines and a button at the right.
@interface SourceCell : UITableViewCell
@property (nonatomic, strong) UIImageView *icon;
@property (nonatomic, strong) UILabel *title, *line1, *line2;
@property (nonatomic, strong) UIButton *button;
@property (nonatomic, copy) NSString *token;            // what the row shows now (an icon that arrives late checks it)
@property (nonatomic, copy) void (^tapped)(void);
@end
@implementation SourceCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuse {
    if (!(self = [super initWithStyle:style reuseIdentifier:reuse])) return nil;
    _icon = [UIImageView new]; _icon.contentMode = UIViewContentModeScaleAspectFit;
    _title = [UILabel new]; _title.font = scaled(17, UIFontWeightSemibold, UIFontTextStyleHeadline); _title.numberOfLines = 2;
    _line1 = [UILabel new]; _line1.font = scaled(13, UIFontWeightRegular, UIFontTextStyleFootnote); _line1.textColor = UIColor.secondaryLabelColor;
    _line2 = [UILabel new]; _line2.font = scaled(13, UIFontWeightRegular, UIFontTextStyleFootnote); _title.adjustsFontForContentSizeCategory = _line1.adjustsFontForContentSizeCategory = YES; _line2.textColor = UIColor.secondaryLabelColor; _line2.numberOfLines = 2; _line2.adjustsFontForContentSizeCategory = YES;
    UIButtonConfiguration *conf = [UIButtonConfiguration grayButtonConfiguration]; conf.cornerStyle = UIButtonConfigurationCornerStyleCapsule; conf.buttonSize = UIButtonConfigurationSizeSmall;
    _button = [UIButton buttonWithConfiguration:conf primaryAction:nil]; __weak SourceCell *me = self;
    [_button addAction:[UIAction actionWithHandler:^(UIAction *a) { if (me.tapped) me.tapped(); }] forControlEvents:UIControlEventTouchUpInside];
    [_button setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [_button setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    UIStackView *texts = [[UIStackView alloc] initWithArrangedSubviews:@[_title, _line1, _line2]]; texts.axis = UILayoutConstraintAxisVertical; texts.spacing = 2;
    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[_icon, texts, _button]]; row.spacing = 12; row.alignment = UIStackViewAlignmentCenter; row.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:row]; UILayoutGuide *g = self.contentView.layoutMarginsGuide;
    [NSLayoutConstraint activateConstraints:@[[_icon.widthAnchor constraintEqualToConstant:52], [_icon.heightAnchor constraintEqualToConstant:52],
        [row.topAnchor constraintEqualToAnchor:g.topAnchor constant:2], [row.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-2],
        [row.leadingAnchor constraintEqualToAnchor:g.leadingAnchor], [row.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
    return self;
}
- (void)show:(NSDictionary *)item symbol:(NSString *)symbol {
    NSString *token = [NSString stringWithFormat:@"%@|%@|%@", item[@"url"] ?: item[@"source"], item[@"id"], item[@"version"]]; self.token = token;
    self.icon.image = placeholder(symbol, 52); __weak SourceCell *me = self;
    sources_icon(item, ^(UIImage *image) { if (image && [me.token isEqualToString:token]) me.icon.image = rounded(image, 52); });
}
@end

// "GET", "UPDATE" or "INSTALLED" for a package, by what is installed; "OTHER DEVICE" for one this device is not meant for.
static NSString *package_action(NSDictionary *package) {
    if (!rl_device_fits([package[@"only"] isKindOfClass:NSString.class] ? package[@"only"] : nil)) return @"OTHER DEVICE";
    NSDictionary *have = sources_installed_package(package[@"id"]); if (!have) return @"GET";
    return sources_compare_versions(package[@"version"], have[@"version"]) == NSOrderedDescending ? @"UPDATE" : @"INSTALLED";
}
static void show_error(UIViewController *from, NSString *title, NSString *message) {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [from presentViewController:a animated:YES completion:nil];
}

UIContextMenuConfiguration *source_menu(NSString *url, UIViewController *from, UIView *row) {
    if (![url isKindOfClass:NSString.class] || ![url hasPrefix:@"http"]) return nil; __weak UIViewController *me = from; __weak UIView *at = row;
    NSMutableArray *all = [NSMutableArray array]; for (NSDictionary *s in sources_all()) if (![s[@"url"] isEqualToString:kDefaultSourceURL]) [all addObject:s[@"url"]];
    NSMutableArray *items = [NSMutableArray array];
    [items addObject:[UIAction actionWithTitle:T(@"Copy Source Address") image:[UIImage systemImageNamed:@"doc.on.doc"] identifier:nil handler:^(UIAction *a) { UIPasteboard.generalPasteboard.string = url; }]];
    if (all.count > 1 && [from isKindOfClass:SourcesViewController.class]) [items addObject:[UIAction actionWithTitle:T(@"Copy All Addresses") image:[UIImage systemImageNamed:@"list.bullet"] identifier:nil handler:^(UIAction *a) { UIPasteboard.generalPasteboard.string = [all componentsJoinedByString:@"\n"]; }]];
    [items addObject:[UIAction actionWithTitle:T(@"Share…") image:[UIImage systemImageNamed:@"square.and.arrow.up"] identifier:nil handler:^(UIAction *a) {
        UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[url] applicationActivities:nil]; UIView *v = at ?: me.view; share.popoverPresentationController.sourceView = v; share.popoverPresentationController.sourceRect = v.bounds;
        [me presentViewController:share animated:YES completion:nil]; }]];
    return [UIContextMenuConfiguration configurationWithIdentifier:nil previewProvider:nil actionProvider:^UIMenu *(NSArray *suggested) { return [UIMenu menuWithTitle:url children:items]; }];
}

// The row of a package, in its source and among the updates.
static void show_package(SourceCell *cell, NSDictionary *p, UIViewController *from) {
    cell.title.text = p[@"name"]; cell.line1.text = [NSString stringWithFormat:@"%@ · %@", [p[@"author"] isKindOfClass:NSString.class] ? p[@"author"] : p[@"id"], p[@"version"]];
    cell.line2.text = [p[@"description"] isKindOfClass:NSString.class] ? p[@"description"] : nil;
    NSString *action = package_action(p); UIButtonConfiguration *conf = [UIButtonConfiguration grayButtonConfiguration]; conf.cornerStyle = UIButtonConfigurationCornerStyleCapsule; conf.buttonSize = UIButtonConfigurationSizeSmall;
    BOOL other = [action isEqualToString:@"OTHER DEVICE"];
    conf.title = [action isEqualToString:@"INSTALLED"] ? @"✓" : other ? ([p[@"only"] isEqualToString:@"duo"] ? T(@"Duo only") : T(@"Not for Duo")) : T(action); cell.button.configuration = conf; cell.button.enabled = ![action isEqualToString:@"INSTALLED"] && !other; cell.button.accessibilityLabel = [action isEqualToString:@"INSTALLED"] ? T(@"Installed") : nil;
    __weak UIViewController *me = from; __weak SourceCell *wc = cell;
    cell.tapped = ^{ wc.button.enabled = NO; sources_install(p, ^(NSString *error) { if (error) show_error(me, T(@"Not installed"), error); }); };
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator; [cell show:p symbol:@"puzzlepiece.extension"];
}

// ---------------- one package ----------------
@interface PackageViewController : UITableViewController
@property (nonatomic, copy) NSDictionary *package;
@end
@implementation PackageViewController { BOOL _busy; }
- (instancetype)initWithPackage:(NSDictionary *)package {
    if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) { _package = [package copy]; self.title = package[@"name"]; }
    return self;
}
- (void)viewDidLoad { [super viewDidLoad]; self.navigationItem.largeTitleDisplayMode = UINavigationItemLargeTitleDisplayModeNever;
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil]; }
- (void)reload {         // the source may list a newer version by now
    for (NSDictionary *s in sources_all()) if ([s[@"url"] isEqual:_package[@"source"]]) for (NSDictionary *p in s[@"packages"])
        if ([p[@"id"] isEqual:_package[@"id"]] && sources_compare_versions(p[@"version"], _package[@"version"]) == NSOrderedDescending) self.package = p;
    [self.tableView reloadData];
}
- (NSArray<NSArray<NSString *> *> *)facts {
    NSMutableArray *a = [NSMutableArray array]; NSDictionary *p = _package, *have = sources_installed_package(p[@"id"]);
    [a addObject:@[T(@"Version"), p[@"version"] ?: @""]];
    if (have && ![have[@"version"] isEqual:p[@"version"]]) [a addObject:@[T(@"Installed"), have[@"version"] ?: @""]];
    if ([p[@"author"] isKindOfClass:NSString.class]) [a addObject:@[T(@"Author"), p[@"author"]]];
    if ([p[@"section"] isKindOfClass:NSString.class]) [a addObject:@[T(@"Section"), p[@"section"]]];
    if ([p[@"only"] isEqual:@"duo"]) [a addObject:@[T(@"Made for"), @"iPhone Duo"]]; else if ([p[@"only"] isEqual:@"bar"]) [a addObject:@[T(@"Made for"), T(@"every device except iPhone Duo")]];
    [a addObject:@[T(@"Identifier"), p[@"id"] ?: @""]];
    NSString *from = nil; for (NSDictionary *s in sources_all()) if ([s[@"url"] isEqual:p[@"source"]]) from = s[@"name"];
    if (!from && [p[@"source"] isKindOfClass:NSString.class]) from = p[@"source"];         // (that source was removed)
    if (from) [a addObject:@[T(@"Source"), from]];
    return a;
}
- (UIContextMenuConfiguration *)tableView:(UITableView *)tv contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)ip point:(CGPoint)point {
    return ip.section == 0 || (ip.section == 2 && [[self facts][ip.row][0] isEqual:T(@"Source")]) ? source_menu(_package[@"source"], self, [tv cellForRowAtIndexPath:ip]) : nil;
}
- (BOOL)installed { return sources_installed_package(_package[@"id"]) != nil; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return 4; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s {
    return s == 0 ? 1 : s == 1 ? 1 : s == 2 ? (NSInteger)[self facts].count : ([self installed] ? (prefs_schema(_package[@"id"]).count ? 2 : 1) : 0);
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSDictionary *p = _package; __weak typeof(self) me = self;
    if (ip.section == 0) {
        SourceCell *cell = [[SourceCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil]; cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.title.text = p[@"name"]; cell.title.font = scaled(20, UIFontWeightBold, UIFontTextStyleTitle3); cell.line1.text = [p[@"author"] isKindOfClass:NSString.class] ? p[@"author"] : p[@"id"]; cell.line2.text = nil;
        NSString *action = _busy ? @"…" : package_action(p); UIButtonConfiguration *conf = [action isEqualToString:@"INSTALLED"] || [action isEqualToString:@"OTHER DEVICE"] ? [UIButtonConfiguration grayButtonConfiguration] : [UIButtonConfiguration filledButtonConfiguration];
        conf.cornerStyle = UIButtonConfigurationCornerStyleCapsule; conf.title = T(action); cell.button.configuration = conf; cell.button.enabled = !_busy && ![action isEqualToString:@"INSTALLED"] && ![action isEqualToString:@"OTHER DEVICE"];
        cell.tapped = ^{ [me install]; };
        [cell show:p symbol:@"puzzlepiece.extension"]; return cell;
    }
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:ip.section == 2 ? UITableViewCellStyleValue1 : UITableViewCellStyleDefault reuseIdentifier:nil]; cell.selectionStyle = UITableViewCellSelectionStyleNone;
    if (ip.section == 1) { cell.textLabel.numberOfLines = 0; cell.textLabel.text = [p[@"description"] isKindOfClass:NSString.class] && [p[@"description"] length] ? p[@"description"] : T(@"No description."); }
    else if (ip.section == 2) { NSArray *f = [self facts][ip.row]; cell.textLabel.text = f[0]; cell.detailTextLabel.text = f[1]; cell.detailTextLabel.adjustsFontSizeToFitWidth = YES; cell.detailTextLabel.minimumScaleFactor = 0.6; }
    else { BOOL settings = prefs_schema(p[@"id"]).count && ip.row == 0; cell.selectionStyle = UITableViewCellSelectionStyleDefault;
        cell.textLabel.text = settings ? T(@"Settings") : T(@"Remove"); cell.textLabel.textColor = settings ? UIColor.labelColor : UIColor.systemRedColor;
        cell.accessoryType = settings ? UITableViewCellAccessoryDisclosureIndicator : UITableViewCellAccessoryNone; }
    return cell;
}
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (s == 3 && [self installed] && [sources_waiting() containsObject:_package[@"id"]]) return T(@"The old version is still running. To start the new one, close Samae, open it again and tap Inject.");
    if (s != 3 || ![self installed]) return nil;
    if ([_package[@"app"] isKindOfClass:NSString.class]) return T(@"The tweak starts when you inject its app in the Apps tab. Its switch is there too.");
    if (!rl_tweak_on(_package[@"id"])) return T(@"The tweak is off. Its switch is in the Tweaks tab.");
    return g_rl_ready ? T(@"The tweak is running. Its switch is in the Tweaks tab.") : T(@"The tweak starts with the next Inject. Its switch is in the Tweaks tab.");
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES]; if (ip.section != 3) return; NSString *identifier = _package[@"id"];
    if (prefs_schema(identifier).count && ip.row == 0) { TweakPrefsViewController *page = [[TweakPrefsViewController alloc] initWithTweak:identifier]; page.title = _package[@"name"]; [self.navigationController pushViewController:page animated:YES]; }
    else sources_uninstall(identifier);
}
- (void)install {
    if (_busy) return; _busy = YES; [self.tableView reloadData]; __weak typeof(self) me = self;
    sources_install(_package, ^(NSString *error) { typeof(self) s = me; if (!s) return; s->_busy = NO; [s.tableView reloadData]; if (error) show_error(s, T(@"Not installed"), error); });
}
@end

// ---------------- search ----------------
UISearchController *search_field(UIViewController *page, UIViewController *results, id<UISearchResultsUpdating> updater, NSString *placeholder) {
    UISearchController *s = [[UISearchController alloc] initWithSearchResultsController:results]; s.searchResultsUpdater = updater; s.obscuresBackgroundDuringPresentation = results != nil; s.searchBar.placeholder = placeholder;
    s.searchBar.autocapitalizationType = UITextAutocapitalizationTypeNone; s.searchBar.autocorrectionType = UITextAutocorrectionTypeNo;
    page.navigationItem.searchController = s; page.navigationItem.hidesSearchBarWhenScrolling = NO; page.navigationItem.preferredSearchBarPlacement = UINavigationItemSearchBarPlacementStacked; page.definesPresentationContext = YES; return s;
}
// What a search finds, in every source or in one. Shown over the page with the search field.
@interface FoundViewController : UITableViewController <UISearchResultsUpdating>
@property (nonatomic, copy) NSString *url;              // nil: every source
@property (nonatomic, weak) UIViewController *page;
@end
@implementation FoundViewController { NSString *_query; NSArray<NSDictionary *> *_found; NSDictionary<NSString *, NSString *> *_names; }
- (void)viewDidLoad {
    [super viewDidLoad]; [self.tableView registerClass:SourceCell.class forCellReuseIdentifier:@"f"]; self.tableView.rowHeight = UITableViewAutomaticDimension; self.tableView.estimatedRowHeight = 76; self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil];
}
- (void)updateSearchResultsForSearchController:(UISearchController *)s {
    NSString *q = [s.searchBar.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet]; if ([q isEqual:_query]) return; _query = q; [self reload]; if (_found.count) [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0] atScrollPosition:UITableViewScrollPositionTop animated:NO]; }
- (void)reload {
    NSMutableDictionary *names = [NSMutableDictionary dictionary]; for (NSDictionary *s in sources_all()) names[s[@"url"]] = s[@"name"]; _names = names;
    _found = _query.length ? sources_search(_query, _url) : @[]; [self.tableView reloadData];
}
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return _found.count; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s { return _query.length && !_found.count ? T(@"Nothing found.") : nil; }
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    SourceCell *cell = [tv dequeueReusableCellWithIdentifier:@"f" forIndexPath:ip]; NSDictionary *p = _found[ip.row]; show_package(cell, p, self);
    if (!_url && _names[p[@"source"]]) cell.line1.text = [NSString stringWithFormat:@"%@ · %@", cell.line1.text, _names[p[@"source"]]];
    return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip { [tv deselectRowAtIndexPath:ip animated:YES]; [self.page.navigationController pushViewController:[[PackageViewController alloc] initWithPackage:_found[ip.row]] animated:YES]; }
@end
static UISearchController *search_sources(UIViewController *page, NSString *url) {
    FoundViewController *f = [[FoundViewController alloc] initWithStyle:UITableViewStyleInsetGrouped]; f.url = url; f.page = page; return search_field(page, f, f, url ? T(@"Search this source") : T(@"Search all sources"));
}

// ---------------- a source's packages ----------------
@interface PackagesViewController : UITableViewController
@property (nonatomic, copy) NSString *url;
@end
@implementation PackagesViewController { NSDictionary *_source; NSArray<NSString *> *_sections; NSDictionary<NSString *, NSArray *> *_bySection; }
- (instancetype)initWithURL:(NSString *)url { if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) _url = [url copy]; return self; }
- (void)viewDidLoad {
    [super viewDidLoad]; [self.tableView registerClass:SourceCell.class forCellReuseIdentifier:@"p"]; self.tableView.rowHeight = UITableViewAutomaticDimension; self.tableView.estimatedRowHeight = 76;
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil]; search_sources(self, _url); [self reload];
}
- (void)reload {
    _source = nil; for (NSDictionary *s in sources_all()) if ([s[@"url"] isEqualToString:_url]) _source = s;
    self.title = _source[@"name"]; NSMutableDictionary *by = [NSMutableDictionary dictionary];
    for (NSDictionary *p in _source[@"packages"]) { NSString *section = [p[@"section"] isKindOfClass:NSString.class] && [p[@"section"] length] ? p[@"section"] : @"Tweaks";
        if (!by[section]) by[section] = [NSMutableArray array]; [by[section] addObject:p]; }
    for (NSString *k in by) [by[k] sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) { return [a[@"name"] caseInsensitiveCompare:b[@"name"]]; }];
    _bySection = by; _sections = [by.allKeys sortedArrayUsingSelector:@selector(caseInsensitiveCompare:)]; [self.tableView reloadData];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return MAX(1, (NSInteger)_sections.count); }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return _sections.count ? (NSInteger)_bySection[_sections[s]].count : 0; }
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return _sections.count ? _sections[s] : nil; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (_sections.count) { if (s != (NSInteger)_sections.count - 1) return nil; NSMutableArray *a = [NSMutableArray array]; if ([_source[@"description"] length]) [a addObject:_source[@"description"]];
        if (_source[@"error"]) [a addObject:[NSString stringWithFormat:T(@"This source could not be refreshed, the list may be old: %@."), _source[@"error"]]]; return a.count ? [a componentsJoinedByString:@"\n\n"] : nil; }
    return _source[@"error"] ? [NSString stringWithFormat:T(@"This source could not be read: %@."), _source[@"error"]] : T(@"This source has no tweaks.");
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSDictionary *p = _bySection[_sections[ip.section]][ip.row]; SourceCell *cell = [tv dequeueReusableCellWithIdentifier:@"p" forIndexPath:ip]; show_package(cell, p, self); return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    [self.navigationController pushViewController:[[PackageViewController alloc] initWithPackage:_bySection[_sections[ip.section]][ip.row]] animated:YES];
}
@end

// ---------------- the list of sources ----------------
// Above the sources: the updates, when there are any.
@implementation SourcesViewController { NSArray<NSDictionary *> *_sources, *_updates; NSArray<NSString *> *_waiting; BOOL _updating; }
- (instancetype)init { return [super initWithStyle:UITableViewStyleInsetGrouped]; }
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = self.readOnly ? T(@"Native Tweaks") : T(@"Sources"); [self.tableView registerClass:SourceCell.class forCellReuseIdentifier:@"s"]; [self.tableView registerClass:SourceCell.class forCellReuseIdentifier:@"u"]; self.tableView.rowHeight = UITableViewAutomaticDimension; self.tableView.estimatedRowHeight = 76;
    if (!self.readOnly) {
        self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAdd target:self action:@selector(add)];
    }
    self.refreshControl = [UIRefreshControl new]; [self.refreshControl addTarget:self action:@selector(refresh) forControlEvents:UIControlEventValueChanged];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil]; search_sources(self, nil); [self reload];
    sources_refresh(nil);
    // unattended runs: "source=<url>" adds a source, "install=<id>" installs that package from whichever source has it,
    // "show=packages" opens the built-in source, "show=source:<url>" another one, "show=package:<id>" one package, "forget=<url>" removes
    // a source, "search=<text>" searches (also in the Tweaks tab)
    for (NSString *arg in NSProcessInfo.processInfo.arguments) {
        if ([arg hasPrefix:@"source="]) rl_log(@"[SOURCES] add %@: %@", [arg substringFromIndex:7], sources_add([arg substringFromIndex:7]) ?: @"added");
        if ([arg hasPrefix:@"install="]) { NSString *identifier = [arg substringFromIndex:8];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 4 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ NSDictionary *p = sources_available_package(identifier);
                if (!p) { rl_log(@"[SOURCES] install %@: no source has it", identifier); return; }
                sources_install(p, ^(NSString *error) { rl_log(@"[SOURCES] install %@: %@", identifier, error ?: @"done"); }); }); }
        if ([arg hasPrefix:@"forget="]) sources_remove([arg substringFromIndex:7]);
        if ([arg hasPrefix:@"show=source:"]) [self.navigationController pushViewController:[[PackagesViewController alloc] initWithURL:[arg substringFromIndex:12]] animated:NO];
        if ([arg hasPrefix:@"search="]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ UISearchController *s = self.navigationController.topViewController.navigationItem.searchController; s.active = YES; s.searchBar.text = [arg substringFromIndex:7]; });
        if ([arg hasPrefix:@"uninstall="]) sources_uninstall([arg substringFromIndex:10]);
        if ([arg isEqualToString:@"show=packages"]) [self.navigationController pushViewController:[[PackagesViewController alloc] initWithURL:kDefaultSourceURL] animated:NO];
        if ([arg hasPrefix:@"show=package:"]) { NSDictionary *p = sources_available_package([arg substringFromIndex:13]); if (p) [self.navigationController pushViewController:[[PackageViewController alloc] initWithPackage:p] animated:NO]; }
    }
}
- (void)reload {
    _sources = sources_all(); _updates = sources_updates(); _waiting = sources_waiting(); [self.tableView reloadData];
    self.navigationController.tabBarItem.badgeValue = _updates.count ? @(_updates.count).stringValue : nil;
}
- (BOOL)isUpdates:(NSInteger)section { return section == 0 && (_updates.count || _waiting.count); }
- (void)updateAll {
    if (_updating) return; _updating = YES; [self.tableView reloadData]; __weak typeof(self) me = self;
    sources_update_all(^(NSString *error) { typeof(self) s = me; if (!s) return; s->_updating = NO; [s reload]; if (error) show_error(s, T(@"Not everything was updated"), error); });
}
- (void)refresh { __weak typeof(self) me = self; sources_refresh(^{ [me.refreshControl endRefreshing]; }); }
- (void)add {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Add a source") message:T(@"The address of a source. Tweaks from a source work on SpringBoard like the built-in ones: add only sources you trust. Cydia and Sileo repos do not work.") preferredStyle:UIAlertControllerStyleAlert];
    [a addTextFieldWithConfigurationHandler:^(UITextField *f) { f.placeholder = @"https://example.com/repo"; f.keyboardType = UIKeyboardTypeURL; f.autocapitalizationType = UITextAutocapitalizationTypeNone; f.autocorrectionType = UITextAutocorrectionTypeNo; }];
    __weak typeof(self) me = self; __weak UIAlertController *wa = a;
    [a addAction:[UIAlertAction actionWithTitle:T(@"Add") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { NSString *error = sources_add(wa.textFields.firstObject.text ?: @""); if (error) show_error(me, T(@"Not added"), error); }]];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return [self isUpdates:0] ? 2 : 1; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return ![self isUpdates:s] ? _sources.count : _updates.count > 1 ? _updates.count + 1 : _updates.count; }       // (the last row: update all)
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return ![self isUpdates:0] ? nil : s ? T(@"Sources") : T(@"Updates"); }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if ([self isUpdates:s]) { if (!_waiting.count) return nil; NSMutableArray *names = [NSMutableArray array]; for (NSString *i in _waiting) [names addObject:sources_installed_package(i)[@"name"] ?: i];
        return [NSString stringWithFormat:T(@"Updated, but the old version is still running: %@. Close Samae, open it again and tap Inject."), [names componentsJoinedByString:@", "]]; }
    return self.readOnly ? T(@"Pull down to check the sources again. Sources are managed in Samae Settings > Sources.")
                         : T(@"Pull down to check the sources again. Swipe a source to remove it; its installed tweaks stay. Touch and hold one to copy its address.");
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    if ([self isUpdates:ip.section]) {
        if (ip.row < (NSInteger)_updates.count) { SourceCell *cell = [tv dequeueReusableCellWithIdentifier:@"u" forIndexPath:ip]; show_package(cell, _updates[ip.row], self); if (_updating) cell.button.enabled = NO; return cell; }
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil]; cell.textLabel.text = _updating ? T(@"Updating…") : T(@"Update All");
        cell.textLabel.textAlignment = NSTextAlignmentCenter; cell.textLabel.textColor = _updating ? UIColor.secondaryLabelColor : self.view.tintColor; cell.accessibilityTraits |= UIAccessibilityTraitButton; return cell; }
    NSDictionary *s = _sources[ip.row]; SourceCell *cell = [tv dequeueReusableCellWithIdentifier:@"s" forIndexPath:ip]; BOOL own = [s[@"url"] isEqualToString:kDefaultSourceURL];
    cell.title.text = s[@"name"]; cell.line1.text = own ? T(@"Built in") : s[@"url"]; NSUInteger n = [s[@"packages"] count];
    cell.line2.text = s[@"error"] && !n ? [NSString stringWithFormat:T(@"Not usable: %@"), s[@"error"]] : [NSString stringWithFormat:n == 1 ? T(@"%lu tweak") : T(@"%lu tweaks"), (unsigned long)n];
    if (s[@"error"] && n) cell.line2.text = [NSString stringWithFormat:@"%@ · %@", cell.line2.text, [NSString stringWithFormat:T(@"not refreshed: %@"), s[@"error"]]];
    cell.button.hidden = YES; cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator; [cell show:s symbol:@"shippingbox"]; return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    if ([self isUpdates:ip.section]) { if (ip.row < (NSInteger)_updates.count) [self.navigationController pushViewController:[[PackageViewController alloc] initWithPackage:_updates[ip.row]] animated:YES]; else [self updateAll]; return; }
    [self.navigationController pushViewController:[[PackagesViewController alloc] initWithURL:_sources[ip.row][@"url"]] animated:YES];
}
- (UIContextMenuConfiguration *)tableView:(UITableView *)tv contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)ip point:(CGPoint)point {
    return [self isUpdates:ip.section] ? nil : source_menu(_sources[ip.row][@"url"], self, [tv cellForRowAtIndexPath:ip]);
}
- (BOOL)tableView:(UITableView *)tv canEditRowAtIndexPath:(NSIndexPath *)ip { return !self.readOnly && ![self isUpdates:ip.section] && ![_sources[ip.row][@"url"] isEqualToString:kDefaultSourceURL]; }
- (UISwipeActionsConfiguration *)tableView:(UITableView *)tv trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)ip {
    if (self.readOnly || [self isUpdates:ip.section]) return nil;
    NSString *url = _sources[ip.row][@"url"]; if ([url isEqualToString:kDefaultSourceURL]) return nil;
    return [UISwipeActionsConfiguration configurationWithActions:@[[UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:T(@"Remove") handler:^(UIContextualAction *a, UIView *v, void (^done)(BOOL)) { sources_remove(url); done(YES); }]]];
}
@end
