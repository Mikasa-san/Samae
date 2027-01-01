#import <Foundation/Foundation.h>
#import "../kaslr/kernel_layout.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(uint8_t, KRWReadCarrierKind) {
    KRWReadCarrierGeneric,
    KRWReadCarrierNative,
};

// One runtime target descriptor. All addresses are unslid kernel virtual byte
// addresses copied from KRWKernelLayout. All sizes and scratch offsets are
// bytes. Plane values are ANE tensor-plane indices, and map counts count model
// records. Bulk flavors select host_statistics64 data, and bulk counts count
// 32-bit words. The live ANE CPU subtype and the carrier geometry derived from
// the kernelcache select the sealed model resources. No machine or build row
// contributes a value.
typedef struct {
    // A composed exact write clears one 8-byte target before the max store.
    // The caller must keep that target quiescent between both model loads.
    BOOL transientZeroWrite;
    // The stable socket path is available only after the exact kernelcache
    // resolver proves every global that its one-time setup reads.
    BOOL socketCompatible;
    // Some confirmed carriers return a live program after their mapped store.
    BOOL acceptsCompletedLoad;
    // A13 redirect carriers use the generic read graph and the H12 one-map
    // zero graph; their max-write carrier completes with a live program.
    BOOL writeMaxCompletes;
    // 42-bit kernels normally carry an MTE allocation tag in bits 59:56 of a
    // live heap pointer. The iPad Air 5 M1 is 42-bit without MTE; its top bits
    // are PAC/sign bits and must be stripped before any kernel access.
    BOOL kernelUsesMTE;
    // Native and generic read models have different PlanarMap graph shapes.
    KRWReadCarrierKind readCarrierKind;

    uint64_t staticKernelBase;
    uint64_t imageSize;
    uint64_t traceRingBase;
    uint64_t traceRingCounter;
    uint64_t scratchBase;
    uint64_t scratchSize;
    uint64_t hostVMInfo64ControlBase;
    uint64_t hostVMInfo64DataBase;
    size_t hostVMInfo64Size;
    uint64_t socketPIDHashDescriptor;
    uint64_t socketApertureCountPointer;
    uint64_t socketApertureTablePointer;
    uint64_t socketDebug;
    uint64_t ipDefaultTTL;
    uint64_t ip6DefaultHopLimit;
    uint64_t remoteCallTROLockReturn;
    uint32_t remoteCallTROSpillFromFP;
    uint32_t remoteCallThreadMutexOffset;
    uint32_t remoteCallThreadCtidOffset;
    uint32_t remoteCallThreadIPCActiveOffset;
    uint32_t remoteCallThreadASTOffset;
    uint32_t remoteCallTaskExcGuardOffset;
    uint32_t remoteCallExceptionActionSize;
    uint64_t bulkReadControlBase;
    uint64_t bulkReadDataBase;
    int32_t bulkReadFlavor;
    uint32_t bulkReadCount;
    uint64_t bulkReadAckControlBase;
    uint64_t bulkReadAckDataBase;
    int32_t bulkReadAckFlavor;
    uint32_t bulkReadAckCount;

    uint32_t readPostObjectLinkOffset;
    uint32_t readSinkLowPlane;
    uint32_t readSinkHighPlane;
    uint32_t hwxCPUSubtype;
    uint32_t writeLowPlane;
    uint32_t writeHighPlane;
    uint32_t zeroMapCount;
    // Low output plane that overwrites the exact caller's saved procedure.
    uint32_t exactCallerProcedureLowPlane;
    // Non-null prepares the compiler-clone transport for this ANE architecture.
    const char * _Nullable cloneArchitecture;
    // Start with direct precompiled loads and switch to the prepared clone only
    // if a direct load returns without a live program. This is the older M1
    // path: the direct max carrier is rejected, after which every later model
    // uses the clone.
    BOOL cloneOnDirectFailure;
    // The M1 compiler needs the MPS 1.3.13 dialect even though the bundled
    // envelope was emitted against 1.3.14.
    BOOL cloneUsesLegacyMPSDialect;
    // Report carrier loads and unloads for targets whose ANE lifecycle needs
    // physical-device validation.
    BOOL traceCarrierLifetime;

    const char *readTemplate;
    size_t readTemplateSize;
    const char *readTemplateSHA256;
    const char *writeTemplate;
    size_t writeTemplateSize;
    const char *writeTemplateSHA256;
    const char *exactWriteTemplate;
    size_t exactWriteTemplateSize;
    const char *exactWriteTemplateSHA256;
    const char *zeroTemplate;
    size_t zeroTemplateSize;
    const char *zeroTemplateSHA256;
} KRWTarget;

// Read the ANE CPU subtype that the running driver publishes for this phone.
// The value selects a bundled model compiled for the live ANE architecture.
FOUNDATION_EXPORT BOOL KRWReadANECPUSubtype(
    uint32_t *subtype,
    NSString * _Nullable * _Nullable errorMessage);

// Convert a structurally verified kernel layout and live ANE CPU subtype into
// one carrier plan. The function rejects combinations that have no submitted
// hardware evidence. It does not consult a machine or build table.
FOUNDATION_EXPORT BOOL KRWTargetConfigure(
    const KRWKernelLayout *layout,
    uint32_t hwxCPUSubtype,
    KRWTarget *target,
    NSString * _Nullable * _Nullable errorMessage);

NS_ASSUME_NONNULL_END
