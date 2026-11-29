# ARM64 (AArch64) GNU Assembler (GAS) Cheatsheet

A compact reference for the ARM64 assignments in this repository. Examples use GNU `as` syntax for AArch64.

## Basic conventions

- General-purpose registers are named `x0`–`x30` for 64-bit values.
- `w0`–`w30` refer to the low 32 bits of the same registers.
- `sp` is the stack pointer; `xzr` / `wzr` read as zero and discard writes.
- Most instructions place the destination first: `add x0, x1, x2`.
- Memory is accessed explicitly with load/store instructions.

## Common registers

| Register | Typical role |
|---|---|
| `x0`–`x7` | First eight integer/pointer arguments; return value in `x0` |
| `x8` | Indirect result location / platform use |
| `x9`–`x15` | Caller-saved temporaries |
| `x16`–`x17` | Intra-procedure-call temporaries |
| `x19`–`x28` | Callee-saved registers |
| `x29` | Frame pointer (when used) |
| `x30` | Link register; return address |
| `sp` | Stack pointer |
| `xzr` / `wzr` | Zero register |

The AArch64 procedure-call standard defines the exact register preservation and stack rules. See [ARM64 References](../reference/arm64.md).

## Data movement

| Instruction | Meaning |
|---|---|
| `mov x0, x1` | Move/copy register value (assembler alias) |
| `mov x0, #42` | Load an encodable immediate (or use `movz`/`movk`) |
| `ldr x0, [x1]` | Load 64 bits from memory |
| `str x0, [x1]` | Store 64 bits to memory |
| `ldrb w0, [x1]` | Load byte, zero-extend |
| `ldrsb x0, [x1]` | Load byte, sign-extend to 64 bits |
| `adr x0, label` | Get PC-relative address of a nearby symbol |
| `adrp x0, label` | Get page address of a symbol; commonly paired with `:lo12:` |
| `stp x29, x30, [sp, #-16]!` | Store register pair and pre-decrement stack |
| `ldp x29, x30, [sp], #16` | Load register pair and post-increment stack |

## Integer arithmetic and logic

| Instruction | Meaning |
|---|---|
| `add x0, x1, x2` | `x0 = x1 + x2` |
| `sub x0, x1, x2` | `x0 = x1 - x2` |
| `mul x0, x1, x2` | Low 64 bits of product |
| `madd x0, x1, x2, x3` | `x0 = x1*x2 + x3` |
| `and x0, x1, x2` | Bitwise AND |
| `orr x0, x1, x2` | Bitwise OR |
| `eor x0, x1, x2` | Bitwise XOR |
| `mvn x0, x1` | Bitwise NOT |
| `lsl x0, x1, #n` | Logical left shift |
| `lsr x0, x1, #n` | Logical right shift |
| `asr x0, x1, #n` | Arithmetic right shift |

## Comparisons and branches

`cmp xN, xM` is an alias for a flag-setting subtraction. It updates condition flags without keeping the arithmetic result.

| Instruction | Condition |
|---|---|
| `b label` | Unconditional branch |
| `b.eq label` | Equal |
| `b.ne label` | Not equal |
| `b.lt label` | Signed less than |
| `b.le label` | Signed less than or equal |
| `b.gt label` | Signed greater than |
| `b.ge label` | Signed greater than or equal |
| `b.lo label` | Unsigned lower |
| `b.ls label` | Unsigned lower or same |
| `b.hi label` | Unsigned higher |
| `b.hs label` | Unsigned higher or same |
| `cbz x0, label` | Branch if register is zero |
| `cbnz x0, label` | Branch if register is nonzero |

Use signed or unsigned conditions according to the data type.

## Function calls and returns

```asm
bl function_name     // call; saves return address in x30
ret                  // return using x30 by default
```

Under the AArch64 procedure-call standard, the first eight integer or pointer arguments are passed in `x0`–`x7`. An integer or pointer return value is normally placed in `x0`.

A function that makes another call must preserve its return address if it needs to return to its own caller. Preserve callee-saved registers when modifying them. The stack pointer must satisfy the ABI's alignment requirements.

## GAS directives

| Directive | Purpose |
|---|---|
| `.text` | Start code section |
| `.data` | Start initialized data section |
| `.bss` | Start zero-initialized data section |
| `.global name` | Export a symbol |
| `.type name, %function` | Mark a symbol as a function |
| `.size name, .-name` | Set symbol size |
| `.byte` / `.hword` | Emit 1 / 2 bytes |
| `.word` / `.xword` | Emit 4 / 8 bytes |
| `.zero n` | Emit `n` zero bytes |
| `.asciz "text"` | Emit a null-terminated string |
| `.align n` | Align according to GAS target semantics; check documentation |

## Minimal function example

```asm
    .text
    .global add_two
    .type add_two, %function
add_two:
    add x0, x0, x1
    ret
    .size add_two, .-add_two
```

This function returns the sum of two 64-bit integer arguments.

## Build example

On an ARM64 Linux machine:

```bash
gcc -g -Wall -Wextra -o test test.c add_two.S
```

For cross-compilation from AMD64 Linux, install an AArch64 GNU cross-toolchain and use:

```bash
aarch64-linux-gnu-gcc -g -Wall -Wextra -o test test.c add_two.S
```

## Important

This is a quick reference, not a complete ISA manual. Confirm instruction encodings, immediate constraints, condition flags, and ABI rules in the official documentation linked from [ARM64 References](../reference/arm64.md).
