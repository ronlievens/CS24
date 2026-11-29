# Assignment 01: Data Representation

## Overview

Explore how information is represented as bits and bytes, including integer ranges, signed representations, byte order, and basic bit manipulation.

- **Type:** C test harness plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 2 (§2.1–2.2).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a small C test program that prints the byte representation of selected integer values. Include a negative signed value and the same bit pattern as an unsigned value, to see that the bytes are identical.
2. Implement an AMD64 GAS function that extracts a selected byte from a 64-bit value.
3. Implement the same function in ARM64 GAS.
4. Implement a function that tests whether a selected bit is set, in both AMD64 GAS and ARM64 GAS.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=01-data-representation` (AMD64) and `make test ARCH=arm64 A=01-data-representation` (ARM64).

## Test requirements

- Test zero, all-one bits, the highest bit, and values with only one bit set.
- Test byte indices at the lowest and highest valid positions.
- Document whether each operation treats its input as signed or unsigned.
- Define and document the behavior for out-of-range byte and bit indices (for example masked, or return zero), and test it.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. Why does the same bit pattern have different signed and unsigned interpretations?
2. What is endianness, and where does it matter?
3. How do the AMD64 and ARM64 implementations express shifts and masks?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=01-data-representation`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=01-data-representation`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

CS:APP chapter 2 (§2.1–2.2) and the relevant CS24 lectures; record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
