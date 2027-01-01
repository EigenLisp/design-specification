# EigenLisp VLM: Object Representation and Primitives

Draft 0, 2026-12-22.

## 1. Status and Conventions

1. This document is a draft. It is not normative until it is accepted under the project's decision procedure (see [Decisions](../plan/02-decisions.md), 2.6).
2. Every design choice is marked **Proposed**. A choice so marked has not been decided. Where a choice depends on a fact that has not been verified, the fact is marked *unverified*.
3. Terms are used as defined in the [Glossary](glossary.md) and in the ANSI Common Lisp standard.
4. The words *word*, *host* and *thread* have the following meanings. A *word* is the natural pointer-sized unit of the host: 64 bits on 64-bit hosts, and 32 bits on 32-bit hosts, which include the targets of the MCU profile. The *host* is the platform on which the VLM runs. A *thread* is a thread of the host that runs Lisp code.

## 2. Scope

This document specifies:

1. the representation of Lisp objects in memory (section 3);
2. the areas of memory, including the code space (section 4);
3. the stacks, the calling convention and the return of values (section 5);
4. the dynamic environment (section 6);
5. the primitives (section 7);
6. the differences between profiles (section 8).

It does not specify the encoding of the bytecode, which is generated from the VLM's description in the Metamachine (Phase 1), or the garbage collector, beyond the interface that the primitives require.

## 3. Object Representation

### 3.1 Tagged Words

**Proposed.** Every Lisp object is represented by one tagged word. The low bits of the word are the *low tag*:

| Host | Alignment of heap objects | Low-tag width |
|---|---|---|
| 64-bit | 16 bytes (two words) | 4 bits |
| 32-bit | 8 bytes (two words) | 3 bits |

Since every heap object is aligned to two words, the low tag of a pointer can be removed by subtracting a constant, which can be folded into the displacement of each memory access.

**Rationale.** A high-bit type code, as in Butterfly Common Lisp (an 8-bit type code above a 24-bit address; see [the Butterfly research](../research/01-butterfly/butterfly-lisp.md), finding 6), limits the address range or requires masking before each memory access. A low tag leaves the full address range to the host.

### 3.2 Low Tags

**Proposed.** The low tags are assigned as follows.

| Tag class | 64-bit pattern | 32-bit pattern | Objects |
|---|---|---|---|
| fixnum | `xxx0` | `x00` | fixnums |
| cons pointer | `0011` | `011` | conses |
| function pointer | `0101` | `101` | functions |
| instance pointer | `0111` | `111` | instances of standard and structure classes |
| other pointer | `1001` | `001` | every other heap object, which begins with a header word |
| immediate | `1011` | `010` | characters, the unbound marker, and (64-bit only) single floats |
| reserved | `0001`, `1101`, `1111` | `110` | reserved |

**Consequences.** Fixnums are 63 bits wide on 64-bit hosts and 30 bits wide on 32-bit hosts. Fixnum addition and subtraction need no untagging. Both widths satisfy the standard's requirement for `most-positive-fixnum`.

### 3.3 Headers

**Proposed.** An object reached through an *other pointer* begins with a header word. The low 8 bits of the header are the *widetag*, which identifies the type of the object; the remaining bits hold its length, in elements or in words, or flags, as the widetag determines.

The widetags distinguish at least: symbols; bignums; double floats; single floats on 32-bit hosts; ratios and complex numbers; simple vectors; specialized vectors of each supported element type, including bit vectors, strings of base characters and of characters, vectors of element type `nil` (plan decision 2.13), and vectors of `(unsigned-byte 8)`, `(signed-byte 64)`, `single-float`, `double-float` and `(complex double-float)`; array headers for arrays that are not simple vectors; code objects; weak objects; foreign pointers; and forwarding objects (section 3.5).

An instance, reached through an *instance pointer*, also begins with a header, whose widetag is that of instances.

### 3.4 Particular Objects

1. **`nil`.** **Proposed.** `nil` is a symbol at a fixed address in static space, reached through an *other pointer*. Whether `car` and `cdr` of `nil` are served by the layout of `nil` itself or by a test in the primitives is an open question (section 9).
2. **Symbols.** **Proposed.** A symbol holds its name, its package, its property list, its global value, and its function. Thread-local values of special variables are held in the binding stack (section 6), not in the symbol.
3. **Characters.** **Proposed.** A character is immediate, with its code in the high bits of the word: 21 bits are required for every Unicode code point.
4. **Floats.** **Proposed.** On 64-bit hosts a single float is immediate, in the high 32 bits of the word; a double float is boxed. On 32-bit hosts both are boxed.

**Adopted 2026-12-29** ([Decisions](../plan/02-decisions.md), 2.22). A code object holds, after its header, six boxed slots: its constants, its length in octets, the address of its native code in the code space, or 0 when it has none, the octet vector of its native code and the simple vector of its relocations, or `nil`, and the octet vector of its map table, or `nil` (revised 2027-01-01, [native back end, draft 0](native-backend-v0.md), section 5, item 4); its bytecode follows. The address is aligned to 16 octets, so that it reads as a fixnum and the collector leaves it unchanged. An image keeps the native code of its code objects in their fourth and fifth slots, and their map tables in the sixth: the loader sets the third slot of each to 0 and installs the native code again, after relocating the heap. Revised the same day: the first version kept no native code in images, which would have left the code of Core itself without native code.

### 3.5 Forwarding Objects

**Adopted 2026-12-25** (see [Decisions](../plan/02-decisions.md), 2.11). An instance can be replaced by another while keeping its identity, as `change-class` and the updating of instances after a class is redefined require ([CLHS 7.2](https://www.lispworks.com/documentation/HyperSpec/Body/07_b.htm), [4.3.6](https://www.lispworks.com/documentation/HyperSpec/Body/04_cf.htm)). The primitive `%forward-object` (section 7.2) turns an instance into a *forwarding object*, the invisible pointer of the Lisp Machines:

1. Its header keeps the number of words of the instance it replaces, so that a walk of the heap object by object stays aligned, and declares one boxed slot, which holds an instance pointer to the replacement. The words after that slot are not scanned.
2. The primitives that read or write an instance through an instance pointer follow a forwarding object to its replacement: `%widetag-of`, `%header-data`, `%object-ref`, `%object-set` and `%compare-and-swap`. Only objects reached through an instance pointer are tested, so the primitives on other objects cost nothing more.
3. The garbage collector does not copy a forwarding object: a reference to one is replaced by a reference to its replacement, so that after a collection no forwarding object is reachable.
4. `%eq` does not follow forwarding objects. Core keeps the identity of an instance by never letting its replacement escape: every reference that Lisp code holds is to the forwarding object, until a collection replaces them all.
5. A replacement is never itself a forwarding object: forwarding an object that already forwards changes its replacement.

### 3.6 Weak Pointers

**Adopted 2026-12-27** (see [Decisions](../plan/02-decisions.md), 2.18). A *weak pointer* refers to an object without keeping it alive.

1. A weak pointer is an object with the widetag #xFF. Its header declares no boxed slot and one word after the header, which holds the referent; the garbage collector does not scan that word.
2. After a collection has copied every live object, the collector updates each weak pointer that survived: when its referent was copied, the weak pointer holds the referent's new location; when the referent is a forwarding object (section 3.5), the weak pointer refers to its replacement, under the same rule; otherwise the weak pointer holds the unbound marker, and is *broken*.
3. `%make-weak-pointer` makes a weak pointer to an object, and `%weak-pointer-value` returns its referent and true, or `nil` and false when it is broken (section 7.5). In the proof of concept, Core defines both over `%allocate-object`, `%object-ref` and `%object-set`, which read and write the word of a weak pointer as they do a boxed slot.

## 4. Memory

**Proposed.** The memory of the VLM is divided into the following areas.

| Area | Contents | Collected |
|---|---|---|
| static space | `nil`, `t`, and objects of the seed that never move | no |
| read-only space | constant data of a loaded image | no |
| dynamic space | the heap | yes |
| code space | native code generated at run time | yes |
| stacks | the stacks of each thread (section 5) | scanned |
| foreign memory | memory allocated by foreign code or for it | no |

### 4.1 Code Space

1. **Proposed.** The code space is one contiguous region per process, reserved at startup and managed by the VLM's own allocator. **Reason.** On macOS, a process with the JIT entitlement may create only one region with `MAP_JIT` (see [the macOS research](../research/04-code-loading/macos-hardened-runtime.md), finding 1).
2. **Proposed.** Code in the code space is never writable and executable at the same time, on every host (see section 7.9). Code and data are kept apart in both directions (decision 2.22, item 1, revised 2027-01-01): the code space holds only native code, and no data is executable. The dynamic space and the code space while code is written are mapped readable and writable, without permission to execute; the executable of the kernel marks its stack as not executable on Linux, where a Linux kernel older than 5.8 would otherwise make every readable mapping executable, and is marked compatible with data execution prevention on Windows (metamachine 0.10.0).
3. On the delivery-only platforms, and in processes where dynamic code is blocked (for example by Windows Arbitrary Code Guard), the code space is empty and every function loaded at run time is executed as bytecode.

**Adopted 2026-12-29** ([Decisions](../plan/02-decisions.md), 2.22). The code space is not moved by the collector. Each installed range is owned by a code object in dynamic space, and is freed after a collection in which its code object did not survive. Native code refers to objects of dynamic space only through its code object and its frame.

### 4.2 Dynamic Space

**Adopted 2026-12-31** ([Decisions](../plan/02-decisions.md), 2.27).

1. **Semispaces.** The dynamic space is collected by copying, between two semispaces that the kernel obtains from the host at run time: on Linux by `mmap`, on Windows by `VirtualAlloc`. A semispace that is no longer used is returned to the host.
2. **Growth.** A collection allocates the space into which it copies. When the objects that survive a collection occupy more than half of the space, the next to-space is twice the size, or the cap of item 4 when that is smaller. When an allocation cannot be satisfied after a collection, the VLM collects again at once into a space large enough to satisfy it. The dynamic space does not shrink.
3. **Exhaustion.** The heap is exhausted when the host refuses the memory for a larger space, or when the space that an allocation needs would exceed the cap of item 4; the VLM then signals the trap that reports an exhausted heap. The host's own limits, such as those of `setrlimit` and of cgroups on Linux, or the commit limit and job objects on Windows, therefore bound the dynamic space.
4. **Cap.** The runtime option `--dynamic-space-size` *size* sets the largest size of one semispace. *Size* is a decimal number of mebibytes, or a decimal number followed by `MiB` or `GiB`. Without the option, no cap applies other than the host's limit. **The host's limit wins:** a cap larger than the memory that the host grants obtains no more memory than the host grants, and the heap is exhausted at the host's limit. During a collection, both semispaces are in use, so the dynamic space may occupy up to twice the cap.
5. **Starting size.** The dynamic space starts at 64 MiB, or at the smallest size of the form 64 MiB times a power of two into which the image fits with half of the space free.
6. **Runtime options.** The options of the kernel precede the name of the image on its command line, and end at the first argument that is not one of them. The kernel removes them from the arguments that it gives to the program.
7. **Collection at every allocation.** The runtime option `--collect-every-allocation` makes every allocation collect the dynamic space before it allocates, so that every collector point of a program is reached by a collection that moves every object ([native back end, draft 0](native-backend-v0.md), section 8, item 2). It is for testing. It adds no cost to an allocation that fits when the option is absent.

## 5. Stacks, Calling Convention and Values

### 5.1 Stacks

**Proposed.** Each thread has three stacks:

1. the *object stack*, which holds only tagged words: arguments, local variables and spilled values. The garbage collector scans it precisely;
2. the *control stack*, which holds return addresses, saved frame pointers and other untagged data; on hosts that run native code, it is the host's own stack;
3. the *binding stack*, which records the bindings of special variables and the frames of the dynamic environment (section 6).

**Rationale.** CLISP separates a stack of objects from a stack of other data, so that the former can be scanned precisely ([CLISP research](../research/02-vm-kernel-designs/clisp-and-clasp-bytecode.md), finding 2); ECL keeps a separate binding stack for shallow binding ([ECL research](../research/02-vm-kernel-designs/ecl.md), finding 5).

### 5.2 Calling Convention

**Proposed.**

1. The caller pushes the arguments on the object stack in order, and passes their number in a register of the VLM.
2. The callee parses its own lambda list: it checks the number of arguments, supplies defaults for optional parameters, and builds rest lists and keyword parameters. Primitives for parsing lambda lists are provided (section 7.4). CLISP and ECL both parse lambda lists in the callee ([CLISP research](../research/02-vm-kernel-designs/clisp-and-clasp-bytecode.md), finding 4; [ECL research](../research/02-vm-kernel-designs/ecl.md), finding 6).
3. A tail call reuses the caller's frame. Tail calls are required of the VLM, not left to the compiler's discretion, so that the WebAssembly target, whose tail calls are general, and the native targets behave alike.
4. `call-arguments-limit` and `lambda-parameters-limit` are at least 50, as the standard requires ([`call-arguments-limit`](https://www.lispworks.com/documentation/HyperSpec/Body/v_call_a.htm)); their exact values are bounded by the size of the object stack.

**Adopted 2026-12-29** ([Decisions](../plan/02-decisions.md), 2.22). A caller calls a native function and a function of bytecode in the same way. Calls between native functions are direct; a call from one kind to the other passes through the VLM, and tail calls remain proper between the two kinds. A native frame has the layout of a frame of bytecode on the object stack, and its return address is on the host stack. At every call and every allocation, native code keeps each live tagged value in a slot of its frame.

### 5.3 Values

**Proposed.**

1. The primary value is returned in a register of the VLM, together with the number of values.
2. Values beyond the first are held in a per-thread *values area*, which is valid only until the next call or the next garbage collection, in the manner of CLISP's `values` structure.
3. `multiple-values-limit` is at least 20, as the standard requires ([`multiple-values-limit`](https://www.lispworks.com/documentation/HyperSpec/Body/v_multip.htm)); the size of the values area determines its exact value.

### 5.4 Native Calls

**Adopted 2026-12-29** ([Decisions](../plan/02-decisions.md), 2.22). Native code and bytecode call each other through one convention, in which native code calls native code directly.

1. **Frames.** A native call makes a frame of the layout of section 5.2: the argument count, the return slot, the calling function and the calling frame, above the callee and its arguments. The return slot of a frame made by a native call holds the immediate *native return* marker, #x6B, in place of an offset in the caller's bytecode; the return address is on the host stack.
2. **Calls from native code.** When the callee is a function with native code, native code makes the frame itself, sets the frame and function registers, and calls the callee's native code with the host's call instruction, which leaves the return address on the host stack. In every other case, native code pushes the callee, its arguments and their count, as a fixnum, on the object stack, and calls the entry `native-call` of the kernel with the host's call instruction. The entry makes the frame and enters the interpreter at the callee's bytecode (item 4); a callee that is not a function is replaced by a call of the trap handler with code 5 and the callee, as in bytecode.

   A function has one native entry, and its code checks the number of its arguments, as its bytecode does. The alternative, rejected, was a second entry for calls with a fixed number of arguments, which would skip that check: the check is one load and two comparisons, while the entry would need a sixth slot in the code object and the callee's number of arguments at each call.
3. **Returns from native code.** Native code returns by restoring the stack, frame and function registers from its frame, pushing its value on the object stack, and returning through the host stack. Values beyond the first are in the values area, as in bytecode.
4. **Nested interpreters.** The interpreter entered from native code is *nested*. The entry records the host stack pointer, which points at the return address, on a last-in, first-out stack of the kernel. When the interpreter returns from a frame whose return slot holds the native return marker, it restores the host stack pointer from that stack and returns to the native code.
5. **Calls from bytecode.** An instruction of bytecode that calls a function with native code makes the frame with the native return marker, calls the native code through the host stack, and continues after the instruction when it returns.
6. **Tail calls.** Tail calls remain proper between the two kinds. A native tail call reuses its frame, with its native return marker, and jumps directly to native code, or enters a nested interpreter. A tail call of bytecode to native code from a frame whose return slot holds the native return marker leaves its nested interpreter, restoring the host stack pointer, and jumps to the native code; from a frame that returns to bytecode, it calls the native code as in item 5 and then returns its value. A chain of tail calls therefore does not grow the host stack; recursion that is not in tail position and alternates between the kinds does.
7. **Exit points.** A catch or cleanup frame (section 6) also records the host stack pointer, the depth of the stack of nested interpreters, and whether its continuation is in native code, as an offset from the start of the native code of its function, or in bytecode. A transfer to it restores the host stack pointer and that depth before continuing.
8. **Traps.** A trap in native code calls the trap handler, with the same arguments as in bytecode, through the native call of item 2, and continues after the trapping instruction with the value it returns.
9. **Registers.** Native code keeps no value in a register from one instruction of the bytecode it was made from to the next, so that the collector finds every live value in the stacks (decision 2.22, item 3). It runs with the frame of the kernel's interpreter, whose slots hold the temporaries of one instruction.

**The backend.** The Metamachine encodes, for each instruction of the VLM, the native code of its action, from the encodings of the target's instruction set (see the [description notation](description-notation-v0.md), section 8). The encoded code has *holes*: fields for the operands of the instruction, the position of the instruction in its bytecode, the targets of jumps, and relocations against the linkage table (section 7.9). An instruction whose action reads or sets the program counter or dispatches gives a separate action for native code. EigenLisp Core translates the bytecode of a function into native code by copying the encoded code of each instruction and filling its holes, and installs it with `install-code`.

## 6. The Dynamic Environment

**Proposed.**

1. **Special variables** use shallow binding. A binding pushes the symbol and its previous thread-local value on the binding stack; unbinding restores it. A symbol with no thread-local binding has its global value.
2. **Exit points.** `block`, `tagbody` and `catch` that may be the target of a non-local transfer push a *frame* on the binding stack, which records the object-stack and control-stack pointers, the binding-stack pointer and a tag. With native code, the frame also records the depth of the nested interpreters and the kind of its continuation (section 5.4, item 7).
3. **Unwinding.** A non-local transfer of control (`throw`, `return-from`, `go`) unwinds to its target frame. Unwinding restores special bindings and runs the cleanup forms of each intervening `unwind-protect` frame, in order, before control reaches the target.
4. **Conditions.** `handler-bind` and `restart-bind` are implemented in EigenLisp Core as bindings of special variables; the VLM provides no primitive for them. Handlers run before any unwinding, so they need no support beyond the special bindings and the unwinding primitive.

**Rationale.** Butterfly Common Lisp built `catch` from Scheme control points and its dynamic binding from Scheme's fluid binding ([Butterfly research](../research/01-butterfly/butterfly-lisp.md), finding 8). The VLM has no first-class continuations; frames on the binding stack provide the exits that Common Lisp requires, with dynamic extent. CLISP provides an instruction for `handler-bind` for speed ([CLISP research](../research/02-vm-kernel-designs/clisp-and-clasp-bytecode.md), finding 4); whether the VLM should do likewise is to be decided by measurement, by CLISP's own criterion (finding 5).

## 7. Primitives

### 7.1 Selection

**Proposed.** An operation is a primitive of the VLM when at least one of the following holds:

1. it cannot be expressed in terms of other primitives (for example, access to a slot of an object at a given offset);
2. it requires access to the host (memory protection, threads, files, the foreign-function interface);
3. it must be atomic with respect to the garbage collector or to other threads;
4. it is speed-critical, and measurement shows that expressing it in terms of other primitives is too slow.

Operations that meet none of these criteria are defined in EigenLisp Core. Superinstructions are not primitives (see the [Glossary](glossary.md)).

**Traps.** **Adopted 2027-01-01** (virtual-lisp-machine 0.15.0). An instruction that traps calls the trap handler, global 0, with the code of the trap and an object, and continues after the instruction with the value that the handler returns in place of its result. So that the value takes the place of the result and nothing else, an instruction pops all its operands before it traps, as on its other paths; it may read them first without popping them, to keep them as roots of the collector while it allocates. An instruction that can trap has exactly one result. Until 0.15.0, twelve instructions trapped before popping their operands. Three had other than one result: `fixnum-truncate` and `double-bits` had two, and were each split in two (`fixnum-quotient` and `fixnum-remainder`, `double-high-bits` and `double-low-bits`); `set-float-trap-mask` had none, and now pushes its operand.

**Consequence.** Generic arithmetic over the numeric tower, streams, packages, the reader and the printer are defined in EigenLisp Core. Butterfly Common Lisp placed these in the microcode, which accounts for most of its 205 primitives specific to Common Lisp ([Butterfly research](../research/01-butterfly/butterfly-lisp.md), finding 7); the VLM places in its primitives only what criteria 1 to 3 require, together with the arithmetic of section 7.3, which criterion 4 is expected to require.

### 7.2 Objects

| Primitive | Description |
|---|---|
| `%tag-of` | the low tag of an object |
| `%widetag-of` | the widetag of an object with a header |
| `%header-data` | the bits of the header above the widetag |
| `%eq` | identity of two objects |
| `%make-cons`, `%car`, `%cdr`, `%set-car`, `%set-cdr` | conses |
| `%allocate-object` | a new object with a header, given its widetag and length |
| `%object-ref`, `%object-set` | the tagged word at a given index of an object |
| `%forward-object` | makes an instance a forwarding object to another instance (section 3.5) |
| `%raw-ref`, `%raw-set` | an untagged datum of a given size at a given offset of an object (for specialized vectors and boxed numbers) |
| `%compare-and-swap` | an atomic exchange of a tagged word in a cons, a symbol's value, or an element of a simple vector, if its current value is `eq` to a given object |

**Proposed.** The stores `%set-car`, `%set-cdr`, `%object-set` and `%compare-and-swap` apply the write barrier that the garbage collector requires.

### 7.3 Arithmetic

| Group | Primitives |
|---|---|
| fixnums | addition, subtraction and multiplication with overflow detection; division with quotient and remainder; comparison; logical operations; shifts |
| words | unsigned and signed arithmetic on full words; addition with carry; multiplication to a double-word result; division of a double word by a word; count of leading zeros and of set bits |
| floats | IEEE 754 operations on single and double floats: arithmetic, square root, fused multiply-add, comparison, conversion to and from integers, decomposition into sign, exponent and significand, and construction from them |
| floating-point environment | reading and setting the rounding mode and the trap enables, and reading and clearing the accrued exceptions |

Bignums, ratios, complex numbers and generic arithmetic are defined in EigenLisp Core in terms of these primitives.

**Note on floating-point exceptions (adopted 2026-12-28;** see [Decisions](../plan/02-decisions.md), 2.20**).** The operations on double floats (addition, subtraction, multiplication, division and square root) test each result and trap when it shows an exception whose trap is enabled:

| Exception | Trap code | Result | Operands |
|---|---:|---|---|
| overflow | 15 | an infinity | finite, and a divisor not zero |
| underflow | 16 | a zero | a product of factors not zero, or a quotient of a dividend not zero by a finite divisor |
| division by zero | 17 | an infinity | a finite dividend not zero, and a divisor of zero |
| invalid operation | 18 | a NaN | none a NaN |

1. The trap enables are a word of the VLM, outside the heap and the image. A set bit masks an exception: 1 overflow, 2 underflow, 4 division by zero, 8 invalid operation. The word is zero when the VLM starts, so that every trap is enabled.
2. `%float-trap-mask` returns the word as a fixnum, and `%set-float-trap-mask` sets it.
3. The object of the trap is the first operand. A trap that the handler resolves with a value returns that value as the result of the operation.
4. The tests use the bits of the result and of the operands, which every target provides, and not the exception flags of the processor, which differ between targets and which the proof of concept does not read.

### 7.4 Functions and Control

| Primitive | Description |
|---|---|
| `%call`, `%tail-call` | calls a function with the arguments on the object stack (section 5.2) |
| `%symbol-function` | the function of a symbol; when the symbol has none, traps with the symbol as its object, so that an undefined function is reported by its name (see the note below) |
| `%apply` | calls a function with arguments spread from a list |
| `%return` | returns values (section 5.3) |
| `%argument-count`, `%parse-optional`, `%parse-rest`, `%parse-keys` | parsing of lambda lists by the callee |
| `%values`, `%values-count`, `%value-ref` | access to the values area |
| `%make-closure`, `%closure-ref` | closures over a vector of closed-over values |
| `%bind`, `%unbind` | shallow binding of a special variable (section 6) |
| `%symbol-value`, `%set-symbol-value`, `%boundp` | the current value of a special variable, thread-local or global |
| `%push-exit-frame`, `%pop-exit-frame` | establish and disestablish an exit point |
| `%push-cleanup-frame`, `%pop-cleanup-frame` | establish and disestablish an `unwind-protect` cleanup |
| `%unwind-to` | transfer control to an exit point, unwinding as in section 6 |

**Note on `%symbol-function` (adopted 2026-12-23).** Core reads every global function through `%symbol-function`, which tests the function slot of the symbol on each read; a symbol without a function holds `nil` there. The alternative, rejected, was a stub in the function slot of every symbol without a function, which traps with its symbol when called, as SBCL's undefined-function trampoline does. The stub needs a closure for each such symbol, and `fboundp`, `fmakunbound` and the saving of images would each have to recognize it.

The effects on portability, to be checked on each target as it is brought up (section 9, question 8):

1. The instruction needs only a load, a test of the low tag and a conditional trap, which every target of plan 2.9 provides.
2. It costs a test and a branch on every call of a global function. A target on which calls through a stub would be cheaper keeps the cost, unless the compiler calls such functions in another way.
3. It assumes that a symbol without a function is distinguishable by the value of its function slot. On the WebAssembly target with garbage-collected types (section 9, question 6), the slot would be a nullable reference, and the test a test for null.
4. The read of the slot is one load of a word, which is atomic on the 64-bit and 32-bit targets alike; threads (section 7.6) add no requirement.

### 7.5 Memory Management

| Primitive | Description |
|---|---|
| `%collect-garbage` | requests a collection |
| `%make-weak-pointer`, `%weak-pointer-value` | weak references |
| `%finalize`, `%cancel-finalization` | finalizers |
| `%pin`, `%unpin` | prevents an object from moving while foreign code refers to it |
| `%room` | statistics of each area |

### 7.6 Threads and Futures

| Primitive | Description |
|---|---|
| `%make-thread`, `%join-thread`, `%current-thread` | threads |
| `%make-mutex`, `%acquire-mutex`, `%release-mutex` | mutual exclusion |
| `%make-condition-variable`, `%condition-wait`, `%condition-notify` | condition variables |
| `%memory-barrier` | memory ordering |
| `%make-future`, `%future-p`, `%touch` | futures: a future is replaced by its value when touched |

**Proposed.** Futures follow Butterfly Lisp: a future is an object that stands for a value being computed, and every operation that needs the value *touches* it, waiting until it is determined ([Butterfly research](../research/01-butterfly/butterfly-lisp.md), *Layers*). Whether primitives other than `%touch` touch their arguments implicitly, as Butterfly's compiler arranged with its `touchify` pass, is an open question (section 9).

### 7.7 Foreign-Function Interface

| Primitive | Description |
|---|---|
| `%foreign-call` | calls a foreign function with the C calling convention of the host, given its address and a description of its signature |
| `%make-callback` | an entry point callable from foreign code, which calls a Lisp function |
| `%foreign-ref`, `%foreign-set` | reads and writes data of a given type at a foreign address |
| `%foreign-allocate`, `%foreign-free` | foreign memory |
| `%load-shared-object`, `%foreign-symbol-address` | dynamic loading and lookup; on iOS, lookup only, in the statically linked application |

The GPU backends of Phase 5 use these primitives.

### 7.8 System

| Group | Primitives |
|---|---|
| files | opening, closing, reading and writing bytes, positioning, and file attributes, at the level of the host's file descriptors or handles |
| sockets | TCP connections, as the Quicklisp client requires |
| time | real time, run time, and sleep |
| environment | command-line arguments, environment variables, and the exit of the process |
| processes | launching a program with arguments, waiting for its exit status or asking for it without waiting, ending it, and pipes to its standard input, output and error |
| interrupts | delivery of host signals and of interrupts between threads to Lisp handlers at safe points |
| images | saving and loading an image; loading a FASL file |

Streams are defined in EigenLisp Core over the file and socket primitives.

**Proposed.** Each group above is a set of primitives of its own, which take and return Lisp objects: integers, strings and paths as vectors of octets, and vectors of them. The primitives reach the host only through the routines of an *operating-system layer*, a description added to the description of the VLM for each host: the layer for Linux makes system calls, and the layer for Windows calls the functions of its system libraries. The primitives of the proof of concept:

| Group | Primitives |
|---|---|
| files | `open-file`, `close-file`, `read-octets`, `write-octets`, `file-seek`, `file-status` (kind, size, time of modification), `delete-file`, `rename-file` |
| directories | `make-directory`, `remove-directory`, `open-directory`, `read-directory`, `close-directory`, `current-directory`, `change-directory` |
| time | `clock` (real or monotonic, in nanoseconds), `sleep`, `time-zone` |
| environment | `process-argument-count`, `process-argument`, `environment-count`, `environment-entry`, `host-system`, `name-server`, and `halt` for the exit of the process |
| processes | `make-pipe`, `spawn` (a program, its arguments and environment, and the descriptors of its standard streams), `wait-process`, `poll-process` (the exit status if the process has exited, and otherwise −11 without waiting), `kill-process` (a process and a signal) |
| sockets | `socket-connect`, `socket-listen`, `socket-accept`, `socket-local-port` for TCP; `udp-socket`, `send-to` and `receive` for UDP |
| entropy | `entropy`, which fills a vector of at most 256 octets from the entropy of the operating system |

The layer for Windows calls functions of kernel32, shell32, ws2_32, iphlpapi and bcrypt, and converts strings between UTF-8 and UTF-16. Its descriptors are handles, except that 0, 1 and 2 stand for the standard streams of the process, and a socket is its handle plus one, which the low bit tells from a file. The identifier of a process is a handle of the process. A program that cannot be started is an error of `spawn` on Windows, where on Linux it is a child that exits with status 127. Windows has no signals: `kill-process` ends the process with the exit code 128 plus the signal, the status with which a process killed by that signal exits on Linux. `poll-process` and `kill-process` were added on 2026-12-30 (virtual-lisp-machine #15), for the system interface of Core (decision 2.26).

The layer for Linux reads entropy with the system call `getrandom`, and the layer for Windows with `BCryptGenRandom`, by the generator the system prefers. Core seeds the random states that `(make-random-state t)` makes from it; the generator of `random` is defined in Core, and is not cryptographic.

The resolution of host names is defined in EigenLisp Core: on Linux, from `/etc/hosts` and by queries over UDP to the name servers of `/etc/resolv.conf`. On Windows, from the hosts file in the directory of the system, and by queries to the first name server that `name-server` reports, which the layer for Windows reads with `GetNetworkParams`; the layer for Linux has none, and `name-server` fails there.

The local time zone is defined in EigenLisp Core (adopted 2026-12-25; see [Decisions](../plan/02-decisions.md), 2.12). No system call of Linux gives the local time zone reliably: the time-zone argument of `gettimeofday` is obsolete, and glibc and musl ignore it ([gettimeofday(2)](https://man7.org/linux/man-pages/man2/gettimeofday.2.html), verified 2026-12-25). Core therefore reads the variable `TZ`, and otherwise the file `/etc/localtime`, in the format TZif ([tzfile(5)](https://man7.org/linux/man-pages/man5/tzfile.5.html), RFC 9636), including the rule of its footer for times after its last transition; the layer for Linux has no time zone, and `time-zone` fails there. On Windows, `time-zone` copies the structure `TIME_ZONE_INFORMATION` that `GetTimeZoneInformation` fills, of 172 octets, to a vector of octets, and Core applies its bias and the rules of its standard and daylight dates. Those rules are those of the current year: Windows keeps the rules of other years separately, which Core does not yet read.

### 7.9 Code Installation

**Proposed.** One primitive, `%install-code`, makes generated native code executable. Given a code object built in dynamic space, it:

1. allocates space in the code space;
2. makes the space writable for the calling thread only, where the host allows it (on macOS, `pthread_jit_write_protect_np`), and otherwise for the process;
3. copies the code and applies its relocations;
4. makes the space executable and not writable;
5. invalidates the instruction cache for the range;
6. on Windows with Control Flow Guard, registers only the entry points of the code as valid call targets;
7. returns the installed code object, or signals that native code is unavailable, in which case the caller uses the bytecode.

**Adopted 2026-12-29** ([Decisions](../plan/02-decisions.md), 2.22). In the proof of concept:

1. **Instruction.** `install-code` takes a code object, an octet vector of native code and a simple vector of relocations, or `nil`, and returns the code object, with the address of its native code in its third slot, or `nil` when the code cannot be installed: when the host gives no code space, the space or its table is full, the pages cannot be protected, or a displacement does not fit. The caller then uses the bytecode.
2. **Relocations.** A relocation is four fixnums: its kind, the position of its field in the code, the index of an entry of the *linkage table* and the position of the end of its instruction. Kind 0 stores the address of the entry in 64 bits; kind 1 stores, in 32 bits, the address less that of the end of the instruction. The linkage table holds the addresses of the routines and data of the kernel, in the order that the Metamachine gives them.
3. **Space.** The code space is 64 MiB, reserved at startup just after the data of the kernel, so that native code reaches the kernel with displacements of 32 bits where the host honours the address requested. A table of 16,384 entries records its ranges; it holds their code objects weakly, and after each collection the range of a code object that did not survive is freed and reused.
4. **Protection.** A range is made writable to install code, and then executable: on Linux with `mprotect`, and on Windows with `VirtualProtect`, followed by `FlushInstructionCache`. Steps 2 and 6 above, for macOS and Control Flow Guard, are not yet implemented.
5. **Calls.** `call-native` calls the native code of a code object as a routine of the kernel without arguments, and returns the value it returns. It serves the tests and the first stage of the backend, until the calls of decision 2.22, item 2, replace it.
6. **Copies and code objects.** `copy-octets` copies a range of octets between octet vectors, as the translation of bytecode does with the native code of each instruction, and `code-objects` stores in a simple vector the code objects of the heap that have no native code, so that EigenLisp Core gives its own code native code before saving its image.

**Rationale.** These steps follow the code-loading research ([macOS](../research/04-code-loading/macos-hardened-runtime.md), relevance 2 to 4; [Windows](../research/04-code-loading/windows.md), relevance 2 to 4). Confining every write to the code space to one primitive also keeps open the use of macOS JIT allow-lists, under which all writes to the JIT region go through a fixed set of callbacks.

### 7.10 Images

**Proposed.** An *image* is the heap of a running VLM saved so that a kernel can start from it, in place of loading and compiling Core from source.

1. **Saving.** One primitive, `%save-image`, collects garbage and writes the heap, the slots of `nil` and `t`, the globals, and a function to call on starting. It is called with no special bindings in effect; the stacks are not saved, and the function begins afresh.
2. **Relocation.** Pointers are saved as they were, with the addresses of the heap, `nil` and `t` at the time of saving. On loading, the loader walks the heap object by object, as the collector does, and relocates each pointer, so raw data is never taken for a pointer. An image therefore does not depend on the addresses at which a kernel places its memory.
3. **Compatibility.** An image records a version of its format and a key of the kernel that saved it: a hash of the description from which the kernel was generated. A kernel starts only from images with its own key and a version it reads.
4. **Delivery.** In the proof of concept, an image is a separate file, named by the first argument of the kernel after its runtime options (section 4.2, item 6); without such an argument, the kernel starts from its seed. In the full version, the image is appended to the executable of the kernel, so that a program is delivered as one file.

The format of the proof of concept is documented in the VLM description of the [virtual-lisp-machine](https://github.com/EigenLisp/virtual-lisp-machine) repository.

## 8. Profiles

**Proposed.**

| Primitives | Full | Delivered | MCU |
|---|---|---|---|
| objects, arithmetic, functions and control, memory management | yes | yes | yes |
| floating-point environment | yes | yes | as the hardware provides |
| threads and futures | yes | yes | to be decided (the RP2350 has two cores) |
| foreign-function interface | yes | yes | calls to statically linked functions only |
| files and sockets | yes | yes | to be decided |
| code installation | where the host permits | no | no |
| images (saving) | yes | no | no |

## 9. Open Questions

1. The layout of `nil` (section 3.4).
2. Whether primitives touch futures implicitly (section 7.6).
3. Whether the VLM provides instructions for `handler-bind` and `restart-case`, as CLISP does (section 6).
4. A comparison of the proposed tagging with those of SBCL and MIT Scheme, which have not been surveyed in detail (see [Insufficient Depth](../research/README.md#insufficient-depth)).
5. A comparison of the proposed primitives with the Lisp Machine macroinstruction sets, required before this draft is accepted (see [Insufficient Depth](../research/README.md#insufficient-depth)).
6. The representation of the heap on the WebAssembly target: in linear memory, as in this document, or with WebAssembly's garbage-collected types (Phase 0, item 8).
7. The garbage collector, and the write barrier it requires (Phase 2).
8. Whether `%symbol-function` (section 7.4) is suitable on every target, or whether a target needs calls through a stub instead.
