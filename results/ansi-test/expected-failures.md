# Expected failures of ansi-test on EigenLisp Core

This list records the tests of ansi-test that EigenLisp Core is expected to fail, with the reason for each. Phase 3 of the plan begins when Core passes ansi-test, that is, when no failure occurs that is not on this list ([Phase 3](../../plan/phases/3-core.md)).

The list applies to ansi-test at commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06). A test is added to the list only by review, and each entry names the reading of the standard or the decision of the plan that the failure follows from. This list is authoritative ([Decisions](../../plan/02-decisions.md), 2.9, item 2); the file [`test/ansi-test/expected-failures.sexp`](https://github.com/EigenLisp/common-lisp-core/blob/main/test/ansi-test/expected-failures.sexp) of common-lisp-core names the same tests, for Core's harness, which counts their failures apart from the others.

## The list

| test | chapter | reason |
|---|---|---|
| `LOOP.1.40` | iteration | Note `:loop-iteration-values-in-finally` (below); plan decision 2.25. |
| `LOOP.1.41` | iteration | Note `:loop-iteration-values-in-finally`. |
| `LOOP.1.42` | iteration | Note `:loop-iteration-values-in-finally`. |
| `LOOP.1.43` | iteration | Note `:loop-iteration-values-in-finally`. |
| `PRINT-UNREADABLE-OBJECT.2` | printer | Plan decision 2.18, item 3. |

## Reasons

### Note `:loop-iteration-values-in-finally`

The four tests return the value of an arithmetic iteration variable from a `finally` clause, and expect a value that does not pass the limit of the iteration: 5 for `from 1 to 5`, 4 for `from 1 below 5`, 0 for `from 10 downto 0` and 1 for `from 10 above 0`. Core returns 6, 5, -1 and 0, the values to which the variable is stepped before the termination test.

The standard says only that such an iteration terminates when the variable reaches the supplied value ([CLHS 6.1.2.1.1](https://www.lispworks.com/documentation/HyperSpec/Body/06_aba.htm)), and does not define the value of the variable in the `finally` clause. ansi-test marks the tests with this note and with `:ansi-spec-problem`, its note for tests that illustrate problems in the standard ([notes.lsp](https://gitlab.common-lisp.net/ansi-test/ansi-test/-/blob/941290a6151b1c0e5ede819739fe5f46d4b3d6b6/notes.lsp)). SBCL 2.2.9, ECL 21.2.1, CLISP 2.49.93+ and Clozure CL 1.13 return the same values as Core (verified 2026-12-29).

### Plan decision 2.18, item 3

Core writes no space after the type in `print-unreadable-object` when the body writes nothing, as in `#<CONS>`, as Clozure CL 1.13 does. The test expects the spacing that the description of `print-unreadable-object` gives literally. The plan records the choice and names this test as an expected failure ([decision 2.18](../../plan/02-decisions.md)).

## Tests that stop

A test *stops* when the harness ends it for taking longer than the time it allows. Stopped tests are not failures and are not on this list; in the twenty-first run, 28 tests stopped, and the set differs from run to run. Most are tests on random arguments in the chapters *numbers* and *printer*.
