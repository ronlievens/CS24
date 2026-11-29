# Assignment 07: Memory Management

## Overview

Study pointers, addresses, arrays, stack and heap storage, dynamic allocation, and the responsibilities of allocation and deallocation.

- **Type:** C driver plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 3 (§3.8) and chapter 9 (§9.9).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a C driver that allocates an array and passes its pointer to an assembly function.
2. Implement an assembly function that sums or transforms an array.
3. Implement a function that swaps two 64-bit values through pointers.
4. Document the ownership and lifetime of every allocated object.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=07-memory-management` (AMD64) and `make test ARCH=arm64 A=07-memory-management` (ARM64).

## Test requirements

- Check allocation results before use.
- Do not access memory after it has been freed.
- Test zero-length and small arrays.
- Use sanitizers on the C harness where available (`-fsanitize=address,undefined`; see the toolchain notes). They do not check memory accesses made by assembly, so also place canary values around test buffers and verify them after each call.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. What does a pointer contain?
2. Who is responsible for freeing allocated memory?
3. Why must assembly code respect the element size and alignment?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=07-memory-management`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=07-memory-management`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

Relevant CS24 memory-management lectures, CS:APP §3.8 (array allocation and access) and §9.9 (dynamic memory allocation); record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
