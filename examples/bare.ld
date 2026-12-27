/* SPDX-License-Identifier: GPL-3.0-or-later */
/* Copyright (C) 2026 Thalles Campagnani */
/* Minimal memory layout for a bare-metal RASC program.
   Adjust ORIGIN and LENGTH to the chip.
   The stack starts at the end of memory and grows down towards .bss. */
ENTRY(_start)
MEMORY { ram (rwx) : ORIGIN = 0, LENGTH = 1M }
SECTIONS
{
  .text   : { *(.text.start) *(.init) *(.fini) *(.text .text.*) } > ram
  .rodata : ALIGN(4) { *(.rodata .rodata.*) } > ram
  .data   : ALIGN(4) { *(.data .data.*) } > ram
  .bss    : ALIGN(4) { __bss_start = .; *(.bss .bss.* COMMON) . = ALIGN(4); __bss_end = .; } > ram
}
_stack = ORIGIN(ram) + LENGTH(ram);
