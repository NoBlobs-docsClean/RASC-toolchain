# 10. Runtime support

<!-- SPDX-License-Identifier: CC-BY-SA-4.0 -->
<!-- Copyright (C) 2026 Thalles Campagnani -->

## 10.1 Compiler library

The processor has no division, no floating point and no 64-bit multiplication. GCC calls routines of libgcc for these, under their
standard names and with the ordinary calling convention: for example `__divsi3`, `__udivsi3`, `__modsi3`, `__umodsi3`, `__muldi3`,
`__adddf3` and `__mulsf3`.

Nothing in this library needs to be specific to RASC. The generic C code in the upstream libgcc is sufficient. For floating point
there are two generic implementations: `soft-fp`, which needs a small description of the machine, and the older `fp-bit`.

A test ran programs that use these operations, built with generic C routines, on a model of [chapter 3](scalar-instructions.md).
They produced the same results as a PC.

## 10.2 Memory functions

GCC may generate calls to `memcpy`, `memmove`, `memset` and `memcmp` even for programs that do not mention them. A C library has to
provide them, or the program has to.

## 10.3 Program start

No start-up file is available from an earlier toolchain. A start-up file has to:

1. set `sp` to `_stack`;
2. clear `.bss`, and copy initialised data if it is stored elsewhere;
3. call `_init`, `main` and `_fini`;
4. stop, or call `exit`.

[examples/start.s](examples/start.s) does this. It expects `_init` and `_fini` from section 10.4. It ran correctly on the model, with and without link-time shortening.
What the processor does at reset, and how it reaches the first instruction, is *unknown*.

## 10.4 Initialisation functions

Objects may contribute instructions to the sections `.init` and `.fini`. The first and the last fragment, normally from `crti.o` and
`crtn.o`, form the functions `_init` and `_fini` around them. In existing objects the first fragment saves r5 to r14 with
`push r5-r14`, and the last returns with `popr r5-r14` (*tested*). Both have to come from the same toolchain.

A new toolchain may prefer `.init_array` and `.fini_array` (**free**). Old objects that use `.ctors` and `.dtors` then need care.

## 10.5 Driver

| Item | Behaviour of an existing driver (*tested*) | Advice |
| --- | --- | --- |
| start files | `crt0.o`, `crti.o`, `crtbegin.o` | do not name `crt0.o` unless a C library supplies it |
| end files | `crtend.o`, `crtn.o` | |
| libraries | `-lc`, `-lsim`, `-lc` | `-lsim` was a simulator interface that is not available |
| `-mrelax` | accepted, no effect | if offered, pass `--relax` to the linker |
| `-fpic` | ignored with a warning | |
| `-Wa,-mmax-skip=N` | see section 5.5 | |

Old libraries may export the name `udivmodsi4`, without the leading underscores. Watch for clashes when linking with them.

## 10.6 C library

Newlib or picolibc are the natural candidates. Neither is known to have a public RASC port. A port needs `setjmp` and `longjmp`, which
have to save r5 to r15, the floating-point format (IEEE, little-endian), and the usual system call stubs.

## 10.7 Languages other than C

Nothing is known about C++ exceptions on RASC, since the earlier compiler was built only for C. Use the standard DWARF unwinder, with the
values of [section 6.6](object-format.md#66-debug-information). There is nothing to be compatible with.
