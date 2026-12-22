# The Eigen Compiler Suite

## Subject

The Eigen Compiler Suite (ECS) of Florian Negele, a multi-target compiler kit with a documented intermediate language.

## Sources

1. The Eigen Compiler Suite (https://ecs.openbrace.org/). Not consulted directly in this survey.
2. The EigenCompilerSuite organization on GitHub (https://github.com/EigenCompilerSuite), an unofficial mirror of parts of source 1. Verified 2026-12-22 for its description.
3. R. Keller, EiGen (https://github.com/rochus-keller/EiGen), a migration of part of the ECS backend to C++11. Verified 2026-12-22 for its description.
4. Project plan, [Naming and Identifiers](../../plan/08-naming-and-identifiers.md), which records ECS as distributed under the GNU GPL, version 3 or later, and as apparently inactive since about 2024.

## Findings

1. ECS is a toolchain of compilers, pretty printers, interpreters, assemblers and linkers for several programming languages and hardware architectures (source 2).
2. It is designed as a compiler kit: its intermediate language is documented, and is supported by an assembler, a disassembler and an interpreter (source 2). A user manual documents the toolchain.
3. A third party has migrated part of the ECS backend for i386, x86-64, ARM and AArch64 to C++11, and connected a C compiler to the ECS intermediate representation (source 3), which indicates that the backend can be reused separately.

## Relevance to EigenLisp

1. ECS demonstrates a small toolchain built around one documented intermediate language with an assembler, a disassembler and an interpreter for that language. This is the arrangement planned for the VLM bytecode, which the Metamachine describes as one more automaton with the same set of generated tools.
2. ECS is distributed under the GNU GPL (source 4). It is studied for its design only; no code is copied into the project's repositories.
3. ECS is also a known neighbor of the name EigenLisp (plan, section 8.5).

## Open Questions

1. The ECS user manual and the definition of its intermediate language have not been read; only secondary descriptions were consulted. A comparison of the ECS intermediate language with the VLM bytecode requires reading them; see [Insufficient Depth](../README.md#insufficient-depth).
2. Whether ECS generates its backends from machine descriptions or implements them by hand is not determined.
