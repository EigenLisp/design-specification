# Barnett and Crutchfield: ε-Transducers

## Subject

The extension of computational mechanics from processes to channels between processes: the ε-transducer.

## Sources

1. N. Barnett and J. P. Crutchfield, "Computational Mechanics of Input-Output Processes: Structured Transformations and the ε-Transducer", arXiv:1412.2690. Verified 2026-12-22 for its abstract and contents (v3, dated 2016-01-26 on the arXiv stamp). Earlier versions, journal reference and DOI: not determined. A publication in the *Journal of Statistical Physics* (2015) is recalled but unverified.

## Findings

1. Source 1 extends causal states to communication channels between two processes, obtaining the ε-transducer: the optimal model of the stochastic mapping from input to output, analogous to the ε-machine of a single process.
2. It is presented as the first in a series on the structural information theory of memoryful channels, channel composition and related conditional information measures.
3. Its contents include infinite-state ε-transducers (the "simple nonunifilar channel").

## Relevance to EigenLisp

1. The plan's notion of equivalence for transducers in Phase 6, identity of the conditional distribution of outputs given inputs, is the equivalence that ε-transducers are minimal for. Source 1 is therefore the reference for the transducer case, rather than the finitary process soup, which treats ε-machines as transducers informally.
2. The infinite-state case in source 1 bears on the topic recorded as out of scope in the plan (section 10).

## Open Questions

1. The publication status of source 1, and the differences between its arXiv versions and any published version, are not determined.
2. Whether the plan's Phase 6 should cite ε-transducers explicitly for the transducer case is a question for the formal definitions (item 6).
