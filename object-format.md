# 6. Object format

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Level: *tested*, except where stated.

## 6.1 ELF header

| Field | Value |
| --- | --- |
| Class and data encoding | ELFCLASS32, ELFDATA2LSB |
| `e_machine` | **0xFEDE** (an unofficial number; the name used for it is `EM_RASC`) |
| `e_flags` | 0 |
| OS/ABI and ABI version | 0 |
| Relocation sections | `SHT_RELA`, with explicit addends |

The GNU configuration name of the target is `rasc-elf`.

Section names have their usual ELF meaning. `.rascstack` is special ([chapter 7](linking.md)).

There is no dynamic linking: no GOT, no PLT, no shared objects.

## 6.2 Relocations in use

S is the symbol value, A the addend, and P the address given by `r_offset`.

| Number | Name | Value stored | Size | Range check |
| --- | --- | --- | --- | --- |
| 0 | `R_RASC_NONE` | | | |
| 1 | `R_RASC_32` | S + A | 4 bytes | none |
| 3 | `R_RASC_16` | S + A | 2 bytes | mixed |
| 4 | `R_RASC_8` | S + A | 1 byte | mixed |
| 5 | `R_RASC_32_PCREL` | S + A − P | 4 bytes | none |
| 7 | `R_RASC_16_PCREL` | S + A − P | 2 bytes | signed |
| 8 | `R_RASC_8_PCREL` | S + A − P | 1 byte | signed |
| 20 | `R_RASC_PC7BY1` | S + A − P + 32 | bits 11 to 5 of a 2-byte head | unsigned |
| 21 | `R_RASC_PC5BY1` | S + A − P + 29 | bits 7 to 3 of a 2-byte head | unsigned |
| 28 | `R_RASC_LPC_24` | S + A − P | 3 bytes | signed |
| 29 | `R_RASC_LPC_16` | S + A − P | 2 bytes | signed |
| 30 | `R_RASC_BR_BSR_24` | S + A − P | 3 bytes | signed |
| 31 | `R_RASC_BR_BSR_16` | S + A − P | 2 bytes | signed |
| 32 | `R_RASC_GNU_VTINHERIT` | | | C++ garbage collection |
| 33 | `R_RASC_GNU_VTENTRY` | | | C++ garbage collection |

- P is the address of the **extension** for numbers 1 to 8 and 28 to 31, and the address of the **instruction** for 20 and 21.
- For 20 and 21, **the linker adds the 32 or 29**. The addend is the plain distance correction, without the bias.
- "Mixed" means that the value may be read as signed or unsigned: for n bits, accept −2ⁿ⁻¹ to 2ⁿ − 1. An earlier linker was
  slightly looser and accepted down to −2ⁿ.
- "Unsigned" is checked after adding the bias. For 20 and 21 the relocated field must also not become one of the two extension
  codes (126 and 127, or 30 and 31), because the instruction would then change its meaning. An earlier linker did not check this.
- Bits outside the field keep their value.

## 6.3 Which relocation to emit

| Place | Relocation |
| --- | --- |
| `.long`, `.short`, `.byte` with a symbol | 1, 3, 4 |
| `.long B - A`, `.short`, `.byte`, with A in the current section | 5, 7, 8, against B |
| 4-byte immediate extension | 1; for a label difference, 5 |
| 1-byte branch extension, any instruction | 8 |
| 2-byte extension of a conditional branch | 7 |
| 2- or 3-byte extension of `br`, `bsr` | 31, 30 |
| 2- or 3-byte extension of `lpc` | 29, 28 |
| compare with zero, count down, distance in the field | 20, 21 |
| skip-count form | **none exists**: the assembler must resolve it |

`br`, `bsr` and `lpc` have relocation numbers of their own so that the linker can tell which extensions it may shorten.

An assembler may resolve a reference itself when nothing the linker does can change the distance. If the linker may shorten code
between the two points, the relocation has to stay. **Existing objects keep a relocation for almost every branch and label
difference**, even within one section and in debug sections.

Before linking, the bytes of a relocated field **mean nothing**. They are usually zero, but an existing assembler sometimes leaves
arbitrary bytes there. A linker must overwrite them and never add them to the result. A new assembler should write zeros, so that its
output is reproducible.

## 6.4 Remaining numbers

Numbers 2, 6 and 9 to 27 are assigned, but the known assemblers never emit those not listed above. A new linker may reject them
(**free**). They must not be reused for something else. Those marked "tested" were applied by an existing linker with the
result described here. The names are those that existing tools print.

| Number | Name | Value stored | Field | Range check | Level |
| --- | --- | --- | --- | --- | --- |
| 2 | `R_RASC_24` | S + A | 3 bytes | mixed | tested |
| 6 | `R_RASC_24_PCREL` | S + A − P | 3 bytes | signed | tested |
| 9 | `R_RASC_IMM16_HIGH12` | (S + A) / 16 | bits 15 to 4 | mixed | tested |
| 10 | `R_RASC_IMM16_LOW3_POS5` | S + A | bits 7 to 5 | none | tested |
| 11 | `R_RASC_IMM16_LOW4_POS4` | S + A | bits 7 to 4 | none | tested |
| 12 | `R_RASC_IMM16_LOW4_POS8` | S + A | bits 11 to 8 | none | tested |
| 13 | `R_RASC_IMM16_LOW6_POS6` | S + A | bits 11 to 6 | none | tested |
| 14 | `R_RASC_IMM16BY2_LOW3_POS5` | (S + A) / 2 | bits 7 to 5 | none | tested |
| 15 | `R_RASC_IMM16BY2_LOW4_POS4` | (S + A) / 2 | bits 7 to 4 | none | tested |
| 16 | `R_RASC_IMM16BY4_LOW4_POS4` | (S + A) / 4 | bits 7 to 4 | none | tested |
| 17 | `R_RASC_IMM16BY4_LOW6_POS6` | (S + A) / 4 | bits 11 to 6 | none | tested |
| 18 | `R_RASC_PC11BY1` | S + A − P + 1023 | bits 15 to 5 | unsigned | tested |
| 19 | `R_RASC_PC9BY1` | S + A − P + 255 | bits 11 to 3 | unsigned | tested |
| 23 | `R_RASC_PC11BY2` | (S + A − P + 2046) / 2 | bits 15 to 5 | unsigned | tested |
| 24 | `R_RASC_PC9BY2` | (S + A − P + 510) / 2 | bits 11 to 3 | unsigned | tested |
| 25 | `R_RASC_PC7BY2` | (S + A − P + 64) / 2 | bits 11 to 5 | unsigned | tested |
| 26 | `R_RASC_PC5BY2` | (S + A − P + 58) / 2 | bits 7 to 3 | unsigned | tested |
| 22, 27 | `R_RASC_PC3BY1`, `R_RASC_PC3BY2` | an existing linker reports them as unsupported | | | tested |
| 34 to 37 | `R_RASC_RELATIVE`, `R_RASC_COPY`, `R_RASC_GLOB_DAT`, `R_RASC_JUMP_SLOT` | the names suggest dynamic linking (*assumed*), which does not exist here | | | names tested |

The fields lie in a 2-byte little-endian word. "None" means that the higher bits are dropped. New numbers should start at 64 or
above, to stay clear of old assignments.

## 6.5 Test data

[data/relocation-vectors.csv](data/relocation-vectors.csv) gives, for each case, the relocation number, P, S, A, the 4 bytes at P
before, and the 4 bytes after or the word `overflow`. Values in the two
regions where this chapter is stricter than an earlier linker are left out.

## 6.6 Debug information

DWARF register numbers are the register numbers, 0 to 15. In the call frame information:

| Item | Value |
| --- | --- |
| Return address column | 14 |
| Code alignment factor | 1 |
| Data alignment factor | −4 |
| Canonical frame address on function entry | r15 + 0 |
