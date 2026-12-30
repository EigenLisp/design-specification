# Twenty-second run of ansi-test on EigenLisp Core, 2026-12-29

The twenty-second complete run of the test suite ansi-test on EigenLisp Core, and the first on GitHub Actions. It follows the [twenty-first run](../run-2026-12-28-21/README.md).

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `1d05752`, version 0.16.0 (common-lisp-core #28).
- **VLM and Metamachine:** the branches `main` of virtual-lisp-machine and metamachine, whose heads were `3ce9043` and `7ec55d7` by their commit times.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM with native code, with the image of Core.

## Method

The workflow `ansi-test` of common-lisp-core ran the suite in [run 52616787433](https://github.com/EigenLisp/common-lisp-core/actions/runs/52616787433): one job for each chapter, on a runner of GitHub Actions, each test with a time limit of 600 seconds. It merged the results of the chapters and posted them as a comment on common-lisp-core #28. The per-chapter files of the run are artifacts of the workflow, which could not be downloaded into the workspace where this record was written, so [summary.txt](summary.txt) and [failures.txt](failures.txt) are those of the comment. The runners differ from the machine of the earlier runs, so the tests that stop for time are not comparable with theirs.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1145 | 0 | 0 | 0 |
| eval-and-compile | 318 | 318 | 0 | 0 | 0 |
| data-and-control-flow | 1428 | 1428 | 0 | 0 | 0 |
| iteration | 843 | 839 | 4 | 0 | 0 |
| objects | 862 | 862 | 0 | 0 | 0 |
| conditions | 673 | 673 | 0 | 0 | 0 |
| cons | 1882 | 1882 | 0 | 0 | 0 |
| arrays | 1356 | 1356 | 0 | 0 | 0 |
| hash-tables | 167 | 167 | 0 | 0 | 0 |
| packages | 500 | 500 | 0 | 0 | 0 |
| numbers | 1444 | 1443 | 0 | 1 | 0 |
| sequences | 3287 | 3287 | 0 | 0 | 0 |
| structures | 1394 | 1394 | 0 | 0 | 0 |
| types-and-classes | 627 | 627 | 0 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 215 | 0 | 0 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 799 | 4 | 0 | 0 |
| printer | 2446 | 2443 | 1 | 2 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 210 | 0 | 0 | 0 |
| misc | 740 | 740 | 0 | 0 | 0 |
| **total** | **21941** | **21929** | **9** | **3** | **1** |

21929 of the 21941 tests that loaded passed: 99.9%. In the twenty-first run, 21902 passed (99.8%).

## Observations

1. **Failures carried over.** `LOOP.1.40` to `.43`, in *iteration*, bear the note `:ansi-spec-problem`, and `PRINT-UNREADABLE-OBJECT.2` fails by plan decision 2.18, item 3, as in the twenty-first run.
2. **Failures fixed.** `MAP.48`, `PRINT.ARRAY.2.21` to `.23`, `FORMAT.JUSTIFY.8` and `PPRINT-LOGICAL-BLOCK.17`, which failed in the twenty-first run, pass.
3. **New failures.** `INPUT-STREAM-P.4`, `OUTPUT-STREAM-P.4`, `OPEN-STREAM-P.3` and `OPEN-STREAM-P.5`, in *streams*, fail to open the file `sandbox/scratch/foo.txt` under the directory of the run: the directory did not exist on the runner. They appear to come from the workflow's preparation of ansi-test's sandbox rather than from Core; this has not been confirmed.
4. **Tests that stopped.** Three tests stopped for time: `ABS.5`, `FORMAT.F.44` and `FORMAT.E.26`. Of the 28 that stopped in the twenty-first run, the other 25 passed. `FORMAT.E.26` was later found to fail when it finishes, on a fault of `~E` in Core that predates this run: rounding that carries into a new digit kept the digit (common-lisp-core #31, commit `2bd11d4`).
5. **Unloaded forms.** `reader/readtable-case.lsp` did not load, as in the twenty-first run.
