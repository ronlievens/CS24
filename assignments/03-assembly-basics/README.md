# Assignment 03: Assembly Basics

## Overview

Learn the structure of assembly source, registers, instructions, labels, memory operands, assembler directives, object files, and the assemble-link-run workflow.

- **Type:** C test harness plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 3 (§3.1–3.4).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Create a minimal assembly function callable from C on AMD64.
2. Create an equivalent AArch64 function callable from C.
3. Implement a function that returns a constant and another that copies its argument.
4. Build both programs in separate steps (compile the C file, assemble the `.S` file, link), inspect the object files with `nm`, `readelf -S`, and `objdump -d`, and disassemble the linked programs. See the toolchain notes.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=03-assembly-basics` (AMD64) and `make test ARCH=arm64 A=03-assembly-basics` (ARM64).

## Test requirements

- Use GAS syntax only.
- Export callable functions with the correct symbol directives.
- Use a C test harness and verify return values.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. What does the assembler produce?
2. What work is performed by the linker?
3. Which parts of the source are architecture-specific?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=03-assembly-basics`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=03-assembly-basics`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

Relevant CS24 assembly lectures, the GNU GAS documentation, and CS:APP chapter 3 (§3.1–3.4); record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
