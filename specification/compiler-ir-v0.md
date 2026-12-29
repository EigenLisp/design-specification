# The Intermediate Representations of the Compiler, Draft 0

**Proposed** (2026-12-29). This draft specifies the two intermediate representations of the optimizing compiler of EigenLisp Core: the high-level representation and the SSA form (see the [plan](../plan/phases/3-compiler-optimizations.md), sections 1 and 2). It covers the first step of the plan's order of the work: both representations, their checker and printer, and the generation of bytecode from the SSA form, with no optimization.

## 1. Placement

1. **Language.** The optimizing compiler is written in Common Lisp, as the files of Core after `02-macros.lisp` are, and not in the language of the bootstrap layer. The current compiler, `01-compiler.lisp`, stays the compiler of the boot.
2. **Loading.** The optimizing compiler is loaded at the end of the boot, and from then on `compile`, `compile-file` and the REPL use it. Before the image is saved, Core's own functions are compiled again by it, as `%nativize-image` gives them native code now.
3. **Switch.** A variable, `eigl:*optimizing-compiler*`, selects the optimizing compiler or the current one, so that the two are compared on the same programs (plan, section 2, item 4).

## 2. The High-Level Representation

1. **Basis.** The high-level representation is the tree of nodes that the conversion pass of the current compiler makes: each form, after macroexpansion, becomes a node, a list headed by a keyword, with the lexical environment resolved and each variable a record that says whether it is special, captured or assigned. Its node kinds are those of that pass: `:constant`, `:variable`, `:special`, `:set-variable`, `:set-special`, `:global-function`, `:function`, `:call`, `:primitive`, `:if`, `:progn`, `:let`, `:labels`, `:block`, `:return-from`, `:tagbody`, `:go`, `:catch`, `:throw`, `:unwind-protect`, `:progv`, `:multiple-value-call`, `:multiple-value-prog1`, `:values` and `:define`, with the parameter kinds `:required`, `:optional`, `:rest`, `:key` and `:aux`.
2. **Declarations.** The conversion keeps the declarations that the current compiler discards: on a variable, its `type`, `ignore`, `ignorable` and `dynamic-extent`; on a function record, the `ftype`, `inline` and `notinline` declarations in effect and the `optimize` qualities; and `the`, as a node `:the` of a type and a node.
3. **Calls.** A call of a global function records which of the following holds of its callee, by the standard:
   - **standard**: the callee is a function of the package `COMMON-LISP`, which a conforming program may not define, undefine or bind as a function ([CLHS 11.1.2.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/11_abab.htm), item 2), so that its definition and its type may be assumed;
   - **same file**: under `compile-file`, the callee is defined in the same file and is not declared `notinline`, so that the call may refer to that definition ([CLHS 3.2.2.3](https://www.lispworks.com/documentation/HyperSpec/Body/03_bbc.htm));
   - **inline**: the callee is declared `inline` and its definition is known, which must be its definition at run time (CLHS 3.2.2.3);
   - **declared**: the callee has an `ftype` declaration, which the call may assume;
   - **global**: none of these; the call goes through the function cell of the name, so that a redefinition takes effect, and nothing about the callee is assumed beyond its being called.

## 3. The SSA Form

### 3.1 Structure

1. **Function.** A function of the SSA form has parameters, a list of blocks whose first is its entry, and the functions nested in it. Its parameters are values; the lambda list is resolved into instructions of its entry block that check the argument count and take optional, rest and key arguments.
2. **Block.** A block has a label, a list of φ-functions, a list of instructions and a terminator, and records its predecessors. Every block but the entry has at least one predecessor.
3. **Value.** Every value is defined once, by a parameter, a φ-function or an instruction, and every use of a value is dominated by its definition (a use in a φ-function at the end of the corresponding predecessor).
4. **Terminators.** `jump`, to one block; `branch`, on a value, to two blocks; `return`, of a value or of multiple values; `tail-call`; and `unreachable`, after a call that does not return.

### 3.2 Variables

1. **SSA values.** A lexical variable that no inner function captures, or that is captured but never assigned, is translated into SSA values, by the algorithm of Braun et al. (plan, section 2, item 1), during the translation from the high-level representation.
2. **Cells.** A variable that is captured and assigned lives in a cell, as in the current compiler, and is read and written by the instructions `cell-ref` and `cell-set`.
3. **Special variables** are read and written by `special-ref` and `special-set`, and bound by the paired effects `bind` and `unbind` (section 3.4).

### 3.3 Types and Representations

1. **Types** are Common Lisp type specifiers, kept in a normalized form: `t`, `fixnum`, `double-float`, `(integer low high)`, `cons`, `null`, `symbol`, `simple-vector` and the specialized array types, unions of these, and `nil` for no value.
2. **Representations** are separate from types: a value is `tagged`, a word of the VLM with its tag, or `unboxed-double` or `unboxed-word`. In this first step, every value is tagged; unboxed representations come with the optimization of type inference (plan, section 3, item 1).

### 3.4 Instructions

1. **Values and constants:** `constant`, `global-function` (the function cell of a symbol), `closure` (a closure of a nested function over values and cells), `closure-ref`.
2. **Primitives:** one instruction for each inline primitive of the current compiler (`car`, `cdr`, fixnum arithmetic and comparisons, and the others of its table), with its arguments and its result.
3. **Calls:** `call`, of a callee value and arguments, carrying the assumption of section 2, item 3, and `call-known`, of a function of the same compilation by name. A call yields a values token; `value-of` takes its primary value, and `values-of` keeps all its values for `return` or `multiple-value-call`.
4. **Checks:** `check-type`, which traps when its value is not of a type, as the VLM's instructions trap.
5. **Dynamic state:** `bind` and `unbind` of special variables; `catch-open` and `catch-close`; `cleanup-open` and `cleanup-close` for `unwind-protect`; `block-open` and `block-close` for a block or tagbody that is the target of a non-local exit. These are effects, paired on every path. A non-local exit is `throw`, or `exit-to` a block or tag record; the continuation of a catch, block or tag frame is a block of the function, its *landing block*, entered with the values of the exit.
6. **Collector points.** Every call, allocation and trap is a point at which the collector can run; the checker knows them, and the native back end will record the maps of section 2, item 3, of the plan at them.

## 4. Generation of Bytecode

The bytecode back end translates the SSA form out of SSA, replacing each φ-function with copies at the ends of its predecessors, and generates the VLM's stack bytecode, keeping SSA values in the locals of the frame. In this first step it must produce functions that behave as those of the current compiler: the acceptance tests are the compiler tests, the self-compilation of Core with the optimizing compiler, the Core tests, and ansi-test without a new failure.

## 5. Printer and Text Form

Both representations print as S-expressions and read back, so that tests can state the representation they expect. A function of the SSA form prints as

```lisp
(function name (parameter ...)
  (block label (φ ...) instruction ... terminator)
  ...)
```

with values written `%1`, `%2`, and so on, in the order of their definition.

## 6. The Checker

The checker verifies of the SSA form that: every value is defined once; every use is dominated by its definition; the φ-functions of a block have one argument for each predecessor; every block ends with one terminator; the dynamic-state effects of section 3.4, item 5, are paired on every path; and every instruction's arguments are values of types that it accepts, where those are known. It runs after the translation and after every optimization, in the tests.
