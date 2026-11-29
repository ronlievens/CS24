# Assignment 03: Assembly Basics

## Overview

Learn the structure of assembly source, registers, instructions, labels, memory operands, assembler directives, object files, and the assemble-link-run workflow.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Identify the purpose of registers, instructions, labels, and directives.
- Explain the difference between an address and the value stored at that address.
- Describe the roles of the assembler, linker, and loader.
- Read a short disassembly and relate it to source-level operations.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Create a minimal assembly function callable from C on AMD64.
2. Create an equivalent AArch64 function callable from C.
3. Implement a function that returns a constant and another that copies its argument.
4. Build, run, and disassemble both programs.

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

- Use GAS syntax only.
- Export callable functions with the correct symbol directives.
- Use a C test harness and verify return values.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. What does the assembler produce?
2. What work is performed by the linker?
3. Which parts of the source are architecture-specific?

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

Relevant CS24 assembly lectures, GNU GAS documentation, and CS:APP chapter 3; verify the lecture order.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
