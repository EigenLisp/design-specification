# ECL

## Subject

Embeddable Common Lisp (ECL): its bytecode compiler and interpreter, its compiler to C, and its design for embedding in C applications.

## Sources

1. G. Attardi, "The Embeddable Common Lisp", 1995 (paper on the ECL website, https://ecl.common-lisp.dev/). Verified 2026-12-22 for its abstract and goals.
2. ECL manual page, `ecl(1)`, Debian and Ubuntu versions (13.5.1 to current). Verified 2026-12-22.
3. D. Kochmański, "ECL compiler" (notes on the compiler's passes, gist). Verified 2026-12-22.
4. "Embeddable Common Lisp", Wikipedia. Verified 2026-12-22 for the license (LGPL 2.1 or later) and the current release (26.3.27, 2026-03-27).

## Findings

1. **Origin and goals.** ECL descends from Kyoto Common Lisp (Yuasa and Hagiya) through G. Attardi's work. It is designed to be embedded in C applications: compiled Lisp functions use standard C calling conventions, so C can call Lisp and Lisp can call C; the runtime support is a C library with a small kernel and modular components (sources 1 and 2).
2. **Two compilers.** ECL has a bytecode compiler and interpreter, which needs no C compiler at run time, and a compiler that translates Common Lisp to C and invokes the host C compiler (sources 2 and 4). The C compiler runs in two passes: the first builds an abstract syntax tree and a data section; the second propagates types and emits C source, a header and a data segment, which are then compiled and linked (source 3).
3. **Separate stacks.** The command-line options distinguish a C stack, a Lisp stack for the bytecode interpreter, a frame stack for runtime control structures, and the heap (source 2).
4. **Platforms and license.** ECL runs on most platforms with a C compiler, including Android; it is distributed under the GNU LGPL, version 2.1 or later (source 4).

## Relevance to EigenLisp

1. ECL demonstrates the two-tier model of the EigenLisp execution model in a single Common Lisp implementation: a bytecode tier that runs everywhere, and a native tier where a compiler is available. Its use on Android, where only the bytecode tier can load code at run time, matches EigenLisp's treatment of the delivery-only platforms.
2. ECL is the plan's proposed second implementation, with SBCL, for the libraries' result-comparison tests (Phase 4; open decision 4). Its build-dependent `long-float` is recorded in the plan.
3. ECL's embedding in C through standard calling conventions is a reference for the VLM's foreign-function interface and for embedding EigenLisp in host applications, which the plan does not yet address.

## Open Questions

1. The ECL bytecode instruction set is not surveyed; it should be compared with CLISP's when the VLM primitive specification is drafted. See [Insufficient Depth](../README.md#insufficient-depth).
2. ECL is distributed under the LGPL; it is studied for its design only.
