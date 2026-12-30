# EigenLisp Project Plan

Version 66, 2026-12-30.

This directory contains the project plan of EigenLisp. Each section of the plan is a separate document.

## Contents

1. [Project Goals](01-project-goals.md)
2. [Decisions](02-decisions.md)
3. [Assumptions](03-assumptions.md)
4. [Premises](04-premises.md)
5. [Platform Matrix](05-platform-matrix.md)
6. Phases
   - [Phase 0: Research](phases/0-research.md)
   - [Phase 1: EigenLisp Metamachine](phases/1-metamachine.md)
   - [Phase 2: EigenLisp VLM](phases/2-vlm.md)
   - [Phase 3: EigenLisp Core](phases/3-core.md)
     - [Compiler Optimizations](phases/3-compiler-optimizations.md)
   - [Phase 4: EigenLisp Libraries](phases/4-libraries.md)
   - [Phase 5: EigenLisp GPU](phases/5-gpu.md)
   - [Phase 6: EigenLisp Validation](phases/6-validation.md)
   - [Phase 7: Quantum Extensions](phases/7-quantum-extensions.md)
   - [Phase 8: EigenLisp Open Standards](phases/8-open-standards.md)
7. [Dependencies](07-dependencies.md)
8. [Naming and Identifiers](08-naming-and-identifiers.md)
9. [Embedded Architectures Under Review](09-embedded-architectures.md)
10. [Out of Scope](10-out-of-scope.md)
11. [Open Decisions](11-open-decisions.md)

## Conventions

The term *orchestrator* denotes the project lead, who directs the project and makes its design decisions.

A statement marked *unverified* has not been checked against a primary source. A statement marked *verified* names its source or the date on which it was checked.

Error terminology (for example *an error is signaled* and *the consequences are undefined*) has the meaning given in Section 1.4.2 of the ANSI Common Lisp standard. The terms *implementation-dependent* and *implementation-defined* have the meanings given in its Glossary.

## Authorship

Drafted by Claude (Anthropic). Project direction and design decisions by the orchestrator, "the Phoeron" Colin J.E. Lupton.
