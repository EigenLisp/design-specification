# Phase 7: Quantum Extensions

## Status

This phase is not planned. It records the intended scope only, and requires a full review before any part of it is adopted.

## Intended Scope

1. **Quantum metamachines.** The EigenLisp Metamachine is extended to describe and generate quantum automata and quantum instruction sets.
2. **Virtual Quantum Lisp Machine.** The EigenLisp VLM is extended to a virtual machine for quantum computation and for hybrid classical-quantum computation.
3. **Quantum Common Lisp.** EigenLisp Core is extended toward a language standard for a Quantum Common Lisp.
4. **Quantum standard libraries.** EigenLisp Libraries is extended with standard libraries for quantum computing.

## Single Top-Level Interface

A single top-level interface for classical and quantum computing is a desired property, which may prove impractical. The user works in one top-level REPL, which determines for each interaction whether to pass it to a classical REPL or to a quantum REPL.

The review is to address:

- how the top level makes that determination: by form, by type, by context or by explicit request
- how hybrid classical-quantum programs cross the boundary
- what printing or inspecting a quantum value means, given that observing it on quantum hardware is a measurement
- how the dispatch of the quantum REPL fits the model of `eigl:*evaluator-mode*`

## Research Track: Quantum-Controlled Quantum Recursion

The intended basis of the quantum REPL is recursion whose control flow is itself quantum. This is an active area of research, and the project may need to develop and test the theory itself. The initial literature for the review:

1. Mingsheng Ying. "Quantum Recursion and Second Quantisation." arXiv:1405.4443 [quant-ph], v1 2014-05-17, v2 2014-08-06. https://doi.org/10.48550/arXiv.1405.4443. No journal reference found. Gives the semantics of quantum recursion by second quantisation and Fock spaces. Also developed as chapter 7, "Quantum recursion", of Mingsheng Ying, *Foundations of Quantum Programming* (Morgan Kaufmann, 2016; ISBN 9780128025468 according to the O'Reilly listing; publisher and year unverified).
2. Mingsheng Ying, Nengkun Yu and Yuan Feng. "Defining Quantum Control Flow." arXiv:1209.4379 [quant-ph], v1 2012-09-19. https://doi.org/10.48550/arXiv.1209.4379. No journal reference found. Introduces quantum guarded commands, quantum choice and quantum recursion.
3. Costin Bădescu and Prakash Panangaden. "Quantum Alternation: Prospects and Problems." In *Proceedings of the 12th International Workshop on Quantum Physics and Logic (QPL 2015)*, EPTCS 195, pp. 33–42, 2015. https://doi.org/10.4204/EPTCS.195.3. arXiv:1511.01567.
4. Zhicheng Zhang and Mingsheng Ying. "Quantum Register Machine: Efficient Implementation of Quantum Recursive Programs." *Proc. ACM Program. Lang.* 9, PLDI, Article 180 (June 2025), published 2025-06-10. https://doi.org/10.1145/3729283. arXiv:2408.10054 [quant-ph]: v1 2024-08-19; v3 2025-06-14 is the extended version of the PLDI 2025 publication (63 pp.). The PACMPL version is cited; arXiv v3 contains the extended proofs.
5. Charles Yuan, Agnes Villanyi and Michael Carbin. "Quantum Control Machine: The Limits of Control Flow in Quantum Programming." *Proc. ACM Program. Lang.* 8, OOPSLA1, Article 94 (April 2024), 35 pp. https://doi.org/10.1145/3649811. arXiv:2304.15000 (v1 2023-04-28; v5 2024-03-26). arXiv v2 bore the title "Quantum Control Machine: The Limits of Quantum Programs as Data" and was framed differently; v5 or the PACMPL version is cited. Artifact: https://github.com/psg-mit/qcm-artifact.
6. Nicola Assolini and Alessandra Di Pierro. "A Denotational Semantics for Quantum Loops." arXiv:2506.23320, v1 2025-06-29. No journal reference or DOI found.

## Question for the Review

Whether quantum control is required for the quantum REPL, or only desirable. The established model of quantum data with classical control (Selinger) supports a quantum REPL with classical dispatch and quantum data. Quantum-controlled recursion is required only if the control state of the REPL itself must be in superposition. A quantum REPL with classical control may serve as a practical baseline while the research track proceeds.

## Quantum Programming Languages for Reference

The current status of each is to be checked during the review:

- Q# (Microsoft)
- OpenQASM (IBM and the OpenQASM community)
- Quil, with the compiler quilc and the simulator QVM (Rigetti), both written in Common Lisp
- Silq (ETH Zurich)
- Quipper (embedded in Haskell)
- QCL, the Quantum Computation Language of Bernhard Ömer
- Blackbird and Strawberry Fields (Xanadu; photonic quantum computing)
- Python frameworks such as Qiskit and Cirq

## Naming Questions for the Review

- "Quantum Common Lisp" would be abbreviated QCL, which is the name of Ömer's language.
- The working names in this phase do not yet follow the rule that every component carries the prefix "EigenLisp".

## Material Deferred to the Review

The following material was removed from the classical phases on 2026-12-22, and is to be reconsidered in the review of quantum metamachines:

1. **Computational mechanics.** ε-machines and ε-transducers, and the meta-machines of Görnerup and Crutchfield (sets of ε-machines closed under composition), with the relation of that notion to the EigenLisp metamachine. The survey of Phase 0 is kept in [research/07-computational-mechanics](../../research/07-computational-mechanics/).
2. **Probabilistic automata in the equivalence proofs.** The probabilistic class of automata, and stochastic process equivalence as the notion of equivalence, formerly part of [Phase 6](6-validation.md), *Formal Foundations*.
3. **Infinite-state ε-machines.** Extending the equivalence proofs to ε-machines with countably or uncountably infinite sets of causal states, and to measures on infinite sequences, formerly recorded as out of scope. Such an extension would probably require real analysis in the proof assistant (for example ACL2(r)) or a different formal setting.
