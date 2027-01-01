# EigenLisp Core: The Native Back End, Draft 0

## 1. Status and Conventions

This draft designs the native back end of the optimizing compiler of EigenLisp Core, the second step of the [compiler plan](../plan/phases/3-compiler-optimizations.md) (section 5). Nothing in it is adopted, except the answer to section 9, question 3, decided on 2026-12-31. Statements marked **Proposed** are proposals for review; the questions of section 9 are open, each with the answer that this draft proposes. Where the draft relies on the current implementation, it names the file in which that was read on 2026-12-31.

The back end works within [decision 2.22](../plan/02-decisions.md) and the [VLM draft 0](vlm-primitives-v0.md), section 5, and takes as its input the SSA form of the [draft of the intermediate representations](compiler-ir-v0.md). The terms *collector point*, *values token* and *landing block* have the meanings given there.

## 2. Placement

1. **Input.** The back end takes a function of the SSA form after the optimizations (compiler-ir-v0, section 3.5), the same input as the bytecode back end, so that both receive every optimization.
2. **Output.** It produces native code for the code object of the function, which the bytecode back end also gives its bytecode: a function compiled to native code keeps its bytecode, and a FASL keeps both (decision 2.22, item 5).
3. **Replaces.** For the functions that it translates, it replaces the native code made from templates, by copying the native code of each instruction of the bytecode (VLM draft 0, section 5.4, *The backend*). That path remains for the functions that the back end does not translate (section 7).
4. **Targets.** x86-64 first, on Linux and Windows. Nothing in sections 3 to 8 is particular to x86-64 except where it names its registers; other targets come in through their descriptions in the Metamachine (compiler plan, section 5).

## 3. Stages

**Proposed.**

1. **Machine operations.** Each instruction of the SSA form is lowered to operations of the register-transfer language of the [description notation](description-notation-v0.md), over *virtual registers*, one for each SSA value that is not a constant. A primitive whose action the VLM description gives is lowered from that action, so that the native code of a primitive and its bytecode are made from one definition, as with the templates today.
2. **Representation.** Each virtual register has a representation (compiler-ir-v0, section 3.3): tagged, or, once type inference provides them, unboxed double or unboxed word. Every value is tagged in this step; the back end supports the unboxed representations from the start, so that type inference adds only its analysis.
3. **Out of SSA.** φ-functions become parallel copies at the ends of the predecessors, as in the bytecode back end (compiler-ir-v0, section 4, item 1), and the copies are sequenced, with a temporary to break a cycle.
4. **Allocation.** Virtual registers are given registers or slots (section 4). In this step the allocation is simple (section 4, item 5); the allocator of linear scan on SSA form, the third optimization of the compiler plan, replaces it.
5. **Selection and encoding.** The operations, with their virtual registers replaced by their locations, are lowered to instructions of the target and encoded by the Metamachine: by its lowering (metamachine, `src/lowering.lisp`), which chooses instructions by the templates of the target's description, and its encoder, `assemble-native` (`src/encoding.lisp`), which resolves the labels of the function and gives the relocations against the linkage table (VLM draft 0, section 7.9, item 2). The Metamachine runs on Core ([results](../results/metamachine-on-core/2026-12-31/README.md)).
6. **Maps.** For each collector point, the back end records a map of the registers and slots that hold tagged values there (section 5).
7. **Installation.** The code is installed by `install-code`, with the maps in the code object (section 5, item 4).

**Rationale.** Lowering through the description notation and the Metamachine keeps the definition of each primitive in one place, the VLM description, and makes a target a description rather than a back end; the alternative, rejected, was a selector of instructions written in Core for each target.

**Changes to the Metamachine.** Its lowering assigns its own temporaries, from the target's scratch registers, and names the storage of the VLM by fixed registers (metamachine, `src/lowering.lisp`, `make-emitter`). The back end needs it to accept operands already placed in registers and slots by the allocator, and to report which scratch registers an operation uses, so that the allocator keeps values out of them.

## 4. Registers and Frames

1. **Fixed registers.** On x86-64, the VLM's storage is assigned to the registers of the target's convention `:storage-registers` in order (metamachine, `src/lowering.lisp`, `make-emitter`): RBX holds the program counter of the interpreter, R12 the pointer of the object stack, R13 the frame and R14 the function; R15 is unused. RAX, RCX and RDX are the scratch registers of one template, and RSP is the host stack (metamachine, `targets/x86-64-linux.description`).
2. **Allocatable registers.** **Proposed.** Native code from the back end keeps R12, R13 and R14 as the VLM does, and allocates RSI, RDI, R8 to R11, RBX and R15, eight registers, and XMM0 to XMM15 for unboxed doubles. RBX is free in native code because native code has no program counter of bytecode. RAX, RCX and RDX stay reserved for the operations of the Metamachine, whose templates use them by name: RCX for the count of a shift, RAX and RDX for division, and RAX for results and the scratch of a copy from memory to memory. They therefore cannot also hold the temporaries of the lowering, which a template may overwrite. For each operation, the back end gives the Metamachine as its temporaries allocatable registers that hold no live value there (metamachine, `lower-placed`, keyword `:scratch`); `lower-placed` reports every register that the operation may change, temporaries and registers used by name alike, and the allocator keeps live values out of them.

   **Checked 2026-12-31** against `descriptions/vlm.description` of virtual-lisp-machine 0.11.0 and the kernel that it generates for x86-64 Linux:

   1. The kernel does not use R15.
   2. The entry `native-call` sets the program counter itself before it enters a nested interpreter, and the instructions of bytecode that call native code (`call`, `call-dynamic` and `apply-list`) keep the offset of their return on the host stack and set the program counter from it when the native code returns; a tail call of bytecode to native code (`tail-call`) returns through `return-from-function`, which sets it from the frame. None of them needs RBX preserved by native code.
   3. The collector saves the offset of the program counter from the bytecode of the current function, and sets RBX from it after the collection (`collect-garbage`). A value of native code in RBX at a collector point would therefore be changed; the register save area of section 5, item 2, which the entries of the allocator and the trap handler fill before anything can collect and restore after, keeps it.
   4. The instruction `call-native` (VLM draft 0, section 7.9, item 5) calls native code as a routine, which keeps the storage of the VLM, and continues with RBX as its program counter. Native code of this back end is therefore never called through it; it serves the tests of the VLM, on native code written for them.
3. **Frames.** A native frame keeps the layout of a frame of bytecode on the object stack (decision 2.22, item 3). A virtual register that is spilled and tagged has a slot among the locals of the frame, which the collector scans. A spilled unboxed value has a slot on the host stack, which the collector does not scan, so that the object stack holds only tagged words (VLM draft 0, section 5.1).
4. **Calls.** **Proposed.** Across a call of a function, every allocatable register is assumed to be overwritten: a value live across a call is in a slot of the frame at the call. The callee may then use every allocatable register without saving it. Registers kept across calls by the callee are an optimization for the third step, to be measured (section 9, item 2).
5. **Simple allocation.** **Proposed.** In this step, a virtual register used only within the operations of one SSA instruction, or between an instruction and the next that uses it with no collector point between them, is given a register; every other is given a slot. A virtual register that holds the value of a variable is live until the end of the variable's scope (section 9, question 3), whatever its last use. This keeps values in registers within the straight-line code between collector points, which the templates cannot, and is enough to test the maps, the frames and the selection before the allocator of linear scan replaces it.
6. **Landing blocks.** A landing block can be entered from any point within its frame (compiler-ir-v0, section 3.2, item 2), so no value is in a register on entry to it: the values it reads are in slots. Its continuation is an offset in the native code of its function, as VLM draft 0, section 5.4, item 7, provides.

## 5. Maps of the Registers

Decision 2.22, item 3, deferred the maps of the registers to the compiler; the compiler plan, section 2, item 3, requires them of this step.

1. **Collector points.** The collector can run at a call, an allocation or a trap (compiler-ir-v0, section 3.4, item 6). At a call, no value is in a register (section 4, item 4). At an allocation and a trap, values may be.
2. **Saving.** **Proposed.** Native code reaches the allocator and the trap handler of the kernel by a call. The entry saves the allocatable registers in a *register save area* of the thread before anything can collect, and restores them on return.
3. **Map.** **Proposed.** For each allocation and trap, the back end records a map: a bit for each allocatable general register that holds a tagged value at that point. The slots of the frame are tagged by construction (section 4, item 3) and need no bits. The collector updates the tagged registers in the save area as it updates any root, so that native code finds the moved objects in its registers on return. A register whose bit is clear holds an unboxed value or nothing, and the collector does not read it.
4. **Lookup.** The map of a collector point is found by the return address of its call, as an offset from the start of the native code of its function, in a table of the code object, sorted by offset.
5. **Derived pointers.** No register holds a pointer into the inside of an object, or an untagged address in dynamic space, at a collector point. Native code recomputes such an address from the tagged object after the point. The alternative, maps that describe derived pointers, is not needed while this holds.

**Rationale.** Clozure CL also has a precise collector that reads values from registers, and takes another approach: some registers are kept for tagged values by convention, and the collector treats their contents as Lisp objects ([Clozure CL manual, section 17.2](https://ccl.clozure.com/manual/chapter17.2.html), read 2026-12-31). A message to the openmcl-devel list of February 2010 describes three registers for untagged data on x86-64 and a mask that changes the division (not checked against the source of Clozure CL). A fixed division would halve the registers available for either kind; a map at each point leaves every register free for either.

## 6. Calls, Returns and Exits

Native code calls, returns and exits as VLM draft 0, section 5.4, items 1 to 8, provide for native code; this back end changes none of them.

1. **Entry.** A function has one native entry, which checks the number of its arguments (VLM draft 0, section 5.4, item 2), parses its lambda list as the instructions of its entry block require (compiler-ir-v0, section 3.1, item 1), and makes the slots of its frame.
2. **Calls of functions of the same compilation.** `call-known` (compiler-ir-v0, section 3.4, item 3) calls the native code of the callee directly when the callee has it.
3. **Values.** The primary value returns in the object stack, and the others in the values area, as in bytecode (VLM draft 0, section 5.3). A values token is not kept in a register across a collector point; `save-values` and `restore-values` keep it, as in the bytecode back end.
4. **Dynamic state.** Catch, block and cleanup frames are opened and closed by the same operations of the VLM as in bytecode, lowered from their actions (section 3, item 1); a landing block's continuation is in native code (section 4, item 6).

## 7. Fallback to Templates

**Proposed.** The back end translates a whole function or none of it. When a function uses an instruction of the SSA form that the back end does not yet translate, its native code is made from templates, as today, and the compiler records the function and the instruction, so that the measurements of section 8 show what remains. The alternative, rejected, was to mix the two kinds within a function: the templates keep every value on the object stack, and every boundary between the kinds would spill and reload every value in registers.

## 8. Testing and Acceptance

1. **Differential testing.** Every test runs with each function compiled three ways, by the bytecode back end, by templates and by this back end, and the results must agree: the compiler tests, the Core tests, the seeded random differential test of Core (`test/core-tests.lisp`), and the self-compilation of Core, which must reach the same fixed point.
2. **The collector.** **Proposed.** A runtime option of the VLM, `--collect-every-allocation` ([VLM draft 0](vlm-primitives-v0.md), section 4.2, item 7), collects at every allocation, so that every map is exercised by a collection that moves every object; the Core tests and the self-compilation run under it in continuous integration. A wrong map then fails at once, where it would otherwise fail rarely.
3. **Encoding.** The encoder is already tested against the GNU assembler on every encoding (metamachine, `test-native-encodings`). The selection is tested by the differential tests.
4. **Acceptance.** As for the first step (compiler-ir-v0, section 4, item 4): no new failure of ansi-test, and on the benchmarks and numerical kernels of [results/benchmarks](../results/benchmarks/README.md) the code of this back end is faster than the native code made from templates. Each is measured and recorded with the run that accepts the step.
5. **Fallback.** The share of the functions of Core, and of the benchmarks, that fall back to templates is reported with each run, and must reach zero before the step is accepted.

## 9. Open Questions

Each question is given with the answer that this draft proposes.

1. **Maps, a division of the registers, or spilling everything.** The compiler plan requires maps (section 2, item 3). *Proposed:* maps at allocations and traps only, as in section 5; spilling every live value at every collector point is what the templates do, and a fixed division halves the registers of each kind.
2. **Registers across calls.** *Proposed:* none in this step (section 4, item 4); the third step measures registers saved by the callee, which need maps at calls as well and must be restored by every non-local exit through the frame.
3. **How long a variable keeps its value reachable.** **Decided 2026-12-31** (compiler plan, section 2, item 3): choice (1). The value of a variable stays reachable until the end of the variable's scope, at every setting of the optimization qualities: the register or slot that holds it is marked in every map within the scope, and neither back end reuses its register or slot for another value until the scope ends. Values that are not the values of variables, such as the result of a nested form, stay reachable only until their last use. The behaviour of weak pointers is therefore the same at every optimization level, and a debugger can show every variable of a frame; the cost is the registers and slots that hold values no longer used, which the allocator of the third step must count.
4. **Unboxed values.** *Proposed:* the back end supports unboxed doubles in XMM registers and unboxed words in general registers from this step, with spills to the host stack (section 4, item 3), and the boxing at an escape is an operation of the SSA form that the optimization of type inference inserts; in this step every value is tagged, so none occurs.
5. **Fallback.** *Proposed:* by whole function (section 7), and the step is not accepted while any function of Core falls back.
6. **Testing.** *Proposed:* as section 8, with the runtime option of section 8, item 2, which is a change to the VLM.

## 10. Work in Other Components

1. **Metamachine.** The lowering takes operands placed by the allocator and reports the scratch registers of each operation (section 3, *Changes to the Metamachine*).
2. **VLM.** The register save area of the thread, saved and restored by the entries of the allocator and the trap handler from native code (section 5, item 2); the reading of the maps by the collector (section 5, items 3 and 4); the runtime option that collects at every allocation (section 8, item 2); and the check of section 4, item 2.
3. **Core.** The back end itself, in the files after `35-ssa-bytecode.lisp`, and the switch that chooses between it and the templates, as `eigl:*optimizing-compiler*` chooses between the two compilers.
