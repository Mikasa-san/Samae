#!/usr/bin/env python3
"""JinSB 1.0.13 Terminus beta-build fixes.

This covers the GPL-3.0 Terminus-derived changes pulled into Samae's own
Terminus core. The separate native hook runtime and its tweaks are compiled
into the Samae app and covered by tests/samae-native.
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
layout = (SRC / "Access/Terminus/Engine/Sources/KASLR/kernel_layout.c").read_text(errors="ignore")
krw = (SRC / "Access/Terminus/Engine/Sources/KRW/krw.m").read_text(errors="ignore")
provenance = (SRC / "Access/Terminus/Engine/PROVENANCE.txt").read_text(errors="ignore")
doc = (ROOT / "docs/jinsb-review.md").read_text(errors="ignore")
notices = (ROOT / "THIRD_PARTY_NOTICES.md").read_text(errors="ignore")
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


# KASLR: direct-only beta functions start with pacibsp, and the beta host
# statistics block uses the umaddl signature.
check("instruction == 0xd503237fu" in layout
      and "offset - 4" in layout
      and "0xd503245fu" in layout,
      "the function-start scan accepts pacibsp without a preceding bti c")
check("KRWCodeWord(code, offset + 8) == 0x52800509u" in layout
      and "KRWCodeWord(code, offset + 12) == 0x9ba922e8u" in layout,
      "the host-statistics scan recognises the 27.0 beta umaddl pattern")
check("} else if (beta) {" in layout
      and "KRWADRPAdd(pc, KRWCodeWord(code, offset)," in layout
      and "KRWCodeWord(code, offset + 4), &cache) &&" in layout,
      "the beta pattern decodes its cache address from the right instruction pair")

# Beta 1/2 are known to take extra objects out of the forged context.
check('@[@"24A5355q", @"24A5370h"]' in krw
      and "iOS 27.0 beta 1 and beta 2 are not supported" in krw,
      "iOS 27.0 beta 1 and beta 2 are rejected before kernel work")
check(krw.index("24A5355q") < krw.index("KRWReadANECPUSubtype"),
      "the beta gate runs before ANE geometry reads")

# Scope and attribution.
check("JinSB 1.0.13" in provenance and "kernel_layout.c" in provenance
      and "24A5355q" in provenance,
      "provenance records the 1.0.13 Terminus beta fixes")
check("JinSB Terminus extensions" in notices and "1.0.13" in notices,
      "third-party notices cover the beta fixes as GPL-3.0")
check("1.0.13" in doc and "SamaeNativeKernel" in doc
      and "one Terminus" in doc and "native hook" in doc and "runtime" in doc,
      "the audit records the 1.0.13 review and the single-engine native runtime")
check(not (SRC / "Access/Terminus/Inject.m").exists()
      and not (SRC / "Access/Terminus/Hook.m").exists()
      and not (SRC / "Access/Terminus/Pump.m").exists(),
      "the native hook runtime stays out of Samae's Terminus core tree")

raise SystemExit(0 if ok else 1)
