# Third run of ansi-test on EigenLisp Core, 2026-12-23

The third complete run of the test suite ansi-test on EigenLisp Core. It follows the [second run](../run-2026-12-23-2/README.md) and the work that the reasons of its failures led to: `with-standard-io-syntax`; the functions of conses, sequences, strings and characters with the lambda lists of the standard, and those that were missing; the functions of packages that were missing; `subtypep` beyond the names of classes; `fboundp` of macros; the classes of streams; and checked arguments of the functions of streams and hash tables.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `ab6d5ea`, sources and harness.
- **VLM:** virtual-lisp-machine at `f396bbc`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method), with a limit of 600 seconds for each kernel, the reason of each failure recorded, and the chapters run in two processes: *symbols* to *numbers* in one, *sequences* to *misc* in the other, from a copy of the same kernel and image. The harness wrote control characters in the reasons as `^@` to `^_` and `^?` itself.

In the process of the second half, a kernel of the chapter *printer* stopped after one test that ran out of time, outside any test, and the harness ended the chapter with 528 of its tests not run. The chapter *printer* was therefore run again alone, from the same copy of the kernel and image, and its row and list here are from that run. The harness now runs a chapter again when its kernel stops between tests, as long as the attempt recorded new results (common-lisp-core `a4e100d`).

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 985 | 160 | 0 | 0 |
| eval-and-compile | 318 | 271 | 47 | 0 | 0 |
| data-and-control-flow | 1427 | 1056 | 371 | 0 | 13 |
| iteration | 843 | 772 | 71 | 0 | 0 |
| objects | 862 | 577 | 285 | 0 | 9 |
| conditions | 673 | 611 | 62 | 0 | 1 |
| cons | 1882 | 1664 | 218 | 0 | 0 |
| arrays | 1356 | 1326 | 30 | 0 | 0 |
| hash-tables | 167 | 116 | 51 | 0 | 1 |
| packages | 489 | 427 | 59 | 3 | 13 |
| numbers | 1438 | 908 | 525 | 5 | 20 |
| sequences | 3287 | 3089 | 198 | 0 | 0 |
| structures | 1394 | 1254 | 140 | 0 | 0 |
| types-and-classes | 627 | 494 | 133 | 0 | 1 |
| strings | 509 | 387 | 122 | 0 | 1 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 147 | 67 | 1 | 0 |
| files | 87 | 37 | 50 | 0 | 0 |
| streams | 803 | 533 | 269 | 1 | 0 |
| printer | 740 | 394 | 340 | 6 | 31 |
| reader | 669 | 395 | 273 | 1 | 1 |
| system-construction | 77 | 25 | 52 | 0 | 0 |
| environment | 210 | 41 | 169 | 0 | 0 |
| misc | 740 | 553 | 187 | 0 | 0 |
| **total** | **20217** | **16306** | **3894** | **17** | **91** |

16306 of the 20217 tests that loaded passed: 80.7%. In the second run, 10885 of 20200 passed (53.9%); in the first, 7351 of 18701 (39.3%).

## Observations

1. **The reasons of the failures.** No single cause now accounts for more than 4.2% of the failures. The most frequent:

   | failures | reason |
   |---:|---|
   | 164 | the value `NIL` where another was expected |
   | 98 | `pprint-logical-block` is undefined; the pretty printer is not yet part of Core |
   | 88 | the value `(RESTART)`, from tests of restarts |
   | 84, 62, 38 | an unknown keyword argument (`:BAD`, `1`, `BAD`): calls with `:allow-other-keys t` are not yet accepted |
   | 83 | a `file-error` |
   | 68 | `float-radix` is undefined |
   | 66 | `short-float-epsilon` is unbound |
   | 55 | the value `(MACRO-FUNCTION)` |
   | 54, 46 | `rotatef` and `psetf` are undefined |
   | 42 | `make-concatenated-stream` is undefined |
   | 40 | `call-arguments-limit` is unbound |
   | 39 | an odd number of keyword arguments, `(:KEY)` |
   | 39, 39 | no method of `documentation` or of `change-class` applies |

2. **Faults of the kernel.** Four tests stopped the kernel with a fault (status 139): `DEFPACKAGE.7`, `DEFPACKAGE.11` and `DEFPACKAGE.12`, through `package-name` of an unknown package after `defpackage` had rejected the options `:shadowing-import-from` and `:size`; and `FILE-LENGTH.ERROR.3`, through `file-length` of an object that is not a stream. Both were corrected after the run (common-lisp-core `50fa0fd`). Two tests stopped the kernel with an unhandled trap (status 70) while printing: `PRINT.CONS.RANDOM.2` and `PRINT.ARRAY.CIRCLE.1`.
3. **Time.** Eleven tests did not end within 600 seconds (status 124): five in *numbers* (`PLUS.7`, `/.11`, `1-.8`, `ABS.5`, `RATIONALIZE.2`) and three in *printer* (`PRINT.SINGLE-FLOAT.1`, `PRINT.CHAR.8`, `PRINT.CONS.7`) compute or print thousands of random numbers, and are limited by the arithmetic of bignums in Core, on lists of digits; `PRINT.VECTOR.CIRCLE.1` prints a circular vector without `*print-circle*`; `SYNTAX.SHARP-BAR.9` reads a block comment; and `MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK` did not end in the earlier runs either.
4. **The printer and the readtable case.** The printer does not yet take the case of the current readtable into account when it prints symbols (CLHS 22.1.3.3.2): under the readtable case `:invert`, the symbol `FOO` is printed as `FOO` and read back as `|foo|`.
5. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
