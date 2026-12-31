# Phase 3: Compiler Optimizations

## Status

Added 2026-12-29. This document plans the optimizing compiler of EigenLisp Core, which serves the performance goal (see [Project Goals](../01-project-goals.md), 1.2) and the optimizations listed in [Phase 3](3-core.md), *Optimizations for Scientific Code*. The work proceeds while Core is completed (see [Decisions](../02-decisions.md), 2.9, item 5), and each optimization is added as measurement shows that it improves the code produced from user code (decision 2.23). The architecture of section 1 is decided, and the representations of its first step are specified in the [draft of the intermediate representations](../../specification/compiler-ir-v0.md), whose draft 1 records what the implementation of the first step settled (common-lisp-core #30 and #31). The first step met its acceptance on 2026-12-30, in the [twenty-third run of ansi-test](../../results/ansi-test/run-2026-12-30-23/README.md).

## 1. Architecture

Decided 2026-12-29.

1. **Pipeline.** The compiler translates source code, after macroexpansion, into a high-level intermediate representation that keeps the forms of the program with their lexical environments and declarations. It translates that representation into an intermediate representation in static single-assignment (SSA) form: a control-flow graph of basic blocks, whose values are typed. The optimizations of section 3 are performed on the SSA form, from which two back ends produce code.
2. **SSA from source.** The SSA form is built from the source, through the high-level representation, and not from bytecode, so that it keeps the types, the declarations and the structure that bytecode does not record. The alternative, rejected, was to build it by lifting the bytecode of the current compiler, which would have been quicker to begin but would have lost that information.
3. **Back ends.** The bytecode back end remains, for every host and for the FASL format (decision 2.22, item 5). The native back end allocates registers and encodes instructions by the encoders that the Metamachine generates from the instruction-set descriptions of the targets (decision 2.22, item 4), in place of the copied templates of the first stages of decision 2.22, item 6, which remain for code that the optimizing compiler does not translate.
4. **Semantics to respect.** The intermediate representations respect special variables and their bindings, non-local exits and `unwind-protect`, multiple values, the redefinition of functions, and the points at which the collector can run.
5. **Redefinition and inlining.** The compiler assumes the definition or the type of a global function only where the standard permits: a function of the package `COMMON-LISP`, which a conforming program may not define, undefine or bind as a function ([CLHS 11.1.2.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/11_abab.htm), item 2); under `compile-file`, a function defined in the same file and not declared `notinline`; a function declared `inline`, whose definition must be the same at run time ([CLHS 3.2.2.3](https://www.lispworks.com/documentation/HyperSpec/Body/03_bbc.htm)); and the type that an `ftype` declaration gives. Every other call goes through the function cell of its name, so that a redefinition takes effect, and no compiled code needs to be invalidated when a function is redefined.
6. **Both back ends.** The optimizations of section 3 are performed on the SSA form, before either back end, so that bytecode receives them as native code does, except register allocation and the lowering to SIMD instructions (section 3, items 3 and 6), which concern the registers and instructions of a target.

## 2. Foundations

1. **SSA construction.** The SSA form is built during translation, by the algorithm of M. Braun, S. Buchwald, S. Hack, R. Leißa, C. Mallon and A. Zwinkau, "Simple and Efficient Construction of Static Single Assignment Form", *Compiler Construction (CC 2013)*, LNCS 7791, pp. 102–122, Springer, 2013 (https://doi.org/10.1007/978-3-642-37051-9_6), which translates an abstract syntax tree or bytecode directly into SSA form, without a prior analysis. Verified 2026-12-29.
2. **Dominance and the control-flow graph**, with the analyses that the optimizations need, such as liveness.
3. **Maps of the registers.** At each point at which the collector can run, the native back end records which registers and slots of the frame hold tagged values, so that native code may keep values in registers across such points. This ends the deferral of decision 2.22, item 3.

   How long a variable keeps its value reachable by the collector was deferred until the allocator exists, since the maps decide it in native code. **Decided 2026-12-31:** choice (1) below, at every setting of the optimization qualities; values that are not the values of variables stay reachable only until their last use ([native back end, draft 0](../../specification/native-backend-v0.md), section 9, question 3). The standard does not specify when an object becomes garbage, so the choice is one of design, between: (1) until the variable's scope ends, as both compilers now keep values that are stored in locals, and as the Core test `WEAK-POINTERS` expects; (2) until the variable's last use, by liveness; (3) by the `debug` quality, until the last use at low settings and until the scope ends at high settings; and (4) until the last use, with an operator by which a program keeps an object reachable to a given point. Choice (1) gives weak pointers a behavior independent of optimization and lets a debugger show every variable, at the cost of registers and slots of the frame that hold dead values. Under choice (1), the bytecode back end does not share a local between the values of variables whose scopes overlap. Before the choice was made, a prototype that shared them by liveness was 2 to 3% faster on the workloads of the benchmarks, and failed `WEAK-POINTERS` ([results/benchmarks](../../results/benchmarks/README.md)).
4. **Checking.** A checker of the SSA form, a printer of both representations, and differential testing of the optimizing compiler against the current compiler and the interpreter on the same programs (see [Phase 6](6-validation.md), *Correctness of Generated Code*).

## 3. Optimizations

In the order of their expected gain on numerical code. Each is a pass that can be turned off, so that its effect is measured on its own.

1. **Type inference and unboxed numbers.** Types are inferred from declarations and through the SSA form; double floats and fixnums are kept unboxed, inside loops too, and boxed only where they escape.
2. **Inlining and the simple optimizations.** Inlining of primitives, of local functions and of functions declared `inline`; constant folding, copy propagation, dead-code elimination, and global value numbering. The propagation of constants into their uses is the first of these, added in the first step so that the optimizing compiler is no slower than the current one (common-lisp-core #31).
3. **Register allocation.** Linear scan on SSA form, as described by C. Wimmer and M. Franz, "Linear Scan Register Allocation on SSA Form", *Proceedings of the International Symposium on Code Generation and Optimization (CGO 2010)*, pp. 170–179 (https://doi.org/10.1145/1772954.1772979), in which the deconstruction of SSA form is part of the allocator's resolution phase. Verified 2026-12-29. Where it can, the allocator keeps a required parameter in the register or slot by which it arrives, instead of copying it, as the bytecode back end reads a required parameter from the arguments where it is used (common-lisp-core #31): each back end assigns storage in its own terms.
4. **Specialized arrays.** Inline access to the elements of specialized arrays, and elimination of bounds checks where the compiler proves the bounds, or under `(safety 0)`.
5. **Aliasing.** An analysis of aliasing, and the EigenLisp declaration that arrays do not overlap (see [Phase 3](3-core.md), *Optimizations for Scientific Code*).
6. **Loops.** Hoisting of invariant code, strength reduction and unrolling; then vectorization and lowering to the SIMD instructions of each target.
7. **Escape analysis.** Boxed numbers and closures that do not escape are allocated in the frame, not in the heap.

## 4. Measurement

1. **Each optimization** is measured before and after, natively and with bytecode only, by the benchmarks of Core ([results/benchmarks](../../results/benchmarks/README.md)), under decision 2.23.
2. **Numerical kernels.** The benchmarks gain kernels on which the performance goal is judged: a dot product, the multiplication of matrices, a stencil and a fast Fourier transform, beside the current workloads, and, in time, the benchmarks against Fortran (see [Phase 6](6-validation.md), *Performance*). The four kernels were added on 2026-12-30 (common-lisp-core #32), with SBCL as the reference until the baselines in Fortran are decided ([Open Decisions](../11-open-decisions.md), item 7); their first measurement is in [results/benchmarks](../../results/benchmarks/README.md).

## 5. Order of the Work

1. the high-level representation and the SSA form, with the checker and the printer, producing bytecode that the existing tests verify;
2. the native back end with the maps of the registers, at first with a simple allocation; its design begins once the Metamachine, whose encoders it uses, runs on Core (decision 2.9, item 4), and is drafted in the [native back end, draft 0](../../specification/native-backend-v0.md), for review;
3. the optimizations of section 3, in order, each measured.

Targets other than x86-64 come in through their instruction-set descriptions in the Metamachine.
