# CLISP and Clasp: Bytecode Virtual Machines for Common Lisp

## Subject

The bytecode virtual machine of GNU CLISP, and, for comparison, the bytecode machine introduced in Clasp in 2023.

## Sources

1. B. Haible, M. Stoll and S. Steingold, *Implementation Notes for GNU CLISP*, version 2.49 (2010-07-07), chapter 37, "The CLISP bytecode specification", sections 37.1 and 37.2 and the table of contents of the chapter. Verified 2026-12-22. The notes are dually licensed under the GNU FDL and the GNU GPL.
2. A. Wood, C. Zhang and C. Schafmeister, "Design of an Efficient Lisp Bytecode Machine and Compiler", *Proceedings of the 16th European Lisp Symposium (ELS 2023)*. DOI 10.5281/zenodo.7818216. Verified 2026-12-22 for its introduction.

## Findings

1. **CLISP's rationale.** The CLISP compiler compiles Common Lisp into instructions for a virtual processor, optimized for space in common cases. Bytecode programs are much smaller than native code, which improves cache use and paging; maximum execution speed in tight loops is limited (source 1, section 37.1).
2. **CLISP's machine.** The virtual machine is a stack machine with two stacks: a Lisp stack (`STACK`) for objects and frames, and a program stack (`SP`). A special structure, `values`, holds the top of the stack in a form adapted to Common Lisp's multiple values (a count and the first value). Outgoing arguments on the caller's stack can serve as the callee's incoming arguments (source 1, section 37.2).
3. **CLISP's engine.** The bytecode is interpreted by a C function, or translated to machine code by a just-in-time compiler on the first call of a function (source 1, section 37.2).
4. **CLISP's instruction set.** The instruction set includes instructions for constants, variables, control flow, function calls, multiple values, the dynamic environment (including `handler-bind`), inlined functions, and *combined* and *shortcut* instructions, which are fixed superinstructions. The specification documents its design decisions, for example when a new bytecode should be added, and why a `JMPTAIL` instruction exists (source 1, table of contents).
5. **Clasp.** Clasp, a Common Lisp implementation based on LLVM, added a bytecode virtual machine and compiler between its interpreter and its optimizing native compiler. Source 2 positions the bytecode compiler as a simpler, faster-compiling tier.

## Relevance to EigenLisp

1. The VLM is a bytecode machine on every platform; CLISP is the longest-standing precedent for a Common Lisp bytecode machine, and its specification is the reference for the instructions that Common Lisp's semantics require (multiple values, the dynamic environment, non-local exits, the condition system).
2. CLISP's two-stack design and its `values` register are candidate structures for the VLM's calling convention and stack (Phase 2).
3. Clasp's tiering (interpreter, bytecode, native code) matches the EigenLisp execution model, in which bytecode is the universal tier and native code is used where permitted. Source 2 is recent and directly comparable.

## Open Questions

1. The full instruction set of CLISP (section 37.5) and the design rationale (section 37.7) have not been read; they should be read before the VLM primitive specification is drafted. See [Insufficient Depth](../README.md#insufficient-depth).
2. CLISP is distributed under the GNU GPL; it is studied for its design only. The license of Clasp is not checked.
