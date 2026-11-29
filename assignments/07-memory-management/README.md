# Assignment 07: Memory Management

## Overview

Study pointers, addresses, arrays, stack and heap storage, dynamic allocation, and the responsibilities of allocation and deallocation.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Distinguish stack storage from heap storage.
- Explain pointer arithmetic and element size.
- Describe the purpose of malloc and free.
- Identify common memory errors such as leaks, use-after-free, and out-of-bounds access.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Write a C driver that allocates an array and passes its pointer to an assembly function.
2. Implement an assembly function that sums or transforms an array.
3. Implement a function that swaps two 64-bit values through pointers.
4. Document the ownership and lifetime of every allocated object.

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

- Check allocation results before use.
- Do not access memory after it has been freed.
- Test zero-length and small arrays.
- Use sanitizers on the C harness where available.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. What does a pointer contain?
2. Who is responsible for freeing allocated memory?
3. Why must assembly code respect the element size and alignment?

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

Relevant CS24 memory-management lectures and CS:APP chapters 6–9, as applicable; verify exact sections.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
