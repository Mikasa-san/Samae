# Cylinder recorder benchmark

`run.sh` compiles Samae's real `SamaeTerminusCylinderRecorder.m`, its built-in
effects and the vendored Lua runtime for a booted iOS Simulator and records all
71 effects. It never installs on or runs against a physical device.

```sh
# Boot an iOS 27 Simulator, then:
tools/cylinder-bench/run.sh

# Or select a specific Simulator:
SIM_DEVICE=<simulator-uuid> tools/cylinder-bench/run.sh

# Compare sampling settings:
CYL_CFLAGS='-DCYL_STEPS=1024 -DCYL_TOLERANCE=0.3' tools/cylinder-bench/run.sh
```

The harness uses a 393×760 page, a 393×852 screen, a 4×6 icon grid and 24
64-point icon frames. It first checks that a cached recording has identical
keyframes, that the returned animations are distinct objects, and that changing
one caller's result does not alter later cache hits. The 71-effect timing loop
records every effect once after those checks; `Cylinder` and `Cube` may
therefore be cache hits. Compare totals on the same Simulator rather than
treating them as a pure cold-start measurement.

Measured on the iPhone 18 Pro Simulator with iOS 27.3 (recording only; the
SpringBoard install is not timed):

| Recorder defaults | All 71 effects | Average keyframes |
| --- | ---: | ---: |
| 1024 steps / 0.3 pt | 1.296 s | 720.5 |
| 512 steps / 0.5 pt | 0.666 s | 617.3 |

A cache hit for `Cylinder` fell from about 13.7 ms to 0.07 ms on the same
Simulator. Host timing varies; compare two builds with the same command and
Simulator.

The benchmark harness is GPL-3.0-only, matching Samae.
