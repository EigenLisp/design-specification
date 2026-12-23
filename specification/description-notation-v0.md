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
2. **Proposed.** Every form of a description is a list whose first element names its kind: `description`, `type`, `affix`, `storage`, `field`, `data`, `rule`, `alternatives`, `routine`, or, in a target description, `register`, `convention` and `template`.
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
(storage acc   :kind :register        :mode w64)
(storage stack :kind :stack           :mode w64)
(storage pc    :kind :program-counter :mode w64)
```

The kinds are `:register`, a register of the machine; `:stack`, a register that holds the address of the top of a stack growing toward lower addresses; and `:program-counter`, the register that holds the address of the current instruction. A machine has one program counter.

### 5.4 Fields

A field is a named part of an instruction's encoding, given as a width in bits:

```lisp
(field opcode 8)
```

The first field of every instruction is its opcode, eight bits wide: the kernel dispatches on it. **Proposed.** Every field is a whole number of octets, stored least significant octet first.

### 5.5 Data

Static data of the kernel: constant octets, or space reserved and filled with zeros:

```lisp
(data banner :bytes "EigenLisp")
(data heap :reserve 1048576)
```

### 5.6 Rules

**Proposed.** A rule corresponds to an AND-rule of nML. It has a name, parameters, and the attributes `:syntax`, `:image` and `:action`:

```lisp
(rule push-constant ((k index16))
  :image  ((opcode #x01) (k 16))
  :action (push stack (constant w64 k)))
```

1. The mnemonic of the instruction is its name. `:syntax`, which may be omitted, lists its operands in the order of the assembler form; by default they follow the order of the parameters.
2. `:image` lists the fields of the encoding in order: a field with a constant, or a parameter with its width.
3. `:action` is a semantic expression (section 6). Within it, a parameter stands for its value. In this draft every parameter is typed by a type; parameters typed by rules or alternatives, as in nML, are reserved for Phase 1.

### 5.7 Affix Substitution

**Proposed.** A rule parametrized by affixes names them in a `:for` clause. Each affix variable, written with a leading `?`, is replaced consistently by each value of its domain, giving one rule for each combination. Affix variables may occur in the rule's name, written as a list:

```lisp
(rule (?op fixnum) ()
  :for ((?op binary-operation))
  :image  ((opcode (+ #x20 (position ?op binary-operation))))
  :action (set acc (?op w64 acc (pop stack))))
```

This rule stands for five rules, `add-fixnum` to `xor-fixnum`. In `:image`, the expression `(position ?op binary-operation)` is evaluated during expansion; it is the only computation permitted there, and yields the index of a value in its domain.

### 5.8 Alternatives

An alternatives form corresponds to an OR-rule of nML:

```lisp
(alternatives instruction (push-constant (?op fixnum) ...))
```

### 5.9 Routines

**Proposed.** A routine is a named semantic expression with parameters, used for the parts of a kernel that are not instructions (allocation, garbage collection, system calls):

```lisp
(routine allocate ((size w64))
  :action (seq ...))
```

Routines may call routines; the call graph of routines is not required to be acyclic, since routines belong to the generated program, not to the description's grammar.

## 6. Semantic Expressions

**Proposed.** Semantic expressions follow CGEN's RTL, with explicit modes.

1. **Modes.** `w8`, `w16`, `w32`, `w64` (bit patterns of each width), `f64` (IEEE 754 double), and `void`. Signedness belongs to operations, not to modes.
2. **Values.** `(constant mode n)`, a storage name, a parameter, a local, `(load mode address)`, `(address data)`, `(pop stack)`, `(peek stack n)` (the word n places below the top), and, in the routine `start` only, `(entry-stack)`, the stack pointer at the entry of the kernel, where the operating system leaves the arguments of the process.
3. **Effects.** `(let ((name value) ...) expression ...)`, which binds locals in sequence; `(set location value)`, `(store mode address value)`, `(push stack value)`, `(seq expression ...)`, `(if condition then [else])`, `(loop expression ...)` with `(exit)`, `(call routine argument ...)`, `(return [value])`.
4. **Operations.** `(add mode a b)`, `sub`, `mul`, `and`, `or`, `xor`, `not`; shifts `shl`, `shr` (logical), `sar` (arithmetic); `div-s`, `rem-s`, `div-u`, `rem-u`; comparisons `eq`, `ne`, `lt-s`, `le-s`, `lt-u`, `le-u`, yielding `w64` 0 or 1; conversions `(sext mode from-mode value)`, `(zext mode from-mode value)`, `(trunc mode value)`; `(add-overflow-p mode a b)` and its counterparts for `sub` and `mul`.
5. **Control of the interpreter.** `(next)` continues with the next instruction; `(jump offset)` continues at an offset relative to the end of the current instruction; `(dispatch)` executes the instruction at the program counter; `(trap name value ...)` calls a named routine of the kernel. The action of an instruction that does not end in `(next)`, `(jump ...)` or `(dispatch)` is followed by `(next)`.
6. **System.** `(system-call number argument ...)` performs a call of the host operating system and yields its result. `(system-call-block number block)` does the same with a number that is a value, and with the arguments that the host passes in registers taken from consecutive words at the address `block`. `(host-call name argument ...)` calls the function `name` of the host's system libraries, a string, through the host's calling convention, and yields its result; the arguments are evaluated one at a time into an area of the machine stack, so a call may take more arguments than the target has scratch registers. A description of kind `:layer` holds forms added to a machine description, such as the routines of an operating-system layer.

Escapes to code in another language, such as CGEN's `c-code`, are not provided: every semantic expression must be translatable to every target.

## 7. Target Descriptions

**Proposed.** A target description gives what the Metamachine needs to translate semantic expressions into the target's assembly language:

```lisp
(register rsi :low32 "%esi" :low16 "%si" :low8 "%sil")
(convention :storage-registers (rbx r12 r13 r14 r15))
(convention :scratch (rsi rdi r8 r9 r10 r11))
(template (add w64 ?a (constant w64 ?k)) :where ((?k :imm32)) :result ?a
  :emit (("addq" ("$" ?k) ?a)))
(template :dispatch :emit (...))
```

1. **Registers** name the target's registers and the names of their parts.
2. **Conventions** assign registers to the machine's storage and to temporaries, and give the registers of results and of calls of the operating system. The conventions `:assembler`, `:linker` and `:libraries` give the commands that assemble and link the kernel, by default the GNU assembler and linker of the host, and `:executable-suffix` ends the name of the executable, such as `.exe` for Windows.
3. **Pattern templates** map patterns of semantic expressions to target instructions. A variable of a pattern binds a subexpression, which is computed into a temporary first, or an integer, subject to the constraints of `:where`. `:result` names the variable whose register holds the result. The first template whose pattern matches is used.
4. **Named templates** give the target's instructions for the operations of the translation itself: moves, constants, labels, branches, frames, calls, system calls, calls of functions of the host (`:host-frame`, `:host-argument`, `:host-call`), and the advance and dispatch of the interpreter.

## 8. Generated Products

From a machine description and a target description, the Metamachine generates:

1. an assembler and a disassembler of the machine's instructions, as Common Lisp functions;
2. the kernel: an interpreter of the machine's instructions, with its routines, in the target's assembly language, with threaded dispatch (each instruction ends by dispatching the next);
3. a table of the instructions, for documentation and tests.

## 9. Open Questions

1. Whether `:image` admits computations beyond `position` (section 5.7).
2. Representation of encodings that are not a concatenation of fields.
3. Whether instruction selection by templates suffices for targets other than x86-64, or a more general selector is required (Phase 1).
4. Floating-point modes beyond `f64`.
