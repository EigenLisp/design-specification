# Tenth run of ansi-test on EigenLisp Core, 2026-12-26

The tenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [ninth run](../run-2026-12-25-9/README.md) and round 11 of the work of plan decision 2.9, the most frequent failures of the ninth run:

- a non-designator for a string signals `type-error`;
- the local functions of `flet` and `labels` have implicit blocks;
- declarations in the bodies of `with-open-stream`, `with-open-file`, `with-input-from-string`, `with-output-to-string` and the clauses of `handler-case`;
- `~B`, `~O` and `~X` print a non-integer in their radix; `~{~}` takes a function made by `formatter`;
- unnamed variables in arithmetic `for` clauses of `loop`;
- `(:conc-name nil)` names the accessors of a structure by its slot names;
- `defclass`, `defgeneric` and `defpackage` signal `program-error` for the forms the standard forbids; `make-package` signals `package-error` for a name in use, and `defpackage` a correctable one for a symbol it cannot import;
- the lambda lists of methods are checked for congruence (CLHS 7.6.4), and the keyword arguments of calls of generic functions (CLHS 7.6.5); `defgeneric` removes the methods of the `:method` options of its earlier form;
- `defpackage` applies its options in the order of the standard, and the documentation of a package belongs to the package object;
- `(setf macro-function)`; `read-byte` and `write-byte` on concatenated, echo and broadcast streams; calling an object that is not a function signals `type-error`; `make-sequence` of a bit vector.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `d80a01d`, sources and harness.
- **VLM:** virtual-lisp-machine at `0d649ac`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [eighth run](../run-2026-12-25-8/README.md#method), with the sandbox of the harness kept across the chapters of a run, as in the rerun that the [ninth run](../run-2026-12-25-9/README.md) reports.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1127 | 18 | 0 | 0 |
| eval-and-compile | 318 | 301 | 17 | 0 | 0 |
| data-and-control-flow | 1428 | 1356 | 72 | 0 | 0 |
| iteration | 843 | 781 | 62 | 0 | 0 |
| objects | 862 | 812 | 50 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1822 | 60 | 0 | 0 |
| arrays | 1356 | 1345 | 9 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 480 | 20 | 0 | 0 |
| numbers | 1444 | 1385 | 48 | 11 | 0 |
| sequences | 3287 | 3229 | 58 | 0 | 0 |
| structures | 1394 | 1377 | 17 | 0 | 0 |
| types-and-classes | 627 | 613 | 14 | 0 | 0 |
| strings | 509 | 459 | 50 | 0 | 0 |
| characters | 259 | 245 | 14 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 768 | 35 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 738 | 2 | 0 | 0 |
| printer | 2446 | 2333 | 99 | 14 | 0 |
| **total** | **21941** | **21233** | **680** | **28** | **1** |

21233 of the 21941 tests that loaded passed: 96.8%. In the ninth run, 21019 passed (95.8%).

## Observations

1. **No test failed that passed in the ninth run.** Eighteen tests stopped for time that did not stop in the ninth run, each of them a test of thousands of random cases; 28 stopped in all, where 24 stopped in the ninth run. To see whether round 11 made Core slower, the same work was timed on an image of the ninth run's sources and on this one: 3000 calls of `format` with `~S`, `~A` and `~B`, and 3000 rounds of `logandc1`, `abs` and `deposit-field` on integers of up to 200 bits. Each took the same time on both images, within 0.5%.
2. **The chapters that gained most.** *objects* passed 812, from 750: the errors of `defclass` and `defgeneric`, congruent lambda lists and the checking of keyword arguments. *misc* passed 738 of 740, from 699: 39 of its 41 failures were local functions returning from their implicit blocks. *packages* passed 480, from 457, and *streams* 768, from 746.
3. **What failed for "Not a string designator" in the ninth run.** The 40 failures were of two kinds. Twenty were of objects that are not string designators, which now signal `type-error` as the tests require. The other 20 give a vector of element type `nil` where a string is expected; these tests carry the note `:nil-vectors-are-strings` and still fail. With the 6 tests of *types-and-classes* that carry the same note, 26 tests now depend on whether `(vector nil)` is a string in Core, which is a question of Core's type hierarchy.
4. **The reasons of the failures.** The most frequent:

   | failures | reason |
   |---:|---|
   | 59 | the value `NIL` where another was expected |
   | 34 | the values `NIL NIL` where others were expected |
   | 20 | a `type-error` for a vector of element type `nil` given as a string |
   | 8 | the value `:BAD` |

5. **The standard and ansi-test.** The possible disagreement of `TYPES.3` with the class precedence list of `method` that the ninth run records is still undetermined. No other has been found.
