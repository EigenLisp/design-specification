# GPU Intermediate Representations and Interfaces

## Subject

The intermediate representations and languages through which EigenLisp GPU (Phase 5) can reach each GPU backend: SPIR-V (Vulkan), Metal, PTX (NVIDIA), AMDGPU and WGSL (WebGPU); and whether each is documented well enough to be described by the Metamachine (Phase 1).

## Sources

1. Khronos SPIR-V Registry (https://registry.khronos.org/SPIR-V/). Verified 2026-12-22.
2. J. Kessenich, B. Ouriel and R. Krisch, *SPIR-V Specification*, version 1.6, unified. Verified 2026-12-22 for its table of contents and license notice.
3. Apple, *Metal Shading Language Specification*, version 4 (2025-10-23) and version 4.1 (2026-06-04). Verified 2026-12-22 for their title pages and contents.
4. Apple Developer Forums, thread 794744, "Metal IR reference", with the answer of an Apple Developer Technical Support engineer. Verified 2026-12-22.
5. Apple, "Get started with Metal shader converter". Verified 2026-12-22.
6. "Metal toolchain" (`metal-toolchain(7)`), Xcode manual page. Verified 2026-12-22.
7. NVIDIA, *PTX ISA*, release 9.1 (2026-01-08) and the online documentation of versions 9.0 to 9.4. Verified 2026-12-22.
8. AMDGPU documentation and AMD instruction-set reference guides. Not consulted in this survey.
9. W3C, *WebGPU Shading Language* (WGSL). Not consulted in this survey.

## Findings

### SPIR-V

1. SPIR-V is a binary intermediate language for graphics shaders and compute kernels, ingested by OpenCL, OpenGL and Vulkan (source 1). Its current version is 1.6, first released 2021-12-16, with revision 7 on 2026-03-12; a unified specification covers all versions (source 1).
2. Each instruction begins with a word that encodes its opcode and length, followed by 32-bit operands. Khronos publishes machine-readable grammar files (JSON) and headers for the instruction set (source 1).
3. The specification text is protected by Khronos copyright; redistribution of the specification is restricted (source 2).

### Metal

4. Metal kernels are written in the Metal Shading Language (MSL), a language based on C++ (C++17 in version 4.x), specified by Apple (source 3).
5. Metal's intermediate representation, AIR, is an LLVM IR dialect for the virtual target `air64`. Apple's toolchain includes an AIR assembler, disassembler and linker (source 6). Asked for a reference to Metal IR, Apple Developer Technical Support stated that it knew of no reference or specification, and suggested Metal shader converter (source 4).
6. Metal shader converter converts shader intermediate representations in LLVM IR bytecode (DXIL) into Metal IR, as a library and a command-line tool, on macOS and Windows (source 5).

### PTX

7. PTX is a virtual machine and instruction set for general-purpose parallel execution on NVIDIA GPUs. PTX programs are translated to the target hardware instruction set at install time or by the driver. Its stated goals include a stable instruction set across GPU generations and a machine-independent target for compilers (source 7). The documentation specifies the machine model, syntax, state spaces and types, the ABI, the memory consistency model and the instruction set; versions 9.0 to 9.4 were documented by July 2026.
8. NVIDIA's native machine instruction set (SASS) is not documented in source 7; the plan's expectation that native code for NVIDIA GPUs means PTX stands (not checked against other NVIDIA documentation).

## Relevance to EigenLisp

1. **SPIR-V** is fully documented, binary, and accompanied by a machine-readable grammar; it is well suited to a Metamachine description, and the grammar files could be read by the Metamachine to check its description.
2. **PTX** is fully documented, textual and versioned; it is suited to a Metamachine description, but evolves quickly (several versions a year), so a description must be versioned with it.
3. **Metal** has no documented intermediate representation. A Metamachine description of AIR is therefore not possible from public documentation. The Metal backend of Phase 5 must instead generate MSL source and compile it with Apple's compiler (at run time through the Metal API, or ahead of time), or generate LLVM IR in a form that Metal shader converter accepts. The plan's statement that GPU IRs are "described the same way" (Phase 1) holds for SPIR-V and PTX, not for Metal. This should be recorded in the plan.
4. **Licensing.** The SPIR-V and Metal specifications are proprietary texts; describing the instruction sets in the project's own descriptions is not reproduction, but the specification text must not be copied into the repositories.

## Open Questions

1. The AMDGPU and WGSL targets are not surveyed (sources 8 and 9); they are later in the plan's order of priority. See [Insufficient Depth](../README.md#insufficient-depth).
2. Whether Metal shader converter accepts LLVM IR other than DXIL is not determined.
