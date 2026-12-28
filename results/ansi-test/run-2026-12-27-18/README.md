# Eighteenth run of ansi-test on EigenLisp Core, 2026-12-27

The eighteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [seventeenth run](../run-2026-12-27-17/README.md) and the implementation of plan decisions 2.18 (the identity of objects in `print-unreadable-object`, kept with weak pointers) and 2.19 (printing symbols readably).

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `6e1d5fa`, sources and harness.
- **VLM:** virtual-lisp-machine at `22fab4e`, with weak pointers; **Metamachine:** metamachine at `5bf52f6`.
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
| printer | 2446 | 2410 | 22 | 14 | 0 |
| **total** | **21941** | **21736** | **178** | **27** | **1** |

21736 of the 21941 tests that loaded passed: 99.1%. In the seventeenth run, 21731 passed (99.0%).

## Observations

1. **Printer.** *printer* passed 2410, from 2404. `PRINT-UNREADABLE-OBJECT.3` and `.4`, which print the identity of objects, and `PRINT.SYMBOL.RANDOM.1` pass.
2. **`PRINT-UNREADABLE-OBJECT.2`** fails: it expects a space after the type even when the body writes nothing, as in `#<CONS >`. The standard words the output that way, SBCL 2.2.9 and ECL 21.2.1 print it, and Clozure CL 1.13 and CLISP 2.49.93 do not (verified 2026-12-27); Core does not, by plan decision 2.18, item 3, decided after this run.
3. **`PRINT.SYMBOL.RANDOM.3` and `.4`** fail on the symbol `EIGENLISP-SYSTEM::%DOT`, which the reader of Core took for the dot of a dotted list when read by name. Commit `c38a986`, after this run, makes the dot of the reader a fresh object.
4. **Tests that stopped.** Six tests stopped for time that did not stop in the seventeenth run, three in *numbers* and three in *printer*. The seven that stopped in the seventeenth run and not here all pass. No test failed that passed in the seventeenth run.
