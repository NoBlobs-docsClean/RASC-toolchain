# 0. Clean-room rules

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

## 0.1 Why the separation exists

An earlier RASC toolchain exists under a licence that does not allow its code to be combined with current GCC and
Binutils. Facts about the processor and about file formats can be reimplemented. The earlier *source code* cannot be
copied or adapted. The separation below keeps the two apart, and makes it possible to show that they were kept apart.

These rules are a working procedure, not legal advice. Before relying on the result, have the procedure and this folder
reviewed by someone qualified. Copyright is the only subject addressed here: patents, trademarks, contracts and
confidentiality are not.

## 0.2 Roles

| Role | Has read earlier toolchain source | May write | May not |
| --- | --- | --- | --- |
| Analyst | yes | this specification, answers to questions | write or review implementation code |
| Reviewer | preferably not | the decision that a text may be released | |
| Implementer | **never** | the new toolchain | look at anything in the forbidden list |

Nobody who has been an analyst becomes an implementer. This includes automated assistants: a session, memory or index that
was given the earlier source, or the analysts' notes, must not be used to write the implementation.

## 0.3 What implementers may use

- this folder;
- upstream GCC, Binutils and newlib, taken from their official repositories, **without any RASC changes**;
- published manuals of those projects, and the ELF and DWARF standards;
- other architectures' ports in the upstream trees, under their own licences;
- their own experiments on RASC hardware;
- answers received through the channel in 0.5.

## 0.4 What implementers must not see

- the source of any earlier RASC toolchain, in full or in part, including patches, forks and ports derived from it;
- the analysts' working notes;
- the comparison scripts used by the analysts.

**The repository in which this folder was prepared also holds forbidden material.** Do not give implementers access to that
repository. Give them a copy of this folder alone, with no version-control history attached.

Someone who sees forbidden material by accident should stop, write down what was seen and when, and tell the coordinator
before writing any more code.

## 0.5 Questions and answers

1. An implementer writes the question, without proposing code.
2. An analyst writes an answer consisting of facts: values, behaviour, inputs and outputs.
3. The reviewer checks that the answer contains no source text, no internal names and no description of how earlier code was
   organised.
4. The question, the answer, the names and the dates go into a log. The answer is merged into this specification.

"Which bytes does this line assemble to?" and "Which register holds the third argument?" are suitable questions. "How did the
old assembler implement this?" is not.

## 0.6 Evidence to keep

- the exact version of this folder that was handed over, with a checksum;
- a signed statement from each implementer that they have not seen forbidden material;
- the question log;
- the implementation's history from its first commit, in small commits, with reasons;
- which upstream port was used as a starting point, if any.

## 0.7 Compatibility with older programs

Running an old binary as a black box, and comparing its *output*, differs from reading its source. Whether implementers may
do even that is a decision for the coordinator. The test data in this folder is meant to make it unnecessary.
