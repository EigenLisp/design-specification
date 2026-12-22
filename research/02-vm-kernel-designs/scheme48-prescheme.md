# Scheme 48 and Pre-Scheme

## Subject

Scheme 48, an implementation of Scheme based on a virtual machine, and Pre-Scheme, the restricted, statically typed dialect of Scheme in which its virtual machine is written.

## Sources

1. R. A. Kelsey and J. A. Rees, "A Tractable Scheme Implementation", *Lisp and Symbolic Computation* 7(4), pp. 315–335, 1994. DOI 10.1007/BF01018614. Verified 2026-12-22 for its abstract.
2. R. A. Kelsey, "Pre-Scheme: A Scheme Dialect for Systems Programming", NEC Research Institute, 1997-06-04. Verified 2026-12-22 for its abstract and introduction.
3. R. Kelsey and J. Rees, "Scheme 48" project overview, June 1992; and the entry for Scheme 48 in the CMU Artificial Intelligence Repository (version 0.36, 1994). Verified 2026-12-22.
4. R. Kelsey and J. Rees, *A User's Guide to Scheme 48*. Verified 2026-12-22 for its introduction.

## Findings

1. **Tractability.** Scheme 48 was built with tractability and reliability as its primary goals. It has the structural properties of large compiler-based Lisp implementations (written entirely in Scheme, bootstrapped through its compiler, with many extensions), and controls their complexity through explicit internal modularity and by excluding features and optimizations of marginal value (source 1).
2. **Virtual machine.** The virtual machine executes a byte-code instruction set similar to the target of the Scheme 311 compiler (Clinger, 1984). It is initialized from a memory image containing byte-compiled code and data; images, including small stand-alone applications, are built by a static linker or by writing out a procedure from a running program (source 3).
3. **Pre-Scheme.** The virtual machine is written in Pre-Scheme, a statically typed dialect of Scheme with the efficiency and low-level access of C. Its compiler uses type inference, partial evaluation and Lisp compiler technology to translate Pre-Scheme into C, which an optimizing C compiler then compiles. Because Pre-Scheme is a subset of Scheme, the virtual machine can also be run and debugged inside a Scheme development environment before translation (sources 2 and 3).
4. **Module system.** Scheme 48 has a module system derived from Standard ML and Scheme Xerox, which supports interactive changes to modules and interfaces (source 3).

## Relevance to EigenLisp

1. **The VLM written in a restricted Lisp.** Pre-Scheme is the closest precedent for writing a virtual machine in a restricted, statically typed subset of Lisp that can both run under a host Lisp (for debugging) and be translated to efficient code. The plan generates the VLM from Metamachine descriptions; Pre-Scheme's approach is an alternative or complement for the parts of the VLM (garbage collector, runtime support) that are not instruction semantics.
2. **Images.** Initializing the virtual machine from an image of byte-compiled code corresponds to the seed and the delivered profile of EigenLisp.
3. **Tractability as a design goal.** The plan's assumption of a small team makes Scheme 48's discipline (modularity, exclusion of marginal features) directly applicable.

## Open Questions

1. Whether parts of the VLM should be written in a Pre-Scheme-like subset of Common Lisp, rather than generated entirely by the Metamachine, is a design question for Phases 1 and 2.
2. The license of Scheme 48 is not checked here (source 3 records permissive terms with an acknowledgement requirement for version 0.36; current terms not checked).
