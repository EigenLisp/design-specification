# Fifth run of ansi-test on EigenLisp Core, 2026-12-25

The fifth complete run of the test suite ansi-test on EigenLisp Core. It follows the [fourth run](../run-2026-12-23-4/README.md) and rounds 5 to 7 of the work of plan decision 2.9:

- round 5: the property indicators of Core moved off the external symbols of `COMMON-LISP`;
- round 6: the pretty printer (Waters' XP algorithm, with pretty streams as a kind of stream), `format` and `formatter` in full, and the float exponent markers of the standard;
- round 7: restarts associated with conditions, `ccase` and `ctypecase`, `with-hash-table-iterator`, universal time, `define-symbol-macro`, `*macroexpand-hook*`, the functions of the environment, the generic functions of CLOS for missing slots and methods, and logical pathnames.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `46d7d52`, sources and harness.
- **VLM:** virtual-lisp-machine at `f396bbc`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method): a limit of 600 seconds for each kernel and the reason of each failure recorded. The chapters ran in two processes from two copies of the same kernel and image: the chapter *printer* in one, and all other chapters in the other.

The harness now expands the files that a `load.lsp` of ansi-test itself loads (common-lisp-core, round 6). The chapter *printer* therefore has 2446 tests, where the earlier runs loaded 740 of them.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1123 | 22 | 0 | 0 |
| eval-and-compile | 318 | 284 | 34 | 0 | 0 |
| data-and-control-flow | 1428 | 1298 | 130 | 0 | 0 |
| iteration | 843 | 773 | 70 | 0 | 0 |
| objects | 862 | 680 | 182 | 0 | 0 |
| conditions | 673 | 665 | 8 | 0 | 0 |
| cons | 1882 | 1807 | 75 | 0 | 0 |
| arrays | 1356 | 1340 | 14 | 2 | 0 |
| hash-tables | 167 | 163 | 4 | 0 | 0 |
| packages | 493 | 450 | 43 | 0 | 7 |
| numbers | 1438 | 1375 | 51 | 12 | 6 |
| sequences | 3287 | 3207 | 80 | 0 | 0 |
| structures | 1394 | 1359 | 35 | 0 | 0 |
| types-and-classes | 627 | 502 | 125 | 0 | 0 |
| strings | 509 | 456 | 53 | 0 | 0 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 172 | 42 | 1 | 0 |
| files | 87 | 39 | 48 | 0 | 0 |
| streams | 803 | 650 | 153 | 0 | 0 |
| reader | 669 | 401 | 267 | 1 | 1 |
| system-construction | 77 | 37 | 40 | 0 | 0 |
| environment | 210 | 204 | 5 | 1 | 0 |
| misc | 740 | 699 | 41 | 0 | 0 |
| printer | 2446 | 2300 | 122 | 24 | 0 |
| **total** | **21928** | **20228** | **1659** | **41** | **14** |

20228 of the 21928 tests that loaded passed: 92.2%. In the fourth run, 17705 of 20222 passed (87.6%). Without the chapter *printer*, whose count changed, 17928 of 19482 passed (92.0%), against 17272 of 19482 (88.7%) in the fourth run.

## Observations

1. **Tests that failed now and not in the fourth run.** None failed with a wrong value or an error. Sixteen stopped for time that passed in the fourth run or in the printer-only run after round 6: ten in *numbers* (`1+.8`, `ABS.5`, `MAX.2`, `PLUS.7`, `LOGAND.7`, `DEPOSIT-FIELD.2`, `MASK-FIELD.2`, `BIGNUM.FLOAT.COMPARE.2A`, `.4A` and `.6A`, `RATIONAL.SHORT-FLOAT.RANDOM.COMPARE.1`) and six in *printer* (`PRINT.SINGLE-FLOAT.1`, `PRINT.DOUBLE-FLOAT.RANDOM`, `PRINT.RATIOS.RANDOM`, `FORMAT.B.6`, `FORMAT.F.2`, `FORMAT.R.21`). Each runs thousands of random cases; whether one ends within its kernel's 600 seconds depends on the tests run before it in the same kernel. See observation 3.
2. **The reasons of the failures.** The most frequent:

   | failures | reason |
   |---:|---|
   | 152 | the value `NIL` where another was expected |
   | 85 | a `file-error` |
   | 48 | a `program-error` where another value was expected |
   | 39 | no method of `change-class` (31) or `update-instance-for-different-class` (8) applies: these need a change to the representation of instances |
   | 31 | "Not a sequence: 0" |
   | 30 | `#\Nul` and other control characters read where the test expected others (`OPEN.29`, `OPEN.30` and kin) |
   | 20 | "Not a string designator: #()" |
   | 17 | `(setf %m)` is undefined: an accessor defined in a test's `defclass` is not seen as a place |
   | 12 | `declare` reached as a function |
   | 12 | `(setf getf)` is undefined |
   | 11 | `(setf values)` is undefined |

3. **Time and faults.** Forty-one tests did not end within the 600 seconds of their kernel (status 124). As in the fourth run, most compute or print thousands of random numbers. `DESCRIBE.4` describes every object of the suite's universe. `MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK` did not end in the earlier runs either. `SYNTAX.SHARP-BAR.9` stopped for time, as in the third run. No test stopped the kernel with an unhandled trap (status 70); of the three that did in the fourth run, `PRINT.CONS.RANDOM.2` and `PRINT.ARRAY.CIRCLE.1` now pass.
4. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
