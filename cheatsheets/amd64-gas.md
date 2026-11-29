# AMD64 GNU Assembler (GAS) Cheatsheet

A compact reference for the AMD64 assignments in this repository. This page uses **AT&T syntax**, which is the default syntax used by GNU `as` on x86-64.

## Basic conventions

- Register names have a `%` prefix: `%rax`, `%rbx`, `%rdi`.
- Immediate values have a `$` prefix: `$42`.
- Source comes before destination: `movq %rax, %rbx`.
- Memory operands use `displacement(base,index,scale)`.
- Instruction suffixes commonly indicate operand width: `b` = 8-bit, `w` = 16-bit, `l` = 32-bit, `q` = 64-bit.

## Common registers

| Register | Typical role |
|---|---|
| `%rax` | Return value; arithmetic |
| `%rbx` | Callee-saved general-purpose register |
| `%rcx` | General-purpose; fourth argument is not passed here under the SysV ABI |
| `%rdx` | General-purpose; third argument |
| `%rsi` | Second integer/pointer argument |
| `%rdi` | First integer/pointer argument |
| `%rbp` | Optional frame pointer |
| `%rsp` | Stack pointer |
| `%r8`–`%r9` | Fifth and sixth integer/pointer arguments |
| `%r10`–`%r11` | Caller-saved temporaries |
| `%r12`–`%r15` | Callee-saved registers |

Subregisters include `%eax` (low 32 bits of `%rax`), `%ax` (low 16 bits), and `%al` (low 8 bits). Writing a 32-bit register zeroes the upper 32 bits of the corresponding 64-bit register.

## Data movement

| Instruction | Meaning |
|---|---|
| `movq src, dst` | Copy 64 bits |
| `movl src, dst` | Copy 32 bits |
| `movzbq src, dst` | Zero-extend byte to 64 bits |
| `movsbq src, dst` | Sign-extend byte to 64 bits |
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

## Function calls and returns

```asm
call function_name
ret
```

Under the System V AMD64 ABI, the first six integer or pointer arguments are passed in `%rdi`, `%rsi`, `%rdx`, `%rcx`, `%r8`, and `%r9`. An integer or pointer return value is normally placed in `%rax`.

Callee-saved registers: `%rbx`, `%rbp`, `%r12`–`%r15`. A function that changes these must restore their original values before returning. The stack must be aligned as required by the ABI at call boundaries; see the ABI reference.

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
| `.align n` | Align according to target assembler semantics; check GAS documentation |

## Minimal function example

```asm
    .text
    .globl add_two
    .type add_two, @function
add_two:
    leaq (%rdi,%rsi), %rax
    ret
    .size add_two, .-add_two
```

This function returns the sum of two 64-bit integer arguments.

## Build example

```bash
gcc -g -Wall -Wextra -o test test.c add_two.S
```

## Important

This is a quick reference, not a complete ISA manual. Confirm instruction availability, operand forms, flag behavior, and ABI rules in the official documentation linked from [AMD64 References](../reference/amd64.md).
