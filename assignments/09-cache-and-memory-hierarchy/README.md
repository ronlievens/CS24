# Assignment 09: Cache and Memory Hierarchy

## Overview

Understand why memory is hierarchical and how locality affects program performance.

- **Type:** C benchmark; GAS traversal optional.
- **Textbook:** CS:APP (3rd edition), chapter 6.
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a C benchmark that traverses a large array sequentially and with a configurable stride.
2. Measure multiple runs and report the methodology.
3. Inspect compiler output to understand whether the loop was optimized.
4. Optionally write an assembly traversal for AMD64 and ARM64 and compare it with the C version.

## Environment requirements

- Write the benchmark in C (`src/`) and build it with optimization (for example `gcc -O2 -g -Wall -Wextra -o bench src/bench.c`). Also look at the unoptimized or `-S` output to compare.
- Run benchmarks natively on the machine you report. Do not run them under qemu-user, which does not model caches.
- If you write the optional assembly traversal, follow the AMD64 and ARM64 requirements of the earlier assignments (sources in `amd64/` and `arm64/`, the ABI, and the GNU-stack note).

## Test requirements

- Use arrays larger than the last-level cache when practical.
- Warm up the benchmark and repeat measurements.
- Time with `clock_gettime(CLOCK_MONOTONIC)` and report the minimum or median of several runs.
- Make sure the measured loop is not optimized away: check the compiler output and consume the result (for example by printing it).
- Report machine (including cache sizes, for example from `lscpu`), compiler, flags, and array sizes.
- Do not claim a performance difference without repeatable measurements.

## Deliverables

- The C benchmark source (`src/`).
- The measurement methodology and results, including machine and compiler details, in `NOTES.md`.
- An analysis of the compiler output for the benchmark loop.
- Optional: GAS traversals for AMD64 and ARM64 with a comparison against the C version.
- Short answers to the self-assessment questions.

## Self-assessment

1. Why is sequential access often cache-friendly?
2. What changes when the stride increases?
3. Why can benchmark results vary between runs?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The benchmark builds and runs.
- [ ] I measured repeatedly and recorded the methodology and machine details.
- [ ] I inspected the compiler output for the measured loop.
- [ ] My conclusions are supported by repeatable measurements.
- [ ] I revised my self-assessment answers after finishing.
- [ ] Optional: I compared an assembly traversal with the C version on both architectures.

## References

Relevant CS24 cache and memory lectures and CS:APP chapter 6; record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
