//  LastCall.h - which script's message SpringBoard is working on. If SpringBoard goes down during that message, this app
//  often ends with it and can't write to the log. So the message stands in a small mapped file, which outlives the app.
#import <Foundation/Foundation.h>

typedef struct { uint32_t busy; int32_t pid; int64_t boot; char who[104], what[136]; } last_call;

// At launch: the script and the message an earlier run was in when its SpringBoard ended, or NO. Then starts a new record.
BOOL last_call_open(NSString *path, NSString **who, NSString **what);
// Around a message. Messages nest (a hook can run while a script waits): end() puts the outer one back.
last_call last_call_begin(const char *who, const char *what, int pid);
void last_call_end(const last_call *outer);
extern NSString *const LastCallEnded;       // posted on the main queue when this app is still there to see it: { who, what }
// SpringBoard has ended during the message: the record stays as it is. NO = it was known already (other scripts' timers go
// on calling a SpringBoard that is gone: they are not the cause).
BOOL last_call_ended(void);
void last_call_clear(void);         // the user has been told: not again at the next launch
void last_call_stop(int pid);       // SpringBoard is about to be restarted on purpose
