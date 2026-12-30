# Benchmarks of EigenLisp Core

This directory records the speed of EigenLisp Core on its benchmark workloads, with native code and with bytecode only, so that each change to the compiler, the VLM and the Metamachine can be judged by measurement (see [Decisions](../../plan/02-decisions.md), 2.23).

## Workloads

The workloads are in [`bench/workloads.lisp`](https://github.com/EigenLisp/common-lisp-core/blob/main/bench/workloads.lisp) of common-lisp-core:

| Workload | Work |
|---|---|
| `bit-ior` | `bit-ior` of 200 pairs of random bit vectors, each result checked with `every` |
| `bignum-abs` | `abs` of 30 random ratios of integers of about 210 bits |
| `format-f` | `~F` under 300 padding characters, given in the control string and as a parameter |
| `calls` | the 25th Fibonacci number, by about 250,000 doubly recursive calls |

## Method

1. Build Core with `sbcl --script test/run.lisp` from the root of common-lisp-core, beside the repositories metamachine and virtual-lisp-machine. For bytecode only, set the environment variable `EIGL_CODE` to `bytecode`; Core's own functions then run bytecode too, as on the hosts that permit no native code.
2. Run `build/eigenlisp build/core.image < bench/workloads.lisp`. Each workload runs three times, from the same fixed random state, and the least real time is printed, in seconds.
3. To find where the time goes, run one workload under `valgrind --tool=callgrind`, with the kernel assembled with `as -g` so that the costs are attributed to the routines and instructions of the kernel.

## Results

Times in seconds; the ratio is bytecode time divided by native time.

### 2026-12-29

Metamachine `ddec162`, VLM `ab51d2f`, common-lisp-core `c69e8c0`; SBCL 2.2.9 as the host of the Metamachine. A shared virtual machine with two processors of an Intel Xeon at 2.10 GHz, under Linux 6.18; its timings vary by several percent from run to run.

| Workload | Native | Bytecode | Ratio |
|---|---|---|---|
| `bit-ior` | 2.66 | 3.81 | 1.43 |
| `bignum-abs` | 1.79 | 2.87 | 1.60 |
| `format-f` | 2.46 | 3.68 | 1.49 |
| `calls` | 0.32 | 0.44 | 1.37 |

Native code is still made by copying the interpreter's code for each instruction (decision 2.22, item 6), so it differs from bytecode mainly by the absence of decoding and dispatch.

Profile of `bit-ior` with bytecode only, 10.3 billion instructions under callgrind: the call path takes about half the time (`enter-function` 9.6%, `return-from-function` 9.4%, the instruction `call` 8.9%, `allocate-locals` 8.0%, `code-bytes` 6.5%, `check-arguments` 5.7%, `move-to-caller-frame` 2.7%, `native-entry` 2.3%). The accesses to locals and arguments take another 15%.

### 2026-12-29, inline call path

The same machine and Core, with the routines of the call path inline: Metamachine `0c56255` (metamachine #9) and VLM `a85d94f` (virtual-lisp-machine #12).

| Workload | Native | Bytecode | Ratio |
|---|---|---|---|
| `bit-ior` | 2.73 | 3.13 | 1.15 |
| `bignum-abs` | 1.84 | 2.30 | 1.25 |
| `format-f` | 2.51 | 2.94 | 1.17 |
| `calls` | 0.31 | 0.34 | 1.10 |

Bytecode is 18% to 23% faster than in the previous measurement. Native code, which already made its calls inline (virtual-lisp-machine #11), is unchanged within the variation of the machine.

Profile of `bit-ior` with bytecode only: 8.5 billion instructions, down from 10.3 billion. The instructions `call`, `return-single` and `tail-call` take 32% of the time, `allocate-locals` 9.6% and `check-arguments` 6.9%. The accesses to locals and arguments, `symbol-function` and `push-constant` take another 28%.

### 2026-12-30, optimizing compiler

The same machine, with native code: Metamachine `0c56255`, VLM `a85d94f`, and common-lisp-core at `2e94b6f` (common-lisp-core #31, before its fixes), built twice: once with the optimizing compiler of the first step of [phase 3](../../plan/phases/3-compiler-optimizations.md), which compiles Core again and the workloads, and once with `EIGL_COMPILER` set to `current`, the compiler of the boot.

| Workload | Optimizing | Current | Change |
|---|---|---|---|
| `bit-ior` | 3.10 | 2.67 | +16% |
| `bignum-abs` | 1.98 | 1.76 | +12% |
| `format-f` | 2.79 | 2.34 | +19% |
| `calls` | 0.374 | 0.309 | +21% |

The first step makes no attempt at speed ([compiler IR, draft 1](../../specification/compiler-ir-v0.md), section 4): every value used more than once has a local of its own, parameters are copied into locals, and constants used more than once are kept in locals instead of being pushed again.

### 2026-12-30, prototypes of the bytecode back end

The same machine, with native code, Metamachine `0c56255` and VLM `a85d94f`. Each image is common-lisp-core at `f7dc73c` (common-lisp-core #31), built with a prototype of the optimizing compiler's bytecode back end that is not part of any repository, with one or more of three changes turned on:

- **A, rematerialization:** a value made by `constant` or `global-function` is made again at each use, instead of being kept in a local (wrong for `global-function`, as the next section says);
- **B, parameters in place:** a required parameter is read from the arguments at each use, instead of being copied into a local at the entry;
- **C, reuse of locals:** the locals of the frame are given out by the liveness of the values, so that values whose lives do not overlap share a local; a value live into the landing block of a frame keeps its local throughout.

The first row is the compiler of the boot (`EIGL_COMPILER` set to `current`), and the others are relative to it.

| Image | `bit-ior` | `bignum-abs` | `format-f` | `calls` |
|---|---|---|---|---|
| Compiler of the boot | 2.43 | 1.62 | 2.16 | 0.276 |
| Optimizing compiler, as merged | +16% | +13% | +17% | +20% |
| A | +7% | +5% | +9% | +8% |
| B | +7% | +6% | +6% | +6% |
| C | +4% | +7% | +7% | +2% |
| A and B | +1% | −1% | +2% | 0% |
| A, B and C | −3% | −3% | −2% | −3% |

Every image passed the tests of Core (941), except that with C, which failed one: `WEAK-POINTERS` expects an object referred to only by a variable that is not used again to survive a collection, and with C the local of that variable is given to another value before the collection. C shortens the lives of objects to the liveness of the variables that refer to them, where the compiler of the boot keeps every variable's local until its function returns. The differences between the images of A and B are within the variation of the machine.

### 2026-12-30, constants propagated and parameters in place

The same machine and the same Metamachine and VLM. Relative to the compiler of the boot in the table above, the least of three runs:

| Image | `bit-ior` | `bignum-abs` | `format-f` | `calls` |
|---|---|---|---|---|
| common-lisp-core `4da38a7`: A and B in the bytecode back end (withdrawn) | −1% | −3% | 0% | 0% |
| common-lisp-core `289c4a5`: constants propagated on the SSA form, and B | 0% | +1% | +2% | +1% |

A, as prototyped and as first committed, was wrong: it made a value of `global-function` again at each use, so that a function read by `function` before its name was redefined became the new definition at its later uses. Core's tests did not catch it. In `289c4a5`, the propagation of constants is a pass on the SSA form, which every back end receives, and covers `constant` only (compiler-ir-v0, section 3.5); B remains in the bytecode back end, as its assignment of storage. The second image passed the tests of Core (944), among them one of redefinition after `function`. Its differences from the compiler of the boot are within about the variation between runs on this machine, up to 3%; the compiler of the boot was not timed again on the same day. C waits on the decision about the lives of variables ([plan, phase 3, section 2, item 3](../../plan/phases/3-compiler-optimizations.md)).

### 2026-12-30, both compilers on the same day

The same machine, with native code, Metamachine `40dc5b8` and VLM `c14b16e`, whose code is that of `0c56255` and `a85d94f`. Both images are common-lisp-core `486387a` (common-lisp-core #31), version 0.19.0: one built with `EIGL_COMPILER` set to `current`, the other with the optimizing compiler on, as by default. The two were run alternately, five times each, on a machine with nothing else running; the table gives the least of the five runs in seconds, and the spread of the five, from the least to the greatest, as a percentage of the least.

| Image | `bit-ior` | `bignum-abs` | `format-f` | `calls` |
|---|---|---|---|---|
| Compiler of the boot | 2.444 (4.5%) | 0.212 (10.1%) | 1.463 (6.6%) | 0.287 (3.6%) |
| Optimizing compiler | 2.480 (4.7%) | 0.210 (7.4%) | 1.520 (5.6%) | 0.271 (8.2%) |
| Difference of the least | +1.5% | −0.8% | +3.9% | −5.6% |

The differences between the two compilers are within the spread of the runs of either, so neither is faster on these workloads. Both images are faster than in the tables above, by changes to Core outside the compiler that #31 makes: the division of bignums by Knuth's Algorithm D in place of bit by bit, in `bignum-abs`, about 7.6 times faster than the 1.62 seconds of the morning's figures; and the test of the shortest decimal of a float without reading each candidate back, in `format-f`, about a third faster than the morning's 2.16 seconds. The spreads, of up to 10%, are larger than the differences that single optimizations are expected to make: a comparison of one optimization should time both images on the same day, alternately, more times than five.

### Earlier native timings

Before this record, three of the workloads were timed natively in single runs, by an earlier form of the program, as the stages of the backend were built. The figures show the effect of each stage; they are not comparable to the table above, which takes the least of three runs.

| Stage | `bit-ior` | `bignum-abs` | `format-f` |
|---|---|---|---|
| Bytecode, the comparison figure of stage 4 (its configuration was not recorded) | 4.72 | 3.23 | 4.52 |
| Native code by the kernel's entry (VLM #10) | 4.35 | 2.74 | 3.98 |
| Direct native calls (VLM #11) | 3.96 | 2.50 | 3.68 |
| Leaner generated code (Metamachine #8) | 2.59 | 1.52 | 2.32 |
