# 5. Assembly language

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

This chapter defines the language that existing RASC assembly sources use. Level: *tested*, except where stated.

## 5.1 Lines

| Element | Rule |
| --- | --- |
| Comment | from `//` to the end of the line |
| Line comment | `#` as the first character of the line |
| Statement separator | `;` |
| Names of instructions and registers | upper or lower case |
| Constant operands | `#` in front is optional |

**A single `/` also starts a comment** in existing sources. Division was therefore never available in expressions. Supporting
division would break any source that uses the single `/`; keeping the old rule is the compatible choice.

An `@` after the operands also ended the statement. This is a curiosity that new code should not use (**free**).

## 5.2 Registers and symbols

Register names: `r0` to `r15`, `sp`, `lr`, `pc`, `sr`, `c0` to `c25`, `vbr`, `epc`, `far`, `v0` to `v15`.

An operand spelled like a register **is** a register. A symbol with such a name can be reached only with `#`:

| Text | Meaning |
| --- | --- |
| `mov r1, far` | reads control register 2 |
| `mov r1, #far` | loads the address of the symbol `far` |
| `br c1` | error |
| `br #c1` | jumps to the symbol `c1` |

A register name counts only when it is the **whole** identifier: `far_symbol`, `sp_init` and `r1_x` are ordinary symbols. An existing
assembler rejected such names, with an underscore right after a register name, unless `#` was present. A new one should accept them.

A compiler must write `#` before every symbol, because C programs may well contain functions called `far`, `sr` or `v1`.

## 5.3 Operands

| Written | Used by |
| --- | --- |
| `rd` · `rd, rn` · `rd, #imm` · `#imm` | scalar operations |
| `rd, [rn]` · `rd, [rn, #imm]` | loads and stores; the offset defaults to 0 |
| `rd, target` · `rd, rn, target` · `rd, #imm, target` · `target` | branches |
| `rN-r14` or `rN-lr` | `push`, `pop`, `popr` |
| `vd, vn, src` and variations | vector operations |
| `vn[i]` | vector lane |
| `[rn++]` | vector loads and stores only |

The end of a register list must be r14. A single register is written `lr-lr`. `jmp` and `jsr` take a register or an absolute
address, while `br` and `bsr` take a target.

## 5.4 Alternative spellings

An assembler must accept these. Expected bytes are in [data/assembler-aliases.csv](data/assembler-aliases.csv).

| Written | Assembled as |
| --- | --- |
| `nop` | `mov r0, r0` |
| `rts` | `jmp r14` |
| `mov rd, sr` · `mov sr, rd` | `mfsr rd` · `mtsr rd` |
| `mov rd, cN` · `mov cN, rd` | `mfcr rd, #N` · `mtcr rd, #N` |
| `mov rd, #symbol` | `lpc rd, symbol` |
| `mov rd, #c`, where the top 8 bits of c are all 1 | `movn rd, #(NOT c)`, which is never longer |
| vector operation with a constant from 0 to 255 | its `b` form, if it has one |

Comparisons that the processor does not have:

| Written | Registers | Constant |
| --- | --- | --- |
| `bgt a, x` | `blt x, a` | `bge a, #(x + 1)` |
| `bge a, x` | `ble x, a` | exists |
| `ble a, x` | exists | `blt a, #(x + 1)` |
| `bhi a, x` | `blo x, a` | `bhs a, #(x + 1)` |
| `bhs a, x` | `bls x, a` | exists |
| `bls a, x` | exists | `blo a, #(x + 1)` |

**The constant column fails when x + 1 wraps around**, and an implementation must handle this:

| Case | Correct result |
| --- | --- |
| `bls a, #0xffffffff` and `ble a, #0x7fffffff` | always branches: use `br` |
| `bhi a, #0xffffffff` and `bgt a, #0x7fffffff` | never branches: emit `nop`, or nothing |

Equality needs two more rules:

- `beq a, #0` and `bne a, #0` should use the compare-with-zero form, which is shorter and reaches further.
- `beq a, b` and `bne a, b` need their registers in the order of [section 3.6](scalar-instructions.md#36-conditional-branches).

A register compared with itself has no general encoding. `beq`, `ble`, `bls`, `bge` and `bhs` become `br`. `bne`, `blt`, `blo`,
`bgt` and `bhi` do nothing; existing assemblers left a 2-byte move of the register to itself.

## 5.5 Choosing the size

**Immediates.** A known constant takes the shortest form. A constant that only the linker will know needs the 4-byte extension.

**Branches.** The size depends on the distance, and the distance on the sizes of other instructions. The usual solution is to
start with the shortest form everywhere and enlarge until nothing changes. The generic relaxation machinery of GNU as does this.

| Branch | Forms, shortest first |
| --- | --- |
| `br`, `bsr`, `lpc` | extension of 1, 2 or 3 bytes |
| compare with zero, count down | in the field, then an extension of 1 or 2 bytes |
| other comparisons | skip count of 1 to 6 instructions, then an extension of 1 or 2 bytes |

Points that need care:

- The reach of each form follows from [section 2.4](instruction-format.md#24-branch-targets). Field distances count from the
  start of the instruction, extension distances from the extension itself. An immediate extension moves the branch extension
  further away.
- The skip count can be used only if every byte between the branch and the target belongs to an instruction whose boundaries are
  known. Data, alignment padding or `.space` in between rules it out. So does a target inside an instruction, or behind the
  branch.
- A conditional branch reaches at most about ±32 KiB. Beyond that the assembler should either report an error or produce the
  opposite condition around a `br`. It must never truncate the distance silently.
- A target in another section, or a symbol that may be redefined at link time, takes the longest form.
- Existing assemblers had an option `-mmax-skip=N`, with N from 0 to 8, that lowered the largest skip count used. Accepting it is
  **free**.

[data/branch-vectors.csv](data/branch-vectors.csv) gives the expected choice on both sides of each limit.

## 5.6 Label differences

`#(B - A)` as an immediate must give the *difference*, whether or not it is known at once. In particular, `mov rd, #(B - A)` must
not become an `lpc`. An existing assembler got this wrong when B was defined later in the file; do not reproduce it.

## 5.7 Directives

The standard ELF directives of GNU as apply. Points specific to this target:

| Directive | Meaning |
| --- | --- |
| `.word`, `.short`, `.hword` | **2 bytes** |
| `.long` | 4 bytes |
| `.quad` | 8 bytes |
| `.align n` | align to 2ⁿ bytes |
| `.float`, `.double` | IEEE 754, little-endian |
| `.export name` | same as `.global` |
| `.import name` | accepted, no effect |
| `.sect`, `.section.s`, `.sect.s` | same as `.section` |
| `.page` | new page in the listing |

The last four exist for old sources. A compiler needs none of them.

## 5.8 Errors

Text that has no encoding must be rejected with a message, and assembly should continue so that all errors are reported at once.
[data/assembler-rejects.csv](data/assembler-rejects.csv) has examples.

Check in particular that each value fits its field: counts 0 to 15, lanes 0 to 7, masks 0 to 255, vector constants 0 to 65535.
Vector constants and counts must be known at assembly time, since no relocation exists for them.

## 5.9 Disassembly

A disassembler should print text that assembles back to the same bytes, print `sp` and `lr` for r15 and r14, and show a branch
target as an address with its symbol. For the skip-count form, it has to measure the skipped instructions to find the target.
If those bytes are not available, printing the count is acceptable.
