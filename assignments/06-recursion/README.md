# Assignment 06: Recursion

## Overview

Implement recursive algorithms and understand how each recursive call uses registers, return addresses, and stack space.

- **Type:** C test harness plus GAS on both architectures.
- **Textbook:** CS:APP (3rd edition), chapter 3 (§3.7.5).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Identify base cases and recursive cases.
- Trace recursive calls and returns.
- Explain why recursive calls require per-call state.
- Recognize stack growth and potential stack exhaustion.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Implement factorial recursively in AMD64 GAS and ARM64 GAS.
2. Implement a recursive sum from 1 through n.
3. Optionally implement a recursive greatest-common-divisor function.
4. Provide a C test harness for each implementation.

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

Put the C reference implementation, the test harness (exactly one `main`), shared headers, and test data in `common/`. From the repository root, build and run with `make test A=06-recursion` (AMD64) and `make test ARCH=arm64 A=06-recursion` (ARM64).

## Test requirements

- Test base cases, small inputs, and the largest safe input for your implementation.
- Define behavior for negative inputs where relevant.
- Avoid integer overflow in the chosen test range.
- For a 64-bit factorial, 20! is the largest result that fits in a signed 64-bit integer (21! overflows even an unsigned 64-bit integer).
- Ensure all modified callee-saved registers are restored.

## Deliverables

- AMD64 GAS source code (`amd64/`).
- ARM64 GAS source code (`arm64/`).
- A C reference implementation and test harness (`common/`).
- `NOTES.md` with the lecture mapping, build and run commands, test results for both architectures, self-assessment answers, and a comparison of the two implementations.

## Self-assessment

1. What information must survive across a recursive call?
2. How does each architecture preserve its return address?
3. How does recursion compare with an iterative implementation?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The AMD64 implementation builds and passes the tests (`make test A=06-recursion`).
- [ ] The ARM64 implementation builds and passes the tests (`make test ARCH=arm64 A=06-recursion`).
- [ ] I tested boundary cases.
- [ ] I documented ABI-sensitive behavior.
- [ ] I revised my self-assessment answers after finishing the code.
- [ ] I compared the two architectures.

## References

Relevant CS24 recursion lectures and CS:APP chapter 3 (§3.7.5); record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
