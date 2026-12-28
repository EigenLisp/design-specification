# Twenty-first run of ansi-test on EigenLisp Core, 2026-12-28

The twenty-first complete run of the test suite ansi-test on EigenLisp Core. It follows the [twentieth run](../run-2026-12-28-20/README.md) and round 20 of work plan 2.9.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `fb63212`, sources and harness.
- **VLM:** virtual-lisp-machine at `6b4803a`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method): one process ran the chapter *printer*, and another the other chapters. After *printer* finished, a third process booted Core for about ten minutes, while *strings* and the chapters after it ran.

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
| arrays | 1356 | 1354 | 0 | 2 | 0 |
| hash-tables | 167 | 167 | 0 | 0 | 0 |
| packages | 500 | 500 | 0 | 0 | 0 |
| numbers | 1444 | 1433 | 0 | 11 | 0 |
| sequences | 3287 | 3286 | 1 | 0 | 0 |
| structures | 1394 | 1394 | 0 | 0 | 0 |
| types-and-classes | 627 | 627 | 0 | 0 | 0 |
| strings | 509 | 509 | 0 | 0 | 0 |
| characters | 259 | 259 | 0 | 0 | 0 |
| pathnames | 215 | 215 | 0 | 0 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 803 | 0 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 210 | 0 | 0 | 0 |
| misc | 740 | 740 | 0 | 0 | 0 |
| printer | 2446 | 2425 | 6 | 15 | 0 |
| **total** | **21941** | **21902** | **11** | **28** | **1** |

21902 of the 21941 tests that loaded passed: 99.8%. In the twentieth run, 21862 passed (99.6%).

## Observations

1. **Chapters without failures.** Every chapter but *iteration*, *sequences* and *printer* has no failing test; *arrays* and *numbers* have only tests that stopped for time.
2. **The eleven failures.**
   - `LOOP.1.40` to `.43`, in *iteration*, bear the note `:ansi-spec-problem`.
   - `MAP.48`, in *sequences*, bears the note `:result-type-element-type-by-subtype`.
   - `PRINT-UNREADABLE-OBJECT.2` fails by plan decision 2.18, item 3.
   - `PPRINT-LOGICAL-BLOCK.17` expects `pprint-logical-block`, called outside `write`, to detect the shared structure of its list under `*print-circle*`.
   - `PRINT.ARRAY.2.21` to `.23` print readably arrays whose dimensions `#nA` cannot show, and `FORMAT.JUSTIFY.8` pads a single segment of `~<...~>` by its minimum padding. Commit `7a4b13f`, made after this run, fixes all four; SBCL 2.2.9 pads that segment as the fix does.
3. **No new failures.** Every test that failed in this run also failed in the twentieth.
4. **Tests that stopped.** Eight tests stopped for time that did not stop in the twentieth run, and eight that did stop there passed.
