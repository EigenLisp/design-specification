# Phase 1: EigenLisp Metamachine

## Definition

A *metamachine* is a generic automaton whose instruction set defines the instruction sets of other automata; it is the hardware-design analogue of metaprogramming. This is a working definition; the formal definition is part of Phase 0.

## Description Language

The description language is hosted in Lisp. One description is written for each instruction-set architecture, and covers:

- register files and other state
- instruction encodings and operand modes
- formal semantics, as expressions in the manner of register-transfer languages
- optionally, pipeline and timing models

Open question for Phase 0: whether the description language separates a meta level from an object level, in the manner of the M-expressions and S-expressions of McCarthy and of the two levels of the ALGOL 68 grammar (see [Phase 0](0-research.md), item 3).

## Generators

The following are generated from a single description:

- an assembler (encoder) and a disassembler
- the native code-emission backend of the EigenLisp Core compiler
- the VLM bytecode interpreter loop for each host instruction-set architecture, with superinstructions in the manner of vmgen
- an instruction-level simulator, together with semantic test vectors

The bytecode of the VLM is described as one more automaton, so the interpreter and the native backends are produced by the same machinery. GPU instruction sets and intermediate representations are not described; the GPU backends use the foreign-function interface (see [Phase 5](5-gpu.md)).

## Restriction of the Description Language

The description language is restricted to a fixed, weak class, independent of the class of the automata it describes, so that the equivalence proofs of Phase 6 are not reduced to mutual simulation by Turing-complete machines. The fixed class is the finite-state transducers (decided 2026-12-22; alternatives are to be considered if it proves insufficient). If the description language adopts the notation of two-level grammars (consistent substitution of metanotions into hyper-rules), its metanotions range over finite domains only: every description then expands to a finite set of rules, a computation within the fixed class. Unrestricted two-level grammars generate every recursively enumerable set and are excluded.

## Implementation

The Metamachine is written in portable Common Lisp. It is developed and tested first on SBCL on Linux, and is also tested on LispWorks 8.1 on Windows.

## Further Descriptions

1. **Embedded candidates.** Cortex-M (Thumb, 32-bit) and RV32 require descriptions of their own, separate from those of AArch64 and RV64.
2. **WebAssembly.** The description language must be able to describe a typed stack machine with structured control flow, as well as register machines.

## Deliverables

Working descriptions of the VLM bytecode, RISC-V, x86-64 and WebAssembly. The RISC-V description is checked against the Sail RISC-V model, and the WebAssembly description against the official WebAssembly test suite.
