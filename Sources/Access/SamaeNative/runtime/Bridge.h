// Bridge.h - Objective-C bridge into SpringBoard on top of the call pumps (Bridge.m), the tweak runtime (TweakRT.m)
// and the hook engine (Hook.m).
#ifndef RL_BRIDGE_H
#define RL_BRIDGE_H
#import <Foundation/Foundation.h>

#define RL_FRAME 0xE0                       // x0-x7 at +0, x8 at +0x40, q0-q7 at +0x50 (the layout of ___invoking___)
#define RL_X(f, i) (((uint64_t *)(f))[i])
#define RL_Q(f, i) ((uint8_t *)(f) + 0x50 + 16 * (i))

// ---- calls (routed to the SpringBoard thread that is parked in a hook, else to its main queue) ----
int      rl_raw(uint64_t signed_fn, const void *frame, uint32_t framelen, void *ret, int retain_x0);   // 0 = done
// the same, and objects whose pointers the call stores into `cells` (memory from rl_scratch, RL_FRAME bytes each, given
// by its address in the target) are retained before the target's autorelease pool can let them go
int      rl_raw2(uint64_t signed_fn, const void *frame, uint32_t framelen, void *ret, int retain_x0, const uint64_t *cells, void *const *local_cells, int ncells);
uint64_t rl_c(const char *function, int nargs, ...);                 // exported C function, integer/pointer arguments
uint64_t rl_m(uint64_t object, const char *selector, int nargs, ...);   // objc_msgSend, integer/pointer arguments
uint64_t rl_m_retained(uint64_t object, const char *selector, int nargs, ...);
uint64_t rl_fn(const char *function);                                // signed pointer of a C function in the target
uint64_t rl_sel(const char *name);                                   // selector in the target
uint64_t rl_class(const char *name);                                 // class in the target (0 = not loaded there)
void    *rl_scratch(size_t n, uint64_t *target_address);             // short-lived memory visible to both sides
uint64_t rl_cstr(const char *s);
NSString *rl_string(uint64_t remote_cstring);                        // copy of a C string of the target
void     rl_release_later(uint64_t remote_object);                   // objc_release on SpringBoard's main thread, with one of the next calls

// ---- argument layout of a method type encoding (AAPCS64, registers only) ----
enum { RL_NONE, RL_INT, RL_FP, RL_INDIRECT, RL_UNSUPPORTED };
// type = first character of the encoding, sub = the one after it ('?' for a block); for a pointer: psize = size of
// what it points to (0 = opaque handle, passed as it is), pobj = it points to an object reference
typedef struct { uint8_t kind, type, reg, n, sub, pobj; uint16_t size, elem, psize; } rl_slot;
typedef struct { int nargs, ok; rl_slot arg[14], ret; } rl_layout;
const rl_layout *rl_layout_for(const char *types);
int rl_sel_family(const char *selector);                 // ARC method family: 0 none, 1 alloc/new/copy/mutableCopy (returns +1), 2 init

// ---- objects ----
@interface RLProxy : NSProxy                 // stands for an object or class that lives in SpringBoard
@property (nonatomic, readonly) uint64_t remote;
+ (instancetype)proxyWithRemote:(uint64_t)remote;        // one proxy per remote object while it is in use here; nil for 0
+ (instancetype)proxyWithRemote:(uint64_t)remote owned:(BOOL)owned;
+ (instancetype)proxyForClassNamed:(NSString *)name;     // class proxy (kept for ever), resolved when first used
@property (nonatomic, readonly) NSString *className;      // of a class proxy
@end
RLProxy *rl_as_proxy(id object);                         // the object if it stands for a remote one, else nil
id       rl_import(uint64_t remote, int keep_proxy, int owned);   // remote object -> proxy, or a local copy for strings, numbers, arrays, ...
uint64_t rl_export(id object, NSMutableArray *owned);    // local object / proxy / block -> remote object; owned collects temporaries
void     rl_release_owned(NSMutableArray *owned);
Class    rl_getClass(const char *name);                  // what objc_getClass() gives inside a tweak
uint64_t rl_remote_class(Class cls);                     // class proxy / tweak class / local class -> class pointer in the target
Class    rl_local_class(uint64_t remote_class);          // the reverse: tweak class, or the class proxy
SEL      rl_local_sel(uint64_t remote_sel);
int      rl_is_local_class_name(const char *name);       // RLLocalClasses.h
BOOL     rl_is_tweak_class(Class cls);                   // defined by a tweak

// A call into the target on behalf of local code. `frame` holds the caller's registers with local values (objects,
// selectors, classes); `ret` receives the result registers as local values. An object result follows the ARC rules
// of `family` (see rl_sel_family; `self_obj` is consumed by init). supercls != 0: objc_msgSendSuper2 from that class.
typedef struct { NSMutableArray *owned; int nio; struct { void *local, *scr; uint64_t rem; uint16_t size; uint8_t isobj; } io[8]; } rl_conv;
void rl_args_out(const rl_layout *L, int first, uint8_t *frame, rl_conv *cv);
int  rl_raw_conv(uint64_t signed_fn, const void *frame, void *ret, int retain_x0, rl_conv *cv);     // rl_raw for a frame prepared by rl_args_out
void rl_args_out_done(rl_conv *cv, int call_ok);
void rl_call_from_local(const rl_layout *L, int first, uint64_t signed_fn, uint64_t x0, uint64_t x1, uint64_t supercls,
                        const uint8_t *frame, uint8_t *ret, int family, id self_obj, const char *what);

// ---- tweak classes (classes a tweak defines; each has a twin class inside SpringBoard) ----
uint64_t rl_twin_remote(Class tweak_class);              // the twin (made on first use), 0 = none
void     rl_tweaks_start(void);                          // TweakRT.m: class references, constructors (%ctor)
dispatch_queue_t rl_tweak_queue(void);                   // the serial queue all tweak code runs on (not the main queue)
int      rl_on_tweak_thread(void);
NSArray<NSString *> *rl_tweak_names(void);               // the tweaks compiled into this app
int      rl_device_is_duo(void);                         // the two-display iPhone
BOOL     rl_device_fits(NSString *only);                 // nil, "duo" or "bar"
BOOL     rl_tweak_fits(NSString *name);                  // a compiled tweak that is for this device
BOOL     rl_tweak_on(NSString *name);                    // its constructors run at the next start of the bridge
void     rl_tweak_set(NSString *name, BOOL on);

// ---- life cycle ----
int  rl_start(void);                         // after inject_bootstrap() / inject_local(): exception thread, hooks, tweaks
extern int g_rl_ready;
void rl_log(NSString *format, ...);

// ---- hook engine (Hook.m) ----
int  rl_parked(void);                        // 1 when the calling thread is running hook code (calls go to the parked thread)
int  rl_parked_call(uint64_t signed_fn, const void *frame, uint32_t framelen, void *ret);
typedef void (*rl_generic_hook)(void *ctx, const char *types, int token, uint8_t *frame, uint8_t *ret);
int  rl_hook_generic(Class cls, SEL sel, rl_generic_hook fn, void *ctx);      // Hook.m; -1 = not hooked
void rl_hook_orig(int token, uint8_t *frame, uint8_t *ret);                    // the original of such a hook, with the registers of `frame`
int  rl_hook_filter(Class cls, SEL sel, int arg, const char *predicate_format);   // Hook.m: an array argument is filtered before the original runs, on any thread; token, -1 = not hooked
void rl_filter_set(int token, int on);
int  rl_hooks_available(void);               // 1: hooks, tweak classes and blocks can be used (set up on first use)
void rl_hooks_install_pending(void);
void rl_hooks_remove_all(void);              // SpringBoard back to stock: hooks out, tweak windows hidden
void *rl_hook_thread_main(void *unused);
NSString *rl_hook_stats(void);               // "selector=calls ..." of all hooks
// a method of a class in the target whose implementation is the local function `imp` (a tweak class's method, %new).
// fallback_super != 0: the class whose implementation takes over when this app is gone. 0 = added.
int  rl_tweak_object_is_live(id object);                 // Bridge.m: 1 = an object of a tweak class made during this run
int  rl_tweak_object_born(id object);
int  rl_remote_class_is_tweak(uint64_t remote_class);
int  rl_remote_class_is_standin(uint64_t remote_class);
IMP  rl_local_method(uint64_t remote_class, SEL sel);    // the local code of a method a tweak added to that class or a class above it, else NULL
id   rl_assoc_cached(id proxy, const void *key, BOOL *hit);     // Bridge.m: the proxy's copy of an associated object
void rl_assoc_store(id proxy, const void *key, id value);
int  rl_method_add(uint64_t remote_class, const char *class_name, SEL sel, IMP imp, const char *types, uint64_t fallback_super);
uint64_t rl_block_export(id block);          // a block object in the target that runs the local block; 0 = none free
int  rl_block_unuse(uint64_t remote);        // 1 if remote is such a block (the call it was passed to has returned)
id   rl_block_local(uint64_t remote);        // the local block behind an exported one, else nil
id   rl_block_import(uint64_t remote_block, int owned);   // a local block that calls a block of the target
void rl_deadman_message(uint64_t target, const char *selector, uint64_t arg);   // sent by SpringBoard itself when this app is gone

// ---- helpers for the app ----
extern int g_rl_keepalive;                 // 1 while SpringBoard holds that assertion
int  rl_keepalive(void);                     // SpringBoard keeps this app running in the background; 0 = assertion held
int  rl_app_icon(NSString *bundle, NSString *path);     // SpringBoard writes the icon of an app as PNG; 0 = written (not in app engines)
int  rl_screenshot(NSString *path);          // SpringBoard writes a PNG of the screen to that path; 0 = written
int  rl_screenshot_display(NSString *display_name, int width, int height, NSString *path);   // one display (by CADisplay name), size in pixels
int  rl_screenshot_screen(int index, NSString *path);   // [UIScreen screens][index] (a second built-in display, ...)
extern __thread const char *rl_refused;           // why the last call was left out (set by the bridge, cleared by who asks)
uint64_t rl_find_view(const char *class_name);   // the first view of that class in SpringBoard's windows (0 = none)
NSArray *rl_find_views(const char *class_name); // all of them (at most 64), as proxies
void rl_dump_views(const char *class_name);  // logs every view of that class in SpringBoard's windows
void rl_poke_views(const char *class_name);  // same, and sends setText: with its own text to every view whose text has a ":" (test aid)
#endif
