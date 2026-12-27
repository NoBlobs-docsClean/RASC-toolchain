# 8. Calling convention

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Level: *tested*. Code compiled by an earlier compiler was run on a model of the processor, and the registers and stack were
inspected at the moment of the call. [data/calling-convention-cases.csv](data/calling-convention-cases.csv) lists the cases.

Objects and libraries from an earlier compiler can be linked with new code only if this chapter is followed exactly.

## 8.1 C types

| Type | Size | Alignment |
| --- | --- | --- |
| `char` (**unsigned** by default) | 1 | 1 |
| `short` | 2 | 2 |
| `int`, `long`, pointers, enumerations | 4 | 4 |
| `long long` | 8 | **4** |
| `float` | 4 | 4 |
| `double`, `long double` | 8 | **4** |
| `size_t` (`unsigned long`) | 4 | 4 |
| `wchar_t` (`unsigned short`) | 2 | 2 |

- Nothing has a natural alignment greater than 4.
- A structure has the alignment of its most aligned member. Three `char` make a structure of size 3 and alignment 1.
- Bit-fields start at the least significant bit, and the declared type of a bit-field influences the alignment of the structure.
  This is GCC's `PCC_BITFIELD_TYPE_MATTERS` behaviour. `struct { int a:3; unsigned b:9; int c:25; }` has 8 bytes.
- Floating-point values use IEEE 754 formats.

## 8.2 Registers

| Register | Role | After a call |
| --- | --- | --- |
| r0 to r3 | arguments and return value | lost |
| r4 | fifth argument word | lost |
| r5 to r13 | variables | preserved |
| r14 | return address | lost |
| r15 | stack pointer | preserved |

The carry is lost. Nothing is known about preserving `sr` or the vector registers: treat the latter as lost, and let ordinary C code
leave both alone.

The choice of a frame pointer matters only inside one function, and is therefore **free**. Existing compiled code uses r13 when it needs
one (*tested*), and a debugger may expect that.

## 8.3 Arguments

Imagine the arguments written one after another as 32-bit words. Words 1 to 5 travel in r0 to r4. Word 6 and the following ones are
on the stack, at `[sp]`, `[sp + 4]` and so on, as seen at the first instruction of the called function.

- Each argument starts on a new word and takes size / 4 words, rounded up.
- No word is ever skipped for alignment: `f(int, long long)` uses r0 and then r1 with r2.
- A 64-bit value has its low half in the first word.
- An argument **can be split**: its first words in the last registers, the rest on the stack.
- Structures and unions of fixed size travel by value, as a copy of their memory. The unused bytes of the last word are undefined.
- The two halves of a `_Complex` value travel as two separate arguments, real part first.
- An object whose size is known only at run time travels as the address of a copy made by the caller.
- Integers narrower than 32 bits are extended to a full word **by the caller**: signed types with their sign, unsigned types with
  zeros.
- Earlier compilers extended such arguments **again in the called function**, and did not rely on the caller. A new compiler must
  extend in the caller. Extending again in the called function is the safe choice when objects are mixed.

The stack area for arguments belongs to the caller, which also releases it. The called function may overwrite it.

## 8.4 Return values

| Size of the value | Where |
| --- | --- |
| up to 16 bytes, of any type | r0, then r1, r2, r3, as an image of the memory |
| more than 16 bytes, or variable | in memory provided by the caller |

- For a return in memory, the caller passes the address as a hidden first argument in r0. All other arguments move one word.
- The caller must not assume that r0 still holds this address on return.
- Integers narrower than 32 bits are returned extended according to their type.
- In code of an earlier compiler, the caller extended signed narrow results once more but trusted unsigned ones. The called function
  must therefore always extend.

## 8.5 Variadic functions

The caller treats a variadic call like any other, after the default promotions of C.

`va_list` is a **plain pointer** to the next argument word. `va_arg` reads the value and advances by its size, rounded up to 4. It
applies no extra alignment for 64-bit values.

This works only if all anonymous arguments are contiguous in memory. The called function therefore has to store the anonymous
arguments that came in registers directly below those that came on the stack. For `f(int n, ...)`, it stores r1 to r4 in the 16
bytes below the `sp` it received.

## 8.6 Stack

The stack grows towards lower addresses. `sp` must be a multiple of 4 at all times, and `[sp]` is the lowest word in use. There is no
red zone and no reserved area for register arguments.

The layout of the rest of the frame is **free**. [Chapter 9](compiler-guide.md) has suggestions.

## 8.7 Calls and returns

| Situation | Instruction |
| --- | --- |
| known function | `bsr #name`, ±8 MiB |
| function pointer | `jsr rN` |
| return | `rts`, or `popr` together with restoring registers |

Functions may start at any address, so all bits of a function pointer are significant.

## 8.8 Worked example

```c
struct pair { int x, y; };
long long g(char a, short b, struct pair p, long long q, int r);
```

| Value | Words | Location |
| --- | --- | --- |
| a | 1 | r0, zero-extended |
| b | 2 | r1, sign-extended |
| p | 3, 4 | r2 = x, r3 = y |
| q | 5, 6 | r4 = low half, `[sp]` = high half |
| r | 7 | `[sp + 4]` |
| result | | r0 = low half, r1 = high half |
