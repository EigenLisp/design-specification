# uLisp

## Subject

uLisp, a Lisp for microcontrollers, as a reference for the MCU profile of EigenLisp.

## Sources

1. uLisp repositories of D. Johnson-Davies (technoblogy): `ulisp` (ATmega), `ulisp-arm`. Verified 2026-12-22 for their descriptions and lists of supported boards.
2. CLiki, "uLisp". Verified 2026-12-22 for its license (MIT).
3. Hackster.io, "David Johnson-Davies Builds a Lisp Compiler for the RP2350's RISC-V Cores — in Lisp, Naturally"; Hackaday, "A RISC-V Lisp Compiler Written in Lisp" (2024-10-14) and "MicroLisp: Lisp for Microcontrollers Now Has Lisp-Based ARM Assembler" (2023-07-10). Verified 2026-12-22.

## Findings

1. uLisp is an interpreter of a subset of Common Lisp for microcontrollers with little RAM, from ATmega328-based Arduino boards to Teensy 4.x. Versions exist for AVR, ARM, ESP8266/ESP32 and RISC-V; supported boards include the Raspberry Pi Pico and Pico W (sources 1 and 3). The REPL runs on the microcontroller itself, and the workspace can be saved as an image to flash memory.
2. uLisp includes assemblers for ARM and RISC-V written in Lisp, and experimental compilers, written in the subset of Common Lisp that uLisp supports, that compile Lisp functions to ARM (Thumb) and to RISC-V machine code on the device. The RISC-V compiler runs on the Hazard3 cores of the RP2350 on the Raspberry Pi Pico 2 (source 3).
3. uLisp is distributed under the MIT License (source 2).

## Relevance to EigenLisp

1. uLisp demonstrates the MCU profile's premise on the plan's reference board: a Lisp with a REPL running on the Raspberry Pi Pico 2, with an assembler and compiler written in Lisp for both of the RP2350's instruction sets.
2. Its assemblers written in Lisp are small precedents for the Metamachine's generated assemblers for Thumb and RV32.
3. Its supported subset of Common Lisp, chosen to fit microcontroller memory, is a reference for what the MCU profile of EigenLisp can retain within the 520 KB of SRAM of the Pico 2.
4. Its MIT License is compatible with the project's licensing, subject to the license audit (item 11).

## Open Questions

1. The memory use of uLisp on the RP2350 (object size, heap size, image size) is not surveyed; it would calibrate the size budget of the MCU profile (Phase 2).
