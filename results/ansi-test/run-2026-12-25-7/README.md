# Seventh run of ansi-test on EigenLisp Core, 2026-12-25

The seventh complete run of the test suite ansi-test on EigenLisp Core. It follows the [fifth run](../run-2026-12-25-5/README.md), the [sixth run](../run-2026-12-25-6/README.md) of the chapters *objects* and *environment*, and round 8 of the work of plan decision 2.9:

- places in their lexical environment (CLHS 5.1.2), and `(setf values)` and `(setf getf)`;
- slots with `:allocation :class`;
- a `type-error` for an argument that is not a sequence;
- binary file streams of every integer element type;
- the speed of the accessors of structures, of `typep` of a class name, and of hash tables keyed by symbols.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `363f710`, sources and harness.
- **VLM:** virtual-lisp-machine at `0d649ac`, the merge of its pull request 5; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method): a limit of 600 seconds for each kernel, and the reason of each failure recorded. The chapters ran in two processes from two copies of the same kernel and image: the chapter *printer* in one, and all other chapters in the other.

The harness deletes the compiled files of the suite before it builds the image of the suite. Started together, the two processes deleted the same files, and the second failed at once; it was started again once the first had built its image.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1123 | 22 | 0 | 0 |
| eval-and-compile | 318 | 286 | 32 | 0 | 0 |
| data-and-control-flow | 1428 | 1329 | 99 | 0 | 0 |
| iteration | 843 | 773 | 70 | 0 | 0 |
| objects | 862 | 737 | 125 | 0 | 0 |
| conditions | 673 | 666 | 7 | 0 | 0 |
| cons | 1882 | 1822 | 60 | 0 | 0 |
| arrays | 1356 | 1340 | 14 | 2 | 0 |
| hash-tables | 167 | 163 | 4 | 0 | 0 |
| packages | 493 | 450 | 43 | 0 | 7 |
| numbers | 1438 | 1380 | 49 | 9 | 6 |
| sequences | 3287 | 3221 | 66 | 0 | 0 |
| structures | 1394 | 1359 | 35 | 0 | 0 |
| types-and-classes | 627 | 502 | 125 | 0 | 0 |
| strings | 509 | 456 | 53 | 0 | 0 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 172 | 42 | 1 | 0 |
| files | 87 | 39 | 48 | 0 | 0 |
| streams | 803 | 734 | 69 | 0 | 0 |
| reader | 669 | 401 | 267 | 1 | 1 |
| system-construction | 77 | 37 | 40 | 0 | 0 |
| environment | 210 | 206 | 4 | 0 | 0 |
| misc | 740 | 699 | 41 | 0 | 0 |
| printer | 2446 | 2308 | 126 | 12 | 0 |
| **total** | **21928** | **20447** | **1456** | **25** | **14** |

20447 of the 21928 tests that loaded passed: 93.2%. In the fifth run, 20228 passed (92.2%).

## Observations

1. **Tests that failed now and not in the fifth run.** Two failed with a wrong value; ten stopped for time.
   - `SETF.1`: `(setf)`, with no pairs, returned no values. Its expansion is a `progn` of no forms, and `eval` returned no values for such a `progn`, where the standard requires `nil`. Both are corrected after the run (common-lisp-core `04dac6f`).
   - `PRINC.1` prints objects chosen at random. The tests before it in its kernel draw from the same random state, so this run printed other objects than the fifth, one of which Core printed wrongly. The object is not yet identified.
   - Ten tests stopped for time that passed in the fifth run: `BIT-IOR.RANDOM.1` and `BIT-XOR.RANDOM.1` in *arrays*; `BIGNUM.FLOAT.COMPARE.3A`, `DPB.2`, `LOGIOR.7` and `RATIONAL.SINGLE-FLOAT.RANDOM.COMPARE.1` in *numbers*; and `FORMAT.D.8`, `FORMAT.X.2`, `PRINT.LONG-FLOAT.RANDOM` and `PRINT.SINGLE-FLOAT.2` in *printer*. Each runs thousands of random cases, and whether it ends within its kernel's 600 seconds depends on the tests before it, as in the fifth run. In all, 25 tests stopped, where 41 stopped in the fifth run.
2. **Chapters.** The failures and stopped tests fell in *streams* from 153 to 69, in *objects* from 182 to 125, in *data-and-control-flow* from 130 to 99, in *cons* from 75 to 60, and in *sequences* from 80 to 66.
3. **The reasons of the failures.** The most frequent:

   | failures | reason |
   |---:|---|
   | 134 | the value `NIL` where another was expected |
   | 85 | a `file-error` |
   | 48 | a `program-error` where another value was expected |
   | 33 | "Not a string designator", of `#()` (20) and of `(A B)` (13) |
   | 21 | the value `:BAD` |

4. **The comparison with other implementations.** The results that common-lisp.net publishes were run at commit `ca06bd9` of ansi-test, and count every failure, as these runs do. The notes of the suite for particular implementations, which disable some tests for them, name none that applies to EigenLisp.
5. **The standard and ansi-test.** No test has yet been found in which ansi-test disagrees with the standard.
