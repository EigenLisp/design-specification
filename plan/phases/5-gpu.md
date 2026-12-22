# Phase 5: EigenLisp GPU

## Kernel Language

Device code is written in a typed, restricted subset of Common Lisp, and compiled by portable Common Lisp code to the following targets:

1. Metal (macOS and iOS)
2. SPIR-V (Vulkan: Linux, Windows and Android)
3. PTX (NVIDIA CUDA)
4. AMD (HIP and ROCm)
5. WGSL (WebGPU in browsers, for the WebAssembly target)

## Host Runtime

Device discovery; buffers and unified memory; queues and streams; synchronization; and the mapping of device errors to conditions of the Common Lisp condition system.

## Portability

Code generation is written in portable Common Lisp and runs on any implementation. The bindings to the host interfaces use the EigenLisp foreign-function interface on EigenLisp and CFFI elsewhere, so that other implementations also receive GPU support.

## Libraries

Kernels in the manner of BLAS, fast Fourier transforms, reductions and scans, random-number generation, and stencil and PDE kernels; integration with the array types of Phase 4.

## Native Code for NVIDIA

The native machine instruction set of NVIDIA GPUs (SASS) is not known to be publicly documented as an assembler target (unverified), so native code for NVIDIA GPUs is expected to mean PTX. This is to be confirmed in Phase 0.

## Deliverables

A single kernel source that runs on Vulkan, Metal and CUDA with matching results.
