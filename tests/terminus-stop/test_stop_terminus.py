#!/usr/bin/env python3
"""Issue #80: a safe Stop Terminus action in Settings > Access.

Stopping releases the kernel/ANE and SpringBoard session immediately, waits for
an in-flight warm-up first, and keeps the boot-scoped file-access tokens. No
device operations are involved.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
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


app = text(ROOT / "Sources/App/AppModel.swift")
settings = text(ROOT / "Sources/App/SettingsView.swift")

stop = between(app, "func stopTerminus() {", "\n    /// A kernel/ANE session cannot be kept alive")
check("@Published private(set) var isTerminusStopped = false" in app
      and "@Published private(set) var isStoppingTerminus = false" in app,
      "the app publishes stopped and stopping state for the Access screen")
check("guard SamaeTerminusAccess.isSupported, !isSamaeNativeMode," in stop
      and "!isStoppingTerminus else { return }" in stop,
      "Stop Terminus is available only on supported, non-native runs and cannot overlap")
check("terminusWarmGeneration += 1" in stop
      and "if let warm = self.terminusWarmTask {" in stop
      and "_ = await warm.value" in stop,
      "a running warm-up is invalidated and awaited before the release")
check("SamaeTerminusLiveMode.shared.stop()" in stop
      and stop.index("SamaeTerminusLiveMode.shared.stop()") <
      stop.index("SamaeTerminusReleaseKernelSession()"),
      "Live Tweaks and its audio keep-alive stop while the kernel is still available")
check("SamaeTerminusReleaseKernelSession()" in stop
      and "guard SamaeTerminusKernelSessionActive() else { return false }" in stop,
      "the kernel/ANE and SpringBoard session are released through the safe C teardown")
check("self.terminusActive = SamaeTerminusAccess.isActive" in stop
      and "Terminus stopped. File access stays on until Samae quits." in stop
      and "SamaeTerminusAccess.active = false" not in app,
      "file-access tokens are kept until the process exits")
check("self.isStoppingTerminus = false" in stop
      and "Terminus kernel session stopped by the user" in stop,
      "the UI is told when the release finishes")

warm = between(app, "private func warmTerminusKernelInBackground() {",
               "\n    /// Release Terminus's kernel/ANE")
check("!isTerminusStopped," in warm
      and "guard generation == self.terminusWarmGeneration else { return }" in warm,
      "a stopped session is not auto-warmed and a stale warm cannot report ready")
start = between(app, "func startTerminus(retry: Bool = false, userInitiated: Bool = false) {",
                "\n    /// Persists the folder")
check("isTerminusStopped = false" in start
      and "if retry || userInitiated {" in start
      and "lastTerminusWarmFailure = nil" in start,
      "an explicit Run Terminus restarts a stopped session")
check("if SamaeTerminusKernelSessionActive() {" in app
      and "self.isTerminusStopped = false" in app,
      "Test Access clears the stopped state if its explicit retry opens the kernel")

respring = between(app, "func respring() {", "\n    // MARK: - Terminus resume after respring")
resume = between(app, "func resumeTerminusAfterRespring() {", "\n    var cardsRoot")
check("!isTerminusStopped" in respring
      and "noteTerminusResumeAfterRespring()" in respring,
      "a stopped Terminus is not automatically resumed by Samae's respring")
check("!isTerminusStopped," in resume,
      "returning to the app does not undo an explicit Stop Terminus")

check("case stop" in settings
      and "pendingTerminusIntent = .stop" in settings
      and "model.stopTerminus()" in settings,
      "Settings gains a Stop Terminus action wired to the safe release")
check("model.isTerminusStopped && !kernelSessionActive" in settings,
      "Run Terminus appears after stopping so the user can restart explicitly")
check("Release kernel access now so quitting Samae is safe" in settings
      and "This releases the Terminus kernel/ANE session and stops any active SpringBoard session or Live Tweaks." in settings,
      "the action explains that it releases kernel access and stops active sessions")
check("terminusIntentTitle" in settings
      and 'pendingTerminusIntent == .stop ? L("Stop Terminus?") : L("Run Terminus?")' in settings
      and "terminusIntentButton" in settings,
      "Stop Terminus asks for confirmation with its own title and button")
check("if model.isTerminusMode && !model.isSamaeNativeMode && kernelSessionActive {" in settings,
      "Stop Terminus appears only for a live Terminus kernel session")
check("Terminus is stopped. File access tokens remain until Samae quits; use Run Terminus to start a fresh kernel session." in settings,
      "the Access footer explains the stopped state and how to restart")

sys.exit(0 if ok else 1)
