# RASC toolchain specification

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

This folder specifies the RASC processor architecture and the interfaces a GNU toolchain for it must honour. It is
written for a team that will add RASC support to current GNU Binutils and GCC **without having seen** any earlier RASC
toolchain.

It contains no source code from an earlier toolchain. It states functional facts: how instructions are encoded, what
they do, what object files contain, and how functions call each other. The wording, structure, notation, tables,
examples and test data were made for this specification. The authors had read an earlier toolchain; the roles that
follow from this are in [section 0.2](clean-room-rules.md#02-roles).

**Read [clean-room-rules.md](clean-room-rules.md) before anything else.**

## Contents

| Document | Question it answers |
| --- | --- |
| [clean-room-rules.md](clean-room-rules.md) | What may the implementers read, and how do they ask questions? |
| [programming-model.md](programming-model.md) | What does the processor look like to software? |
| [instruction-format.md](instruction-format.md) | How are instructions laid out in memory? |
| [scalar-instructions.md](scalar-instructions.md) | What are the scalar instructions? |
| [vector-instructions.md](vector-instructions.md) | What are the vector instructions? |
| [assembly-language.md](assembly-language.md) | What must an assembler accept, and what must it produce? |
| [object-format.md](object-format.md) | What goes into an ELF file? |
| [linking.md](linking.md) | What must the linker do? |
| [calling-convention.md](calling-convention.md) | How do separately compiled functions interoperate? |
| [compiler-guide.md](compiler-guide.md) | What does a GCC back end need to know? |
| [runtime-support.md](runtime-support.md) | What must accompany the compiler? |
| [gnu-integration.md](gnu-integration.md) | Where does a new port plug into the GNU source trees? |
| [conformance.md](conformance.md) | How do you know that it works? |
| [open-questions.md](open-questions.md) | What is not known? |

## Data files

| File | Contents |
| --- | --- |
| [data/instructions.json](data/instructions.json) | Every instruction form, machine-readable, in alphabetical order |
| [data/encoding-vectors.csv](data/encoding-vectors.csv) | Assembly text and expected bytes, no branches |
| [data/branch-vectors.csv](data/branch-vectors.csv) | Branches at given distances and expected bytes |
| [data/assembler-aliases.csv](data/assembler-aliases.csv) | Alternative spellings and their expected bytes |
| [data/assembler-rejects.csv](data/assembler-rejects.csv) | Text that must be rejected |
| [data/relocation-vectors.csv](data/relocation-vectors.csv) | Relocation inputs and patched bytes |
| [data/calling-convention-cases.csv](data/calling-convention-cases.csv) | Prototypes and where each value travels |

## Examples

[examples/](examples/README.md) holds an assembly file with **every instruction form**, its expected machine code and a listing, plus
start-up code and a linker script.

## Wording

**Must** marks something needed to run on the hardware or to work with existing objects, assembly sources or linker
scripts. **Should** marks advice. **Free** marks a decision left entirely to the implementers.

Each statement of fact belongs to one of these levels. The level is given at the start of a section or beside the
statement:

| Level | Meaning |
| --- | --- |
| *tested* | Reproduced by running an earlier toolchain as a black box, or by running compiled programs on a model built only from this specification |
| *recorded* | Known to the analysis team from reading an earlier toolchain, and **not** reproduced by running anything |
| *assumed* | Inferred from a name or from the way something is used; may be wrong |
| *unknown* | Listed in [open-questions.md](open-questions.md) |

The level says how a statement was *confirmed*, not how it was first learned: the analysis team had read the earlier source before
testing.

No statement here was tested on real hardware.

## Licence

| Files | Licence | SPDX identifier |
| --- | --- | --- |
| documents (`.md`), data files (`data/`) and the site configuration (`_config.yml`) | [Creative Commons Attribution-ShareAlike 4.0 International](LICENSE) | `CC-BY-SA-4.0` |
| source code in `examples/` (`.s`, `.ld`), and the listing and binaries made from it | [GNU General Public License](LICENSE-GPL-3.0), version 3 or later | `GPL-3.0-or-later` |

Attribute the documents and data as
"RASC toolchain specification, Copyright (C) 2026 Thalles Campagnani", and say what you changed.

Every file carries its notice. Where the format has no comments (CSV and binary files), it is in a file of the same name with `.license`
added.

The licences cover the text, the tables and the files as they are written here. They make no claim over the facts they state, such as an
encoding or a register assignment. Before *copying* a file or a passage into a program, check that its licence fits that
program.
