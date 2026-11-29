# GNU Toolchain Notes

These notes describe a practical Linux workflow for building, inspecting, and debugging the assembly assignments.

## Required tools

- GCC and GNU Binutils (`as`, `ld`, `objdump`, `readelf`, `nm`)
- GNU Make
- GDB
- For the other architecture on a mismatched host: an AArch64 (or x86-64) cross toolchain, QEMU user-mode emulation, and `gdb-multiarch`

On Debian or Ubuntu:

```bash
sudo apt install build-essential gdb make \
  gcc-aarch64-linux-gnu binutils-aarch64-linux-gnu qemu-user gdb-multiarch
```

Package names vary by distribution. On an ARM64 host, install `gcc-x86-64-linux-gnu` and `binutils-x86-64-linux-gnu` instead of the AArch64 packages to test AMD64 under emulation.

Check the setup with `make doctor` (host architecture) or `make doctor ARCH=arm64`.

## Building with make

From the repository root:

```bash
make test                      # every assignment, host architecture
make test ARCH=arm64           # ARM64: native on an ARM64 host, cross-compiled + qemu-user otherwise
make test A=04-control-flow    # one assignment
make clean
```

For each assignment, `make` compiles `common/*.c` together with `<arch>/*.S` into `build/<arch>/test` and runs it. The commands it prints are the ones to record in your notes. The sections below show the equivalent manual commands.

## AMD64 native build

Compile an assembly file together with a C test harness:

```bash
gcc -g -Wall -Wextra -o test test.c implementation.S
./test
```

Inspect disassembly:

```bash
objdump -d -Mintel test
```

The disassembler uses Intel syntax here for readability. The source files remain GAS source in AT&T syntax.

## Building in separate steps

The one-line command hides the assembler and linker. To see each stage (useful for assignment 03):

```bash
gcc -g -Wall -Wextra -c test.c -o test.o              # compile C
gcc -g -c implementation.S -o implementation.o        # preprocess + assemble
gcc -o test test.o implementation.o                   # link
nm implementation.o                                   # symbols: defined (T) and undefined (U)
readelf -S implementation.o                           # sections
objdump -d implementation.o                           # machine code before linking
```

A `.s` file (lowercase) can also be assembled directly with `as -g -o implementation.o implementation.s`. That skips the C preprocessor.

## ARM64 native build

On an ARM64 Linux machine:

```bash
gcc -g -Wall -Wextra -o test test.c implementation.S
./test
objdump -d test
```

## ARM64 cross-compilation from AMD64 Linux

Compile:

```bash
aarch64-linux-gnu-gcc -g -Wall -Wextra -o test-arm64 test.c implementation.S
```

Inspect:

```bash
aarch64-linux-gnu-objdump -d test-arm64
aarch64-linux-gnu-readelf -h test-arm64
```

A cross-compiled executable cannot run directly on an AMD64 host. Use ARM64 hardware or an emulator.

## QEMU user-mode

```bash
qemu-aarch64 -L /usr/aarch64-linux-gnu ./test-arm64
```

The `-L` path is where the ARM64 runtime libraries live; on Debian and Ubuntu it is installed with the cross compiler. Static linking (`-static`) is another option for suitable exercises, but do not use it automatically because it changes the build environment.

Useful QEMU options: `-strace` prints the guest's system calls (use it instead of `strace` for emulated programs) and `-g <port>` waits for a debugger (see below).

Emulation is for correctness testing only. Do not use it for benchmarks (assignment 09) or for inspecting address-space layout (assignment 10), and expect sanitizers (AddressSanitizer, ThreadSanitizer) to be unreliable or unsupported under qemu-user. Use native builds for those.

## Debugging

AMD64 and native ARM64:

```bash
gdb ./test
```

Cross-debugging ARM64 under QEMU:

```bash
qemu-aarch64 -L /usr/aarch64-linux-gnu -g 1234 ./test-arm64 &
gdb-multiarch ./test-arm64
(gdb) set sysroot /usr/aarch64-linux-gnu
(gdb) target remote :1234
```

Useful GDB commands:

```text
break main
run
stepi
nexti
info registers
x/16gx $rsp        (AMD64; use $sp on ARM64)
disassemble
continue
quit
```

Register names and memory expressions differ by target.

## Sanitizers

For the C harness on a native build:

```bash
gcc -g -Wall -Wextra -fsanitize=address,undefined -fno-omit-frame-pointer -o test test.c implementation.S
```

ThreadSanitizer (`-fsanitize=thread`) cannot be combined with AddressSanitizer. Sanitizers instrument compiler-generated code only. Memory accesses made by your assembly are not checked, so test boundaries explicitly (for example with canary values around a buffer).

## Source file conventions

- `.s` usually contains assembler source.
- `.S` is preprocessed by the C preprocessor before assembly. Use `.S` for the assignments.
- End every `.S` file with the non-executable-stack note: `.section .note.GNU-stack,"",@progbits` on AMD64 and `.section .note.GNU-stack,"",%progbits` on ARM64. Without it, binutils 2.39 and newer print "missing .note.GNU-stack section implies executable stack" at link time, and the resulting binary gets an executable stack.
- Use `.balign` or `.p2align` for alignment. Plain `.align` means bytes on x86-64 but a power of two on AArch64.
- Use `.globl` / `.global`, `.type`, and `.size` to describe exported functions.

## Build discipline

For every assignment:

1. Compile with debug information.
2. Enable compiler warnings for the C test harness.
3. Keep AMD64 and ARM64 build outputs separate (`make` uses `build/<arch>/`).
4. Record the exact compiler command.
5. Test normal, boundary, and error cases.
6. Inspect the generated machine code when the assignment concerns instruction selection or calling conventions.

## Security and safety

Some later assignments may discuss memory corruption or process behavior. Keep experiments in disposable virtual machines or containers, use non-production data, and do not run unknown binaries with elevated privileges.
