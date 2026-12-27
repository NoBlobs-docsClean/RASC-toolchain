# 3. Scalar instructions

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Encodings: *tested*. Behaviour: *tested* with compiled programs on a model of this chapter, except for the instructions
listed in 3.9.

Notation: `rd` and `rn` are registers. `imm` is a 32-bit value from an extensible immediate. `←` is assignment. Arithmetic is
modulo 2³². In the tables, "0–14" is the range of register numbers that a field allows.

## 3.1 Map of the first byte

In increasing order of `H[3:0]`:

| `H[3:0]` | Instructions | Section |
| --- | --- | --- |
| `xx00` | compare with immediate and branch; count down and branch | 3.6 |
| `xx01` | loads and stores | 3.3 |
| `x010` | order comparison of two registers and branch | 3.6 |
| `0011` | arithmetic with an immediate; stack adjustment; `lpc` | 3.5, 3.4, 3.2 |
| `0110` | compare with zero and branch | 3.6 |
| `0111` | moves | 3.2 |
| `1011` | arithmetic between registers; unary; indirect jumps; system | 3.5, 3.7, 3.8 |
| `1110` | if `H[4]` = 0: equality of two registers and branch, push and pop; if `H[4]` = 1: `br`, `bsr` | 3.6, 3.4, 3.7 |
| `1111` | vector instructions | [chapter 4](vector-instructions.md) |

## 3.2 Moves

Heads with `H[3:0]` = `0111`:

| `H[7:4]` | Instruction | `H[15:12]` | `H[11:8]` | Effect |
| --- | --- | --- | --- | --- |
| `0000` | `mov rd, rn` | rd 0–15 | rn 0–15 | rd ← rn |
| `0010` | `mov rd, #imm` | rd 0–15 | imm, 4 bits | rd ← imm |
| `0100` | `movh rd, rn` | rd 0–15 | rn 0–15 | rd ← rn × 2 |
| `1000` | `movw rd, rn` | rd 0–15 | rn 0–15 | rd ← rn × 4 |
| `1010` | `movn rd, #imm` | rd 0–15 | imm, 4 bits | rd ← NOT imm |

`movn` is the short way to load small negative numbers: −1 is `movn rd, #0`, in 2 bytes.

`lpc rd, target`: rd ← address of target.

| Bits | Contents |
| --- | --- |
| `H[15:12]` | `1111` |
| `H[11:8]` | rd 0–15 |
| `H[7:6]` | size of the branch extension, minus 1 |
| `H[5]` | ignored |
| `H[4:0]` | `10011` |

## 3.3 Loads and stores

The address is rn + imm, modulo 2³². `H[15:12]` = rn 0–15. `H[11:8]` = rd 0–14. `H[2]` = 0 for a load, 1 for a store.

| Instruction | `H[7:0]` | Immediate field | Scale | Direct offsets | Effect |
| --- | --- | --- | --- | --- | --- |
| `ld` / `st` | `iiii 0s01` | `H[7:4]` | 4 | 0, 4, … 44 | 32 bits |
| `ldh` / `sth` | `iii0 1s01` | `H[7:5]` | 2 | 0, 2, 4, 6 | 16 bits; the load zero-extends |
| `ldb` / `stb` | `iii1 1s01` | `H[7:5]` | 1 | 0 to 3 | 8 bits; the load zero-extends |

(`s` = store bit, `i` = immediate field.) A negative offset can be expressed only as a 4-byte extension that wraps around.

## 3.4 Stack

| Instruction | Head | Effect |
| --- | --- | --- |
| `push rN-r14` | `0xF04E` + N × 256 | sp ← sp − 4 × (15 − N); store rN … r14 at sp, sp + 4, … |
| `pop rN-r14` | `0xF00E` + N × 256 | load rN … r14 from sp, sp + 4, …; sp ← sp + 4 × (15 − N) |
| `popr rN-r14` | `0xF08E` + N × 256 | as `pop`, then jump to r14 |

N is 0 to 14. The list always runs without gaps up to r14. The lowest-numbered register is at the lowest address.

| Instruction | `H[15:12]` | `H[11:6]` | `H[5:0]` | Effect |
| --- | --- | --- | --- | --- |
| `add sp, #imm` | `1111` | imm, 6 bits, scale 4 | `000011` | sp ← sp + imm |
| `sub sp, #imm` | `1111` | imm, 6 bits, scale 4 | `100011` | sp ← sp − imm |

Direct values: multiples of 4 from 0 to 236.

## 3.5 Arithmetic, logic and shifts

`H[7:4]` selects the operation. `H[3:0]` selects the second operand: `0011` for an immediate, `1011` for a register.

| `H[7:4]` | Name | Effect | Immediate form |
| --- | --- | --- | --- |
| `0000` | `add` | rd ← rd + x; sets carry | yes |
| `0001` | `rsb` | rd ← x − rd | yes |
| `0010` | `sub` | rd ← rd − x; sets carry | yes |
| `0011` | `lsl` | rd ← rd shifted left by x | yes |
| `0100` | `adc` | rd ← rd + x + carry | yes |
| `0101` | `lsr` | rd ← rd shifted right by x, zeros enter | yes |
| `0110` | `sbc` | rd ← rd − x − borrow | yes |
| `0111` | `asr` | rd ← rd shifted right by x, copies of the sign enter | yes |
| `1000` | `and` | rd ← rd AND x | yes |
| `1001` | `mul` | rd ← low 32 bits of rd × x | **no** |
| `1010` | `or` | rd ← rd OR x | yes |
| `1100` | `xor` | rd ← rd XOR x | yes |
| `1110` | `andn` | rd ← rd AND NOT x | yes |

- `H[15:12]` = rd 0–14. `H[11:8]` = rn 0–14, or the 4-bit immediate field.
- Negation is `rsb rd, #0`.
- **Shift counts from 32 to 63** must give 0, or 32 copies of the sign for `asr`. Existing compiled code relies on this, and a
  model that takes the count modulo 32 fails. What happens from 64 up is *unknown*.
- There is no rotate.

One-operand instructions use a register-form head with `H[11:8]` = `1111`:

| `H[7:4]` | Name | Effect |
| --- | --- | --- |
| `0000` | `not` | rd ← NOT rd |
| `0010` | `rrx` | *assumed*: rotate right by one through the carry |
| `0100` | `sextb` | sign-extend the low 8 bits |
| `0110` | `zextb` | zero-extend the low 8 bits |
| `1000` | `sexth` | sign-extend the low 16 bits |
| `1010` | `zexth` | zero-extend the low 16 bits |

## 3.6 Conditional branches

**Register with immediate**: `H[1:0]` = `00`, `H[15:12]` = rd 0–14, `H[11:8]` = imm (4 bits), `H[7:5]` = target (3 bits).

| `H[4:2]` | Name | Branches when |
| --- | --- | --- |
| `000` | `beq` | rd = imm |
| `001` | `bne` | rd ≠ imm |
| `010` | `blt` | rd < imm, signed |
| `011` | `bge` | rd ≥ imm, signed |
| `100` | `blo` | rd < imm, unsigned |
| `101` | `bhs` | rd ≥ imm, unsigned |
| `110` | `bteq` | (rd AND imm) = 0 |
| `111` | `btne` | (rd AND imm) ≠ 0 |

**Order of two registers**: `H[2:0]` = `010`, `H[15:12]` = rd 0–14, `H[11:8]` = rn 0–15, `H[7:5]` = target (3 bits).

| `H[4:3]` | Name | Branches when |
| --- | --- | --- |
| `00` | `bls` | rd ≤ rn, unsigned |
| `01` | `blo` | rd < rn, unsigned |
| `10` | `ble` | rd ≤ rn, signed |
| `11` | `blt` | rd < rn, signed |

**Equality of two registers**: `H[4:0]` = `01110`, `H[15:12]` = rd 0–14, `H[11:8]` = rn 0–14, `H[7:5]` = target (3 bits). There is
no bit to tell `beq` from `bne`. The order of the register numbers does it:

- number of rd ≤ number of rn: `beq`;
- number of rd > number of rn: `bne`.

An encoder must swap the operands when needed. Comparing a register with itself can express only `beq`.

**Comparison with zero**: `H[3:0]` = `0110`, `H[15:12]` = rd 0–15, `H[11:5]` = target (7 bits). `H[4]` = 0 for `beq`, 1 for `bne`.

**Count down**: `H[15:12]` = `1111`, `H[11:8]` = rd 0–14, `H[7:3]` = target (5 bits), `H[2:0]` = `000` for `dbne`, `100` for `dbpl`.
Both subtract 1 from rd. `dbne` branches when the result is not 0. `dbpl` is *assumed* to branch when the result is not
negative.

Comparisons missing from these tables are obtained by swapping registers or adjusting the constant
([chapter 5](assembly-language.md)).

## 3.7 Jumps and calls

| Instruction | Head | Operand | Effect |
| --- | --- | --- | --- |
| `br target` | `H[7:6]` = extension size − 1, `H[5:0]` = `011110` | relative | jump |
| `bsr target` | `H[7:6]` = extension size − 1, `H[5:0]` = `111110` | relative | r14 ← address of the next instruction; jump |
| `jmp rd` | `0xF00B` + rd × 256 | rd 0–14 | jump to rd |
| `jmp #imm` | `0xF04B` + field × 256 | 4-bit extensible | jump to the absolute address |
| `jsr rd` | `0xF08B` + rd × 256 | rd 0–14 | r14 ← address of the next instruction; jump to the old rd |
| `jsr #imm` | `0xF0CB` + field × 256 | 4-bit extensible | the same, with a return address |

A function returns with `jmp r14`, also written `rts`.

## 3.8 System

| Instruction | Head | Effect |
| --- | --- | --- |
| `mfsr rd` | `0xF02B` + rd × 256 | rd ← sr |
| `mtsr rd` | `0xF06B` + rd × 256 | sr ← rd |
| `clri rd` | `0xF0AB` + rd × 256 | *assumed*: disables interrupts; role of rd *unknown* |
| `seti rd` | `0xF0EB` + rd × 256 | *assumed*: enables interrupts; role of rd *unknown* |
| `rte` | `0xFF0B` | *assumed*: returns from an exception |
| `wait` | `0xFF8B` | *assumed*: waits for an event |

rd is 0–14. Control registers are numbered by a 3-bit extensible immediate `n`:

| Instruction | `H[15:12]` | `H[11:8]` | `H[7:5]` | `H[4:0]` | Effect |
| --- | --- | --- | --- | --- | --- |
| `mtcr rd, #n` | `1111` | rd 0–14 | n | `11011` | control register n ← rd |
| `mfcr rd, #n` | rd 0–14 | `1111` | n | `11011` | rd ← control register n |

Numbers from 4 up need an extension byte.

## 3.9 Behaviour not confirmed by execution

`adc` and `sbc` with an immediate, `dbpl`, `rrx`, `jmp` and `jsr` to an absolute address, `mfsr`, `mtsr`, `mfcr`, `mtcr`, `clri`,
`seti`, `rte`, `wait`. Their encodings are tested, but their descriptions come from names and from related instructions.
