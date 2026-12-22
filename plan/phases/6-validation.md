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

## Hardware

Testing covers every instruction-set architecture and platform, including the iOS and Android builds compiled ahead of time; Android is tested on devices or emulators with 16 KB pages. The Raspberry Pi 5 serves for Linux on AArch64, and the Raspberry Pi Pico 2 for both Cortex-M33 and RV32.

## WebAssembly

The WebAssembly build runs in continuous integration in the major browsers and in at least one standalone runtime.

## Ecosystem

The test suite of ASDF, and a Quicklisp test that installs Quicklisp and loads a representative set of systems, run in continuous integration on the desktop platforms.

## Libraries

Acceptance tests run on EigenLisp Core, and portability is checked from a single host with cl-feature-matrix (`assert-portable` in continuous integration), for both Phase 4 and Phase 5. Results are checked at run time against MPFR, within each implementation's calibrated bounds and recorded differences.

## Reproducibility of the Bootstrap

Rebuilding Core from the seed reaches the same fixed point on every platform, including the Core images built for the delivery-only targets.

## Self-Hosting of the Metamachine

The Metamachine compiled by Core generates output identical to that of the Metamachine hosted by SBCL, for every architecture description.

## Formal Foundations

The equivalence of metamachines and automata-generators is proved formally, in automata theory.

1. **Definitions.** The working definition of *metamachine* (Phase 0 glossary, Phase 1) is made formal, and *automata-generator* is defined formally. Neither is a standard term, so the meaning of the theorem rests on these definitions. The metamachine and the automata-generator themselves belong to a fixed class, the finite-state transducers, independent of the class of the automata they define (decided 2026-12-22; alternatives are to be considered if it proves insufficient); see [Phase 1](1-metamachine.md), *Restriction of the Description Language*, and the [candidate definitions](../../research/06-formal-foundations/candidate-definitions.md). The generative and analytic metamachines of Schorre are a historical precedent for the pair (see [Premises](../04-premises.md), 4.1).
2. **Equivalence.** The notion of equivalence is stochastic process equivalence. For every metamachine there exists an automata-generator that produces the same family of automata, and conversely. Two generated automata are equivalent when they assign the same probability to every finite word. Two transducers are equivalent when they define the same stochastic mapping from inputs to outputs, that is, the same conditional distribution of outputs given inputs. For the non-probabilistic classes, this reduces to language equivalence or, for transducers, to equality of the input-output relations. For ε-machines it coincides with isomorphism, by their minimality and uniqueness, and, since they are unifilar, with probabilistic bisimilarity. Decided.
3. **Classes.** The equivalence is stated and proved separately for each class of generated automata, up to the recursively enumerable languages, and each trivial case is recorded:
   - finite automata (regular languages), with finite transducers for instruction encodings
   - deterministic pushdown automata (deterministic context-free languages)
   - pushdown automata (context-free languages)
   - linear-bounded automata (context-sensitive languages)
   - total Turing machines (recursive languages)
   - Turing machines (recursively enumerable languages); this case is expected to be trivial, by mutual simulation. By the result of Sintzoff (1967), two-level grammars generate every recursively enumerable set, so they belong to this class and are a candidate formalism for the automata-generator side of the proof (see [Phase 0](0-research.md), item 3).
   - probabilistic automata, including finite-state ε-machines acting as transducers, in the sense of the work of Görnerup and Crutchfield, in which a meta-machine is a connected set of ε-machines closed under composition. The proof also relates the EigenLisp metamachine to that notion. Infinite-state ε-machines are out of scope (see [Out of Scope](../10-out-of-scope.md)).
4. **Method.** Each case is proved by construction in both directions. The proofs concern the constructions, not the decision of equivalence for two given machines, which is undecidable for Turing-complete automata (Rice's theorem).
5. **Mechanization.** The proofs are mechanized in ACL2, and the formal definitions are linked to the description language of the EigenLisp Metamachine, so that the implementation can be checked against them. The logic of ACL2 is first-order and total, so non-terminating machines (the recursive and recursively enumerable cases) are modelled by clocked, step-indexed interpreters. For the probabilistic class, transition probabilities are exact rationals, and statements concern the probabilities of finite words. Any statement that requires real numbers or measures on infinite sequences requires ACL2(r) or a restatement.
