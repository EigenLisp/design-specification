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
