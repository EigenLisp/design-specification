# nML, LISA and ArchC

## Subject

Three architecture description languages (ADLs) for processors, used to generate compilers, assemblers and simulators, chiefly for embedded and application-specific processors.

## Sources

1. A. Fauth, J. Van Praet and M. Freericks, "Describing Instruction Set Processors Using nML", *Proceedings of the European Design and Test Conference (ED&TC)*, 1995, pp. 503–507. Verified 2026-12-22 as a citation.
2. M. Freericks, "The nML Machine Description Formalism", TU Berlin Computer Science Technical Report, version 1.5, draft of 1991-04-29 to 1993-07-01. Verified 2026-12-22 for its table of contents.
3. V. Živojnović, S. Pees and H. Meyr, "LISA — Machine Description Language and Generic Machine Model for HW/SW Co-Design", *Proceedings of the IEEE Workshop on VLSI Signal Processing*, 1996. Verified 2026-12-22 as a citation.
4. "The ArchC Architecture Description Language and Tools", *International Journal of Parallel Programming*, 2005. DOI 10.1007/s10766-005-7301-0. Verified 2026-12-22 for its abstract; authors, volume and pages not checked.
5. P. Mishra and N. Dutt, "Architecture Description Languages for Programmable Embedded Systems", *IEE Proceedings — Computers and Digital Techniques*, 2005. Verified 2026-12-22 for its introduction.
6. P. Mishra and N. Dutt (editors), *Processor Description Languages*, Morgan Kaufmann, 2008. Verified 2026-12-22 for its table of contents.

## Findings

1. **Classification.** Source 5 classifies ADLs by their main objective: synthesis, compiler generation, simulator generation and validation. Source 6 surveys MIMOLA, nML, LISA, EXPRESSION, ASIP Meister, TIE, MADL, ADL++, ArchC, MAML, NISC, HMDES and ISDL.
2. **nML.** An nML description is an attribute grammar over the instruction set: each grammar rule describes a part of an instruction, and attributes give its syntax (assembly form), its binary encoding and its semantics (source 2). The description is thus organized around the instruction set as seen by the programmer, and composed hierarchically. Source 2 treats pipelines as a selected problem.
3. **LISA.** LISA describes both the instruction set and, through operations tied to pipeline stages, cycle-accurate behaviour. It was developed for digital signal processors, and was used to generate compilers, assemblers and simulators, and later hardware (sources 3 and 5).
4. **ArchC.** ArchC is an ADL built on SystemC. Its features include co-verification, which checks a refined model against a reference functional description, and the modelling of memory hierarchies (source 4).

## Relevance to EigenLisp

1. **Attribute grammars.** nML's organization of an instruction set as an attribute grammar, in which each rule carries its syntax, encoding and semantics, is a candidate structure for the Metamachine description language. It joins the grammar-based precedents (Glennie, META II, two-level grammars) in treating an instruction set as a language.
2. **Levels of detail.** LISA separates instruction-set behaviour from cycle-accurate pipeline behaviour. The Metamachine likewise treats pipeline and timing models as optional parts of a description.
3. **Co-verification.** ArchC's checking of a refined model against a reference model corresponds to the plan's checking of generated code against reference models (Phase 6).

## Open Questions

1. The ADLs of source 6 not covered here (notably EXPRESSION and MADL) are not surveyed. A survey of nML's attribute-grammar semantics in detail is advisable before the structure of the Metamachine description language is decided in Phase 1; see [Insufficient Depth](../README.md#insufficient-depth).
2. The licenses and current availability of LISA (commercialized) and ArchC are not checked.
