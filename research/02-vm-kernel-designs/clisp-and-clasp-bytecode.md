# CLISP and Clasp: Bytecode Virtual Machines for Common Lisp

## Subject

The bytecode virtual machine of GNU CLISP, and, for comparison, the bytecode machine introduced in Clasp in 2023.

## Sources

1. B. Haible, M. Stoll and S. Steingold, *Implementation Notes for GNU CLISP*, version 2.49 (2010-07-07), chapter 37, "The CLISP bytecode specification": sections 37.1 and 37.2, the list of instructions of section 37.5, and section 37.7. Verified 2026-12-22. The notes are dually licensed under the GNU FDL and the GNU GPL.
2. A. Wood, C. Zhang and C. Schafmeister, "Design of an Efficient Lisp Bytecode Machine and Compiler", *Proceedings of the 16th European Lisp Symposium (ELS 2023)*. DOI 10.5281/zenodo.7818216. Verified 2026-12-22 for its introduction.

## Findings

1. **CLISP's rationale.** The CLISP compiler compiles Common Lisp into instructions for a virtual processor, optimized for space in common cases. Bytecode programs are much smaller than native code, which improves cache use and paging; maximum execution speed in tight loops is limited (source 1, section 37.1).
2. **CLISP's machine.** The virtual machine is a stack machine with two stacks. The Lisp stack (`STACK`) holds only Lisp objects and frames, so the garbage collector can scan it precisely, and it can hold any number of values, so multiple values need not be consed. The program stack (`SP`) holds other frame data, and its required size is known at compile time. Return values are held in a short-lived structure, `values`: a count (`mv_count`), the primary value (`value1`, `nil` when the count is zero), and an array of the remaining values; it does not survive a function call or a garbage collection. Outgoing arguments on the caller's stack can serve as the callee's incoming arguments, though an implementation may copy them. Some instructions depend on a host-dependent constant, the size of a `jmp_buf` in words (source 1, section 37.2).
3. **CLISP's engine.** The bytecode is interpreted by a C function, or translated to machine code by a just-in-time compiler on the first call of a function (source 1, section 37.2).
4. **CLISP's instruction set.** Section 37.5 groups the instructions as follows (source 1):
   - constants (`NIL`, `T`, `CONST`); lexical variables, including closed-over variables (`LOAD`, `STORE`, `LOADC`, `STOREC`, `LOADV`, `STOREV`); dynamic variables (`GETVALUE`, `SETVALUE`, `BIND`, `UNBIND1`, `UNBIND`, `PROGV`); stack operations (`PUSH`, `POP`, `SKIP`);
   - control flow, including conditional jumps on `eq`, `atom` and `consp`, jumps through hash tables for `case` (`JMPHASH`), local subroutines (`JSR`) and tail calls (`JMPTAIL`);
   - closures (`VENV`, `COPY-CLOSURE`); function calls, distinguished by kind of callee: compiled functions (`CALL`), built-in functions with fixed arguments (`CALLS1`, `CALLS2`) or a rest argument (`CALLSR`), the function itself (`CALLC`, `CALLCKEY`), and `FUNCALL` and `APPLY`;
   - optional and keyword parameters (`PUSH-UNBOUND`, `UNLIST`, `JMPIFBOUNDP`); multiple values (`VALUES0`, `VALUES1`, `STACK-TO-MV`, `MV-TO-STACK`, `MV-TO-LIST`, `LIST-TO-MV`, `MVCALL`);
   - the dynamic environment: `block` and `return-from`, `tagbody` and `go`, `catch` and `throw`, `unwind-protect`, and `handler-bind`, each with instructions that open and close a frame;
   - inlined functions (`NOT`, `EQ`, `CAR`, `CDR`, `CONS`, `SYMBOL-FUNCTION`, `SVREF`, `SVSET`, `LIST`, `LIST*`);
   - combined instructions, fixed sequences such as `LOAD&PUSH` and `CALL1&JMPIF` (58 in the table), and shortcut instructions, one-byte forms of `LOAD`, `CONST` and `STORE` with small operands.

   The notes give no total. An approximate count of the rows of the table, made 2026-12-22 from a summary of the page and not checked by hand, gives about 157 distinct instructions before the shortcut forms.
5. **CLISP's design rationale.** Section 37.7 treats the addition of an instruction as a question of speed: an operation earns its own instruction when it is speed-critical, or when an instruction removes consing (for example, `restart-case` as a binding of the active restarts, which have dynamic extent). `JMPTAIL` exists because it shortens the bytecode and simplifies the compiler's management of the stack (source 1).
6. **Clasp.** Clasp, a Common Lisp implementation based on LLVM, added a bytecode virtual machine and compiler between its interpreter and its optimizing native compiler. Source 2 positions the bytecode compiler as a simpler, faster-compiling tier.

## Relevance to EigenLisp

1. The VLM is a bytecode machine on every platform; CLISP is the longest-standing precedent for a Common Lisp bytecode machine, and its specification is the reference for the instructions that Common Lisp's semantics require (multiple values, the dynamic environment, non-local exits, the condition system).
2. CLISP's two stacks, one holding only objects and scanned precisely, and its `values` register, are adopted as proposals in the [VLM primitive specification](../../specification/vlm-primitives-v0.md).
3. CLISP's combined and shortcut instructions are fixed superinstructions. The VLM obtains superinstructions from the Metamachine instead (in the manner of vmgen), so they are not part of the primitive set.
4. Clasp's tiering (interpreter, bytecode, native code) matches the EigenLisp execution model, in which bytecode is the universal tier and native code is used where permitted. Source 2 is recent and directly comparable.

## Open Questions

1. The operand encodings of section 37.4 are not adopted; the VLM's encoding is generated from its Metamachine description.
2. CLISP is distributed under the GNU GPL; it is studied for its design only. The license of Clasp is not checked.
