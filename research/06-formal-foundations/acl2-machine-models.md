# ACL2 Machine Models

## Subject

The modelling of machines in ACL2 by interpreter-style operational semantics, as practised in the x86isa books, and its bearing on the mechanization of the Phase 6 proofs.

## Sources

1. ACL2 documentation, topic X86ISA and its subtopic Introduction (ACL2 community books, `books/projects/x86isa`). Verified 2026-12-22.
2. S. Goel, W. A. Hunt, Jr. and M. Kaufmann, "Engineering a Formal, Executable x86 ISA Simulator for Software Verification", in *Provably Correct Systems*, Springer, 2017, pp. 173–209. Verified 2026-12-22 for its abstract (via the ACL2 bibliography).
3. S. Goel, "A Quick Tour of the x86isa Books", ACL2 Workshop 2015, rump session slides. Verified 2026-12-22.
4. S. Goel, "The x86isa Books: Features, Usage, and Future Plans", arXiv:1705.01225 (ACL2 Workshop 2017). Verified 2026-12-22 for its references; version history and publication details not checked.
5. Y. Sohail and W. A. Hunt, Jr., "Updates on the Linux Capable ACL2 x86 Model", ACL2 Workshop 2025, slides. Verified 2026-12-22.

## Findings

1. **Interpreter-style semantics.** The x86isa model specifies instruction fetch, decode and execute as a step function on a machine state, and runs programs by iterating the step function (sources 1 and 3). The same model is used both to prove theorems about machine code and to execute it; it has been co-simulated regularly against physical x86 processors for validation (sources 1 and 2).
2. **Efficiency.** Single-threaded objects (stobjs) and abstract stobjs give the model mutable state for execution while preserving a functional logical semantics (sources 1 and 4). Source 3 reports execution speeds of the order of millions of instructions per second.
3. **Scope.** The model covers 64-bit mode and a large part of the instruction set, and can boot Linux (source 5). It is distributed under the BSD 3-Clause License as part of the ACL2 community books (source 3).
4. **Proof styles.** Source 4 cites Ray and Moore, "Proof Styles in Operational Semantics" (FMCAD 2004), and Ray, Hunt, Matthews and Moore, "A Mechanical Analysis of Program Verification Strategies" (*Journal of Automated Reasoning* 40(4), 2008), as the basis for reasoning about programs run on such models (unverified beyond the citations).
5. **Derivatives.** The Sail x86 model is derived from the ACL2 x86isa model (see [Sail](../03-metamachine-prior-art/sail.md)).

## Relevance to EigenLisp

1. The plan mechanizes the Phase 6 proofs in ACL2 and models non-terminating machines by clocked, step-indexed interpreters. The x86isa model is a large-scale instance of the same technique: a step function and a run function with an explicit step count.
2. The x86isa model is a candidate reference model for the Metamachine's x86-64 description, in addition to the Sail RISC-V model for RISC-V. Its license (BSD 3-Clause) is compatible with the MIT License, subject to the license audit (item 11).
3. The plan links the Metamachine description language to the formal definitions in ACL2. A Metamachine description that is ordinary Lisp data can be read by ACL2 directly if it stays within ACL2's subset of Common Lisp, which argues for keeping the description data (not its generators) within that subset.

## Open Questions

1. Whether to generate an ACL2 model from each Metamachine description (as Sail generates theorem-prover definitions), or to write the ACL2 interpreter once for the description language and apply it to every description, is a design question for Phases 1 and 6.
