# 7. Dependencies

1. Phase 0 precedes all later phases.
2. Phase 1 precedes Phase 2, which precedes Phase 3.
3. Development of Phase 4 can proceed in parallel from the start, on any conforming implementation. Its acceptance testing depends on Phase 3 (EigenLisp Core), including the support for ASDF.
4. Phase 5 depends on the foreign-function interface of Phase 2 and on Phase 4 (the array types). Its code generation can be developed on any conforming implementation with CFFI.
5. Phase 6 runs continuously, and gates each release.
6. Phase 7 is not planned. Its dependencies are to be determined in its review; they are expected to include Phases 1 through 4.
7. Phase 8 depends on Phase 4: on its rules, on its portability layer, and on any of its libraries that a library of Phase 8 uses. Research and design can proceed from the start. Development can proceed on any conforming implementation once the scope is decided and the portability layer exists; it does not wait for the completion of Phase 4. Acceptance testing depends, as that of Phase 4 does, on Phase 3.
