# Sixteenth run of ansi-test on EigenLisp Core, 2026-12-27

The sixteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [fifteenth run](../run-2026-12-27-15/README.md) and round 16 of the fixes in plan section 2.9: `gcd` and `lcm` of one integer and of other objects; the order of evaluation of `psetf`; `setf` of `ldb` and `mask-field` through their places; local setf functions of `flet` and `labels`; the keys `t` and `otherwise` in `ccase`; `multiple-value-setq` of no variables; the arguments of `special-operator-p` and `values-list`; and the correctable package errors of `make-package`, `export` and `import`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `76c8119`, sources and harness.
- **VLM:** virtual-lisp-machine at `14b2080`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. No other process shared the processor with them.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1142 | 3 | 0 | 0 |
| eval-and-compile | 318 | 313 | 5 | 0 | 0 |
| data-and-control-flow | 1428 | 1424 | 4 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 828 | 34 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1870 | 12 | 0 | 0 |
| arrays | 1356 | 1346 | 8 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 495 | 5 | 0 | 0 |
| numbers | 1444 | 1416 | 18 | 10 | 0 |
| sequences | 3287 | 3284 | 3 | 0 | 0 |
| structures | 1394 | 1385 | 9 | 0 | 0 |
| types-and-classes | 627 | 626 | 1 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 789 | 14 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 739 | 1 | 0 | 0 |
| printer | 2446 | 2375 | 58 | 13 | 0 |
| **total** | **21941** | **21701** | **214** | **26** | **1** |

21701 of the 21941 tests that loaded passed: 98.9%. In the fifteenth run, 21667 passed (98.8%).

## Observations

1. **Chapters.** *data-and-control-flow* passed 1424, from 1408; *numbers* 1416, from 1409; *packages* 495, from 489.
2. **Tests that stopped.** Nine tests stopped for time that did not stop in the fifteenth run, two in *arrays*, four in *numbers* and three in *printer*; the nine that stopped in the fifteenth run and not here all pass. No test failed that passed in the fifteenth run.
