# EigenLisp Phase 0 Research

This directory contains the research of Phase 0 of the [project plan](../plan/phases/0-research.md). Each subdirectory corresponds to an item of the scope of Phase 0, and carries the number of that item.

## Method

Each subject is surveyed at a depth sufficient to identify its relevance to EigenLisp. Where a survey is insufficient for a decision in a later phase, the document says so under *Open Questions*, and the subject is listed under [Insufficient Depth](#insufficient-depth) below.

Each document contains the following sections:

1. **Subject.** What is surveyed.
2. **Sources.** The sources consulted. Each is marked *verified* (consulted directly, with the date) or *unverified* (known only from a secondary source). For an arXiv preprint, the version consulted, its version history and any journal reference are given, and differences from the published version are noted or stated to be undetermined.
3. **Findings.** A summary of the subject, in paraphrase. Text from sources is not reproduced beyond short quotations.
4. **Relevance to EigenLisp.** The bearing of the findings on the phases of the plan.
5. **Open Questions.** Questions that the survey does not settle.

Sources distributed under licenses incompatible with the MIT License (for example the GNU GPL) are studied for their design only; no code from them enters the project's repositories.

## Contents

| Item | Directory | Subject | Status |
|---|---|---|---|
| 1 | [01-butterfly](01-butterfly/) | Butterfly Common Lisp and Butterfly Scheme | surveyed |
| 2 | [02-vm-kernel-designs](02-vm-kernel-designs/) | Virtual machine and kernel designs | surveyed |
| 3 | [03-metamachine-prior-art](03-metamachine-prior-art/) | Prior art for the Metamachine | surveyed |
| 4 | [04-code-loading](04-code-loading/) | Code-loading rules (macOS, Windows) | surveyed |
| 5 | [05-gpu](05-gpu/) | GPU interfaces | surveyed |
| 6 | [06-formal-foundations](06-formal-foundations/) | Groundwork for the equivalence proofs | surveyed |
| 7 | [07-computational-mechanics](07-computational-mechanics/) | Computational mechanics | surveyed |
| 8 | [08-webassembly](08-webassembly/) | WebAssembly | surveyed |
| 9 | [09-numerical-libraries](09-numerical-libraries/) | Numerical libraries and uLisp | surveyed |
| 11 | [11-licenses](11-licenses/) | License audit | surveyed |

Item 10 of the scope (governance and the minimal set of primitives) is a set of decisions, not research. Its documents, together with the glossary, reside outside this directory.

## Insufficient Depth

Subjects for which a survey is insufficient are listed here as they are identified, with the decision that requires more depth.

| Subject | Document | Needed for |
|---|---|---|
| Affix grammars and other restricted two-level formalisms | [algol-68-definition.md](03-metamachine-prior-art/algol-68-definition.md) | Choice of the parametrization mechanism of the Metamachine description language (Phase 1) |
| CGEN's register transfer language, in detail | [cgen.md](03-metamachine-prior-art/cgen.md) | Design of the semantics of the Metamachine description language (Phase 1) |
| nML's attribute-grammar semantics, in detail | [nml-lisa-archc.md](03-metamachine-prior-art/nml-lisa-archc.md) | Structure of the Metamachine description language (Phase 1) |
| The intermediate language of the Eigen Compiler Suite | [eigen-compiler-suite.md](03-metamachine-prior-art/eigen-compiler-suite.md) | Comparison with the VLM bytecode (Phases 1 and 2) |
| Formal statement of the candidate definitions; choice of the class of the metamachine itself | [candidate-definitions.md](06-formal-foundations/candidate-definitions.md) | Statement and mechanization of the equivalence theorem (Phase 6); requires a decision of the orchestrator |
| The CLISP instruction set and design rationale (sections 37.5 and 37.7) | [clisp-and-clasp-bytecode.md](02-vm-kernel-designs/clisp-and-clasp-bytecode.md) | VLM primitive specification (end of Phase 0) |
| The ECL bytecode instruction set | [ecl.md](02-vm-kernel-designs/ecl.md) | VLM primitive specification (end of Phase 0) |
| The CADR and I-Machine macroinstruction sets | [lisp-machine-macrocode.md](02-vm-kernel-designs/lisp-machine-macrocode.md) | VLM primitive specification (end of Phase 0) |
| The MIT Scheme microcode (object representation, garbage collector) | [cscheme-microcode.md](02-vm-kernel-designs/cscheme-microcode.md) | Core runtime of the VLM (Phase 2) |
| SBCL register allocation and storage classes | [sbcl.md](02-vm-kernel-designs/sbcl.md) | Native backends (Phase 3) |
| Mezzano compiler backend and garbage collector | [mezzano.md](02-vm-kernel-designs/mezzano.md) | Native backends (Phase 3) and core runtime (Phase 2) |
| The primitives used by the Butterfly Common Lisp layer, and its interface to the Scheme runtime | [butterfly-lisp.md](01-butterfly/butterfly-lisp.md) | VLM primitive specification (end of Phase 0); layers of EigenLisp Core (Phase 3) |
| The mapping of Common Lisp control operators and dynamic binding onto WebAssembly (exceptions or CPS conversion), with costs | [design-questions.md](08-webassembly/design-questions.md) | WebAssembly target of the VLM (Phase 2) |
| The AMDGPU and WGSL targets | [gpu-interfaces.md](05-gpu/gpu-interfaces.md) | GPU backends for AMD and WebGPU (Phase 5) |
| Petalisp | [numerical-libraries.md](09-numerical-libraries/numerical-libraries.md) | Parallel array computation in EigenLisp Libraries (Phase 4) |
