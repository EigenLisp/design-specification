# Mezzano

## Subject

Mezzano, an operating system written in Common Lisp, as an example of a Common Lisp runtime that owns the whole machine.

## Sources

1. Mezzano repository and README (https://github.com/froggey/Mezzano). Verified 2026-12-22.
2. Mezzano documentation index (calling conventions for x86-64 and Arm64), via a documentation search service. Verified 2026-12-22 for the summary of the calling convention.
3. Repository metadata (license MIT; created 2015-01-27; last push 2024-07-13), via an index of GitHub projects. Verified 2026-12-22.

## Findings

1. Mezzano is an operating system written in Common Lisp, with multicore support, a graphical environment, file systems (including EXT2/3/4 and FAT32), networking, and drivers. Pre-built images exist for x86-64; AArch64 runs on some hardware (source 1).
2. Its compiler has an SSA-based backend that supports unboxed value representations, including unboxed `(unsigned-byte 64)` arithmetic; its garbage collector is generational (source 1).
3. Its supervisor, the lowest layer of the system, is itself written in Lisp. The whole state of the system can be saved as a snapshot to disk and resumed after a reboot (source 1).
4. Mezzano defines its own calling convention for x86-64 and Arm64; on x86-64, the argument count is passed in a register as a fixnum, and the stack has a fixed alignment on entry (source 2).
5. Mezzano is distributed under the MIT License (source 3). Its last recorded push is from July 2024, so it may be inactive.

## Relevance to EigenLisp

1. Mezzano shows that a Common Lisp implementation can supply its own runtime down to the hardware, with no C layer. This bears on the MCU profile of the VLM, which runs without an operating system on the embedded targets.
2. Its unboxed arithmetic in an SSA backend is directly relevant to the optimizations for scientific code in Phase 3.
3. Its calling convention, which passes the argument count in a register, is a point of comparison for the VLM's calling convention and for the native backends.
4. Its MIT License permits reuse of code, subject to the license audit (item 11), which is not the case for most of the implementations surveyed in this item.

## Open Questions

1. Mezzano's compiler backend and garbage collector are not surveyed in detail. A comparison of its SSA backend with the planned native backends would be useful in Phase 3. See [Insufficient Depth](../README.md#insufficient-depth).
