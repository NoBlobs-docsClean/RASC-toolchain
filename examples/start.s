// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Thalles Campagnani
// Minimal start-up code for a bare-metal RASC program.
// Written for this specification; exercised on a model of the ISA.
	.section .text.start,"ax"
	.global	_start
_start:
	mov	sp, #_stack		// becomes lpc: PC-relative address
	mov	r0, #__bss_start
	mov	r1, #__bss_end
	mov	r2, #0
1:	bhs	r0, r1, 2f
	st	r2, [r0]
	add	r0, #4
	br	1b
2:	bsr	#_init
	mov	r0, #0			// argc
	mov	r1, #0			// argv
	bsr	#main
	bsr	#_fini
3:	br	3b
