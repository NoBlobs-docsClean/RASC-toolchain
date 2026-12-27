# 9. Compiler guide

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

This chapter relates the facts of the previous chapters to GCC's published interface, described in the "Machine Descriptions" and
"Target Macros" chapters of the *GCC Internals* manual. Except where it repeats a requirement from another chapter, everything
here is **advice**. How the back end is organised is **free**.

## 9.1 Values that follow from the architecture and the ABI

| Topic | Setting |
| --- | --- |
| Bytes, words and bits | little-endian |
| Word and pointer | 32 bits |
| `PARM_BOUNDARY`, `STACK_BOUNDARY`, `BIGGEST_ALIGNMENT` | 32 |
| `FUNCTION_BOUNDARY` | 8 |
| `STRICT_ALIGNMENT` | 1 |
| `PCC_BITFIELD_TYPE_MATTERS` | 1 |
| `DEFAULT_SIGNED_CHAR` | 0 |
| `WCHAR_TYPE`, `SIZE_TYPE` | `short unsigned int`, `long unsigned int` |
| `LOAD_EXTEND_OP` | zero-extend, for 8 and 16 bits |
| `REG_PARM_STACK_SPACE` | not defined |
| `TARGET_PROMOTE_FUNCTION_MODE` | must extend narrow arguments and return values to 32 bits, as 8.3 and 8.4 require |
| DWARF return column | 14 |

Macros that existing source code may test: `__rasc__` and `__RASC__`, both defined as 1.

## 9.2 Registers

Register classes, their names and the allocation order are **free**. These facts bear on them.

**Numbers that each operand accepts** (*tested*):

| Instructions | Operand | Numbers |
| --- | --- | --- |
| arithmetic, logic, shifts, extensions | rd, rn | 0–14 |
| `mov`, `movh`, `movw` between registers | rd, rn | 0–15 |
| `mov`, `movn` of a constant; `lpc` | rd | 0–15 |
| scalar loads and stores | data | 0–14 |
| | base | 0–15 |
| compare with a constant and branch; count down | rd | 0–14 |
| compare with zero and branch | rd | 0–15 |
| equality of two registers and branch | rd, rn | 0–14 |
| order of two registers and branch | rd | 0–14 |
| | rn | 0–15 |
| `jmp`, `jsr` through a register; system instructions | rd | 0–14 |
| vector operations | scalar source | 0–13 |
| vector loads and stores | base | 0–15 |
| `vmov` from a lane | rd | 0–15 |
| `vlrot`, `vrot` with a count in a register | ro | 0–15 |

**What saving registers costs.** `push rN-r14` has 2 bytes for every N, and transfers 15 − N words:

| First register | Words | Bytes of stack |
| --- | --- | --- |
| r14 | 1 | 4 |
| r13 | 2 | 8 |
| r10 | 5 | 20 |
| r5 | 10 | 40 |

A register in the middle of the list is transferred whether or not the function uses it. So the cost depends on the lowest preserved
register in use, and not on how many are used.

**64-bit values.** The calling convention fixes their place only in arguments and results, with the low half in the lower register
([section 8.3](calling-convention.md#83-arguments)). No instruction works on a register pair, so elsewhere the placement is **free**.

## 9.3 Addresses and constants

- The only addressing mode is base plus constant. The size of the offset follows from
  [section 2.3](instruction-format.md#23-extensible-immediates):

  | Offset | Extra bytes |
  | --- | --- |
  | multiple of the access size that fits the field | 0 |
  | other, up to 255, 65535, 2²⁴ − 1 | 1, 2, 3 |
  | larger, or negative | 4 |

- The address of a symbol comes from `mov rd, #symbol`, which the assembler turns into `lpc`, with a reach of ±8 MiB. An offset can be
  part of the symbol expression.
- `lpc` makes code position-independent as long as the distance between code and data does not change. There is no other support for
  PIC.

Cheapest way to load a constant c:

| c | Instruction | Bytes |
| --- | --- | --- |
| 0 to 11 | `mov` | 2 |
| −12 to −1 | `movn` | 2 |
| up to 255, 65535, 2²⁴ − 1 | `mov` | 3, 4, 5 |
| NOT c up to 255, 65535, 2²⁴ − 1 | `movn` | 3, 4, 5 |
| other | `mov` | 6 |

## 9.4 Selecting instructions

How the machine description is divided into patterns is **free**. This section lists what follows from the effects in
[chapter 3](scalar-instructions.md).

**Different ways to compute the same value.** x is a register and c a constant. n(c) is the number of extension bytes that c needs: 0 up
to 11, 1 up to 255, 2 up to 65535, 3 up to 2²⁴ − 1, and 4 above, with c read as unsigned. The lengths are *tested*.

| Value | Instructions | Bytes |
| --- | --- | --- |
| x + c | `add` with c, or `sub` with −c | 2 + n(c), or 2 + n(−c) |
| x − c | `sub` with c, or `add` with −c | 2 + n(c), or 2 + n(−c) |
| c − x | `rsb` with c | 2 + n(c) |
| −x | `rsb` with 0 | 2 |
| NOT x | `not`, or `xor` with 0xffffffff | 2, or 6 |
| x AND c | `and` with c, or `andn` with NOT c | 2 + n(c), or 2 + n(NOT c) |
| x AND 0xff | `zextb`, or `and` | 2, or 3 |
| x AND 0xffff | `zexth`, or `and` | 2, or 4 |
| x OR c, x XOR c | `or`, `xor` | 2 + n(c) |
| x × 2, x × 4 | `movh`, `movw`, with any destination; or `lsl`, in place | 2 |
| x × 2ᵏ | `lsl` with k | 2 up to k = 11, then 3 |
| low 8 or 16 bits of x, sign-extended | `sextb`, `sexth` | 2 |

Except for `mov`, `movh`, `movw`, `lpc` and loads, the result replaces the first operand. To keep x, copy it first with a 2-byte `mov`.

**Values of 64 bits**, made of a low and a high half:

| Operation | How |
| --- | --- |
| add, subtract | `add` on the low halves, then `adc` on the high halves; `sub`, then `sbc` |
| AND, OR, XOR, NOT | each half by itself |
| shift left by k, 1 to 31 | high ← (high << k) OR (low >> (32 − k)); low ← low << k |
| shift left by k, 32 to 63 | high ← low << (k − 32); low ← 0 |
| shift right | the mirror image; an arithmetic shift fills with copies of the sign |
| order | compare the high halves; if they are equal, compare the low halves as **unsigned** |
| multiply, divide | library call ([chapter 10](runtime-support.md)) |

The carry between the two halves is not a register that an instruction can name, and which instructions change it is *unknown*. Whatever
the description looks like, nothing may come between the two instructions ([section 1.3](programming-model.md#carry)).

**Comparisons and control flow**

- A conditional branch compares its own operands, which corresponds to GCC's `cbranch` patterns. There is no condition-code register to
  model.
- `bteq` and `btne` branch on (x AND c) without changing x.
- `dbne` subtracts 1 and branches while the result is not 0. This is what GCC's `doloop_end` describes.
- No instruction stores the result of a comparison in a register. It takes a branch, or arithmetic. A branch over a single
  instruction has 2 bytes when a constant, if there is one, fits in the field.
- Narrow loads already clear the upper bits. There is no sign-extending load.
- `switch` can use a chain of comparisons or a table of addresses. The instructions for a table exist: `lpc` for its address, `movw` to
  scale the index, `add`, `ld` and `jmp rd`. A table read with `ld` must be aligned to 4.
  [Section 7.1](linking.md#71-shortening-code-at-link-time) describes what link-time shortening can do to that alignment.
- Division and floating point need library calls.

## 9.5 Length of branches

The assembler picks the shortest branch. The compiler still has to guarantee that a *conditional* branch can reach its target, about
±32 KiB, unless the assembler can substitute a longer sequence (section 5.5). Doing it in the assembler is simpler and also covers
inline assembly.

If instruction lengths are described to GCC, use upper bounds: an operation with an unknown 32-bit immediate has 6 bytes, and a
comparison with an immediate and a branch has 8.

## 9.6 Function entry and exit

The layout of the frame, and the order in which it is built and released, are **free**. The calling convention fixes two places:

- **Outgoing stack arguments** start at `[sp]` at the moment of the call ([section 8.3](calling-convention.md#83-arguments)).
- **Anonymous arguments** of a variadic function must be contiguous. Those that came in registers therefore go directly below the `sp` that
  the function received ([section 8.5](calling-convention.md#85-variadic-functions)), and nothing else can use that place.

The same place suits an argument that is split between registers and stack, when the function needs its address.

**Instructions available**, with the effects of [section 3.4](scalar-instructions.md#34-stack):

| Instruction | Bytes | Note |
| --- | --- | --- |
| `push rN-r14` | 2 | always includes r14 |
| `pop rN-r14` | 2 | r14 then holds the return address again |
| `popr rN-r14` | 2 | replaces `pop` and `rts`, which have 4 bytes together |
| `add sp, #n`, `sub sp, #n` | 2 up to 236 | 3 up to 255, 4 up to 65535 |
| `mov rd, sp`, `mov sp, rn` | 2 | for a frame of variable size |

After `popr`, `sp` is just above the registers it restored, and no instruction of the function can change it any more. So `popr` is
correct only if that is the value the caller expects. A function that has something above its saved registers, such as the anonymous
arguments, has to release it after a `pop` and then use `rts`.

A function that calls nothing and uses only r0 to r4 needs neither `push` nor a frame.

**Call frame information.** On entry, the canonical frame address (CFA) is r15 + 0. If `push rN-r14` is the first instruction, then after it:

- the CFA is r15 + 4 × (15 − N);
- register k is saved at CFA − 4 × (15 − k), for every k from N to 14.

For example, after `push r5-r14` the CFA is r15 + 40, r5 is at CFA − 40, and r14 is at CFA − 4. Every later change of `sp` has to be described
too, unless the CFA is computed from another register.

**Tail calls.** The last call of a function can become a jump if it needs no more stack argument space than the function itself
received, since that area belongs to the caller. All saved registers, r14 included, must be restored before the jump. A jump to a known
function is `br #name`. Write the `#`, as for any other symbol. For `jmp rN`, only r0 to r4 can still
hold the target after the restore, and only those that the call leaves free.

## 9.7 Nested functions

A trampoline has to load the static chain and jump, but every register that a call may destroy is occupied: r0 to r4 can hold
arguments and r14 holds the return address. The caller expects r5 to r13 to be preserved.

The solution is **free**, since it never crosses the boundary between compilers. The *GCC Internals* manual describes, under
`TARGET_STATIC_CHAIN`, how to pass the chain in memory. Whether the instruction cache needs attention after a trampoline is written is
*unknown*.

## 9.8 Inline assembly

These conventions are needed only to compile old sources that contain inline assembly. Otherwise they are **free**. Each was observed
by compiling small `asm` statements with an existing compiler (*tested*):

| Item | Meaning |
| --- | --- |
| constraint `a` | r0 to r14 |
| constraint `b` | r0 to r13 |
| constraint `I` | constant whose top 8 bits are all 1 |
| constraints `J`, `K` | the constants 1 and 2 |
| modifiers `%L`, `%H` | low and high word of a 64-bit operand |
| modifiers `%n`, `%N` | negated and complemented constant |
| modifiers `%x`, `%d` | constant in hexadecimal and in decimal |
| memory operand | printed **without** brackets, as in `r2, #4`; the template supplies them: `ld %0, [%1]` |

## 9.9 Costs

How long instructions take is *unknown*. Code size is the only cost that can be computed exactly. Measure on hardware before giving any
operation a cost based on time.

## 9.10 Vectors

Leave vector instructions to the assembler until their behaviour is known. If intrinsics are offered later, note that scalar operands
have to be in r0 to r13.
