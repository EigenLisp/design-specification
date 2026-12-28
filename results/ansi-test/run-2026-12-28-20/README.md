# Twentieth run of ansi-test on EigenLisp Core, 2026-12-28

The twentieth complete run of the test suite ansi-test on EigenLisp Core. It follows the [nineteenth run](../run-2026-12-28-19/README.md) and the implementation of plan decision 2.20 (floating-point exceptions).

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `8212724`, sources and harness.
- **VLM:** virtual-lisp-machine at `659bd12`, with the traps of floating-point exceptions; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. While *reader* ran, a third process measured the speed of Core for about ten minutes (observation 3).

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1142 | 3 | 0 | 0 |
| eval-and-compile | 318 | 313 | 5 | 0 | 0 |
| data-and-control-flow | 1428 | 1424 | 4 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 850 | 12 | 0 | 0 |
| conditions | 673 | 670 | 3 | 0 | 0 |
| cons | 1882 | 1882 | 0 | 0 | 0 |
| arrays | 1356 | 1354 | 0 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 495 | 5 | 0 | 0 |
| numbers | 1444 | 1433 | 0 | 11 | 0 |
| sequences | 3287 | 3284 | 3 | 0 | 0 |
| structures | 1394 | 1394 | 0 | 0 | 0 |
| types-and-classes | 627 | 626 | 1 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 215 | 0 | 0 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 803 | 0 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 740 | 0 | 0 | 0 |
| printer | 2446 | 2425 | 6 | 15 | 0 |
| **total** | **21941** | **21862** | **51** | **28** | **1** |

21862 of the 21941 tests that loaded passed: 99.6%. In the nineteenth run, 21840 passed (99.5%).

## Observations

1. **Floating-point exceptions.** *numbers* has no failures. The twelve tests of `exp` and `expt` that expect `floating-point-overflow` or `floating-point-underflow` pass, including the eight tests of underflow under the note `:no-floating-point-underflow-by-default`. *cons*, *streams* and *system-construction* also pass every test, as the fixes of commit `3efab6d`, made after the nineteenth run, intended.
2. **No new failures.** Every test that failed in this run also failed in the nineteenth.
3. **Tests that stopped.** Eleven tests stopped for time that did not stop in the nineteenth run, and ten that did stop there passed. Some of the eleven test only integer arithmetic, such as `MASK-FIELD.PLACE.2` and `LOGANDC2.6`, which the traps of floating-point exceptions do not touch. The traps do not measurably slow arithmetic on doubles. A loop of a million additions, multiplications, subtractions and divisions of doubles took 8.0 to 8.4 s with the traps and 8.0 to 8.1 s with the kernel of the VLM's `main` before them, in two runs of each, measured while one chapter of this run was running.
