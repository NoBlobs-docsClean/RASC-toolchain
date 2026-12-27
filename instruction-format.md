# 2. Instruction format

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Level of this chapter: *tested*, except where stated.

## 2.1 Notation

An instruction is a sequence of bytes. Its leading part, the **head**, is read as a little-endian integer: the byte at the
lowest address supplies bits 7 to 0, the next byte bits 15 to 8, and so on.

`H[7:4]` denotes bits 7 to 4 of the head. A hexadecimal number written for the head is the integer, so the head `0x1500` is
stored as the bytes `00 15`.

The low bits of the first byte determine the length of the head:

| `H[3:0]` | `H[4]` | Head | Class |
| --- | --- | --- | --- |
| `1111` | any | 3 bytes | vector ([chapter 4](vector-instructions.md)) |
| `1110` | 1 | 1 byte | `br`, `bsr` |
| any other combination | | 2 bytes | scalar ([chapter 3](scalar-instructions.md)) |

After the head may come, always in this order:

1. an immediate extension or a fixed-size immediate;
2. a tail byte (some vector instructions only);
3. a branch extension (scalar branches and `lpc` only).

No instruction has all three.

## 2.2 Register fields

Register fields are 4 bits wide and hold the register number. If a field does not allow a number, a head containing that
number is *not* that instruction: it is another instruction or it is undefined. Each table states the allowed range.

## 2.3 Extensible immediates

Scalar immediates are held in a field of 3, 4 or 6 bits. The four highest codes do not represent a value: they announce that
the value follows the head, in 1, 2, 3 or 4 bytes.

| Field width | Value held directly | 1 byte follows | 2 bytes | 3 bytes | 4 bytes |
| --- | --- | --- | --- | --- | --- |
| 3 | 0 to 3 | 4 | 5 | 6 | 7 |
| 4 | 0 to 11 | 12 | 13 | 14 | 15 |
| 6 | 0 to 59 | 60 | 61 | 62 | 63 |

- Extension bytes are little-endian and **zero-extended** to 32 bits. A small negative number needs all 4 bytes, unless
  another instruction can express it.
- Some fields have a **scale** of 2 or 4: a value held *directly* is multiplied by it. A value in extension bytes is **never**
  scaled.
- An encoder should choose the shortest form that holds the value as an unsigned number.

Example with `ld` (4-bit field, scale 4):

| Offset | Bytes of `ld r1, [r2, #offset]` | Reason |
| --- | --- | --- |
| 44 | `b1 21` | 44 = 11 × 4, held directly |
| 48 | `c1 21 30` | 12 is an extension code; 48 is stored unscaled |
| 3 | `c1 21 03` | not a multiple of 4 |

## 2.4 Branch targets

Targets are expressed in one of three ways.

**Distance held in the field.** Used by 5-bit and 7-bit fields. The distance is in bytes, from the *first byte of the
instruction* to the target:

| Field width | Distance | Direct range | Extension codes |
| --- | --- | --- | --- |
| 5 | field − 29 | −29 to 0 | 30, 31 |
| 7 | field − 32 | −32 to +93 | 126, 127 |

**Number of instructions to skip.** Used by 3-bit fields. Codes 0 to 5 mean that 1 to 6 whole instructions after the branch
are skipped. Anything that computes this field needs to know where each instruction begins. Every instruction counts as one,
whatever its length. Codes 6 and 7 announce an extension.

**Distance in extension bytes.** Available to every branch. The distance is a **signed** little-endian number, counted from
the *first byte of the branch extension* to the target:

| Field width | 1 byte | 2 bytes | 3 bytes | 4 bytes |
| --- | --- | --- | --- | --- |
| 2 | 0 | 1 | 2 | 3 |
| 3 | 6 | 7 | | |
| 5 | 30 | 31 | | |
| 7 | 126 | 127 | | |

The 2-bit field has no direct form, so `br`, `bsr` and `lpc` always carry an extension. An existing decoder
accepts their 4-byte form, but no test made the matching assembler produce it. Avoid generating it.

Worked example: `bteq r1, #256, target`, where `target` is the address of the instruction itself.

| Bytes | Meaning |
| --- | --- |
| `d8 1d` | head: rd = 1, 2-byte immediate, 1-byte target |
| `00 01` | immediate 256 |
| `fc` | −4: the extension lies 4 bytes after the target |

## 2.5 Fixed-size immediates

Vector instructions have immediates of exactly 1 or 2 bytes, chosen by the form and not by an escape code. They are unsigned
and little-endian.

## 2.6 Reserved bits and undefined encodings

- Bits marked *ignored* have no known effect. Write them as 0 and accept any value when disassembling.
- Of the 2-byte heads, 6,296 correspond to no known instruction. Their effect is *unknown*. A disassembler should print them
  as data and advance in a way that lets it resynchronise.
- After the register limits are applied, no two instructions share an encoding. Decoding does not depend on the order in which
  candidates are tried.

## 2.7 The machine-readable table

[data/instructions.json](data/instructions.json) lists every form. Keys of an entry:

| Key | Meaning |
| --- | --- |
| `mnemonic`, `form`, `group` | name, operand pattern, and a grouping used only by this specification |
| `syntax` | assembly syntax; words other than the mnemonic are operand names |
| `head_bytes` | length of the head |
| `mask`, `value` | the form matches when `head AND mask = value` and all register limits hold |
| `requires` | additional condition between register numbers, if any |
| `fields` | operands in the head: `name`, `lsb` (lowest bit), `bits` (width), `kind` |
| `immediate_bytes` | size of a fixed immediate named `imm` |
| `tail` | `mask`, `value` and `fields` of the tail byte, if any |

Field kinds:

| Kind | Interpretation |
| --- | --- |
| `gpr` | general register, at most `max` |
| `vreg` | vector register |
| `uimm` | plain unsigned number |
| `uimm-ext` | extensible immediate with `scale` (2.3) |
| `pcrel-ext` | distance = field + `bias`, or an extension (2.4) |
| `skip-ext` | instructions to skip − 1, or an extension (2.4) |
| `size-ext` | extension of (field + 1) bytes (2.4) |
