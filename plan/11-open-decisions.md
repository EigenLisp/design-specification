# 11. Open Decisions

1. **Embedded architectures** beyond the current candidates (see [Embedded Architectures Under Review](09-embedded-architectures.md)).
2. **Order of embedded bring-up** relative to the desktop platforms.
3. **Phase 7.** A full review of the scope, naming and dependencies of the quantum extensions, before any planning.
4. **Calibrated implementations.** Which implementations are calibrated and run the libraries' result-comparison tests (proposed: SBCL and ECL), and the maximum of each bound for each function.
5. **Unums.** Whether and how to support unums (the universal numbers of Gustafson) in addition to IEEE 754.

   *Direction, agreed 2026-11-30.* Unums are additional numeric types, not replacements. They cannot replace integers, ratios or `(complex rational)`, which are exact and unbounded. Replacing the floating-point types would conflict with the priority given to IEEE 754, with interoperation with BLAS, LAPACK and GPUs, and with hardware speed. Posits also fit the floating-point model of the standard (a fixed precision for each type) only loosely, because their precision tapers with magnitude.

   Questions:
   - **Type.** Type I (a variable-width superset of IEEE 754, with ubounds for intervals), Type II (projective reals, based on tables), or Type III (posits and valids). Posits are the only type with a ratified standard: the Posit Standard (2022) of the Posit Working Group.
   - **Quire.** Whether to include the quire (exact fused dot products), which that standard defines and which suits linear algebra.
   - **Location.** As new numeric types in EigenLisp Core (VLM primitives, with Metamachine descriptions of any posit hardware instructions), as a portable library in EigenLisp Libraries, or both.
   - **Conformance.** The position of unum types in the type system. The HyperSpec entry for the type `float` names only `short-float`, `single-float`, `double-float` and `long-float`, and neither permits nor forbids other subtypes of `float`. The alternatives are additional subtypes of `float`; a further subtype of `real` beside `rational` and `float`; or a numeric type outside the standard numeric tower. Each alternative must be checked against the standard, including whether `rational` and `float` exhaust `real`, and against floating-point contagion, `coerce`, the reader and the printer.
   - **Precisions.** Which precisions to support (for example posits of 8, 16, 32 and 64 bits).
6. **Quicklisp in the WebAssembly build for browsers.** Browsers provide no raw TCP sockets. Either the Quicklisp client fetches through the host (the `fetch` interface of the browser), or Quicklisp is not supported there.
7. **Fortran baseline** (see [Project Goals](01-project-goals.md)).
   - **Compilers and options.** Candidates:
     - gfortran
     - LLVM Flang
     - NVIDIA nvfortran
     - the Intel Fortran compiler. The current Intel compiler is ifx; the classic compiler ifort is believed to be discontinued (unverified).
     - the Cray Compiling Environment (CCE), now a product of HPE. It is believed to be distributed mainly with HPE Cray systems (unverified); whether the project can obtain access to it is to be confirmed.
   - **Benchmark set.** Candidates:
     - the Polyhedron Fortran Benchmarks, the leading candidate: designed to compare Fortran compilers, now hosted at fortran.uk, and also packaged for the Phoronix Test Suite
     - the floating-point programs of SPEC CPU that are written in Fortran. SPEC CPU requires a license, which is believed to be paid (unverified).
     - the NAS Parallel Benchmarks (NPB), which include Fortran versions; useful for parallel performance
     - kernels specific to the project, where the suites do not cover its workloads
   - **Hardware.** The machines on which the ratio is measured.
8. **Conduct reporting contact.** Deferred until the first maintainer other than the lead is accepted into the maintainer body (see [Decisions](02-decisions.md), 2.6).
9. **Alternatives to finite-state transducers** as the fixed class of the metamachine, should that class prove insufficient (see [Phase 1](phases/1-metamachine.md)).
10. **Representative benchmark suite** (see [Phase 6](phases/6-validation.md), *Representative Benchmark Suite*).
   - **Sampled or generated forms.** Forms taken from the corpus are realistic, but depend on their libraries and may not terminate alone. Forms generated from the measured frequencies are self-contained, but are realistic only as far as the generator makes them so.
   - **Static or dynamic frequency.** How often an operator occurs in source code is not how often it runs. Counts made by running the test suites of the corpus, under an implementation that can count calls, measure the second.
   - **Level of counting.** Whether uses are counted in the source as written, or after macroexpansion, which counts the special operators and functions that the macros of the community expand into.
   - **Implementations.** Which implementations count as actively maintained, and on which hosts they are measured. Candidates are SBCL, Clozure CL, ECL, ABCL, Clasp, CLISP, LispWorks and Allegro CL; whether each is actively maintained is unverified. The licenses of LispWorks and Allegro CL may restrict the publication of benchmark results (unverified).
11. **EigenLisp Open Standards** (see [Phase 8](phases/8-open-standards.md)). To be decided when its research and design are complete:
    - **Status in other bodies.** Which status of a standard counts as finished in each body other than the W3C and the WHATWG, and which version of a format that a single project maintains.
    - **Candidates.** Whether any Candidate Recommendation of the W3C is admitted, and by what criterion. Parts of CSS in general use, and the current version of WebAssembly, have no higher status (see [Premises](04-premises.md), 4.11).
    - **Versions.** Which versions are implemented where more than one version of a standard is in force.
    - **Browser interfaces.** Which of the interfaces that the standards define for scripts in a browser are implemented by a library, and in what form.
    - **Division and order.** The division into libraries, the order of the work, and the representations that the libraries share, such as those of a document and of an RDF graph.
    - **Prefix.** Whether the libraries take the prefix `eigl-<library>`, as those of Phase 4 do (see [Naming and Identifiers](08-naming-and-identifiers.md), 8.2).
    - **Characters.** How the libraries behave on an implementation whose characters do not cover Unicode. The standard requires only that `char-code-limit` be at least 96 ([CLHS, CHAR-CODE-LIMIT](https://www.lispworks.com/documentation/HyperSpec/Body/v_char_c.htm)), while every XML processor must read UTF-8 and UTF-16 ([XML 1.0, 4.3.3](https://www.w3.org/TR/xml/#charencoding)).
    - **Testing.** The testing strategy for each standard, from the survey of its test suite (see [Phase 8](phases/8-open-standards.md), *Research and Design*, steps 4 and 5).
    - **Performance.** The benchmarks by which the optimization of the libraries is measured. The performance goal concerns numerical code (see [Project Goals](01-project-goals.md), 1.2).
12. **Compiler optimizations** (see [Compiler Optimizations](phases/3-compiler-optimizations.md), section 6).
    - **Redefinition and inlining.** How code that inlines a function, or relies on its inferred type, is invalidated or recompiled when the function is redefined, and which functions may be inlined.
    - **Bytecode.** Whether the bytecode back end also receives the simple optimizations of the SSA form.
