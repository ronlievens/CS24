# Assignment 11: Concurrency

## Overview

Introduce concurrent execution, shared state, race conditions, synchronization, and the challenges of reasoning about interleavings.

- **Type:** C program; compiler-output inspection only.
- **Textbook:** CS:APP (3rd edition), chapter 12.
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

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
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Write a C program with multiple threads that update a shared counter.
2. Observe the result with and without synchronization.
3. Use a mutex to protect the critical section.
4. Optionally inspect compiler-generated atomic operations for AMD64 and ARM64 (for example for `__atomic_fetch_add`). On AMD64 look for `lock`-prefixed instructions; on ARM64 look for `ldxr`/`stxr` loops or `ldadd`, depending on `-march`.

## Environment requirements

- Write the program in C (`src/`) with POSIX threads and build it natively (for example `gcc -g -Wall -Wextra -pthread -o counter src/counter.c`).
- Run it natively. ThreadSanitizer is not reliable under qemu-user.
- For the optional atomic-operations task, compile for each architecture (`-S` or `objdump -d`); you do not need to run the ARM64 build.

## Test requirements

- Use POSIX threads where available.
- Do not assume a particular thread interleaving.
- Run the program repeatedly and explain why one successful run does not prove correctness.
- Use ThreadSanitizer (`-fsanitize=thread`) on a native build.

## Deliverables

- The C program with an unsynchronized and a mutex-protected version of the counter (`src/`).
- The results of repeated runs of both versions, and the ThreadSanitizer output, in `NOTES.md`.
- Optional: notes on the compiler-generated atomic operations for both architectures.
- Short answers to the self-assessment questions.

## Self-assessment

1. What is a race condition?
2. Why is incrementing a shared variable not necessarily atomic?
3. What guarantees does a mutex provide?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] I observed lost updates in the unsynchronized version, or can explain why they did not appear on my system.
- [ ] The mutex-protected version is correct over repeated runs.
- [ ] ThreadSanitizer reports the race in the unsynchronized version.
- [ ] I can explain why one successful run does not prove correctness.
- [ ] I revised my self-assessment answers after finishing.

## References

Relevant CS24 concurrency lectures and CS:APP chapter 12; record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
