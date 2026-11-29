# Assignment 11: Concurrency

## Overview

Introduce concurrent execution, shared state, race conditions, synchronization, and the challenges of reasoning about interleavings.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Distinguish concurrency from parallelism.
- Explain a data race and a critical section.
- Describe the purpose of mutexes and atomic operations.
- Explain why unsynchronized shared updates can lose data.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Write a C program with multiple threads that update a shared counter.
2. Observe the result with and without synchronization.
3. Use a mutex to protect the critical section.
4. Optionally inspect compiler-generated atomic operations for AMD64 and ARM64.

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

- Use POSIX threads where available.
- Do not assume a particular thread interleaving.
- Run the program repeatedly and explain why one successful run does not prove correctness.
- Use ThreadSanitizer where supported.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. What is a race condition?
2. Why is incrementing a shared variable not necessarily atomic?
3. What guarantees does a mutex provide?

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

Relevant CS24 concurrency lectures and CS:APP chapter 12; verify exact coverage.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
