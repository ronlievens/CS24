# AMD64 GNU Assembler (GAS) Cheatsheet

A compact reference for the AMD64 assignments in this repository. This page uses **AT&T syntax**, which is the default syntax used by GNU `as` on x86-64.

## Basic conventions

- Register names have a `%` prefix: `%rax`, `%rbx`, `%rdi`.
- Immediate values have a `$` prefix: `$42`.
- Source comes before destination: `movq %rax, %rbx`.
- Memory operands use `displacement(base,index,scale)`.
- Comments start with `#` (or use `//` and `/* */`).
- Instruction suffixes commonly indicate operand width: `b` = 8-bit, `w` = 16-bit, `l` = 32-bit, `q` = 64-bit.

## Common registers

| Register | Typical role |
|---|---|
| `%rax` | Return value; arithmetic |
| `%rbx` | Callee-saved general-purpose register |
| `%rcx` | Fourth integer/pointer argument |
| `%rdx` | General-purpose; third argument |
| `%rsi` | Second integer/pointer argument |
| `%rdi` | First integer/pointer argument |
| `%rbp` | Optional frame pointer |
| `%rsp` | Stack pointer |
| `%r8`–`%r9` | Fifth and sixth integer/pointer arguments |
| `%r10`–`%r11` | Caller-saved temporaries |
| `%r12`–`%r15` | Callee-saved registers |

Caller-saved (a call may clobber them): `%rax`, `%rcx`, `%rdx`, `%rsi`, `%rdi`, `%r8`–`%r11`. Callee-saved: `%rbx`, `%rbp`, `%r12`–`%r15`.

Subregisters include `%eax` (low 32 bits of `%rax`), `%ax` (low 16 bits), and `%al` (low 8 bits). Writing a 32-bit register zeroes the upper 32 bits of the corresponding 64-bit register; writing a 16-bit or 8-bit register does not.

## Data movement

| Instruction | Meaning |
|---|---|
| `movq src, dst` | Copy 64 bits |
| `movl src, dst` | Copy 32 bits |
| `movzbq src, dst` | Zero-extend byte to 64 bits |
| `movsbq src, dst` | Sign-extend byte to 64 bits |
| `movslq src, dst` | Sign-extend 32 bits to 64 bits |
| `movabsq $imm64, dst` | Load a full 64-bit immediate |
| `leaq address, dst` | Calculate effective address; does not load memory |
| `pushq src` | Push 64-bit value |
| `popq dst` | Pop 64-bit value |

Examples:

```asm
movq $10, %rax
movq %rax, %rbx
movq (%rdi), %rax       # Load 8 bytes from the address in rdi
movq %rax, 8(%rdi)      # Store 8 bytes at rdi + 8
leaq 16(%rdi,%rcx,8), %rax
```

## Integer arithmetic and logic

| Instruction | Meaning |
|---|---|
| `addq src, dst` | `dst = dst + src` |
| `subq src, dst` | `dst = dst - src` |
| `imulq src, dst` | Signed multiply; low 64 bits in destination |
| `incq dst` / `decq dst` | Increment / decrement |
| `negq dst` | Two's-complement negation |
| `andq src, dst` | Bitwise AND |
| `orq src, dst` | Bitwise OR |
| `xorq src, dst` | Bitwise XOR |
| `notq dst` | Bitwise complement |
| `shlq n, dst` | Logical left shift |
| `shrq n, dst` | Logical right shift |
| `sarq n, dst` | Arithmetic right shift |
| `testq src, dst` | Set flags from `dst & src`; result is discarded |

The shift count `n` is an immediate (`$3`) or `%cl`. For 64-bit operands the count is taken modulo 64.

Division: `cqto` sign-extends `%rax` into `%rdx:%rax`; `idivq src` then divides `%rdx:%rax` by `src` (quotient in `%rax`, remainder in `%rdx`). For unsigned division, zero `%rdx` and use `divq`.

## Comparisons and branches

`cmpq src, dst` sets flags as if computing `dst - src`; it does not store the result.

| Instruction | Condition |
|---|---|
| `jmp label` | Unconditional jump |
| `je label` / `jz label` | Equal / zero |
| `jne label` / `jnz label` | Not equal / not zero |
| `jl label` | Signed less than |
| `jle label` | Signed less than or equal |
| `jg label` | Signed greater than |
| `jge label` | Signed greater than or equal |
| `jb label` | Unsigned below |
| `jbe label` | Unsigned below or equal |
| `ja label` | Unsigned above |
| `jae label` | Unsigned above or equal |

Use signed branches (`jl`, `jg`, etc.) for signed values and unsigned branches (`jb`, `ja`, etc.) for unsigned values.

Flags: ZF (zero), SF (sign), CF (carry; after `cmp`/`sub` it means *borrow*, so unsigned `dst < src`), OF (signed overflow). `jc`/`jnc` and `jo`/`jno` test CF and OF directly. `setcc` and `cmovcc` use the same condition codes (`sete %al`, `cmovl %rsi, %rax`).

## Function calls and returns

```asm
call function_name
ret
```

Under the System V AMD64 ABI, the first six integer or pointer arguments are passed in `%rdi`, `%rsi`, `%rdx`, `%rcx`, `%r8`, and `%r9`. An integer or pointer return value is normally placed in `%rax`.

Callee-saved registers: `%rbx`, `%rbp`, `%r12`–`%r15`. A function that changes these must restore their original values before returning.

Stack: `%rsp` must be 16-byte aligned at the `call` instruction, so at function entry `%rsp + 8` is a multiple of 16 (the return address takes 8 bytes). Arguments beyond the sixth are passed on the stack; the first one is at `8(%rsp)` on entry. Leaf functions may use the 128-byte red zone below `%rsp`. See the ABI reference for the full rules.

## System calls (Linux)

The `syscall` instruction enters the kernel. The system-call number goes in `%rax`; arguments go in `%rdi`, `%rsi`, `%rdx`, `%r10`, `%r8`, `%r9` (note `%r10`, not `%rcx`). The result comes back in `%rax`; a value between -4095 and -1 is `-errno`. The instruction clobbers `%rcx` and `%r11`. Look up the numbers yourself (see `man 2 syscall` and the kernel headers; this is part of assignment 08).

## GAS directives

| Directive | Purpose |
|---|---|
| `.text` | Start code section |
| `.data` | Start initialized data section |
| `.bss` | Start zero-initialized data section |
| `.globl name` | Export a symbol |
| `.type name, @function` | Mark a symbol as a function |
| `.size name, .-name` | Set symbol size |
| `.byte` / `.word` | Emit 1 / 2 bytes |
| `.long` / `.quad` | Emit 4 / 8 bytes |
| `.zero n` | Reserve/emit `n` zero bytes |
| `.asciz "text"` | Emit a null-terminated string |
| `.balign n` | Align to a multiple of `n` bytes |
| `.p2align n` | Align to a multiple of 2ⁿ bytes |
| `.section .note.GNU-stack,"",@progbits` | Mark the stack as non-executable; put it at the end of every source file |

Avoid plain `.align`: its meaning differs per architecture (bytes on x86-64, a power of two on AArch64). `.balign` and `.p2align` mean the same everywhere.

## Minimal function example

```asm
    .text
    .globl add_two
    .type add_two, @function
add_two:
    leaq (%rdi,%rsi), %rax
    ret
    .size add_two, .-add_two

    .section .note.GNU-stack,"",@progbits
```

This function returns the sum of two 64-bit integer arguments. Without the last line, binutils 2.39 and newer warn that the stack becomes executable.

## Build example

```bash
gcc -g -Wall -Wextra -o test test.c add_two.S
```

## Important

This is a quick reference, not a complete ISA manual. Confirm instruction availability, operand forms, flag behavior, and ABI rules in the official documentation linked from [AMD64 References](../reference/amd64.md).
