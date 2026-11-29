# Assignment 05: Procedures and Stack

## Overview

Understand function calls, return addresses, argument passing, caller-saved and callee-saved registers, stack frames, and ABI requirements.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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

## Tasks

1. Write a two-argument function callable from C on both architectures.
2. Write a function that calls another assembly function.
3. Save and restore any callee-saved registers that your implementation modifies.
4. Draw the stack layout for a function that saves registers and allocates local storage.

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

- Follow the System V AMD64 ABI and AAPCS64.
- Maintain required stack alignment at call boundaries.
- Preserve the return address when an AArch64 function makes a nested call.
- Test functions with enough arguments to exercise stack-passed arguments if included.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. Which registers carry the first integer arguments on each architecture?
2. Why must some registers be preserved?
3. What can go wrong when stack alignment is incorrect?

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

Relevant CS24 procedure/stack lectures, CS:APP chapter 3, System V AMD64 ABI, and AAPCS64.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
