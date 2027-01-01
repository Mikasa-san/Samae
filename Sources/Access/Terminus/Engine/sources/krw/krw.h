#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^krw_log_block_t)(NSString *line);

typedef NS_ENUM(NSInteger, KRWStatus) {
    KRWStatusOK = 0,
    KRWStatusNotReady = -1,
    KRWStatusInvalidArgument = -2,
    KRWStatusOutOfRange = -3,
    KRWStatusPrimitiveFailed = -4,
};

/// Runtime kernel addresses for the active session. Both values are measured
/// in bytes. `kernelBase` is the loaded Mach-O header address and
/// `kernelSlide` is the amount added to an unslid kernelcache address.
typedef struct {
    uint64_t kernelSlide;
    uint64_t kernelBase;
    // Runtime addresses of XNU's default IPv4 TTL and IPv6 hop-limit globals.
    // Zero when the exact kernelcache supplied no unambiguous sysctl nodes.
    uint64_t ipDefaultTTL;
    uint64_t ip6DefaultHopLimit;
} KRWInfo;

// Terminus compatibility. The legacy profile metadata and the older
// RemoteCall/duo overlay still read these bits while the dynamic KRW core is
// being migrated; the new runtime API no longer reports a capability word.
typedef NS_OPTIONS(uint64_t, KRWCapabilities) {
    KRWCapabilityBootKCRead = 1ULL << 0,
    KRWCapabilityBootKCWrite = 1ULL << 1,
    KRWCapabilityUnalignedBufferIO = 1ULL << 2,
    KRWCapabilityExactRelayRestore = 1ULL << 3,
    KRWCapabilityTransientZeroWrite = 1ULL << 4,
    KRWCapabilityArbitraryMappedRead = 1ULL << 5,
    KRWCapabilityArbitraryMappedWrite = 1ULL << 6,
    KRWCapabilityCrossQwordIO = 1ULL << 7,
    KRWCapabilityCrossPageIO = 1ULL << 8,
    KRWCapabilityNeighborPreserving = 1ULL << 9,
    KRWCapabilityNoTargetZero = 1ULL << 10,
    KRWCapabilityPersistentLifecycle = 1ULL << 11,
};

/// Initializes one process-wide kernel read/write session. Terminus selects
/// the usable carrier from the running kernel and ANE. A successful return
/// guarantees that both buffer functions below are available. Calls are
/// serialized, so callers can use the API from different threads. A repeated
/// call returns success when the existing session is ready. After a setup
/// failure, the next call finishes any incomplete cleanup before it retries.
FOUNDATION_EXPORT int krw_init(krw_log_block_t _Nullable logger);

/// Restores kernel state owned by the session and releases its resources.
/// Call this before the process exits. The socket carrier uses an app-backed
/// receive-queue header until this function restores the six kernel queue
/// words. Closing that socket first can panic the kernel.
FOUNDATION_EXPORT int krw_deinit(void);

/// Copies `size` bytes from mapped kernel virtual address `kaddr` into the
/// caller-owned `output` buffer. The range can be unaligned and can cross
/// kernel pages. A zero-byte request succeeds without accessing either range.
FOUNDATION_EXPORT int krw_kreadbuf(uint64_t kaddr,
                                   void *output,
                                   size_t size);

/// Copies `size` bytes from the caller-owned `input` buffer to mapped kernel
/// virtual address `kaddr`. The range can be unaligned and can cross kernel
/// pages. Terminus preserves bytes outside the requested range.
FOUNDATION_EXPORT int krw_kwritebuf(uint64_t kaddr,
                                    const void *input,
                                    size_t size);

FOUNDATION_EXPORT BOOL krw_is_ready(void);
FOUNDATION_EXPORT KRWInfo krw_info(void);
FOUNDATION_EXPORT NSString *krw_last_error(void);

/// True when the last krw_init failed because the KASLR disclosure found no
/// unambiguous slide (the freed-page scan produced no usable frame chains, or
/// their votes did not agree). A later attempt in the same boot is unlikely to
/// succeed: ask the user to restart the device before running again. Other
/// krw_init failures, such as a missing kernelcache, do not set this.
FOUNDATION_EXPORT BOOL krw_last_init_requires_restart(void);

NS_ASSUME_NONNULL_END
