# CGEN

## Subject

CGEN, the Cpu tools GENerator: a framework, written in Scheme, that generates assemblers, disassemblers and simulators from CPU descriptions.

## Sources

1. CGEN home page (https://www.sourceware.org/cgen/). Verified 2026-12-22.
2. *CGEN* manual, chapters 1 to 3 (https://sourceware.org/cgen/docs/). Verified 2026-12-22 for the overview, the table of contents and the chapter on CGEN's register transfer language.
3. Announcement of CGEN 1.0, gdb mailing list, July 2000. Verified 2026-12-22.

## Findings

1. CGEN is a framework for writing generators of CPU tools, such as assemblers, disassemblers and simulators, from a common description, so that the GNU assembler, disassembler and simulator ports of a processor need not be written separately.
2. It was written by Doug Evans at Cygnus, and released as version 1.0 by Red Hat in July 2000. It generates parts of the C code of the GNU opcodes library and of GDB's simulators. It is written in Scheme and runs on Guile.
3. CPU descriptions (`.cpu` files) describe hardware elements, instruction fields, instruction formats and instructions, with semantics in CGEN's own register transfer language (RTL). The description is intended to be independent of any application; the opcodes-table generator and the simulator generator are applications built on it.
4. The simulator generators offer a semantic cache, which caches the decoding of instructions, and support for processors with more than one instruction set (for example ARM with Thumb).
5. The manual lists further intended uses of a CPU description, including program-analysis tools, ABI description, generated architecture reference material, and input to a compiler backend.

## Relevance to EigenLisp

1. CGEN is the closest existing counterpart of the EigenLisp Metamachine: an application-independent CPU description in a Lisp dialect, from which an assembler, a disassembler and a simulator are generated. The Metamachine adds generation of the VLM interpreter loop and of compiler backends, which CGEN lists only as intended uses.
2. CGEN's RTL is a precedent for the formal semantics of the Metamachine description. The manual notes that the handling of modes in the RTL was shaped by the Scheme implementation.
3. Support for several instruction sets in one processor bears on Cortex-M (Thumb) and on processors with more than one execution state.

## Open Questions

1. The license of CGEN is not checked in this survey (the source distribution carries a copyright notice of Red Hat and a file `COPYING.CGEN`). It is studied for its design only until the license audit (item 11) determines otherwise.
2. A detailed comparison of CGEN's RTL with the semantics planned for Phase 1 requires reading chapter 3 of the manual in full; see [Insufficient Depth](../README.md#insufficient-depth).
