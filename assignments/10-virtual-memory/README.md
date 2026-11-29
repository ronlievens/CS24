# Assignment 10: Virtual Memory

## Overview

Understand virtual addresses, address translation, pages, page tables, permissions, and the role of virtual memory in process isolation.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Distinguish virtual addresses from physical addresses.
- Explain pages and page offsets.
- Describe the purpose of page tables and the TLB.
- Explain basic memory protection and page faults.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Use a C program to print addresses of stack, heap, and global variables.
2. Inspect process memory mappings using documented Linux interfaces.
3. Use a debugger to inspect addresses and memory contents.
4. Write a short report explaining virtual address layout and page permissions on the test system.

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

- Do not assume fixed virtual addresses across runs.
- Do not deliberately access arbitrary unmapped addresses outside a controlled, disposable test.
- Record operating system and architecture details.
- Treat observed address layouts as implementation examples, not universal rules.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. Why does each process have a virtual address space?
2. What information is stored in a page-table entry?
3. What is the role of the TLB?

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

Relevant CS24 virtual-memory lectures and CS:APP chapter 9; verify exact coverage.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
