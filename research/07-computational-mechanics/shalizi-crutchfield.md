# Shalizi and Crutchfield: Causal States and ε-Machines

## Subject

The foundations of computational mechanics: causal states, ε-machines, and their optimality and uniqueness.

## Sources

1. C. R. Shalizi and J. P. Crutchfield, "Computational Mechanics: Pattern and Prediction, Structure and Simplicity", arXiv:cond-mat/9907176. Version history: v1 submitted 1999-07-13, v2 revised 2000-06-19. Journal reference given by arXiv: *Journal of Statistical Physics* 104 (2001), 816–879; DOI 10.1023/A:1010388907793. The authors' publication page gives the pages as 817–879. Santa Fe Institute Working Paper 99-07-044. Verified 2026-12-22 for the version history, journal reference, abstract and table of contents of v2. Differences between v2 and the published version: not determined.
2. C. R. Shalizi and J. P. Crutchfield, "Pattern Discovery and Computational Mechanics", arXiv:cs/0001027, v1 2000-01-27, Santa Fe Institute Working Paper 00-01-008. Verified 2026-12-22 for its abstract and contents. Journal reference: none found.

## Findings

1. **Causal states.** Two histories of a stationary stochastic process are equivalent when they induce the same conditional distribution over futures. The equivalence classes are the process's causal states.
2. **ε-machine.** The ε-machine of a process consists of its causal states and the transitions between them, labelled by the symbol emitted and its probability. Source 1 shows that this representation is the minimal one consistent with accurate prediction.
3. **Optimality and uniqueness.** Among all predictive representations (sets of effective states), the causal states are optimally predictive, minimal in statistical complexity, and unique: any other minimal optimal representation is equivalent to them (source 1; summarized in source 2).
4. **Properties.** ε-machines are unifilar: the current causal state and the next symbol determine the next causal state. The statistical complexity of a process is the Shannon entropy of the distribution over its causal states, a measure of the information it stores.
5. **Relation to automata theory.** Source 2 relates computational mechanics to formal language theory and grammatical inference: an ε-machine is a probabilistic, deterministic (unifilar) automaton, and its topological reduction (ignoring probabilities) is a deterministic finite automaton when the number of causal states is finite.

## Relevance to EigenLisp

1. Phase 6 includes ε-machines among the classes of automata for the equivalence of metamachines and automata-generators. The plan's notion of equivalence for ε-machines, isomorphism, rests on the minimality and uniqueness established in source 1; unifilarity underlies its coincidence with probabilistic bisimilarity.
2. The formal definitions of Phase 0, item 6, require a definition of ε-machines in the terms used for the other classes (states, alphabet, transition function). Source 1 gives the definition for stationary processes over bi-infinite sequences; the plan restricts statements to finite words.

## Open Questions

1. Whether the published version of source 1 differs from arXiv v2 is not determined.
2. The plan states that equivalence of ε-machines coincides with isomorphism "by their minimality and uniqueness". Source 1 establishes uniqueness up to equivalence of the causal-state partition. Whether that equivalence is isomorphism of the labelled transition structure in the sense used in Phase 6 must be stated precisely in the formal definitions (item 6).
