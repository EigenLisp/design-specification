# Butterfly Common Lisp and Butterfly Scheme

## Subject

The layering of the language on the runtime in BBN Butterfly Common Lisp and BBN Butterfly Scheme, as shown by their released sources and by the papers that describe them.

## Sources

1. BBN Butterfly Common Lisp and BBN Butterfly Scheme, release 2.00 (release notes dated 1990-04-06; archive entry dated 1993-02-04), archive `bbn_cl.tgz` from the CMU Artificial Intelligence Repository (https://www.cs.cmu.edu/Groups/AI/util/lang/lisp/impl/bbn/), 18 961 479 bytes, SHA-256 `9e92c6e395febe59be37ad68e0f702065abfa23829ed03a71ce65680b7bd4887`. Downloaded and examined 2026-12-22: the files `COPYRIGHT`, `how-to-rebuild` and `release-notes`, the directory structure, the list of sources of the Common Lisp layer, and the futures primitives of the microcode.
2. CMU Artificial Intelligence Repository, entry `lang/lisp/impl/bbn/`. Verified 2026-12-22.
3. S. A. Steinberg, D. C. Allen, L. Bagnall and C. Scott, "The Butterfly Lisp System", *Proceedings of the AAAI Conference on Artificial Intelligence (AAAI-86)*, pp. 730–734, 1986. Verified 2026-12-22 as a citation.
4. D. C. Allen, S. A. Steinberg and L. A. Stabile, "Recent Developments in Butterfly Lisp", *Proceedings of the AAAI Conference on Artificial Intelligence (AAAI-87)*, pp. 2–6, 1987. Verified 2026-12-22 for its abstract.
5. Software Preservation Group, Computer History Museum, "Parallel Lisp" page. Verified 2026-12-22 for its statement that the Butterfly system was derived from MIT C Scheme.

## Findings

### Platform and Model

1. The BBN Butterfly is a shared-memory multiprocessor of up to 256 processor nodes. The Lisp system provides a shared heap, a parallel garbage collector and a window-based I/O system; parallelism is expressed with the `future` construct (source 4).
2. The system is derived from MIT C Scheme (source 5). The Common Lisp of release 2.00 follows *Common Lisp: the Language* (first edition), not the later ANSI standard: the Common Lisp sources are organized by the chapters of that book (source 1).

### Layers

The sources (source 1, directory `mach`) are divided into the following layers.

1. **Microcode** (`uc`, C, with some assembly). An extended MIT C Scheme microcode (it reports "Microcode Version 10.29"), with primitives defined by `Define_Primitive`. Besides the Scheme primitives it contains:
   - Common Lisp primitives in separate files: arithmetic (`cl-arith.c`), arrays (`cl-array.c`, `cl-ivector.c`), symbols and packages (`cl-symbol.c`, `cl-pkgs.c`), streams and files (`cl-streams.c`, `cl-fileio.c`), generic operations (`cl-generic.c`) and time (`cl-time.c`);
   - Butterfly-specific memory management, garbage collection, inter-processor communication, queues and metering (`bf-*.c`);
   - futures (`future.c`, `ffuture.c`): primitives `TOUCH`, `FUTURE?`, `FUTURE-REF`, `FUTURE-SET!`, `LOCK-FUTURE!` and `UNLOCK-FUTURE!`, and atomic compare-and-set primitives on pairs and vectors (`SET-CAR-IF-EQ?!`, `SET-CDR-IF-EQ?!`, `VECTOR-SET-IF-EQ?!`).
2. **Scheme runtime** (`runtime`, Scheme). The MIT Scheme runtime system, loaded in a fixed order into a memory image ("band"). Arithmetic, lists, vectors, strings, the SCode representation of programs, lambda and environments, and the dynamic state (`wind`) are written in Scheme over the microcode primitives.
3. **SCode optimizer** (`sf`, Scheme), which integrates and simplifies SCode before compilation.
4. **Native compiler** (`zcomp`, Scheme). A compiler in the structure of the MIT Scheme compiler: flow-graph generation and optimization (`fggen`, `fgopt`), RTL generation, optimization and base (`rtlgen`, `rtlopt`, `rtlbase`), a back end (`back`), and a machine description for the Butterfly's processor (`machines/butterfly`), including an assembler and disassembler. A separate pass, `touchify`, inserts the touches that futures require.
5. **Common Lisp** (`cl`, Scheme). Common Lisp is built on top of a Butterfly Scheme band: the build file is titled "Build from Butterfly Scheme to Butterfly Commonlisp". The Common Lisp layer is written in Scheme, about 118 source files: a kernel and error bootstrap, packages, the reader and printer (as interfaces to the Scheme reader and unparser), `format`, special forms, `defun` and macros, `typep`, `subtypep` and type-specifier normalization, sequences, arrays, `defstruct`, `proclaim`, multiple values, and files named after the chapters of *Common Lisp: the Language*. Parallel extensions are drawn from Scheme and exported to the system package (`parallel.scm`).

### Primitives of the Common Lisp Layer

The following was determined from the microcode sources (source 1, `mach/uc`) on 2026-12-22.

6. **Objects.** An object is a 32-bit word: an 8-bit type code in the high bits and a 24-bit datum, which is an address or an immediate value. Fixnums use the datum less one bit (`object.h`, `types.h`). The type codes include separate codes for interned and uninterned symbols, character strings, vectors, non-marked vectors (raw data), fixnums and big fixnums, flonums, procedures and primitives, control points, environments, and a broken-heart code used by the garbage collector.
7. **Count.** The microcode defines 457 primitives with `Define_Primitive`. Of these, 205 are in the files specific to Common Lisp: arithmetic (15: decoding of floats, `ash`, `integer-length`, parsing and printing of numbers), generic arithmetic (57: complex numbers and ratios, comparison, the arithmetic and transcendental functions over the numeric tower), arrays (32: creation, access, fill pointers, displacement, adjustment), streams (61, covering every stream type of the language and character and byte I/O), packages (10: symbol tables, interning, package names), symbols (11), files (8), and time and system access (11). Futures and parallel operations account for 41 more (`future.c`, `ffuture.c`, `parallel.c`).
8. **Multiple values and non-local exits.** Multiple values are three microcode primitives, `VALUES`, `VALUES-LIST` and `WITH-VALUES`, used directly by the Common Lisp layer (`cl/values.scm`). Common Lisp's `catch` is built from Scheme control points: the receiver runs inside a primitive that saves the fluid (dynamic) bindings, the dynamic state is captured and restored around the control point, and a continuation used once is marked as used so that a second use signals an error (`cl/values.scm`). Dynamic binding is thereby Scheme's fluid binding.

### Images and Memory

9. Each processor's Lisp runs in a memory divided into stack, constant space, code space and heap, the heap being divided into per-processor shares. Systems are saved and restored as bands; band names mark interpretive systems (prefix `i`) and systems that include the compiler (suffix `-c`) (source 1, `how-to-rebuild`).

### Terms of Distribution

10. Two notices apply (source 1, `COPYRIGHT`):
   - BBN Systems and Technologies (1992): permission to use, copy, modify and distribute without fee, provided the copyright notice and permission notice appear in all copies and supporting documentation, and BBN's name is not used in advertising without permission; no warranty.
   - Massachusetts Institute of Technology (1987, 1988), for the parts derived from MIT C Scheme: permission to copy, redistribute and use for any purpose, subject to conditions, including that every copy carry the notice, that users make their best efforts to return improvements to the MIT Scheme project and to inform MIT of noteworthy uses, that resulting materials acknowledge the use, and that MIT's name not be used in advertising.

## Relevance to EigenLisp

1. **The layering the plan cites.** The plan builds EigenLisp Core "in the manner of Butterfly Common Lisp". The sources show that manner precisely: a microcode of primitives, including primitives specific to Common Lisp; a runtime written in the language of the layer below over those primitives; and Common Lisp written as a further layer over that runtime, loaded into an image. EigenLisp Core's layers on the VLM (Phase 3) follow this arrangement, with the VLM in the place of the microcode.
2. **A difference to note.** Butterfly Common Lisp is written in Scheme over a Scheme runtime. EigenLisp Core is to be written in Common Lisp, loaded by a seed evaluator. The Butterfly arrangement shows which Common Lisp operations were judged to need primitives below the language (arithmetic, arrays, symbols, packages, streams), which is direct input to the VLM primitive specification.
3. **Futures.** The futures primitives, the atomic compare-and-set primitives, and the compiler's `touchify` pass are a complete, small design for future-based parallelism, which the plan names among its scientific priorities ("futures, Butterfly-style").
4. **Machine description in the compiler.** The compiler's machine description (with assembler and disassembler) is a further precedent for the Metamachine (item 3).
5. **Distribution terms.** The MIT conditions (return of improvements, acknowledgement) are not those of the MIT License. Any code derived from these sources carries both notices; the license audit (item 11) determines whether derived code is compatible with the project's licensing.

## Open Questions

1. The primitives were counted and grouped (findings 6 to 8), and the mapping of multiple values, `catch` and dynamic binding onto the Scheme runtime was read. The remaining interface between the Common Lisp layer and the Scheme runtime (for example `unwind-protect`, the condition system and `defstruct`) is not surveyed; it bears on Phase 3, not on the VLM primitive specification.
2. The papers of sources 3 and 4 have not been read beyond their abstracts and citations.
