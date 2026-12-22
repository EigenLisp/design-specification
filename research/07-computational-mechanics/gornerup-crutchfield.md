# Görnerup and Crutchfield: ε-Machines as Transducers and Meta-Machines

## Subject

The finitary process soup, a model in which ε-machines act as transducers and interact by composition; and the meta-machine, a set of ε-machines closed under composition.

## Sources

1. J. P. Crutchfield and O. Görnerup, "Objects that Make Objects: The Population Dynamics of Structural Complexity", *Journal of the Royal Society Interface*, 2006. Verified 2026-12-22 for its opening section; volume and pages not checked.
2. O. Görnerup and J. P. Crutchfield, "Hierarchical Self-Organization in the Finitary Process Soup", arXiv:nlin/0603001, v1 2006-03-01. Verified 2026-12-22 for its introduction and its section on ε-machines. Version history beyond v1, journal reference and DOI: not determined; the arXiv page consulted listed none.
3. O. Görnerup and J. P. Crutchfield, "Primordial Evolution in the Finitary Process Soup", arXiv:0704.3771. Verified 2026-12-22 for its abstract and its definition of meta-machines (section III.B). Version history, journal reference and DOI: not determined; the arXiv page consulted listed none.

## Findings

1. **ε-machines as transducers.** In the finitary process soup, each individual is a finitary ε-machine whose transition labels are read as input and output symbols. An ε-machine is then a transducer: a function from the strings it can read to the strings it produces (source 2). Its statistical complexity is the information it stores (source 1).
2. **Interaction by composition.** Two machines interact by functional composition, producing a third machine. Composition is not commutative (source 3). The population is a well-stirred flow reactor of interacting machines, with no externally imposed selection or variation (source 1).
3. **Meta-machines.** A meta-machine is a connected set of ε-machines that is closed under composition and produces all of its own members, with a path between every pair of members in the set's interaction graph (source 3, section III.B). Meta-machines are the self-maintaining, autocatalytic organizations that emerge in the soup.
4. **Hierarchy.** Global complexity in the soup arises from successively higher levels of organization, which appear spontaneously and are supported by relatively simple but general individuals (source 2).

## Relevance to EigenLisp

1. Phase 6 includes, among its classes of automata, finite-state ε-machines acting as transducers, in the sense of these sources, and requires the proof to relate the EigenLisp metamachine to the meta-machine of source 3. The definitions in source 3 (closure under composition, self-production, connectedness of the interaction graph) are the ones the formal definition must relate to.
2. The two notions differ in kind. A meta-machine in the sense of source 3 is a *set* of machines with a closure property under an operation; the EigenLisp metamachine is a *single* automaton whose instruction set defines other instruction sets. A relation between them can be sought by viewing the EigenLisp metamachine as an operator on descriptions, and asking for sets of descriptions closed under it (for example, the Metamachine together with the VLM it generates, which recompiles the Metamachine, as in the bootstrap of Phase 3).
3. The composition of transducers is the formal counterpart of the composition of generated tools (for example an assembler followed by a decoder) whose round-trip identity the Metamachine's test vectors check.

## Open Questions

1. The publication status of sources 2 and 3 is not determined, so differences between the arXiv versions and any published versions cannot be stated.
2. The relation proposed in item 2 of *Relevance* is a hypothesis for item 6 (formal foundations), not a finding.
