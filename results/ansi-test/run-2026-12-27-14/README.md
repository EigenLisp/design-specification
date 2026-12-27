# Fourteenth run of ansi-test on EigenLisp Core, 2026-12-27

The fourteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [thirteenth run](../run-2026-12-27-13/README.md), the implementation of plan decisions 2.16 (names of control characters) and 2.17 (no ordinary function becomes a generic function in the image), and round 14 of the fixes in plan section 2.9: the places of `fourth`, `fifth`, `the` and `apply`; `&whole` and patterns after `&rest` in destructuring lambda lists; function designators in `funcall`, `apply` and `multiple-value-call`; `fdefinition` of macros and special operators; the counts of `last`, `nthcdr`, `butlast` and `nbutlast`; `endp`; and the order of the arguments of the test of `sublis`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `2883d6a` for every chapter but *cons*, and at `a08177a` for *cons*; sources and harness.
- **VLM:** virtual-lisp-machine at `14b2080`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. In that run, six tests of *cons* that had passed failed: `butlast` and `nbutlast` no longer signaled `type-error` for an argument that is not a list. Commit `a08177a` restored the check, and the chapter *cons* was run again alone on it; the results of *cons* below are those of that run. The two commits differ only in `butlast`, `nbutlast` and a test of Core.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1140 | 5 | 0 | 0 |
| eval-and-compile | 318 | 303 | 15 | 0 | 0 |
| data-and-control-flow | 1428 | 1408 | 20 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 827 | 35 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| arrays | 1356 | 1346 | 8 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 489 | 11 | 0 | 0 |
| numbers | 1444 | 1409 | 26 | 9 | 0 |
| sequences | 3287 | 3252 | 35 | 0 | 0 |
| structures | 1394 | 1377 | 17 | 0 | 0 |
| types-and-classes | 627 | 626 | 1 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 770 | 33 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 738 | 2 | 0 | 0 |
| cons | 1882 | 1870 | 12 | 0 | 0 |
| printer | 2446 | 2373 | 60 | 13 | 0 |
| **total** | **21941** | **21597** | **319** | **25** | **1** |

21597 of the 21941 tests that loaded passed: 98.4%. In the thirteenth run, 21545 passed (98.2%).

## Observations

1. **Chapters.** *data-and-control-flow* passed 1408, from 1381; *cons* 1870, from 1849; *objects* 827, from 824; *eval-and-compile* 303, from 301.
2. **`ENSURE-GENERIC-FUNCTION.1`** passes under decision 2.17.
3. **Tests that stopped.** Two tests stopped for time that did not stop in the thirteenth run, `BIGNUM.FLOAT.COMPARE.5A` and `PRINT.BACKQUOTE.RANDOM.7`; two that stopped in the thirteenth run did not stop here. One of those passes; the other, `PRINT.BACKQUOTE.RANDOM.14`, which stopped in the eleventh, twelfth and thirteenth runs as well, fails, and the harness recorded no reason for its failure. No other test failed that passed in the thirteenth run.
