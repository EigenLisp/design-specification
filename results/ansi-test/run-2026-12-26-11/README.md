# Eleventh run of ansi-test on EigenLisp Core, 2026-12-26

The eleventh complete run of the test suite ansi-test on EigenLisp Core. It follows the [tenth run](../run-2026-12-26-10/README.md) and the implementation of plan decision 2.13: vectors of element type `nil` exist in any size and are strings, and reading or writing an element of one, or printing one of non-zero length, signals `type-error`.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `041af3d`, sources and harness.
- **VLM:** virtual-lisp-machine at `0d649ac`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [tenth run](../run-2026-12-26-10/README.md#method). The harness disables no note of ansi-test, so the tests with the note `:nil-vectors-are-strings` run.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1128 | 17 | 0 | 0 |
| eval-and-compile | 318 | 301 | 17 | 0 | 0 |
| data-and-control-flow | 1428 | 1358 | 70 | 0 | 0 |
| iteration | 843 | 781 | 62 | 0 | 0 |
| objects | 862 | 812 | 50 | 0 | 0 |
| conditions | 673 | 668 | 5 | 0 | 0 |
| cons | 1882 | 1822 | 60 | 0 | 0 |
| arrays | 1356 | 1346 | 8 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 481 | 19 | 0 | 0 |
| numbers | 1444 | 1384 | 47 | 13 | 0 |
| sequences | 3287 | 3228 | 58 | 1 | 0 |
| structures | 1394 | 1377 | 17 | 0 | 0 |
| types-and-classes | 627 | 619 | 8 | 0 | 0 |
| strings | 509 | 493 | 16 | 0 | 0 |
| characters | 259 | 245 | 14 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 770 | 33 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 738 | 2 | 0 | 0 |
| printer | 2446 | 2335 | 95 | 16 | 0 |
| **total** | **21941** | **21280** | **628** | **33** | **1** |

21280 of the 21941 tests that loaded passed: 97.0%. In the tenth run, 21233 passed (96.8%).

## Observations

1. **The tests of strings of element type `nil`.** Forty tests that failed in the tenth run pass, all with the note `:nil-vectors-are-strings`: 34 in *strings* and 6 in *types-and-classes*. The tenth run counted 26 tests that depended on this question, from the reasons of their failures; the other 14, such as `STRING.8` and `STRINGP.9`, failed with a value, not an error, and carry the same note. *strings* passed 493, from 459; its 16 remaining failures are of the arguments `:start` and `:end` of `string-upcase`, `string-downcase` and `string-capitalize`.
2. **No test failed that passed in the tenth run.** Twenty tests stopped for time that did not stop in the tenth run, each a test of thousands of random cases; 33 stopped in all, where 28 stopped in the tenth run. During the chapter *numbers*, which had 13 of them, two timing runs of Core shared the processor with the run, so its tests had less of the processor than in the earlier runs. Those timings compared an image of `main` with one of this branch: 2000 calls of `subseq` on a string of 200 characters, and 3000 rounds of `logandc1`, `abs`, `deposit-field` and `prin1-to-string` on integers of up to 200 bits. This branch took 9% and 2% less time. *sequences* passed one test fewer than in the tenth run, `DELETE-IF-NOT-RANDOM`, which stopped.
3. **The standard and ansi-test.** The possible disagreement of `TYPES.3` with the class precedence list of `method`, recorded with the ninth run, is still undetermined. No other has been found.
