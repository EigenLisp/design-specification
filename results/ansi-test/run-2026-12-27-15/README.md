# Fifteenth run of ansi-test on EigenLisp Core, 2026-12-27

The fifteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [fourteenth run](../run-2026-12-27-14/README.md) and round 15 of the fixes in plan section 2.9: bounding indices that signal `type-error` in `subseq`, `fill`, `read-sequence` and `write-sequence`; the functions of sequences with `:from-end` testing the elements from the end; stream designators and the components of two-way and broadcast streams; `file-length`, `file-position` and `stream-external-format` of broadcast streams; the documentation given to `ensure-generic-function`; the options `(:copier)` and `(:predicate)` of `defstruct`; and the macro `lambda`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `4188545`, sources and harness.
- **VLM:** virtual-lisp-machine at `14b2080`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. No other process shared the processor with them.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1141 | 4 | 0 | 0 |
| eval-and-compile | 318 | 311 | 7 | 0 | 0 |
| data-and-control-flow | 1428 | 1408 | 20 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 828 | 34 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1870 | 12 | 0 | 0 |
| arrays | 1356 | 1346 | 8 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 489 | 11 | 0 | 0 |
| numbers | 1444 | 1409 | 26 | 9 | 0 |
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
| misc | 740 | 738 | 2 | 0 | 0 |
| printer | 2446 | 2374 | 58 | 14 | 0 |
| **total** | **21941** | **21667** | **248** | **26** | **1** |

21667 of the 21941 tests that loaded passed: 98.8%. In the fourteenth run, 21597 passed (98.4%).

## Observations

1. **Chapters.** *sequences* passed 3284, from 3252; *streams* 789, from 770; *structures* 1385, from 1377; *eval-and-compile* 311, from 303.
2. **Tests that stopped.** Two tests stopped for time that did not stop in the fourteenth run, `BIT-ORC2.RANDOM.1` and `FORMAT.O.2`; the three that stopped in the fourteenth run and not here all pass. No test failed that passed in the fourteenth run.
