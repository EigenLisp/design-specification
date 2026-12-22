# CGEN

## Subject

CGEN, the Cpu tools GENerator: a framework, written in Scheme, that generates assemblers, disassemblers and simulators from CPU descriptions.

## Sources

1. CGEN home page (https://www.sourceware.org/cgen/). Verified 2026-12-22.
2. *CGEN* manual, version 1.1.50, chapters 1 to 3 (https://sourceware.org/cgen/docs/). Verified 2026-12-22 for the overview and the table of contents; chapter 3, "CGEN's Register Transfer Language" (cgen_3.html), read on 2026-12-22 through summaries of the whole chapter, not line by line.
3. Announcement of CGEN 1.0, gdb mailing list, July 2000. Verified 2026-12-22.

## Findings

1. CGEN is a framework for writing generators of CPU tools, such as assemblers, disassemblers and simulators, from a common description, so that the GNU assembler, disassembler and simulator ports of a processor need not be written separately.
2. It was written by Doug Evans at Cygnus, and released as version 1.0 by Red Hat in July 2000. It generates parts of the C code of the GNU opcodes library and of GDB's simulators. It is written in Scheme and runs on Guile.
3. CPU descriptions (`.cpu` files) describe hardware elements, instruction fields, instruction formats and instructions, with semantics in CGEN's own register transfer language (RTL). The description is intended to be independent of any application; the opcodes-table generator and the simulator generator are applications built on it.
4. The simulator generators offer a semantic cache, which caches the decoding of instructions, and support for processors with more than one instruction set (for example ARM with Thumb).
5. The manual lists further intended uses of a CPU description, including program-analysis tools, ABI description, generated architecture reference material, and input to a compiler backend.

### The Register Transfer Language

The following is from chapter 3 of the manual (source 2).

6. **Origin.** The description language is based on GCC's register transfer language, with a syntax also inspired by Scheme. It aims to describe a processor's architecture and implementation independently of any application; a description at the level of gates is not a goal (section 3.1).
7. **Entities.** A description is built from hardware elements (`define-hardware`: registers, the program counter, memories and immediates; section 3.10), instruction fields (`define-ifield`: start and length, with encoding and decoding functions, and separate definitions for fields that are not contiguous; section 3.11), operands (`define-operand`, which ties a hardware element and a mode to an instruction field; section 3.14) and instructions (`define-insn`; section 3.16). An instruction has an assembler syntax with `$operand` placeholders, a format that lists its fields, enumerated values and operands, and its semantics as an RTL expression (sections 3.16.2 to 3.16.5).
8. **Modes.** Every value has a mode. The modes include `BI` (a single bit), signed and unsigned integers of each width (`QI`, `HI`, `SI`, `DI` and `UQI`, `UHI`, `USI`, `UDI`), integers of the width of a word (`WI`, `UWI`), floating-point modes (`SF`, `DF`, `XF`, `TF`), address modes (`AI`, `IAI`), and modes whose width is given by context (`INT`, `UINT`) (section 3.18). Constants carry modes, signed or unsigned (section 3.1).
9. **Explicit modes.** A mode is an explicit argument of an operation, `(add SI dr sr)`, rather than a suffix of its name, as in GCC's `(add:SI dr sr)`, and may be omitted when it can be inferred. The manual attributes this choice to the simplicity it gave the Scheme implementation (section 3.2).
10. **Expressions.** Assignment (`set`) and access to registers and memory (`reg`, `mem`); control (`sequence`, `parallel`, `if`, `cond`, `case`, `do-count`); arithmetic, logical and shift operations; comparisons, signed and unsigned; integer conversions (`ext`, `zext`, `trunc`) and floating-point conversions; and escapes to C code (`c-code`, `c-call`) (section 3.19).

## Relevance to EigenLisp

1. CGEN is the closest existing counterpart of the EigenLisp Metamachine: an application-independent CPU description in a Lisp dialect, from which an assembler, a disassembler and a simulator are generated. The Metamachine adds generation of the VLM interpreter loop and of compiler backends, which CGEN lists only as intended uses.
2. CGEN's RTL is the model for the semantic expressions of the Metamachine description: typed by explicit modes, signed and unsigned distinguished, written as S-expressions. Its escapes to C code are excluded from the Metamachine description, since every semantic expression must be translatable to each target (see the [provisional notation](../../specification/description-notation-v0.md)).
3. Support for several instruction sets in one processor bears on Cortex-M (Thumb) and on processors with more than one execution state.

## Open Questions

1. The license of CGEN is not checked in this survey (the source distribution carries a copyright notice of Red Hat and a file `COPYING.CGEN`). It is studied for its design only until the license audit (item 11) determines otherwise.
2. CGEN's own definers (`define-insn` and its shorthand forms) are not adopted: the Metamachine reads descriptions as data (see the [provisional notation](../../specification/description-notation-v0.md)).
