# vmgen

## Subject

vmgen, the generator of virtual machine interpreters developed with Gforth.

## Sources

1. M. A. Ertl, D. Gregg, A. Krall and B. Paysan, "vmgen — A Generator of Efficient Virtual Machine Interpreters", *Software: Practice and Experience* 32(3), pp. 265–294, 2002. DOI 10.1002/spe.434. Verified 2026-12-22 for its abstract and introduction.
2. D. Gregg and M. A. Ertl, "A Language and Tool for Generating Efficient Virtual Machine Interpreters", in *Domain-Specific Program Generation*, Lecture Notes in Computer Science 3016, Springer, 2004, pp. 196–215. DOI 10.1007/978-3-540-25935-0_12. Verified 2026-12-22 as a citation.
3. M. A. Ertl and D. Gregg, paper on vmgen usage, Springer, DOI 10.1007/3-540-45937-5_2. Verified 2026-12-22 for its abstract.
4. vmgen manual page, Gforth 0.7.3. Verified 2026-12-22.

## Findings

1. vmgen takes descriptions of virtual machine instructions, written with their stack effects and C bodies, and generates C code that processes the instructions in several ways: execution, generation of VM code, disassembly, tracing and profiling (source 1).
2. The generated interpreters use threaded code (direct threading by default), cache the top of the stack in a register, and support superinstructions: combinations of instructions, which may be chosen by profiling instruction sequences. Superinstructions reduce the number of dispatches, which account for much of the running time of an efficient interpreter.
3. vmgen has particular support for stack machines, but most of its features also apply to register machines (source 3).
4. According to source 4, the run-time efficiency of the resulting interpreters is usually within a factor of 10 of machine code produced by an optimizing compiler.

## Relevance to EigenLisp

1. vmgen is the direct precedent for the generation of the VLM interpreter loop in Phase 1, which the plan describes as "with superinstructions in the manner of vmgen".
2. The generation of an interpreter, a VM-code generator and a disassembler from one description of the instructions is the Metamachine's principle applied to a virtual machine. The Metamachine extends it to hardware instruction sets.
3. Profile-directed selection of superinstructions requires an instruction-level profiler; the plan lists simulators and test vectors among the generators, and a profiling interpreter variant should be added to them.

## Open Questions

1. vmgen generates C. The VLM interpreter loop is to be generated for each host instruction-set architecture; whether through C or directly as machine code is a design question for Phase 1.
2. vmgen is distributed with Gforth, under the GNU GPL (version not checked in this survey); it is studied for its design only.
