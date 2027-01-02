#!/usr/bin/env python3
"""Cylinder bake reuse and the Terminus kernel warm-up fast path.

Cylinder's recorded keyframes are deterministic. The recorder therefore caches
the last small set of page recordings, the bake reuses the whole-layout
recording for a page that matches it, and the Terminus backend is not
re-initialized once it is already serving. No device operations are involved.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


def between(source, start, end):
    a = source.index(start)
    b = source.index(end, a + len(start))
    return source[a:b]


# ---------------------------------------------------------------------------
# Terminus: an already ready backend is returned without another acquisition.
# ---------------------------------------------------------------------------
bridge = text(SRC / "Access/Terminus/SamaeTerminusBridge.m")
warm = between(bridge, "bool terminus_warm_kernel_backend(void) {",
               "\nbool terminus_consume_cached_tokens")
check("if (terminus_backend_is_ready()) return true;" in warm
      and warm.index("if (terminus_backend_is_ready()) return true;") <
      warm.index("pthread_mutex_lock(&gBackendWarmLock);"),
      "the Terminus warm-up has a ready fast path before taking its lock")
check(warm.count("terminus_backend_is_ready()") >= 3
      and "if (terminus_backend_is_ready()) {" in warm
      and "bool ok = result == 0 && terminus_backend_is_ready();" in warm,
      "the warm-up rechecks readiness under its lock and after acquisition")
check("offsets_init();" not in warm,
      "the ready path no longer repeats offset setup")
check("terminus_backend_target_supported()" in warm
      and "int result = kexploit_opa334();" in warm
      and "pthread_mutex_unlock(&gBackendWarmLock);" in warm,
      "the warm-up still uses the full, locked Terminus acquisition entry point")

exploit = text(SRC / "Access/Terminus/Kernel/kexploit_opa334.m")
early = exploit[exploit.index("static int terminus_acquire_early_krw(void)\n{"):]
early = early[:early.index("\n}\n")]
check("offsets_init();" in early
      and "return terminus_acquire_early_krw();" in exploit,
      "the removed direct offsets_init() is still performed by the iOS 27 acquisition path")

manual = between(bridge, "bool terminus_requires_manual_start(void) {",
                 "\nbool terminus_warm_kernel_backend")
check("0x204526d0U" in manual and "0x75d4acb9U" in manual and "0x6f5129acU" in manual,
      "A18, A18 Pro and M4 still require a manual Terminus start")

# ---------------------------------------------------------------------------
# AppModel: cached-token access starts one guarded background warm-up.
# ---------------------------------------------------------------------------
app = text(SRC / "App/AppModel.swift")
helper = between(app, "private func warmTerminusKernelInBackground() {",
                 "\n    /// A kernel/ANE session cannot be kept alive")
check("!isRespringing," in helper and "!isPreparingRespring," in helper
      and "!isWarmingTerminusKernel," in helper
      and "!SamaeTerminusAccess.requiresManualStart" in helper
      and "!isSamaeNativeMode" in helper
      and "!SamaeTerminusKernelSessionActive()" in helper,
      "only one background warm may run, never during respring, and manual-start/native/live states are excluded")
check("SamaeTerminusAccess.isSupported" in helper
      and "SamaeTerminusAccess.isActive" in helper
      and "terminus_warm_kernel_backend()" in helper,
      "background warm-up runs off the main actor through the Terminus bridge")
check("lastTerminusWarmFailure = nil" in helper
      and "lastTerminusWarmFailure = Date()" in helper
      and "Date().timeIntervalSince(failure) < Self.terminusWarmFailureCooldown" in helper
      and "private static let terminusWarmFailureCooldown: TimeInterval = 30" in app,
      "a failed background warm-up has a cooldown instead of retrying on every tool open")
check(app.count("terminus_warm_kernel_backend()") == 1,
      "the app model has one shared kernel warm-up call site")

ensure = between(app, "func ensureAccessReady() async -> Bool {",
                 "nonisolated static func forceEstablishAccess() -> Bool {")
check(ensure.count("warmTerminusKernelInBackground()") == 2
      and "if accessEstablished {" in ensure,
      "ensureAccessReady warms both after new access and on its ready fast path")
check("if SamaeTerminusAccess.isActive && !SamaeTerminusAccess.requiresManualStart" in ensure,
      "the automatic warm-up keeps the manual-start gate")

start = between(app, "func startTerminus(retry: Bool = false, userInitiated: Bool = false) {",
                "\n    /// Persists the folder")
check("if retry || userInitiated {" in start
      and "lastTerminusWarmFailure = nil" in start
      and "isTerminusStopped = false" in start
      and start.count("warmTerminusKernelInBackground()") == 2
      and "if SamaeTerminusAccess.isActive && !retry {" in start,
      "an explicit retry clears the cooldown and cached-token starts warm immediately")

resume = between(app, "func resumeTerminusAfterRespring() {", "\n    var cardsRoot")
check("lastTerminusWarmFailure = nil" in resume
      and "self.warmTerminusKernelInBackground()" in resume
      and "terminus_warm_kernel_backend()" not in resume,
      "respring recovery clears the cooldown and uses the shared warm helper")

respring = between(app, "func respring() {", "\n    // MARK: - Terminus resume after respring")
check("if let warm = terminusWarmTask {" in respring
      and "_ = await warm.value" in respring
      and "self.isPreparingRespring = false" in respring
      and "self.respring()" in respring,
      "a respring waits for an in-flight kernel warm before releasing the carrier")

# ---------------------------------------------------------------------------
# Cylinder recorder: faster sampling, bounded recording reuse, defensive copy.
# ---------------------------------------------------------------------------
rec = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinderRecorder.m")
check("#ifndef CYL_STEPS" in rec and "#define CYL_STEPS 512" in rec
      and "#ifndef CYL_TOLERANCE" in rec and "#define CYL_TOLERANCE 0.5" in rec,
      "the recorder uses 512 steps and a 0.5 point fit tolerance, still overridable")
check("#define CYL_RECORD_CACHE_ENTRIES 32" in rec
      and "#define CYL_RECORD_CACHE_KEYFRAMES 24000" in rec
      and "if (recording.keyframes > CYL_RECORD_CACHE_KEYFRAMES) return;" in rec
      and "gCylRecordCache.count >= CYL_RECORD_CACHE_ENTRIES" in rec
      and "gCylRecordCacheKeyframes + stored.keyframes > CYL_RECORD_CACHE_KEYFRAMES" in rec,
      "the recording cache has entry and keyframe bounds with eviction")
check("static SamaeTerminusCylinderRecording *cyl_copy_recording" in rec
      and "copy.values = [animation.values copy];" in rec
      and "copy.keyTimes = [animation.keyTimes copy];" in rec
      and "copy.keyframes = recording.keyframes;" in rec
      and "copy.tilts = recording.tilts;" in rec,
      "the cache returns independent animation objects with immutable keyframe arrays")
check("return cached ? cyl_copy_recording(cached) : nil;" in rec
      and "SamaeTerminusCylinderRecording *stored = cyl_copy_recording(recording);" in rec
      and rec.count("@synchronized (gCylRecordCacheLock)") >= 2,
      "cache lookup, insertion and eviction are locked and never expose the stored object")
key = between(rec, "static NSString *cyl_record_cache_key(", "\nstatic SamaeTerminusCylinderRecording *cyl_record_cache_get")
check("onIcons ? 1 : 0" in key and "geometry.page.width, geometry.page.height," in key
      and "geometry.firstCell.x, geometry.firstCell.y," in key
      and "for (NSString *effect in effects)" in key
      and "cyl_key_double(key, frame.origin.x);" in key
      and "cyl_key_double(key, frame.size.height);" in key,
      "the cache key covers effects, geometry, icon frames, onIcons, steps and tolerance")
record = rec[rec.index("SamaeTerminusCylinderRecording *SamaeTerminusCylinderRecord("):]
check("NSString *cacheKey = cyl_record_cache_key(effects, geometry, icons, onIcons);" in record
      and "SamaeTerminusCylinderRecording *cached = cyl_record_cache_get(cacheKey);" in record
      and "if (cached) {" in record and "return cached;" in record
      and "if (recording) cyl_record_cache_put(cacheKey, recording);" in record,
      "a cache miss records once and only a successful recording is stored")

# ---------------------------------------------------------------------------
# Cylinder bake: one recording serves same-layout pages and the full layout.
# ---------------------------------------------------------------------------
cyl = text(SRC / "Access/Terminus/Tweaks/SamaeTerminusCylinder.m")
check("if ([icons isEqualToArray:full]) fullIsPage = true;" in cyl
      and "else [pageLayouts addObject:icons];" in cyl
      and "dispatch_apply(pageLayouts.count" in cyl
      and "dispatch_apply(layouts.count" not in cyl,
      "pages equal to the full layout skip a second Lua recording")
check("if (fullIsPage) recordings[full] = whole;" in cyl
      and "[recordings removeAllObjects];" in cyl,
      "the full-layout recording is reused on each attempt instead of copied")
check("for (SamaeTerminusCylinderRecording *other in unique)\n                if (other == recording) { already = true; break; }" in cyl
      and "for (SamaeTerminusCylinderRecording *recording in uniqueRecordings)" in cyl
      and "for (SamaeTerminusCylinderRecording *recording in unique) keyframes += recording.keyframes;" in cyl,
      "shared recordings are counted and crossed exactly once")
check("if (failed || keyframes <= CYL_MANY_KEYFRAMES) break;" in cyl
      and "loose.geometry.looseness = attempt ? 4 : 1;" in cyl,
      "the existing keyframe retry still re-records at the looser tolerance when needed")

sys.exit(0 if ok else 1)
