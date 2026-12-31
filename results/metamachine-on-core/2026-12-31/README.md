# The Metamachine on EigenLisp Core, 2026-12-31

EigenLisp Core loaded the EigenLisp Metamachine and the EigenLisp VLM through ASDF, passed the tests of the Metamachine, and generated the seeded kernel of the VLM for x86-64 Linux. The kernel is identical, octet for octet, to the one that the Metamachine generates on SBCL, in its assembly language and as an executable. This meets [Decisions](../../../plan/02-decisions.md), 2.9, item 4, for x86-64 Linux.

## Results

| Step | EigenLisp Core | SBCL |
|---|---|---|
| load ASDF from source | 292.3 s | (built in) |
| load the Metamachine and the VLM, compiling them | 134.5 s | |
| run the tests of the Metamachine | 914.3 s, 0 failures | 1.08 s, 0 failures |
| build the seeded kernel for x86-64 Linux | 444.5 s | 0.10 s |

The times are of real time, from one run of each script.

| File | Size in octets | SHA-256, on both |
|---|---|---|
| `eigenlisp.s`, the kernel in GNU assembler syntax | 352791 | `86c5e0e29c2df4cd49d023e1c42841133573f1d7ef6ad60e6566a3643d12905f` |
| `eigenlisp`, the executable | 80224 | `51c86388c629e817bde66687c89a734162fa1d5a6627ffb21753456dbf932fd4` |

The tests of the Metamachine include its Windows kernels, built with the MinGW-w64 binutils and run under Wine, and the test of its encoder against the GNU assembler over 64182 instructions. That test exhausted the fixed heap of 64 MiB of VLM 0.9.0; it passes with the dynamic space of decision 2.27.

On Core, these steps run as bytecode and as native code from templates, without the optimizations of the [compiler plan](../../../plan/phases/3-compiler-optimizations.md). Core takes about 850 times as long as SBCL on the tests of the Metamachine, and about 4400 times as long on the build of the kernel.

## Versions

| Component | Commit |
|---|---|
| [common-lisp-core](https://github.com/EigenLisp/common-lisp-core) 0.21.0 | `963ee8d` |
| [virtual-lisp-machine](https://github.com/EigenLisp/virtual-lisp-machine) 0.10.0 | `2e1d349` |
| [metamachine](https://github.com/EigenLisp/metamachine) | `fd9476c` |
| [asdf](https://github.com/EigenLisp/asdf), branch `eigenlisp-port` (pull request #1) | `65db87fc` |

The host was x86-64 Linux 6.18 on an Intel Xeon processor at 2.10 GHz, with 2 processors and 7 GiB of memory; SBCL 2.2.9; GNU Binutils 2.42 (the assembler and the linker); Wine 9.0. The executable depends on the version of the assembler and the linker; the assembly language does not.

## Reproducing

1. Build Core from common-lisp-core with `sbcl --script test/run.lisp`, which builds the kernel and the image `build/core.image` from checkouts of metamachine and virtual-lisp-machine beside it, or named by `EIGL_METAMACHINE` and `EIGL_VLM`.
2. Build `asdf.lisp` from the branch `eigenlisp-port` of EigenLisp/asdf with `make build/asdf.lisp`.
3. Set the variables of the environment that the scripts read: `EIGL_ASDF`, the path of `build/asdf.lisp`; `EIGL_METAMACHINE` and `EIGL_VLM`, the checkouts of metamachine and virtual-lisp-machine; `EIGL_OUTPUT`, a directory for the kernel; and, for the tests of the Windows kernels, `EIGL_WINE`, a command that runs Wine.
4. On Core, give [on-core.lisp](on-core.lisp) to the kernel and the image: `build/eigenlisp build/core.image < on-core.lisp`.
5. On SBCL, with `EIGL_OUTPUT` set to another directory: `sbcl --script` [on-sbcl.lisp](on-sbcl.lisp).
6. Compare the two directories with `cmp`.
