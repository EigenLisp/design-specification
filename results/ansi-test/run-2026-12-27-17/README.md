# Seventeenth run of ansi-test on EigenLisp Core, 2026-12-27

The seventeenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [sixteenth run](../run-2026-12-27-16/README.md) and round 17 of the fixes in plan section 2.9: the fill-style conditional newlines of `~:@>` within the directives of its body; `~{~}` with a body that holds only ignored text; the output of `~(...~)` before a `~^` that leaves it; a negative MINPAD; and the printing of `#\Space` as `#\ ` (CLHS 22.1.3.2).

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `7a61472`, sources and harness.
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
| numbers | 1444 | 1417 | 18 | 9 | 0 |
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
| printer | 2446 | 2404 | 28 | 14 | 0 |
| **total** | **21941** | **21731** | **184** | **26** | **1** |

21731 of the 21941 tests that loaded passed: 99.0%. In the sixteenth run, 21701 passed (98.9%).

## Observations

1. **Printer.** *printer* passed 2404, from 2375.
2. **Tests that stopped.** Ten tests stopped for time that did not stop in the sixteenth run, two in *arrays*, three in *numbers* and five in *printer*. Of the ten that stopped in the sixteenth run and not here, nine pass. The tenth, `PRINT.CONS.RANDOM.1`, a test of random conses printed and read back, fails; it failed in the eleventh, twelfth, fourteenth and fifteenth runs as well, and stopped in the thirteenth and sixteenth. No other test failed that passed in the sixteenth run.
