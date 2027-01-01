# EigenLisp Design Specification

This repository contains the design, specification, planning and build documents of EigenLisp, an implementation of Common Lisp, with standard libraries, for scientific computing, numerical algorithms and computational physics. The source code of each component resides in its own repository in the [EigenLisp](https://github.com/EigenLisp) organization.

## Contents

| Directory | Contents |
|---|---|
| [`plan`](plan/README.md) | The project plan: its goals, decisions, assumptions, premises, platform matrix, phases, dependencies and open decisions |
| [`specification`](specification) | The specifications, in drafts: the [notation of descriptions](specification/description-notation-v0.md) that the Metamachine reads, the [primitives of the VLM](specification/vlm-primitives-v0.md), the [intermediate representations of the compiler](specification/compiler-ir-v0.md), its [native back end](specification/native-backend-v0.md), and the [glossary](specification/glossary.md) |
| [`research`](research/README.md) | The research on which the plan's decisions rest |
| [`results`](results) | The records of measurements: the runs of [ansi-test](results/ansi-test) on Core, the [benchmarks](results/benchmarks/README.md), and the [Metamachine on Core](results/metamachine-on-core/2026-12-31/README.md) |
| [`governance`](governance/README.md) | The rules of the project: roles, decision-making, contributions, conduct and security |

## Status

The proof-of-concept pass is complete, and the components are versioned by their changelogs, one version for each merged pull request (plan, [decision 2.4](plan/02-decisions.md), item 7):

| Component | Repository | Version |
|---|---|---|
| EigenLisp Metamachine | [metamachine](https://github.com/EigenLisp/metamachine) | 0.13.0 |
| EigenLisp VLM | [virtual-lisp-machine](https://github.com/EigenLisp/virtual-lisp-machine) | 0.15.0 |
| EigenLisp Core | [common-lisp-core](https://github.com/EigenLisp/common-lisp-core) | 0.22.1 |

In the [latest recorded run of ansi-test](results/ansi-test/run-2026-12-30-23/README.md), Core passed 21940 of its 21945 tests, and the other 5 failed as expected, compiled by the optimizing compiler, whose first step is complete; the next is its native back end ([plan](plan/phases/3-compiler-optimizations.md)).

Core loads the Metamachine through ASDF, from the project's [fork of ASDF](https://github.com/EigenLisp/asdf), passes its tests, and [generates the kernel of the VLM for x86-64 Linux identical to the one generated on SBCL](results/metamachine-on-core/2026-12-31/README.md).

## About

These documents were written by Claude (Anthropic), under the direction of the maintainer, "the Phoeron" Colin J.E. Lupton, who made the decisions that they record.

## License

The contents of this repository are distributed under the MIT License. See [LICENSE](LICENSE).
