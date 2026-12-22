# Affix Grammars

## Subject

Affix grammars and their variants, as restricted forms of two-level grammars, and their bearing on the parametrization of the Metamachine description language.

## Sources

1. C. H. A. Koster, "Affix grammars", in J. E. L. Peck (editor), *ALGOL 68 Implementation*, North-Holland, 1971. Cited from sources 2 and 3; not read.
2. D. Crowe, "Generating parsers for affix grammars", *Communications of the ACM* 15(8), pp. 728–734, 1972. Verified 2026-12-22 for its abstract.
3. D. A. Watt, "The parsing problem for affix grammars", *Acta Informatica* 8, 1977. DOI 10.1007/BF00276181. Verified 2026-12-22 for its abstract and references.
4. C. H. A. Koster, "Affix Grammars over a Finite Lattice" (AGFL), described in C. H. A. Koster and E. Verbruggen, "The AGFL Grammar Work Lab", *Proceedings of the FREENIX Track, USENIX Annual Technical Conference*, 2002. Verified 2026-12-22 for section "Affix Grammars over a Finite Lattice".
5. "Affix grammar", Wikipedia. Read 2026-12-22; a secondary source, marked by the article itself as needing additional citations.

## Findings

1. **Definition.** The rules of an affix grammar are those of a context-free grammar in which parts of the nonterminals, the *affixes*, serve as arguments. An affix that occurs more than once in a rule must take the same value at every occurrence, as a metanotion of a two-level grammar must (source 5).
2. **Power of the general form.** Koster showed affix grammars equal in power to van Wijngaarden grammars, while being much better suited to parsing (source 2). They thus generate every recursively enumerable set, by Sintzoff's result for two-level grammars (see [ALGOL 68](algol-68-definition.md)).
3. **Parsing.** Koster proposed top-down parsing by recursive procedures; Crowe gave a bottom-up scheme (source 2). Watt showed the parsing problem for affix grammars to be closely related to that for context-free grammars, so that a context-free parser constructor generalizes to affix grammars by the addition of a preprocessor (source 3).
4. **The finite-domain form.** In the simplest form of affix grammar, affixes take values from finite domains and are related only by agreement. In that form affixes make a grammar more compact but add no expressive power: the grammar is equivalent to the context-free grammar obtained by substituting every combination of affix values (source 5; the statement follows from finite substitution, and is not attributed there to a primary source).
5. **AGFL.** Koster's later formalism, Affix Grammars over a Finite Lattice, enriches context-free grammars with finite, set-valued features, so that a rule can be read as a procedure with parameters and nondeterministic execution, in the manner of Prolog (source 4).

## Relevance to EigenLisp

1. **The parametrization mechanism.** The restriction decided for the description language (finite-domain metanotions, [Phase 1](../../plan/phases/1-metamachine.md)) is exactly the finite-domain form of affix grammar (finding 4). Affix grammars are therefore the established name and precedent for the mechanism, and the restricted description language is equivalent, rule by rule, to the finite set of descriptions it abbreviates.
2. **Set-valued affixes.** AGFL's finite, set-valued affixes (finding 5) correspond to the needs of instruction descriptions: an operand drawn from a register class, an operation drawn from a family of arithmetic operations, a width drawn from a set of widths.
3. **Reading descriptions.** Watt's result (finding 3) indicates that disassembly, which parses machine code against a description, can be built from the same machinery as for the unparametrized description, after expansion of the affixes.

## Open Questions

1. Koster's original definition (source 1) has not been read; the statement of finding 2 rests on source 2.
2. Extended affix grammars (Watt, Madsen) and their relation to attribute grammars are not surveyed. They are not needed while affixes are restricted to finite domains.
