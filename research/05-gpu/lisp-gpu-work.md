# Existing GPU Work in Common Lisp

## Subject

Common Lisp libraries that generate GPU kernels: cl-cuda, oclcl, AVM and Varjo/CEPL.

## Sources

1. M. Takagi, cl-cuda, README (https://github.com/takagi/cl-cuda) and its reference manual (Quickref, 2026-05-15). Verified 2026-12-22.
2. gos-k, oclcl, README (https://github.com/gos-k/oclcl) and its Quickdocs entry (2026-01-01). Verified 2026-12-22.
3. M. Takagi, AVM, README (https://github.com/takagi/avm). Verified 2026-12-22.
4. C. Baggers, CEPL, README (https://github.com/cbaggers/cepl). Verified 2026-12-22.

## Findings

1. **cl-cuda.** A kernel description language in S-expressions, with kernel functions, kernel macros and kernel symbol macros, together with bindings to the CUDA driver API. Kernels are compiled lazily on first launch: to CUDA C, then by NVIDIA's `nvcc` to PTX, then loaded through the driver API. Memory blocks abstract host and device memory (source 1). The last push recorded is from July 2021. Its license is given as MIT by its reference manual and by a repository index, and as LLGPL by the Awesome Common Lisp list; the discrepancy is not resolved.
2. **oclcl.** A fork of cl-cuda's C generator for OpenCL: S-expression kernels translated to OpenCL C (source 2). Licensed under the LLGPL.
3. **AVM.** An array vector-math library by the author of cl-cuda, whose kernel functions run on CPUs with multiple threads or on CUDA (source 3).
4. **Varjo and CEPL.** Varjo translates a Lisp-like language to GLSL; CEPL builds on it a REPL-oriented interface to OpenGL (source 4). These target graphics shaders rather than compute.

## Relevance to EigenLisp

1. The existing libraries generate *source text* in a C-like language (CUDA C, OpenCL C, GLSL) and depend on the vendor's compiler. EigenLisp GPU instead plans to generate the intermediate representations directly (SPIR-V, PTX), which removes the dependency on `nvcc` and on OpenCL compilers. For Metal, source generation (MSL) appears unavoidable (see [GPU Interfaces](gpu-interfaces.md)).
2. cl-cuda's kernel macros and kernel symbol macros, and its lazy compilation on first launch, are design precedents for the kernel language of Phase 5.
3. The libraries' licenses (MIT or LLGPL) determine whether code can be reused; this is for the license audit (item 11).

## Open Questions

1. The license of cl-cuda is inconsistently reported and must be checked against its repository.
