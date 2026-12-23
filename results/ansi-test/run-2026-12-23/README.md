# First run of ansi-test on EigenLisp Core, 2026-12-23

The first complete run of the test suite ansi-test on EigenLisp Core. It follows the [survey](../survey-2026-12-23.md) and the work it led to: `*read-suppress*`, `proclaim` and `declaim`, `defstruct`, the extended `loop`, ratios, sequence types in `coerce`, `compile-file` with binary FASL files, and wild directories.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06).
- **EigenLisp Core:** common-lisp-core at `8b964b8` for the sources of Core; the harness at `78a250d` for the chapters *symbols* to *streams*, and with the change of `b4908cb` (an `abort` restart for each test) for *reader* to *misc* and for the second run of *conditions*; the chapter *printer* was restarted after a test that ran out of time, and its later attempts had the change (see Method, item 5). The change can only let more tests run; no test that ran without it would behave differently.
- **VLM:** virtual-lisp-machine at `5734170`; **Metamachine:** metamachine at `6fd3708`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The harness is in common-lisp-core, `test/ansi-test/`.

1. Core cannot yet load every file of ansi-test. The harness therefore loads the files one form at a time: a form that cannot be read or evaluated is recorded and skipped, and after a reader error reading resumes at the next form that begins a line. The forms so skipped are counted as *unloaded*; most are tests.
2. The support files (`rt.lsp`, `universe.lsp`, `ansi-aux.lsp` and the others that `init.lsp` loads) are loaded once, and Core is saved as an image from which each chapter starts.
3. Each chapter of `gclload2.lsp` runs in a kernel of its own, with a limit of 600 seconds. Each test is run by RT's `do-entry`, evaluated, not compiled (RT's default), with an `abort` restart of its own.
4. When the kernel stops during a test, by a fault or by the limit, the test is counted as *stopped*, and the chapter is run again from the test after it.
5. In the full run, a test of the chapter *conditions*, `ABORT.5`, invoked the `abort` restart of the read-eval-print loop and ended the chapter early, leaving 26 tests not run. The harness then gave each test its own `abort` restart, and the chapter was run again; its row below is from that run.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 924 | 221 | 0 | 0 |
| eval-and-compile | 312 | 212 | 100 | 0 | 6 |
| data-and-control-flow | 1402 | 797 | 605 | 0 | 39 |
| iteration | 829 | 694 | 135 | 0 | 14 |
| objects | 837 | 382 | 455 | 0 | 36 |
| conditions | 673 | 471 | 202 | 0 | 1 |
| cons | 1882 | 552 | 1330 | 0 | 0 |
| arrays | 745 | 162 | 581 | 2 | 580 |
| hash-tables | 161 | 79 | 82 | 0 | 7 |
| packages | 489 | 63 | 426 | 0 | 13 |
| numbers | 1375 | 269 | 1106 | 0 | 87 |
| sequences | 2736 | 833 | 1901 | 2 | 557 |
| structures | 1291 | 669 | 622 | 0 | 6 |
| types-and-classes | 613 | 246 | 367 | 0 | 15 |
| strings | 509 | 70 | 439 | 0 | 1 |
| characters | 259 | 113 | 146 | 0 | 0 |
| pathnames | 215 | 94 | 120 | 1 | 0 |
| files | 87 | 15 | 72 | 0 | 0 |
| streams | 786 | 157 | 629 | 0 | 17 |
| printer | 716 | 8 | 707 | 1 | 56 |
| reader | 647 | 30 | 617 | 0 | 17 |
| system-construction | 77 | 16 | 61 | 0 | 0 |
| environment | 210 | 27 | 183 | 0 | 0 |
| misc | 705 | 468 | 237 | 0 | 36 |
| **total** | **18701** | **7351** | **11344** | **6** | **1488** |

7351 of the 18701 tests that loaded passed: 39.3%. The 1488 forms that did not load are in addition to these.

The files of this directory:

- `summary.txt`, the table above as the harness writes it;
- one file for each chapter, listing each test that failed or stopped, and each form that did not load, with its error;
- `suite-load-failures.txt`, the forms of the support files that did not load.

## Observations

1. **The universe of objects.** `universe.lsp` builds `*universe*`, the objects that many tests iterate over. It stops at the syntax `#C` of complex numbers, and the variables after it, `*universe*` and `*mini-universe*` among them, are not defined; every test that uses them fails. Complex numbers, bit vectors (`#*`), displaced arrays, `(setf subseq)`, `array-rank-limit`, readtables, `define-method-combination` and the classes `random-state` and `pathname` are what the support files lack.
2. **Faults of the kernel.** Four tests (`ARRAY-TOTAL-SIZE.ERROR.4` and `.5`, `SORT.ERROR.10`, `STABLE-SORT.ERROR.10`) stopped the kernel with a fault (status 139): functions of Core pass arguments of the wrong type to unchecked primitives of the VLM. The standard requires a `type-error`. The same fault in `fmakunbound`, `symbol-name`, `boundp` and the other functions on symbols was corrected during this work.
3. **Time.** Two tests (`MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK`, `PRINT.VECTOR.CIRCLE.1`) did not end within 600 seconds; the second prints a circular vector without `*print-circle*` support.
4. **Undefined functions.** Core reports a call of an undefined function as an error naming `NIL`, not the function: the VLM reads the function cell of the symbol, and the trap receives the empty cell. The names in the lists of this directory are affected accordingly.
5. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard. Such tests will be recorded here, with the passage of the standard that the implementation follows.
