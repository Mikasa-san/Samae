#!/usr/bin/env python3
"""Samae 3.7.2: MobileGestalt Terminus writes use the safe backend and retry grants."""
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


store = text(SRC / "Core/MobileGestaltStore.swift")
backend = text(SRC / "Access/Terminus/SamaeTerminusFileBackend.swift")
hotd0g = text(SRC / "Core/Hotd0g.swift")

check("SamaeTerminusFileBackend.shared.stageOrWrite" in store
      and 'label: "MobileGestalt cache"' in store,
      "MobileGestalt cache writes use the Terminus file backend on Terminus")
check("SamaeTerminusAccess.shouldUseTerminus" in store
      and "try Hotd0g.write(path, data)" in store,
      "non-Terminus routes keep the direct helper write")
check(store.count("try writeCacheData(out, log: log)") == 2,
      "both apply and restore use the shared cache writer")
check("write(String)" in store and "Could not write MobileGestalt:" in store,
      "write failures have a specific MobileGestalt error")
check("stageOrWrite" in store and "SamaeTerminusSetFileOwner" not in store,
      "the store delegates ownership handling to the shared backend")

check("grantPathIfNeeded(path)" in backend
      and "SamaeTerminusSetFileOwner(path, me, myGID, &ownerError)" in backend
      and "SamaeTerminusFileFlags" in backend,
      "the backend grants the exact path, clears flags and changes ownership only when needed")
check(backend.count("changed: ownershipChanged, result: failure") == 2,
      "both failed-write paths restore the original owner")
check("return ToolOperationResult(ok: false,\n            message: result.message + \" (original owner was not restored: \\(detail))\")" in backend,
      "a failed ownership restore is reported as a failure")

check("terminusPathGrantFailures" not in hotd0g,
      "a failed SystemGroup path grant is not cached for the process lifetime")
check("grantTerminusSystemGroupPath(path, writable: true)" in hotd0g
      and "SamaeTerminusGrantPath(target, &error)" in hotd0g,
      "writes retry the exact SystemGroup path extension")
check("grantTerminusSystemGroupPath(path, writable: false)" in hotd0g,
      "reads use the same read-only path extension")

project = text(ROOT / "project.yml")
check('MARKETING_VERSION: "3.9.13"' in project and 'CURRENT_PROJECT_VERSION: "48"' in project,
      "project version is 3.9.13 (48)")
changelog = text(ROOT / "CHANGELOG.md")
check("## 3.7.2 (" in changelog, "CHANGELOG has the 3.7.2 entry")
versions = json.loads(text(SRC / "Resources/changelog.json"))["versions"]
notes = next((v for v in versions if v["version"] == "3.7.2"), None)
check(notes["version"] == "3.7.2" and "Version **3.7.2 (23)**" in notes["notes"],
      "in-app release history has the 3.7.2 build")
check("Builds from 3.2.1 and earlier cannot write the MobileGestalt cache on Terminus" in notes["notes"],
      "in-app notes explain the older-build requirement")
brand = re.compile(r"\b(Cyanide|DarkSword|Facet)\b", re.I)
check(not brand.search(notes["notes"]), "in-app 3.7.2 notes carry no legacy vendor branding")

raise SystemExit(0 if ok else 1)
