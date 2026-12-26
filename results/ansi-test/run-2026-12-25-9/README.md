# Ninth run of ansi-test on EigenLisp Core, 2026-12-25

The ninth complete run of the test suite ansi-test on EigenLisp Core. It follows the [eighth run](../run-2026-12-25-8/README.md) and round 10 of the work of plan decision 2.9, the failures with a `file-error` and the chapter *types-and-classes*:

- an image takes the current directory of its process as `*default-pathname-defaults*`;
- the harness runs the kernels in a scratch directory holding a copy of the suite's `sandbox/`, as the suite's own `doit2.lsp` runs;
- wild pathnames signal `file-error` in `probe-file`, `file-write-date`, `file-author` and `ensure-directories-exist`; `file-write-date` returns a universal time; `rename-file` returns the old truename;
- `load` binds `*readtable*` and `*package*`, and reports loading a stream when verbose; `directory` takes logical pathnames;
- the system class `method-combination`;
- nested backquote (CLHS 2.4.6);
- `macrolet` takes macro lambda lists, `&whole` and `&environment` included;
- `deftype` defaults optional and keyword parameters to `*`;
- `(setf class-name)`; `type-of` returns the class of an object whose class has no proper name;
- `subtypep` decides `cons` types with empty or `*` parts, `complex` types by their upgraded part types, `bignum`, `compiled-function`, unions of complements of disjoint types, and disjointness from `cons`, and compares the objects of `member` types by `eql`;
- `typep` signals an error for a list type specifier of `function`;
- `type-of` returns `bit`, ranges of `integer`, `boolean`, `standard-char`, and array types without `and` or `not`;
- `coerce` takes classes, and returns an object already of the type.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `40edee7`, sources and harness.
- **VLM:** virtual-lisp-machine at `0d649ac`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.

## Method

The method is that of the [eighth run](../run-2026-12-25-8/README.md#method): a limit of 600 seconds for each kernel, the reason of each failure recorded, and the chapter *printer* in one process and all other chapters in another.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| symbols | 1145 | 1126 | 19 | 0 | 0 |
| eval-and-compile | 318 | 296 | 22 | 0 | 0 |
| data-and-control-flow | 1428 | 1349 | 79 | 0 | 0 |
| iteration | 843 | 774 | 69 | 0 | 0 |
| objects | 862 | 750 | 112 | 0 | 0 |
| conditions | 673 | 667 | 6 | 0 | 0 |
| cons | 1882 | 1822 | 60 | 0 | 0 |
| arrays | 1356 | 1345 | 9 | 2 | 0 |
| hash-tables | 167 | 164 | 3 | 0 | 0 |
| packages | 500 | 457 | 43 | 0 | 0 |
| numbers | 1444 | 1387 | 48 | 9 | 0 |
| sequences | 3287 | 3221 | 66 | 0 | 0 |
| structures | 1394 | 1359 | 35 | 0 | 0 |
| types-and-classes | 627 | 613 | 14 | 0 | 0 |
| strings | 509 | 458 | 51 | 0 | 0 |
| characters | 259 | 244 | 15 | 0 | 0 |
| pathnames | 215 | 189 | 25 | 1 | 0 |
| files | 87 | 87 | 0 | 0 | 0 |
| streams | 803 | 746 | 57 | 0 | 0 |
| reader | 669 | 669 | 0 | 0 | 1 |
| system-construction | 77 | 77 | 0 | 0 | 0 |
| environment | 210 | 208 | 2 | 0 | 0 |
| misc | 740 | 699 | 41 | 0 | 0 |
| printer | 2446 | 2312 | 122 | 12 | 0 |
| **total** | **21941** | **21019** | **898** | **24** | **1** |

21019 of the 21941 tests that loaded passed: 95.8%. In the eighth run, 20741 of 21928 passed (94.6%).

## Observations

1. **Tests that failed now and not in the eighth run.** Four failed with an error in *streams*: `INPUT-STREAM-P.4`, `OPEN-STREAM-P.3`, `OPEN-STREAM-P.5` and `OUTPUT-STREAM-P.4`. They write `scratch/foo.txt`, and the directory `scratch/` is made by a test of the chapter *files*; the harness emptied the sandbox before each chapter, where a run of the whole suite keeps one sandbox. common-lisp-core `6976f78` keeps the sandbox across the chapters of a run; with it, the chapters *files* and *streams* run again gave 87 of 87 and 750 of 803, all four passing. Nine other tests stopped for time, each of which runs thousands of random cases; as in the earlier runs, the tests that stop vary from run to run, and the number stopped, 24, is that of the eighth run.
2. **The chapters *files* and *system-construction*.** Every test passed, where 43 and 38 passed in the eighth run. Most of their failures had one cause: the tests ran outside the suite's `sandbox/`, so they did not find the files they read.
3. **The chapter *types-and-classes*.** 613 tests passed, where 502 passed in the eighth run. About 70 of the failures had one cause: the standard class `method-combination` was missing, so the generic function of each test of a class precedence list could not be defined. Of the 14 failures left:
   - 6 assume that `(vector nil)` is a string, which the suite marks as an optional reading (`:nil-vectors-are-strings`);
   - 4 expect `standard-object` in the class precedence lists of `class`, `built-in-class`, `standard-class`, `method` and `standard-method`. The standard gives it in each of these lists ([CLHS, CLASS](https://www.lispworks.com/documentation/HyperSpec/Body/t_class.htm)) except that of `method`, which is `method`, `t` ([CLHS, METHOD](https://www.lispworks.com/documentation/HyperSpec/Body/t_method.htm)); see observation 7;
   - 3 expect the standard generic functions, such as `make-instance` and `add-method`, to be instances of `standard-generic-function`;
   - 1, `DEFTYPE.15`, expects a `special` declaration in the body of a `deftype` to apply to the default forms of its lambda list.
4. **Other chapters.** Nested backquote let the forms of `packages/in-package.lsp` and `numbers/upgraded-complex-part-type.lsp` load, whose macros write a backquote within a backquote; that added 7 and 6 tests. The changes to `subtypep`, `type-of` and `coerce` reduced the failures in *data-and-control-flow* from 95 to 79, in *eval-and-compile* from 32 to 22, in *objects* from 125 to 112, and in *pathnames* from 34 to 26.
5. **The reasons of the failures.** The most frequent:

   | failures | reason |
   |---:|---|
   | 58 | the value `NIL` where another was expected |
   | 40 | an error "Not a string designator", for a vector or a list |
   | 34 | the values `NIL NIL` where others were expected |
   | 22 | a `program-error` |
   | 21 | the value `:BAD` |

6. **Nested backquotes.** The eighth run reported that no test of ansi-test failed for the lack of nested backquotes. That was wrong: six tests of `deftype` in *types-and-classes* failed for it, and the 13 forms of *packages* and *numbers* that did not load failed for it; all of them load or pass now.
7. **The standard and ansi-test.** `TYPES.3` requires `(subtypep 'method 'standard-object)` to be true, through the table `*subtype-table*` of the suite. The class precedence list that the standard gives for `method` does not contain `standard-object`; whether another passage of the standard requires it has not yet been determined. Until it is, this is recorded as a possible disagreement, not a confirmed one.
