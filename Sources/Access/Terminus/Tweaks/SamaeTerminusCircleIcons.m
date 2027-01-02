//
//  SamaeTerminusCircleIcons.m
//  Samae
//
//  See circleicons.h.
//
//  SpringBoard draws an icon with its corners already cut, glass edge included,
//  so a rounder shape only needs the image view's layer to clip:
//  cornerRadius = width / 2 for a circle, less for something in between. The icon
//  view also has the radius an app shrinks to when it closes; without it the
//  icon would land with its usual shape and turn round a moment later.
//
//  SpringBoard drops the icons of pages that are off screen and builds new ones
//  when they return. Its own assertion for showing all of a page's icons keeps
//  them. It hangs off the home screen's scroll view layer, so it is found
//  again after Samae restarts and goes away with SpringBoard.
//
//  Icons made later (an opened folder, the App Library, a new app, Clock's image
//  view) get their shape from UIKit's appearance rules, one for each place, with
//  nothing that has to watch for them. UIKit asks the rules only once for a view,
//  and SpringBoard uses icon views again in other places. So the spare ones go,
//  and while the places differ SpringBoard keeps no new ones.
//
//  Everything used here is in SpringBoardHome of iOS 27.0.1 (24A446). Tried in
//  the Home Screen of the iOS 26.3 simulator, which draws icons the same way.
//

#import "SamaeTerminusCircleIcons.h"
#import "SamaeTerminusCylinderHome.h"
#import "SamaeTerminusRemoteObjC.h"
#import "SamaeTerminusSpringBoardWalk.h"
#import "../SamaeTerminusLog.h"
#import "../TaskRop/RemoteCall.h"

#import <Foundation/Foundation.h>
#import <math.h>
#import <stdio.h>

#define CIRCLE_STATE "samaeCircles"
// SpringBoard's own corner radius, as a part of the icon's width.
#define CIRCLE_CORNER "samaeCirclesCorner"
#define CIRCLE_USUAL_CORNER 0.26
// Rounder than this is Circle Icons' doing: its least is 0.3.
#define CIRCLE_USUAL_MOST 0.28

static double circle_double(uint64_t number)
{
    // Not as text: the string can be gone, or shorter than what is read, by the
    // time it is. SpringBoard reported that as a bad memory access.
    double value = 0;
    return r_msg2_main_struct_ret(number, "doubleValue", &value, sizeof(value),
                                  NULL, 0, NULL, 0, NULL, 0, NULL, 0) ? value : 0;
}

typedef struct { double width, height, scale, cornerRadius; } CircleIconInfo;   // SBIconImageInfo

// The shape an app opens from and closes to. Only how that
// looks depends on it, so a failure is no error.
// `usual` gets the corner it had, unless that was round already.
// Returns the icon's width, 0 if it isn't known.
static double circle_zoom_shape(uint64_t owner, double fraction, double *usual)
{
    CircleIconInfo info = {0};
    if (!r_msg2_main_struct_ret(owner, "iconImageInfo", &info, sizeof(info),
                                NULL, 0, NULL, 0, NULL, 0, NULL, 0)) return 0;
    if (!(info.width >= 20 && info.width <= 200 && info.scale >= 1 && info.scale <= 4)) return 0;
    const double had = info.cornerRadius / info.width;
    if (usual && *usual == 0 && had > 0.05 && had < CIRCLE_USUAL_MOST) *usual = had;
    if (fabs(info.cornerRadius - info.width * fraction) < 0.01) return info.width;
    info.cornerRadius = info.width * fraction;
    r_msg2_main_raw(owner, "setIconImageInfo:", &info, sizeof(info), NULL, 0, NULL, 0, NULL, 0);
    return info.width;
}

static double circle_icon_width(uint64_t list)
{
    uint64_t layout = r_responds(list, "layout") ? cyl_main(list, "layout", 0, 0) : 0;
    uint64_t settings = r_responds(layout, "layoutConfiguration") ? cyl_main(layout, "layoutConfiguration", 0, 0) : 0;
    CircleIconInfo info = {0};
    if (!r_responds(settings, "iconImageInfo") ||
        !r_msg2_main_struct_ret(settings, "iconImageInfo", &info, sizeof(info),
                                NULL, 0, NULL, 0, NULL, 0, NULL, 0)) return 0;
    return info.width >= 20 && info.width <= 200 ? info.width : 0;
}

// Adds the image views of a page's (or the Dock's) app and folder icons.
// Widgets keep their shape. `folders`, if any, gets those of folders as well.
// Returns the width of an icon, 0 if it isn't known.
static double circle_collect(uint64_t list, double zoom, double *usual, uint64_t images, uint64_t folders)
{
    double width = 0;
    // Icon views take it from here again after a folder was open or icons were edited.
    uint64_t layout = r_responds(list, "layout") ? cyl_main(list, "layout", 0, 0) : 0;
    uint64_t settings = r_responds(layout, "layoutConfiguration") ? cyl_main(layout, "layoutConfiguration", 0, 0) : 0;
    if (r_responds(settings, "iconImageInfo") && r_responds(settings, "setIconImageInfo:"))
        width = circle_zoom_shape(settings, zoom, usual);

    int canZoom = -1;
    uint64_t iconViewClass = r_class("SBIconView");
    uint64_t views = cyl_main(list, "subviews", 0, 0);
    uint64_t count = cyl_send(views, "count", 0, 0);
    for (uint64_t i = 0; i < count && i < 200; i++) {
        uint64_t view = cyl_send(views, "objectAtIndex:", i, 0);
        if (!(cyl_send(view, "isKindOfClass:", iconViewClass, 0) & 0xff)) continue;
        uint64_t icon = cyl_main(view, "icon", 0, 0);
        if (!r_is_objc_ptr(icon) || (cyl_main(icon, "isWidgetIcon", 0, 0) & 0xff)) continue;
        uint64_t image = cyl_main(view, "_iconImageView", 0, 0);
        if (!r_is_objc_ptr(image)) continue;
        cyl_send(images, "addObject:", image, 0);
        if (folders && (cyl_main(icon, "isFolderIcon", 0, 0) & 0xff)) cyl_send(folders, "addObject:", image, 0);
        if (canZoom < 0) canZoom = r_responds(view, "iconImageInfo") && r_responds(view, "setIconImageInfo:");
        if (canZoom) {
            const double own = circle_zoom_shape(view, zoom, usual);
            if (own > 0) width = own;
        }
    }
    return width;
}

// Clips the layers to `fraction` of their width; 0 stops clipping.
static bool circle_shape(uint64_t layers, double fraction)
{
    if (cyl_send(layers, "count", 0, 0) == 0) return true;
    bool ok = true;
    if (fraction > 0) {
        // Usually one width for the pages and one for the Dock.
        uint64_t path = r_nsstr_retained("@distinctUnionOfObjects.bounds.size.width");
        uint64_t widths = r_is_objc_ptr(path) ? cyl_main(layers, "valueForKeyPath:", path, 0) : 0;
        if (r_is_objc_ptr(path)) r_release(path);
        uint64_t count = cyl_send(widths, "count", 0, 0);
        ok = count > 0;
        for (uint64_t i = 0; ok && i < count; i++) {
            const double width = circle_double(cyl_send(widths, "objectAtIndex:", i, 0));
            if (width < 20 || width > 200) continue;
            char condition[96];     // SIZE is a word of the predicate language
            snprintf(condition, sizeof(condition), "bounds.#size.width > %.3f AND bounds.#size.width < %.3f",
                     width - 0.01, width + 0.01);
            ok = cyl_set(cyl_filtered(layers, condition), "cornerRadius", cyl_number(width * fraction));
        }
    } else {
        ok = cyl_set(layers, "cornerRadius", cyl_number(0));
    }
    // kCACornerCurveCircular, kCACornerCurveContinuous: UIKit's own is the latter.
    uint64_t curve = r_nsstr_retained(fraction == 0.5 ? "circular" : "continuous");
    ok = cyl_set(layers, "cornerCurve", curve) && ok;
    if (r_is_objc_ptr(curve)) r_release(curve);
    return cyl_set(layers, "masksToBounds", cyl_number(fraction > 0)) && ok;
}

#define CIRCLE_IMAGE "SBIconImageView"
// Unlike an app's, it draws its usual corners with its own radius.
#define CIRCLE_FOLDER "SBFolderIconImageView"
#define CIRCLE_CLOCK "SBHClockApplicationIconImageView"
// The four small icons at the end of an App Library group, as one image view.
#define CIRCLE_SMALL_GROUP "SBHLibraryAdditionalItemsIndicatorIconImageView"

// The corners a view has when nobody set any. 0 if UIKit gives none.
static uint64_t circle_no_corners(void)
{
    uint64_t configurations = r_class("UICornerConfiguration");
    if (r_responds(configurations, "unspecifiedConfiguration"))
        return cyl_main(configurations, "unspecifiedConfiguration", 0, 0);
    uint64_t view = cyl_main(r_class("UIView"), "new", 0, 0);
    uint64_t none = r_responds(view, "cornerConfiguration") ? cyl_main(view, "cornerConfiguration", 0, 0) : 0;
    if (r_is_objc_ptr(view)) r_release(view);
    return none;
}

// UIKit's corners for icons this wide; with `fraction` 0 none. 0 if it gives none.
static uint64_t circle_corners(double fraction, double width)
{
    if (fraction <= 0) return circle_no_corners();
    uint64_t configurations = r_class("UICornerConfiguration");
    if (fraction == 0.5)
        return r_responds(configurations, "capsuleConfiguration") ? cyl_main(configurations, "capsuleConfiguration", 0, 0) : 0;
    if (!(width >= 20 && width <= 200) || !r_responds(configurations, "configurationWithUniformRadius:")) return 0;
    const double points = width * fraction;
    uint64_t radius = r_msg2_main_raw(r_class("UICornerRadius"), "fixedRadius:", &points, sizeof(points),
                                      NULL, 0, NULL, 0, NULL, 0);
    return r_is_objc_ptr(radius) ? cyl_main(configurations, "configurationWithUniformRadius:", radius, 0) : 0;
}

enum { CIRCLE_RULE_DEPTH = 3 };

// The corners of the `kind` image views to come that are inside in[0], itself
// inside in[1] and so on: `fraction` of `width`, or with 0 none.
static bool circle_rule(const char *kind, const char *const in[CIRCLE_RULE_DEPTH], double fraction, double width, bool clips)
{
    uint64_t containers = cyl_send(r_class("NSMutableArray"), "new", 0, 0);
    if (!r_is_objc_ptr(containers)) return false;
    for (int i = 0; i < CIRCLE_RULE_DEPTH && in[i]; i++) {
        uint64_t cls = r_class(in[i]);
        if (!r_is_objc_ptr(cls)) {
            printf("[CIRCLES] rule: no %s\n", in[i]);
            r_release(containers);
            return false;
        }
        cyl_send(containers, "addObject:", cls, 0);
    }
    uint64_t kindClass = r_class(kind);
    uint64_t rule = r_is_objc_ptr(kindClass)
        ? cyl_main(kindClass, "appearanceWhenContainedInInstancesOfClasses:", containers, 0) : 0;
    r_release(containers);
    if (!r_is_objc_ptr(rule)) {
        printf("[CIRCLES] rule: none for %s in %s\n", kind, in[0]);
        return false;
    }

    // Never with nil: SpringBoard crashes.
    uint64_t corners = circle_corners(fraction, width);
    bool ok = r_is_objc_ptr(corners);
    if (ok) { cyl_main(rule, "setCornerConfiguration:", corners, 0); ok = r_last_main_ok(); }
    const bool configured = ok;
    if (!ok && (fraction <= 0 || width > 0)) {
        const double points = width * fraction;
        r_msg2_main_raw(rule, "_setContinuousCornerRadius:", &points, sizeof(points), NULL, 0, NULL, 0, NULL, 0);
        ok = r_last_main_ok();
    }
    const bool shaped = ok;
    if (ok) { cyl_main(rule, "setClipsToBounds:", clips, 0); ok = r_last_main_ok(); }
    printf("[CIRCLES] rule: %s in %s%s width=%.1f round=%.2f configured=%d shaped=%d clips=%d\n",
           kind, in[0], in[1] ? " …" : "", width, fraction, configured, shaped, ok);
    return ok;
}

typedef struct { double page, dock, floating, folder, library, usualCorner; } CircleWidths;

// For places whose icons aren't touched. The rules for folders need it there too.
static void circle_measure(const CylHome *home, CircleWidths *width)
{
    uint64_t dock = r_responds(home->folderView, "dockListView") ? cyl_main(home->folderView, "dockListView", 0, 0) : 0;
    const double onPage = circle_icon_width(cyl_send(cyl_main(home->folderView, "iconListViews", 0, 0), "firstObject", 0, 0));
    const double inDock = circle_icon_width(dock);
    if (onPage > 0) width->page = onPage;
    if (inDock > 0) width->dock = inDock;
}

// Image views SpringBoard makes from now on: in `places` `fraction` of their
// width round, elsewhere their usual shape.
static bool circle_new_icons(double fraction, unsigned places, CircleWidths width)
{
    if (!r_responds(r_class(CIRCLE_IMAGE), "appearanceWhenContainedInInstancesOfClasses:")) {
        printf("[CIRCLES] no appearance rules\n");
        return false;
    }
    // Where no icon was there to measure: as wide as on a page.
    const double page = width.page > 0 ? width.page : width.dock;
    const struct { unsigned place; double width; const char *in[CIRCLE_RULE_DEPTH]; } rules[] = {
        // A longer way in beats a shorter one. Folders and the App Library are
        // inside the root folder's view, or in a window of their own.
        { SAMAETERMINUS_CIRCLE_ICONS_HOME,    page,                                          { "SBRootFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_DOCK,    width.dock > 0 ? width.dock : page,            { "SBDockView", "SBRootFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_DOCK,    width.floating > 0 ? width.floating : page,    { "SBFloatingDockView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_FOLDERS, width.folder > 0 ? width.folder : page,        { "SBFloatyFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_FOLDERS, width.folder > 0 ? width.folder : page,        { "SBFloatyFolderView", "SBRootFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_LIBRARY, width.library > 0 ? width.library : page,      { "SBHLibraryPodFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_LIBRARY, width.library > 0 ? width.library : page,      { "SBHLibraryPodFolderView", "SBRootFolderView" } },
    };
    bool ok = true;
    for (size_t i = 0; i < sizeof(rules) / sizeof(rules[0]); i++) {
        const double own = (rules[i].place & places) ? fraction : 0;
        bool set = circle_rule(CIRCLE_IMAGE, rules[i].in, own, rules[i].width, own > 0);
        // Clock had rules of its own in earlier versions.
        circle_rule(CIRCLE_CLOCK, rules[i].in, own, rules[i].width, own > 0);
        if (own > 0) ok = set && ok;
    }
    // Its corners would be cut off four icons. Same for the small icons on the
    // iPad Dock's App Library button, which are narrower than the rule expects.
    const char *const group[2][CIRCLE_RULE_DEPTH] = {
        { "SBHLibraryCategoryPodIconListView", "SBHLibraryPodFolderView" },
        { "SBHLibraryCategoryPodIconListView", "SBHLibraryPodFolderView", "SBRootFolderView" },
    };
    for (int i = 0; i < 2; i++) ok = circle_rule(CIRCLE_SMALL_GROUP, group[i], 0, 0, false) && ok;
    const char *const button[CIRCLE_RULE_DEPTH] = { "SBHLibraryCategoryStackView", "SBFloatingDockView" };
    circle_rule(CIRCLE_IMAGE, button, 0, 0, false);

    const double usual = width.usualCorner > 0 ? width.usualCorner : CIRCLE_USUAL_CORNER;
    const struct { unsigned place; double width; const char *in[CIRCLE_RULE_DEPTH]; } folders[] = {
        { SAMAETERMINUS_CIRCLE_ICONS_HOME, page,                                        { "SBIconListView", "SBRootFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_DOCK, width.dock > 0 ? width.dock : page,          { "SBIconListView", "SBDockView", "SBRootFolderView" } },
        { SAMAETERMINUS_CIRCLE_ICONS_DOCK, width.floating > 0 ? width.floating : page,  { "SBIconListView", "SBFloatingDockView" } },
    };
    for (size_t i = 0; i < sizeof(folders) / sizeof(folders[0]); i++) {
        const bool round = (folders[i].place & places) && fraction > 0;
        ok = circle_rule(CIRCLE_FOLDER, folders[i].in, round ? fraction : usual, folders[i].width, round) && ok;
    }
    return ok;
}

// The same for image views there are. Once one had UIKit's corners, those count
// and its layer's cornerRadius doesn't, not even after a reset.
static void circle_corner_images(uint64_t images, double fraction)
{
    if (fraction <= 0 || fraction == 0.5) {
        uint64_t corners = circle_corners(fraction, 0);
        if (r_is_objc_ptr(corners)) cyl_set(images, "cornerConfiguration", corners);
        return;
    }
    uint64_t path = r_nsstr_retained("@distinctUnionOfObjects.bounds.size.width");
    uint64_t widths = r_is_objc_ptr(path) ? cyl_main(cyl_get(images, "layer"), "valueForKeyPath:", path, 0) : 0;
    const uint64_t count = cyl_send(widths, "count", 0, 0);
    for (uint64_t i = 0; i < count && i < 16; i++) {
        const double width = circle_double(cyl_send(widths, "objectAtIndex:", i, 0));
        uint64_t corners = circle_corners(fraction, width);
        if (!r_is_objc_ptr(corners)) continue;
        char condition[112];     // SIZE is a word of the predicate language
        snprintf(condition, sizeof(condition), "layer.bounds.#size.width > %.3f AND layer.bounds.#size.width < %.3f",
                 width - 0.01, width + 0.01);
        cyl_set(cyl_filtered(images, condition), "cornerConfiguration", corners);
    }
    if (r_is_objc_ptr(path)) r_release(path);
}

static uint64_t circle_new_array(void)
{
    return cyl_send(r_class("NSMutableArray"), "new", 0, 0);
}

static bool circle_located(uint64_t list, const char *prefix)
{
    uint64_t location = r_responds(list, "iconLocation") ? cyl_main(list, "iconLocation", 0, 0) : 0;
    uint64_t text = r_is_objc_ptr(location) ? r_nsstr_retained(prefix) : 0;
    const bool is = r_is_objc_ptr(text) && (cyl_main(location, "hasPrefix:", text, 0) & 0xff);
    if (r_is_objc_ptr(text)) r_release(text);
    return is;
}

// The App Library's big icons that are there now. Its groups are icons that
// have a list of icons inside.
static void circle_collect_library(uint64_t list, uint64_t images)
{
    uint64_t image = r_class(CIRCLE_IMAGE), smallGroup = r_class(CIRCLE_SMALL_GROUP);
    uint64_t views = r_msg2_main_retained(list, "subviews");
    const uint64_t count = cyl_send(views, "count", 0, 0);
    for (uint64_t i = 0; i < count && i < 64; i++) {
        uint64_t found[64];
        int n = SamaeTerminusCollectViewsMain(cyl_send(views, "objectAtIndex:", i, 0), image, found, 64);
        for (int j = 0; j < n; j++)
            if (!r_is_objc_ptr(smallGroup) || !(cyl_send(found[j], "isKindOfClass:", smallGroup, 0) & 0xff))
                cyl_send(images, "addObject:", found[j], 0);
    }
    if (r_is_objc_ptr(views)) r_release(views);
}

// What apps open from and close to in a place whose icons come and go. Returns
// the width of an icon there, 0 if it isn't known.
static double circle_zoom_place(uint64_t list, const char *location, double zoom)
{
    uint64_t provider = r_responds(list, "layoutProvider") ? cyl_main(list, "layoutProvider", 0, 0) : 0;
    uint64_t name = r_responds(provider, "layoutForIconLocation:") ? r_nsstr_retained(location) : 0;
    uint64_t layout = r_is_objc_ptr(name) ? cyl_main(provider, "layoutForIconLocation:", name, 0) : 0;
    if (r_is_objc_ptr(name)) r_release(name);
    uint64_t settings = r_responds(layout, "layoutConfiguration") ? cyl_main(layout, "layoutConfiguration", 0, 0) : 0;
    if (!r_responds(settings, "iconImageInfo") || !r_responds(settings, "setIconImageInfo:")) return 0;
    return circle_zoom_shape(settings, zoom, NULL);
}

// Every icon of this home screen: in `places` `fraction` of its width round,
// elsewhere back to its usual shape if `reset`.
static bool circle_all(const CylHome *home, double fraction, unsigned places, bool reset, uint64_t *icons, CircleWidths *width)
{
    uint64_t round = circle_new_array(), plain = circle_new_array(), plainFolders = circle_new_array();
    double usual = circle_double(cyl_get(home->layer, CIRCLE_CORNER));
    const bool known = usual > 0.05 && usual < CIRCLE_USUAL_MOST;
    if (!known) usual = 0;
    uint64_t lists = cyl_main(home->folderView, "iconListViews", 0, 0);
    uint64_t count = cyl_send(lists, "count", 0, 0);
    uint64_t ownDock = r_responds(home->folderView, "dockListView") ? cyl_main(home->folderView, "dockListView", 0, 0) : 0;
    uint64_t docks[96];
    int dockCount = SamaeTerminusCollectViewsInWindowsMain(r_class("SBIconListView"), docks, 96);

    // The round ones first: they tell the usual corner.
    for (int pass = 0; pass < 2; pass++) {
        const bool rounding = pass == 0;
        if (!rounding && !reset) break;
        const unsigned now = rounding ? places : ~places;
        uint64_t images = rounding ? round : plain;
        double *learn = rounding ? &usual : NULL;
        uint64_t folders = rounding ? 0 : plainFolders;
        const double zoom = rounding ? fraction : usual > 0 ? usual : CIRCLE_USUAL_CORNER;
        for (uint64_t i = 0; (now & SAMAETERMINUS_CIRCLE_ICONS_HOME) && i < count && i < 64; i++) {
            const double w = circle_collect(cyl_send(lists, "objectAtIndex:", i, 0), zoom, learn, images, folders);
            if (w > 0) width->page = w;
        }
        if ((now & SAMAETERMINUS_CIRCLE_ICONS_DOCK) && r_is_objc_ptr(ownDock)) {
            const double w = circle_collect(ownDock, zoom, learn, images, folders);
            if (w > 0) width->dock = w;
        }
        // The Dock of iPads, and of iPad Dock, is in a window of its own and doesn't
        // say it is one.
        for (int i = 0; i < dockCount; i++) {
            // The last one holds the App Library button.
            if (docks[i] == ownDock || circle_located(docks[i], "SBIconLocationFloatingDockUtilities")) continue;
            if ((now & SAMAETERMINUS_CIRCLE_ICONS_DOCK) && circle_located(docks[i], "SBIconLocationFloatingDock")) {
                const double w = circle_collect(docks[i], zoom, learn, images, folders);
                if (w > 0) width->floating = w;
            } else if ((now & SAMAETERMINUS_CIRCLE_ICONS_FOLDERS) && circle_located(docks[i], "SBIconLocationFolder")) {
                circle_collect(docks[i], zoom, learn, images, folders);
            } else if ((now & SAMAETERMINUS_CIRCLE_ICONS_LIBRARY) && circle_located(docks[i], "SBIconLocationAppLibrary")) {
                circle_collect_library(docks[i], images);
            }
        }
        uint64_t any = cyl_send(lists, "firstObject", 0, 0);
        if (now & SAMAETERMINUS_CIRCLE_ICONS_FOLDERS) width->folder = circle_zoom_place(any, "SBIconLocationFolder", zoom);
        if (now & SAMAETERMINUS_CIRCLE_ICONS_LIBRARY) {
            width->library = circle_zoom_place(any, "SBIconLocationAppLibraryCategoryPod", zoom);
            circle_zoom_place(any, "SBIconLocationAppLibraryCategoryPodExpanded", zoom);
        }
    }
    if (usual > 0) width->usualCorner = usual;
    cyl_set(home->layer, CIRCLE_CORNER, places && usual > 0 ? cyl_number(usual) : 0);

    *icons = cyl_send(round, "count", 0, 0);
    // Folders and the App Library may have none yet.
    bool ok = *icons > 0 || !(places & (SAMAETERMINUS_CIRCLE_ICONS_HOME | SAMAETERMINUS_CIRCLE_ICONS_DOCK));
    if (*icons > 0) {
        circle_corner_images(round, fraction);
        ok = circle_shape(cyl_get(round, "layer"), fraction);
    }
    // Not clipped at all.
    if (reset && cyl_send(plain, "count", 0, 0) > 0) {
        circle_corner_images(plain, 0);
        ok = circle_shape(cyl_get(plain, "layer"), 0) && ok;
    }
    if (reset && cyl_send(plainFolders, "count", 0, 0) > 0) {
        const double corner = usual > 0 ? usual : CIRCLE_USUAL_CORNER;
        uint64_t layers = cyl_get(plainFolders, "layer");
        circle_corner_images(plainFolders, corner);
        ok = circle_shape(layers, corner) && cyl_set(layers, "masksToBounds", cyl_number(0)) && ok;
    }
    if (r_is_objc_ptr(plainFolders)) r_release(plainFolders);
    if (r_is_objc_ptr(round)) r_release(round);
    if (r_is_objc_ptr(plain)) r_release(plain);
    return ok;
}

// Lets go of the spare views SpringBoard has in `map`. Not with purgeAllViews:
// it throws when there are some.
static void circle_drop_spares(uint64_t map)
{
    uint64_t table = cyl_get(map, "recycledViewsByClass");
    uint64_t each = r_is_objc_ptr(table) ? r_msg2_main_retained(table, "keyEnumerator") : 0;
    uint64_t kinds = r_is_objc_ptr(each) ? r_msg2_main_retained(each, "allObjects") : 0;
    const uint64_t count = cyl_send(kinds, "count", 0, 0);
    for (uint64_t i = 0; i < count && i < 32; i++)
        cyl_main(map, "purgeViewsForClass:", cyl_send(kinds, "objectAtIndex:", i, 0), 0);
    if (r_is_objc_ptr(kinds)) r_release(kinds);
    if (r_is_objc_ptr(each)) r_release(each);
}

// Whether SpringBoard uses icon views again, as it usually does. Either way those
// it has now, which have the shape of before, go.
static bool circle_use_again(bool again)
{
    uint64_t controller = cyl_main(r_class("SBIconController"), "sharedInstance", 0, 0);
    uint64_t manager = r_responds(controller, "iconManager") ? cyl_main(controller, "iconManager", 0, 0) : 0;
    if (!r_responds(manager, "setRecyclesIconViews:") || !r_responds(manager, "iconViewMap") ||
        !r_responds(manager, "homescreenIconImageViewMap")) return false;
    uint64_t views = cyl_main(manager, "iconViewMap", 0, 0), images = cyl_main(manager, "homescreenIconImageViewMap", 0, 0);
    if (!r_responds(views, "purgeViewsForClass:") || !r_responds(images, "purgeViewsForClass:")) return false;
    cyl_main(manager, "setRecyclesIconViews:", again, 0);
    bool ok = r_last_main_ok();
    // Image views have a store of their own, without a switch. An invalidated one
    // keeps nothing and still makes new ones.
    ok = cyl_set(images, "invalidated", cyl_number(!again)) && ok;
    circle_drop_spares(views);
    circle_drop_spares(images);
    printf("[CIRCLES] icon views are used again: %d result=%d\n", again, ok);
    return ok;
}

// Keeps the icons of every page built, also those off screen. The array this
// returns has one assertion per page and is owned by the caller; the pages only
// know them weakly. 0 if a page doesn't take one.
static uint64_t circle_show_all_icons(const CylHome *home)
{
    uint64_t shown = circle_new_array();
    uint64_t reason = r_nsstr_retained("Samae Circle Icons");
    uint64_t lists = cyl_main(home->folderView, "iconListViews", 0, 0);
    const uint64_t count = cyl_send(lists, "count", 0, 0);
    bool ok = r_is_objc_ptr(shown) && r_is_objc_ptr(reason) && count > 0 && count <= 64;
    for (uint64_t i = 0; ok && i < count; i++) {
        uint64_t list = cyl_send(lists, "objectAtIndex:", i, 0);
        ok = r_responds(list, "requireAllIconsShownForReason:");
        uint64_t assertion = ok ? cyl_main(list, "requireAllIconsShownForReason:", reason, 0) : 0;
        ok = ok && r_is_objc_ptr(assertion) && r_responds(assertion, "invalidate");
        if (ok) { cyl_send(shown, "addObject:", assertion, 0); ok = r_last_call_ok(); }
    }
    if (r_is_objc_ptr(reason)) r_release(reason);
    if (ok) return shown;
    if (r_is_objc_ptr(shown)) {
        cyl_main(shown, "makeObjectsPerformSelector:", r_sel("invalidate"), 0);
        r_release(shown);
    }
    return 0;
}

// Back to only the columns on screen, unless Cylinder keeps them too.
static void circle_show_usual_icons(const CylHome *home, uint64_t shown)
{
    cyl_main(shown, "makeObjectsPerformSelector:", r_sel("invalidate"), 0);
    cyl_main(home->folderView, "updateVisibleColumnRange", 0, 0);
}

bool SamaeTerminusCircleIconsApplyInSession(long roundness, unsigned places)
{
    places &= SAMAETERMINUS_CIRCLE_ICONS_EVERYWHERE;
    if (places == 0) {
        log_user("[CIRCLES] No place is turned on in Circle Icons' options, so all icons keep their usual shape.\n");
        return SamaeTerminusCircleIconsStopInSession();
    }
    if (roundness < SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MIN || roundness > SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX)
        roundness = SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX;
    const double fraction = roundness / 200.0;
    CircleWidths width = {0};
    CylHome homes[8];
    int count = cyl_find_homes(homes, 8), applied = 0;
    uint64_t total = 0;
    for (int i = 0; i < count; i++) {
        const CylHome *home = &homes[i];
        // The new assertions first, so no page loses its icons in between.
        uint64_t before = cyl_get(home->layer, CIRCLE_STATE);
        uint64_t shown = (places & SAMAETERMINUS_CIRCLE_ICONS_HOME) ? circle_show_all_icons(home) : circle_new_array();
        if (!shown) continue;
        uint64_t lists = cyl_main(home->folderView, "iconListViews", 0, 0);
        cyl_main(lists, "makeObjectsPerformSelector:", r_sel("layoutIconsIfNeeded"), 0);

        uint64_t icons = 0;
        circle_measure(home, &width);
        bool ok = circle_all(home, fraction, places, before != 0, &icons, &width);
        if (ok) {
            if (before) cyl_main(before, "makeObjectsPerformSelector:", r_sel("invalidate"), 0);
            ok = cyl_set(home->layer, CIRCLE_STATE, shown);
        }
        if (ok) {
            applied++;
            total += icons;
        } else {
            circle_all(home, 0, 0, true, &icons, &width);
            cyl_set(home->layer, CIRCLE_STATE, 0);
            circle_show_usual_icons(home, shown);
        }
        r_release(shown);
    }
    if (applied == 0) {
        log_user("[CIRCLES] The home screen's icons could not be changed on this iOS build.\n");
        return false;
    }
    printf("[CIRCLES] places=0x%x widths page=%.1f dock=%.1f iPad Dock=%.1f folder=%.1f library=%.1f\n", places,
           width.page, width.dock, width.floating, width.folder, width.library);
    if (roundness == SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX)
        log_user("[CIRCLES] %llu icons are round.\n", (unsigned long long)total);
    else
        log_user("[CIRCLES] %llu icons are %ld%% round.\n", (unsigned long long)total, roundness);
    bool ruled = circle_new_icons(fraction, places, width);
    // After the rules: from here on every icon that is missing is made by them.
    bool fresh = circle_use_again(places == SAMAETERMINUS_CIRCLE_ICONS_EVERYWHERE);
    if (!ruled || !fresh)
        log_user("[CIRCLES] Icons that SpringBoard makes later, as in folders, may have another shape.\n");
    return applied == count;
}

bool SamaeTerminusCircleIconsStopInSession(void)
{
    CylHome homes[8];
    int count = cyl_find_homes(homes, 8);
    bool ok = count > 0, wasRound = false;
    CircleWidths width = {0};
    for (int i = 0; i < count; i++) {
        uint64_t shown = cyl_get(homes[i].layer, CIRCLE_STATE), icons = 0;
        if (!shown) continue;
        // First, so no icon made in between is round again.
        if (!wasRound) {
            const double usual = circle_double(cyl_get(homes[i].layer, CIRCLE_CORNER));
            if (usual > 0.05 && usual < CIRCLE_USUAL_MOST) width.usualCorner = usual;
            circle_measure(&homes[i], &width);
            circle_new_icons(0, 0, width);
        }
        wasRound = true;
        if (!circle_all(&homes[i], 0, 0, true, &icons, &width)) { ok = false; continue; }
        circle_show_usual_icons(&homes[i], shown);
        ok = cyl_set(homes[i].layer, CIRCLE_STATE, 0) && ok;
        log_user("[CIRCLES] Icons have their usual shape again.\n");
    }
    if (wasRound) ok = circle_use_again(true) && ok;
    if (count > 0 && !ok) log_user("[CIRCLES] Some icons may still be round; a respring clears it.\n");
    return ok;
}
