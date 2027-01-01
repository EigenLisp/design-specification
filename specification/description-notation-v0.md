# EigenLisp Metamachine: Provisional Notation for Descriptions

Draft 0, 2026-12-22; revised 2026-12-29.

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
2. **Proposed.** Every form of a description is a list whose first element names its kind: `description`, `type`, `affix`, `storage`, `field`, `data`, `rule`, `alternatives`, `routine`, `entry`, `native`, or, in a target description, `register`, `convention` and `template`, or, in an instruction-set description, `register`, `affix` and `encoding`.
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

**Proposed** (2026-12-29). An item of the kind `:linkage`, `(data links :linkage t)`, holds the *linkage table* of the kernel: the address of each routine, except the routine `start`, then of each other item of data, one word each, so that native code made while the kernel runs reaches the kernel through it.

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

**Proposed** (2026-12-29). The values of an affix may be lists of equal length, which a `:for` clause binds to a list of variables, element by element:

```lisp
(affix shift (("shlq" 4) ("shrq" 5) ("sarq" 7)))
(encoding ?mnemonic (count r64) :for (((?mnemonic ?extension) shift)) :image (...))
```

This stands for one form for each value of the affix, with `?mnemonic` and `?extension` replaced by its elements. No computation is performed on the elements.

### 5.8 Alternatives

An alternatives form corresponds to an OR-rule of nML:

```lisp
(alternatives instruction (push-constant (?op fixnum) ...))
```

### 5.10 Entries

**Proposed** (2026-12-29). An entry is a part of the kernel without a frame of its own, which shares the frame of the interpreter, as the actions of instructions do, and which native code calls with `(call-entry name)`. Its action ends by transferring control:

```lisp
(entry native-call
  :action (seq ... (jump-address entry)))
```

### 5.11 Native Code

**Proposed** (2026-12-29). A rule may give `:native`, its action in native code, when its `:action` reads or sets the program counter or dispatches; otherwise its action serves in native code too. In native code, the operands of an instruction are *holes*, fields that the translation of bytecode fills; `(next)` and `(dispatch)` continue with the native code of the next instruction; `(jump offset)` reaches the native code of the instruction that the operand reaches; `(position)` is the position of the instruction in its bytecode, and `(jump-target)` the address of the native code that its jump reaches. A form `native` gives what the program counter stands for in native code, and rewrites applied to the expressions of actions there:

```lisp
(native :program-counter (add w64 (call code-bytes function) (position))
        :rewrite (((call trap ?code ?object ?length) (seq ...))))
```

The Metamachine encodes the native code of each instruction with its holes, for the translation of bytecode into native code (VLM draft 0, 5.4).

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
7. **Native code.** **Proposed** (2026-12-29). `(call-address address)` calls the native code at `address`, made while the kernel runs, as a routine without arguments is called, and yields its result. Targets give it the named template `:call-address`.
8. **The host stack.** **Proposed** (2026-12-29). `(host-stack)` yields the host stack pointer; `(set-host-stack value)` sets it; `(host-return)` returns through the host stack; `(jump-address address)` continues at an address; `(call-entry name)` calls an entry (section 5.10); and `(interpret)` dispatches the instruction at the program counter, in native code as well. The targets give the named templates `:host-stack`, `:set-host-stack`, `:host-return` and `:jump-address`. `(save-native-registers head)` and `(restore-native-registers head)`, in the entries of the kernel that native code calls, push and pop a save record of native code on the host stack and link it into, or unlink it from, the chain whose head is the item of data named by `head` ([native back end, draft 0](native-backend-v0.md), section 5, item 2); they are lowered by the named templates `:save-native` and `:restore-native`, which change no register but one of those that the templates use by name (RCX on x86-64), and are an error in native code.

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
2. **Conventions** assign registers to the machine's storage and to temporaries, and give the registers of results and of calls of the operating system. The conventions `:assembler`, `:linker` and `:libraries` give the commands that assemble and link the kernel, by default the GNU assembler and linker of the host, `:executable-suffix` ends the name of the executable, such as `.exe` for Windows, `:allocatable` lists the registers that the native back end of Core allocates, in the order of the save records, and `:assembly-trailer` gives lines of assembler that end the generated kernel, such as the section that marks the stack as not executable on Linux.
3. **Pattern templates** map patterns of semantic expressions to target instructions. A variable of a pattern binds a subexpression, which is computed into a temporary first, or an integer, subject to the constraints of `:where`. `:result` names the variable whose register holds the result. The first template whose pattern matches is used.
4. **Named templates** give the target's instructions for the operations of the translation itself: moves, constants, labels, branches, frames, calls, system calls, calls of functions of the host (`:host-frame`, `:host-argument`, `:host-call`), and the advance and dispatch of the interpreter.

## 8. Instruction-Set Descriptions

**Proposed** (2026-12-29; see [Decisions](../plan/02-decisions.md), 2.22, item 4). A description of kind `:instruction-set` gives the registers of a native instruction set and the encodings of its instructions, from which the Metamachine generates an encoder. The forms below are those of x86-64, in the syntax of the GNU assembler; the instruction set of x86-64 is described in `targets/x86-64.description` of the repository [metamachine](https://github.com/EigenLisp/metamachine).

```lisp
(register rsi 6 :r32 esi :r16 si :r8 sil)
(register xmm3 3 :class xmm)
(encoding "movq" (m r64) :image ((rex :w 1 :reg 1 :rm 0) #x8B (modrm :reg 1 :rm 0)))
(encoding "jmp" (rel8) :image (#xEB (relative 8 0)))
```

1. **Registers** give the number of each register, which an encoding places in a field, and the names of its parts.
2. **Encodings** give a mnemonic, the classes of the operands in the order of the syntax, and the elements of the image. The classes are registers of a width (`r64`, `r32`, `r16`, `r8`, `xmm`), an operand in memory (`m`), immediates (`imm8`, `imm32`, `imm64`, `count`, `one`), labels reached by displacements of 8 or 32 bits (`rel8`, `rel32`), and the name of a single register.
3. **Elements** are octets; `(rex :w w :reg i :rm j)`, a prefix REX, emitted only when it is needed; `(modrm :reg i :rm j)` or `(modrm :extension n :rm j)`, the octet ModRM with its SIB and displacement; `(opcode+register octet i)`; `(immediate bits i)`; and `(relative bits i)`, the displacement from the end of the instruction to a label. An element refers to an operand by its position in the syntax, from 0.
4. **Selection.** The first encoding of a mnemonic whose classes admit the operands is used, so that shorter forms are listed first. A jump to a label takes a displacement of 8 bits when the label is within reach; the assembler lengthens the others until no displacement changes. A displacement to a label that the program does not define is of 32 bits, and is returned as a relocation.
5. **Finiteness.** Every class and every element is fixed by the description, and an encoding is expanded only by the affixes of section 5.7, so an instruction-set description expands to a finite set of encodings.

The encoder is tested against the GNU assembler: on samples of the operands of every class for every encoding, and on the section `.text` of the kernels of x86-64 Linux and x86-64 Windows, which it assembles to the same octets.

## 9. Generated Products

From a machine description and a target description, the Metamachine generates:

1. an assembler and a disassembler of the machine's instructions, as Common Lisp functions;
2. the kernel: an interpreter of the machine's instructions, with its routines, in the target's assembly language, with threaded dispatch (each instruction ends by dispatching the next);
3. a table of the instructions, for documentation and tests.

From an instruction-set description (section 8), the Metamachine generates an encoder of native instructions and an assembler of native programs built on it, as Common Lisp functions.

## 10. Open Questions

1. Whether `:image` admits computations beyond `position` (section 5.7).
2. Representation of encodings that are not a concatenation of fields. For x86-64, answered by the elements of encodings in instruction-set descriptions (section 8); for other instruction sets, open.
3. Whether instruction selection by templates suffices for targets other than x86-64, or a more general selector is required (Phase 1).
4. Floating-point modes beyond `f64`.
