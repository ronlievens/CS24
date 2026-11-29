# GNU Toolchain Notes

These notes describe a practical Linux workflow for building, inspecting, and debugging the assembly assignments.

## Required tools

Common tools:

- GCC
- GNU Binutils (`as`, `ld`, `objdump`, `readelf`, `nm`)
- GDB
- Make (optional)
- QEMU user-mode emulation (optional, for cross-architecture execution)

## AMD64 native build

Compile an assembly file together with a C test harness:

```bash
gcc -g -Wall -Wextra -o test test.c implementation.S
```

Run it:

```bash
./test
```

Inspect disassembly:

```bash
objdump -d -Mintel test
```

The disassembler uses Intel syntax here for readability. The source files remain GAS source and may use AT&T syntax.

## ARM64 native build

On an ARM64 Linux machine:

```bash
gcc -g -Wall -Wextra -o test test.c implementation.S
./test
```

Inspect disassembly:

```bash
objdump -d test
```

## ARM64 cross-compilation from AMD64 Linux

Install the distribution's AArch64 cross-compiler and binutils packages. Package names vary by distribution.

Compile:

```bash
aarch64-linux-gnu-gcc -g -Wall -Wextra -o test-arm64 test.c implementation.S
```

Inspect:

```bash
aarch64-linux-gnu-objdump -d test-arm64
aarch64-linux-gnu-readelf -h test-arm64
```

A cross-compiled executable cannot normally run directly on an AMD64 host. Use ARM64 hardware or a suitable emulator.

## QEMU user-mode example

If QEMU user-mode and the appropriate ARM64 runtime libraries are installed:

```bash
qemu-aarch64 -L /usr/aarch64-linux-gnu ./test-arm64
```

The `-L` path depends on the distribution and installation. Static linking is another option for suitable exercises, but should not be used automatically because it changes the build environment.

## Debugging

AMD64:

```bash
gdb ./test
```

ARM64 native:

```bash
gdb ./test
```

For cross-debugging, use the matching cross-GDB package, for example:

```bash
aarch64-linux-gnu-gdb ./test-arm64
```

Useful GDB commands:

```text
break main
run
stepi
nexti
info registers
x/16gx $rsp
disassemble
continue
quit
```

Register names and memory expressions differ by target.

## Source file conventions

- `.s` usually contains assembler source.
- `.S` is preprocessed by the C preprocessor before assembly.
- Prefer `.S` when using preprocessor definitions or conditional compilation.
- Use `.globl` / `.global`, `.type`, and `.size` to describe exported functions where appropriate.

## Build discipline

For every assignment:

1. Compile with debug information.
2. Enable compiler warnings for the C test harness.
3. Keep AMD64 and ARM64 build outputs separate.
4. Record the exact compiler command.
5. Test normal, boundary, and error cases.
6. Inspect the generated machine code when the assignment concerns instruction selection or calling conventions.

## Security and safety

Some later assignments may discuss memory corruption or process behavior. Keep experiments in disposable virtual machines or containers, use non-production data, and do not run unknown binaries with elevated privileges.
