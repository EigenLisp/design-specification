# Numerical Libraries in Common Lisp

## Subject

The Common Lisp numerical libraries named in the plan: MAGICL, numcl, Petalisp and LLA.

## Sources

1. MAGICL, Quickdocs entry (2024-10-12) and README (repositories `rigetti/magicl`, `quil-lang/magicl`). Verified 2026-12-22.
2. numcl, README (https://github.com/numcl/numcl) and Quickdocs entry (2022-11-07). Verified 2026-12-22.
3. LLA, README (https://github.com/Lisp-Stat/lla). Verified 2026-12-22.
4. Petalisp (M. Heisig). Not consulted in this survey.

## Findings

1. **MAGICL** (Rigetti Computing; now maintained under `quil-lang`). Matrix algebra with two layers: MAGICL/CORE, in pure ANSI Common Lisp, and extensions that install *backends* (`:lisp`, `:blas`, `:lapack`, `:expokit`), selected dynamically with a preference order (`with-backends`). The extensions require libffi and BLAS/LAPACK. It supports SBCL, CCL and ECL on AMD64; the non-portable code is confined to two files. License: BSD 3-Clause (source 1). Last recorded push: July 2024.
2. **numcl** (M. Asai). A clone of NumPy's interface in pure Common Lisp, favouring correctness over speed. Its arrays are ordinary specialized Common Lisp arrays, not a custom class; functions follow NumPy's names and return arrays of the most specific element type. Version 0.2.0 was released in February 2020; CI tests SBCL, CCL and ECL. License: LGPL (source 2).
3. **LLA** (now under Lisp-Stat). A high-level interface to BLAS and LAPACK that keeps data in Lisp arrays, accessible with `aref`, and uses CLOS; it supports 64-bit integer (ILP64) LAPACK builds by configuration (source 3). License not checked.
4. **Petalisp.** Not surveyed (source 4).

## Relevance to EigenLisp

1. **Backends.** MAGICL's division into a portable core and dynamically selected backends is the pattern the plan prescribes for EigenLisp Libraries: conforming code with fast paths gated on `#+eigenlisp` (Phase 4). An EigenLisp backend could be added to MAGICL rather than duplicating its interface, subject to the orchestrator's decision.
2. **Ordinary arrays.** numcl and LLA both keep data in ordinary specialized Common Lisp arrays. The plan's optimization of specialized arrays in EigenLisp Core (Phase 3) benefits libraries written this way without change.
3. **Licenses.** MAGICL's BSD 3-Clause License is compatible with the MIT License; numcl's LGPL is not suitable for vendoring into MIT-licensed repositories. These libraries can be used as dependencies or comparisons, not copied, unless the license audit (item 11) determines otherwise.

## Open Questions

1. Petalisp, which compiles lazy array computations for parallel execution, is not surveyed; it is the closest of the four to the parallelism goals of the plan. See [Insufficient Depth](../README.md#insufficient-depth).
2. Whether EigenLisp Libraries should build on MAGICL's interface or define its own is a decision for Phase 4.
