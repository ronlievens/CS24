# Assignment 09: Cache and Memory Hierarchy

## Overview

Understand why memory is hierarchical and how locality affects program performance.

**Lecture mapping:** Add the matching YouTube lecture number, title, and timestamps before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Explain temporal and spatial locality.
- Describe cache lines, hits, and misses.
- Explain the difference between latency and bandwidth.
- Recognize how access patterns affect performance.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).

## Tasks

1. Write a C benchmark that traverses a large array sequentially and with a configurable stride.
2. Measure multiple runs and report the methodology.
3. Inspect compiler output to understand whether the loop was optimized.
4. Optionally write an assembly traversal for AMD64 and ARM64 and compare it with the C version.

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

- Use arrays larger than the last-level cache when practical.
- Warm up the benchmark and repeat measurements.
- Report machine, compiler, flags, and array sizes.
- Do not claim a performance difference without repeatable measurements.

## Deliverables

- AMD64 GAS source code.
- ARM64 GAS source code.
- A C test harness where appropriate.
- Build and run instructions.
- Test results for both architectures.
- Short answers to the self-assessment questions.
- A comparison of the two implementations.

## Self-assessment

1. Why is sequential access often cache-friendly?
2. What changes when the stride increases?
3. Why can benchmark results vary between runs?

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

Relevant CS24 cache/memory lectures and CS:APP chapter 6; verify exact coverage.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
