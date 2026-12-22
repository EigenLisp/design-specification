# WebAssembly: Prior Art from Lisp and Scheme

## Subject

Implementations of Lisp and Scheme that target WebAssembly: Hoot (Guile Scheme) and Schism.

## Sources

1. Hoot repository and README (https://codeberg.org/spritely/hoot). Verified 2026-12-22.
2. Spritely Institute, release announcements of Hoot 0.2.0 and 0.6.0, and the Hoot 0.2.0 manual, section "Status". Verified 2026-12-22.
3. A. Wingo, slides: "A World to Win: WebAssembly for the Rest of Us" (BOB 2023), "Scheme + Wasm + GC = MVP" (Wasm CG, 2023-10-11), "A New Hope: Compiling Managed Languages to WebAssembly" (EPFL, 2024-02-08), and "Scheme on WebAssembly: It Is Happening" (Scheme Workshop, 2024-09-07). Verified 2026-12-22 for their outlines.
4. A. Wingo, "CPS in Hoot", 2024-05-27; and "Wastrelly Wabbits", 2026-03-31 (https://wingolog.org/). Verified 2026-12-22 for the passages cited.
5. E. Holk, "Schism: A Self-Hosting Scheme to WebAssembly Compiler". Verified 2026-12-22 for its abstract; venue and date not checked.

## Findings

### Hoot

1. Hoot, developed by the Spritely Institute with Igalia, is an ahead-of-time, whole-program compiler from Guile Scheme to WebAssembly, and a self-contained WebAssembly toolchain with a text-format parser, an assembler, a disassembler and an interpreter (sources 1 and 2). It supports R7RS-small well, and runs Guile libraries such as Spritely Goblins, without yet full Guile compatibility (source 1).
2. Hoot is built for Wasm GC and tail calls; it is not a C runtime compiled to WebAssembly. Its binaries are small, of the order of tens of kilobytes (sources 2 and 3).
3. **Value representation and calls.** Hoot uses a uniform function type whose only parameter is the argument count, the callee moving the arguments into locals; this supports variable arity (source 3).
4. **Tail calls and push calls.** WebAssembly's tail calls make Scheme's proper tail calls direct. Hoot's difficulty is the reverse: non-tail ("push") calls. Hoot converts to continuation-passing style, turns every call into a tail call, and keeps return continuations on an explicit stack, which also lets it capture and reinstate stack slices; this is the building block of its exceptions, delimited continuations and fibers (sources 3 and 4).
5. **Exceptions.** Hoot emitted a pre-standard form of WebAssembly exception handling, and had not yet moved to the standardized form as of March 2026 (source 4).
6. **Host support.** Wasm GC and tail calls became available by default in Chrome 119 and Firefox 121 (2023) and in WebKit on 2024-12-09 (source 2).
7. Source 4 (2026) suggests bignums as a candidate WebAssembly proposal, which indicates that arbitrary-precision integers remain the implementer's responsibility.

### Schism

8. Schism is a small, self-hosting compiler from a subset of R6RS Scheme to WebAssembly, about 1500 lines of code, with limited garbage collection and experimental tail calls (source 5). It predates Wasm GC.

## Relevance to EigenLisp

1. Hoot is the closest precedent for the WebAssembly target: a Lisp implementation on Wasm GC with full control features. Its CPS conversion with an explicit return stack is a tested way to provide non-local exits, `unwind-protect`, dynamic binding and the condition system on WebAssembly without relying on Wasm exceptions; it is an alternative to the mapping considered in [Design Questions](design-questions.md).
2. Hoot is a whole-program, ahead-of-time compiler. EigenLisp in the browser compiles and loads code at run time, which Hoot does not attempt; its toolchain (assembler, disassembler and interpreter for WebAssembly, written in Scheme) is nonetheless the counterpart of the Metamachine's generated tools for its WebAssembly description.
3. Bignums, ratios and complex numbers must be implemented by EigenLisp on WebAssembly, as on other platforms.

## Open Questions

1. The license of Hoot is not checked (it is expected to be compatible with study of its design; unverified).
2. A comparison of the costs of CPS conversion and of Wasm exceptions for Common Lisp's control operators is beyond a survey (see [Design Questions](design-questions.md), open question 3).
