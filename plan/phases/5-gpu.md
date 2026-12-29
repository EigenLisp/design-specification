# Phase 5: EigenLisp GPU

## Approach

Each GPU framework is reached through the foreign-function interface. The host interface of the framework is called through the FFI, and kernels are emitted in the source language that the framework accepts, then compiled at run time by the framework's own compiler, also called through the FFI. The Metamachine does not describe GPU instruction sets or intermediate representations. Decided 2026-12-22.

## Kernel Language

Device code is written in a typed, restricted subset of Common Lisp. Portable Common Lisp code translates it into the source language of each framework, which the framework then compiles:

| Backend | Platforms | Emitted language | Compiled by (through the FFI) |
|---|---|---|---|
| Metal | macOS, iOS | Metal Shading Language | the Metal framework's run-time compilation of source |
| Vulkan | Linux, Windows, Android | GLSL (or another language with a library compiler to SPIR-V) | a SPIR-V compiler library, such as shaderc |
| CUDA | NVIDIA GPUs | CUDA C++ | NVRTC, NVIDIA's run-time compilation library |
| AMD | AMD GPUs | HIP | hipRTC, AMD's run-time compilation library |
| WebGPU | browsers (WebAssembly target) | WGSL | the browser's WebGPU implementation |

WebGPU and WGSL are specified by the W3C, and remain part of this phase (see [Phase 8](8-open-standards.md), *Targets of Other Phases*).

The compilers named in the last column are expected to provide run-time compilation as stated; this is to be confirmed for each backend (unverified).

On iOS, kernels compiled ahead of time and packaged in the application are used where run-time compilation of GPU source is not available (to be confirmed).

## Host Runtime

Device discovery; buffers and unified memory; queues and streams; synchronization; and the mapping of device errors to conditions of the Common Lisp condition system.

## Portability

Code generation is written in portable Common Lisp and runs on any implementation. The bindings to the host interfaces and to the run-time compilers use the EigenLisp foreign-function interface on EigenLisp and CFFI elsewhere, so that other implementations also receive GPU support.

## Libraries

Kernels in the manner of BLAS, fast Fourier transforms, reductions and scans, random-number generation, and stencil and PDE kernels; integration with the array types of Phase 4.

## Prior Art

cl-cuda and oclcl translate S-expression kernels into CUDA C and OpenCL C, and invoke an external compiler (see [Phase 0 research](../../research/05-gpu/lisp-gpu-work.md)). EigenLisp GPU follows the same approach, but calls the frameworks' run-time compilers through the FFI instead of an external command.

## Deliverables

A single kernel source that runs on Vulkan, Metal and CUDA with matching results.
