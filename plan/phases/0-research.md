# Phase 0: Research

## Scope

1. **Butterfly.** Study the Butterfly Common Lisp and Butterfly Scheme sources to determine how the language is layered on the runtime.
2. **Virtual machine and kernel designs.** Survey:
   - CScheme microcode
   - Scheme48 and PreScheme
   - SBCL genesis and virtual operations (VOPs)
   - CLISP bytecode
   - ECL
   - Mezzano
   - Lisp Machine macrocode
3. **Prior art for the Metamachine.** Survey:
   - ISP notation and formalizations of instruction-set processors
   - GCC machine descriptions, including `define_automaton` pipeline automata
   - CGEN
   - vmgen (Gforth)
   - Sail, including the Sail RISC-V model
   - nML, LISA and ArchC
   - Chisel
   - the Eigen Compiler Suite (Florian Negele), a multi-target compiler kit with a documented intermediate representation, assembler, disassembler and interpreter. It is distributed under the GNU GPL, version 3 or later, so only its design is studied; none of its code is copied into the project's MIT-licensed repositories.
4. **Code-loading rules.** Confirm the rules for loading code under the macOS Hardened Runtime and on Windows. The rules for iOS and Android are settled: both are delivery targets with code compiled ahead of time.
5. **GPU interfaces.** Survey SPIR-V, the Metal Shading Language and Metal IR, PTX, AMDGPU and WGSL (WebGPU), together with existing GPU work in Lisp.
6. **Formal foundations.** Prepare the equivalence proofs of Phase 6 (in ACL2): formal definitions of *metamachine* and *automata-generator*, and an encoding of each class of automata.
7. **Computational mechanics.** Survey Shalizi and Crutchfield on causal states and ε-machines, and Görnerup and Crutchfield on ε-machines as transducers and on meta-machines (sets of ε-machines closed under composition).
8. **WebAssembly.** Decide the following questions:
   - WebAssembly garbage collection, or an EigenLisp-managed heap in linear memory
   - how non-local exits, `unwind-protect` and the condition system map onto WebAssembly exception handling
   - generation of modules at run time, in browsers and in standalone runtimes such as Wasmtime
   - prior art from Lisp and Scheme implementations that target WebAssembly
9. **Numerical libraries.** Survey the Common Lisp numerical libraries MAGICL, numcl, Petalisp and LLA, and uLisp for microcontrollers.
10. **Governance and primitives.** Settle the governance of the project and a minimal set of primitives, specified in a written, versioned document.
11. **Licenses.** Audit the license of every piece of third-party code that is to be vendored or from which code is to be derived, for compatibility with distribution under the MIT License.

## Deliverables

Design notes; a glossary, including the definition of *metamachine*; version 0 of the VLM primitive specification.
