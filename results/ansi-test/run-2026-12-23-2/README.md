# Second run of ansi-test on EigenLisp Core, 2026-12-23

The second complete run of the test suite ansi-test on EigenLisp Core. It follows the [first run](../run-2026-12-23/README.md), whose support files did not load completely, and the work it led to, in which they were made to load: complex numbers and the irrational and transcendental functions; arrays of any rank, bit vectors, fill pointers, and displaced and adjustable arrays; the reader through readtables; `define-method-combination` and `find-method`; `random` and random states; the classes of methods, pathnames, random states and classes; and the report of an undefined function by its name.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the first run.
- **EigenLisp Core:** common-lisp-core at `c951b01`, sources and harness.
- **VLM:** virtual-lisp-machine at `a8a5a62`; **Metamachine:** metamachine at `31698e6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [first run](../run-2026-12-23/README.md#method), items 1 to 4, with a limit of 600 seconds for each kernel and an `abort` restart for each test, except as follows.

1. **The support files.** Every form of the support files loaded; `suite-load-failures.txt` is empty.
2. **Reasons.** The harness records with each test that failed the values that RT reports that it returned, or the condition that ended it, on one line. The lists of this directory give them after the word `fail`. Control characters in them, which tests print raw, were rewritten after the run as `^@` to `^_` and `^?`, as the harness now does itself (common-lisp-core `f532def`).
3. **Two processes.** The chapters *symbols* to *sequences* ran in one process; the chapters *structures* to *misc* ran in a second process, concurrently, from a copy of the same kernel and image. `summary.txt` was assembled from the logs of the two processes.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 933 | 207 | 5 | 0 |
| eval-and-compile | 318 | 243 | 75 | 0 | 0 |
| data-and-control-flow | 1427 | 890 | 537 | 0 | 13 |
| iteration | 843 | 753 | 90 | 0 | 0 |
| objects | 856 | 524 | 328 | 4 | 10 |
| conditions | 673 | 471 | 202 | 0 | 1 |
| cons | 1882 | 588 | 1294 | 0 | 0 |
| arrays | 1356 | 1082 | 274 | 0 | 0 |
| hash-tables | 167 | 92 | 74 | 1 | 1 |
| packages | 489 | 83 | 406 | 0 | 13 |
| numbers | 1438 | 733 | 701 | 4 | 20 |
| sequences | 3287 | 1614 | 1673 | 0 | 0 |
| structures | 1394 | 861 | 533 | 0 | 0 |
| types-and-classes | 627 | 295 | 332 | 0 | 1 |
| strings | 509 | 237 | 272 | 0 | 1 |
| characters | 259 | 122 | 137 | 0 | 0 |
| pathnames | 215 | 119 | 95 | 1 | 0 |
| files | 87 | 21 | 66 | 0 | 0 |
| streams | 799 | 329 | 465 | 5 | 4 |
| printer | 740 | 238 | 499 | 3 | 31 |
| reader | 662 | 71 | 591 | 0 | 2 |
| system-construction | 77 | 20 | 57 | 0 | 0 |
| environment | 210 | 28 | 182 | 0 | 0 |
| misc | 740 | 538 | 202 | 0 | 0 |
| **total** | **20200** | **10885** | **9292** | **23** | **97** |

10885 of the 20200 tests that loaded passed: 53.9%. In the first run, 7351 of 18701 passed (39.3%), and 1488 forms did not load.

The files of this directory:

- `summary.txt`, the table above;
- one file for each chapter, listing each test that failed, with its reason, or stopped, and each form that did not load, with its error;
- `suite-load-failures.txt`, the forms of the support files that did not load: none.

## Observations

1. **The reasons of the failures.** The most frequent, over all chapters:

   | failures | reason |
   |---:|---|
   | 2557 | `with-standard-io-syntax` is undefined |
   | 343 | the values `NIL NIL`: by the names of the tests, 285 of them test `subtypep` or relations between types through it, which in Core determines a relation only between types that name classes |
   | 250 | `delete-package` is undefined |
   | 193 | a class object as a type specifier is not accepted |
   | 163 | the type `file-stream` is unknown |
   | 156 | the keyword argument `:test-not` is not accepted |
   | 145 to 90 | `nsubstitute`, `complement`, `substitute-if`, `substitute-if-not`, `nsubstitute-if-not`, `nsubstitute-if`, `count-if-not` and `find-if-not` are undefined; the keyword argument `:from-end` is not accepted |

   A failure is counted once, with the first cause that ended it; a test whose first cause is removed can fail for another.
2. **Faults of the kernel.** Fifteen tests stopped the kernel with a fault (status 139): functions of Core passed arguments of the wrong type to unchecked primitives of the VLM, in `symbol-plist`, `get` and `(setf symbol-function)` (5), `slot-value`, `slot-boundp` and `slot-makunbound` (4), `hash-table-test` (1), and `input-stream-p`, `output-stream-p`, `open-stream-p`, `stream-element-type` and `read-byte` (5). The faults in the functions on symbols and slots were corrected after the run (common-lisp-core `03fe4e1`); the others remain. One file, `objects/class-name.lsp`, stopped the kernel while it was loaded (status 70), and was skipped.
3. **Time.** Eight tests did not end within 600 seconds (status 124). Four, in *numbers* (`MINUS.8`, `1+.8`, `ABS.5`, `NUMERATOR-DENOMINATOR.2`), compute thousands of ratios of random integers of 200 bits; in the first run they failed at once, since `random` was undefined. The arithmetic of bignums in Core, on lists of digits, is too slow for them. Three, in *printer* (`PRINT.SYMBOL.RANDOM.1`, `PRINT.CONS.7`, `PRINT.CONS.RANDOM.2`), print and read back random objects. One, in *pathnames* (`MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK`), did not end in the first run either.
4. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
