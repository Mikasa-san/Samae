//
//  circleicons.m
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
//  when they return, which would be square again. SpringBoard's own assertion
//  for showing all of a page's icons keeps them. It hangs off the home screen's scroll view layer, so it is found
//  again after Samae restarts and goes away with SpringBoard.
//
//  Icon views that are used again keep their image view, and so its shape. Only
//  Clock, whose hands move, has a kind of image view of its own: SpringBoard
//  makes a new one, with the usual shape, each time. UIKit's appearance rules
//  give every new one the shape without anything having to watch for it.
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

// Adds the image views of a page's (or the Dock's) app and folder icons.
// Widgets keep their shape. Returns the width of an icon, 0 if it isn't known.
static double circle_collect(uint64_t list, double zoom, double *usual, uint64_t images)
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

#define CIRCLE_CLOCK "SBHClockApplicationIconImageView"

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

// The corners of the Clock image views to come that are inside `inner`, itself
// inside `outer` if there is one: `fraction` of `width`, or with 0 the usual ones.
static bool circle_clock_rule(const char *inner, const char *outer, double fraction, double width)
{
    uint64_t innerClass = r_class(inner), outerClass = outer ? r_class(outer) : 0;
    if (!r_is_objc_ptr(innerClass) || (outer && !r_is_objc_ptr(outerClass))) {
        printf("[CIRCLES] Clock: no %s\n", r_is_objc_ptr(innerClass) ? outer : inner);
        return false;
    }
    uint64_t containers = cyl_send(r_class("NSMutableArray"), "new", 0, 0);
    if (!r_is_objc_ptr(containers)) return false;
    cyl_send(containers, "addObject:", innerClass, 0);
    if (outer) cyl_send(containers, "addObject:", outerClass, 0);
    uint64_t rule = cyl_main(r_class(CIRCLE_CLOCK), "appearanceWhenContainedInInstancesOfClasses:", containers, 0);
    r_release(containers);
    if (!r_is_objc_ptr(rule)) {
        printf("[CIRCLES] Clock: no rule for %s\n", inner);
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
    if (ok) { cyl_main(rule, "setClipsToBounds:", fraction > 0, 0); ok = r_last_main_ok(); }
    printf("[CIRCLES] Clock: %s width=%.1f corners=%d configured=%d shaped=%d clips=%d\n",
           inner, width, r_is_objc_ptr(corners), configured, shaped, ok);
    return ok;
}

typedef struct { double page, dock, floating; } CircleWidths;

// Clock image views SpringBoard makes from now on: `fraction` of their width
// round, or with 0 their usual shape.
static bool circle_new_clocks(double fraction, CircleWidths width)
{
    if (!r_responds(r_class(CIRCLE_CLOCK), "appearanceWhenContainedInInstancesOfClasses:")) {
        printf("[CIRCLES] Clock: no appearance rules\n");
        return false;
    }
    // Icons inside an open folder keep their shape, so Clock does there too.
    // The rule for the longer way in wins.
    circle_clock_rule("SBFloatyFolderView", "SBRootFolderView", 0, 0);
    circle_clock_rule("SBDockView", "SBRootFolderView", fraction, width.dock);
    circle_clock_rule("SBFloatingDockView", NULL, fraction, width.floating);
    return circle_clock_rule("SBRootFolderView", NULL, fraction, width.page);
}

// The same for the Clock image views there are. Once one had UIKit's corners,
// those count and its layer's cornerRadius doesn't, not even after a reset.
static void circle_clocks(uint64_t images, double fraction)
{
    uint64_t clocks = cyl_filtered(images, "description BEGINSWITH '<" CIRCLE_CLOCK "'");
    const uint64_t count = cyl_send(clocks, "count", 0, 0);
    if (count == 0) return;
    uint64_t path = r_nsstr_retained("@unionOfObjects.bounds.size.width");
    uint64_t widths = r_is_objc_ptr(path) ? cyl_main(cyl_get(clocks, "layer"), "valueForKeyPath:", path, 0) : 0;
    for (uint64_t i = 0; i < count && i < 16; i++) {
        const double width = circle_double(cyl_send(widths, "objectAtIndex:", i, 0));
        uint64_t corners = circle_corners(fraction, width);
        if (r_is_objc_ptr(corners)) cyl_set(cyl_send(clocks, "objectAtIndex:", i, 0), "cornerConfiguration", corners);
    }
    if (r_is_objc_ptr(path)) r_release(path);
}

static uint64_t circle_new_array(void)
{
    return cyl_send(r_class("NSMutableArray"), "new", 0, 0);
}

// Every icon of this home screen: `fraction` of its width round, or with 0 back
// to its usual shape.
static bool circle_all(const CylHome *home, double fraction, uint64_t *icons, CircleWidths *width)
{
    const bool round = fraction > 0;
    uint64_t images = circle_new_array();
    double usual = circle_double(cyl_get(home->layer, CIRCLE_CORNER));
    if (!(usual > 0.05 && usual < CIRCLE_USUAL_MOST)) usual = round ? 0 : CIRCLE_USUAL_CORNER;
    const double zoom = round ? fraction : usual;
    uint64_t lists = cyl_main(home->folderView, "iconListViews", 0, 0);
    uint64_t count = cyl_send(lists, "count", 0, 0);
    for (uint64_t i = 0; i < count && i < 64; i++) {
        const double w = circle_collect(cyl_send(lists, "objectAtIndex:", i, 0), zoom, &usual, images);
        if (w > 0) width->page = w;
    }
    uint64_t ownDock = r_responds(home->folderView, "dockListView") ? cyl_main(home->folderView, "dockListView", 0, 0) : 0;
    if (r_is_objc_ptr(ownDock))
        width->dock = circle_collect(ownDock, zoom, &usual, images);

    // The Dock of iPads, and of iPad Dock, is in a window of its own and doesn't
    // say it is one. Its suggested apps are a subclass: they come and go, so
    // they keep their shape.
    uint64_t floating = r_class("SBFloatingDockIconListView");
    uint64_t docks[32];
    int dockCount = SamaeTerminusCollectViewsInWindowsMain(r_class("SBIconListView"), docks, 32);
    for (int i = 0; i < dockCount; i++)
        if (docks[i] != ownDock && r_is_objc_ptr(floating) && (cyl_send(docks[i], "isMemberOfClass:", floating, 0) & 0xff))
            width->floating = circle_collect(docks[i], zoom, &usual, images);
    cyl_set(home->layer, CIRCLE_CORNER, round && usual > 0 ? cyl_number(usual) : 0);

    *icons = cyl_send(images, "count", 0, 0);
    if (*icons > 0) circle_clocks(images, fraction);
    // Clipped, or not clipped at all.
    bool ok = *icons > 0 && circle_shape(cyl_get(images, "layer"), fraction);
    if (r_is_objc_ptr(images)) r_release(images);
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

bool SamaeTerminusCircleIconsApplyInSession(long roundness)
{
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
        uint64_t shown = circle_show_all_icons(home);
        if (!shown) continue;
        uint64_t lists = cyl_main(home->folderView, "iconListViews", 0, 0);
        cyl_main(lists, "makeObjectsPerformSelector:", r_sel("layoutIconsIfNeeded"), 0);

        uint64_t icons = 0;
        bool ok = circle_all(home, fraction, &icons, &width);
        if (ok) {
            if (before) cyl_main(before, "makeObjectsPerformSelector:", r_sel("invalidate"), 0);
            ok = cyl_set(home->layer, CIRCLE_STATE, shown);
        }
        if (ok) {
            applied++;
            total += icons;
        } else {
            circle_all(home, 0, &icons, &width);
            cyl_set(home->layer, CIRCLE_STATE, 0);
            circle_show_usual_icons(home, shown);
        }
        r_release(shown);
    }
    if (applied == 0) {
        log_user("[CIRCLES] The home screen's icons could not be changed on this iOS build.\n");
        return false;
    }
    if (roundness == SAMAETERMINUS_CIRCLE_ICONS_ROUNDNESS_MAX)
        log_user("[CIRCLES] %llu icons are round.\n", (unsigned long long)total);
    else
        log_user("[CIRCLES] %llu icons are %ld%% round.\n", (unsigned long long)total, roundness);
    if (!circle_new_clocks(fraction, width))
        log_user("[CIRCLES] Clock may get its usual shape back after a while.\n");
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
        // First, so no Clock made in between is round again.
        if (!wasRound) circle_new_clocks(0, width);
        wasRound = true;
        if (!circle_all(&homes[i], 0, &icons, &width)) { ok = false; continue; }
        circle_show_usual_icons(&homes[i], shown);
        ok = cyl_set(homes[i].layer, CIRCLE_STATE, 0) && ok;
        log_user("[CIRCLES] Icons have their usual shape again.\n");
    }
    if (count > 0 && !ok) log_user("[CIRCLES] Some icons may still be round; a respring clears it.\n");
    return ok;
}
