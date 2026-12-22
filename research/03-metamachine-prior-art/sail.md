# Sail

## Subject

Sail, a language for the semantics of instruction-set architectures, and its models, in particular the Sail RISC-V model.

## Sources

1. A. Armstrong, T. Bauereiss, B. Campbell, A. Reid, K. E. Gray, R. M. Norton, P. Mundkur, M. Wassell, J. French, C. Pulte, S. Flur, I. Stark, N. Krishnaswami and P. Sewell, "ISA Semantics for ARMv8-A, RISC-V, and CHERI-MIPS", *Proc. ACM Program. Lang.* 3, POPL, Article 71, January 2019. DOI 10.1145/3290384. Verified 2026-12-22 for its abstract and introduction.
2. Sail README, opam package `sail`, versions 0.15 to 0.20.2 (https://ocaml.org/p/sail/latest). Verified 2026-12-22.
3. A. Armstrong, "The State of Sail", slides, SpISA 2019, 2019-09-13. Verified 2026-12-22 for its summary table.

## Findings

1. Sail describes the architectural behaviour of machine instructions. It resembles vendor pseudocode, but is precisely defined: a first-order imperative language with lightweight dependent types for numeric values and bit-vector lengths, checked with the Z3 SMT solver (source 2).
2. From a Sail specification, the tools generate executable emulators in C and OCaml, usable as reference models in testing; theorem-prover definitions in Isabelle, HOL4 and Coq; models for the relaxed-memory tools RMEM and isla-axiomatic; documentation fragments; and, in progress, a SystemVerilog reference model (source 2).
3. Models exist for Arm-A (translated automatically from Arm's internal ASL reference), RISC-V, CHERI RISC-V, CHERIoT, MIPS and CHERI-MIPS, IBM POWER fragments, and an x86 model derived from the ACL2 x86isa model (source 2). The RISC-V model has been adopted by RISC-V International (source 2), boots several operating systems, and is validated against the RISC-V conformance tests (sources 1 and 3).
4. Source 1 proves in Isabelle the correctness of a functional characterization of ARMv8-A address translation, and proves on paper the soundness of the core of the Sail type system.

## Relevance to EigenLisp

1. The plan names the Sail RISC-V model as the reference against which the Metamachine's RISC-V description is checked (Phase 1, deliverables; Phase 6). Its C emulator can serve as the oracle for differential testing of the code generated from the Metamachine description.
2. Sail's generation of both executable models and theorem-prover definitions from one specification parallels the plan's intention to link the Metamachine description language to the formal definitions mechanized in ACL2 (Phase 6). Sail has no ACL2 backend (as far as source 2 states); the ACL2 x86isa model, from which Sail's x86 model is derived, is a further precedent for ISA models in ACL2.
3. Dependent types for bit-vector lengths are a precedent for the static checking of field widths and operand sizes in the Metamachine description language.

## Open Questions

1. The licenses of Sail and of the Sail RISC-V model are not checked in this survey; they are expected to be permissive (unverified). The license audit (item 11) determines whether the model may be vendored or only used as an external oracle.
2. The ACL2 x86isa model is not surveyed here; it is relevant to Phase 6 and should be surveyed with the formal foundations (item 6).
