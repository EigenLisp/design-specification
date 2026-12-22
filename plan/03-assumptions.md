# 3. Assumptions

1. **Team.** The team is small: the orchestrator and contributors. The cost of maintenance is therefore a design consideration.
2. **Bootstrap.** EigenLisp Core is built directly on the EigenLisp VLM and compiles itself. It is not cross-compiled by SBCL, LispWorks or any other host Lisp. A host Lisp runs only the EigenLisp Metamachine, which generates the VLM and a small seed (see [Phase 3](phases/3-core.md)). When Core runs, the Metamachine is recompiled by EigenLisp, after which no host Lisp is required. Decided 2026-11-30.
3. **Development host of the Metamachine.** The EigenLisp Metamachine is developed on SBCL on Linux, which permits it to be built and tested in an automated Linux environment. It remains portable Common Lisp and is also tested on LispWorks 8.1 on Windows. Decided 2026-11-30.
4. **Scientific priorities.** Control of the IEEE 754 environment; unboxed specialized arrays; SIMD; complex, bignum and rational arithmetic; parallelism (futures, in the manner of Butterfly); and a foreign-function interface to BLAS and LAPACK.
