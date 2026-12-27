# 7. Linking

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

## 7.1 Shortening code at link time

Compilers and assemblers must assume that an external symbol is far away. Each `bsr`, `br` or `lpc` to one therefore starts with
a 3-byte extension. Once addresses are known, most fit in 1 byte. Earlier linkers did this under the standard option `--relax`,
off by default. Supporting it is **free**, but if it is supported the following applies.

**What can shrink.** The extensions of relocations 28 to 31. Nothing else has a relocation that identifies it.

| Instruction | 3-byte extension | 2-byte extension | 1-byte extension |
| --- | --- | --- | --- |
| `br`, `bsr`: total length | 4 | 3 | 2 |
| `lpc`: total length | 5 | 4 | 3 |
| size code, in bits 7 and 6 of the first byte | 2 | 1 | 0 |
| distance, from the start of the extension | −2²³ to 2²³ − 1 | −32768 to 32767 | −128 to 127 |
| relocation of `br`, `bsr` | 30 | 31 | 8 |
| relocation of `lpc` | 28 | 29 | 8 |

The extension starts at the same offset inside the instruction, whatever its size: 1 for `br` and `bsr`, 2 for `lpc`.

**How the sizes depend on each other.** Making one instruction shorter brings other targets of the same section closer, and can so allow
further savings. It can also move a target in *another* section away, because the padding between sections may grow. All distances have to
fit in the final layout.

**What must be true of the result:**

- the size code agrees with the number of extension bytes that follow;
- every reference reaches the same instruction or datum as before. This includes labels at the very end of a section, and references
  made through a section symbol and an addend;
- each symbol has the size of what it now contains;
- everything that asked for an alignment still has it;
- debug information, line tables and unwind tables give the new addresses. This is possible only if the assembler left their references as
  relocations;
- relocations kept in the output (`-q`) have the number that the table gives for the new size. An existing linker does this (*tested*).

How the linker gets there is **free**.

**Observed with an existing linker** (*tested*). Its output breaks three of these rules, so programs that it shortened may contain wrong
addresses:

| Case | Expected | Observed |
| --- | --- | --- |
| label at the end of a section that lost 8 bytes | moves by 8 | keeps the old address |
| size of a function that lost 4 bytes | 6 | still 10 |
| table aligned to 4, after code that shrank | an address divisible by 4 | in one program, an address that was only even |

Alignment is the hardest of the three. Two solutions are known: record alignment requests as relocations, as several upstream ports do,
or refuse to shorten sections that contain them.

Skip-count branches are not disturbed, since they count instructions and not bytes.

**Example** (*tested*). The function `fn` and the label `done` are in a second object. `table` is at 0x1100, and the code starts at
0x1000:

| Source | Without shortening | With shortening |
| --- | --- | --- |
| `bsr fn` | `be 14 00 00` | `3e 0f` |
| `lpc r1, table` | `93 f1 fa 00 00` | `53 f1 fc 00` |
| `beq r1, done` | `e6 1f 0c 00` | `e6 1f 0a 00` |
| `br done` | `9e 09 00 00` | `1e 07` |
| `nop` | `07 00` | `07 00` |
| `rts` | `0b fe` | `0b fe` |
| `fn: rts` | `0b fe` | `0b fe` |
| `done: rts` | `0b fe` | `0b fe` |

## 7.2 Default layout

There is no operating system and no loader convention. The defaults of an existing linker, useful for compatibility (*tested*):

| Item | Value |
| --- | --- |
| Address of the first section | 0 |
| Entry symbol | `_start` |
| Order | code, read-only data, writable data, `.bss`, stack |
| Name of the linker emulation | `elf32rasc` |
| Alignment between sections | only what each section asks for; there are no pages |

## 7.3 The stack section

Existing programs reserve and find their stack through these names (*tested*):

| Name | Who defines it | Meaning |
| --- | --- | --- |
| `.rascstack` | program or linker | section without file contents, holding the stack |
| `_rasc_stack` | program, optional | an array in `.rascstack`; when present, it *is* the stack |
| `__rascstack_size` | program or command line, optional | size to reserve when there is no such array |
| `_stack` | linker | end of the section: the initial value of `sp` |
| `_stack_size` | linker | size of the section |

Without any of them, 0x4000 bytes are reserved. `_stack` must be a multiple of 4.

A default linker script should honour this table. How it does so is **free**.

[examples/bare.ld](examples/bare.ld) is a small script for a program that uses none of these names except `_stack`. It takes another
way: the stack begins at the end of memory, and no section is reserved for it.

## 7.4 Garbage collection

`--gc-sections` should work. The start-up section, `.init` and `.fini` have to be kept.
