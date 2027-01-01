#!/usr/bin/env python3
"""Samae must release Terminus kernel access before a respring.

A respring restarts SpringBoard and can end Samae before the background cleanup
timer fires. Leaving the Terminus socket carrier open makes the kernel panic in
sbflush and reboot the device. The pre-respring cleanup is therefore a
required part of the lifecycle fix, not only app termination/backgrounding.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

app_model = (ROOT / "Sources/App/AppModel.swift").read_text()
start = app_model.index("func respring() {")
end = app_model.index("\n    var cardsRoot", start)
body = app_model[start:end]

ok = True

def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

check("guard !isRespringing, !isPreparingRespring else { return }" in body,
      "re-entrant respring taps are ignored while cleanup is running")
check("SamaeTerminusKernelSessionActive()" in body,
      "respring checks for a live Terminus kernel session")
check("SamaeTerminusReleaseKernelSession()" in body,
      "respring releases the Terminus kernel session")
check("self.isPreparingRespring = false" in body and
      "self.isRespringing = true" in body,
      "the respring starts only after the cleanup task returns")
check(body.index("SamaeTerminusReleaseKernelSession()") <
      body.index("self.isRespringing = true"),
      "kernel release is ordered before the respring request")
check("noteTerminusResumeAfterRespring()" in body
      and 'terminusResumeBootKey = "Samae.terminus.resumeBoot"' in app_model
      and "savedBoot == Self.bootSessionIdentifier" in app_model,
      "a boot-scoped marker schedules automatic Terminus resume after a respring")

root_view = (ROOT / "Sources/App/RootView.swift").read_text()
check("model.isPreparingRespring" in root_view,
      "the UI shows preparation while Terminus closes")
check("Refreshing SpringBoard…" in root_view,
      "the preparation overlay reuses the localized SpringBoard string")
check("model.resumeTerminusAfterRespring()" in root_view
      and ".onChange(of: scenePhase)" in root_view
      and "if phase == .active" in root_view,
      "returning to the app resumes Terminus automatically")
check("func resumeTerminusAfterRespring()" in app_model
      and "let ready = await self.ensureAccessReady()" in app_model
      and "func warmTerminusKernelInBackground()" in app_model
      and "terminus_warm_kernel_backend()" in app_model
      and "Terminus kernel session ready" in app_model
      and "self.warmTerminusKernelInBackground()" in app_model
      and "SamaeTerminusReleaseKernelSession()" in body,
      "automatic resume reconnects access and warms the kernel while keeping safe teardown")

sbx = (ROOT / "Sources/Access/Terminus/Kernel/terminus_sbx.m").read_text()
check("TerminusRootFileTokens.plist" in sbx
      and "NSDataWritingFileProtectionCompleteUntilFirstUserAuthentication" in sbx
      and "chmod(path.fileSystemRepresentation, 0600)" in sbx
      and "NSURLIsExcludedFromBackupKey" in sbx,
      "the boot-scoped token cache is a protected, non-backed-up file")
check("static NSDictionary<NSString *, id> *TSReadTokenCache" in sbx
      and "dictionaryForKey:kTSTokenCacheKey" in sbx
      and "TSSaveTokens(tokens)" in sbx
      and "TSRemoveTokenCache()" in sbx,
      "the token cache migrates the old preferences copy and clears a stale cache")
check("terminus_sbx_escape" in sbx and "TSConsumeCachedTokens" in sbx,
      "the protected token cache still feeds Terminus's cached-access fast path")

sys.exit(not ok)
