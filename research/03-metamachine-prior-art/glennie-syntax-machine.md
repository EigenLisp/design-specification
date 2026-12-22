# Glennie: The Syntax Machine

## Subject

The syntax machine of A. E. Glennie, an early treatment of syntax notation as a program for a machine, and of compiler construction driven by that notation.

## Sources

1. A. E. Glennie, "On the Syntax Machine and the Construction of a Universal Compiler", Technical Report No. 2, Carnegie Institute of Technology, 1960-07-10, prepared under contract Nonr-760(18) (NR 049-141). Table of contents and introduction verified 2026-12-22 from a scan of the report; the body was not read in full.
2. "TREE META: A Meta Compiler System for the SDS 940", working draft, Stanford Research Institute, 1967-12-29. Verified 2026-12-22 for its attribution of the concept of the metamachine to Glennie.

## Findings

1. The report treats a syntax notation as a program: its chapter titles include "Syntax Notation as Program. The Syntax Machine", flow diagrams and recursive programs for the syntax machine, "The Syntax Machine with Output", and "The Algebra of the Algorithmic Syntax".
2. The machine thus interprets a grammar directly, recognizing sentences by executing the grammar's rules, and is extended with output so that recognition drives translation.
3. The introduction weighs the proposal to reduce the number of problem-oriented languages by adopting a universal algorithmic language, such as ALGOL, against the construction of a universal compiler driven by syntax descriptions; the conclusion of that discussion was not read.
4. The TREE-META documentation attributes the concept of the metamachine to Glennie, and describes it as simple enough that hardware versions were designed (the number and identity of those designs are not verified).

## Relevance to EigenLisp

1. The syntax machine is the earliest identified use of the idea that a description of a language is itself a program for a machine, which is the premise of the EigenLisp Metamachine (Phase 1): a description of an instruction set from which its assembler, disassembler, interpreter and simulator are generated.
2. The extension of a recognizer with output corresponds to the Metamachine's generators, which produce encoders and code emitters from the same description as decoders.
3. The attribution in the TREE-META documentation supports the historical use of the term *metamachine* recorded in premise 4.1 of the plan.

## Open Questions

1. The body of the report, in particular "The Algebra of the Algorithmic Syntax", has not been read; it may bear on the formal definitions of Phase 6.
2. The hardware versions of the metamachine mentioned in the TREE-META documentation are not identified.
