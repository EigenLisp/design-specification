# McCarthy: M-Expressions and S-Expressions

## Subject

The meta-expressions (M-expressions) and symbolic expressions (S-expressions) of the original definition of LISP, and the universal function `apply`.

## Sources

1. J. McCarthy, "Recursive Functions of Symbolic Expressions and Their Computation by Machine, Part I", *Communications of the ACM* 3(4), April 1960. Verified 2026-12-22 from a scan of the paper (introduction).
2. J. McCarthy, "Recursive Functions of Symbolic Expressions and Their Computation by Machine", MIT AI Memo 8, 1959-03-13 (the draft of source 1). Verified 2026-12-22 as a catalogue entry only.
3. M. I. Levin et al., *LISP 1.5 Programmer's Manual*, MIT Computation Center and Research Laboratory of Electronics, 1962-08-17. Verified 2026-12-22 for its table of contents (section 1.4, "The LISP Meta-language").
4. J. McCarthy, "History of Lisp" (web edition). Verified 2026-12-22 for the passage on the M-notation.

## Findings

1. Source 1 founds LISP on a scheme for representing the partial recursive functions of a class of symbolic expressions, independent of any computer. S-expressions are the data; S-functions are the functions on them.
2. Functions on S-expressions are written in M-expressions, a separate notation with function application in brackets and conditional expressions. Source 3 calls S-expressions the data language and M-expressions the meta-language.
3. Every M-expression has a representation as an S-expression. The universal S-function `apply`, which evaluates the S-expression representation of a function on its arguments, plays the theoretical role of a universal Turing machine and the practical role of an interpreter.
4. An interpreter for the S-expression representation was implemented before any compiler for M-expressions. Programs written directly as S-expressions became the practice, and, according to source 4, the M-notation was never fully defined. Later attempts to revive an M-expression syntax (MLisp, CGOL) were short-lived (unverified).

## Relevance to EigenLisp

1. **Meta level and object level.** The pair of a meta-language and a data language corresponds to the pair of a Metamachine description and the automaton it describes. The plan records, as an open question for the Metamachine description language, whether the two levels are separated (Phase 1).
2. **Programs as data.** The representation of every M-expression as an S-expression, and the outcome that the representation displaced the notation, argue for a Metamachine description language whose descriptions are ordinary Lisp data, manipulable by Lisp programs, rather than a separate notation.
3. **Universality.** `apply` as a universal function is the model for describing the VLM bytecode as one more automaton (Phase 1): an interpreter for the VLM is a universal machine for the automata that the Metamachine describes.

## Open Questions

None that require more than a survey.
