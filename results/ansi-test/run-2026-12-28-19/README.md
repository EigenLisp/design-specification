# Nineteenth run of ansi-test on EigenLisp Core, 2026-12-28

The nineteenth complete run of the test suite ansi-test on EigenLisp Core. It follows the [eighteenth run](../run-2026-12-27-18/README.md) and round 19 of work plan 2.9, which fixed failures in the chapters *objects*, *pathnames*, *printer*, *numbers*, *cons*, *streams*, *structures* and *arrays*.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `7fc2a64`, sources and harness.
- **VLM:** virtual-lisp-machine at `8ba8507`; **Metamachine:** metamachine at `5bf52f6`.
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
| objects | 862 | 850 | 12 | 0 | 0 |
| conditions | 673 | 670 | 3 | 0 | 0 |
| cons | 1882 | 1880 | 2 | 0 | 0 |
| arrays | 1356 | 1354 | 0 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 495 | 5 | 0 | 0 |
| numbers | 1444 | 1422 | 12 | 10 | 0 |
| sequences | 3287 | 3278 | 9 | 0 | 0 |
| structures | 1394 | 1394 | 0 | 0 | 0 |
| types-and-classes | 627 | 626 | 1 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 215 | 0 | 0 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 801 | 2 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 76 | 1 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 740 | 0 | 0 | 0 |
| printer | 2446 | 2425 | 6 | 15 | 0 |
| **total** | **21941** | **21840** | **74** | **27** | **1** |

21840 of the 21941 tests that loaded passed: 99.5%. In the eighteenth run, 21736 passed (99.1%).

## Observations

1. **Chapters without failures.** *structures*, *pathnames* and *misc* now pass every test, with *strings*, *characters*, *files* and *reader* as before.
2. **Failures new in this run.** Eight tests failed that passed in the eighteenth run, all from round 19:
   - `BUTLAST.5`: `butlast` of a dotted list signalled an error once `length` checks for dotted lists.
   - `FIND.ERROR.4`, `POSITION.ERROR.4` and their `-IF` and `-IF-NOT` forms: the `type-error` for a dotted list named the type `LIST`, of which a dotted list is an element.
   - `COMPILE-FILE.16`: a pathname in a compiled file lost its version, which `merge-pathnames` now supplies.

   Commit `3efab6d`, after this run, fixes all three. A rerun of *cons*, *sequences* and *system-construction* on it passes 1882, 3284 and 77 tests: every test of *cons* and *system-construction*, and in *sequences* the same three failures as the eighteenth run.
3. **Tests that stopped.** `1+.8`, `PLUS.10`, `RATIONAL.LONG-FLOAT.RANDOM.COMPARE.1` and `FORMAT.F.32` stopped for time and did not stop in the eighteenth run; `/.9`, `1-.8`, `MAX.2` and `MAKE-PATHNAME-ERROR-ABSOLUTE-WILD-INFERIORS-BACK`, which did, pass.
4. **Floating-point traps.** The twelve failures left in *numbers* expect `exp` and `expt` to signal `floating-point-overflow` or `floating-point-underflow`, where Core returns an infinity or zero.
5. **`PRINT-UNREADABLE-OBJECT.2`** fails as expected, by plan decision 2.18, item 3.
