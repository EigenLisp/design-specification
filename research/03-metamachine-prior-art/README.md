# 3. Prior Art for the Metamachine

Item 3 of the scope of [Phase 0](../../plan/phases/0-research.md).

## Documents

| Document | Subject |
|---|---|
| [glennie-syntax-machine.md](glennie-syntax-machine.md) | The syntax machine of A. E. Glennie (1960) |
| [schorre-meta.md](schorre-meta.md) | The META metacompilers and the metamachines of D. V. Schorre |
| [mccarthy-m-and-s-expressions.md](mccarthy-m-and-s-expressions.md) | M-expressions, S-expressions and the universal function `apply` |
| [algol-68-definition.md](algol-68-definition.md) | Two-level grammars and the method of definition of ALGOL 68 |
| [affix-grammars.md](affix-grammars.md) | Affix grammars, the restricted two-level formalisms |
| [isp.md](isp.md) | ISP and ISPS |
| [gcc-machine-descriptions.md](gcc-machine-descriptions.md) | GCC machine descriptions and pipeline automata |
| [cgen.md](cgen.md) | CGEN, the Cpu tools GENerator |
| [vmgen.md](vmgen.md) | vmgen, a generator of virtual machine interpreters |
| [sail.md](sail.md) | Sail and the Sail RISC-V model |
| [nml-lisa-archc.md](nml-lisa-archc.md) | The architecture description languages nML, LISA and ArchC |
| [chisel.md](chisel.md) | Chisel and FIRRTL |
| [eigen-compiler-suite.md](eigen-compiler-suite.md) | The Eigen Compiler Suite |

## Summary

1. **Two lines of prior art.** One line treats a description of a language as a program for a machine: Glennie's syntax machine, Schorre's metamachines and META metacompilers, McCarthy's meta-language and data language, and two-level grammars. The other describes machines so that tools can be generated: ISP, GCC machine descriptions, CGEN, vmgen, Sail, nML, LISA, ArchC and Chisel. The EigenLisp Metamachine joins the two lines: a description of an instruction set is treated as a language description, from which tools for that instruction set are generated.
2. **Closest precedents.** CGEN (an application-independent CPU description in a Lisp dialect, from which assemblers, disassemblers and simulators are generated) and vmgen (generation of efficient interpreters with superinstructions) are the closest precedents for Phase 1. Sail is the reference model for RISC-V and the closest precedent for linking a description to a theorem prover.
3. **Structure of a description.** The candidate structures for a Metamachine description are: ISP's division into state, formats and interpretation; nML's attribute grammar, in which each rule carries syntax, encoding and semantics; and the parametrization of families of rules by consistent substitution, as in two-level grammars.
4. **Descriptions as data.** The history of M-expressions, and the experience with Chisel's embedding, both favor descriptions that are ordinary Lisp data with an explicit boundary between the description language and its host.
5. **Licenses.** GCC, vmgen and the Eigen Compiler Suite are distributed under the GNU GPL, and are studied for their design only. The licenses of CGEN, Sail and the Sail RISC-V model are to be determined by the license audit (item 11).
