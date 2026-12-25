# Sixth run of ansi-test on EigenLisp Core, 2026-12-25: chapters objects and environment

A run of two chapters of the test suite ansi-test on EigenLisp Core, *objects* and *environment*. It follows the [fifth run](../run-2026-12-25-5/README.md) and the work of plan decisions 2.11 and 2.12:

- forwarding objects in the VLM (VLM draft 0, 3.5);
- classes that keep their identity when redefined, with versions of their layouts of slots;
- `change-class`, `update-instance-for-different-class`, `update-instance-for-redefined-class` and `make-instances-obsolete`, with initialization arguments checked against the applicable methods (CLHS 7.1.2);
- the local time zone of the host.

Only these two chapters were run, because the work changed only what they test.

## Versions

- **ansi-test:** commit `941290a6151b1c0e5ede819739fe5f46d4b3d6b6` (2026-11-06), as in the earlier runs.
- **EigenLisp Core:** common-lisp-core at `09c9e00`, sources and harness.
- **VLM:** virtual-lisp-machine at `576ac0a`; **Metamachine:** metamachine at `5bf52f6`.
- **Kernel:** x86-64 Linux, the seeded kernel of the VLM, with the image of Core.
- **Time zone of the host:** the variable `TZ` was `America/Toronto`, and `/etc/localtime` named `Etc/UTC`.

## Method

The method is that of the [second run](../run-2026-12-23-2/README.md#method): a limit of 600 seconds for each kernel, and the reason of each failure recorded. Both chapters ran in one process.

## Results

| chapter | tests | passed | failed | stopped | unloaded forms |
|---|---:|---:|---:|---:|---:|
| objects | 862 | 726 | 136 | 0 | 0 |
| environment | 210 | 205 | 5 | 0 | 0 |
| **total** | **1072** | **931** | **141** | **0** | **0** |

In the fifth run, *objects* passed 680 of 862 tests and *environment* 204 of 210, with one test stopped for time.

## Observations

1. **Tests that failed now and not in the fifth run.** None.
2. **Changes of class.** Three tests of `change-class` fail: `CHANGE-CLASS.2.2`, `CHANGE-CLASS.2.3` and `CHANGE-CLASS.3.2`. Each uses slots with `:allocation :class`, which Core does not provide: each instance of their class has its own slot. `CHANGE-CLASS.ERROR.3` failed in an earlier attempt of this run, when an applicable method with `&allow-other-keys` was taken to excuse an odd number of initialization arguments, and passes from common-lisp-core `09c9e00`.
3. **Time.** No test stopped. In an earlier attempt of this run, `DECODE-UNIVERSAL-TIME.5` stopped for time: Core read the variables of the environment and the time of modification of the file of the time zone on each decoding. Core now reads the time zone once in each process, as the C libraries of Linux do, and an image saved reads it again when started.
4. **Remaining failures of *environment*.**
   - `DESCRIBE.2`: `(setf values)` is undefined.
   - `GET-INTERNAL-REAL-TIME.1` and `GET-INTERNAL-RUN-TIME.1`: the value `NIL` where another was expected.
   - `DOCUMENTATION.SYMBOL.SETF.1` and `.2`: an unbound variable.
5. **The cost of forwarding.** A loop of 1,000,000 reads of a slot of an instance through `%object-ref` took 2.79 to 2.88 seconds on the new kernel and 2.83 to 2.93 seconds on the kernel of the fifth run: the test of forwarding is within the variation between runs. A loop of 300,000 reads and writes by `slot-value` took 9.31 to 9.40 seconds, against 8.98 to 9.30 seconds before, about 2% more: the comparison of the version of an instance with that of its class.
