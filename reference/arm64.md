# ARM64 / AArch64 References

This page collects the primary references used by the ARM64 assignments.

## Architecture manuals

- [Arm Architecture Reference Manual for A-profile architecture](https://developer.arm.com/documentation/ddi0487/latest/)
- [Arm A64 Instruction Set Architecture](https://developer.arm.com/documentation/ddi0602/latest/)
- [Arm documentation portal](https://developer.arm.com/documentation/)

The architecture reference manual is comprehensive. The A64 instruction-set reference is useful when looking up individual instructions and their operand constraints.

## ABI and calling convention

- [Procedure Call Standard for the Arm 64-bit Architecture (AAPCS64)](https://github.com/ARM-software/abi-aa)

Use AAPCS64 for argument passing, return values, register preservation, stack alignment, and interoperability with C.

## GNU assembler

- [GNU Assembler (GAS) documentation](https://sourceware.org/binutils/docs/as/)
- [GAS AArch64-dependent features](https://sourceware.org/binutils/docs/as/AArch64_002dDependent.html)

## Linux system calls

- [`syscall(2)` man page](https://man7.org/linux/man-pages/man2/syscall.2.html): per-architecture calling conventions and register usage
- Linux kernel source: `include/uapi/asm-generic/unistd.h` (the system-call numbers AArch64 uses)

## Notes for this repository

- Use GNU `as` / GCC's GNU assembler integration.
- The ARM64 cheatsheet uses AArch64 GAS syntax.
- Linux is the default operating-system target.
- Do not assume that an AMD64 instruction has a one-to-one ARM64 equivalent.
- Check whether an instruction is an architectural instruction or an assembler alias.
