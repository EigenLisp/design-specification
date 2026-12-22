# Schorre: The META Metacompilers

## Subject

The META family of metacompilers of D. V. Schorre (META I, META II) and its successor TREE-META, and the generative and analytic metamachines that preceded them.

## Sources

1. D. V. Schorre, "META II: A Syntax-Oriented Compiler Writing Language", *Proceedings of the 19th ACM National Conference*, 1964, pp. 41.301–41.3011. Verified 2026-12-22 from a scan of the paper (opening section).
2. "TREE META: A Meta Compiler System for the SDS 940", working draft, Stanford Research Institute, 1967-12-29. Verified 2026-12-22 for its historical account; authorship not checked.
3. D. Long, "META II: Digital Vellum in the Digital Scriptorium", *ACM Queue*, 2015. Unverified beyond its summary.
4. D. V. Schorre, "A Syntax-Directed SMALGOL for the 1401", ACM National Conference, Denver, 1963, which describes META I. Recorded as unavailable by source 2; not consulted.

## Findings

1. **Metamachines.** According to source 2, Schorre described two metamachines, one generative and one analytic; the generative machine was implemented and produced random algebraic expressions. His original interpreters and metamachines were written directly in a pseudo-machine language.
2. **META I and META II.** META I, the first metacompiler, was implemented on an IBM 1401 at UCLA in January 1963. META II was bootstrapped from META I in the spring of 1963, and is written in its own language: the META II compiler is a META II program, and compiling it reproduces itself.
3. **Notation.** A META II program consists of syntax equations, resembling Backus normal form, into which output instructions are inserted. Each equation is a recognizer, evaluated left to right with ordered alternatives and a repetition operator; left recursion is not supported.
4. **Target.** META II emits assembly language for a small stack-oriented pseudo-machine (the "META II machine"), not for the host hardware. The output of a compiler written in META II therefore runs on an interpreter of that machine.
5. **TREE-META.** TREE-META (SRI, 1967) adds the construction of trees during parsing and separate unparsing rules that generate code from the trees (unverified beyond the title and historical section of source 2).

## Relevance to EigenLisp

1. The META line establishes three practices that the plan adopts: a language description from which a translator is generated; a self-describing system that reproduces itself (compare the bootstrap fixed point of Phase 3 and the self-hosting of the Metamachine in Phase 6); and a target that is a small virtual machine rather than hardware (compare the VLM).
2. The pair of generative and analytic metamachines corresponds to the pair of automata-generator and metamachine in the equivalence proofs of Phase 6 (see premise 4.1).
3. The separation in TREE-META between recognition (building a tree) and generation (unparsing rules) corresponds to the separation, in the Metamachine, between decoding and the generators that emit code.

## Open Questions

1. Whether Schorre's generative and analytic metamachines were described formally, and in what terms, is not known; the paper on META I is unavailable.
2. The order list of the META II machine (figures 2 to 4 of source 3) has not been compared with the instruction set planned for the VLM.
