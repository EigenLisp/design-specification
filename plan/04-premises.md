# 4. Premises

The following premises were checked on 2026-11-30 unless another date is given.

## 4.1 The Term "Metamachine"

**Status.** In the sense defined for this project, the term is not established as standard usage. It has two earlier uses:

1. *Metacompilers.* The TREE-META documentation (1967) records that D. V. Schorre described two metamachines, one generative and one analytic, from which the META metacompilers developed, and attributes the concept of the metamachine to A. E. Glennie's syntax machine (1960) (see [Phase 0](phases/0-research.md), item 3). Verified 2026-12-22. A generative machine and an analytic machine for the same language correspond to a generator and an acceptor of that language, which resembles the equivalence of automata-generators and metamachines in Phase 6. Whether contemporaries described the pair in those terms, informally or otherwise, is unverified.
2. *Computational mechanics.* Crutchfield and Görnerup use *meta-machine* for a set of ε-machines closed under composition, which is a different concept.

**Consequence.** The term is defined in the project glossary, which records both earlier uses. The closest prior art is instruction-set description languages and processor and virtual-machine generators (see [Phase 1](phases/1-metamachine.md)). The relation of the intended meaning to the work of Görnerup and Crutchfield is deferred to the review of quantum metamachines (see [Phase 7](phases/7-quantum-extensions.md), *Material Deferred to the Review*; decided 2026-12-22).

## 4.2 Native Code in the FASL Format

**Status.** Disputed in wording. No standard FASL format exists; each implementation defines its own.

**Consequence.** EigenLisp defines its own FASL format, which always contains bytecode and may contain native sections for particular instruction-set architectures (a *fat FASL*).

## 4.3 Native Code on All First Platforms

**Status.** Disputed for iOS. iOS forbids memory pages that are both writable and executable, except under Apple's own JIT exception, and App Store Review Guideline 2.5.2 restricts code that changes the behavior of an application after review.

**Consequence.** On iOS, code runs on the bytecode interpreter, and native code is used only when compiled ahead of time and linked into the signed application. Native FASLs are not loaded at run time.

## 4.4 Native Code Loading on macOS

**Status.** Verified, with conditions. The Hardened Runtime requires signed code unless the application uses `MAP_JIT` together with the JIT entitlement (on Apple silicon).

**Consequence.** Development builds carry the JIT entitlement; distributed images are compiled ahead of time and signed.

## 4.5 macOS as a Target

**Status.** Clarified. macOS 27 supports only Apple silicon; macOS 26 (Tahoe) was the last release for Intel-based Macs.

**Consequence.** The macOS target is AArch64. Intel-based macOS has low priority.

## 4.6 Native Code Loading on Android

**Status.** Verified 2026-11-30. Android expects an application to load only binary code embedded in its APK. Android 10 and later block `execve()` on files in the application's writable home directory (W^X), and a later policy change applies the same restriction to `dlopen()`. Google Play forbids downloading `.so` files from sources other than Google Play, except for code that runs in a virtual machine or interpreter with only indirect access to the Android APIs. Applications that target Android 15 or later must support 16 KB memory pages (a Google Play requirement since 2025-11-01).

**Consequence.** Android is a delivery target, like iOS: native code is compiled ahead of time into `.so` files within the APK, aligned for 16 KB pages, and downloaded FASLs contain bytecode only. Whether an interpreter with a full foreign-function interface qualifies for the Google Play interpreter exception is a question for each party that publishes on Google Play.

## 4.7 Instruction-Set Architectures

**Status.** Inferred. macOS, iOS and Android all require AArch64, which the original list of platforms did not name.

**Consequence.** AArch64 is a first-tier instruction-set architecture, together with RISC-V and x86-64.

## 4.8 WebAssembly as a Target

**Status.** The features are verified: WebAssembly 3.0 became the current standard in September 2025, adding garbage collection, tail calls, native exception handling and 64-bit memory. WebAssembly is a typed stack machine with structured control flow, unlike the register architectures, so native code on WebAssembly means generated WebAssembly modules. Unverified: whether standalone (WASI) runtimes permit a running module to compile and load new modules without assistance from the host. A module cannot inspect its own call stack, which affects the scanning of garbage-collection roots.

**Consequence.** The Metamachine models a stack machine with structured control flow. Phase 0 decides between WebAssembly garbage collection and an EigenLisp-managed heap in linear memory with a shadow stack.

## 4.9 GPU Interfaces by Platform

**Status.** Verified. Apple deprecated OpenCL in macOS 10.14 in favor of Metal. Android 16 corresponds to Vulkan 1.4; devices that launch with Android 13 or later should support Vulkan 1.3.

**Consequence.** The GPU backends are Metal (Apple platforms), Vulkan (Android, Linux and Windows) and CUDA (NVIDIA). AMD (HIP and ROCm) follows later. Each is reached through the foreign-function interface (see [Phase 5](phases/5-gpu.md)).

## 4.10 Intermediate Representations of GPU Frameworks

Added 2026-12-22.

**Status.** Verified 2026-12-22 (see [Phase 0 research](../research/05-gpu/gpu-interfaces.md)). SPIR-V and PTX are documented. Metal's intermediate representation (AIR) has no public specification.

**Consequence.** No GPU intermediate representation is described by the Metamachine. Kernels are emitted as source in each framework's language and compiled by the framework's run-time compiler through the FFI (decided 2026-12-22).
