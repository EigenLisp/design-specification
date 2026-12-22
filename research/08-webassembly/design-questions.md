# WebAssembly: Design Questions

## Subject

The questions of Phase 0, item 8: WebAssembly garbage collection or an EigenLisp-managed heap in linear memory; the mapping of non-local exits, `unwind-protect` and the condition system onto WebAssembly exception handling; and the generation of modules at run time, in browsers and in standalone runtimes.

## Sources

1. A. Rossberg, "Wasm 3.0 Completed", WebAssembly news, 2025-09-17 (https://webassembly.org/news/2025-09-17-wasm-3.0/). Verified 2026-12-22.
2. "WebAssembly", Wikipedia. Verified 2026-12-22 for the feature list of version 3.0.
3. "WebAssembly 3.0 Is Official: Nine Features That Change What Wasm Can Do", byteiota, which dates the specification's landing to 2026-06-13. Unverified; it conflicts in date with source 1, and may refer to a later formal publication step.
4. A. Wingo, "Just-in-time code generation within WebAssembly", 2022-08-18 (https://wingolog.org/archives/2022/08/18/just-in-time-code-generation-within-webassembly). Verified 2026-12-22.
5. Bytecode Alliance Zulip, WASI stream, "Dynamic linking and codegen", September 2024. Verified 2026-12-22.
6. Wasmtime documentation (Wizer, Winch, Cranelift), via a documentation index. Verified 2026-12-22.

## Findings

### Features of WebAssembly 3.0

1. WebAssembly 3.0 was announced as complete, and as the live standard, on 2025-09-17 (source 1). Its additions include 64-bit address spaces, multiple memories, garbage-collected struct and array types, typed function references, tail calls, native exception handling, relaxed SIMD, a deterministic profile, and custom annotations (sources 1 and 2).
2. **Garbage collection.** Wasm GC is low-level: a compiler declares the layout of its runtime data as struct and array types, and the engine's collector manages them (source 1). Objects outside linear memory are reached through reference types.
3. **Tail calls** are fully general: they work for callees selected statically and dynamically, by reference or through tables (source 1).
4. **Exception handling.** Exceptions are declared by tags with payload types; an exception is thrown and is caught selectively by a surrounding handler according to its tag (source 1).

### Run-Time Generation of Modules

5. A WebAssembly module cannot add functions to itself. To add code at run time, a program generates a new module containing the code and links it, by asking the host to instantiate the new module with imports from the original (source 4).
6. In browsers this is done through the host's JavaScript interface. Standalone runtimes under WASI require a capability from the host: an imported module that provides compilation and instantiation, or a host that polls the program for generated code (sources 4 and 5). Source 5 records, as of September 2024, that no standard WASI interface for dynamic linking of generated code existed (current status not checked).
7. Pre-initialization, as performed by Wizer, runs a module's initialization and snapshots the result into a new module; it can serve as a late static linker for code generated before deployment (sources 4 and 6).

## Relevance to EigenLisp

1. **Heap.** Wasm GC provides a collector, typed references and (through `i31` references) immediates, which removes the need for root scanning, the obstacle recorded in the plan (premise 4.8). An EigenLisp-managed heap in linear memory keeps the VLM's own object representation and collector, at the cost of a shadow stack. The choice is between uniformity with the VLM on other platforms (linear memory) and integration with the host (Wasm GC); see [Prior Art](prior-art.md) for the experience of Hoot.
2. **Non-local exits.** Tagged exceptions can carry the unwinding of `throw`, `return-from` and `go` to an exit point, with `unwind-protect` cleanup forms run by handlers that catch and rethrow. The condition system's handlers run without unwinding, before any exit, so they need no exception support; only the transfer of control at the end of handling does.
3. **Native code on WebAssembly.** The plan's "generated Wasm modules" for the WebAssembly target corresponds to source 4's method: the compiler emits a module and the host instantiates it. In browsers this is available; in standalone runtimes it depends on a host capability, which the plan already records as unconfirmed. Where it is absent, code loaded at run time runs on the bytecode interpreter, as on the delivery-only platforms.
4. **Delivered images.** Pre-initialization in the manner of Wizer is a candidate mechanism for the delivered profile on WebAssembly: an image initialized at build time and snapshotted as a module.

## Open Questions

1. The conflict between source 1 (complete on 2025-09-17) and source 3 (specification landed on 2026-06-13) is not resolved; it does not affect the features available.
2. Whether any standalone runtime now provides a standard interface for run-time module generation (for example through the WebAssembly Component Model) is not determined.
3. A design of the mapping of Common Lisp's control operators and dynamic binding onto Wasm exceptions, with its costs, is beyond a survey; it is a task for the WebAssembly target in Phase 2. See [Insufficient Depth](../README.md#insufficient-depth).
