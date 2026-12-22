# 5. Platform Matrix

The following table lists the first-tier platforms. The column "REPL compiles to" gives the target of the REPL when `eigl:*evaluator-mode*` is `:compile`, the default.

| Platform | Instruction set | Bytecode VM | Native code | REPL compiles to | GPU backend |
|---|---|---|---|---|---|
| Linux | RISC-V RV64GC | yes | run time and ahead of time | native code | Vulkan, where drivers exist |
| Linux | x86-64 | yes | run time and ahead of time | native code | Vulkan, CUDA |
| Windows | x86-64 | yes | run time and ahead of time | native code | Vulkan, CUDA |
| macOS | AArch64 | yes | run time (JIT entitlement) and ahead of time | native code in builds with the JIT entitlement; bytecode otherwise | Metal |
| iOS | AArch64 | yes | ahead of time only | bytecode | Metal |
| Android | AArch64 (x86-64 in the emulator) | yes | ahead of time only (`.so` files in the APK) | bytecode | Vulkan |
| Linux | AArch64 | yes | run time and ahead of time | native code | Vulkan (for example the VideoCore VII of the Raspberry Pi 5) |
| Browser or standalone runtime | WebAssembly 3.0 | yes (interpreter compiled to WebAssembly) | generated WebAssembly modules (in browsers, instantiated through the host at run time; in standalone runtimes, to be confirmed in Phase 0) | WebAssembly modules in browsers; in standalone runtimes, to be confirmed, with bytecode as the fallback | WebGPU (browsers) |
| Embedded (candidates) | Cortex-M (Thumb), RV32 | MCU profile | ahead of time | interpreted if the image omits the compiler; bytecode if it includes it | none |
