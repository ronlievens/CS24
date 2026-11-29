# Assignment 08: Processes and System Calls

## Overview

Explore the boundary between user programs and the operating system, including process execution and system-call interfaces.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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

## Tasks

1. Write a small C program that reports its process ID.
2. Inspect the system calls made by the program using an appropriate tracing tool.
3. Study a minimal assembly example that invokes a documented Linux system call on each architecture.
4. Document the relevant syscall number, argument registers, return convention, and error handling.

## Architecture requirements

### AMD64

- Implement the assembly portions using GNU Assembler (GAS).
- Use the System V AMD64 ABI when interoperating with C.
- Place the source and build instructions in an `amd64/` subdirectory when this assignment has architecture-specific directories.

### ARM64 / AArch64

- Implement the equivalent behavior using GNU Assembler (GAS).
- Use AAPCS64 when interoperating with C.
- Place the source and build instructions in an `arm64/` subdirectory when this assignment has architecture-specific directories.

### Shared material

Place architecture-independent C test harnesses, test data, and explanations in `common/` when that directory exists.

## Test requirements

- Target Linux only.
- Use documented syscall interfaces and do not assume AMD64 and AArch64 use the same syscall numbers or register conventions.
- Do not use privileged operations.
- Check and explain error returns.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. How does a system call differ from an ordinary function call?
2. Why do syscall numbers differ between architectures?
3. What does the operating system provide to a process?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s).
- [ ] I completed the conceptual work.
- [ ] The AMD64 implementation builds and passes the tests.
- [ ] The ARM64 implementation builds and passes the tests.
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I answered the self-assessment questions.
- [ ] I compared the two architectures.

## References

Relevant CS24 process/system-call lectures, Linux man-pages, and architecture-specific Linux ABI documentation.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
