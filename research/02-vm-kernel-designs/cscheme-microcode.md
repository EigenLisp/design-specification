# CScheme Microcode and the Scheme Chips

## Subject

The SCode interpreter of MIT Scheme (historically CScheme), its "microcode", and the Scheme processors (Scheme-79, Scheme-81, Scheme86) that interpret SCode in hardware or microcode.

## Sources

1. G. L. Steele Jr. and G. J. Sussman, "Design of LISP-Based Processors, or SCHEME: A Dielectric LISP, or Finite Memories Considered Harmful, or LAMBDA: The Ultimate Opcode", MIT AI Memo 514, March 1979. Verified 2026-12-22 for its abstract and introduction.
2. A. Berlin (attribution unverified), "Scheme86" design report, DTIC ADA201258. Verified 2026-12-22 for its introduction.
3. MIT Scheme source distribution, directory `microcode`. Not consulted in this survey.

## Findings

1. **Instruction sets based on Lisp.** Source 1 designs a class of computers whose instruction sets are based on Lisp, on the grounds that Lisp stores programs and data in the same way and allows programs to be manipulated as data. The design concentrates on list-structured memory and storage management, organized in layers.
2. **SCode.** The native language of these processors is SCode, a tree-structured, typed-pointer representation of Scheme programs. The Scheme-79 and Scheme-81 chips interpreted SCode in microcode on a single chip, and Scheme86 was designed as a computer optimized as a microcoded SCode interpreter with wide micro-instructions (source 2).
3. **Description in Lisp.** The Scheme-79 project developed languages embedded in Lisp for specifying the behaviour and structure of the chip, including a form of Lisp for expressing microcode, which was assembled into programming for programmable logic arrays (unverified beyond a secondary summary).
4. **MIT Scheme.** In MIT Scheme, the runtime kernel written in C is still called the "microcode", and interprets SCode, a continuation of this lineage (unverified in this survey).

## Relevance to EigenLisp

1. The Scheme processors are the precedent for an instruction set designed around a Lisp object representation, which is the subject of the VLM (Phase 2). The emphasis on storage management as a layer of the architecture applies to the VLM's division into object representation, garbage collection and execution.
2. The description of the Scheme-79 chip and its microcode in languages embedded in Lisp is an early instance of a Lisp-hosted description from which a machine is produced, which is the method of the Metamachine.
3. A tree-structured representation such as SCode is an alternative to linear bytecode. The plan specifies bytecode for the VLM; SCode is a point of comparison when that choice is justified in the VLM primitive specification.

## Open Questions

1. The design of the current MIT Scheme microcode (object representation, garbage collector, interface to compiled code) is not surveyed; it would be relevant to the VLM's core runtime. See [Insufficient Depth](../README.md#insufficient-depth).
