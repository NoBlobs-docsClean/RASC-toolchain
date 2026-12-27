# 11. Integration into the GNU trees

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

This chapter lists the places where any new ELF target has to be made known. Everything in it can be checked in the upstream
trees and in the *GCC Internals* manual, and should be: those are the authority. Internal names and file names are **free** where the build does not dictate them. When in
doubt, follow a small port in the same tree. `moxie` is a good comparison: 32 bits, bare ELF, instructions of different lengths and no
floating point.

## 11.1 Common

`config.sub` in both trees must accept the processor name `rasc`, so that `rasc-elf` becomes a valid target. That file is maintained
in the separate GNU `config` project.

## 11.2 Binutils

| Directory | What a new target needs |
| --- | --- |
| `include/elf/` | the machine number and a header with the relocation numbers |
| `bfd/` | an architecture entry, an ELF back end with the relocations of [chapter 6](object-format.md), relocation codes for the assembler's use, and entries in the target lists and build files |
| `opcodes/` | an instruction table, a disassembler, and its registration in the dispatcher |
| `gas/` | a target file for the parser, encoder and branch relaxation; an entry in the target configuration; documentation |
| `ld/` | an emulation parameter file for `elf32rasc`, and entries in the target configuration and build files |
| `binutils/` | `readelf`: machine name, relocation names, and which relocations are plain 32-bit, 16-bit, PC-relative or none, for reading debug sections |
| test suites | new cases, and target lists in the generic tests |

- Several files are generated (`configure`, `Makefile.in`, and the headers in `bfd` that collect relocation codes). Regenerate them
  with the exact autotools versions that the tree requires, and do not edit them by hand.
- Since existing objects leave debug sections unresolved, `readelf` and `objdump` can show their contents correctly only if they know
  the relocations 1, 3, 4, 5, 7 and 8.
- The size of an instruction is known only after its first byte, and in part after the second. A disassembler should fetch bytes as
  needed, so that it does not read past the end of a section.

## 11.3 GCC

| Directory | What a new target needs |
| --- | --- |
| `gcc/config.gcc` | the target `rasc-*-elf*`, with its headers and options |
| `gcc/config/rasc/` | machine description, target macros and hooks, constraints, predicates and options |
| `gcc/doc/` | options, constraints and the target in the installation notes |
| `libgcc/config.host` and `libgcc/config/rasc/` | the choice of generic routines and of start-up objects |
| `gcc/testsuite/` | features that the target lacks, such as trampolines or a large stack |
| top-level `configure.ac` | libraries that cannot be built for a bare target |

Points of the *GCC Internals* manual that matter to a small port:

- New ports should use the LRA register allocator (`TARGET_LRA_P`).
- The description of the standard name `movm` requires floating-point moves for all registers that can hold integers. On RASC those are
  the general registers, even though there is no floating-point arithmetic.
- Target decisions are made through hooks in `targetm`. The manual says which old macros have been replaced.
- `TARGET_C_BITINT_TYPE_INFO` declares whether C23's `_BitInt` is supported, and its layout. No existing RASC code fixes that layout: it is
  **free**.

## 11.4 Suggested order of work

| Step | Result | Checked with |
| --- | --- | --- |
| 1 | instruction table, disassembler, encoder without branches | `encoding-vectors.csv`, then [examples/all-instructions.s](examples/README.md) |
| 2 | aliases, errors, branch sizes | `assembler-aliases.csv`, `assembler-rejects.csv`, `branch-vectors.csv` |
| 3 | relocations and linker | `relocation-vectors.csv` |
| 4 | an instruction-set simulator made from chapter 3 | compiled programs |
| 5 | compiler for integer C, then `long long`, structures and varargs | `calling-convention-cases.csv`, GCC's torture tests |
| 6 | libgcc, start-up code, C library | the same tests, with execution |
| 7 | link-time shortening | section 7.1, and all tests again |

Step 4 may look optional but is not: without a simulator or hardware, compiler errors stay invisible.
