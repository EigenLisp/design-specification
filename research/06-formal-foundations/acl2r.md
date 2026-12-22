# ACL2(r)

## Subject

ACL2(r), the variant of ACL2 that supports the real and complex numbers by non-standard analysis.

## Sources

1. ACL2 documentation, topic REAL ("ACL2(r) support for real numbers"), current manual and versions 2.6 to 6.3. Verified 2026-12-22.
2. R. Gamboa and M. Kaufmann, "Nonstandard Analysis in ACL2", *Journal of Automated Reasoning*, 2001. DOI 10.1023/A:1011908113514. Verified 2026-12-22 for its abstract; volume and pages not checked.
3. R. Gamboa, J. Cowles and N. Kuzmina, "Axiomatic Events in ACL2(r): A Story of defun, defun-std, and encapsulate", ACL2 Workshop 2004. Verified 2026-12-22 for its abstract and introduction.

## Findings

1. ACL2 supports the rational numbers but not the real numbers; in ACL2, "real" means rational (source 1).
2. ACL2(r), available since ACL2 version 2.5, adds the real and complex numbers through non-standard analysis, which suits the discrete character of ACL2 better than traditional analysis (sources 1 and 2). It was conceived and first implemented by R. Gamboa.
3. ACL2(r) is built from the same sources as ACL2, and adds recognizers for standard, infinitesimal, limited and infinitely large numbers, and a standard-part function (source 1). Its logical foundation is Nelson's axiomatization of non-standard analysis as an extension of ZF set theory (source 3).
4. Earlier manuals describe ACL2(r) as experimental (source 1, versions 6.1 to 6.3). Whether the current manual retains that caution is not checked.

## Relevance to EigenLisp

1. The plan's probabilistic class in Phase 6 is stated with exact rational transition probabilities and finite words, which ACL2 supports directly. ACL2(r) is needed only for statements that require real numbers or measures on infinite sequences.
2. The extension to infinite-state ε-machines, recorded as out of scope, would probably require ACL2(r) or a different formal setting (plan, section 10).

*Note, 2026-12-22.* The probabilistic class and the infinite-state extension were deferred to the review of Phase 7 ([plan](../../plan/phases/7-quantum-extensions.md)); ACL2(r) is not required by the classical phases.

## Open Questions

1. Whether ACL2(r) supports the measure theory needed for probabilities on infinite sequences is not determined by this survey. It matters only if the out-of-scope topic is taken up.
