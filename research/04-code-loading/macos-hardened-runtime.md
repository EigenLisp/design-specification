# Code Loading on macOS: The Hardened Runtime

## Subject

The rules under which a macOS process may generate and execute native code at run time, as they apply to the EigenLisp compiler on AArch64 macOS.

## Sources

1. Apple, "Porting Just-in-Time Compilers to Apple Silicon", Apple Developer Documentation. Verified 2026-12-22.
2. Apple, "Hardened Runtime" and "Configuring the Hardened Runtime", Apple Developer Documentation. Verified 2026-12-22.
3. Apple, "Allow Unsigned Executable Memory Entitlement" (`com.apple.security.cs.allow-unsigned-executable-memory`), Apple Developer Documentation. Verified 2026-12-22.
4. Apple, manual page `pthread_jit_write_protect_np(3)`, libpthread 454.40.3, dated 2020-05-01. Verified 2026-12-22.
5. Apple Developer Forums, thread 776290 (on `allow-unsigned-executable-memory` and `allow-jit`) and thread 821584 (on `allow-jit` on ARM64 in macOS 26). Verified 2026-12-22 for their questions and statements; answers not relied on beyond what is stated below.
6. Mozilla Bugzilla, bug 1837194, "Support MAP_JIT with pthread_jit_write_protect_np on Apple Silicon". Verified 2026-12-22.

## Findings

1. **The JIT entitlement.** An application with the Hardened Runtime may generate code at run time if it carries the `com.apple.security.cs.allow-jit` entitlement. It may then create *one* memory region with the `MAP_JIT` flag (source 1).
2. **Per-thread write protection.** On platforms where `pthread_jit_write_protect_supported_np` returns true, a `MAP_JIT` region is never writable and executable at the same time. Each thread switches its own view of the region between writable and executable with `pthread_jit_write_protect_np`, which must be called before the thread writes to or executes from the region (source 4). The switch is per thread and does not require `mprotect`. After writing code, the instruction cache must be invalidated for the range (sources 4 and 6; the cache-invalidation function is named in secondary sources only).
3. **Allow-lists.** A further entitlement, `com.apple.security.cs.jit-write-allowlist`, enables JIT callback allow-lists: writes to the JIT region are made through `pthread_jit_write_with_callback_np` with a callback from an allow-list, and the application can no longer call `pthread_jit_write_protect_np` (source 1). A variant entitlement allows the allow-list to be frozen late. `pthread_jit_write_protect_np` is not available on iOS (source 1).
4. **Weaker entitlements.** `com.apple.security.cs.allow-unsigned-executable-memory` permits writable and executable memory without the restrictions of `MAP_JIT`, and is described as useful for legacy applications (sources 2 and 3). `com.apple.security.cs.disable-executable-page-protection` is weaker still (source 2). Source 6 records a major JIT compiler moving from the unsigned-executable-memory entitlement to `allow-jit` with `MAP_JIT` on Apple silicon.
5. **iOS.** The question whether `allow-jit` has any application for ordinary third-party iOS applications is raised in source 5; the plan already treats iOS as a delivery-only target (premise 4.3).

## Relevance to EigenLisp

1. The plan's treatment of macOS is confirmed: native code at run time requires a build with the JIT entitlement (development builds), and distributed images should be compiled ahead of time and signed (premise 4.4).
2. **Single region.** The limit of one `MAP_JIT` region means the VLM's code space for run-time compiled code must be one contiguous region, managed by the VLM's own allocator and garbage collector, not a set of separately mapped regions. This is a constraint on the memory layout of Phase 2.
3. **Threads.** Because write protection is per thread, a thread that compiles code writes to the region while other threads continue to execute from it. The compiler's code installation must switch the compiling thread's view, write, switch back and invalidate the instruction cache, as a single primitive of the VLM.
4. **Allow-lists.** If distributed builds that compile at run time are wanted, the allow-list entitlement requires that all writes to the code region go through a small, fixed set of callbacks. Designing the VLM's code-installation primitive as one such callback keeps that option open.

## Open Questions

1. Whether the behaviour of `allow-jit` changed in macOS 26 (source 5, thread 821584) is not determined.
2. Whether an application with `allow-jit` can be distributed through the Mac App Store, and under what review conditions, is not checked.
