# 13. Open questions

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

Nothing available to the analysts answers these questions. Each has a safe assumption, to be used until it is answered.

## 13.1 Relevant to compiled code

| Question | Safe assumption |
| --- | --- |
| Does a subtraction leave a borrow, or its complement, in the carry? | use the bit only through `sub` followed by `sbc` |
| Which instructions besides `add`, `sub`, `adc` and `sbc` change the carry? | all of them |
| What do shift counts of 64 and above do? | never generate them |
| What does an unaligned access do? | never generate one |
| Does an interrupt use memory below `sp`? | yes |
| Can `push`, `pop` and `popr` be interrupted halfway, and are they restarted? | no assumption needed in ordinary code |
| Are there caches, and how are they synchronised? | code written at run time may not be seen |
| Does the hardware count vector instructions like scalar ones in a skip count? | yes; existing assemblers do |
| How long do instructions take? | see section 9.9 |

## 13.2 System programming

- the bits of `sr`;
- the control registers from `c3` up, and confirmation of the first three;
- the operand of `clri` and `seti`;
- exception entry: vector table, saved state, use of r14, nesting;
- what ends a `wait`;
- the behaviour of undefined instructions;
- the memory map and the state at reset.

## 13.3 Vector unit

- the exact result of every operation, including rounding, saturation and shift counts;
- the order of lanes in memory, and the required alignment;
- how far `[rn++]` advances;
- the unit, the zero case and the polarity of the skip count;
- the difference between `vseq` and `vsteq`, and between `vsne` and `vstne`;
- which registers receive the two halves of long products and of interleaving;
- which registers `vtrans` uses;
- when `vsync` and `vend` are required;
- whether scalar code can run in parallel with vector code.

## 13.4 Surroundings

- whether old objects or libraries must be supported. If not, chapters 6 and 8 could be changed freely; if so, they are binding;
- whether the unofficial machine number 0xFEDE should be replaced by a registered one;
- which chips exist, and whether all have the vector unit.

## 13.5 Suggested experiments

| Goal | Method |
| --- | --- |
| Borrow | set r0 = 0, r1 = 1, r2 = 0; run `sub r0, r1` and `adc r2, #0`; look at r2 |
| Instructions that change the carry | create a carry with `add`, run the candidate, read the bit with `adc rX, #0` |
| Shift counts | shift 0x80000001 by 31, 32, 63, 64, 65 and 255, with each of the three shifts |
| `rrx` | run it on 0 and on 1, with the carry set and clear, followed by `adc rX, #0` |
| `dbpl` | start with 1, 0 and 0x80000000, and count the iterations |
| Lanes | store the vector registers, and compare the memory after `vmov vd[i], rn` |
| `[rn++]` | read rn afterwards |

The first two experiments read the carry with `adc rX, #0`. This assumes that `adc` works with an immediate, which was not confirmed by
execution. Check it first with a carry from a known `add`.
