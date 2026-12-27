# Examples

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Reference programs for finding bugs in a new toolchain. All sources were written for this specification.

| File | Contents |
| --- | --- |
| [all-instructions.s](all-instructions.s) | every instruction form, in assembly |
| [all-instructions.bin](all-instructions.bin) | the expected machine code of its `.text` section, 5172 bytes |
| [all-instructions.lst](all-instructions.lst) | address, bytes, source line and form name, side by side |
| [all-instructions.elf](all-instructions.elf) | the linked program, for testing disassemblers and ELF readers |
| [all-instructions.o](all-instructions.o) | the object before linking, with its relocations, for testing linkers |
| [start.s](start.s) | start-up code ([chapter 10](../runtime-support.md)) |
| [bare.ld](bare.ld) | linker script ([chapter 7](../linking.md)) |

The `.elf` and `.o` files were produced from `all-instructions.s` by an existing toolchain, used as a black box. In the `.o`, the bytes
of relocated fields were then set to zero, because that assembler leaves arbitrary bytes in some of them.

## What `all-instructions.s` covers

- all 331 forms of [instructions.json](../data/instructions.json), in 1635 instructions, including the `nop`s that fill distances;
- every bit of every register field, both as 0 and as 1, for every form;
- the highest register number that each field allows;
- immediates held directly and with 1, 2, 3 and 4 extension bytes;
- branches forward and backward, with skip counts, distances in the field, and every extension size an assembler produces;
- the alternative spellings of [section 5.4](../assembly-language.md#54-alternative-spellings);
- symbols, label differences and data directives.

**Do not execute it.** It jumps, traps and overwrites registers at random. For programs that test behaviour, see
[chapter 12](../conformance.md).

It does not contain:

- text that must be rejected: see [assembler-rejects.csv](../data/assembler-rejects.csv);
- encodings that an assembler has no reason to produce, such as an extension longer than necessary, ignored bits set to 1, or the
  4-byte extension of `br`, `bsr` and `lpc`;
- the spellings whose constant wraps around, described in section 5.4.

## Testing the assembler and linker

```sh
rasc-elf-as -o new.o all-instructions.s
rasc-elf-ld -Ttext=0x1000 --section-start=.far=0x100000 -e text_start -o new.elf new.o
rasc-elf-objcopy -O binary -j .text new.elf new.bin
cmp new.bin all-instructions.bin
```

The addresses matter, because some instructions contain absolute addresses. Do not use `--relax`.

`cmp` prints the position of the first difference, counted from 1. Subtract 1 and add 0x1000 to get the address, and look it up in
the listing. If many lines after it differ as well, the usual cause is one instruction of the wrong *length*: correct the first
difference, then compare again.

**`new.o` does not have to be identical to `all-instructions.o`.** A new assembler may resolve more references itself, and so produce
fewer relocations.

## Testing the linker alone

```sh
rasc-elf-ld -Ttext=0x1000 --section-start=.far=0x100000 -e text_start -o new.elf all-instructions.o
rasc-elf-objcopy -O binary -j .text new.elf new.bin
cmp new.bin all-instructions.bin
```

This works even before the new assembler exists. The object has relocations 1, 5, 7, 8, 20, 21 and 28 to 31.

## Testing the disassembler

```sh
rasc-elf-objdump -d all-instructions.elf
```

Compare with the listing. Spelling may differ: `r15` or `sp`, decimal or hexadecimal numbers, or the plain name of an alternative
spelling. The instruction boundaries must not differ. The data at the end, from the first `.byte`, is not code.

## How the expected bytes were checked

The machine code was computed twice: by an encoder that knows only this specification, and by an existing assembler and linker. The two
results are identical. An existing decoder agrees with every instruction.
