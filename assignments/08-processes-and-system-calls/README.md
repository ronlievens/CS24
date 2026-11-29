# Assignment 08: Processes and System Calls

## Overview

Explore the boundary between user programs and the operating system, including process execution and system-call interfaces.

- **Type:** C harness plus GAS functions that invoke system calls directly, on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 8 (§8.1–8.4).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Distinguish a function call from a system call.
- Explain user mode and kernel mode at a conceptual level.
- Describe process identifiers and basic process lifecycle concepts.
- Explain why system-call conventions are operating-system and architecture specific.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a small C program that reports its process ID.
2. Inspect the system calls made by the program using a tracing tool such as `strace`. For an emulated ARM64 program, use `qemu-aarch64 -strace` instead.
3. Write assembly functions `sys_getpid` and `sys_write` for each architecture that invoke the Linux system calls directly (`syscall` on AMD64, `svc #0` on ARM64), are callable from C, and return the raw kernel result.
4. Document the relevant syscall number, argument registers, return convention, and error handling.

## Architecture requirements

### AMD64

- Implement the assembly portions using GNU Assembler (GAS) in AT&T syntax.
- Follow the System V AMD64 ABI when interoperating with C.
- Put the sources in `amd64/` (`*.S`).
- End every source file with `.section .note.GNU-stack,"",@progbits`.

### ARM64 / AArch64

- Implement the equivalent behavior using GNU Assembler (GAS).
- Follow AAPCS64 when interoperating with C.
- Put the sources in `arm64/` (`*.S`).
- End every source file with `.section .note.GNU-stack,"",%progbits`.

### Shared material

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=08-processes-and-system-calls` (AMD64) and `make test ARCH=arm64 A=08-processes-and-system-calls` (ARM64).

## Test requirements

- Target Linux only.
- Use documented syscall interfaces and do not assume AMD64 and AArch64 use the same syscall numbers or register conventions.
- Do not use privileged operations.
- Check and explain error returns: call `sys_write` with an invalid file descriptor and verify that it returns a negative errno value (-9 for `EBADF`) rather than setting `errno`.
- Compare `sys_getpid()` and `sys_write()` with their libc counterparts.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- The C program and the test harness that compares the assembly functions with libc (`common/`).
- `NOTES.md` with the lecture mapping, the `strace` output of the C program, the documented system-call conventions (number, argument registers, return convention, error handling) for both architectures, test results, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. How does a system call differ from an ordinary function call?
2. Why do syscall numbers differ between architectures?
3. What does the operating system provide to a process?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=08-processes-and-system-calls`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=08-processes-and-system-calls`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

Relevant CS24 process and system-call lectures, CS:APP §8.1–8.4, the Linux man-pages (`syscall(2)`), and architecture-specific Linux ABI documentation.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
