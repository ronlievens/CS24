# Assignment 02: Integer Arithmetic

## Overview

Study machine-level integer arithmetic, overflow, sign extension, zero extension, and the relationship between arithmetic instructions and C integer behavior.

- **Type:** C test harness plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 2 (§2.2–2.3) and chapter 3 (§3.5).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Explain modular arithmetic for fixed-width unsigned integers.
- Distinguish signed overflow from unsigned wraparound in C.
- Explain sign extension and zero extension.
- Predict the result of basic arithmetic and logical operations.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Implement 64-bit addition and subtraction functions in AMD64 GAS and ARM64 GAS.
2. Implement bitwise AND, OR, XOR, and NOT functions.
3. Implement logical and arithmetic right shifts where appropriate.
4. Write tests that compare assembly results with a C reference implementation.
5. Implement a function that reports whether a signed 64-bit addition overflows, and one that reports whether an unsigned 64-bit addition carries, using the processor flags.
6. Implement 32-bit addition that returns a 64-bit result in two variants: zero-extended and sign-extended. Explain what happens to the upper 32 bits of the destination register on each architecture.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=02-integer-arithmetic` (AMD64) and `make test ARCH=arm64 A=02-integer-arithmetic` (ARM64).

## Test requirements

- Include zero, positive, negative, maximum, and minimum values.
- Define the valid shift-count range (0–63 for 64-bit values) and test its smallest and largest counts. In C, a shift by 64 or more is undefined behavior, and a right shift of a negative signed value is implementation-defined (arithmetic with GCC), so state what your reference implementation assumes.
- Do not rely on undefined C behavior as the expected result.
- Include the overflow boundaries: `INT64_MAX + 1`, `INT64_MIN - 1`, and `UINT64_MAX + 1`.
- Compute reference results with unsigned arithmetic or `__builtin_add_overflow`, not with overflowing signed C expressions.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. Which flags or condition codes are affected by arithmetic instructions?
2. How does a 32-bit register write behave on AMD64?
3. How do AArch64 W-register operations affect the corresponding X register?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=02-integer-arithmetic`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=02-integer-arithmetic`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

CS:APP chapter 2 (§2.2–2.3), chapter 3 (§3.5), and the relevant CS24 lectures; record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
