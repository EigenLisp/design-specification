# Twenty-third run of ansi-test on EigenLisp Core, 2026-12-30

The twenty-third complete run of the test suite ansi-test on EigenLisp Core, and the first in which Core's functions, and the tests' own, are compiled by the optimizing compiler. It is the run of acceptance of the first step of the plan of compiler optimizations (plan, phase 3; `specification/compiler-ir-v0.md`, section 4, item 4). It follows the [twenty-second run](../run-2026-12-29-22/README.md).

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `414d8ec` (common-lisp-core #31), with the optimizing compiler on, as by default. The later commits of #31 before its merge change only Core's tests and its version, 0.19.0.
- **VLM and Metamachine:** the branches `main` of virtual-lisp-machine and metamachine, whose heads were `242ec5c` and `f94990e` by their commit times.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM with native code, with the image of Core.

## Method

As in the twenty-second run: the workflow `ansi-test` of common-lisp-core ran the suite in [run 52788005313](https://github.com/EigenLisp/common-lisp-core/actions/runs/52788005313), one job for each chapter on a runner of GitHub Actions, each test with a time limit of 600 seconds, and posted the merged results as a comment on common-lisp-core #31. [summary.txt](summary.txt), [failures.txt](failures.txt) and [expected.txt](expected.txt) are those of the comment. Two things are new:

1. **Expected failures.** The tests listed in common-lisp-core's `test/ansi-test/expected-failures.sexp` (plan, decision 2.9, item 2) are counted in the column *expected*, apart from the other failures: `LOOP.1.40` to `.43` (decision 2.25) and `PRINT-UNREADABLE-OBJECT.2` (decision 2.18, item 3). The harness disables no note of ansi-test.
2. **The directory `scratch/`.** The harness makes, for each chapter after *files*, the directory that *files* makes in a run of the whole suite, since each chapter runs in a job of its own.

## Results

| chapter | tests | passed | failed | expected | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|---:|
| symbols | 1145 | 1145 | 0 | 0 | 0 | 0 |
| eval-and-compile | 318 | 318 | 0 | 0 | 0 | 0 |
| data-and-control-flow | 1428 | 1428 | 0 | 0 | 0 | 0 |
| iteration | 843 | 839 | 0 | 4 | 0 | 0 |
| objects | 862 | 862 | 0 | 0 | 0 | 0 |
| conditions | 673 | 673 | 0 | 0 | 0 | 0 |
| cons | 1882 | 1882 | 0 | 0 | 0 | 0 |
| arrays | 1356 | 1356 | 0 | 0 | 0 | 0 |
| hash-tables | 167 | 167 | 0 | 0 | 0 | 0 |
| packages | 500 | 500 | 0 | 0 | 0 | 0 |
| numbers | 1444 | 1444 | 0 | 0 | 0 | 0 |
| sequences | 3287 | 3287 | 0 | 0 | 0 | 0 |
| structures | 1394 | 1394 | 0 | 0 | 0 | 0 |
| types-and-classes | 627 | 627 | 0 | 0 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 | 0 |
| pathnames | 215 | 215 | 0 | 0 | 0 | 0 |
| files | 87 | 87 | 0 | 0 | 0 | 0 |
| streams | 803 | 803 | 0 | 0 | 0 | 0 |
| printer | 2446 | 2445 | 0 | 1 | 0 | 0 |
| reader | 673 | 673 | 0 | 0 | 0 | 0 |
| system-construction | 77 | 77 | 0 | 0 | 0 | 0 |
| environment | 210 | 210 | 0 | 0 | 0 | 0 |
| misc | 740 | 740 | 0 | 0 | 0 | 0 |
| **total** | **21945** | **21940** | **0** | **5** | **0** | **0** |

21940 of the 21945 tests passed (99.98%), and the other 5 failed as expected; none failed otherwise, none stopped, and every file loaded. In the twenty-second run, 21929 of 21941 passed (99.9%). The four tests more than in that run are those of `reader/readtable-case.lsp`, which now loads.

## Observations

1. **Acceptance.** No test failed that the twenty-second run passed, and no test failed other than the expected ones, so the first step of the plan of compiler optimizations meets its acceptance by ansi-test, with Core's own functions and the suite's compiled by the optimizing compiler.
2. **Failures fixed since the twenty-second run.** `ABS.5`, `FORMAT.F.44` and `FORMAT.E.26` no longer stop for time: bignums are divided by Knuth's Algorithm D, and the shortest decimal of a float is found without reading back each candidate. `reader/readtable-case.lsp` loads, since a `macrolet` expander is defined in the macros and symbol macros around it. `INPUT-STREAM-P.4`, `OUTPUT-STREAM-P.4`, `OPEN-STREAM-P.3` and `.5` pass, with the directory `scratch/` made by the harness, which confirms that the twenty-second run's failures of them came from its preparation.
3. **Earlier runs on common-lisp-core #31.** Three complete runs of the workflow preceded this one on the pull request, and are not recorded separately:
   - at `2e94b6f`, the optimizing compiler as first switched on: 21848 passed, 92 failed, 1 stopped, 11 forms not loaded; the faults of the compiler it found were fixed in `922d9d7`;
   - at `2bd11d4`: the same thirteen tests that did not pass in the twenty-second run;
   - at `289c4a5`, after the propagation of constants: the kernel stopped loading `arrays/adjust-array.lsp`, whose 159 tests did not run, because the bytecode back end did not compile a large quasiquoted list of that file within the time limit; fixed in `414d8ec`.
   A fourth, at `e1935c2`, was cancelled.
4. **Expected failures.** The five listed tests failed, as [expected.txt](expected.txt) records; none passed, and every name of the list is a test of the suite.
