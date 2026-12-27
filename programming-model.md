# 1. Programming model

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

## 1.1 Summary

RASC is a 32-bit little-endian processor for deeply embedded use.

| Property | Value | Level |
| --- | --- | --- |
| General registers | 16, 32 bits each | tested |
| Instruction length | 2 to 8 bytes, any byte alignment | tested |
| Typical operation | two operands; the first is source and destination | tested |
| Conditional branch | compares and branches in one instruction | tested |
| Condition flags | none, except a carry used for wide arithmetic | tested |
| Memory operands | base register plus unsigned constant | tested |
| Integer multiply | 32 × 32 → low 32 bits | tested |
| Integer divide, floating point | no such instruction is known | tested |
| Vector unit | 16 registers of 8 × 16 bits | recorded |
| Memory management unit | none known | assumed |
| Delay slots | none | tested |

## 1.2 General registers

| Number | Other name | Fixed by the hardware |
| --- | --- | --- |
| r0 to r13 | | no special role |
| r14 | `lr` | receives the return address of a call; last register of every push or pop |
| r15 | `sp` | stack pointer of push, pop and the stack adjustment instructions |

The software roles of the other registers are in [calling-convention.md](calling-convention.md).

**r15 is not a general operand.** In most instructions the value 15 in a register field selects a different instruction.
`sp` can be used only as follows (*tested*):

| Use | Instructions |
| --- | --- |
| source or destination | `mov`, `movh`, `movw` between registers |
| destination | `mov` and `movn` of a constant, `lpc` |
| base address | all loads and stores, scalar and vector |
| add or subtract a constant | `add sp, #n`, `sub sp, #n` |
| compared with zero | `beq sp, target`, `bne sp, target` |
| second comparison operand | `blt`, `ble`, `blo`, `bls` |

Therefore `add r1, sp` and `add sp, r1` do not exist. To form the address of a local variable, copy `sp` and then add. To
change `sp` by a variable amount, compute in another register and copy the result back.

Scalar operands of vector arithmetic are more limited still: only r0 to r13.

## 1.3 Other scalar state

| Name | Access | Level | Description |
| --- | --- | --- | --- |
| program counter | none | tested | the name `pc` is reserved in assembly, but no instruction takes it |
| carry | implicit | tested | one bit linking `add` to `adc` and `sub` to `sbc` |
| `sr` | `mfsr`, `mtsr` | tested | status register; the meaning of its bits is *unknown* |
| `c0`, `c1`, … | `mfcr`, `mtcr` | tested | control registers; names exist for 0 to 25 |

Three control registers have a second name: `c0` is `vbr`, `c1` is `epc`, `c2` is `far`. From the names they are *assumed*
to be the exception vector base, the interrupted program counter and the address of a faulting access.

### Carry

An `add` immediately followed by an `adc` adds two 64-bit numbers. A `sub` immediately followed by an `sbc` subtracts them.
Two things are *unknown*: whether a subtraction leaves a borrow or its complement in the bit, and which other instructions
modify it. Software must therefore keep each pair adjacent and must not mix the two kinds.

## 1.4 Memory

- Byte addressed, little-endian, for data and for instructions (*tested*).
- Accesses of 8, 16 and 32 bits. The two narrow loads clear the upper bits of the register. No load extends the sign
  (*tested*).
- Assume that a 16-bit access needs an even address and a 32-bit access an address divisible by 4. What an unaligned access
  does is *unknown*; toolchains must not generate one for ordinary C code.
- There is no indexed, absolute or PC-relative load. The address must be in a register; `lpc` obtains the address of nearby
  data. Only the vector loads and stores can update their base register.
- Instructions may start at any byte address. Functions need no alignment.
- Whether there are caches, and what they need after code is written to memory, is *unknown*.

## 1.5 Vector registers

`v0` to `v15` hold 128 bits each, seen as eight 16-bit lanes numbered 0 to 7. Which end of a vector in memory corresponds
to lane 0 is *unknown*. See [vector-instructions.md](vector-instructions.md).

## 1.6 Exceptions and interrupts

The instruction set has a return-from-exception (`rte`), a wait (`wait`) and a pair of instructions, `clri` and `seti`, that
are *assumed* to disable and enable interrupts. The entry sequence, the vector table layout, the state saved by the hardware
and the reset address are *unknown*. A compiler does not need any of these instructions. An assembler must support them.

Until it is known whether an interrupt handler uses the current stack, software must keep no live data below `sp`.
