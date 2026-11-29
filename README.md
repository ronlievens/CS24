# CS24 – Computer Systems Self-Study

An independent study repository for learning computer systems through lectures, reading, and practical programming assignments.

## Course resources

- **Primary course material:** [CS24 YouTube lecture playlist](https://www.youtube.com/playlist?list=PL3swII2vlVoXiqUBV524pKEsP1iBN4UBU)
- **Course website:** [Introduction to Computing Systems (Fall 2020)](https://com.puter.systems/20fa/)
- **Reference textbook:** Randal E. Bryant and David R. O'Hallaron, [Computer Systems: A Programmer's Perspective*, 3rd Edition](https://github.com/Sorosliu1029/Books/blob/master/Computer%20Systems%20A%20Programmers%20Perspective%20(3rd).pdf)

The lecture playlist is the primary guide for topic order. The course website and textbook are supporting references. Before starting an assignment, check the corresponding lecture and record the lecture number/title in your study notes.

> This is an independent set of original study exercises. It is not an official CS24 course, and it does not reproduce official assignments or solutions.

## Technical requirements

- Linux is the target operating system.
- Use **GNU Assembler (GAS)** for assembly source.
- AMD64 means the x86-64 architecture.
- ARM64 means AArch64.
- Use the GNU toolchain and the Linux System V AMD64 ABI or AArch64 procedure-call standard as applicable.
- Unless an assignment explicitly says otherwise, implement each assembly exercise for both architectures.
- C may be used as a test harness where an assignment requests it; assembly implementations must remain GAS.

## Repository layout

```text
.
├── README.md
├── cheatsheets/
│   ├── amd64-gas.md
│   └── arm64-gas.md
├── assignments/
│   ├── 01-data-representation/
│   ├── 02-integer-arithmetic/
│   ├── 03-assembly-basics/
│   ├── 04-control-flow/
│   ├── 05-procedures-and-stack/
│   ├── 06-recursion/
│   ├── 07-memory-management/
│   ├── 08-processes-and-system-calls/
│   ├── 09-cache-and-memory-hierarchy/
│   ├── 10-virtual-memory/
│   └── 11-concurrency/
├── reference/
│   ├── amd64.md
│   ├── arm64.md
│   └── gnu-toolchain.md
└── resources/
    └── bibliography.md
```

## Suggested workflow

1. Watch the relevant lecture.
2. Read the matching textbook section, if applicable.
3. Complete the conceptual questions before writing code.
4. Implement and test the AMD64 version.
5. Implement and test the ARM64 version.
6. Compare the two implementations and explain the architectural differences.
7. Save build commands, test output, and a short reflection.

## Assignment completion checklist

An assignment is complete when:

- [ ] The conceptual questions have been answered.
- [ ] The AMD64 implementation assembles, links, and passes its tests.
- [ ] The ARM64 implementation assembles, links, and passes its tests.
- [ ] Edge cases have been tested.
- [ ] The calling convention and register usage are documented where relevant.
- [ ] The comparison questions have been answered.

## Build and test

See [GNU Toolchain Notes](reference/gnu-toolchain.md) for suggested compiler, assembler, debugger, and emulator commands.

## Architecture quick references

- [AMD64 GAS Cheatsheet](cheatsheets/amd64-gas.md)
- [ARM64 GAS Cheatsheet](cheatsheets/arm64-gas.md)
- [AMD64 References](reference/amd64.md)
- [ARM64 References](reference/arm64.md)

## Progress tracker

| Assignment | Topic | Status |
|---|---|---|
| 01 | Data representation | Not started |
| 02 | Integer arithmetic | Not started |
| 03 | Assembly basics | Not started |
| 04 | Control flow | Not started |
| 05 | Procedures and stack | Not started |
| 06 | Recursion | Not started |
| 07 | Memory management | Not started |
| 08 | Processes and system calls | Not started |
| 09 | Cache and memory hierarchy | Not started |
| 10 | Virtual memory | Not started |
| 11 | Concurrency | Not started |

Update this table as you progress. The topic list is a working study roadmap; the exact sequence should be checked against the lecture playlist.
