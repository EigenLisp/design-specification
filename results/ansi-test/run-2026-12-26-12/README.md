# Twelfth run of ansi-test on EigenLisp Core, 2026-12-26

The twelfth complete run of the test suite ansi-test on EigenLisp Core. It follows the [eleventh run](../run-2026-12-26-11/README.md) and the implementation of plan decisions 2.14 and 2.15: the class `standard-object` precedes `t` in the class precedence lists of `class` and `method`, and the standard generic functions are instances of `standard-generic-function`. It also follows round 12 of the fixes in plan section 2.9: `loop`, `dolist` and `dotimes`; `ecase` and `etypecase`; `parse-integer`; `make-sequence` with a class; the arguments `:start` and `:end` of `string-upcase`, `string-downcase` and `string-capitalize`; `nconc`, `mapcan`, `maplist` and `mapcon`; and `logeqv`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `e3a5029`, sources and harness.
- **VLM:** virtual-lisp-machine at `14b2080`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method), with one difference. The environment of the run restarted during the chapter *sequences*, which stopped the run. The chapters *sequences* to *misc* were then run again from the start of *sequences*, in two processes of the same image instead of one; the chapters before *sequences*, and *printer*, are those of the first processes. No other process shared the processor with the run.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1128 | 17 | 0 | 0 |
| eval-and-compile | 318 | 301 | 17 | 0 | 0 |
| data-and-control-flow | 1428 | 1381 | 47 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 813 | 49 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1849 | 33 | 0 | 0 |
| arrays | 1356 | 1346 | 8 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 481 | 19 | 0 | 0 |
| numbers | 1444 | 1407 | 26 | 11 | 0 |
| printer | 2446 | 2336 | 96 | 14 | 0 |
| sequences | 3287 | 3240 | 47 | 0 | 0 |
| structures | 1394 | 1377 | 17 | 0 | 0 |
| types-and-classes | 627 | 626 | 1 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 245 | 14 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 770 | 33 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 738 | 2 | 0 | 0 |
| **total** | **21941** | **21448** | **465** | **28** | **1** |

21448 of the 21941 tests that loaded passed: 97.8%. In the eleventh run, 21280 passed (97.0%).

## Observations

1. **Iteration.** *iteration* passed 839, from 781. Its four remaining failures are `LOOP.1.40` to `LOOP.1.43`, which ansi-test marks with the notes `:loop-iteration-values-in-finally` and `:ansi-spec-problem`: ansi-test itself records a possible problem in the standard for the values of the iteration variables in the `finally` clause that they expect. Core does not yet give those values.
2. **The class hierarchy.** `TYPES.3`, whose possible disagreement with the standard was recorded with the ninth run, passes under decision 2.14. *types-and-classes* has one failure left, `DEFTYPE.15`.
3. **Strings.** *strings* passed all 509 tests.
4. **Tests that stopped.** No test failed with a value that passed in the eleventh run. Thirteen tests stopped for time that did not stop in the eleventh run, six in *numbers* and seven in *printer*; in the eleventh run, eighteen others stopped that did not stop here. Seventeen of those pass; the eighteenth, `FORMAT.S.8`, fails with a value: `~S` prints some control characters without their names. Each is a test of many random cases near the time limit, so which of them stops varies between runs.
