//  LastCall.m - see LastCall.h.
#import "LastCall.h"
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/sysctl.h>
#include <sys/time.h>
#include <unistd.h>

NSString *const LastCallEnded = @"LastCallEnded";
static last_call *gCall;            // NULL: nothing is recorded
static int64_t gBoot;
static int gEnded;                  // pid of the SpringBoard that has ended

static int64_t boot_time(void) { struct timeval t = {0}; size_t n = sizeof t; sysctlbyname("kern.boottime", &t, &n, NULL, 0); return t.tv_sec; }

BOOL last_call_open(NSString *path, NSString **who, NSString **what) {
    if (gCall) return NO;
    int fd = open(path.fileSystemRepresentation, O_RDWR | O_CREAT, 0600); if (fd < 0) return NO;
    void *p = ftruncate(fd, sizeof(last_call)) ? MAP_FAILED : mmap(NULL, sizeof(last_call), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd); if (p == MAP_FAILED) return NO;
    last_call c = *(last_call *)p; memset(p, 0, sizeof c); gBoot = boot_time(); gCall = p;
    // Only a SpringBoard that is really gone counts: not this app closed in the middle of a message, and not a restart of
    // the phone. (Setting the clock moves the boot time a little.)
    if (c.busy != 1 || c.pid <= 0 || llabs(c.boot - gBoot) > 60 || !kill(c.pid, 0) || errno != ESRCH) return NO;
    c.who[sizeof c.who - 1] = c.what[sizeof c.what - 1] = 0; NSString *a = @(c.who), *b = @(c.what);
    if (!a.length || !b.length) return NO;
    *who = a; *what = b; return YES;
}
last_call last_call_begin(const char *who, const char *what, int pid) {
    last_call outer = {0}; if (!gCall || (pid && pid == gEnded)) return outer;
    outer = *gCall; gCall->busy = 0; gCall->pid = pid; gCall->boot = gBoot;
    strlcpy(gCall->who, who ?: "", sizeof outer.who); strlcpy(gCall->what, what ?: "", sizeof outer.what); gCall->busy = 1;
    return outer;
}
void last_call_end(const last_call *outer) { if (!gCall || (gEnded && gCall->pid == gEnded)) return; gCall->busy = 0; if (outer->busy) *gCall = *outer; }
BOOL last_call_ended(void) { if (!gCall || gCall->pid == gEnded) return NO; gEnded = gCall->pid; return YES; }
void last_call_clear(void) { if (gCall) gCall->busy = 0; }
void last_call_stop(int pid) { gEnded = pid; last_call_clear(); }
