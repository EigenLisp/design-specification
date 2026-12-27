# Thirteenth run of ansi-test on EigenLisp Core, 2026-12-27

The thirteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [twelfth run](../run-2026-12-26-12/README.md) and round 13 of the fixes in plan section 2.9: `~F` and `~E` with a width and no digit count; `~:T` outside pretty printing; the error for pretty-printing directives combined with justification; names of non-graphic characters; `map-into` with a fill pointer; the names of the symbols that `gensym` makes; the bodies of `do-symbols`, `do-external-symbols` and `do-all-symbols`; type errors of the functions of characters; and the options of `ensure-generic-function`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `04d1d7f`, sources and harness.
- **VLM:** virtual-lisp-machine at `14b2080`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. For about seven minutes of the run, a full build of Core shared the processor with them.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1140 | 5 | 0 | 0 |
| eval-and-compile | 318 | 301 | 17 | 0 | 0 |
| data-and-control-flow | 1428 | 1381 | 47 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 824 | 38 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1849 | 33 | 0 | 0 |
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
| printer | 2446 | 2374 | 59 | 13 | 0 |
| **total** | **21941** | **21545** | **371** | **25** | **1** |

21545 of the 21941 tests that loaded passed: 98.2%. In the twelfth run, 21448 passed (97.8%).

## Observations

1. **Chapters.** *printer* passed 2374, from 2336; *characters* passed all 259 tests; *objects* passed 824, from 813; *symbols* 1140, from 1128; *packages* 489, from 481; *sequences* 3252, from 3240.
2. **`ENSURE-GENERIC-FUNCTION.1`** still fails: Core makes a function of the standard that it defines as an ordinary function, such as `car`, the primary method of a new generic function when `ensure-generic-function` names it, where the standard requires an error.
3. **Tests that stopped.** No test failed with a value that passed in the twelfth run. Twelve tests stopped for time that did not stop in the twelfth run: two in *arrays*, five in *numbers* and five in *printer*. Fifteen that stopped in the twelfth run pass. Each is a test of many random cases near the time limit.
