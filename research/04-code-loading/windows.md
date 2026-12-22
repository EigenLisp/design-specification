# Code Loading on Windows

## Subject

The rules under which a Windows process may generate and execute native code at run time, and the mitigations that restrict it.

## Sources

1. Microsoft, "Control Flow Guard for platform security", Microsoft Learn. Verified 2026-12-22 for its introduction.
2. M. Miller and D. Weston, "Mitigating Native Remote Code Execution", CanSecWest 2017, slides. Verified 2026-12-22 for the slides on Arbitrary Code Guard.
3. "Arbitrary Code Guard (ACG)", KernelSight. Verified 2026-12-22.
4. McAfee Labs, "Microsoft's June Patch Kills Potential CFG Bypass". Verified 2026-12-22 for its description of `PAGE_TARGETS_INVALID` and `SetProcessValidCallTargets`.
5. F. Falcón, "Exploiting Adobe Flash Player in the Era of Control Flow Guard", Black Hat Europe 2015, slides. Verified 2026-12-22 for the slides on JIT code and CFG.

## Findings

1. **Default.** A Windows process may allocate executable memory with `VirtualAlloc` and change protections with `VirtualProtect`, so a compiler can install code at run time by allocating writable memory, writing code and making it executable (sources 2 and 3, by contrast with the restricted case below).
2. **Control Flow Guard (CFG).** CFG restricts the targets of indirect calls to valid call targets (source 1). By default, when memory is allocated or protected as executable, every location in the region is marked a valid call target (source 5). A JIT compiler can instead allocate with `PAGE_TARGETS_INVALID` and register only the entry points of its functions with `SetProcessValidCallTargets` (source 4).
3. **Arbitrary Code Guard (ACG).** ACG, introduced in Windows 10 version 1703 (build 15063), is an optional per-process mitigation that enforces W^X: allocations with `PAGE_EXECUTE_READWRITE`, and changes of protection from writable to executable, fail with a "dynamic code blocked" error (sources 2 and 3). Processes that need JIT compilation under ACG use a separate process to generate code and share it (source 3).
4. **Code Integrity Guard (CIG)** restricts the images a process may load to signed ones (source 2).

## Relevance to EigenLisp

1. On Windows, EigenLisp can generate and load native code at run time, as the plan's platform matrix states. No entitlement is required by default.
2. **CFG.** EigenLisp's native code must interoperate with CFG-enabled host code. Registering only function entry points as valid call targets, rather than whole code regions, is the hardened practice; the VLM's code-installation primitive should do so where the API is available.
3. **ACG.** In processes with ACG enabled (for example when EigenLisp is embedded in a hardened host, or when an administrator enforces it), run-time code generation fails. EigenLisp must then fall back to the bytecode interpreter, as on the delivery-only platforms, or generate code out of process. The evaluator mode's fallback (plan, section 2.1) should cover this case explicitly.
4. **W^X discipline.** Writing code into writable pages and then making them executable, never both at once, is compatible with ACG-free hardening and with the macOS model; one code-installation primitive can serve both platforms.

## Open Questions

1. Whether Windows on Arm (AArch64), not among the first platforms, imposes further constraints is not surveyed.
2. Whether ACG can be detected reliably at run time, so that the fallback is chosen in advance rather than after a failure, is not determined.
