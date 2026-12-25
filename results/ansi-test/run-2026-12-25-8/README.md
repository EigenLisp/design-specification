# Eighth run of ansi-test on EigenLisp Core, 2026-12-25

The eighth complete run of the test suite ansi-test on EigenLisp Core. It follows the [seventh run](../run-2026-12-25-7/README.md) and round 9 of the work of plan decision 2.9, the chapter *reader*:

- the reader no longer pushes the end of file back onto its source, so `read-from-string` reports the right position when a token ends at the end of the string;
- the reader signals `end-of-file` when the input ends inside an object, and `reader-error` for the syntax that the standard makes an error;
- while `*read-suppress*` is true, a list, a dotted list or a dot reads as `nil`;
- `read-preserving-whitespace` leaves unread the whitespace that ends a token;
- `princ` binds `*print-readably*` to false;
- `equal` and `equalp` compare pathnames by their components, and `equalp` compares arrays of any rank.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `906cfbc`, sources and harness.
- **VLM:** virtual-lisp-machine at `0d649ac`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method): a limit of 600 seconds for each kernel, and the reason of each failure recorded. The chapters ran in two processes from two copies of the same kernel and image: the chapter *printer* in one, and all other chapters in the other, started once the first had built the image of the suite.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1123 | 22 | 0 | 0 |
| eval-and-compile | 318 | 286 | 32 | 0 | 0 |
| data-and-control-flow | 1428 | 1333 | 95 | 0 | 0 |
| iteration | 843 | 773 | 70 | 0 | 0 |
| objects | 862 | 737 | 125 | 0 | 0 |
| conditions | 673 | 666 | 7 | 0 | 0 |
| cons | 1882 | 1822 | 60 | 0 | 0 |
| arrays | 1356 | 1344 | 10 | 2 | 0 |
| hash-tables | 167 | 163 | 4 | 0 | 0 |
| packages | 493 | 450 | 43 | 0 | 7 |
| numbers | 1438 | 1380 | 49 | 9 | 6 |
| sequences | 3287 | 3221 | 66 | 0 | 0 |
| structures | 1394 | 1359 | 35 | 0 | 0 |
| types-and-classes | 627 | 502 | 125 | 0 | 0 |
| strings | 509 | 456 | 53 | 0 | 0 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 181 | 33 | 1 | 0 |
| files | 87 | 43 | 44 | 0 | 0 |
| streams | 803 | 734 | 69 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 38 | 39 | 0 | 0 |
| environment | 210 | 206 | 4 | 0 | 0 |
| misc | 740 | 699 | 41 | 0 | 0 |
| printer | 2446 | 2312 | 122 | 12 | 0 |
| **total** | **21928** | **20741** | **1163** | **24** | **14** |

20741 of the 21928 tests that loaded passed: 94.6%. In the seventh run, 20447 passed (93.2%).

## Observations

1. **Tests that failed now and not in the seventh run.** None failed with a wrong value. Four stopped for time: `LOGNAND.6` in *numbers*, and `FORMAT.D.10`, `FORMAT.O.13` and `PRINT.SHORT-FLOAT.RANDOM` in *printer*; each runs thousands of random cases, as in the earlier runs.
2. **The chapter *reader*.** Every test passed, where 401 passed in the seventh run. Most of its failures had one cause: when a token ended at the end of a string, the reader pushed the end of file back onto its source, which then counted one character as not yet read.
3. **Other chapters.** The changes to `princ`, `equal` and `equalp` reduced the failures and stopped tests in *pathnames* from 43 to 34, in *files* from 48 to 44, in *data-and-control-flow* from 99 to 95, in *arrays* from 16 to 12, and in *printer* from 138 to 134.
4. **The reasons of the failures.** The most frequent:

   | failures | reason |
   |---:|---|
   | 120 | the value `NIL` where another was expected |
   | 85 | a `file-error` |
   | 48 | a `program-error` where another value was expected |
   | 40 | the values `NIL NIL` where others were expected |
   | 21 | the value `:BAD` |

5. **Nested backquotes.** Core does not yet expand a backquote within a backquote. No test of ansi-test fails for it.
6. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
