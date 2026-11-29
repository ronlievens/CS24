# Assignment 06: Recursion

## Overview

Implement recursive algorithms and understand how each recursive call uses registers, return addresses, and stack space.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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

## Tasks

1. Implement factorial recursively in AMD64 GAS and ARM64 GAS.
2. Implement a recursive sum from 1 through n.
3. Optionally implement a recursive greatest-common-divisor function.
4. Provide a C test harness for each implementation.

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

- Test base cases, small inputs, and the largest safe input for your implementation.
- Define behavior for negative inputs where relevant.
- Avoid integer overflow in the chosen test range.
- Ensure all modified callee-saved registers are restored.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. What information must survive across a recursive call?
2. How does each architecture preserve its return address?
3. How does recursion compare with an iterative implementation?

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

Relevant CS24 recursion lectures and CS:APP chapter 3; verify the lecture mapping.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
