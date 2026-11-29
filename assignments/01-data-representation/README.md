# Assignment 01: Data Representation

## Overview

Explore how information is represented as bits and bytes, including integer ranges, signed representations, byte order, and basic bit manipulation.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Convert between binary, hexadecimal, and decimal representations by hand.
- Explain unsigned and two's-complement signed integer ranges for 8-, 16-, 32-, and 64-bit values.
- Explain the difference between a value's bit pattern and its interpretation.
- Determine the byte order of a multi-byte value from a byte dump.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Write a small C test program that prints the byte representation of selected integer values.
2. Implement an AMD64 GAS function that extracts a selected byte from a 64-bit value.
3. Implement the same function in ARM64 GAS.
4. Implement a function that tests whether a selected bit is set.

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

- Test zero, all-one bits, the highest bit, and values with only one bit set.
- Test byte indices at the lowest and highest valid positions.
- Document whether each operation treats its input as signed or unsigned.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. Why does the same bit pattern have different signed and unsigned interpretations?
2. What is endianness, and where does it matter?
3. How do the AMD64 and ARM64 implementations express shifts and masks?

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

CS:APP chapters 2 and relevant CS24 lectures; confirm the exact lecture mapping against the playlist.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
