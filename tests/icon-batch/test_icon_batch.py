#!/usr/bin/env python3
"""Samae 3.9.2: system app icons and resilient Icon Themes batches."""
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
icons = SRC / "Core"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(path):
    return pathlib.Path(path).read_text(errors="ignore")


# ---------------------------------------------------------------------------
# Non-removable system apps live directly in /Applications.
# ---------------------------------------------------------------------------
car = text(icons / "SamaeTerminusCarIcon.m")
helper = car[car.index("static NSArray<NSString *> *CarIconContainerRoots"):
             car.index("// MARK: - 取 app 当前图标")]
check('@"/private/var/containers/Bundle/Application"' in helper
      and '@"/var/containers/Bundle/Application"' in helper
      and '@"/Applications"' in helper and '@"/System/Applications"' in helper,
      "app bundle roots include the user containers and both system app folders")
check(helper.index('"/private/var/containers/Bundle/Application"')
      < helper.index('"/Applications"'),
      "an installed container copy wins over a system app with the same bundle id")
check('if ([entry hasSuffix:@".app"])' in helper
      and '[base stringByAppendingPathComponent:inner]' in helper,
      "bundle enumeration handles both direct .app entries and UUID containers")
for fn, next_marker in [
    ("static NSString *SamaeTerminusAppBundleDir", "UIImage *SamaeTerminusCarIconAppIcon"),
    ("NSString *SamaeTerminusAppBundlePath", "// MARK: - 定位 app 的 Assets.car"),
    ("NSString *SamaeTerminusCarIconLocate", "// MARK: - 读 rendition 概况"),
]:
    body = car[car.index(fn):car.index(next_marker)]
    check("CarIconApplicationRoots()" in body and "CarIconApplicationBundles(" in body,
          fn.split("(")[0].split("* ")[-1] + " resolves apps from the full root list")
backend = text(SRC / "Access/Terminus/SamaeTerminusFileBackend.swift")
sealed = backend[backend.index("static func isSealedSystemPath"):backend.index("@discardableResult\n    static func setOwner")]
check('"/Applications/"' in sealed and '"/System/"' in sealed,
      "/Applications is treated as a sealed system volume for the in-place writer")

# ---------------------------------------------------------------------------
# A single unsupported app must not abort the rest of the batch.
# ---------------------------------------------------------------------------
store = text(icons / "IconThemeStore.swift")
batch = store[store.index("func applyBatch"):store.index("func restore(_ record: ThemedIconRecord) async")]
check("var failures: [String] = []" in batch
      and "for (index, icon) in targets.enumerated()" in batch
      and "failures.append(message)" in batch
      and "if completed == 0, IconThemeStore.isGlobalAccessFailure(error) {" in batch
      and batch.count("break") == 1,
      "the batch continues after a per-icon failure; only a global helper failure stops it")
check("busyTitle" in batch and "\\(index + 1)/\\(targets.count)" in batch,
      "the progress counter uses the target index and stays accurate after a failure")
check("if failures.isEmpty {" in batch
      and 'alertMessage = "\\(completed)/\\(targets.count) · " + failures.joined(separator: "\\n")' in batch,
      "the final alert reports the applied count and every failed icon")
check("offerRespring = completed > 0" in batch,
      "a partial batch still offers the respring action for the icons that changed")

# ---------------------------------------------------------------------------
# The error details from the CoreUI icon engine are in English now.
# ---------------------------------------------------------------------------
for name in ("SamaeTerminusCarIcon.m", "SamaeTerminusCarIconWriter.m"):
    source = text(icons / name)
    chinese_literals = []
    for line in source.splitlines():
        if line.lstrip().startswith("//"):
            continue
        if '@"' in line and re.search(r"[\u4e00-\u9fff]", line):
            chinese_literals.append(line.strip())
    check(not chinese_literals,
          name + " has no Chinese user-facing string literals left")
engine = text(icons / "SamaeTerminusCarIcon.m") + text(icons / "SamaeTerminusCarIconWriter.m")
check("No installed app with bundle ID %@ was found." in engine
      and "The app has no Assets.car (its icon may be a loose PNG)." in engine
      and "CoreUI is unavailable." in engine,
      "the icon engine reports failures in English")

raise SystemExit(0 if ok else 1)
