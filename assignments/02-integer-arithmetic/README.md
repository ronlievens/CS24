# Assignment 02: Integer Arithmetic

## Overview

Study machine-level integer arithmetic, overflow, sign extension, zero extension, and the relationship between arithmetic instructions and C integer behavior.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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

## Tasks

1. Implement 64-bit addition and subtraction functions in AMD64 GAS and ARM64 GAS.
2. Implement bitwise AND, OR, XOR, and NOT functions.
3. Implement logical and arithmetic right shifts where appropriate.
4. Write tests that compare assembly results with a C reference implementation.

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

- Include zero, positive, negative, maximum, and minimum values.
- Test shifts by 0 and by the largest valid shift count.
- Do not rely on undefined C behavior as the expected result.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. Which flags or condition codes are affected by arithmetic instructions?
2. How does a 32-bit register write behave on AMD64?
3. How do AArch64 W-register operations affect the corresponding X register?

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

CS:APP chapter 2 and relevant CS24 lectures; confirm the exact lecture mapping against the playlist.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
