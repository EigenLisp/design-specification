# 9. Embedded Architectures Under Review

No decision has been made. The architectures are grouped by word size. Details marked † are unverified.

## 9.1 8-bit

- AVR (the classic Arduino Uno R3 and Nano; ATmega328P†: 2 KB of SRAM, 32 KB of flash). These boards are too small even for the MCU profile; full support for them would require a separate and much smaller design.
- PIC10, PIC12, PIC16 and PIC18† (Microchip)
- the 8051 family†

## 9.2 16-bit

- MSP430† (Texas Instruments; low power)
- PIC24 and dsPIC† (Microchip)
- RL78† (Renesas)

## 9.3 32-bit

- Xtensa (Espressif ESP32 and ESP32-S3). The newer Espressif chips, such as the ESP32-C6 and ESP32-P4, use RISC-V†, which the RV32 candidate would cover.
- 32-bit Arm Linux (ARMv6 and ARMv7-A†: older Raspberry Pi models such as the Pi 1, Zero and 2)
- Arm Cortex-R† (real-time systems; automotive and storage)
- Renesas RX†
- MIPS32 (PIC32†)
- the Arm Cortex-M4 of the Arduino Uno R4 (Renesas RA4M1†), covered by the Cortex-M candidate if confirmed

## 9.4 64-bit

No 64-bit embedded architecture is undecided: 64-bit embedded Linux boards are covered by the first-tier targets AArch64, RV64 and x86-64 Linux.
