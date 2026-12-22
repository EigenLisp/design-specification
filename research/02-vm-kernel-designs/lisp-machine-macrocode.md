# Lisp Machine Macrocode

## Subject

The macroinstruction sets ("macrocode") of the MIT Lisp Machine (CADR) and of the Symbolics I-Machine (Ivory), interpreted by microcode or implemented in hardware.

## Sources

1. T. Knight, Jr., "The LISP Machine Macro-instruction Set", MIT AI Laboratory, LMDOC;MACRO, 1979-02-21. Verified 2026-12-22 for its opening pages.
2. T. F. Knight, Jr., D. A. Moon, J. Holloway and G. L. Steele, Jr., "CADR", MIT AI Memo 528, May 1979. Verified 2026-12-22 for its introduction.
3. D. Weinreb and D. Moon, *Lisp Machine Manual*, third edition, MIT, March 1981. Verified 2026-12-22 for its preface and table of contents.
4. Symbolics, Inc., *I-Machine Architecture Specification*, revision 2. Verified 2026-12-22 for its table of contents.
5. "MACRO.TXT", Stanford (SAILDART), 1978-09-14, a description of a Lisp machine macro architecture. Verified 2026-12-22 for its opening; authorship and the machine described not determined.

## Findings

1. **Three levels.** The CADR is a general-purpose, microprogrammable 32-bit processor. The Lisp Machine is the CADR together with the microcode that interprets the Lisp Machine's order code: the macrocode produced by the Lisp compiler (source 2).
2. **Macrocode.** The macrocode is designed to be bit-efficient and well suited to Lisp. Each macroinstruction is 16 bits long, two to a word, in four classes with different field layouts. Compilation of Lisp into macrocode is direct, and the macrocode corresponds closely to the source (source 1). Since a large share of memory references go to the stack, the CADR caches the top of the stack (source 2).
3. **Typed data.** The macroinstructions operate on typed data: each word carries a data type, and instructions refer to typed objects rather than containing data (sources 4 and 5). The I-Machine specification gives data types, memory layout, the macroinstruction set, and exception handling, each with a comparison to the earlier 3600 family (source 4).
4. **Levels of execution.** Source 5 describes three levels of program execution available to the user (interpretation, compiled macrocode and microcode), each suited to a different task.

## Relevance to EigenLisp

1. The Lisp Machine's division into a microprogrammable processor, microcode, and a compact Lisp-oriented order code is the hardware counterpart of the EigenLisp division into host instruction set, generated VLM interpreter and VLM bytecode.
2. The macroinstruction sets are designed for compactness and for direct compilation of Lisp; they are the oldest reference for a bytecode designed around Common Lisp's semantics, and a point of comparison for the VLM bytecode alongside CLISP's.
3. The I-Machine specification's treatment of typed memory words, garbage-collector markers and traps is a reference for the VLM's object representation and tagging (Phase 2).

## Open Questions

1. Neither macroinstruction set has been read in full. A secondary summary of the I-Machine instruction set reports 211 instructions in 14 categories, including list functions, predicates and subprimitives (P. Nelson, "I-Machine Instruction Set", notes at pqnelson.github.io, read 2026-12-22; not checked against source 4). The first draft of the VLM primitive specification relies on CLISP and Butterfly instead; a comparison with the macroinstruction sets remains advisable before that specification is accepted. See [Insufficient Depth](../README.md#insufficient-depth).
