#!/usr/bin/env python3
"""Hotspot TTL / Hop Limit: kernelcache-derived addresses and safe writes."""
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
TERM = ROOT / "Sources/Access/Terminus"
ENG = TERM / "Engine/Sources"
KASLR = ENG / "KASLR"
LAYOUT = (KASLR / "kernel_layout.c").read_text()
LAYOUT_H = (KASLR / "kernel_layout.h").read_text()
KRW = (ENG / "KRW/krw.m").read_text()
KRW_H = (ENG / "KRW/krw.h").read_text()
API = (ENG / "KRW/krw_api.m").read_text()
TARGET = (ENG / "KRW/target.m").read_text()
BACKEND_H = (TERM / "Kernel/terminus_backend.h").read_text()
BACKEND = (TERM / "Kernel/terminus_backend.m").read_text()
TWEAKS_H = (TERM / "SamaeTerminusTweaks.h").read_text()
TWEAKS = (TERM / "SamaeTerminusTweaks.m").read_text()
UI = (TERM / "UI/SamaeTerminusDeviceTweaksTool.swift").read_text()

ok = True
def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

check("uint64_t ipDefaultTTL;" in LAYOUT_H
      and "uint64_t ip6DefaultHopLimit;" in LAYOUT_H
      and "KRWFindSysctlGlobals" in LAYOUT
      and '"ttl"' in LAYOUT and '"hlim"' in LAYOUT
      and '"inet"' in LAYOUT and '"inet6"' in LAYOUT,
      "the resolver finds the IPv4 TTL and IPv6 Hop Limit sysctl globals")
check("KRWFindChainedSlotsForTarget" in LAYOUT
      and "initial != 64u" in LAYOUT
      and "matchingParents != 1" in LAYOUT,
      "the resolver verifies names, the initial value and unique parent chains")
check("if (KRWFindSysctlGlobals(" in LAYOUT
      and "layout->ipDefaultTTL = 0;" in LAYOUT
      and "layout->ip6DefaultHopLimit = 0;" in LAYOUT,
      "a missing or ambiguous sysctl lookup leaves the addresses zero")
check("haveBothSysctl != haveAnySysctl" in LAYOUT,
      "the layout validates both network globals or neither")
check("ipDefaultTTL" in KRW_H and "ip6DefaultHopLimit" in KRW_H
      and '@"ip_default_ttl"' in KRW and '@"ip6_default_hop_limit"' in KRW
      and '"schema": @5' in KRW,
      "the kernel layout cache stores the two addresses at schema 5")
check("info.ipDefaultTTL = ttl;" in API and "info.ip6DefaultHopLimit = hlim;" in API
      and "__builtin_add_overflow(ttl, gContext.slide" in API
      and "__builtin_add_overflow(hlim, gContext.slide" in API,
      "krw_info adds the slide to both addresses")
check("configured.ipDefaultTTL = layout->ipDefaultTTL;" in TARGET
      and "configured.ip6DefaultHopLimit = layout->ip6DefaultHopLimit;" in TARGET,
      "KRWTargetConfigure carries the addresses")
check("terminus_backend_ip_defttl_address" in BACKEND_H
      and "terminus_backend_ip6_defhlim_address" in BACKEND_H
      and "gTerminusHelperIPDefaultTTL" in BACKEND
      and "TerminusHelperOpNetworkSysctl" in BACKEND
      and "ipDefaultTTL" in BACKEND,
      "the backend exposes the addresses and the helper op")
info_start = BACKEND.index("typedef struct {\n    uint64_t kernelBase;")
info_end = BACKEND.index("} TerminusHelperInfo;", info_start)
check("TerminusHelperOpNetworkSysctl" in BACKEND
      and "ipDefaultTTL" not in BACKEND[info_start:info_end],
      "the helper protocol keeps its original Info layout")
check("SamaeTerminusHotspotTTLResolved" in TWEAKS_H
      and "SamaeTerminusApplyHotspotTTL" in TWEAKS_H
      and "ttl != target || hop != target" in TWEAKS
      and "terminus_backend_read(" in TWEAKS,
      "the C wrapper writes both globals and verifies both read-backs")
check("Hotspot TTL / Hop Limit" in UI and "Set Both to 63" in UI
      and "Restore Both to 64" in UI and "refreshHotspotTTL" in UI,
      "Device Tweaks exposes the manual tool")

fixture = pathlib.Path(__file__).with_name("sysctl_fixture.c")
with tempfile.TemporaryDirectory() as tmp:
    executable = pathlib.Path(tmp) / "sysctl_fixture"
    build = subprocess.run(["clang", "-std=c11", f"-I{KASLR}", str(fixture),
                            "-o", str(executable)], capture_output=True, text=True)
    check(build.returncode == 0, "the synthetic kernelcache fixture compiles")
    if build.returncode == 0:
        run = subprocess.run([str(executable)], capture_output=True, text=True)
        check(run.returncode == 0 and "sysctl lookup ok" in run.stdout,
              "the fixture proves name lookup, fixups, parent chains and ambiguity fail-closed")

sys.exit(0 if ok else 1)
