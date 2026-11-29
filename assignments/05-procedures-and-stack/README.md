# Assignment 05: Procedures and Stack

## Overview

Understand function calls, return addresses, argument passing, caller-saved and callee-saved registers, stack frames, and ABI requirements.

- **Type:** C test harness plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 3 (§3.7).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Describe the function-call sequence.
- Identify argument and return-value registers for each ABI.
- Explain caller-saved versus callee-saved registers.
- Explain stack alignment and the purpose of a stack frame.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a two-argument function callable from C on both architectures.
2. Write a function that calls another assembly function.
3. Save and restore any callee-saved registers that your implementation modifies.
4. Draw the stack layout for a function that saves registers and allocates local storage.
5. Write a function that takes more integer arguments than fit in registers (more than six on AMD64, more than eight on ARM64) and returns a weighted combination of all of them.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=05-procedures-and-stack` (AMD64) and `make test ARCH=arm64 A=05-procedures-and-stack` (ARM64).

## Test requirements

- Follow the System V AMD64 ABI and AAPCS64.
- Maintain required stack alignment at call boundaries.
- Preserve the return address when an AArch64 function makes a nested call.
- Test the many-argument function with a different value in every argument, so swapped or dropped arguments are detected.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. Which registers carry the first integer arguments on each architecture?
2. Why must some registers be preserved?
3. What can go wrong when stack alignment is incorrect?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=05-procedures-and-stack`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=05-procedures-and-stack`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

Relevant CS24 procedure and stack lectures, CS:APP chapter 3 (§3.7), the System V AMD64 ABI, and AAPCS64.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
