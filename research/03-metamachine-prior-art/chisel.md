# Chisel

## Subject

Chisel, a hardware construction language embedded in Scala, and FIRRTL, its intermediate representation.

## Sources

1. J. Bachrach, H. Vo, B. Richards, Y. Lee, A. Waterman, R. Avižienis, J. Wawrzynek and K. Asanović, "Chisel: Constructing Hardware in a Scala Embedded Language", *Proceedings of the 49th Design Automation Conference (DAC)*, 2012, pp. 1212–1221. Verified 2026-12-22 for its abstract.
2. A. Izraelevitz, *Unlocking Design Reuse with Hardware Compiler Frameworks*, PhD thesis, University of California, Berkeley, EECS-2019-168, 2019. Verified 2026-12-22 for its abstract and table of contents.
3. FIRRTL project page, Berkeley Architecture Research (https://bar.eecs.berkeley.edu/projects/firrtl.html). Verified 2026-12-22.
4. "Chisel (programming language)", Wikipedia. Verified 2026-12-22 for its license (Apache License 2.0).

## Findings

1. Chisel is embedded in Scala. Hardware is described by Scala programs that construct circuits, so the host language's object orientation, functional programming, parameterized types and type inference are available for writing highly parameterized *generators* of hardware rather than single designs (source 1).
2. A Chisel program is elaborated into FIRRTL, a standardized representation of the elaborated circuit, on which transformations (logic optimization and others) are performed before Verilog is emitted (sources 2 and 3).
3. Source 3 records difficulties of the embedding: new users find it hard to separate the embedded language from the host language, and the emitted Verilog is hard to read and slow to simulate. A well-defined intermediate representation lets other embedded languages target the same framework.
4. Chisel is distributed under the Apache License 2.0 (source 4).

## Relevance to EigenLisp

1. **Embedding.** The Metamachine is a Lisp-hosted description language. Chisel shows the strengths of embedding (the host language's abstractions become the means of parametrization) and its main weakness (the boundary between host and embedded language is hard to see). A Lisp host can make the boundary explicit through distinct operators and data.
2. **Generators.** Chisel's distinction between a design and a generator of designs is the distinction between an instruction-set description and the Metamachine, which generates descriptions and tools.
3. **Intermediate representation.** FIRRTL's role, a defined representation of the elaborated result shared by several front ends, suggests that the Metamachine should define a representation of elaborated descriptions, independent of the surface notation, from which all generators work.

## Open Questions

None that require more than a survey. Chisel targets hardware design, which is outside the scope of the Metamachine except for hardware/software co-design, which the plan does not include.
