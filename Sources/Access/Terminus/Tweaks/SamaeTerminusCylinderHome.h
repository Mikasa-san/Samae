//
//  SamaeTerminusCylinderHome.h
//  Samae
//
//  Finding the Home Screen controller, shared by Cylinder and Circle Icons.
//  The helpers are part of SamaeTerminusCylinder.m; this header keeps the
//  calling contract explicit.
//

#ifndef SamaeTerminusCylinderHome_h
#define SamaeTerminusCylinderHome_h

#import <stdbool.h>
#import <stdint.h>

typedef struct {
    uint64_t folderView, scrollView, layer;
    double screenHeight;
} CylHome;

int cyl_find_homes(CylHome *homes, int cap);

uint64_t cyl_send(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1);
uint64_t cyl_main(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1);
uint64_t cyl_get(uint64_t obj, const char *key);
bool cyl_set(uint64_t obj, const char *key, uint64_t value);
uint64_t cyl_number(double value);
uint64_t cyl_filtered(uint64_t array, const char *condition);

#endif /* SamaeTerminusCylinderHome_h */
