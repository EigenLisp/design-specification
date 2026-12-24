# Fourth run of ansi-test on EigenLisp Core, 2026-12-23

The fourth complete run of the test suite ansi-test on EigenLisp Core. It follows the [third run](../run-2026-12-23-3/README.md) and round 4 of the work of plan decision 2.9, the long tail of its failures: `program-error` for mismatched arguments and keywords; the logical and byte functions on all integers; the functions and constants of floats; the limits of the implementation; `defsetf`, `define-setf-expander`, `define-modify-macro`, `psetf`, `shiftf` and `rotatef`; broadcast, concatenated, echo and synonym streams; the printing of symbols under the readtable case and `*print-case*`; documentation strings, `documentation`, compiler macros and `compute-applicable-methods`; `time`; the exact comparison of floats with rationals; and the reading of subnormal doubles.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `054dccf`, sources and harness; the harness at `72a77f4` for the last five chapters (see Method).
- **VLM:** virtual-lisp-machine at `f396bbc`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method): a limit of 600 seconds for each kernel, the reason of each failure recorded, and the chapters run in two processes, *symbols* to *numbers* in one and *sequences* to *misc* in the other, from a copy of the same kernel and image.

During the chapter *printer*, the process of the second half ended with an error of the harness itself: a test printed a code point that is not a character of UTF-8 (a surrogate), and the harness could not decode the output of the kernel. The harness now decodes such output with a replacement character (common-lisp-core `72a77f4`), and the chapters *printer*, *reader*, *system-construction*, *environment* and *misc* were run again in a third process, from the same copy of the kernel and image. Their rows and lists here are from that process.

An earlier attempt at this run, from common-lisp-core `d4a8ab1`, was stopped in its chapters *numbers* and *printer* and is not recorded. Tests newly able to run there exposed three faults, corrected before this run: a float was compared with a rational as two floats, so that `(< most-positive-double-float (+ 5 (ceiling (rational most-positive-double-float))))` was false (`8923834`); the reader converted decimals below the least normal double to unrelated doubles; and the printer, which reads its candidate digits back, could not print `least-positive-double-float` (`054dccf`).

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 978 | 167 | 0 | 0 |
| eval-and-compile | 318 | 280 | 38 | 0 | 0 |
| data-and-control-flow | 1428 | 1205 | 223 | 0 | 1 |
| iteration | 843 | 773 | 70 | 0 | 0 |
| objects | 862 | 622 | 240 | 0 | 9 |
| conditions | 673 | 612 | 61 | 0 | 1 |
| cons | 1882 | 1787 | 95 | 0 | 0 |
| arrays | 1356 | 1340 | 14 | 2 | 0 |
| hash-tables | 167 | 118 | 49 | 0 | 1 |
| packages | 493 | 447 | 46 | 0 | 7 |
| numbers | 1438 | 1374 | 55 | 9 | 8 |
| sequences | 3287 | 3207 | 80 | 0 | 0 |
| structures | 1394 | 1271 | 123 | 0 | 0 |
| types-and-classes | 627 | 498 | 129 | 0 | 1 |
| strings | 509 | 456 | 53 | 0 | 1 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 150 | 64 | 1 | 0 |
| files | 87 | 38 | 49 | 0 | 0 |
| streams | 803 | 638 | 165 | 0 | 0 |
| printer | 740 | 433 | 300 | 7 | 31 |
| reader | 669 | 401 | 267 | 1 | 1 |
| system-construction | 77 | 26 | 51 | 0 | 0 |
| environment | 210 | 108 | 102 | 0 | 0 |
| misc | 740 | 699 | 41 | 0 | 0 |
| **total** | **20222** | **17705** | **2497** | **20** | **61** |

17705 of the 20222 tests that loaded passed: 87.6%. In the third run, 16306 of 20217 passed (80.7%); in the second, 10885 of 20200 (53.9%); in the first, 7351 of 18701 (39.3%).

## Observations

1. **A correction to the third run.** Its README attributed 184 failures to calls with `:allow-other-keys t` not being accepted. That was wrong: Core accepted them. The tests expected a `program-error` for an unknown keyword, and Core signalled a `simple-error`. Core now signals a `simple-program-error` for mismatched arguments and keywords (common-lisp-core `5175dd9`).
2. **Tests that failed now and not in the third run.** Seventeen. Eight in *symbols* (`SYMBOL-PSETF`, `SYMBOL-DEFSETF` and others), whose macros are new: see observation 3. Four in *numbers* and one in *streams* (`MINUSP.ERROR.4`, `PLUSP.ERROR.4`, `ZEROP.ERROR.4`, `SQRT.ERROR.3`, `READ-SEQUENCE.ERROR.9`): the new comparison of floats with rationals signalled its type error with the wrong datum for an argument that is not a real; corrected after the run (`2a84164`). Two in *packages* (`DO-SYMBOLS.4`, `DO-SYMBOLS.5`): `do-symbols` gave inherited symbols that a present symbol shadows, which the tests now reach; corrected after the run (`2a84164`). And two in *numbers* that stopped for time (`>=.8`, `BIGNUM.FLOAT.COMPARE.6B`): see observation 5.
3. **Standard symbols as property indicators.** 122 failures (`(MACRO-FUNCTION)`, `(MACRO-FUNCTION MACRO-FUNCTION)` and `(SPECIAL)`) come from one cause: Core keeps macro functions and special proclamations on the property lists of symbols, under the indicators `macro-function` and `special`, which are external symbols of `COMMON-LISP`. A conforming program may use those indicators itself, so ansi-test checks that the property lists of the standard symbols hold none of them (CLHS 11.1.2.1.2).
4. **The reasons of the failures.** After the cause of observation 3, the most frequent:

   | failures | reason |
   |---:|---|
   | 188 | the pretty printer is not yet part of Core (`pprint-logical-block` 98, `pprint-tabular` 30, `copy-pprint-dispatch` 23, `pprint-fill` 20, `pprint-linear` 17) |
   | 171 | the value `NIL` where another was expected |
   | 88 | the value `(RESTART)`, from tests of restarts |
   | 83 | a `file-error` |
   | 51 | a `program-error` where another value was expected |
   | 31 | no method of `change-class` applies |
   | 30 | "Not a sequence: 0" |
   | 21 | `with-condition-restarts` is undefined |
   | 19 | `logical-pathname` is undefined |

5. **Time and faults.** Seventeen tests did not end within the 600 seconds of their kernel (status 124). Most compute or print thousands of random numbers: `BIT-EQV.RANDOM.1` and `BIT-ORC1.RANDOM.1`, which failed at once in the third run because `logeqv` and `logorc1` were undefined; nine in *numbers*; and four in *printer*. A random integer costs roughly 0.2 ms in Core, and the 600 seconds are those of a kernel, which runs many tests before the slow one. `PRINT.VECTOR.CIRCLE.1` prints a circular vector without `*print-circle*`, and `MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK` did not end in the earlier runs either. Three tests stopped the kernel with an unhandled trap (status 70): `PRINT.CONS.RANDOM.2` and `PRINT.ARRAY.CIRCLE.1`, as in the third run, and `SYNTAX.SHARP-BAR.9`, which ran out of time in the third run.
6. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
