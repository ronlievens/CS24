# Assignment 10: Virtual Memory

## Overview

Understand virtual addresses, address translation, pages, page tables, permissions, and the role of virtual memory in process isolation.

- **Type:** C program and observation; no assembly.
- **Textbook:** CS:APP (3rd edition), chapter 9 (§9.1–9.8).
- **Lecture mapping:** Record the matching YouTube lecture number, title, and timestamps in `NOTES.md` (copy [`../NOTES-TEMPLATE.md`](../NOTES-TEMPLATE.md)) before starting. The playlist is the primary guide; this assignment is an original supplementary exercise.

## Learning objectives

- Distinguish virtual addresses from physical addresses.
- Explain pages and page offsets.
- Describe the purpose of page tables and the TLB.
- Explain basic memory protection and page faults.

## Prerequisites

- Basic C programming.
- Familiarity with binary and hexadecimal notation.
- Linux command-line basics.
- The relevant lecture material.
- The architecture cheatsheets in [`../../cheatsheets/`](../../cheatsheets/).
- A working toolchain (`make doctor` reports no missing tools).

## Tasks

1. Use a C program to print addresses of stack, heap, and global variables.
2. Inspect process memory mappings using documented Linux interfaces (for example `/proc/self/maps` or `pmap`).
3. Use a debugger to inspect addresses and memory contents (for example `info proc mappings` in GDB).
4. Write a short report explaining virtual address layout and page permissions on the test system.

## Environment requirements

- Write the program in C (`src/`) and build it natively (for example `gcc -g -Wall -Wextra -o layout src/layout.c`).
- Run it natively. Do not use qemu-user for this assignment: the emulated process does not show the machine's real address-space layout.
- Run experiments in a disposable environment (see the toolchain notes).

## Test requirements

- Do not assume fixed virtual addresses across runs.
- Do not deliberately access arbitrary unmapped addresses outside a controlled, disposable test.
- Record operating system and architecture details, including the page size (`getconf PAGESIZE`). It is 4 KiB on typical AMD64 Linux, but ARM64 kernels may use 4, 16, or 64 KiB pages.
- Treat observed address layouts as implementation examples, not universal rules.

## Deliverables

- The C program (`src/`).
- The collected output of the memory mappings you inspected, as text in `NOTES.md`.
- A short report on the virtual address layout and page permissions of the test system.
- Short answers to the self-assessment questions.

## Self-assessment

1. Why does each process have a virtual address space?
2. What information is stored in a page-table entry?
3. What is the role of the TLB?

## Completion checklist

- [ ] I watched and noted the relevant lecture(s) in `NOTES.md`.
- [ ] I made a first attempt at the self-assessment questions before coding.
- [ ] The program builds and prints the addresses of stack, heap, and global data.
- [ ] I inspected the process mappings and the page permissions.
- [ ] I recorded the operating system, architecture, and page size.
- [ ] I did not assume fixed addresses across runs.
- [ ] I revised my self-assessment answers after finishing.

## References

Relevant CS24 virtual-memory lectures and CS:APP chapter 9 (§9.1–9.8); record the lecture mapping in `NOTES.md`.

See also:

- [AMD64 references](../../reference/amd64.md)
- [ARM64 references](../../reference/arm64.md)
- [GNU toolchain notes](../../reference/gnu-toolchain.md)
- [Bibliography](../../resources/bibliography.md)
