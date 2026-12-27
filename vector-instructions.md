# 4. Vector instructions

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Encodings: *tested*. **Behaviour: *assumed* throughout.** No description of what these instructions compute has been found.
The "reading" columns below interpret the mnemonics and nothing more. An assembler and a disassembler can be written from this
chapter. A compiler must not generate these instructions until their behaviour has been measured.

## 4.1 Common layout

The head has 3 bytes:

| Bits | Name here | Contents |
| --- | --- | --- |
| `H[23:16]` | OP | operation |
| `H[15:12]` | T | operand |
| `H[11:8]` | M | operand |
| `H[7:4]` | L | operand |
| `H[3:0]` | | `1111` |

In every known instruction the lowest bit of OP is 0.

### The flexible operand

Most operations accept their last source in four ways. This chapter writes it as `src`. It always occupies T:

| `src` | OP | T | Extra bytes | Mnemonic |
| --- | --- | --- | --- | --- |
| vector register | value in the tables | register number | none | plain |
| scalar register r0–r13 | table value + 2 | register number | none | plain |
| constant 0 to 255 | table value + 2 | 14 | 1 | plain name + `b` |
| constant 0 to 65535 | table value + 2 | 15 | 2 | plain |

The assembler should turn the plain mnemonic into the `b` form when the constant fits in a byte. Writing the `b` form requires
a constant from 0 to 255. A scalar or constant is presumably copied to all lanes.

Example: `vadd v1, v2, #7` assembles like `vaddb v1, v2, #7`, that is OP = `42`, T = 14, M = 1, L = 2 → `2f e1 42 07`.

## 4.2 Three operands: `name vd, vn, src`

M = vd, L = vn, T = src.

| Name | OP | Reading |
| --- | --- | --- |
| `vadd` | `40` | add |
| `vadc` | `58` | add with carry |
| `vaddss` | `50` | add, signed saturation |
| `vadcss` | `44` | add with carry, signed saturation |
| `vaddus` | `48` | add, unsigned saturation |
| `vadcus` | `54` | add with carry, unsigned saturation |
| `vsub` | `C0` | subtract |
| `vsbc` | `D8` | subtract with borrow |
| `vsubss` | `D0` | subtract, signed saturation |
| `vsbcss` | `C4` | subtract with borrow, signed saturation |
| `vsubus` | `C8` | subtract, unsigned saturation |
| `vsbcus` | `D4` | subtract with borrow, unsigned saturation |
| `vmin` | `CC` | minimum, unsigned |
| `vmax` | `4C` | maximum, unsigned |
| `vmins` | `DC` | minimum, signed |
| `vmaxs` | `5C` | maximum, signed |
| `vadd1` | `2C` | add, plus one; purpose unknown |
| `vclip` | `08` | limit to a range; which one is unknown |
| `vand` | `20` | AND |
| `vor` | `30` | OR |
| `vxor` | `28` | exclusive OR |
| `vandn` | `38` | AND NOT |
| `vlsl` | `B0` | shift left |
| `vlsr` | `A0` | shift right, logical |
| `vasr` | `A8` | shift right, arithmetic |

## 4.3 Multiplication: `name vd, vn, src`

L = vd, M = vn, T = src. Note that the positions of vd and vn differ from 4.2.

| Name | OP | Reading |
| --- | --- | --- |
| `vmul` | `60` | multiply, low half |
| `vmac` | `70` | multiply and accumulate |
| `vmacss` | `68` | the same, signed saturation |
| `vmacus` | `78` | the same, unsigned saturation |

## 4.4 Selection: `name vd, vn, vm`

T = vd, L = vn, M = vm. Vector registers only.

| Name | OP | Reading |
| --- | --- | --- |
| `vsel0` | `A4` | choose elements from two vectors, pattern 0 |
| `vsel1` | `B4` | choose elements from two vectors, pattern 1 |
| `vsel2` | `AC` | choose elements from two vectors, pattern 2 |
| `vsel3` | `BC` | choose elements from two vectors, pattern 3 |

## 4.5 One source: `name vd, src`

L = vd, T = src. OP = `3C`, and M selects the operation.

| M | Name | Forms of `src` | Reading |
| --- | --- | --- | --- |
| `0` | `vneg` | all four | negate |
| `8` | `vnot` | all four | complement |
| `A` | `vmov` | all four | copy |
| `6` | `vsat` | all four | saturate, limits unknown |
| `4` | `vsext` | vector only | sign-extend bytes to lanes |
| `C` | `vzext` | vector only | zero-extend bytes to lanes |
| `E` | `vmir` | vector only | reverse the order of the lanes |

With OP = `3C`, M = `2` and L = `0`, T selects an instruction without operands:

| T | Name | Bytes | Reading |
| --- | --- | --- | --- |
| `0` | `vtrans` | `0f 02 3c` | transpose; which registers take part is unknown |
| `4` | `vsync` | `0f 42 3c` | synchronise with the vector unit |
| `8` | `vend` | `0f 82 3c` | end of vector work |

## 4.6 Comparison: `name vd, src, #count`

L = vd, T = src, M = count (0 to 15).

| Name | OP | Reading |
| --- | --- | --- |
| `vseq` | `04` | equal |
| `vsne` | `14` | not equal |
| `vsteq` | `0C` | perhaps: tested bits are zero |
| `vstne` | `1C` | perhaps: tested bits are not zero |
| `vslt` | `80` | less, signed |
| `vsle` | `90` | less or equal, signed |
| `vsgt` | `84` | greater, signed |
| `vsge` | `94` | greater or equal, signed |
| `vslo` | `88` | less, unsigned |
| `vsls` | `98` | less or equal, unsigned |
| `vshi` | `8C` | greater, unsigned |
| `vshs` | `9C` | greater or equal, unsigned |

`vsbm #mask, #count` has OP = `18`. L holds the upper 4 bits of an 8-bit lane mask, T the lower 4 bits, and M the count.

Reading: "vector skip". The instruction is *assumed* to disable, for the next `count` vector instructions, the lanes in which
the comparison holds (or that the mask names). The unit of `count`, the meaning of 0 and the polarity are *unknown*.

## 4.7 Single lanes

| Syntax | OP | T | M | L | Reading |
| --- | --- | --- | --- | --- | --- |
| `vrep vd, vn[i]` | `00` | vd | i (0 to 7) | vn | copy one lane to all |
| `vmov rd, vn[i]` | `00` | rd 0–15 | 8 + i | vn | copy one lane to a scalar register |
| `vmov vd[i], src` | `B8` | src | vd | 2 × i | write one lane; all four forms of src |

## 4.8 Loads and stores

`[rn]` uses the address as it is; `[rn++]` also advances rn by an *unknown* amount, presumably the size of the access.
M = rn 0–15.

Vector register: OP = `10`, T = vd.

| Name | L for `[rn]` | L for `[rn++]` | Reading |
| --- | --- | --- | --- |
| `vfld` | `1` | `3` | load eight 16-bit elements |
| `vfst` | `5` | `7` | store eight 16-bit elements |
| `vfldb` | `9` | `B` | load eight 8-bit elements |
| `vfstb` | `D` | `F` | store eight 8-bit elements |

Scalar or constant source: OP = `12`.

| Syntax | T | Extra bytes | L for `[rn]` | L for `[rn++]` |
| --- | --- | --- | --- | --- |
| `vfst rs, [rn]` | rs 0–13 | none | `5` | `7` |
| `vfst #imm, [rn]` | 15 | 2 | `5` | `7` |
| `vfstb rs, [rn]` | rs 0–13 | none | `D` | `F` |
| `vfstb #imm, [rn]` | 14 | 1 | `D` | `F` |

Here `b` denotes the *element* size, not the size of the constant. `vfst` with a small constant must therefore keep the 2-byte
form. The `f` does not stand for floating point.

## 4.9 Instructions with a tail byte

These have four register operands, or three and a count. The tail byte comes **last**, after any immediate bytes. Its low 4
bits hold a register. Unless a table says otherwise, its high 4 bits are ignored.

| Syntax | OP | T | M | L | Tail | Reading |
| --- | --- | --- | --- | --- | --- | --- |
| `vint vd, vn, vm, vo` | `24` | vo | vd | vm | vn | interleave; probably two results |
| `vdint vd, vn, vm, vo` | `34` | vo | vd | vm | vn | deinterleave; probably two results |
| `vlrot vd, vn, vm, #count` | `E0` | vm | count | vn | vd | rotate |
| `vrot vd, vn, vm, #count` | `E8` | vm | count | vn | vd | rotate |
| `vlrot vd, vn, vm, ro` | `F0` | vm | ro 0–15 | vn | vd | rotate |
| `vrot vd, vn, vm, ro` | `F8` | vm | ro 0–15 | vn | vd | rotate |

**Long multiplication**: `name vd, vn, vm, src`, with L = vd, M = vm, T = src, tail = vn. All four forms of `src` exist, and the `b`
goes at the end of the name.

| Name | OP | Bits 5 and 4 of the tail | Reading |
| --- | --- | --- | --- |
| `vmull` | `64` | ignored | unsigned 32-bit products, in the pair vd, vn |
| `vmulls` | `6C` | ignored | the same, signed |
| `vmacl` | `74` | bit 4 = 0, bit 5 ignored | accumulate, unsigned |
| `vmaclus` | `74` | `01` | accumulate, unsigned, saturating |
| `vmaclusc` | `74` | `11` | as `vmaclus`; the role of `c` is unknown |
| `vmacls` | `7C` | bit 4 = 0, bit 5 ignored | accumulate, signed |
| `vmaclss` | `7C` | `01` | accumulate, signed, saturating |
| `vmaclssc` | `7C` | `11` | as `vmaclss`; the role of `c` is unknown |

Example: `vmull v1, v2, v3, #0x1234` → head `1f f3 66`, immediate `34 12`, tail `02`.

## 4.10 Alternative names

`vmaxu`, `vminu`, `vmullu` and `vmaclu` mean `vmax`, `vmin`, `vmull` and `vmacl`. This is the evidence that the plain names are the
unsigned operations.

## 4.11 Reserved

OP = `10` with an even L corresponds to no known instruction. A disassembler should print it as data.
