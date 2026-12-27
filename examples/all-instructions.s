// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Thalles Campagnani
// Every RASC instruction form listed in ../data/instructions.json.
//
// Reference input for assemblers, linkers and disassemblers. NOT meant to be
// executed: it jumps, traps and overwrites registers at random.
//
// The comment after each instruction names its form in instructions.json.
// The numbers in the section titles refer to the chapters of the specification.
// Build commands and expected results: README.md in this folder.

	.text
	.global	text_start, text_end
text_start:

// ---- Moves (3.2) ---------------------------------------------------

1:
	lpc	r1, 1b                     // pc-relative, distance +0, 1-byte extension
	lpc	r15, 1f                    // pc-relative, distance +5, 1-byte extension
	nop
1:
	lpc	r14, text_end              // pc-relative, 2-byte extension
	lpc	r2, #far_symbol            // pc-relative, 3-byte extension
	mov	r3, #1                     // reg-imm
	mov	r15, #11                   // reg-imm
	mov	r12, #165                  // reg-imm
	mov	r4, #4660                  // reg-imm
	mov	r5, #1193046               // reg-imm
	mov	r6, #305419896             // reg-imm
	mov	r7, r8                     // reg-reg
	mov	r15, r15                   // reg-reg
	mov	r8, r7                     // reg-reg
	movh	r9, r10                   // reg-reg
	movh	r15, r15                  // reg-reg
	movh	r6, r5                    // reg-reg
	movn	r11, #1                   // reg-imm
	movn	r15, #11                  // reg-imm
	movn	r4, #165                  // reg-imm
	movn	r12, #4660                // reg-imm
	movn	r13, #1193046             // reg-imm
	movn	r14, #305419896           // reg-imm
	movw	r15, r0                   // reg-reg
	movw	r15, r15                  // reg-reg
	movw	r0, r15                   // reg-reg

// ---- Loads and stores (3.3) ----------------------------------------

	ld	r4, [r2, #44]               // base-offset
	ld	r14, [r15, #48]             // base-offset
	ld	r11, [r13, #16]             // base-offset
	ld	r4, [r4, #4660]             // base-offset
	ld	r6, [r6, #1193046]          // base-offset
	ld	r8, [r8, #305419896]        // base-offset
	ldb	r12, [r10, #3]             // base-offset
	ldb	r14, [r15, #165]           // base-offset
	ldb	r3, [r5, #4660]            // base-offset
	ldb	r12, [r12, #1193046]       // base-offset
	ldb	r14, [r14, #305419896]     // base-offset
	ldh	r4, [r0, #6]               // base-offset
	ldh	r14, [r15, #8]             // base-offset
	ldh	r11, [r15, #4660]          // base-offset
	ldh	r3, [r2, #1193046]         // base-offset
	ldh	r5, [r4, #305419896]       // base-offset
	st	r10, [r6, #44]              // base-offset
	st	r14, [r15, #48]             // base-offset
	st	r5, [r9, #16]               // base-offset
	st	r9, [r8, #4660]             // base-offset
	st	r11, [r10, #1193046]        // base-offset
	st	r13, [r12, #305419896]      // base-offset
	stb	r4, [r14, #3]              // base-offset
	stb	r14, [r15, #165]           // base-offset
	stb	r11, [r1, #4660]           // base-offset
	stb	r2, [r0, #1193046]         // base-offset
	stb	r4, [r2, #305419896]       // base-offset
	sth	r10, [r4, #6]              // base-offset
	sth	r14, [r15, #8]             // base-offset
	sth	r5, [r11, #4660]           // base-offset
	sth	r8, [r6, #1193046]         // base-offset
	sth	r10, [r8, #305419896]      // base-offset

// ---- Stack (3.4) ---------------------------------------------------

	add	sp, #4                     // sp-imm
	add	sp, #236                   // sp-imm
	add	sp, #240                   // sp-imm
	add	sp, #4660                  // sp-imm
	add	sp, #1193046               // sp-imm
	add	sp, #305419896             // sp-imm
	pop	r2-r14                     // range
	pop	r14-r14                    // range
	pop	r13-r14                    // range
	popr	r3-r14                    // range
	popr	r14-r14                   // range
	popr	r12-r14                   // range
	push	r4-r14                    // range
	push	r14-r14                   // range
	push	r11-r14                   // range
	sub	sp, #4                     // sp-imm
	sub	sp, #236                   // sp-imm
	sub	sp, #240                   // sp-imm
	sub	sp, #4660                  // sp-imm
	sub	sp, #1193046               // sp-imm
	sub	sp, #305419896             // sp-imm

// ---- Arithmetic, logic and shifts (3.5) ----------------------------

	adc	r5, #1                     // reg-imm
	adc	r14, #11                   // reg-imm
	adc	r10, #165                  // reg-imm
	adc	r1, #4660                  // reg-imm
	adc	r2, #1193046               // reg-imm
	adc	r3, #305419896             // reg-imm
	adc	r9, r10                    // reg-reg
	adc	r14, r14                   // reg-reg
	adc	r6, r5                     // reg-reg
	add	r11, #1                    // reg-imm
	add	r14, #11                   // reg-imm
	add	r4, #165                   // reg-imm
	add	r7, #4660                  // reg-imm
	add	r8, #1193046               // reg-imm
	add	r9, #305419896             // reg-imm
	add	r1, r2                     // reg-reg
	add	r14, r14                   // reg-reg
	add	r14, r13                   // reg-reg
	and	r3, #1                     // reg-imm
	and	r14, #11                   // reg-imm
	and	r12, #165                  // reg-imm
	and	r13, #4660                 // reg-imm
	and	r14, #1193046              // reg-imm
	and	r0, #305419896             // reg-imm
	and	r7, r8                     // reg-reg
	and	r14, r14                   // reg-reg
	and	r8, r7                     // reg-reg
	andn	r9, #1                    // reg-imm
	andn	r14, #11                  // reg-imm
	andn	r6, #165                  // reg-imm
	andn	r4, #4660                 // reg-imm
	andn	r5, #1193046              // reg-imm
	andn	r6, #305419896            // reg-imm
	andn	r13, r14                  // reg-reg
	andn	r14, r14                  // reg-reg
	andn	r2, r1                    // reg-reg
	asr	r1, #1                     // reg-imm
	asr	r14, #11                   // reg-imm
	asr	r14, #165                  // reg-imm
	asr	r10, #4660                 // reg-imm
	asr	r11, #1193046              // reg-imm
	asr	r12, #305419896            // reg-imm
	asr	r5, r6                     // reg-reg
	asr	r14, r14                   // reg-reg
	asr	r10, r9                    // reg-reg
	lsl	r7, #1                     // reg-imm
	lsl	r14, #11                   // reg-imm
	lsl	r8, #165                   // reg-imm
	lsl	r1, #4660                  // reg-imm
	lsl	r2, #1193046               // reg-imm
	lsl	r3, #305419896             // reg-imm
	lsl	r11, r12                   // reg-reg
	lsl	r14, r14                   // reg-reg
	lsl	r4, r3                     // reg-reg
	lsr	r13, #1                    // reg-imm
	lsr	r14, #11                   // reg-imm
	lsr	r2, #165                   // reg-imm
	lsr	r7, #4660                  // reg-imm
	lsr	r8, #1193046               // reg-imm
	lsr	r9, #305419896             // reg-imm
	lsr	r3, r4                     // reg-reg
	lsr	r14, r14                   // reg-reg
	lsr	r12, r11                   // reg-reg
	mul	r5, r6                     // reg-reg
	mul	r14, r14                   // reg-reg
	mul	r10, r9                    // reg-reg
	not	r7                         // reg
	not	r14                        // reg
	not	r8                         // reg
	or	r8, #1                      // reg-imm
	or	r14, #11                    // reg-imm
	or	r7, #165                    // reg-imm
	or	r1, #4660                   // reg-imm
	or	r2, #1193046                // reg-imm
	or	r3, #305419896              // reg-imm
	or	r12, r13                    // reg-reg
	or	r14, r14                    // reg-reg
	or	r3, r2                      // reg-reg
	rrx	r14                        // reg
	rrx	r1                         // reg
	rsb	r1, #1                     // reg-imm
	rsb	r14, #11                   // reg-imm
	rsb	r14, #165                  // reg-imm
	rsb	r8, #4660                  // reg-imm
	rsb	r9, #1193046               // reg-imm
	rsb	r10, #305419896            // reg-imm
	rsb	r5, r6                     // reg-reg
	rsb	r14, r14                   // reg-reg
	rsb	r10, r9                    // reg-reg
	sbc	r7, #1                     // reg-imm
	sbc	r14, #11                   // reg-imm
	sbc	r8, #165                   // reg-imm
	sbc	r14, #4660                 // reg-imm
	sbc	r0, #1193046               // reg-imm
	sbc	r1, #305419896             // reg-imm
	sbc	r11, r12                   // reg-reg
	sbc	r14, r14                   // reg-reg
	sbc	r4, r3                     // reg-reg
	sextb	r13                      // reg
	sextb	r14                      // reg
	sextb	r2                       // reg
	sexth	r14                      // reg
	sexth	r1                       // reg
	sub	r1, #1                     // reg-imm
	sub	r14, #11                   // reg-imm
	sub	r14, #165                  // reg-imm
	sub	r7, #4660                  // reg-imm
	sub	r8, #1193046               // reg-imm
	sub	r9, #305419896             // reg-imm
	sub	r5, r6                     // reg-reg
	sub	r14, r14                   // reg-reg
	sub	r10, r9                    // reg-reg
	xor	r7, #1                     // reg-imm
	xor	r14, #11                   // reg-imm
	xor	r8, #165                   // reg-imm
	xor	r13, #4660                 // reg-imm
	xor	r14, #1193046              // reg-imm
	xor	r0, #305419896             // reg-imm
	xor	r11, r12                   // reg-reg
	xor	r14, r14                   // reg-reg
	xor	r4, r3                     // reg-reg
	zextb	r13                      // reg
	zextb	r14                      // reg
	zextb	r2                       // reg
	zexth	r14                      // reg
	zexth	r1                       // reg

// ---- Conditional branches (3.6) ------------------------------------

	beq	r1, #11, 1f                // reg-imm, skip 1
	nop
1:
	beq	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	beq	r14, #4660, 1f             // reg-imm, skip 1
	nop
1:
	beq	r6, #1193046, 1f           // reg-imm, skip 1
	nop
1:
	beq	r7, #305419896, 1f         // reg-imm, skip 1
	nop
1:
	beq	r8, #5, 1f                 // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	beq	r9, #128, 1b               // reg-imm, distance +0, 1-byte extension
	beq	r10, #305419896, text_end  // reg-imm, 2-byte extension
	beq	r7, r8, 1f                 // reg-reg, skip 1
	nop
1:
	beq	r13, r14, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	beq	r7, r8, 1b                 // reg-reg, distance +0, 1-byte extension
	beq	r0, r1, text_end           // reg-reg, 2-byte extension
	beq	r3, r4, 1f                 // reg-reg, skip 2
	nop; nop
1:
	beq	r6, r7, 1f                 // reg-reg, skip 3
	nop; nop; nop
1:
	beq	r15, 1f                    // reg-zero, distance +4 in field
	nop
1:
	beq	r15, 1f                    // reg-zero, distance +92 in field
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop
1:
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	beq	r0, 1b                     // reg-zero, distance -32 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop
	beq	r0, 1b                     // reg-zero, distance -34, 1-byte extension
	beq	r1, 1f                     // reg-zero, distance +95, 1-byte extension
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop
1:
	beq	r2, text_end               // reg-zero, 2-byte extension
	bge	r10, #11, 1f               // reg-imm, skip 1
	nop
1:
	bge	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	bge	r5, #4660, 1f              // reg-imm, skip 1
	nop
1:
	bge	r14, #1193046, 1f          // reg-imm, skip 1
	nop
1:
	bge	r0, #305419896, 1f         // reg-imm, skip 1
	nop
1:
	bge	r1, #5, 1f                 // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bge	r2, #128, 1b               // reg-imm, distance +0, 1-byte extension
	bge	r3, #305419896, text_end   // reg-imm, 2-byte extension
	bhs	r2, #11, 1f                // reg-imm, skip 1
	nop
1:
	bhs	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	bhs	r13, #4660, 1f             // reg-imm, skip 1
	nop
1:
	bhs	r5, #1193046, 1f           // reg-imm, skip 1
	nop
1:
	bhs	r6, #305419896, 1f         // reg-imm, skip 1
	nop
1:
	bhs	r7, #5, 1f                 // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bhs	r8, #128, 1b               // reg-imm, distance +0, 1-byte extension
	bhs	r9, #305419896, text_end   // reg-imm, 2-byte extension
	ble	r8, r0, 1f                 // reg-reg, skip 1
	nop
1:
	ble	r14, r15, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	ble	r7, r15, 1b                // reg-reg, distance +0, 1-byte extension
	ble	r12, r2, text_end          // reg-reg, 2-byte extension
	blo	r12, #11, 1f               // reg-imm, skip 1
	nop
1:
	blo	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	blo	r3, #4660, 1f              // reg-imm, skip 1
	nop
1:
	blo	r0, #1193046, 1f           // reg-imm, skip 1
	nop
1:
	blo	r1, #305419896, 1f         // reg-imm, skip 1
	nop
1:
	blo	r2, #5, 1f                 // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	blo	r3, #128, 1b               // reg-imm, distance +0, 1-byte extension
	blo	r4, #305419896, text_end   // reg-imm, 2-byte extension
	blo	r4, r10, 1f                // reg-reg, skip 1
	nop
1:
	blo	r14, r15, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	blo	r11, r5, 1b                // reg-reg, distance +0, 1-byte extension
	blo	r7, r12, text_end          // reg-reg, 2-byte extension
	bls	r8, r14, 1f                // reg-reg, skip 1
	nop
1:
	bls	r14, r15, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bls	r7, r1, 1b                 // reg-reg, distance +0, 1-byte extension
	bls	r11, r0, text_end          // reg-reg, 2-byte extension
	blt	r12, #11, 1f               // reg-imm, skip 1
	nop
1:
	blt	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	blt	r3, #4660, 1f              // reg-imm, skip 1
	nop
1:
	blt	r14, #1193046, 1f          // reg-imm, skip 1
	nop
1:
	blt	r0, #305419896, 1f         // reg-imm, skip 1
	nop
1:
	blt	r1, #5, 1f                 // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	blt	r2, #128, 1b               // reg-imm, distance +0, 1-byte extension
	blt	r3, #305419896, text_end   // reg-imm, 2-byte extension
	blt	r4, r8, 1f                 // reg-reg, skip 1
	nop
1:
	blt	r14, r15, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	blt	r11, r7, 1b                // reg-reg, distance +0, 1-byte extension
	blt	r6, r10, text_end          // reg-reg, 2-byte extension
	bne	r8, #11, 1f                // reg-imm, skip 1
	nop
1:
	bne	r14, #165, 1f              // reg-imm, skip 1
	nop
1:
	bne	r7, #4660, 1f              // reg-imm, skip 1
	nop
1:
	bne	r9, #1193046, 1f           // reg-imm, skip 1
	nop
1:
	bne	r10, #305419896, 1f        // reg-imm, skip 1
	nop
1:
	bne	r11, #5, 1f                // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bne	r12, #128, 1b              // reg-imm, distance +0, 1-byte extension
	bne	r13, #305419896, text_end  // reg-imm, 2-byte extension
	bne	r14, r1, 1f                // reg-reg, skip 1
	nop
1:
	bne	r14, r13, 1f               // reg-reg, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bne	r14, r1, 1b                // reg-reg, distance +0, 1-byte extension
	bne	r4, r3, text_end           // reg-reg, 2-byte extension
	bne	r7, r6, 1f                 // reg-reg, skip 2
	nop; nop
1:
	bne	r10, r9, 1f                // reg-reg, skip 3
	nop; nop; nop
1:
	bne	r14, 1f                    // reg-zero, distance +4 in field
	nop
1:
	bne	r15, 1f                    // reg-zero, distance +92 in field
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop
1:
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	bne	r1, 1b                     // reg-zero, distance -32 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop
	bne	r15, 1b                    // reg-zero, distance -34, 1-byte extension
	bne	r0, 1f                     // reg-zero, distance +95, 1-byte extension
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop
1:
	bne	r1, text_end               // reg-zero, 2-byte extension
	bteq	r3, #11, 1f               // reg-imm, skip 1
	nop
1:
	bteq	r14, #165, 1f             // reg-imm, skip 1
	nop
1:
	bteq	r12, #4660, 1f            // reg-imm, skip 1
	nop
1:
	bteq	r2, #1193046, 1f          // reg-imm, skip 1
	nop
1:
	bteq	r3, #305419896, 1f        // reg-imm, skip 1
	nop
1:
	bteq	r4, #5, 1f                // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	bteq	r5, #128, 1b              // reg-imm, distance +0, 1-byte extension
	bteq	r6, #305419896, text_end  // reg-imm, 2-byte extension
	btne	r9, #11, 1f               // reg-imm, skip 1
	nop
1:
	btne	r14, #165, 1f             // reg-imm, skip 1
	nop
1:
	btne	r6, #4660, 1f             // reg-imm, skip 1
	nop
1:
	btne	r8, #1193046, 1f          // reg-imm, skip 1
	nop
1:
	btne	r9, #305419896, 1f        // reg-imm, skip 1
	nop
1:
	btne	r10, #5, 1f               // reg-imm, skip 6
	nop; nop; nop; nop; nop; nop
1:
1:
	btne	r11, #128, 1b             // reg-imm, distance +0, 1-byte extension
	btne	r12, #305419896, text_end // reg-imm, 2-byte extension
1:
	dbne	r1, 1b                    // reg, distance +0 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop
	dbne	r14, 1b                   // reg, distance -28 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop
	dbne	r14, 1b                   // reg, distance -30, 1-byte extension
	dbne	r14, 1f                   // reg, distance +5, 1-byte extension
	nop
1:
	dbne	r0, text_end              // reg, 2-byte extension
1:
	dbpl	r4, 1b                    // reg, distance +0 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop
	dbpl	r14, 1b                   // reg, distance -28 in field
1:
	nop; nop; nop; nop; nop; nop; nop; nop
	nop; nop; nop; nop; nop; nop; nop
	dbpl	r11, 1b                   // reg, distance -30, 1-byte extension
	dbpl	r2, 1f                    // reg, distance +5, 1-byte extension
	nop
1:
	dbpl	r3, text_end              // reg, 2-byte extension

// ---- Jumps and calls (3.7) -----------------------------------------

1:
	br	1b                          // pc-relative, distance +0, 1-byte extension
	br	1f                          // pc-relative, distance +4, 1-byte extension
	nop
1:
	br	text_end                    // pc-relative, 2-byte extension
	br	#far_symbol                 // pc-relative, 3-byte extension
1:
	bsr	1b                         // pc-relative, distance +0, 1-byte extension
	bsr	1f                         // pc-relative, distance +4, 1-byte extension
	nop
1:
	bsr	text_end                   // pc-relative, 2-byte extension
	bsr	#far_symbol                // pc-relative, 3-byte extension
	jmp	#1                         // absolute
	jmp	#11                        // absolute
	jmp	#165                       // absolute
	jmp	#4660                      // absolute
	jmp	#1193046                   // absolute
	jmp	#305419896                 // absolute
	jmp	r7                         // reg
	jmp	r14                        // reg
	jmp	r8                         // reg
	jsr	#1                         // absolute
	jsr	#11                        // absolute
	jsr	#165                       // absolute
	jsr	#4660                      // absolute
	jsr	#1193046                   // absolute
	jsr	#305419896                 // absolute
	jsr	r8                         // reg
	jsr	r14                        // reg
	jsr	r7                         // reg

// ---- System (3.8) --------------------------------------------------

	clri	r9                        // reg
	clri	r14                       // reg
	clri	r6                        // reg
	mfcr	r10, #0                   // reg-imm
	mfcr	r14, #3                   // reg-imm
	mfcr	r5, #4                    // reg-imm
	mfcr	r8, #25                   // reg-imm
	mfcr	r9, #4660                 // reg-imm
	mfcr	r10, #1193046             // reg-imm
	mfcr	r11, #305419896           // reg-imm
	mfsr	r1                        // reg
	mfsr	r14                       // reg
	mfsr	r14                       // reg
	mtcr	r2, #0                    // reg-imm
	mtcr	r14, #3                   // reg-imm
	mtcr	r13, #4                   // reg-imm
	mtcr	r14, #25                  // reg-imm
	mtcr	r0, #4660                 // reg-imm
	mtcr	r1, #1193046              // reg-imm
	mtcr	r2, #305419896            // reg-imm
	mtsr	r7                        // reg
	mtsr	r14                       // reg
	mtsr	r8                        // reg
	rte                                  // none
	seti	r8                        // reg
	seti	r14                       // reg
	seti	r7                        // reg
	wait                                 // none

// ---- Vector: three operands (4.2) ----------------------------------

	vadc	v1, v2, #256              // imm16
	vadc	v15, v15, #65535          // imm16
	vadc	v14, v13, #42435          // imm16
	vadc	v3, v4, r10               // scalar
	vadc	v15, v15, r13             // scalar
	vadc	v12, v11, r5              // scalar
	vadc	v5, v6, v7                // vector
	vadc	v15, v15, v15             // vector
	vadc	v10, v9, v8               // vector
	vadcb	v8, v9, #1               // imm8
	vadcb	v15, v15, #255           // imm8
	vadcb	v7, v6, #165             // imm8
	vadcss	v10, v11, #256          // imm16
	vadcss	v15, v15, #65535        // imm16
	vadcss	v5, v4, #42435          // imm16
	vadcss	v12, v13, r11           // scalar
	vadcss	v15, v15, r13           // scalar
	vadcss	v3, v2, r4              // scalar
	vadcss	v14, v15, v0            // vector
	vadcss	v15, v15, v15           // vector
	vadcss	v1, v0, v15             // vector
	vadcssb	v1, v2, #1             // imm8
	vadcssb	v15, v15, #255         // imm8
	vadcssb	v14, v13, #165         // imm8
	vadcus	v3, v4, #256            // imm16
	vadcus	v15, v15, #65535        // imm16
	vadcus	v12, v11, #42435        // imm16
	vadcus	v5, v6, r12             // scalar
	vadcus	v15, v15, r13           // scalar
	vadcus	v10, v9, r3             // scalar
	vadcus	v7, v8, v9              // vector
	vadcus	v15, v15, v15           // vector
	vadcus	v8, v7, v6              // vector
	vadcusb	v10, v11, #1           // imm8
	vadcusb	v15, v15, #255         // imm8
	vadcusb	v5, v4, #165           // imm8
	vadd	v12, v13, #256            // imm16
	vadd	v15, v15, #65535          // imm16
	vadd	v3, v2, #42435            // imm16
	vadd	v14, v15, r13             // scalar
	vadd	v15, v15, r13             // scalar
	vadd	v1, v0, r2                // scalar
	vadd	v0, v1, v2                // vector
	vadd	v15, v15, v15             // vector
	vadd	v15, v14, v13             // vector
	vadd1	v3, v4, #256             // imm16
	vadd1	v15, v15, #65535         // imm16
	vadd1	v12, v11, #42435         // imm16
	vadd1	v5, v6, r2               // scalar
	vadd1	v15, v15, r13            // scalar
	vadd1	v10, v9, r13             // scalar
	vadd1	v7, v8, v9               // vector
	vadd1	v15, v15, v15            // vector
	vadd1	v8, v7, v6               // vector
	vadd1b	v10, v11, #1            // imm8
	vadd1b	v15, v15, #255          // imm8
	vadd1b	v5, v4, #165            // imm8
	vaddb	v12, v13, #1             // imm8
	vaddb	v15, v15, #255           // imm8
	vaddb	v3, v2, #165             // imm8
	vaddss	v14, v15, #256          // imm16
	vaddss	v15, v15, #65535        // imm16
	vaddss	v1, v0, #42435          // imm16
	vaddss	v0, v1, r3              // scalar
	vaddss	v15, v15, r13           // scalar
	vaddss	v15, v14, r12           // scalar
	vaddss	v2, v3, v4              // vector
	vaddss	v15, v15, v15           // vector
	vaddss	v13, v12, v11           // vector
	vaddssb	v5, v6, #1             // imm8
	vaddssb	v15, v15, #255         // imm8
	vaddssb	v10, v9, #165          // imm8
	vaddus	v7, v8, #256            // imm16
	vaddus	v15, v15, #65535        // imm16
	vaddus	v8, v7, #42435          // imm16
	vaddus	v9, v10, r4             // scalar
	vaddus	v15, v15, r13           // scalar
	vaddus	v6, v5, r11             // scalar
	vaddus	v11, v12, v13           // vector
	vaddus	v15, v15, v15           // vector
	vaddus	v4, v3, v2              // vector
	vaddusb	v14, v15, #1           // imm8
	vaddusb	v15, v15, #255         // imm8
	vaddusb	v1, v0, #165           // imm8
	vand	v0, v1, #256              // imm16
	vand	v15, v15, #65535          // imm16
	vand	v15, v14, #42435          // imm16
	vand	v2, v3, r5                // scalar
	vand	v15, v15, r13             // scalar
	vand	v13, v12, r10             // scalar
	vand	v4, v5, v6                // vector
	vand	v15, v15, v15             // vector
	vand	v11, v10, v9              // vector
	vandb	v7, v8, #1               // imm8
	vandb	v15, v15, #255           // imm8
	vandb	v8, v7, #165             // imm8
	vandn	v9, v10, #256            // imm16
	vandn	v15, v15, #65535         // imm16
	vandn	v6, v5, #42435           // imm16
	vandn	v11, v12, r6             // scalar
	vandn	v15, v15, r13            // scalar
	vandn	v4, v3, r9               // scalar
	vandn	v13, v14, v15            // vector
	vandn	v15, v15, v15            // vector
	vandn	v2, v1, v0               // vector
	vandnb	v0, v1, #1              // imm8
	vandnb	v15, v15, #255          // imm8
	vandnb	v15, v14, #165          // imm8
	vasr	v2, v3, #256              // imm16
	vasr	v15, v15, #65535          // imm16
	vasr	v13, v12, #42435          // imm16
	vasr	v4, v5, r7                // scalar
	vasr	v15, v15, r13             // scalar
	vasr	v11, v10, r8              // scalar
	vasr	v6, v7, v8                // vector
	vasr	v15, v15, v15             // vector
	vasr	v9, v8, v7                // vector
	vasrb	v9, v10, #1              // imm8
	vasrb	v15, v15, #255           // imm8
	vasrb	v6, v5, #165             // imm8
	vclip	v11, v12, #256           // imm16
	vclip	v15, v15, #65535         // imm16
	vclip	v4, v3, #42435           // imm16
	vclip	v13, v14, r8             // scalar
	vclip	v15, v15, r13            // scalar
	vclip	v2, v1, r7               // scalar
	vclip	v15, v0, v1              // vector
	vclip	v15, v15, v15            // vector
	vclip	v0, v15, v14             // vector
	vclipb	v2, v3, #1              // imm8
	vclipb	v15, v15, #255          // imm8
	vclipb	v13, v12, #165          // imm8
	vlsl	v4, v5, #256              // imm16
	vlsl	v15, v15, #65535          // imm16
	vlsl	v11, v10, #42435          // imm16
	vlsl	v6, v7, r9                // scalar
	vlsl	v15, v15, r13             // scalar
	vlsl	v9, v8, r6                // scalar
	vlsl	v8, v9, v10               // vector
	vlsl	v15, v15, v15             // vector
	vlsl	v7, v6, v5                // vector
	vlslb	v11, v12, #1             // imm8
	vlslb	v15, v15, #255           // imm8
	vlslb	v4, v3, #165             // imm8
	vlsr	v13, v14, #256            // imm16
	vlsr	v15, v15, #65535          // imm16
	vlsr	v2, v1, #42435            // imm16
	vlsr	v15, v0, r10              // scalar
	vlsr	v15, v15, r13             // scalar
	vlsr	v0, v15, r5               // scalar
	vlsr	v1, v2, v3                // vector
	vlsr	v15, v15, v15             // vector
	vlsr	v14, v13, v12             // vector
	vlsrb	v4, v5, #1               // imm8
	vlsrb	v15, v15, #255           // imm8
	vlsrb	v11, v10, #165           // imm8
	vmax	v6, v7, #256              // imm16
	vmax	v15, v15, #65535          // imm16
	vmax	v9, v8, #42435            // imm16
	vmax	v8, v9, r11               // scalar
	vmax	v15, v15, r13             // scalar
	vmax	v7, v6, r4                // scalar
	vmax	v10, v11, v12             // vector
	vmax	v15, v15, v15             // vector
	vmax	v5, v4, v3                // vector
	vmaxb	v13, v14, #1             // imm8
	vmaxb	v15, v15, #255           // imm8
	vmaxb	v2, v1, #165             // imm8
	vmaxs	v15, v0, #256            // imm16
	vmaxs	v15, v15, #65535         // imm16
	vmaxs	v0, v15, #42435          // imm16
	vmaxs	v1, v2, r12              // scalar
	vmaxs	v15, v15, r13            // scalar
	vmaxs	v14, v13, r3             // scalar
	vmaxs	v3, v4, v5               // vector
	vmaxs	v15, v15, v15            // vector
	vmaxs	v12, v11, v10            // vector
	vmaxsb	v6, v7, #1              // imm8
	vmaxsb	v15, v15, #255          // imm8
	vmaxsb	v9, v8, #165            // imm8
	vmin	v8, v9, #256              // imm16
	vmin	v15, v15, #65535          // imm16
	vmin	v7, v6, #42435            // imm16
	vmin	v10, v11, r13             // scalar
	vmin	v15, v15, r13             // scalar
	vmin	v5, v4, r2                // scalar
	vmin	v12, v13, v14             // vector
	vmin	v15, v15, v15             // vector
	vmin	v3, v2, v1                // vector
	vminb	v15, v0, #1              // imm8
	vminb	v15, v15, #255           // imm8
	vminb	v0, v15, #165            // imm8
	vmins	v1, v2, #256             // imm16
	vmins	v15, v15, #65535         // imm16
	vmins	v14, v13, #42435         // imm16
	vmins	v3, v4, r2               // scalar
	vmins	v15, v15, r13            // scalar
	vmins	v12, v11, r13            // scalar
	vmins	v5, v6, v7               // vector
	vmins	v15, v15, v15            // vector
	vmins	v10, v9, v8              // vector
	vminsb	v8, v9, #1              // imm8
	vminsb	v15, v15, #255          // imm8
	vminsb	v7, v6, #165            // imm8
	vor	v10, v11, #256             // imm16
	vor	v15, v15, #65535           // imm16
	vor	v5, v4, #42435             // imm16
	vor	v12, v13, r3               // scalar
	vor	v15, v15, r13              // scalar
	vor	v3, v2, r12                // scalar
	vor	v14, v15, v0               // vector
	vor	v15, v15, v15              // vector
	vor	v1, v0, v15                // vector
	vorb	v1, v2, #1                // imm8
	vorb	v15, v15, #255            // imm8
	vorb	v14, v13, #165            // imm8
	vsbc	v3, v4, #256              // imm16
	vsbc	v15, v15, #65535          // imm16
	vsbc	v12, v11, #42435          // imm16
	vsbc	v5, v6, r4                // scalar
	vsbc	v15, v15, r13             // scalar
	vsbc	v10, v9, r11              // scalar
	vsbc	v7, v8, v9                // vector
	vsbc	v15, v15, v15             // vector
	vsbc	v8, v7, v6                // vector
	vsbcb	v10, v11, #1             // imm8
	vsbcb	v15, v15, #255           // imm8
	vsbcb	v5, v4, #165             // imm8
	vsbcss	v12, v13, #256          // imm16
	vsbcss	v15, v15, #65535        // imm16
	vsbcss	v3, v2, #42435          // imm16
	vsbcss	v14, v15, r5            // scalar
	vsbcss	v15, v15, r13           // scalar
	vsbcss	v1, v0, r10             // scalar
	vsbcss	v0, v1, v2              // vector
	vsbcss	v15, v15, v15           // vector
	vsbcss	v15, v14, v13           // vector
	vsbcssb	v3, v4, #1             // imm8
	vsbcssb	v15, v15, #255         // imm8
	vsbcssb	v12, v11, #165         // imm8
	vsbcus	v5, v6, #256            // imm16
	vsbcus	v15, v15, #65535        // imm16
	vsbcus	v10, v9, #42435         // imm16
	vsbcus	v7, v8, r6              // scalar
	vsbcus	v15, v15, r13           // scalar
	vsbcus	v8, v7, r9              // scalar
	vsbcus	v9, v10, v11            // vector
	vsbcus	v15, v15, v15           // vector
	vsbcus	v6, v5, v4              // vector
	vsbcusb	v12, v13, #1           // imm8
	vsbcusb	v15, v15, #255         // imm8
	vsbcusb	v3, v2, #165           // imm8
	vsub	v14, v15, #256            // imm16
	vsub	v15, v15, #65535          // imm16
	vsub	v1, v0, #42435            // imm16
	vsub	v0, v1, r7                // scalar
	vsub	v15, v15, r13             // scalar
	vsub	v15, v14, r8              // scalar
	vsub	v2, v3, v4                // vector
	vsub	v15, v15, v15             // vector
	vsub	v13, v12, v11             // vector
	vsubb	v5, v6, #1               // imm8
	vsubb	v15, v15, #255           // imm8
	vsubb	v10, v9, #165            // imm8
	vsubss	v7, v8, #256            // imm16
	vsubss	v15, v15, #65535        // imm16
	vsubss	v8, v7, #42435          // imm16
	vsubss	v9, v10, r8             // scalar
	vsubss	v15, v15, r13           // scalar
	vsubss	v6, v5, r7              // scalar
	vsubss	v11, v12, v13           // vector
	vsubss	v15, v15, v15           // vector
	vsubss	v4, v3, v2              // vector
	vsubssb	v14, v15, #1           // imm8
	vsubssb	v15, v15, #255         // imm8
	vsubssb	v1, v0, #165           // imm8
	vsubus	v0, v1, #256            // imm16
	vsubus	v15, v15, #65535        // imm16
	vsubus	v15, v14, #42435        // imm16
	vsubus	v2, v3, r9              // scalar
	vsubus	v15, v15, r13           // scalar
	vsubus	v13, v12, r6            // scalar
	vsubus	v4, v5, v6              // vector
	vsubus	v15, v15, v15           // vector
	vsubus	v11, v10, v9            // vector
	vsubusb	v7, v8, #1             // imm8
	vsubusb	v15, v15, #255         // imm8
	vsubusb	v8, v7, #165           // imm8
	vxor	v9, v10, #256             // imm16
	vxor	v15, v15, #65535          // imm16
	vxor	v6, v5, #42435            // imm16
	vxor	v11, v12, r10             // scalar
	vxor	v15, v15, r13             // scalar
	vxor	v4, v3, r5                // scalar
	vxor	v13, v14, v15             // vector
	vxor	v15, v15, v15             // vector
	vxor	v2, v1, v0                // vector
	vxorb	v0, v1, #1               // imm8
	vxorb	v15, v15, #255           // imm8
	vxorb	v15, v14, #165           // imm8

// ---- Vector: multiplication (4.3) ----------------------------------

	vmac	v2, v3, #256              // imm16
	vmac	v15, v15, #65535          // imm16
	vmac	v13, v12, #42435          // imm16
	vmac	v4, v5, r11               // scalar
	vmac	v15, v15, r13             // scalar
	vmac	v11, v10, r4              // scalar
	vmac	v6, v7, v8                // vector
	vmac	v15, v15, v15             // vector
	vmac	v9, v8, v7                // vector
	vmacb	v9, v10, #1              // imm8
	vmacb	v15, v15, #255           // imm8
	vmacb	v6, v5, #165             // imm8
	vmacss	v11, v12, #256          // imm16
	vmacss	v15, v15, #65535        // imm16
	vmacss	v4, v3, #42435          // imm16
	vmacss	v13, v14, r12           // scalar
	vmacss	v15, v15, r13           // scalar
	vmacss	v2, v1, r3              // scalar
	vmacss	v15, v0, v1             // vector
	vmacss	v15, v15, v15           // vector
	vmacss	v0, v15, v14            // vector
	vmacssb	v2, v3, #1             // imm8
	vmacssb	v15, v15, #255         // imm8
	vmacssb	v13, v12, #165         // imm8
	vmacus	v4, v5, #256            // imm16
	vmacus	v15, v15, #65535        // imm16
	vmacus	v11, v10, #42435        // imm16
	vmacus	v6, v7, r13             // scalar
	vmacus	v15, v15, r13           // scalar
	vmacus	v9, v8, r2              // scalar
	vmacus	v8, v9, v10             // vector
	vmacus	v15, v15, v15           // vector
	vmacus	v7, v6, v5              // vector
	vmacusb	v11, v12, #1           // imm8
	vmacusb	v15, v15, #255         // imm8
	vmacusb	v4, v3, #165           // imm8
	vmul	v13, v14, #256            // imm16
	vmul	v15, v15, #65535          // imm16
	vmul	v2, v1, #42435            // imm16
	vmul	v15, v0, r2               // scalar
	vmul	v15, v15, r13             // scalar
	vmul	v0, v15, r13              // scalar
	vmul	v1, v2, v3                // vector
	vmul	v15, v15, v15             // vector
	vmul	v14, v13, v12             // vector
	vmulb	v4, v5, #1               // imm8
	vmulb	v15, v15, #255           // imm8
	vmulb	v11, v10, #165           // imm8

// ---- Vector: selection (4.4) ---------------------------------------

	vsel0	v6, v7, v8               // vector
	vsel0	v15, v15, v15            // vector
	vsel0	v9, v8, v7               // vector
	vsel1	v9, v10, v11             // vector
	vsel1	v15, v15, v15            // vector
	vsel1	v6, v5, v4               // vector
	vsel2	v12, v13, v14            // vector
	vsel2	v15, v15, v15            // vector
	vsel2	v3, v2, v1               // vector
	vsel3	v15, v0, v1              // vector
	vsel3	v15, v15, v15            // vector
	vsel3	v0, v15, v14             // vector

// ---- Vector: one source, control (4.5) -----------------------------

	vend                                 // none
	vmir	v2, v3                    // vector
	vmir	v15, v15                  // vector
	vmir	v13, v12                  // vector
	vmov	v4, #256                  // imm16
	vmov	v15, #65535               // imm16
	vmov	v11, #42435               // imm16
	vmov	v5, r3                    // scalar
	vmov	v15, r13                  // scalar
	vmov	v10, r12                  // scalar
	vmov	v6, v7                    // vector
	vmov	v15, v15                  // vector
	vmov	v9, v8                    // vector
	vmovb	v8, #1                   // imm8
	vmovb	v15, #255                // imm8
	vmovb	v7, #165                 // imm8
	vneg	v9, #256                  // imm16
	vneg	v15, #65535               // imm16
	vneg	v6, #42435                // imm16
	vneg	v10, r4                   // scalar
	vneg	v15, r13                  // scalar
	vneg	v5, r11                   // scalar
	vneg	v11, v12                  // vector
	vneg	v15, v15                  // vector
	vneg	v4, v3                    // vector
	vnegb	v13, #1                  // imm8
	vnegb	v15, #255                // imm8
	vnegb	v2, #165                 // imm8
	vnot	v14, #256                 // imm16
	vnot	v15, #65535               // imm16
	vnot	v1, #42435                // imm16
	vnot	v15, r5                   // scalar
	vnot	v15, r13                  // scalar
	vnot	v0, r10                   // scalar
	vnot	v0, v1                    // vector
	vnot	v15, v15                  // vector
	vnot	v15, v14                  // vector
	vnotb	v2, #1                   // imm8
	vnotb	v15, #255                // imm8
	vnotb	v13, #165                // imm8
	vsat	v3, #256                  // imm16
	vsat	v15, #65535               // imm16
	vsat	v12, #42435               // imm16
	vsat	v4, r6                    // scalar
	vsat	v15, r13                  // scalar
	vsat	v11, r9                   // scalar
	vsat	v5, v6                    // vector
	vsat	v15, v15                  // vector
	vsat	v10, v9                   // vector
	vsatb	v7, #1                   // imm8
	vsatb	v15, #255                // imm8
	vsatb	v8, #165                 // imm8
	vsext	v8, v9                   // vector
	vsext	v15, v15                 // vector
	vsext	v7, v6                   // vector
	vsync                                // none
	vtrans                               // none
	vzext	v10, v11                 // vector
	vzext	v15, v15                 // vector
	vzext	v5, v4                   // vector

// ---- Vector: comparison (4.6) --------------------------------------

	vsbm	#153, #0                  // mask
	vsbm	#255, #15                 // mask
	vsbm	#102, #15                 // mask
	vseq	v12, #256, #0             // imm16
	vseq	v15, #65535, #15          // imm16
	vseq	v3, #42435, #15           // imm16
	vseq	v13, r7, #0               // scalar
	vseq	v15, r13, #15             // scalar
	vseq	v2, r8, #15               // scalar
	vseq	v14, v15, #0              // vector
	vseq	v15, v15, #15             // vector
	vseq	v1, v0, #15               // vector
	vseqb	v0, #1, #0               // imm8
	vseqb	v15, #255, #15           // imm8
	vseqb	v15, #165, #15           // imm8
	vsge	v1, #256, #0              // imm16
	vsge	v15, #65535, #15          // imm16
	vsge	v14, #42435, #15          // imm16
	vsge	v2, r8, #0                // scalar
	vsge	v15, r13, #15             // scalar
	vsge	v13, r7, #15              // scalar
	vsge	v3, v4, #0                // vector
	vsge	v15, v15, #15             // vector
	vsge	v12, v11, #15             // vector
	vsgeb	v5, #1, #0               // imm8
	vsgeb	v15, #255, #15           // imm8
	vsgeb	v10, #165, #15           // imm8
	vsgt	v6, #256, #0              // imm16
	vsgt	v15, #65535, #15          // imm16
	vsgt	v9, #42435, #15           // imm16
	vsgt	v7, r9, #0                // scalar
	vsgt	v15, r13, #15             // scalar
	vsgt	v8, r6, #15               // scalar
	vsgt	v8, v9, #0                // vector
	vsgt	v15, v15, #15             // vector
	vsgt	v7, v6, #15               // vector
	vsgtb	v10, #1, #0              // imm8
	vsgtb	v15, #255, #15           // imm8
	vsgtb	v5, #165, #15            // imm8
	vshi	v11, #256, #0             // imm16
	vshi	v15, #65535, #15          // imm16
	vshi	v4, #42435, #15           // imm16
	vshi	v12, r10, #0              // scalar
	vshi	v15, r13, #15             // scalar
	vshi	v3, r5, #15               // scalar
	vshi	v13, v14, #0              // vector
	vshi	v15, v15, #15             // vector
	vshi	v2, v1, #15               // vector
	vshib	v15, #1, #0              // imm8
	vshib	v15, #255, #15           // imm8
	vshib	v0, #165, #15            // imm8
	vshs	v0, #256, #0              // imm16
	vshs	v15, #65535, #15          // imm16
	vshs	v15, #42435, #15          // imm16
	vshs	v1, r11, #0               // scalar
	vshs	v15, r13, #15             // scalar
	vshs	v14, r4, #15              // scalar
	vshs	v2, v3, #0                // vector
	vshs	v15, v15, #15             // vector
	vshs	v13, v12, #15             // vector
	vshsb	v4, #1, #0               // imm8
	vshsb	v15, #255, #15           // imm8
	vshsb	v11, #165, #15           // imm8
	vsle	v5, #256, #0              // imm16
	vsle	v15, #65535, #15          // imm16
	vsle	v10, #42435, #15          // imm16
	vsle	v6, r12, #0               // scalar
	vsle	v15, r13, #15             // scalar
	vsle	v9, r3, #15               // scalar
	vsle	v7, v8, #0                // vector
	vsle	v15, v15, #15             // vector
	vsle	v8, v7, #15               // vector
	vsleb	v9, #1, #0               // imm8
	vsleb	v15, #255, #15           // imm8
	vsleb	v6, #165, #15            // imm8
	vslo	v10, #256, #0             // imm16
	vslo	v15, #65535, #15          // imm16
	vslo	v5, #42435, #15           // imm16
	vslo	v11, r13, #0              // scalar
	vslo	v15, r13, #15             // scalar
	vslo	v4, r2, #15               // scalar
	vslo	v12, v13, #0              // vector
	vslo	v15, v15, #15             // vector
	vslo	v3, v2, #15               // vector
	vslob	v14, #1, #0              // imm8
	vslob	v15, #255, #15           // imm8
	vslob	v1, #165, #15            // imm8
	vsls	v15, #256, #0             // imm16
	vsls	v15, #65535, #15          // imm16
	vsls	v0, #42435, #15           // imm16
	vsls	v0, r2, #0                // scalar
	vsls	v15, r13, #15             // scalar
	vsls	v15, r13, #15             // scalar
	vsls	v1, v2, #0                // vector
	vsls	v15, v15, #15             // vector
	vsls	v14, v13, #15             // vector
	vslsb	v3, #1, #0               // imm8
	vslsb	v15, #255, #15           // imm8
	vslsb	v12, #165, #15           // imm8
	vslt	v4, #256, #0              // imm16
	vslt	v15, #65535, #15          // imm16
	vslt	v11, #42435, #15          // imm16
	vslt	v5, r3, #0                // scalar
	vslt	v15, r13, #15             // scalar
	vslt	v10, r12, #15             // scalar
	vslt	v6, v7, #0                // vector
	vslt	v15, v15, #15             // vector
	vslt	v9, v8, #15               // vector
	vsltb	v8, #1, #0               // imm8
	vsltb	v15, #255, #15           // imm8
	vsltb	v7, #165, #15            // imm8
	vsne	v9, #256, #0              // imm16
	vsne	v15, #65535, #15          // imm16
	vsne	v6, #42435, #15           // imm16
	vsne	v10, r4, #0               // scalar
	vsne	v15, r13, #15             // scalar
	vsne	v5, r11, #15              // scalar
	vsne	v11, v12, #0              // vector
	vsne	v15, v15, #15             // vector
	vsne	v4, v3, #15               // vector
	vsneb	v13, #1, #0              // imm8
	vsneb	v15, #255, #15           // imm8
	vsneb	v2, #165, #15            // imm8
	vsteq	v14, #256, #0            // imm16
	vsteq	v15, #65535, #15         // imm16
	vsteq	v1, #42435, #15          // imm16
	vsteq	v15, r5, #0              // scalar
	vsteq	v15, r13, #15            // scalar
	vsteq	v0, r10, #15             // scalar
	vsteq	v0, v1, #0               // vector
	vsteq	v15, v15, #15            // vector
	vsteq	v15, v14, #15            // vector
	vsteqb	v2, #1, #0              // imm8
	vsteqb	v15, #255, #15          // imm8
	vsteqb	v13, #165, #15          // imm8
	vstne	v3, #256, #0             // imm16
	vstne	v15, #65535, #15         // imm16
	vstne	v12, #42435, #15         // imm16
	vstne	v4, r6, #0               // scalar
	vstne	v15, r13, #15            // scalar
	vstne	v11, r9, #15             // scalar
	vstne	v5, v6, #0               // vector
	vstne	v15, v15, #15            // vector
	vstne	v10, v9, #15             // vector
	vstneb	v7, #1, #0              // imm8
	vstneb	v15, #255, #15          // imm8
	vstneb	v8, #165, #15           // imm8

// ---- Vector: single lanes (4.7) ------------------------------------

	vmov	v8[2], #256               // imm16
	vmov	v15[7], #65535            // imm16
	vmov	v7[5], #42435             // imm16
	vmov	r1, v9[2]                 // lane-to-gpr
	vmov	r15, v15[7]               // lane-to-gpr
	vmov	r14, v6[5]                // lane-to-gpr
	vmov	v10[2], r8                // scalar
	vmov	v15[7], r13               // scalar
	vmov	v5[5], r7                 // scalar
	vmov	v11[2], v12               // vector
	vmov	v15[7], v15               // vector
	vmov	v4[5], v3                 // vector
	vmovb	v13[2], #1               // imm8
	vmovb	v15[7], #255             // imm8
	vmovb	v2[5], #165              // imm8
	vrep	v14, v15[2]               // lane
	vrep	v15, v15[7]               // lane
	vrep	v1, v0[5]                 // lane

// ---- Vector: loads and stores (4.8) --------------------------------

	vfld	v0, [r3]                  // memory
	vfld	v15, [r15]                // memory
	vfld	v15, [r12]                // memory
	vfld	v1, [r4++]                // memory-postinc
	vfld	v15, [r15++]              // memory-postinc
	vfld	v14, [r11++]              // memory-postinc
	vfldb	v2, [r5]                 // memory
	vfldb	v15, [r15]               // memory
	vfldb	v13, [r10]               // memory
	vfldb	v3, [r6++]               // memory-postinc
	vfldb	v15, [r15++]             // memory-postinc
	vfldb	v12, [r9++]              // memory-postinc
	vfst	#256, [r7]                // imm16-store
	vfst	#65535, [r15]             // imm16-store
	vfst	#42435, [r8]              // imm16-store
	vfst	#256, [r8++]              // imm16-store-postinc
	vfst	#65535, [r15++]           // imm16-store-postinc
	vfst	#42435, [r7++]            // imm16-store-postinc
	vfst	v4, [r9]                  // memory
	vfst	v15, [r15]                // memory
	vfst	v11, [r6]                 // memory
	vfst	v5, [r10++]               // memory-postinc
	vfst	v15, [r15++]              // memory-postinc
	vfst	v10, [r5++]               // memory-postinc
	vfst	r5, [r12]                 // scalar-store
	vfst	r13, [r15]                // scalar-store
	vfst	r10, [r3]                 // scalar-store
	vfst	r7, [r14++]               // scalar-store-postinc
	vfst	r13, [r15++]              // scalar-store-postinc
	vfst	r8, [r1++]                // scalar-store-postinc
	vfstb	#1, [r15]                // imm8-store
	vfstb	#255, [r15]              // imm8-store
	vfstb	#165, [r0]               // imm8-store
	vfstb	#1, [r0++]               // imm8-store-postinc
	vfstb	#255, [r15++]            // imm8-store-postinc
	vfstb	#165, [r15++]            // imm8-store-postinc
	vfstb	v6, [r1]                 // memory
	vfstb	v15, [r15]               // memory
	vfstb	v9, [r14]                // memory
	vfstb	v7, [r2++]               // memory-postinc
	vfstb	v15, [r15++]             // memory-postinc
	vfstb	v8, [r13++]              // memory-postinc
	vfstb	r13, [r4]                // scalar-store
	vfstb	r13, [r15]               // scalar-store
	vfstb	r2, [r11]                // scalar-store
	vfstb	r3, [r6++]               // scalar-store-postinc
	vfstb	r13, [r15++]             // scalar-store-postinc
	vfstb	r12, [r9++]              // scalar-store-postinc

// ---- Vector: tail byte (4.9) ---------------------------------------

	vdint	v8, v11, v9, v10         // vector
	vdint	v15, v15, v15, v15       // vector
	vdint	v7, v4, v6, v5           // vector
	vint	v12, v15, v13, v14        // vector
	vint	v15, v15, v15, v15        // vector
	vint	v3, v0, v2, v1            // vector
	vlrot	v2, v0, v1, #0           // imm4
	vlrot	v15, v15, v15, #15       // imm4
	vlrot	v13, v15, v14, #15       // imm4
	vlrot	v5, v3, v4, r7           // scalar
	vlrot	v15, v15, v15, r15       // scalar
	vlrot	v10, v12, v11, r8        // scalar
	vmacl	v6, v8, v7, #256         // imm16
	vmacl	v15, v15, v15, #65535    // imm16
	vmacl	v9, v7, v8, #42435       // imm16
	vmacl	v9, v11, v10, r6         // scalar
	vmacl	v15, v15, v15, r13       // scalar
	vmacl	v6, v4, v5, r9           // scalar
	vmacl	v12, v15, v13, v14       // vector
	vmacl	v15, v15, v15, v15       // vector
	vmacl	v3, v0, v2, v1           // vector
	vmaclb	v0, v2, v1, #1          // imm8
	vmaclb	v15, v15, v15, #255     // imm8
	vmaclb	v15, v13, v14, #165     // imm8
	vmacls	v3, v5, v4, #256        // imm16
	vmacls	v15, v15, v15, #65535   // imm16
	vmacls	v12, v10, v11, #42435   // imm16
	vmacls	v6, v8, v7, r7          // scalar
	vmacls	v15, v15, v15, r13      // scalar
	vmacls	v9, v7, v8, r8          // scalar
	vmacls	v9, v12, v10, v11       // vector
	vmacls	v15, v15, v15, v15      // vector
	vmacls	v6, v3, v5, v4          // vector
	vmaclsb	v13, v15, v14, #1      // imm8
	vmaclsb	v15, v15, v15, #255    // imm8
	vmaclsb	v2, v0, v1, #165       // imm8
	vmaclss	v0, v2, v1, #256       // imm16
	vmaclss	v15, v15, v15, #65535  // imm16
	vmaclss	v15, v13, v14, #42435  // imm16
	vmaclss	v3, v5, v4, r8         // scalar
	vmaclss	v15, v15, v15, r13     // scalar
	vmaclss	v12, v10, v11, r7      // scalar
	vmaclss	v6, v9, v7, v8         // vector
	vmaclss	v15, v15, v15, v15     // vector
	vmaclss	v9, v6, v8, v7         // vector
	vmaclssb	v10, v12, v11, #1     // imm8
	vmaclssb	v15, v15, v15, #255   // imm8
	vmaclssb	v5, v3, v4, #165      // imm8
	vmaclssc	v13, v15, v14, #256   // imm16
	vmaclssc	v15, v15, v15, #65535 // imm16
	vmaclssc	v2, v0, v1, #42435    // imm16
	vmaclssc	v0, v2, v1, r9        // scalar
	vmaclssc	v15, v15, v15, r13    // scalar
	vmaclssc	v15, v13, v14, r6     // scalar
	vmaclssc	v3, v6, v4, v5        // vector
	vmaclssc	v15, v15, v15, v15    // vector
	vmaclssc	v12, v9, v11, v10     // vector
	vmaclsscb	v7, v9, v8, #1       // imm8
	vmaclsscb	v15, v15, v15, #255  // imm8
	vmaclsscb	v8, v6, v7, #165     // imm8
	vmaclus	v10, v12, v11, #256    // imm16
	vmaclus	v15, v15, v15, #65535  // imm16
	vmaclus	v5, v3, v4, #42435     // imm16
	vmaclus	v13, v15, v14, r10     // scalar
	vmaclus	v15, v15, v15, r13     // scalar
	vmaclus	v2, v0, v1, r5         // scalar
	vmaclus	v0, v3, v1, v2         // vector
	vmaclus	v15, v15, v15, v15     // vector
	vmaclus	v15, v12, v14, v13     // vector
	vmaclusb	v4, v6, v5, #1        // imm8
	vmaclusb	v15, v15, v15, #255   // imm8
	vmaclusb	v11, v9, v10, #165    // imm8
	vmaclusc	v7, v9, v8, #256      // imm16
	vmaclusc	v15, v15, v15, #65535 // imm16
	vmaclusc	v8, v6, v7, #42435    // imm16
	vmaclusc	v10, v12, v11, r11    // scalar
	vmaclusc	v15, v15, v15, r13    // scalar
	vmaclusc	v5, v3, v4, r4        // scalar
	vmaclusc	v13, v0, v14, v15     // vector
	vmaclusc	v15, v15, v15, v15    // vector
	vmaclusc	v2, v15, v1, v0       // vector
	vmacluscb	v1, v3, v2, #1       // imm8
	vmacluscb	v15, v15, v15, #255  // imm8
	vmacluscb	v14, v12, v13, #165  // imm8
	vmull	v4, v6, v5, #256         // imm16
	vmull	v15, v15, v15, #65535    // imm16
	vmull	v11, v9, v10, #42435     // imm16
	vmull	v7, v9, v8, r12          // scalar
	vmull	v15, v15, v15, r13       // scalar
	vmull	v8, v6, v7, r3           // scalar
	vmull	v10, v13, v11, v12       // vector
	vmull	v15, v15, v15, v15       // vector
	vmull	v5, v2, v4, v3           // vector
	vmullb	v14, v0, v15, #1        // imm8
	vmullb	v15, v15, v15, #255     // imm8
	vmullb	v1, v15, v0, #165       // imm8
	vmulls	v1, v3, v2, #256        // imm16
	vmulls	v15, v15, v15, #65535   // imm16
	vmulls	v14, v12, v13, #42435   // imm16
	vmulls	v4, v6, v5, r13         // scalar
	vmulls	v15, v15, v15, r13      // scalar
	vmulls	v11, v9, v10, r2        // scalar
	vmulls	v7, v10, v8, v9         // vector
	vmulls	v15, v15, v15, v15      // vector
	vmulls	v8, v5, v7, v6          // vector
	vmullsb	v11, v13, v12, #1      // imm8
	vmullsb	v15, v15, v15, #255    // imm8
	vmullsb	v4, v2, v3, #165       // imm8
	vrot	v0, v14, v15, #0          // imm4
	vrot	v15, v15, v15, #15        // imm4
	vrot	v15, v1, v0, #15          // imm4
	vrot	v3, v1, v2, r0            // scalar
	vrot	v15, v15, v15, r15        // scalar
	vrot	v12, v14, v13, r15        // scalar

// ---- Alternative spellings (5.4) -----------------------------------

	nop                                  // same as mov r0, r0
	rts                                  // same as jmp r14
	mov	r3, sr                     // same as mfsr r3
	mov	sr, r3                     // same as mtsr r3
	mov	r3, c9                     // same as mfcr r3, #9
	mov	c2, r3                     // same as mtcr r3, #2
	mov	r3, vbr                    // same as mfcr r3, #0
	mov	r3, epc                    // same as mfcr r3, #1
	mov	far, r3                    // same as mtcr r3, #2
	mov	r1, #-1                    // same as movn r1, #0
	mov	r1, #0xff000000            // same as movn r1, #0xffffff
	mov	r1, #-257                  // same as movn r1, #256
	add	lr, #1                     // same as add r14, #1
	MOV	R1, SP                     // same as mov r1, r15
	ld	r1, [r2]                    // same as ld r1, [r2, #0]
	stb	r1, [sp]                   // same as stb r1, [r15, #0]
	push	lr-lr                     // same as push r14-r14
	vadd	v1, v2, #7                // same as vaddb v1, v2, #7
	vadd	v1, v2, #256              // same as vadd v1, v2, #0x100
	vseq	v1, #9, #3                // same as vseqb v1, #9, #3
	vmov	v1[2], #5                 // same as vmovb v1[2], #5
	vmaxu	v1, v2, v3               // same as vmax v1, v2, v3
	vminu	v1, v2, r3               // same as vmin v1, v2, r3
	vmullu	v1, v2, v3, v4          // same as vmull v1, v2, v3, v4
	vmaclu	v1, v2, v3, v4          // same as vmacl v1, v2, v3, v4
	bge	r1, r2, 1f                 // same as ble r2, r1, target
	nop
1:
	bgt	r1, r2, 1f                 // same as blt r2, r1, target
	nop
1:
	bhi	r1, r2, 1f                 // same as blo r2, r1, target
	nop
1:
	bhs	r1, r2, 1f                 // same as bls r2, r1, target
	nop
1:
	bgt	r1, #5, 1f                 // same as bge r1, #6, target
	nop
1:
	bhi	r1, #5, 1f                 // same as bhs r1, #6, target
	nop
1:
	ble	r1, #5, 1f                 // same as blt r1, #6, target
	nop
1:
	bls	r1, #5, 1f                 // same as blo r1, #6, target
	nop
1:
	bls	r1, #11, 1f                // same as blo r1, #12, target
	nop
1:
	beq	r1, #0, 1f                 // same as beq r1, target
	nop
1:
	bne	r1, #0, 1f                 // same as bne r1, target
	nop
1:
	beq	r2, r1, 1f                 // same as beq r1, r2, target
	nop
1:
	bne	r1, r2, 1f                 // same as bne r2, r1, target
	nop
1:
	beq	r3, r3, 1f                 // same as br target
	nop
1:
	ble	r3, r3, 1f                 // same as br target
	nop
1:
	bls	r3, r3, 1f                 // same as br target
	nop
1:

// ---- Symbols and data ----------------------------------------------

	mov	r1, #far_symbol            // becomes lpc
	add	r1, #far_symbol            // absolute address, 4-byte extension
	ld	r1, [r2, #far_symbol]       // absolute address, 4-byte extension
	jsr	#far_symbol                // absolute address, 4-byte extension
	beq	r1, #far_symbol, 1f        // absolute address, 4-byte extension
	nop
1:
	.byte	0x12
	.short	0x1234
	.word	0x1234                   // 2 bytes on this target
	.long	0x12345678
	.quad	0x123456789abcdef0
	.float	1.5
	.double	-2.75
	.long	far_symbol
	.long	far_symbol + 4
	.long	far_symbol - .           // relative to the word itself
text_end:
	rts

	.section .far,"ax"
	.global	far_symbol
far_symbol:			// placed at 0x100000 by the linker
	rts
