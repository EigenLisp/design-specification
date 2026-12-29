# 8. Naming and Identifiers

Decided 2026-11-30 unless another date is given.

## 8.1 Name

The name is EigenLisp, written as one word. "Eigen Common Lisp" is not used, since its abbreviation would coincide with that of ECL. The abbreviation is *eigl*.

## 8.2 Components

Each component carries the prefix "EigenLisp".

| Component | Phase | Package and system prefix | Repository |
|---|---|---|---|
| EigenLisp Metamachine | 1 | `eigl-metamachine` | `metamachine` |
| EigenLisp VLM | 2 | `eigl-vlm` | `virtual-lisp-machine` |
| EigenLisp Core (the ANSI implementation) | 3 | `eigenlisp` (user-facing); `eigl-*` (internal) | `common-lisp-core` |
| EigenLisp Libraries | 4 | `eigl-<library>` | not yet created |
| EigenLisp GPU | 5 | `eigl-gpu` | not yet created |
| EigenLisp Validation | 6 | `eigl-validation` | not yet created |
| EigenLisp Open Standards | 8 | `eigl-<library>` | not yet created |

The repository names were chosen on 2026-12-22. Package and system names keep the prefixes above regardless of the name of the repository that contains them. The name of EigenLisp Open Standards was chosen on 2026-12-29. Its prefix is proposed: it applies the rule of [Decisions](02-decisions.md), 2.7, in the form used for EigenLisp Libraries. If it is adopted, no library of one of the two takes the name of a library of the other.

## 8.3 Other Identifiers

| Identifier | Value |
|---|---|
| Command | `eigenlisp`, with the alias `eigl` |
| Feature in `*features*` | `:eigenlisp` |
| Value of `lisp-implementation-type` | `"EigenLisp"` |
| File type of compiled files | `efasl` |
| File type of source files | `lisp` |

## 8.4 Names Avoided

- `eigen` alone, which is the name of the C++ Eigen library
- `EL`, which reads as Emacs Lisp
- `EGL`, which is a Khronos graphics interface

## 8.5 Known Neighbors

The following are accepted risks: "EIGEN" trademarks registered in the United States in software classes (Eigen Technologies; EIGENLAYER and others of Eigen Labs); the Eigen Compiler Suite, a small project under the GNU GPL that appears to have been inactive since about 2024; and the C++ Eigen library.

## 8.6 Availability

Checked 2026-11-30: no web results for the exact name; `eigenlisp` and `eigl` absent from PyPI, npm and crates.io; no Quicklisp project of either name; no DNS records for eigenlisp.org, eigenlisp.com, eigenlisp.dev, eigenlisp.io or eigenlisp.net (whether the domains are registered was not determined). The Canadian trademark database was not checked.

The GitHub organization `EigenLisp` was created on 2026-12-21.

## 8.7 Earlier Candidates

Holonomy Common Lisp and Phi Common Lisp ranked second; Orrery, Lambdon and Antikythera ranked third. Rejected: Noether, Spinor, Brane, Phasor, Clepsydra, Consmos, Cauchy CL, Hamilton CL and Lagrange CL.
