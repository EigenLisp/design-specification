# 6. Formal Foundations

Item 6 of the scope of [Phase 0](../../plan/phases/0-research.md): groundwork for the equivalence proofs of Phase 6.

## Documents

| Document | Subject |
|---|---|
| [acl2-machine-models.md](acl2-machine-models.md) | Interpreter-style machine models in ACL2; the x86isa books |
| [acl2r.md](acl2r.md) | ACL2(r) and the real numbers |
| [candidate-definitions.md](candidate-definitions.md) | Candidate definitions of metamachine, automata-generator and their equivalence |

## Summary

1. ACL2 supports the plan's method: total, clocked interpreters over descriptions represented as data, with exact rational probabilities. The x86isa books show the method at the scale of a full instruction set, and are a candidate reference model for x86-64.
2. ACL2(r) is needed only for statements involving real numbers or measures on infinite sequences, which the plan defers, with the probabilistic class, to the review of Phase 7 (decided 2026-12-22).
3. The candidate definitions expose a decision the plan does not yet make: the class of the metamachine itself must be restricted separately from the class of the automata it defines, or every case of the theorem reduces to mutual simulation.
