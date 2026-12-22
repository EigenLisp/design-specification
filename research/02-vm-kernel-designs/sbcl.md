# SBCL: Genesis and Virtual Operations

## Subject

The build process of Steel Bank Common Lisp (SBCL), in particular genesis and cold initialization, and the virtual operations (VOPs) of its compiler backend.

## Sources

1. C. Rhodes, "SBCL: A Sanely-Bootstrappable Common Lisp". Verified 2026-12-22 for its abstract and introduction, from the preprint at Goldsmiths Research Online. Publication in *Self-Sustaining Systems* (S3 2008), Lecture Notes in Computer Science 5146, Springer, 2008, is unverified.
2. *SBCL Internals*, section "Cold init" (https://sbcl.org/sbcl-internals/Cold-init.html). Verified 2026-12-22.
3. P.-K. Khuong, "How to Define New Intrinsics in SBCL", blog post, 2014-08-16. Verified 2026-12-22.
4. SBCL source, `src/compiler/meta-vmdef.lisp`. Verified 2026-12-22 for its header comments (via a mirror).
5. I. Durand and R. Strandh, "Bootstrapping Common Lisp Using Common Lisp", *Proceedings of the 12th European Lisp Symposium*, 2019. DOI 10.5281/zenodo.2634314. Verified 2026-12-22 for its abstract.

## Findings

1. **Bootstrapping.** SBCL is bootstrapped neither from itself alone nor from another language, but from any of several other Common Lisp implementations: a host Lisp builds a cross-compiler, which compiles SBCL's sources (source 1).
2. **Genesis and cold initialization.** Genesis writes the cross-compiled code and data into a memory image (the "cold core"). It records the relations between symbols and packages but not the packages themselves. Cold initialization then starts from a system that can only call functions, and builds the basic structures (packages, the type system) needed to run top-level forms (source 2).
3. **Virtual operations.** The compiler's backend is defined by VOPs: templates, defined with `define-vop`, that implement operations on typed operands in storage classes, and generate machine code by running arbitrary Lisp code at code-generation time. Instruction encodings are defined separately in each architecture's `insts.lisp` with `define-instruction`. New VOPs can be defined in a running image (sources 3 and 4).
4. **Machine-independent layer.** `meta-vmdef.lisp` contains the implementation-independent facilities for defining the compiler's interface to a virtual machine: storage bases, storage classes, primitive types and VOPs (source 4).
5. **Related work.** Durand and Strandh describe bootstrapping a Common Lisp system (SICL) with a host Common Lisp, by building successive environments in the host (source 5).

## Relevance to EigenLisp

1. **Bootstrap strategy.** The plan rejects cross-compilation by a host Lisp for EigenLisp Core, and uses a host Lisp only for the Metamachine (plan, section 3, assumption 2). SBCL is the principal example of the alternative, and its genesis and cold initialization are the reference for the problems the EigenLisp seed must solve: which objects exist before top-level forms can run, and in what order the type system and packages are established.
2. **VOPs and the Metamachine.** SBCL's separation of instruction encodings (`define-instruction`) from code templates (`define-vop`) corresponds to the Metamachine's separation of instruction descriptions from the generated code-emission backend. In SBCL both are written by hand per architecture; in EigenLisp the encodings, and as much of the templates as possible, are to be generated from descriptions.
3. **Development host.** SBCL is the Metamachine's development host (plan, section 3); its VOP facility can be used to test generated code fragments inside SBCL before the VLM exists (a possibility, not a plan decision).

## Open Questions

1. SBCL's register allocator and storage-class model (the "pack" phase) are not surveyed; they bear on the native backends of Phase 3. See [Insufficient Depth](../README.md#insufficient-depth).
2. SBCL is distributed under public-domain and BSD-style terms (stated in its build banner; not checked against the COPYING file in this survey).
