# AMD64 / x86-64 References

This page collects the primary references used by the AMD64 assignments.

## Architecture manuals

- [AMD64 Architecture Programmer's Manual, Volume 1: Application Programming](https://www.amd.com/content/dam/amd/en/documents/processor-tech-docs/programmer-references/24592.pdf)
- [AMD64 Architecture Programmer's Manual, Volume 2: System Programming](https://www.amd.com/content/dam/amd/en/documents/processor-tech-docs/programmer-references/24593.pdf)
- [AMD64 Architecture Programmer's Manual, Volume 3: General-Purpose and System Instructions](https://www.amd.com/content/dam/amd/en/documents/processor-tech-docs/programmer-references/24594.pdf)
- [Intel 64 and IA-32 Software Developer Manuals](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html)

## ABI and calling convention

- [System V Application Binary Interface – AMD64 Architecture Processor Supplement](https://gitlab.com/x86-psABIs/x86-64-ABI)

The ABI describes argument passing, return values, register preservation, stack alignment, and object-file conventions. Use it whenever an assembly function is called from C or calls a C function.

## GNU assembler

- [GNU Assembler (GAS) documentation](https://sourceware.org/binutils/docs/as/)
- [GAS x86-dependent features](https://sourceware.org/binutils/docs/as/i386_002dDependent.html)

## Linux system calls

- [`syscall(2)` man page](https://man7.org/linux/man-pages/man2/syscall.2.html): per-architecture calling conventions and register usage
- Linux kernel source: `arch/x86/entry/syscalls/syscall_64.tbl` (system-call numbers for x86-64)

## Notes for this repository

- Use GAS, not NASM or MASM.
- All AMD64 sources use AT&T syntax, the GAS default (no `.intel_syntax`).
- Linux is the default operating-system target.
- Distinguish architecture rules from ABI and operating-system rules; they are related but not interchangeable.
