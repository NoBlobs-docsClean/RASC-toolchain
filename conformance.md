# 12. Conformance

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

## 12.1 What the data files say

All expected values were computed from this specification by an encoder and a model that use only
[data/instructions.json](data/instructions.json) and the rules of these chapters. They were then compared with the output of an
existing toolchain, used as a black box. Only cases on which both agree are included.

| File | Cases | How to use |
| --- | --- | --- |
| `encoding-vectors.csv` | 1,546 | assemble `assembly` and compare with `bytes`; disassemble `bytes` |
| `branch-vectors.csv` | 54 | place the target at the given distance, link, and compare |
| `assembler-aliases.csv` | 42 | both spellings must give `bytes` |
| `assembler-rejects.csv` | 17 | each line must produce an error |
| `relocation-vectors.csv` | 160 | link, and compare the 4 bytes at P |
| `calling-convention-cases.csv` | 34 | compile a call and a definition, and inspect them |

- `instructions.json` and `encoding-vectors.csv` are in alphabetical order of mnemonic and form. The order carries no meaning.
- In `encoding-vectors.csv`, `form` is the key of the same name in the JSON file.
- In `branch-vectors.csv`, `T` is the target, and the distance is from the first byte of the branch to `T`. For a forward branch, fill
  the gap with 2-byte `nop` instructions. An odd distance results from a branch of odd length.
- In `assembler-aliases.csv`, `T` is a label after the instruction and one `nop`.
- In the calling convention file, `|` separates arguments and `:` separates the words of one argument.

The folder [examples](examples/README.md) complements these files with one program that contains every instruction form, together with its
expected machine code.

## 12.2 Checks already made on this specification

| Check | Result |
| --- | --- |
| Decoder built from the JSON file against the text printed by an existing disassembler, comparing length, mnemonic and operands: all 65,536 values of the first two bytes, 60,000 random vector instructions, 150 cases of each form | 175,186 cases, no difference; all 331 forms covered. In 44,397 of them there is no known instruction, and the existing tool prints data or a placeholder |
| Encoder against an existing assembler | 1,546 lines, no difference |
| 19 small C functions, compiled by an existing compiler at 4 optimisation levels, run on a model of chapter 3 and compared with a PC | 760 calls in each of 5 programs, no difference |
| The same with the opposite meaning of the borrow bit, 2 programs | no difference: the question remains open |
| Argument and return locations, observed at the call | 374 words, no difference |
| Relocation formulas against an existing linker | 166 cases, no difference; 160 are in the data file |

These checks show that the specification agrees with existing tools. They do not show that either of them agrees with the hardware.

## 12.3 Tests an implementation should pass

**Assembler**

- all data files, and `examples/all-instructions.s`;
- assemble, disassemble and assemble again: the bytes must not change;
- every value just inside and just outside the range of each field;
- the comparisons of section 5.4 with the constants 0x7fffffff and 0xffffffff;
- branches across data, alignment, other sections, and more than 32 KiB.

**Linker**

- relocations at both ends of their range;
- shortening in chains, where one step makes the next possible;
- symbols at the start, inside and exactly at the end of a shortened section, and their sizes;
- tables aligned to 4 between shortened functions;
- the same program with and without `--relax` must behave the same.

**Compiler**

- the calling convention cases in both directions, caller and called function;
- GCC's C torture tests with execution, at all optimisation levels;
- functions with more than 236 bytes of local variables, `alloca`, variable-length arrays, and very large frames;
- functions and variables with the names of registers (`far`, `sr`, `c1`, `v0`, `sp`);
- variadic functions with 64-bit arguments that start in r4;
- shifts of 64-bit values by 0, 31, 32, 33 and 63.

## 12.4 On hardware

The first experiments should answer the questions in section 13.1. They need little: a way to load a program, and one memory word or
register to observe.
