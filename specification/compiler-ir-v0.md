# The Intermediate Representations of the Compiler, Draft 1

**Proposed** (2026-12-29; draft 1, 2026-12-30, with what the implementation of the first step settled). This draft specifies the two intermediate representations of the optimizing compiler of EigenLisp Core: the high-level representation and the SSA form (see the [plan](../plan/phases/3-compiler-optimizations.md), sections 1 and 2). It covers the first step of the plan's order of the work: both representations, their checker and printer, and the generation of bytecode from the SSA form, with no optimization.

## 1. Placement

1. **Language.** The optimizing compiler is written in Common Lisp, as the files of Core after `02-macros.lisp` are, and not in the language of the bootstrap layer. The current compiler, `01-compiler.lisp`, stays the compiler of the boot.
2. **Loading.** The optimizing compiler is loaded at the end of the boot, and from then on `compile`, `compile-file` and the REPL use it. Before the image is saved, Core's own functions are compiled again by it, before `%nativize-image` gives them native code. The boot records each top-level `defun` that it compiles, with the function that it makes; the last definition of each name whose function still stands is compiled again. Macro expanders, methods, and the functions of other top-level forms keep the code of the current compiler.
3. **Switch.** A variable, `eigl:*optimizing-compiler*`, selects the optimizing compiler or the current one, so that the two are compared on the same programs (plan, section 2, item 4). It is true after the boot. A build with the environment variable `EIGL_COMPILER` set to `current` sets it false and does not compile Core again.
4. **Fixed point.** The optimizing compiler, compiled by itself, compiles Core's functions to the same bytecode as it did when the current compiler had compiled it: a test of the build checks this.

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
4. **Terminators.** `jump`, to one block; `branch`, on a value, to two blocks; `return`, of a value or of a values token; `tail-call`, of a callee and arguments, with the assumptions of section 2, item 3; `unreachable`; and those of the dynamic state (section 3.4, item 5): `catch-open` and `block-open`, of a tag, to the body of the frame and to its landing block; `cleanup-open`, to the protected form and to the cleanup, which is its landing block; `continue-unwind`, which ends the cleanup; and `throw` and `exit-to`, of a tag and the values of the exit, which have no successor. A frame is opened by a terminator so that its landing block is a successor of the block that opens it, and has a predecessor.

### 3.2 Variables

1. **SSA values.** A lexical variable that no inner function captures, or that is captured but never assigned, is translated into SSA values, by the algorithm of Braun et al. (plan, section 2, item 1), during the translation from the high-level representation. A variable read in a block that control cannot reach, such as a tag after a `go`, has an empty φ-function as its value there. Once the translation ends, the blocks not reachable from the entry are removed, with the arguments of φ-functions from them, and then the trivial φ-functions, until none is left; Braun et al. remove them while the form is made, which gives the same result.
2. **Cells.** A variable that is captured and assigned lives in a cell, as in the current compiler, made by `make-cell` and read and written by `cell-ref` and `cell-set`. So does a variable assigned within a frame (a catch, a block or tagbody exited non-locally, or the protected form of `unwind-protect`) narrower than its binding: the landing block of the frame can be entered from any point within it, so the value it reads cannot be that of the block that opens the frame.
3. **Special variables** are read and written by `special-ref` and `special-set`, and bound by the paired effects `bind` and `unbind` (section 3.4).

### 3.3 Types and Representations

1. **Types** are Common Lisp type specifiers, kept in a normalized form: `t`, `fixnum`, `double-float`, `(integer low high)`, `cons`, `null`, `symbol`, `simple-vector` and the specialized array types, unions of these, and `nil` for no value.
2. **Representations** are separate from types: a value is `tagged`, a word of the VLM with its tag, or `unboxed-double` or `unboxed-word`. In this first step, every value is tagged; unboxed representations come with the optimization of type inference (plan, section 3, item 1).

### 3.4 Instructions

1. **Values and constants:** `constant`, `global-function` (the function cell of a symbol), `closure` (a closure of a nested function over values and cells), `closure-ref`.
2. **Primitives:** one instruction for each inline primitive of the current compiler (`car`, `cdr`, fixnum arithmetic and comparisons, and the others of its table), with its arguments and its result.
3. **Calls and values:** `call`, of the assumptions of section 2, item 3, a callee value and arguments; and `call-known`, of a function of the same compilation by name, which comes with the optimizations. A call yields a *values token*, a value of type `(values &rest t)` that stands for all the values of a form; `value-of` takes its primary value, and `values` makes one of values. The VLM keeps the values beyond the first only until the next call or collection (VLM primitives, draft 0, *values area*), so a values token goes from block to block only through a φ-function of tokens, which is never removed as trivial, and `save-values` and `restore-values` keep it where a call or an allocation runs between its definition and its use, as in `multiple-value-prog1`, `progv` and the cleanup of `unwind-protect`. `multiple-value-call` is `mvc-open` of the callee, which defines the call being made, `mvc-push` of the call and each argument's token as soon as it is made, and `mvc-call` of the call, which yields a token.
4. **Checks:** `check-type`, which traps when its value is not of a type, as the VLM's instructions trap.
5. **Dynamic state:** `bind` and `unbind` of special variables; `catch-open` and `catch-close`; `cleanup-open` and `cleanup-close` for `unwind-protect`; `block-open` and `block-close` for a block or tagbody that is the target of a non-local exit. These are paired on every path; the frames are opened by terminators (section 3.1, item 4). A non-local exit is `throw`, or `exit-to` the tag of a block or tagbody; its values are a values token, made of a single value when there is one, so that their count is one. The continuation of a catch, block or tag frame is a block of the function, its *landing block*, which begins with `landing`, the values token of the exit. A tagbody's landing block takes the index of a tag, opens the frame again and continues at that tag.
6. **Collector points.** Every call, allocation and trap is a point at which the collector can run; the native back end will record the maps of section 2, item 3, of the plan at them. In the first step, the bytecode back end treats every operator but those that neither call nor allocate as one, for the values tokens of item 3.
7. **Keep.** **Decided 2027-01-02** (compiler plan, section 2, item 3, as amended): `keep`, an effect, uses its operands and does nothing else, so that their values are live, and reachable by the collector, until it. The exported operator that keeps an object reachable compiles to it, and at `(debug 3)` the translation places one at each end of the scope of a lexical variable, naming its current value. No optimization removes it, and constant propagation may drop an operand that becomes a constant. Not yet implemented.

### 3.5 Optimizations

The optimizations of the plan (phase 3, section 3) are passes over the SSA form, run between the translation and either back end, so that both receive them; each has a variable that turns it off, so that its effect is measured on its own. The translation itself does not optimize, and the tests of the SSA form test it alone.

1. **Propagation of constants.** Each use of a value made by `constant` takes the constant itself as its argument, in φ-functions, instructions and terminators, and the `constant` instructions are removed. A value made by `global-function` is not a constant: it is the function that the symbol names when the instruction is reached, and must stay that function if the name is redefined before the value is used.

## 4. Generation of Bytecode

The bytecode back end translates the SSA form out of SSA and generates the VLM's stack bytecode:

1. **Out of SSA.** The edges from a `branch` to a block with φ-functions and more than one predecessor are split, and each φ-function becomes a parallel copy at the end of each predecessor: its sources pushed in order, then stored in reverse.
2. **Stack and locals.** A value used once, by a later instruction or the terminator of its block that takes it from the top of the operand stack, stays on the stack, as the current compiler's code keeps it; every other value lives in a frame local of its own, except a required parameter, which is read from the arguments where it is used and is not copied into a local. Operands are pushed in order, so an operand that precedes a value kept on the stack in an operand list must be pushed before that value's evaluation starts: a constant or a parameter, which can be pushed at any point, is pushed there, ahead of the first instruction whose pushes are part of that value; a value in a local is not, and the value it precedes is kept in a local instead. The propagation of constants (section 3.5) makes such operands common, as in `(cons 'x (car y))`, and without them the value would leave the stack. The stack of each block is settled on its own, since a value kept on the stack is used in its own block. Where a value is kept is the back end's assignment of storage, which the native back end makes in its own terms, by its register allocator (plan, phase 3, section 1, item 6). No value stays on the stack across `save-values`, `restore-values` or the instructions of `multiple-value-call`, which keep values of their own there.
3. **Values tokens.** A values token is never stored: it must be on top of the stack where it is used, with nothing that can overwrite the values area run since its definition; the back end signals an error otherwise.
4. **Acceptance.** In this first step it must produce functions that behave as those of the current compiler: the acceptance tests are the compiler tests, the self-compilation of Core with the optimizing compiler (section 1, item 4), the Core tests, and ansi-test without a new failure. It must not be slower: as first written, its code was 12 to 21% slower on the workloads of the benchmarks than that of the current compiler, because every value not kept on the stack was stored in a local. The propagation of constants (section 3.5) and the reading of parameters in place (item 2) remove most of those locals ([results/benchmarks](../results/benchmarks/README.md)).

## 5. Printer and Text Form

Both representations print as S-expressions and read back, so that tests can state the representation they expect. A function of the SSA form prints as

```lisp
(function name (parameter ...)
  (block label (φ ...) instruction ... terminator)
  ...
  (nested function ...))
```

with values written `%1`, `%2`, and so on, in the order of their definition, and the functions nested in it, which `closure` names by their index, last.

## 6. The Checker

The checker verifies of the SSA form that: every value is defined once; every use is dominated by its definition, the dominators computed by the iterative algorithm of K. D. Cooper, T. J. Harvey and K. Kennedy, *A Simple, Fast Dominance Algorithm* (Rice University, Department of Computer Science, technical report TR-06-33870; its year is given as 2001 or 2006 by different sources, and no journal publication was confirmed); the φ-functions of a block have one argument for each predecessor; every block ends with one terminator, which transfers control to blocks of the function; the dynamic-state effects of section 3.4, item 5, are paired on every path; and every instruction's arguments are values of types that it accepts, where those are known. It runs after the translation and after every optimization, in the tests. In the first step it checks all but the pairing of the dynamic state and the types, which come with the optimizations; the bytecode back end checks the values tokens (section 4, item 3).
