# nML, LISA and ArchC

## Subject

Three architecture description languages (ADLs) for processors, used to generate compilers, assemblers and simulators, chiefly for embedded and application-specific processors.

## Sources

1. A. Fauth, J. Van Praet and M. Freericks, "Describing Instruction Set Processors Using nML", *Proceedings of the European Design and Test Conference (ED&TC)*, 1995, pp. 503–507. Verified 2026-12-22 as a citation.
2. M. Freericks, "The nML Machine Description Formalism", TU Berlin Computer Science Technical Report, version 1.5, draft of 1991-04-29 to 1993-07-01. Verified 2026-12-22 for its table of contents; sections 1.4, 3.2, 4.1 to 4.5 and the introduction to section 5 read on 2026-12-22 through a summary (copy at https://vmknoll82.in.tum.de/Main/Publications/Freericks1991a.pdf).
3. V. Živojnović, S. Pees and H. Meyr, "LISA — Machine Description Language and Generic Machine Model for HW/SW Co-Design", *Proceedings of the IEEE Workshop on VLSI Signal Processing*, 1996. Verified 2026-12-22 as a citation.
4. "The ArchC Architecture Description Language and Tools", *International Journal of Parallel Programming*, 2005. DOI 10.1007/s10766-005-7301-0. Verified 2026-12-22 for its abstract; authors, volume and pages not checked.
5. P. Mishra and N. Dutt, "Architecture Description Languages for Programmable Embedded Systems", *IEE Proceedings — Computers and Digital Techniques*, 2005. Verified 2026-12-22 for its introduction.
6. P. Mishra and N. Dutt (editors), *Processor Description Languages*, Morgan Kaufmann, 2008. Verified 2026-12-22 for its table of contents.

## Findings

1. **Classification.** Source 5 classifies ADLs by their main objective: synthesis, compiler generation, simulator generation and validation. Source 6 surveys MIMOLA, nML, LISA, EXPRESSION, ASIP Meister, TIE, MADL, ADL++, ArchC, MAML, NISC, HMDES and ISDL.
2. **nML.** An nML description is an attribute grammar over the instruction set: each grammar rule describes a part of an instruction, and attributes give its syntax (assembly form), its binary encoding and its semantics (source 2). The description is thus organized around the instruction set as seen by the programmer, and composed hierarchically. Source 2 treats pipelines as a selected problem.
3. **LISA.** LISA describes both the instruction set and, through operations tied to pipeline stages, cycle-accurate behaviour. It was developed for digital signal processors, and was used to generate compilers, assemblers and simulators, and later hardware (sources 3 and 5).
4. **ArchC.** ArchC is an ADL built on SystemC. Its features include co-verification, which checks a refined model against a reference functional description, and the modelling of memory hierarchies (source 4).

### nML in Detail

The following is from source 2.

5. **Declarations.** A description declares types (`bool`, `card(n)`, `int(n)`, `fix`, `float`, enumerations and subranges; section 4.2), storage (`mem`, for registers and memories alike, with attributes such as alignment and aliasing; section 4.3), constants and global parameters (`let`; section 4.4), macros (section 4.5), addressing modes (`mode`; section 4.1) and operations (`op`; section 3.2).
6. **Rules.** The grammar has two kinds of rule. An AND-rule combines parts, given as typed parameters, and defines attributes; an OR-rule lists alternatives. A rule is one or the other; there are no mixed rules (section 3.2).
7. **Attributes.** Three attributes are predefined: `syntax`, the assembler text (a string); `image`, the binary coding (a bit string); and `action`, the behaviour (a sequence of register transfers). An addressing mode has in addition a `value`, which replaces the mode where it is used in an `action`. A rule refers to an attribute of a parameter by the parameter's name and the attribute's name, such as `src.syntax` (sections 3.2, 4.1 and 5).
8. **Acyclicity.** The grammar of a description must be acyclic, and every nonterminal must derive a terminal string. The language of a description, the set of its instructions, is therefore finite. Macros may not introduce cycles (sections 3.2 and 4.5).
9. **Sharing.** Semantics common to several instructions is factored into shared rules, which the report compares with inheritance in object-oriented programming (for example, a rule for numeric instructions that sets a zero flag), and addressing modes are shared among instructions (section 1.4).
10. **Restrictions of the machine model.** Self-modifying code, input and output devices, interrupts, the operating system, and sub-instructions and multi-cycle instructions are not modelled; they may be described by hand, for example by modelling calls to the operating system as instructions. The model is of a single processor at the level of its instruction set (section 1.4).

## Relevance to EigenLisp

1. **Attribute grammars.** nML's organization of an instruction set as an attribute grammar, in which each rule carries its syntax, encoding and semantics, is adopted as the structure of the provisional notation for descriptions (see the [provisional notation](../../specification/description-notation-v0.md)). It joins the grammar-based precedents (Glennie, META II, two-level grammars) in treating an instruction set as a language.
2. **Finiteness.** nML's acyclicity (finding 8) gives every description a finite language of instructions, which is the property required of descriptions by the decided class of the metamachine, the finite-state transducers ([Phase 1](../../plan/phases/1-metamachine.md)). Combined with finite-domain affixes ([Affix Grammars](affix-grammars.md)), a description remains a finite object at both levels.
3. **Levels of detail.** LISA separates instruction-set behaviour from cycle-accurate pipeline behaviour. The Metamachine likewise treats pipeline and timing models as optional parts of a description.
4. **Co-verification.** ArchC's checking of a refined model against a reference model corresponds to the plan's checking of generated code against reference models (Phase 6).

## Open Questions

1. The ADLs of source 6 not covered here (notably EXPRESSION and MADL) are not surveyed.
2. The licenses and current availability of LISA (commercialized) and ArchC are not checked.
