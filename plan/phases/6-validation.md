# Phase 6: EigenLisp Validation

Validation runs continuously, and gates each release.

## Conformance

The community ansi-test suite.

## Correctness of Generated Code

Metamachine descriptions are checked against reference models (the Sail RISC-V model), and the interpreter is tested differentially against native code.

## Evaluator Modes

The same forms, evaluated at the REPL and through `eval` under `:compile` (bytecode and, where permitted, native code) and under `:interpret`, yield the same results.

## Numerical Correctness

Results are checked against reference results from LAPACK and MPFR. GPU results are checked against CPU results within stated tolerances.

## Performance

Benchmarks are run against SBCL, LispWorks, and baselines in C, Fortran and CUDA.

Each benchmark in the agreed set for the performance goal (see [Project Goals](../01-project-goals.md)) is written with the same algorithm in EigenLisp and in Fortran. The Fortran program is built with every baseline compiler and its options, under strict IEEE 754 semantics. Continuous integration records the ratio *r* (EigenLisp run time divided by the best Fortran run time) and classifies each benchmark as competing, outperforming or missing. Results under relaxed mathematics are reported separately. Published benchmark results, such as the tables of Polyhedron, are often obtained with fast-math options and are therefore not comparable; the project runs the suites itself under both settings.

### Representative Benchmark Suite

Added 2026-12-29. Beside the numerical benchmarks, a suite measures Common Lisp as the community uses it, as a fair baseline for every actively maintained implementation, after the manner of benchmarks of random circuits for quantum computers, which no one device is tuned for.

1. **Content.** The suite is a sample of top-level forms, drawn at random from a fixed seed, that covers the whole of the standard: every function, macro and special operator of the package `COMMON-LISP` occurs at least once, except those whose effect is interactive or depends on the environment (such as `ed`, `inspect`, `dribble` and `break`), which are listed with the suite. Beyond that floor, each feature occurs in proportion to how much the community uses it.
2. **Measure of use.** The frequency of use of each operator is measured on a corpus of community code, the projects of a dated Quicklisp dist being the first candidate.
3. **Conformance.** Every form is conforming code that terminates, so that every conforming implementation runs the whole suite. The results of each form are compared across implementations, so the suite also serves as a differential test of conformance.
4. **Reporting.** Times are reported for each form and in total, weighted by frequency of use, for each implementation and version, under the same optimization settings, with EigenLisp both native and in bytecode.
5. **Reproducibility.** The corpus, the measured frequencies, the seed, the generator and the generated suite are published, so that anyone can regenerate the suite and repeat the measurement.

The open questions are recorded in [Open Decisions](../11-open-decisions.md), item 10.

## Hardware

Testing covers every instruction-set architecture and platform, including the iOS and Android builds compiled ahead of time; Android is tested on devices or emulators with 16 KB pages. The Raspberry Pi 5 serves for Linux on AArch64, and the Raspberry Pi Pico 2 for both Cortex-M33 and RV32.

## WebAssembly

The WebAssembly build runs in continuous integration in the major browsers and in at least one standalone runtime.

## Ecosystem

The test suite of ASDF, and a Quicklisp test that installs Quicklisp and loads a representative set of systems, run in continuous integration on the desktop platforms.

## Libraries

Acceptance tests run on EigenLisp Core, and portability is checked from a single host with cl-feature-matrix (`assert-portable` in continuous integration), for Phases 4, 5 and 8. Numerical results are checked at run time against MPFR, within each implementation's calibrated bounds and recorded differences. The libraries of Phase 8 are tested against the official test suites of the standards that they implement (see [Phase 8](8-open-standards.md), *Testing*).

## Reproducibility of the Bootstrap

Rebuilding Core from the seed reaches the same fixed point on every platform, including the Core images built for the delivery-only targets.

## Self-Hosting of the Metamachine

The Metamachine compiled by Core generates output identical to that of the Metamachine hosted by SBCL, for every architecture description.

## Formal Foundations

The equivalence of metamachines and automata-generators is proved formally, in automata theory.

1. **Definitions.** The working definition of *metamachine* (Phase 0 glossary, Phase 1) is made formal, and *automata-generator* is defined formally. Neither is a standard term, so the meaning of the theorem rests on these definitions. The metamachine and the automata-generator themselves belong to a fixed class, the finite-state transducers, independent of the class of the automata they define (decided 2026-12-22; alternatives are to be considered if it proves insufficient); see [Phase 1](1-metamachine.md), *Restriction of the Description Language*, and the [candidate definitions](../../research/06-formal-foundations/candidate-definitions.md). The generative and analytic metamachines of Schorre are a historical precedent for the pair (see [Premises](../04-premises.md), 4.1).
2. **Equivalence.** For every metamachine there exists an automata-generator that produces the same family of automata, and conversely. Two generated automata are equivalent when they accept the same language; two transducers are equivalent when they define the same relation between inputs and outputs. Decided 2026-12-22, replacing stochastic process equivalence together with the probabilistic class (see [Phase 7](7-quantum-extensions.md), *Material Deferred to the Review*).
3. **Classes.** The equivalence is stated and proved separately for each class of generated automata, up to the recursively enumerable languages. In every case the metamachine and the automata-generator are finite-state transducers (item 1), so no case reduces to mutual simulation by Turing-complete machines:
   - finite automata (regular languages), with finite transducers for instruction encodings
   - deterministic pushdown automata (deterministic context-free languages)
   - pushdown automata (context-free languages)
   - linear-bounded automata (context-sensitive languages)
   - total Turing machines (recursive languages)
   - Turing machines (recursively enumerable languages)
4. **Method.** Each case is proved by construction in both directions. The proofs concern the constructions, not the decision of equivalence for two given machines, which is undecidable for Turing-complete automata (Rice's theorem).
5. **Mechanization.** The proofs are mechanized in ACL2, and the formal definitions are linked to the description language of the EigenLisp Metamachine, so that the implementation can be checked against them. The logic of ACL2 is first-order and total, so non-terminating machines (the recursive and recursively enumerable cases) are modelled by clocked, step-indexed interpreters.
