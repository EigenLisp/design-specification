# EigenLisp Metamachine: Provisional Notation for Descriptions

Draft 0, 2026-12-22.

## 1. Status and Conventions

1. This document is provisional. It defines the notation used by the proof-of-concept pass (see [Decisions](../plan/02-decisions.md), 2.8), and is to be revised into the description language of Phase 1. It is not normative until accepted under the project's decision procedure.
2. Design choices are marked **Proposed**.
3. Terms are used as defined in the [Glossary](glossary.md).

## 2. Basis

The notation combines three precedents surveyed in Phase 0:

| Element | Precedent | Research |
|---|---|---|
| Rules carrying syntax, encoding and semantics as attributes; acyclic grammar | nML | [nml-lisa-archc.md](../research/03-metamachine-prior-art/nml-lisa-archc.md), findings 5 to 9 |
| Parametrization by affixes over finite domains, with consistent substitution | affix grammars | [affix-grammars.md](../research/03-metamachine-prior-art/affix-grammars.md), finding 4 |
| Semantic expressions as S-expressions with explicit modes | CGEN's RTL | [cgen.md](../research/03-metamachine-prior-art/cgen.md), findings 6 to 10 |

## 3. Descriptions as Data

1. **Proposed.** A description is a file of S-expressions. It is read by the Common Lisp reader with `*read-eval*` bound to false, into a package reserved for descriptions, and is processed by ordinary functions. A description defines no macros and evaluates no code.
2. **Proposed.** Every form of a description is a list whose first element names its kind: `description`, `type`, `affix`, `storage`, `field`, `rule`, `alternatives`, `routine`, or, in a target description, `register`, `convention` and `template`.
3. Names are symbols, compared by name.

## 4. Finiteness

**Proposed.** A description is valid only if:

1. every affix ranges over a finite, explicitly listed set of values;
2. the graph of rules and alternatives, in which each rule points to the rules and alternatives named by its parameters, is acyclic;
3. no expression refers to a rule, routine or storage that the description does not define.

Expanding a valid description, by substituting every combination of affix values and every alternative, yields a finite set of instructions. This expansion is the computation that the decided class of the metamachine, the finite-state transducers, must be able to perform (see [Phase 1](../plan/phases/1-metamachine.md), *Restriction of the Description Language*). The programs that the Metamachine generates from the expanded description (assemblers, interpreters, kernels) are not subject to that restriction.

## 5. Forms of a Machine Description

### 5.1 Header

```lisp
(description vlm
  :kind :machine
  :word-size 64
  :byte-order :little)
```

### 5.2 Types and Affixes

```lisp
(type index16 (card 16))          ; unsigned 16-bit value
(type offset16 (int 16))          ; signed 16-bit value
(affix width (8 16 32 64))        ; a finite domain
(affix binary-operation (add sub and or xor))
```

### 5.3 Storage

```lisp
(storage acc   :kind :register :mode w64)
(storage stack :kind :stack    :mode w64)
(storage heap  :kind :memory   :mode w8)
```

### 5.4 Fields

A field is a named part of an instruction's encoding, given as a width in bits:

```lisp
(field opcode 8)
```

### 5.5 Rules

**Proposed.** A rule corresponds to an AND-rule of nML. It has a name, parameters, and the attributes `:syntax`, `:image` and `:action`:

```lisp
(rule push-constant ((k index16))
  :syntax ("push-constant" k)
  :image  ((opcode #x01) (k 16))
  :action (push stack (constant w64 k)))
```

1. `:syntax` lists the elements of the assembler form, a string for a fixed word and a parameter for its value.
2. `:image` lists the fields of the encoding in order: a field with a constant, or a parameter with its width.
3. `:action` is a semantic expression (section 6). Within it, a parameter stands for its value, or, when the parameter names a rule, for that rule's action.

### 5.6 Affix Substitution

**Proposed.** A rule parametrized by affixes names them in a `:for` clause. Each affix variable, written with a leading `?`, is replaced consistently by each value of its domain, giving one rule for each combination. Affix variables may occur in the rule's name, written as a list:

```lisp
(rule (?op fixnum) ()
  :for ((?op binary-operation))
  :syntax (?op "-fixnum")
  :image  ((opcode (+ #x20 (position ?op binary-operation))))
  :action (set acc (?op w64 acc (pop stack))))
```

This rule stands for five rules, `add-fixnum` to `xor-fixnum`. In `:image`, the expression `(position ?op binary-operation)` is evaluated during expansion; it is the only computation permitted there, and yields the index of a value in its domain.

### 5.7 Alternatives

An alternatives form corresponds to an OR-rule of nML:

```lisp
(alternatives instruction (push-constant (?op fixnum) ...))
```

### 5.8 Routines

**Proposed.** A routine is a named semantic expression with parameters, used for the parts of a kernel that are not instructions (allocation, garbage collection, system calls):

```lisp
(routine allocate ((size w64))
  :action (seq ...))
```

Routines may call routines; the call graph of routines is not required to be acyclic, since routines belong to the generated program, not to the description's grammar.

## 6. Semantic Expressions

**Proposed.** Semantic expressions follow CGEN's RTL, with explicit modes.

1. **Modes.** `w8`, `w16`, `w32`, `w64` (bit patterns of each width), `f64` (IEEE 754 double), and `void`. Signedness belongs to operations, not to modes.
2. **Values.** `(constant mode n)`, a storage name, a parameter, `(load mode address)`, `(pop stack)`, `(peek stack n)`.
3. **Effects.** `(set location value)`, `(store mode address value)`, `(push stack value)`, `(seq expression ...)`, `(if condition then [else])`, `(loop expression ...)` with `(exit)`, `(call routine argument ...)`, `(return [value])`.
4. **Operations.** `(add mode a b)`, `sub`, `mul`, `and`, `or`, `xor`, `not`; shifts `shl`, `shr` (logical), `sar` (arithmetic); `div-s`, `rem-s`, `div-u`, `rem-u`; comparisons `eq`, `ne`, `lt-s`, `le-s`, `lt-u`, `le-u`, yielding `w64` 0 or 1; conversions `(sext mode from-mode value)`, `(zext mode from-mode value)`, `(trunc mode value)`; `(add-overflow-p mode a b)` and its counterparts for `sub` and `mul`.
5. **Control of the interpreter.** `(next)` continues with the next instruction; `(jump offset)` continues at a relative offset in the bytecode; `(trap name value ...)` transfers to a named routine of the kernel.
6. **System.** `(system-call number argument ...)` performs a call of the host operating system and yields its result.

Escapes to code in another language, such as CGEN's `c-code`, are not provided: every semantic expression must be translatable to every target.

## 7. Target Descriptions

**Proposed.** A target description gives what the Metamachine needs to translate semantic expressions into the target's assembly language:

```lisp
(description x86-64-linux
  :kind :target
  :word-size 64
  :byte-order :little
  :assembler :gnu-as)

(register rax :mode w64)
(convention :vm-registers ((acc rbx) (stack-pointer r12) (pc r13)))
(convention :system-call (:number rax :arguments (rdi rsi rdx r10 r8 r9) :result rax))

(template (add w64 ?a ?b)
  :result ?a
  :emit (("addq" ?b ?a)))
```

1. **Registers** name the target's registers and their modes.
2. **Conventions** assign the machine's storage to target registers, and describe the target's calls of the operating system.
3. **Templates** map patterns of semantic expressions to sequences of target instructions. Instruction selection matches templates against each expression, largest pattern first.

## 8. Generated Products

From a machine description and a target description, the Metamachine generates:

1. an assembler and a disassembler of the machine's instructions, as Common Lisp functions;
2. the kernel: an interpreter of the machine's instructions, with its routines, in the target's assembly language, with threaded dispatch (each instruction ends by dispatching the next);
3. a table of the instructions, for documentation and tests.

## 9. Open Questions

1. Whether `:image` admits computations beyond `position` (section 5.6).
2. Representation of encodings that are not a concatenation of fields.
3. Whether instruction selection by templates suffices for targets other than x86-64, or a more general selector is required (Phase 1).
4. Floating-point modes beyond `f64`.
