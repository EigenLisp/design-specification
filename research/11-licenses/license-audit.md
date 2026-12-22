# License Audit

## Subject

The licenses of third-party code that the plan names for vendoring or derivation (the BBN Butterfly sources, the Sail RISC-V model and ansi-test), and of the other third-party code identified by the research of Phase 0 as a candidate for reuse, assessed for compatibility with distribution under the MIT License.

## Sources

1. BBN Butterfly Lisp, release 2.00, file `COPYRIGHT` (see [Butterfly](../01-butterfly/butterfly-lisp.md)). Verified 2026-12-22.
2. Sail RISC-V model, file `LICENCE` and source headers (`SPDX-License-Identifier: BSD-2-Clause`), via a mirror of `riscv/sail-riscv`. Verified 2026-12-22.
3. Sail README (opam package `sail`, versions 0.15 and 0.19) and Debian copyright file for `sail-ocaml` 0.19.1. Verified 2026-12-22.
4. CGEN licensing exception, binutils mailing list, May 2003, and CGEN mailing-list threads of 2002 and 2007. Verified 2026-12-22.
5. SBCL `COPYING` (version 1.0.23) and the Debian and Ubuntu copyright files for SBCL. Verified 2026-12-22.
6. The research documents of Phase 0, for the licenses recorded there with their sources.
7. ansi-test repository (https://gitlab.common-lisp.net/ansi-test/ansi-test). Not consulted: access was refused by the site's bot protection on 2026-12-22.

## Criteria

1. **Compatible for vendoring and derivation**: permissive licenses (MIT, BSD 2-Clause, BSD 3-Clause, Apache 2.0, public domain) whose conditions are notices and disclaimers. Derived code keeps the original notice alongside the project's.
2. **Compatible with conditions**: permissive terms with additional obligations that the MIT License does not impose. Vendoring is possible, but the obligations travel with the code and must be stated.
3. **Design study only**: copyleft licenses (GNU GPL, LGPL, LLGPL, AGPL) and proprietary specifications. No code is copied into the project's repositories.

## Findings

| Code | Plan's use | License | Category |
|---|---|---|---|
| BBN Butterfly Lisp, BBN parts | Study; possible derivation | BBN, 1992: use, copy, modify and distribute without fee; notices retained; no use of BBN's name in advertising (source 1) | Compatible (permissive) |
| BBN Butterfly Lisp, MIT C Scheme parts | Study; possible derivation | MIT, 1987–1988: copy, redistribute and use for any purpose, provided the notice is kept, users make best efforts to return improvements to the MIT Scheme project and inform MIT of noteworthy uses, resulting materials acknowledge the use, and MIT's name is not used in advertising (source 1) | Compatible with conditions |
| Sail RISC-V model | Reference model; possible vendoring | BSD 2-Clause, except the snapshots of Lem and Sail libraries in `prover_snapshots`, which carry their own licenses (source 2) | Compatible |
| Sail (the tool) | External tool | BSD 2-Clause for the implementation; some files BSD 3-Clause, Apache 2.0 or Expat; Arm-derived models BSD 3-Clause Clear (source 3) | Compatible (external tool) |
| ansi-test | Conformance suite in CI | Not determined (source 7) | Undetermined |
| CGEN | Design study | GNU GPL (version 2 at the time of the sources; transfer to the FSF and GPL version 3 was discussed in 2007), with an exception that gives unlimited permission to copy, distribute and modify the *output* of CGEN (source 4) | Design study only |
| SBCL | Development host; study | Public domain, or the FreeBSD license where public domain is not possible; notices of MIT, Symbolics, Xerox and Gerd Moellmann retained for LOOP, PCL and other parts; one GPL file (an Alpha linker script) (source 5) | Compatible, with notices |
| ACL2 x86isa books | Reference model | BSD 3-Clause (see [ACL2 Machine Models](../06-formal-foundations/acl2-machine-models.md)) | Compatible |
| Mezzano | Study; possible reuse | MIT (see [Mezzano](../02-vm-kernel-designs/mezzano.md)) | Compatible |
| uLisp | Study; possible reuse | MIT (see [uLisp](../09-numerical-libraries/ulisp.md)) | Compatible |
| MAGICL | Possible backend or dependency | BSD 3-Clause (see [Numerical Libraries](../09-numerical-libraries/numerical-libraries.md)) | Compatible |
| Chisel | Design study | Apache 2.0 | Compatible (not used) |
| CLISP | Design study | GNU GPL | Design study only |
| ECL | Design study; result comparison | GNU LGPL 2.1 or later | Design study only |
| GCC, vmgen, Eigen Compiler Suite | Design study | GNU GPL | Design study only |
| numcl, oclcl | Design study | LGPL, LLGPL | Design study only |
| cl-cuda | Design study | MIT or LLGPL (reported inconsistently) | Undetermined |
| SPIR-V, Metal Shading Language and PTX specifications | Descriptions of instruction sets | Proprietary specification texts | Description only; no text copied |
| Scheme 48, Clasp, Hoot, LLA, Petalisp | Design study | Not checked | Undetermined |

## Relevance to EigenLisp

1. The three items the plan names are clear except ansi-test: the Sail RISC-V model may be vendored under its BSD 2-Clause License, keeping its notice; the BBN Butterfly sources may be studied and derived from, but any derived code that comes from the MIT C Scheme parts carries MIT's 1987 conditions, which go beyond the MIT License and must be recorded with the code.
2. Running ansi-test in continuous integration does not require vendoring it; its license matters only if it is copied into a repository. Its license must still be determined before Phase 6.
3. CGEN's exception for its output is notable: code *generated* by CGEN may be used without the GPL's terms. This does not extend to CGEN itself, which remains a design study only.
4. The plan's rule (third-party notices kept alongside derived or vendored code) is sufficient for every compatible entry above. For the MIT C Scheme conditions, the project should record the obligations in the repository that contains the derived code.

## Open Questions

1. The license of ansi-test must be determined from its repository, which refused automated access. The orchestrator may wish to check it directly.
2. The licenses marked *not checked* are needed only if code from those projects is to be reused.
3. Whether the MIT 1987 conditions on C Scheme have been superseded for the C Scheme code in Butterfly Lisp (for example by later relicensing of MIT Scheme) is not determined; the conditions in the Butterfly archive are the ones that apply to that copy.
