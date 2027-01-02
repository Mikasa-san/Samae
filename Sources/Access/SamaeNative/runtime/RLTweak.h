// RLTweak.h - force-included at the top of every tweak source compiled for this app (tools/add_tweak.sh).
// The tweak's code runs in this app, the objects it works on live in SpringBoard. Classes are redirected by the
// build (tools/tweak_asm.py); this header redirects the Objective-C runtime functions a tweak calls directly, so
// that they work on SpringBoard's classes and objects (TweakRT.m).
#ifndef RL_TWEAK_H
#define RL_TWEAK_H
#ifdef __OBJC__
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#endif
#include <objc/runtime.h>
#include <objc/message.h>
#include "substrate.h"
#ifdef __cplusplus
extern "C" {
#endif
#ifdef __OBJC__
Class rl_getClass(const char *name);                    // the tweak's own classes and plain value classes: local; else SpringBoard's (Nil if missing)
Class rl_NSClassFromString(NSString *name);
NSString *rl_NSStringFromClass(Class cls);
Class rl_object_getClass(id obj);
const char *rl_object_getClassName(id obj);
const char *rl_class_getName(Class cls);
Class rl_class_getSuperclass(Class cls);
BOOL rl_class_respondsToSelector(Class cls, SEL sel);
BOOL rl_class_addMethod(Class cls, SEL name, IMP imp, const char *types);
Ivar rl_class_getInstanceVariable(Class cls, const char *name);
Ivar *rl_class_copyIvarList(Class cls, unsigned int *count);
const char *rl_ivar_getName(Ivar v);
const char *rl_ivar_getTypeEncoding(Ivar v);
ptrdiff_t rl_ivar_getOffset(Ivar v);
id rl_object_getIvar(id obj, Ivar ivar);
int rl_setIvarObject(id obj, const char *name, id value);
id rl_objc_getAssociatedObject(id object, const void *key);
void rl_objc_setAssociatedObject(id object, const void *key, id value, objc_AssociationPolicy policy);
Class rl_objc_allocateClassPair(Class superclass, const char *name, size_t extraBytes);   // %subclass of a SpringBoard class: made there
void rl_objc_registerClassPair(Class cls);
BOOL rl_class_addProperty(Class cls, const char *name, const objc_property_attribute_t *attributes, unsigned int count);   // %property
Method rl_class_getInstanceMethod(Class cls, SEL sel);
Method rl_class_getClassMethod(Class cls, SEL sel);
const char *rl_method_getTypeEncoding(Method m);
char *rl_method_copyArgumentType(Method m, unsigned int index);
char *rl_method_copyReturnType(Method m);
unsigned int rl_method_getNumberOfArguments(Method m);
NSData *rl_UIImagePNGRepresentation(UIImage *image);      // UIKit's C functions take a real object: done in SpringBoard for one of its images
NSData *rl_UIImageJPEGRepresentation(UIImage *image, CGFloat quality);
void rl_log(NSString *format, ...);
// Settings of the tweak, edited in the app's "Tweaks" tab (Prefs.m lists them). A value is read when it is needed;
// the handler runs on the tweak's queue after one of the tweak's values has changed.
id rl_pref(const char *tweak, const char *key);
BOOL rl_pref_bool(const char *tweak, const char *key);
double rl_pref_double(const char *tweak, const char *key);
NSString *rl_pref_string(const char *tweak, const char *key);
int rl_pref_choice(const char *tweak, const char *key);          // position among the options of a choice
void rl_pref_changed(const char *tweak, void (^handler)(void));
// A pointer that SpringBoard gave as plain data (a CGColor, a CGImage, ...) as an object that stands for it here. Needed
// before such a pointer goes into an array or is kept: as it is, it is an address in SpringBoard, not an object.
id rl_object_for_pointer(const void *remote);
NSArray *rl_find_views(const char *class_name);               // the views of that class in SpringBoard's windows
#define objc_getClass(name) rl_getClass(name)
#define objc_lookUpClass(name) rl_getClass(name)
#define NSClassFromString(name) rl_NSClassFromString(name)
#define NSStringFromClass(cls) rl_NSStringFromClass(cls)
#define object_getClass(obj) rl_object_getClass(obj)
#define object_getClassName(obj) rl_object_getClassName(obj)
#define class_getName(cls) rl_class_getName(cls)
#define class_getSuperclass(cls) rl_class_getSuperclass(cls)
#define class_respondsToSelector(cls, sel) rl_class_respondsToSelector(cls, sel)
#define class_addMethod(cls, name, imp, types) rl_class_addMethod(cls, name, imp, types)
#define class_getInstanceVariable(cls, name) rl_class_getInstanceVariable(cls, name)
#define class_copyIvarList(cls, count) rl_class_copyIvarList(cls, count)
#define ivar_getName(v) rl_ivar_getName(v)
#define ivar_getTypeEncoding(v) rl_ivar_getTypeEncoding(v)
#define ivar_getOffset(v) rl_ivar_getOffset(v)
#define object_getIvar(obj, ivar) rl_object_getIvar(obj, ivar)
#define objc_getAssociatedObject(object, key) rl_objc_getAssociatedObject(object, key)
#define objc_setAssociatedObject(object, key, value, policy) rl_objc_setAssociatedObject(object, key, value, policy)
#define objc_allocateClassPair(superclass, name, extra) rl_objc_allocateClassPair(superclass, name, extra)
#define objc_registerClassPair(cls) rl_objc_registerClassPair(cls)
#define class_addProperty(cls, name, attributes, count) rl_class_addProperty(cls, name, attributes, count)
#define class_getInstanceMethod(cls, sel) rl_class_getInstanceMethod(cls, sel)
#define class_getClassMethod(cls, sel) rl_class_getClassMethod(cls, sel)
#define method_getTypeEncoding(m) rl_method_getTypeEncoding(m)
#define method_copyArgumentType(m, index) rl_method_copyArgumentType(m, index)
#define method_copyReturnType(m) rl_method_copyReturnType(m)
#define method_getNumberOfArguments(m) rl_method_getNumberOfArguments(m)
#define UIImagePNGRepresentation(image) rl_UIImagePNGRepresentation(image)
#define UIImageJPEGRepresentation(image, quality) rl_UIImageJPEGRepresentation(image, quality)
#define NSLog(...) rl_log(__VA_ARGS__)                  // the tweak's log lines go to this app's log
// Blocks the tweak hands to libdispatch run in this app, where a hook can come in between two of their calls into
// SpringBoard (inside SpringBoard the two would run one after the other). An Objective-C exception that such a block
// lets out is logged; without this it ends the app, and with it every hook (TweakRT.m).
dispatch_block_t rl_guard(dispatch_block_t block);
// A tweak's "main queue" is the queue its hooks and constructors run on (TweakRT.m), not this app's main queue.
dispatch_queue_t rl_tweak_queue(void);
// A tweak that changes objects SpringBoard keeps using (a shared layout configuration, ...) can name the message that
// puts one back: SpringBoard sends [target selector:argument] itself, on its main thread, when this app is gone -
// its hooks are gone then too. The first registration for a target and selector counts (the stock value).
void rl_when_app_gone(id target, SEL selector, NSUInteger argument);
int rl_on_tweak_thread(void);
#define dispatch_get_main_queue() rl_tweak_queue()
#define pthread_main_np() rl_on_tweak_thread()
#define dispatch_async(queue, ...) dispatch_async(queue, rl_guard(__VA_ARGS__))
#define dispatch_sync(queue, ...) dispatch_sync(queue, rl_guard(__VA_ARGS__))
#define dispatch_after(when, queue, ...) dispatch_after(when, queue, rl_guard(__VA_ARGS__))
#define dispatch_source_set_event_handler(source, ...) dispatch_source_set_event_handler(source, rl_guard(__VA_ARGS__))
#endif
#ifdef __cplusplus
}
#endif
#endif
