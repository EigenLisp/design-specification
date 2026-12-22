# ISP and ISPS

## Subject

The Instruction Set Processor (ISP) notation of Bell and Newell, its successor ISPS, and their use for describing, simulating and designing computers.

## Sources

1. C. G. Bell and A. Newell, "The PMS and ISP Descriptive Systems for Computer Structures", *Proceedings of the AFIPS Spring Joint Computer Conference*, 1970, pp. 351–374. Verified 2026-12-22 for its introduction.
2. C. G. Bell and A. Newell, *Computer Structures: Readings and Examples*, McGraw-Hill, 1971. Verified 2026-12-22 as a citation.
3. M. Barbacci, C. G. Bell and A. Newell, "ISP: A Language to Describe Instruction Sets and Other Register Transfer Systems", Carnegie-Mellon University, 1972. Verified 2026-12-22 for its abstract.
4. M. R. Barbacci, "The Symbolic Manipulation of Computer Descriptions: An Introduction to ISPS", CMU-CS-78-137, 1978-08-16. Verified 2026-12-22 for its table of contents.
5. M. R. Barbacci, "Instruction Set Processor Specifications (ISPS): The Notation and Its Applications", *IEEE Transactions on Computers*, 1981. Verified 2026-12-22 as a catalogue entry.

## Findings

1. ISP was developed with PMS (Processor-Memory-Switch) for the book of Bell and Newell, to replace the mixture of informal notations then used to describe computers (source 1). PMS describes the physical structure of a system; ISP describes its programming level.
2. An ISP description gives the instruction set, the data types and operations, and the interpreter of a computer: essentially the information of a programming manual (source 3). Its parts are the memory state, the processor state, the instruction format, and the interpretation rules (source 4).
3. ISP was used to describe many computers, and served as a working notation in the design of the DEC PDP-11 (source 1).
4. ISP evolved to describe register-transfer systems for description, simulation and design, with attention to readability, extensibility and fidelity (source 3). ISPS, its later form, was processed by programs for simulation and analysis on DEC PDP-10 systems (source 4).

## Relevance to EigenLisp

1. ISP is the prototype of the Metamachine description: a machine-readable description of state, formats and an interpreter, from which tools are derived. The division of a description into memory state, processor state, instruction formats and interpretation rules is a candidate structure for a Metamachine description.
2. The interpreter of an ISP description is itself a program in the notation. The Metamachine's generation of the VLM interpreter loop from a description continues this approach.
3. The stated criteria of readability, extensibility and fidelity are applicable as design criteria for the description language.

## Open Questions

1. The ISPS reference manual (M. R. Barbacci and G. E. Barnes) is not surveyed. It would be needed for a detailed comparison of the semantics of ISPS with the register-transfer semantics planned for Phase 1.
