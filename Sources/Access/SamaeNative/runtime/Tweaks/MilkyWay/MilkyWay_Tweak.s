	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_createWindowForApp
lCPI0_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_createWindowForApp
	.p2align	2
_mw_createWindowForApp:                 ; @mw_createWindowForApp
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	cbz	x19, LBB0_5
; %bb.1:
	stp	x19, x20, [sp]
Lloh0:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x20, #0
	csel	x2, x19, x20, eq
Lloh4:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh8:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh9:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh12:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
Lloh13:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB0_3
; %bb.2:
	bl	_mw_followActiveDisplay
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x22, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh14:
	adrp	x9, lCPI0_0@PAGE
Lloh15:
	ldr	d0, [x9, lCPI0_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh16:
	adrp	x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGE
Lloh17:
	add	x8, x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #64]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #72]
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	_dispatch_after
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	ldr	x0, [sp, #64]
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
	b	LBB0_4
LBB0_3:
Lloh18:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh19:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_rl_log
LBB0_4:
	mov	x0, x21
	bl	_objc_release
LBB0_5:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdrp	Lloh8, Lloh10
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdd	Lloh18, Lloh19
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_followActiveDisplay
_mw_followActiveDisplay:                ; @mw_followActiveDisplay
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.222@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.222@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x19, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB1_3
; %bb.1:
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cmp	x21, x20
	b.eq	LBB1_3
; %bb.2:
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	bl	_objc_msgSend
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	str	x20, [sp]
Lloh34:
	adrp	x0, l__unnamed_cfstring_.233@PAGE
Lloh35:
	add	x0, x0, l__unnamed_cfstring_.233@PAGEOFF
	bl	_rl_log
LBB1_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp444
	brk	#0xc471
Ltmp444:
	b	_objc_release
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __mw_createWindowForApp_block_invoke
lCPI2_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___mw_createWindowForApp_block_invoke:  ; @__mw_createWindowForApp_block_invoke
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #464
	stp	x28, x27, [sp, #368]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #384]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #400]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #416]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #432]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #448]            ; 16-byte Folded Spill
	add	x29, sp, #448
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x9, x0
Lloh36:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh37:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh38:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh39:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh40:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
	str	x9, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x2, [x9, #32]
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh42:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp0:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	mov	x19, x0
	str	x0, [sp]
Lloh43:
	adrp	x0, l__unnamed_cfstring_.16@PAGE
Lloh44:
	add	x0, x0, l__unnamed_cfstring_.16@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB2_5
LBB2_2:
Lloh45:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh46:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
Lloh49:
	adrp	x0, l__unnamed_cfstring_.236@PAGE
Lloh50:
	add	x0, x0, l__unnamed_cfstring_.236@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB2_12
; %bb.3:
	mov	x19, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.238@PAGE
Lloh52:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.238@PAGEOFF]
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.240@PAGE
Lloh54:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.240@PAGEOFF]
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	cbz	w0, LBB2_9
; %bb.4:
	mov	x0, x19
	bl	_objc_alloc
Lloh55:
	adrp	x3, l__unnamed_cfstring_.243@PAGE
Lloh56:
	add	x3, x3, l__unnamed_cfstring_.243@PAGEOFF
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	b	LBB2_11
LBB2_5:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #40]
	cbz	x2, LBB2_8
; %bb.6:
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
Ltmp2:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp3:
; %bb.7:
	mov	x19, x0
	str	x0, [sp]
Lloh59:
	adrp	x0, l__unnamed_cfstring_.19@PAGE
Lloh60:
	add	x0, x0, l__unnamed_cfstring_.19@PAGEOFF
	bl	_rl_log
	cbnz	x19, LBB2_2
LBB2_8:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	str	x8, [sp]
Lloh61:
	adrp	x0, l__unnamed_cfstring_.22@PAGE
Lloh62:
	add	x0, x0, l__unnamed_cfstring_.22@PAGEOFF
	bl	_rl_log
	b	LBB2_150
LBB2_9:
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.245@PAGE
Lloh64:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.245@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	cbz	w0, LBB2_12
; %bb.10:
	mov	x0, x19
	bl	_objc_alloc
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
LBB2_11:
	mov	x20, x0
	b	LBB2_13
LBB2_12:
	mov	x20, #0                         ; =0x0
LBB2_13:
	str	x22, [sp, #64]                  ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	str	x20, [sp]
Lloh65:
	adrp	x0, l__unnamed_cfstring_.27@PAGE
Lloh66:
	add	x0, x0, l__unnamed_cfstring_.27@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB2_42
; %bb.14:
Lloh67:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh68:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp4:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp5:
; %bb.15:
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
	cbz	x22, LBB2_41
; %bb.16:
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh70:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB2_41
; %bb.17:
Ltmp6:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp7:
; %bb.18:
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
Ltmp8:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp9:
; %bb.19:
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh74:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	ldr	x21, [sp, #32]                  ; 8-byte Folded Reload
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	str	x0, [sp]
Lloh75:
	adrp	x0, l__unnamed_cfstring_.36@PAGE
Lloh76:
	add	x0, x0, l__unnamed_cfstring_.36@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB2_38
; %bb.20:
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh78:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov	x0, x20
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB2_38
; %bb.21:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x21
	bl	_objc_retain
	mov	x26, x0
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp10:
	add	x2, sp, #144
	add	x3, sp, #224
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp11:
; %bb.22:
	mov	x28, x0
	cbz	x0, LBB2_36
; %bb.23:
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
LBB2_24:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_25 Depth 2
	mov	x23, #0                         ; =0x0
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh82:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh84:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh86:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
LBB2_25:                                ;   Parent Loop BB2_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB2_27
; %bb.26:                               ;   in Loop: Header=BB2_25 Depth=2
Ltmp12:
	mov	x0, x26
	bl	_objc_enumerationMutation
Ltmp13:
LBB2_27:                                ;   in Loop: Header=BB2_25 Depth=2
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x23, lsl #3]
Ltmp14:
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp15:
; %bb.28:                               ;   in Loop: Header=BB2_25 Depth=2
	mov	x22, x0
	cbz	x0, LBB2_32
; %bb.29:                               ;   in Loop: Header=BB2_25 Depth=2
Ltmp16:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp17:
; %bb.30:                               ;   in Loop: Header=BB2_25 Depth=2
Ltmp18:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp19:
; %bb.31:                               ;   in Loop: Header=BB2_25 Depth=2
Ltmp20:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
Ltmp21:
LBB2_32:                                ;   in Loop: Header=BB2_25 Depth=2
Ltmp22:
	mov	x0, x22
	bl	_objc_release
Ltmp23:
; %bb.33:                               ;   in Loop: Header=BB2_25 Depth=2
	add	x23, x23, #1
	subs	x28, x28, #1
	b.ne	LBB2_25
; %bb.34:                               ;   in Loop: Header=BB2_24 Depth=1
Ltmp24:
	add	x2, sp, #144
	add	x3, sp, #224
	mov	x0, x26
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp25:
; %bb.35:                               ;   in Loop: Header=BB2_24 Depth=1
	mov	x28, x0
	cbnz	x0, LBB2_24
LBB2_36:
Ltmp26:
	mov	x0, x26
	bl	_objc_release
Ltmp27:
; %bb.37:
	ldr	x21, [sp, #32]                  ; 8-byte Folded Reload
LBB2_38:
Ltmp28:
	mov	x0, x21
	bl	_objc_release
Ltmp29:
; %bb.39:
Ltmp30:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp31:
; %bb.40:
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
LBB2_41:
	mov	x0, x20
	bl	_objc_retain
	mov	x21, x0
Ltmp32:
	mov	x0, x22
	bl	_objc_release
Ltmp33:
	b	LBB2_44
LBB2_42:
Lloh87:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh88:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp34:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp35:
; %bb.43:
	mov	x21, x0
	cbz	x0, LBB2_129
LBB2_44:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #48]
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh92:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp36:
	bl	_objc_msgSend
Ltmp37:
; %bb.45:
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Ltmp38:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp39:
; %bb.46:
Lloh95:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh96:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp40:
	bl	_objc_alloc
Ltmp41:
; %bb.47:
	ldp	x4, x22, [sp, #64]              ; 16-byte Folded Reload
	ldr	x3, [x22, #32]!
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh98:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp42:
	mov	x2, x21
	bl	_objc_msgSend
Ltmp43:
; %bb.48:
Ltmp44:
	mov	x24, x0
Lloh99:
	adrp	x0, l__unnamed_cfstring_.61@PAGE
Lloh100:
	add	x0, x0, l__unnamed_cfstring_.61@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp45:
; %bb.49:
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh102:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp46:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp47:
; %bb.50:
	mov	x19, x0
	ldr	x2, [x22]
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh104:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp48:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp49:
; %bb.51:
Ltmp50:
	mov	x0, x19
	bl	_objc_release
Ltmp51:
; %bb.52:
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp52:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp53:
; %bb.53:
	mov	x19, x0
	mov	x22, x0
	cbnz	x0, LBB2_55
; %bb.54:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x22, [x8, #32]
LBB2_55:
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp54:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp55:
; %bb.56:
	mov	x25, x0
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Ltmp56:
	mov	x2, x22
	bl	_objc_msgSend
Ltmp57:
; %bb.57:
Ltmp58:
	mov	x0, x25
	bl	_objc_release
Ltmp59:
; %bb.58:
Ltmp60:
	mov	x0, x19
	bl	_objc_release
Ltmp61:
; %bb.59:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp62:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp63:
; %bb.60:
	mov	x19, x0
	cbnz	x0, LBB2_62
; %bb.61:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x0, [x8, #48]
LBB2_62:
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp64:
	mov	x0, x19
	bl	_objc_release
Ltmp65:
; %bb.63:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp66:
	bl	_objc_msgSend
Ltmp67:
; %bb.64:
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp68:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
Ltmp69:
; %bb.65:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
	ldr	x19, [sp, #72]                  ; 8-byte Folded Reload
	ldr	x2, [x19, #32]!
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp70:
	bl	_objc_msgSend
Ltmp71:
; %bb.66:
Lloh119:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh120:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
	ldr	x2, [x19]
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp72:
	bl	_objc_msgSend
Ltmp73:
; %bb.67:
	ldr	x8, [x19]
Ltmp74:
	str	x8, [sp]
Lloh123:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh124:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_log
Ltmp75:
; %bb.68:
Ltmp76:
Lloh125:
	adrp	x0, l__unnamed_cfstring_.61@PAGE
Lloh126:
	add	x0, x0, l__unnamed_cfstring_.61@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp77:
; %bb.69:
Ltmp79:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp80:
; %bb.70:
	mov	x19, x0
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Ltmp81:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp82:
; %bb.71:
Ltmp84:
	mov	x26, x0
	mov	x0, x19
	bl	_objc_release
Ltmp85:
; %bb.72:
	str	wzr, [sp, #140]
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh128:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp86:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp87:
; %bb.73:
	tbz	w0, #0, LBB2_82
; %bb.74:
Lloh129:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGE
Lloh130:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGEOFF]
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp88:
	mov	x0, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp89:
; %bb.75:
	mov	x22, x0
Lloh133:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh134:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp90:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp91:
; %bb.76:
Ltmp92:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp93:
; %bb.77:
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh136:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp94:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp95:
; %bb.78:
Lloh137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Ltmp96:
	mov	x0, x19
	mov	x2, x26
	bl	_objc_msgSend
Ltmp97:
; %bb.79:
Lloh139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh140:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
Ltmp98:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp99:
; %bb.80:
Lloh141:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh142:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
Ltmp100:
	add	x2, sp, #140
	mov	x0, x19
	bl	_objc_msgSend
Ltmp101:
; %bb.81:
Ltmp103:
	mov	x0, x19
	bl	_objc_release
Ltmp104:
LBB2_82:
	ldr	w8, [sp, #140]
	cmp	w8, #0
	b.gt	LBB2_98
; %bb.83:
Lloh143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh144:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp105:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp106:
; %bb.84:
	tbz	w0, #0, LBB2_98
; %bb.85:
Ltmp107:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp108:
; %bb.86:
	mov	x25, x0
	cbz	x0, LBB2_97
; %bb.87:
Ltmp109:
	mov	x0, x25
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp110:
; %bb.88:
	tbz	w0, #0, LBB2_97
; %bb.89:
Lloh145:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGE
Lloh146:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.83@PAGEOFF]
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh148:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp112:
	mov	x0, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp113:
; %bb.90:
	mov	x22, x0
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh150:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp114:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp115:
; %bb.91:
Ltmp116:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp117:
; %bb.92:
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp118:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp119:
; %bb.93:
Lloh153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Ltmp120:
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
Ltmp121:
; %bb.94:
Lloh155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh156:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
Ltmp122:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp123:
; %bb.95:
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
Ltmp124:
	add	x2, sp, #140
	mov	x0, x19
	bl	_objc_msgSend
Ltmp125:
; %bb.96:
Ltmp127:
	mov	x0, x19
	bl	_objc_release
Ltmp128:
LBB2_97:
Ltmp129:
	mov	x0, x25
	bl	_objc_release
Ltmp130:
LBB2_98:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	ldr	w9, [sp, #140]
Ltmp131:
	stp	x8, x9, [sp]
Lloh159:
	adrp	x0, l__unnamed_cfstring_.100@PAGE
Lloh160:
	add	x0, x0, l__unnamed_cfstring_.100@PAGEOFF
	bl	_rl_log
Ltmp132:
; %bb.99:
	ldr	w8, [sp, #140]
	cmp	w8, #1
	b.lt	LBB2_127
; %bb.100:
Ltmp136:
Lloh161:
	adrp	x0, l__unnamed_cfstring_.103@PAGE
Lloh162:
	add	x0, x0, l__unnamed_cfstring_.103@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp137:
; %bb.101:
Ltmp139:
	mov	x22, x0
Lloh163:
	adrp	x0, l__unnamed_cfstring_.106@PAGE
Lloh164:
	add	x0, x0, l__unnamed_cfstring_.106@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp140:
; %bb.102:
Ltmp142:
	mov	x19, x0
Lloh165:
	adrp	x0, l__unnamed_cfstring_.109@PAGE
Lloh166:
	add	x0, x0, l__unnamed_cfstring_.109@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp143:
; %bb.103:
	mov	x23, x0
	cbz	x22, LBB2_128
; %bb.104:
	cbz	x19, LBB2_128
; %bb.105:
	cbz	x23, LBB2_128
; %bb.106:
	ldr	w2, [sp, #140]
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
Ltmp147:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp148:
; %bb.107:
	mov	x27, x0
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Ltmp150:
	mov	x0, x19
	mov	w2, #7                          ; =0x7
	mov	w3, #43                         ; =0x2b
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.108:
Ltmp153:
	mov	x28, x0
	mov	x0, x23
	bl	_objc_alloc
Ltmp154:
; %bb.109:
	mov	x19, x0
	str	x28, [sp, #216]
Lloh171:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.117@PAGE
Lloh172:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.117@PAGEOFF]
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
Ltmp155:
	add	x2, sp, #216
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp156:
; %bb.110:
	mov	x22, x0
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
Ltmp157:
Lloh177:
	adrp	x2, l__unnamed_cfstring_.116@PAGE
Lloh178:
	add	x2, x2, l__unnamed_cfstring_.116@PAGEOFF
	mov	x0, x19
	mov	x3, x27
	mov	x4, x22
	bl	_objc_msgSend
Ltmp158:
; %bb.111:
Ltmp160:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Ltmp161:
; %bb.112:
	str	xzr, [sp, #128]
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
Ltmp162:
	add	x2, sp, #128
	mov	x0, x23
	bl	_objc_msgSend
Ltmp163:
; %bb.113:
	mov	x19, x0
	ldr	x0, [sp, #128]
	bl	_objc_retain
	mov	x25, x0
	cbz	w19, LBB2_130
; %bb.114:
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp166:
	mov	x0, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp167:
; %bb.115:
	adrp	x19, __activeAssertions@PAGE
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
	cbnz	x0, LBB2_119
; %bb.116:
Lloh183:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh184:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp168:
	bl	_objc_opt_new
Ltmp169:
; %bb.117:
	ldr	x8, [x19, __activeAssertions@PAGEOFF]
	str	x0, [x19, __activeAssertions@PAGEOFF]
Ltmp170:
	mov	x0, x8
	bl	_objc_release
Ltmp171:
; %bb.118:
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
LBB2_119:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x3, [x8, #32]
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh186:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp172:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp173:
; %bb.120:
	ldr	w8, [sp, #140]
Ltmp174:
	stp	x8, x23, [sp]
Lloh187:
	adrp	x0, l__unnamed_cfstring_.131@PAGE
Lloh188:
	add	x0, x0, l__unnamed_cfstring_.131@PAGEOFF
	bl	_rl_log
Ltmp175:
; %bb.121:
	str	wzr, [sp, #124]
Lloh189:
	adrp	x19, _mach_task_self_@GOTPAGE
Lloh190:
	ldr	x19, [x19, _mach_task_self_@GOTPAGEOFF]
	ldr	w0, [x19]
	ldr	w1, [sp, #140]
Ltmp177:
	add	x2, sp, #124
	bl	_task_for_pid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp178:
; %bb.122:
	cbnz	w0, LBB2_131
; %bb.123:
	ldr	w8, [sp, #124]
	cbz	w8, LBB2_131
; %bb.124:
Ltmp185:
	mov	x0, x8
	bl	_task_resume
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp186:
; %bb.125:
	ldr	w8, [sp, #140]
Ltmp187:
	stp	x8, x0, [sp]
Lloh191:
	adrp	x0, l__unnamed_cfstring_.134@PAGE
Lloh192:
	add	x0, x0, l__unnamed_cfstring_.134@PAGEOFF
	bl	_rl_log
Ltmp188:
; %bb.126:
	ldr	w0, [x19]
	ldr	w1, [sp, #124]
Ltmp189:
	bl	_mach_port_deallocate
Ltmp190:
	b	LBB2_134
LBB2_127:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
Ltmp133:
	str	x8, [sp]
Lloh193:
	adrp	x0, l__unnamed_cfstring_.149@PAGE
Lloh194:
	add	x0, x0, l__unnamed_cfstring_.149@PAGEOFF
	bl	_rl_log
Ltmp134:
	b	LBB2_138
LBB2_128:
	cmp	x23, #0
	cset	w8, ne
	cmp	x19, #0
	cset	w9, ne
	cmp	x22, #0
	cset	w10, ne
Ltmp144:
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
Lloh195:
	adrp	x0, l__unnamed_cfstring_.146@PAGE
Lloh196:
	add	x0, x0, l__unnamed_cfstring_.146@PAGEOFF
	bl	_rl_log
Ltmp145:
	b	LBB2_138
LBB2_129:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	str	x8, [sp]
Lloh197:
	adrp	x0, l__unnamed_cfstring_.53@PAGE
Lloh198:
	add	x0, x0, l__unnamed_cfstring_.53@PAGEOFF
	bl	_rl_log
	b	LBB2_147
LBB2_130:
	ldr	w8, [sp, #140]
Ltmp164:
	stp	x8, x25, [sp]
Lloh199:
	adrp	x0, l__unnamed_cfstring_.143@PAGE
Lloh200:
	add	x0, x0, l__unnamed_cfstring_.143@PAGEOFF
	bl	_rl_log
Ltmp165:
	b	LBB2_134
LBB2_131:
	ldr	w8, [sp, #140]
Ltmp179:
	stp	x8, x0, [sp]
Lloh201:
	adrp	x0, l__unnamed_cfstring_.137@PAGE
Lloh202:
	add	x0, x0, l__unnamed_cfstring_.137@PAGEOFF
	bl	_rl_log
Ltmp180:
; %bb.132:
	ldr	w0, [sp, #140]
Ltmp181:
	mov	w1, #19                         ; =0x13
	bl	_kill
Ltmp182:
; %bb.133:
	ldr	w8, [sp, #140]
Ltmp183:
	str	x8, [sp]
Lloh203:
	adrp	x0, l__unnamed_cfstring_.140@PAGE
Lloh204:
	add	x0, x0, l__unnamed_cfstring_.140@PAGEOFF
	bl	_rl_log
Ltmp184:
LBB2_134:
Ltmp199:
	mov	x0, x25
	bl	_objc_release
Ltmp200:
; %bb.135:
Ltmp201:
	mov	x0, x23
	bl	_objc_release
Ltmp202:
; %bb.136:
Ltmp203:
	mov	x0, x28
	bl	_objc_release
Ltmp204:
; %bb.137:
Ltmp205:
	mov	x0, x27
	bl	_objc_release
Ltmp206:
LBB2_138:
Ltmp207:
	mov	x0, x26
	bl	_objc_release
Ltmp208:
LBB2_139:
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp209:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.140:
	mov	x19, x0
	add	x25, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x25
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
Lloh205:
	adrp	x8, lCPI2_0@PAGE
Lloh206:
	ldr	d0, [x8, lCPI2_0@PAGEOFF]
	str	d0, [sp, #88]
	add	x8, x25, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke_2@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh207:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh208:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #96]
	str	x24, [sp, #112]
	mov	x0, x24
	bl	_objc_retain
	mov	x22, x0
Ltmp211:
	add	x0, sp, #80
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp212:
; %bb.141:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x24
	bl	_dispatch_after
Ltmp213:
	mov	x0, x24
	bl	_objc_release
Ltmp214:
; %bb.142:
Ltmp215:
	mov	x0, x19
	bl	_objc_release
Ltmp216:
; %bb.143:
	ldur	x0, [x25, #32]
Ltmp217:
	bl	_objc_release
Ltmp218:
; %bb.144:
Ltmp219:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp220:
; %bb.145:
Ltmp221:
	mov	x0, x22
	bl	_objc_release
Ltmp222:
; %bb.146:
Ltmp223:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp224:
LBB2_147:
Ltmp225:
	mov	x0, x20
	bl	_objc_release
Ltmp226:
; %bb.148:
Ltmp227:
	mov	x0, x21
	bl	_objc_release
Ltmp228:
; %bb.149:
Ltmp229:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp230:
LBB2_150:
	ldur	x8, [x29, #-96]
Lloh209:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh210:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh211:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_152
; %bb.151:
	ldp	x29, x30, [sp, #448]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #432]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #416]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #400]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #384]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #368]            ; 16-byte Folded Reload
	add	sp, sp, #464
	retab
LBB2_152:
	bl	___stack_chk_fail
LBB2_153:
Ltmp111:
	b	LBB2_167
LBB2_154:
Ltmp152:
	b	LBB2_167
LBB2_155:
Ltmp149:
	b	LBB2_167
LBB2_156:
Ltmp126:
	b	LBB2_167
LBB2_157:
Ltmp191:
	b	LBB2_167
LBB2_158:
Ltmp141:
	b	LBB2_167
LBB2_159:
Ltmp138:
	b	LBB2_167
LBB2_160:
Ltmp159:
	b	LBB2_167
LBB2_161:
Ltmp146:
	b	LBB2_167
LBB2_162:
Ltmp176:
	b	LBB2_167
LBB2_163:
Ltmp78:
	b	LBB2_167
LBB2_164:
Ltmp83:
	b	LBB2_167
LBB2_165:
Ltmp135:
	b	LBB2_167
LBB2_166:
Ltmp102:
LBB2_167:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB2_174
; %bb.168:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp192:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp193:
; %bb.169:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp194:
	str	x0, [sp]
Lloh212:
	adrp	x0, l__unnamed_cfstring_.152@PAGE
Lloh213:
	add	x0, x0, l__unnamed_cfstring_.152@PAGEOFF
	bl	_rl_log
Ltmp195:
; %bb.170:
Ltmp197:
	mov	x0, x19
	bl	_objc_release
Ltmp198:
; %bb.171:
	bl	_objc_end_catch
	b	LBB2_139
LBB2_172:
Ltmp196:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB2_174
LBB2_173:
Ltmp231:
	mov	x22, x0
LBB2_174:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpAdrp	Lloh39, Lloh41
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdrGotLdr	Lloh36, Lloh37, Lloh38
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh45, Lloh47
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpAdrp	Lloh51, Lloh53
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpAdrp	Lloh83, Lloh85
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh81, Lloh83
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpAdrp	Lloh119, Lloh121
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdrp	Lloh129, Lloh131
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpAdrp	Lloh145, Lloh147
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh153, Lloh154
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdrp	Lloh171, Lloh173
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpLdrGot	Lloh189, Lloh190
	.loh AdrpAdd	Lloh191, Lloh192
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh197, Lloh198
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdrGotLdr	Lloh209, Lloh210, Lloh211
	.loh AdrpAdd	Lloh212, Lloh213
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp2-Ltmp1                    ;   Call between Ltmp1 and Ltmp2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp3-Ltmp2                    ;   Call between Ltmp2 and Ltmp3
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp5-Ltmp4                    ;   Call between Ltmp4 and Ltmp5
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp5-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Ltmp6-Ltmp5                    ;   Call between Ltmp5 and Ltmp6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 7 <<
	.uleb128 Ltmp9-Ltmp6                    ;   Call between Ltmp6 and Ltmp9
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 8 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp31-Ltmp10                  ;   Call between Ltmp10 and Ltmp31
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp32-Ltmp31                  ;   Call between Ltmp31 and Ltmp32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp63-Ltmp32                  ;   Call between Ltmp32 and Ltmp63
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp75-Ltmp64                  ;   Call between Ltmp64 and Ltmp75
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp77-Ltmp76                  ;   Call between Ltmp76 and Ltmp77
	.uleb128 Ltmp78-Lfunc_begin0            ;     jumps to Ltmp78
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp79-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp82-Ltmp79                  ;   Call between Ltmp79 and Ltmp82
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp84-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp135-Lfunc_begin0           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp88-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp91-Ltmp88                  ;   Call between Ltmp88 and Ltmp91
	.uleb128 Ltmp102-Lfunc_begin0           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp92-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp93-Ltmp92                  ;   Call between Ltmp92 and Ltmp93
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp94-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp101-Ltmp94                 ;   Call between Ltmp94 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin0           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp103-Lfunc_begin0           ; >> Call Site 21 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp105-Lfunc_begin0           ; >> Call Site 22 <<
	.uleb128 Ltmp106-Ltmp105                ;   Call between Ltmp105 and Ltmp106
	.uleb128 Ltmp135-Lfunc_begin0           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp107-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp110-Ltmp107                ;   Call between Ltmp107 and Ltmp110
	.uleb128 Ltmp111-Lfunc_begin0           ;     jumps to Ltmp111
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp112-Lfunc_begin0           ; >> Call Site 24 <<
	.uleb128 Ltmp115-Ltmp112                ;   Call between Ltmp112 and Ltmp115
	.uleb128 Ltmp126-Lfunc_begin0           ;     jumps to Ltmp126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp125-Ltmp118                ;   Call between Ltmp118 and Ltmp125
	.uleb128 Ltmp126-Lfunc_begin0           ;     jumps to Ltmp126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp130-Ltmp127                ;   Call between Ltmp127 and Ltmp130
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.uleb128 Ltmp135-Lfunc_begin0           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp137-Ltmp136                ;   Call between Ltmp136 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin0           ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin0           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp146-Lfunc_begin0           ;     jumps to Ltmp146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin0           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin0           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp158-Ltmp153                ;   Call between Ltmp153 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin0           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp160-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp176-Lfunc_begin0           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp163-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp166-Ltmp163                ;   Call between Ltmp163 and Ltmp166
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp169-Ltmp166                ;   Call between Ltmp166 and Ltmp169
	.uleb128 Ltmp176-Lfunc_begin0           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp170-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp171-Ltmp170                ;   Call between Ltmp170 and Ltmp171
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp175-Ltmp172                ;   Call between Ltmp172 and Ltmp175
	.uleb128 Ltmp176-Lfunc_begin0           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp190-Ltmp177                ;   Call between Ltmp177 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin0           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin0           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp144-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp146-Lfunc_begin0           ;     jumps to Ltmp146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp145-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp164-Ltmp145                ;   Call between Ltmp145 and Ltmp164
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp164-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp165-Ltmp164                ;   Call between Ltmp164 and Ltmp165
	.uleb128 Ltmp176-Lfunc_begin0           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp184-Ltmp179                ;   Call between Ltmp179 and Ltmp184
	.uleb128 Ltmp191-Lfunc_begin0           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp210-Ltmp199                ;   Call between Ltmp199 and Ltmp210
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp230-Ltmp211                ;   Call between Ltmp211 and Ltmp230
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp230-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp192-Ltmp230                ;   Call between Ltmp230 and Ltmp192
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp192-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp193-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.uleb128 Ltmp196-Lfunc_begin0           ;     jumps to Ltmp196
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp198-Ltmp197                ;   Call between Ltmp197 and Ltmp198
	.uleb128 Ltmp231-Lfunc_begin0           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp198-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Lfunc_end0-Ltmp198             ;   Call between Ltmp198 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp445:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp445
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __mw_createWindowForApp_block_invoke_2
___mw_createWindowForApp_block_invoke_2: ; @__mw_createWindowForApp_block_invoke_2
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh217:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp446
	brk	#0xc471
Ltmp446:
	b	_mw_keyboard_attach
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s ; -- Begin function __copy_helper_block_e8_32s
	.globl	___copy_helper_block_e8_32s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s
	.p2align	2
___copy_helper_block_e8_32s:            ; @__copy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s ; -- Begin function __destroy_helper_block_e8_32s
	.globl	___destroy_helper_block_e8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s
	.p2align	2
___destroy_helper_block_e8_32s:         ; @__destroy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s48s ; -- Begin function __copy_helper_block_e8_32s40s48s
	.globl	___copy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s48s
	.p2align	2
___copy_helper_block_e8_32s40s48s:      ; @__copy_helper_block_e8_32s40s48s
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x0, [x19, #40]
	bl	_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp447
	brk	#0xc471
Ltmp447:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s48s ; -- Begin function __destroy_helper_block_e8_32s40s48s
	.globl	___destroy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s48s
	.p2align	2
___destroy_helper_block_e8_32s40s48s:   ; @__destroy_helper_block_e8_32s40s48s
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #48]
	bl	_objc_release
	ldr	x0, [x19, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp448
	brk	#0xc471
Ltmp448:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_89a1da1b
lCPI8_0:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI8_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_89a1da1b:              ; @_logosLocalCtor_89a1da1b
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1072
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
Lloh218:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh219:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh220:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	bl	_objc_autoreleasePoolPush
	mov	x19, x0
Lloh221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
	bl	_objc_opt_new
	adrp	x9, __activeAssertions@PAGE
	ldr	x8, [x9, __activeAssertions@PAGEOFF]
	str	x0, [x9, __activeAssertions@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh223:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh224:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh226:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Lloh227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGE
Lloh228:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGEOFF]
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp]
Lloh233:
	adrp	x0, l__unnamed_cfstring_.163@PAGE
Lloh234:
	add	x0, x0, l__unnamed_cfstring_.163@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh235:
	adrp	x0, l_.str.169@PAGE
Lloh236:
	add	x0, x0, l_.str.169@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
Lloh239:
	adrp	x3, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGE
Lloh240:
	add	x3, x3, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBApplication$isMedusaCapable@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Lloh243:
	adrp	x3, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGE
Lloh244:
	add	x3, x3, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBApplication$_didExitWithContext$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Lloh245:
	adrp	x0, l_.str.174@PAGE
Lloh246:
	add	x0, x0, l_.str.174@PAGEOFF
	bl	_rl_getClass
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
Lloh249:
	adrp	x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh250:
	add	x3, x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh251:
	adrp	x0, l_.str.177@PAGE
Lloh252:
	add	x0, x0, l_.str.177@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh253:
	adrp	x8, lCPI8_0@PAGE
Lloh254:
	ldr	d0, [x8, lCPI8_0@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #40]
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh256:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_rl_class_addMethod
Lloh261:
	adrp	x0, l_.str.185@PAGE
Lloh262:
	add	x0, x0, l_.str.185@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh264:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Lloh265:
	adrp	x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh266:
	add	x3, x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
Lloh267:
	adrp	x8, lCPI8_1@PAGE
Lloh268:
	ldr	d0, [x8, lCPI8_1@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #40]
	strb	wzr, [sp, #44]
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh270:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	mov	x1, x22
	bl	_rl_class_addMethod
Lloh271:
	adrp	x0, l_.str.190@PAGE
Lloh272:
	add	x0, x0, l_.str.190@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh273:
	adrp	x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh274:
	add	x3, x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
	strb	wzr, [sp, #44]
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	mov	x1, x22
	bl	_rl_class_addMethod
Lloh275:
	adrp	x0, l_.str.191@PAGE
Lloh276:
	add	x0, x0, l_.str.191@PAGEOFF
	bl	_rl_getClass
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Lloh279:
	adrp	x3, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh280:
	add	x3, x3, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
	add	x16, x16, __logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh281:
	adrp	x0, l_.str.194@PAGE
Lloh282:
	add	x0, x0, l_.str.194@PAGEOFF
	bl	_rl_getClass
Lloh283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
Lloh285:
	adrp	x3, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh286:
	add	x3, x3, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh287:
	adrp	x0, l_.str.197@PAGE
Lloh288:
	add	x0, x0, l_.str.197@PAGEOFF
	bl	_rl_getClass
Lloh289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh290:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Lloh291:
	adrp	x3, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh292:
	add	x3, x3, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
	add	x16, x16, __logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh293:
	adrp	x0, l_.str.200@PAGE
Lloh294:
	add	x0, x0, l_.str.200@PAGEOFF
	bl	_rl_getClass
Lloh295:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh296:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
Lloh297:
	adrp	x3, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
Lloh298:
	add	x3, x3, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
	add	x16, x16, __logos_method$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh299:
	adrp	x0, l_.str.203@PAGE
Lloh300:
	add	x0, x0, l_.str.203@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
	bl	_rl_object_getClass
	mov	x21, x0
Lloh301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.205@PAGE
Lloh302:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.205@PAGEOFF]
Lloh303:
	adrp	x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh304:
	add	x3, x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Lloh305:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.207@PAGE
Lloh306:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.207@PAGEOFF]
Lloh307:
	adrp	x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh308:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh309:
	adrp	x0, l_.str.208@PAGE
Lloh310:
	add	x0, x0, l_.str.208@PAGEOFF
	bl	_rl_getClass
	mov	x21, x0
	bl	_rl_object_getClass
	mov	x22, x0
Lloh311:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.210@PAGE
Lloh312:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.210@PAGEOFF]
Lloh313:
	adrp	x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh314:
	add	x3, x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Lloh315:
	adrp	x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh316:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x22
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh317:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.211@PAGE
Lloh318:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.211@PAGEOFF]
Lloh319:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh320:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh321:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh322:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh323:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh324:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Lloh325:
	adrp	x2, l__unnamed_cfstring_.218@PAGE
Lloh326:
	add	x2, x2, l__unnamed_cfstring_.218@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	cbz	w22, LBB8_2
; %bb.1:
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh327:
	adrp	x0, ___block_literal_global@PAGE
Lloh328:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB8_2:
	mov	x0, x19
	bl	_objc_autoreleasePoolPop
	ldur	x8, [x29, #-56]
Lloh329:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh330:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh331:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_4
; %bb.3:
	add	sp, sp, #1072
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #64             ; 16-byte Folded Reload
	retab
LBB8_4:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpLdr	Lloh323, Lloh324
	.loh AdrpLdr	Lloh321, Lloh322
	.loh AdrpLdr	Lloh319, Lloh320
	.loh AdrpAdrp	Lloh317, Lloh319
	.loh AdrpLdr	Lloh317, Lloh318
	.loh AdrpAdd	Lloh315, Lloh316
	.loh AdrpAdd	Lloh313, Lloh314
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpAdd	Lloh309, Lloh310
	.loh AdrpAdd	Lloh307, Lloh308
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpAdd	Lloh303, Lloh304
	.loh AdrpLdr	Lloh301, Lloh302
	.loh AdrpAdd	Lloh299, Lloh300
	.loh AdrpAdd	Lloh297, Lloh298
	.loh AdrpLdr	Lloh295, Lloh296
	.loh AdrpAdd	Lloh293, Lloh294
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpLdr	Lloh289, Lloh290
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpAdd	Lloh279, Lloh280
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpAdd	Lloh273, Lloh274
	.loh AdrpAdd	Lloh271, Lloh272
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpAdrp	Lloh267, Lloh269
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpAdd	Lloh265, Lloh266
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpAdd	Lloh261, Lloh262
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpAdrp	Lloh253, Lloh255
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpAdd	Lloh251, Lloh252
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpAdd	Lloh243, Lloh244
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpAdd	Lloh239, Lloh240
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpAdd	Lloh235, Lloh236
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpAdrp	Lloh227, Lloh229
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpAdrp	Lloh223, Lloh225
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdrGotLdr	Lloh218, Lloh219, Lloh220
	.loh AdrpAdd	Lloh327, Lloh328
	.loh AdrpLdrGotLdr	Lloh329, Lloh330, Lloh331
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBApplication$isMedusaCapable
__logos_method$_ungrouped$SBApplication$isMedusaCapable: ; @"_logos_method$_ungrouped$SBApplication$isMedusaCapable"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x1
	mov	x21, x0
Lloh332:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.246@PAGE
Lloh333:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.246@PAGEOFF]
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh335:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
Lloh336:
	adrp	x2, l__unnamed_cfstring_.249@PAGE
Lloh337:
	add	x2, x2, l__unnamed_cfstring_.249@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB9_4
; %bb.1:
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB9_3
; %bb.2:
	mov	x23, x0
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	b	LBB9_5
LBB9_3:
	mov	x0, x22
	bl	_objc_release
LBB9_4:
Lloh344:
	adrp	x8, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGE
Lloh345:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	blraaz	x8
	mov	x20, x0
LBB9_5:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpAdrp	Lloh332, Lloh334
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh344, Lloh345
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBApplication$_didExitWithContext$
__logos_method$_ungrouped$SBApplication$_didExitWithContext$: ; @"_logos_method$_ungrouped$SBApplication$_didExitWithContext$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh346:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh347:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh351:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB10_7
; %bb.1:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB10_6
; %bb.2:
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
Lloh355:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_mw_keyboard_detach
	adrp	x26, __activeAssertions@PAGE
	ldr	x0, [x26, __activeAssertions@PAGEOFF]
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB10_5
; %bb.3:
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh361:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB10_5
; %bb.4:
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
LBB10_5:
	ldr	x0, [x26, __activeAssertions@PAGEOFF]
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
LBB10_6:
	mov	x0, x23
	bl	_objc_release
LBB10_7:
Lloh364:
	adrp	x8, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGE
Lloh365:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp449
	brk	#0xc471
Ltmp449:
	b	_objc_release
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpAdrp	Lloh346, Lloh348
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdrp	Lloh354, Lloh356
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpLdr	Lloh364, Lloh365
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$
__logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$: ; @"_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
Lloh366:
	adrp	x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh367:
	ldr	x8, [x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF]
	blraaz	x8
Lloh368:
	adrp	x0, l__unnamed_cfstring_.264@PAGE
Lloh369:
	add	x0, x0, l__unnamed_cfstring_.264@PAGEOFF
	bl	_rl_log
Lloh370:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.265@PAGE
Lloh371:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.265@PAGEOFF]
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
	bl	_objc_alloc_init
	mov	x19, x0
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGEOFF]
Lloh378:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh379:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh381:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh383:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh384:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh385:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB11_2
; %bb.1:
Lloh386:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGE
Lloh387:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGEOFF]
	bl	_objc_alloc_init
	mov	x22, x0
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Lloh390:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
Lloh391:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
	bl	_objc_alloc_init
	mov	x23, x0
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.280@PAGE
Lloh393:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.280@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.282@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.282@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB11_2:
Lloh396:
	adrp	x8, _UIWindowLevelStatusBar@GOTPAGE
Lloh397:
	ldr	x8, [x8, _UIWindowLevelStatusBar@GOTPAGEOFF]
Lloh398:
	ldr	d0, [x8]
	mov	x8, #-4591138345127510016       ; =0xc049000000000000
	fmov	d1, x8
	fadd	d0, d0, d1
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh400:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh401:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh402:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.288@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.288@PAGEOFF]
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	bl	_mw_startFollowingDisplay
Lloh405:
	adrp	x0, l__unnamed_cfstring_.291@PAGE
Lloh406:
	add	x0, x0, l__unnamed_cfstring_.291@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp450
	brk	#0xc471
Ltmp450:
	b	_objc_release
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdrp	Lloh370, Lloh372
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpAdd	Lloh405, Lloh406
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpLdrGotLdr	Lloh396, Lloh397, Lloh398
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_bundleIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_sceneIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap
__logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap: ; @"_logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	bl	_objc_retain
	mov	x19, x0
	bl	_rl_object_getClass
Lloh407:
	adrp	x1, l_.str.304@PAGE
Lloh408:
	add	x1, x1, l_.str.304@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB14_2
; %bb.1:
	bl	_rl_ivar_getOffset
	ldr	x0, [x19, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB14_3
LBB14_2:
	mov	x20, #0                         ; =0x0
LBB14_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp451
	brk	#0xc471
Ltmp451:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh407, Lloh408
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh409:
	adrp	x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh410:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cbz	x0, LBB15_2
; %bb.1:
Lloh411:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGE
Lloh412:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGEOFF]
	bl	_objc_alloc
Lloh413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh414:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x20, x0
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB15_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpAdrp	Lloh413, Lloh415
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh411, Lloh412
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x0
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.317@PAGE
Lloh420:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.317@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB16_13
; %bb.1:
Lloh421:
	adrp	x0, l__unnamed_cfstring_.320@PAGE
Lloh422:
	add	x0, x0, l__unnamed_cfstring_.320@PAGEOFF
	bl	_rl_log
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.322@PAGE
Lloh424:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.322@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB16_4
; %bb.2:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB16_4
; %bb.3:
	mov	x19, x0
	str	x0, [sp]
Lloh425:
	adrp	x0, l__unnamed_cfstring_.325@PAGE
Lloh426:
	add	x0, x0, l__unnamed_cfstring_.325@PAGEOFF
	bl	_rl_log
	b	LBB16_5
LBB16_4:
	mov	x0, x20
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh427:
	adrp	x0, l__unnamed_cfstring_.325@PAGE
Lloh428:
	add	x0, x0, l__unnamed_cfstring_.325@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB16_13
LBB16_5:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh429:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh430:
	add	x0, x0, l__unnamed_cfstring_.328@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB16_16
; %bb.6:
Lloh431:
	adrp	x0, l__unnamed_cfstring_.61@PAGE
Lloh432:
	add	x0, x0, l__unnamed_cfstring_.61@PAGEOFF
	bl	_rl_NSClassFromString
Lloh433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh434:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh436:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh438:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB16_14
; %bb.7:
Lloh439:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.330@PAGE
Lloh440:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.330@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB16_14
; %bb.8:
	mov	x0, x20
	mov	x1, x21
	bl	_mw_createWindowForApp
Lloh441:
	adrp	x0, l__unnamed_cfstring_.336@PAGE
Lloh442:
	add	x0, x0, l__unnamed_cfstring_.336@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB16_15
; %bb.9:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh443:
	adrp	x0, l__unnamed_cfstring_.339@PAGE
Lloh444:
	add	x0, x0, l__unnamed_cfstring_.339@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh446:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB16_12
; %bb.10:
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.343@PAGE
Lloh448:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.343@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB16_12
; %bb.11:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB16_12:
	mov	x0, x24
	bl	_objc_release
	b	LBB16_15
LBB16_13:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB16_14:
	str	x20, [sp]
Lloh449:
	adrp	x0, l__unnamed_cfstring_.333@PAGE
Lloh450:
	add	x0, x0, l__unnamed_cfstring_.333@PAGEOFF
	bl	_rl_log
LBB16_15:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB16_16:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp452
	brk	#0xc471
Ltmp452:
	b	_objc_release
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpAdd	Lloh441, Lloh442
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdd	Lloh443, Lloh444
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpAdd	Lloh449, Lloh450
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$
__logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh451:
	adrp	x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh452:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cbz	x0, LBB17_2
; %bb.1:
Lloh453:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGE
Lloh454:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGEOFF]
	bl	_objc_alloc
Lloh455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh456:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x20, x0
Lloh459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh460:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB17_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpAdrp	Lloh455, Lloh457
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpLdr	Lloh453, Lloh454
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$
__logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x0
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.317@PAGE
Lloh462:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.317@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB18_13
; %bb.1:
Lloh463:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh464:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh465:
	adrp	x0, l__unnamed_cfstring_.351@PAGE
Lloh466:
	add	x0, x0, l__unnamed_cfstring_.351@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB18_12
; %bb.2:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh467:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh468:
	add	x0, x0, l__unnamed_cfstring_.328@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB18_11
; %bb.3:
Lloh469:
	adrp	x0, l__unnamed_cfstring_.61@PAGE
Lloh470:
	add	x0, x0, l__unnamed_cfstring_.61@PAGEOFF
	bl	_rl_NSClassFromString
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh472:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh474:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh476:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB18_10
; %bb.4:
Lloh477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.330@PAGE
Lloh478:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.330@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	cbz	w0, LBB18_10
; %bb.5:
	mov	x0, x20
	mov	x1, x21
	bl	_mw_createWindowForApp
Lloh479:
	adrp	x0, l__unnamed_cfstring_.336@PAGE
Lloh480:
	add	x0, x0, l__unnamed_cfstring_.336@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB18_10
; %bb.6:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh481:
	adrp	x0, l__unnamed_cfstring_.339@PAGE
Lloh482:
	add	x0, x0, l__unnamed_cfstring_.339@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh484:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB18_9
; %bb.7:
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.343@PAGE
Lloh486:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.343@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB18_9
; %bb.8:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB18_9:
	mov	x0, x24
	bl	_objc_release
LBB18_10:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB18_11:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB18_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp453
	brk	#0xc471
Ltmp453:
	b	_objc_release
LBB18_13:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdd	Lloh465, Lloh466
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdd	Lloh479, Lloh480
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh485, Lloh486
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$
__logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$: ; @"_logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
Lloh487:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh488:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh490:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.353@PAGE
Lloh492:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.353@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	adrp	x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
	cbz	w0, LBB19_9
; %bb.1:
Lloh493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh494:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
Ltmp232:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp233:
; %bb.2:
	mov	x25, x0
	cbz	x0, LBB19_8
; %bb.3:
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh496:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp234:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp235:
; %bb.4:
	tbz	w0, #0, LBB19_8
; %bb.5:
Ltmp236:
	mov	x0, x25
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp237:
; %bb.6:
	ldr	x8, [x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
Ltmp238:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x25
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
Ltmp239:
; %bb.7:
	mov	x0, x25
	bl	_objc_release
	b	LBB19_10
LBB19_8:
	mov	x0, x25
	bl	_objc_release
LBB19_9:
	ldr	x8, [x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
LBB19_10:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp454
	brk	#0xc471
Ltmp454:
	b	_objc_release
LBB19_11:
Ltmp240:
	cmp	w1, #1
	b.ne	LBB19_13
; %bb.12:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_9
LBB19_13:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdrp	Lloh487, Lloh489
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdr	Lloh495, Lloh496
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp232-Lfunc_begin1           ;   Call between Lfunc_begin1 and Ltmp232
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp232-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp239-Ltmp232                ;   Call between Ltmp232 and Ltmp239
	.uleb128 Ltmp240-Lfunc_begin1           ;     jumps to Ltmp240
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp239-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp239             ;   Call between Ltmp239 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp455:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp455
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$
__logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$: ; @"_logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #624
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x21, x0
Lloh497:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh498:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh499:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	cbz	x2, LBB20_35
; %bb.1:
	stp	x2, x1, [sp, #8]                ; 16-byte Folded Spill
Lloh500:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh501:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh503:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh505:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Lloh506:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh507:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB20_12
; %bb.2:
	mov	x26, x0
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh508:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh509:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
LBB20_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_4 Depth 2
	mov	x19, #0                         ; =0x0
	mov	x22, x8
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
LBB20_4:                                ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB20_6
; %bb.5:                                ;   in Loop: Header=BB20_4 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB20_6:                                ;   in Loop: Header=BB20_4 Depth=2
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x19, lsl #3]
	bl	_objc_retainAutorelease
	mov	x1, x27
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x28, x0
	bl	_rl_object_getClass
	mov	x1, x24
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB20_8
; %bb.7:                                ;   in Loop: Header=BB20_4 Depth=2
	bl	_rl_ivar_getOffset
	ldr	x0, [x28, x0]
	bl	_objc_retain
	mov	x24, x0
	b	LBB20_9
LBB20_8:                                ;   in Loop: Header=BB20_4 Depth=2
	mov	x24, #0                         ; =0x0
LBB20_9:                                ;   in Loop: Header=BB20_4 Depth=2
	mov	x0, x28
	bl	_objc_release
	cbnz	x24, LBB20_14
; %bb.10:                               ;   in Loop: Header=BB20_4 Depth=2
	add	x19, x19, #1
	subs	x26, x26, #1
	b.ne	LBB20_4
; %bb.11:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	mov	x8, x22
	cbnz	x0, LBB20_3
LBB20_12:
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh511:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB20_32
; %bb.13:
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB20_32
LBB20_14:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh513:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB20_22
; %bb.15:
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.372@PAGE
LBB20_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_17 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x27, [x22, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB20_17:                               ;   Parent Loop BB20_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB20_19
; %bb.18:                               ;   in Loop: Header=BB20_17 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB20_19:                               ;   in Loop: Header=BB20_17 Depth=2
	ldr	x8, [sp, #104]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	cbnz	w0, LBB20_31
; %bb.20:                               ;   in Loop: Header=BB20_17 Depth=2
	add	x20, x20, #1
	subs	x26, x26, #1
	b.ne	LBB20_17
; %bb.21:                               ;   in Loop: Header=BB20_16 Depth=1
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB20_16
LBB20_22:
	mov	x0, x25
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh515:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB20_30
; %bb.23:
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.220@PAGE
LBB20_24:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_25 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x27, [x22, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
LBB20_25:                               ;   Parent Loop BB20_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB20_27
; %bb.26:                               ;   in Loop: Header=BB20_25 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB20_27:                               ;   in Loop: Header=BB20_25 Depth=2
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x27
	mov	x2, x24
	bl	_objc_msgSend
	cbnz	w0, LBB20_36
; %bb.28:                               ;   in Loop: Header=BB20_25 Depth=2
	add	x20, x20, #1
	subs	x26, x26, #1
	b.ne	LBB20_25
; %bb.29:                               ;   in Loop: Header=BB20_24 Depth=1
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB20_24
LBB20_30:
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	b	LBB20_34
LBB20_31:
	str	x28, [sp]
Lloh516:
	adrp	x0, l__unnamed_cfstring_.375@PAGE
Lloh517:
	add	x0, x0, l__unnamed_cfstring_.375@PAGEOFF
	b	LBB20_37
LBB20_32:
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB20_34
; %bb.33:
Lloh522:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh523:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	b	LBB20_38
LBB20_34:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldp	x2, x1, [sp, #8]                ; 16-byte Folded Reload
LBB20_35:
Lloh524:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh525:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	blraaz	x8
	b	LBB20_39
LBB20_36:
	str	x28, [sp]
Lloh526:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh527:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
LBB20_37:
	bl	_rl_log
Lloh528:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh529:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB20_38:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB20_39:
	ldur	x8, [x29, #-96]
Lloh530:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh531:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh532:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_41
; %bb.40:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB20_41:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh497, Lloh498, Lloh499
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpAdrp	Lloh500, Lloh502
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpLdrGotLdr	Lloh530, Lloh531, Lloh532
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$
__logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$: ; @"_logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #416
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
Lloh533:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh534:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh535:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	tbnz	w2, #0, LBB21_52
; %bb.1:
Lloh536:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh537:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp241:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp242:
; %bb.2:
	mov	x22, x0
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh541:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp243:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.3:
	mov	x23, x0
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh543:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	cbz	x0, LBB21_5
; %bb.4:
	mov	x0, x23
	bl	_objc_release
	b	LBB21_7
LBB21_5:
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp245:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp246:
; %bb.6:
	mov	x26, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB21_51
LBB21_7:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh547:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Ltmp247:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp248:
; %bb.8:
	tbz	w0, #0, LBB21_49
; %bb.9:
Ltmp249:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp250:
; %bb.10:
	mov	x23, x0
	cbz	x0, LBB21_50
; %bb.11:
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh549:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp252:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp253:
; %bb.12:
	tbz	w0, #0, LBB21_15
; %bb.13:
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh551:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
Ltmp254:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp255:
; %bb.14:
	mov	x24, x0
	cbnz	x0, LBB21_22
LBB21_15:
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh553:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
Ltmp256:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp257:
; %bb.16:
	tbz	w0, #0, LBB21_50
; %bb.17:
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh555:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
Ltmp259:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp260:
; %bb.18:
	mov	x26, x0
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh557:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp261:
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
Ltmp262:
; %bb.19:
	tbz	w0, #0, LBB21_56
; %bb.20:
Ltmp263:
	mov	x0, x26
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp264:
; %bb.21:
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x24, LBB21_50
LBB21_22:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Ltmp266:
	mov	x0, x22
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp267:
; %bb.23:
	mov	x25, x0
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp268:
	add	x2, sp, #80
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp269:
; %bb.24:
	mov	x27, x0
	cbz	x0, LBB21_34
; %bb.25:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB21_26:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_27 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB21_27:                               ;   Parent Loop BB21_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB21_29
; %bb.28:                               ;   in Loop: Header=BB21_27 Depth=2
Ltmp270:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp271:
LBB21_29:                               ;   in Loop: Header=BB21_27 Depth=2
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x22, lsl #3]
Ltmp272:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp273:
; %bb.30:                               ;   in Loop: Header=BB21_27 Depth=2
	cbnz	w0, LBB21_55
; %bb.31:                               ;   in Loop: Header=BB21_27 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB21_27
; %bb.32:                               ;   in Loop: Header=BB21_26 Depth=1
Ltmp275:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp276:
; %bb.33:                               ;   in Loop: Header=BB21_26 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbnz	x0, LBB21_26
LBB21_34:
Ltmp281:
	mov	x0, x25
	bl	_objc_release
Ltmp282:
; %bb.35:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh561:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp283:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.36:
Ltmp285:
	mov	x25, x0
	add	x2, sp, #16
	add	x3, sp, #144
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp286:
; %bb.37:
	mov	x27, x0
	cbz	x0, LBB21_47
; %bb.38:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB21_39:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_40 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB21_40:                               ;   Parent Loop BB21_39 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB21_42
; %bb.41:                               ;   in Loop: Header=BB21_40 Depth=2
Ltmp287:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp288:
LBB21_42:                               ;   in Loop: Header=BB21_40 Depth=2
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x22, lsl #3]
Ltmp289:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp290:
; %bb.43:                               ;   in Loop: Header=BB21_40 Depth=2
	cbnz	w0, LBB21_57
; %bb.44:                               ;   in Loop: Header=BB21_40 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB21_40
; %bb.45:                               ;   in Loop: Header=BB21_39 Depth=1
Ltmp292:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp293:
; %bb.46:                               ;   in Loop: Header=BB21_39 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbnz	x0, LBB21_39
LBB21_47:
Ltmp306:
	mov	x0, x25
	bl	_objc_release
Ltmp307:
; %bb.48:
Ltmp308:
	mov	x0, x24
	bl	_objc_release
Ltmp309:
	b	LBB21_50
LBB21_49:
	mov	x23, #0                         ; =0x0
LBB21_50:
Ltmp310:
	mov	x0, x23
	bl	_objc_release
Ltmp311:
LBB21_51:
Ltmp312:
	mov	x0, x22
	bl	_objc_release
Ltmp313:
LBB21_52:
Lloh562:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh563:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp314:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
Ltmp315:
LBB21_53:
	ldur	x8, [x29, #-96]
Lloh564:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh565:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh566:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_62
; %bb.54:
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB21_55:
Lloh567:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh568:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp278:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp279:
	b	LBB21_58
LBB21_56:
	mov	x0, x26
	bl	_objc_release
	b	LBB21_50
LBB21_57:
Lloh569:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh570:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp295:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp296:
LBB21_58:
Ltmp298:
	mov	x0, x25
	bl	_objc_release
Ltmp299:
; %bb.59:
Ltmp300:
	mov	x0, x24
	bl	_objc_release
Ltmp301:
; %bb.60:
Ltmp302:
	mov	x0, x23
	bl	_objc_release
Ltmp303:
; %bb.61:
Ltmp304:
	mov	x0, x22
	bl	_objc_release
Ltmp305:
	b	LBB21_53
LBB21_62:
	bl	___stack_chk_fail
LBB21_63:
Ltmp294:
	b	LBB21_73
LBB21_64:
Ltmp277:
	b	LBB21_73
LBB21_65:
Ltmp297:
	b	LBB21_70
LBB21_66:
Ltmp265:
	b	LBB21_70
LBB21_67:
Ltmp280:
	b	LBB21_70
LBB21_68:
Ltmp258:
	b	LBB21_70
LBB21_69:
Ltmp251:
LBB21_70:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	b	LBB21_73
LBB21_71:
Ltmp291:
	b	LBB21_73
LBB21_72:
Ltmp274:
LBB21_73:
	cmp	w1, #1
	b.ne	LBB21_76
; %bb.74:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	b	LBB21_51
LBB21_75:
Ltmp316:
LBB21_76:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh533, Lloh534, Lloh535
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdrp	Lloh536, Lloh538
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpLdrGotLdr	Lloh564, Lloh565, Lloh566
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh569, Lloh570
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp241-Lfunc_begin2           ; >> Call Site 1 <<
	.uleb128 Ltmp244-Ltmp241                ;   Call between Ltmp241 and Ltmp244
	.uleb128 Ltmp316-Lfunc_begin2           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp245-Ltmp244                ;   Call between Ltmp244 and Ltmp245
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp245-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp246-Ltmp245                ;   Call between Ltmp245 and Ltmp246
	.uleb128 Ltmp316-Lfunc_begin2           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp247-Ltmp246                ;   Call between Ltmp246 and Ltmp247
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp250-Ltmp247                ;   Call between Ltmp247 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin2           ;     jumps to Ltmp251
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp252-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp257-Ltmp252                ;   Call between Ltmp252 and Ltmp257
	.uleb128 Ltmp258-Lfunc_begin2           ;     jumps to Ltmp258
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp259-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp264-Ltmp259                ;   Call between Ltmp259 and Ltmp264
	.uleb128 Ltmp265-Lfunc_begin2           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp264-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp266-Ltmp264                ;   Call between Ltmp264 and Ltmp266
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp269-Ltmp266                ;   Call between Ltmp266 and Ltmp269
	.uleb128 Ltmp280-Lfunc_begin2           ;     jumps to Ltmp280
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp270-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp273-Ltmp270                ;   Call between Ltmp270 and Ltmp273
	.uleb128 Ltmp274-Lfunc_begin2           ;     jumps to Ltmp274
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp275-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.uleb128 Ltmp277-Lfunc_begin2           ;     jumps to Ltmp277
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp281-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp316-Lfunc_begin2           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp283-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp286-Ltmp283                ;   Call between Ltmp283 and Ltmp286
	.uleb128 Ltmp297-Lfunc_begin2           ;     jumps to Ltmp297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp287-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp290-Ltmp287                ;   Call between Ltmp287 and Ltmp290
	.uleb128 Ltmp291-Lfunc_begin2           ;     jumps to Ltmp291
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp292-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp293-Ltmp292                ;   Call between Ltmp292 and Ltmp293
	.uleb128 Ltmp294-Lfunc_begin2           ;     jumps to Ltmp294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp306-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp315-Ltmp306                ;   Call between Ltmp306 and Ltmp315
	.uleb128 Ltmp316-Lfunc_begin2           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp278-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Ltmp279-Ltmp278                ;   Call between Ltmp278 and Ltmp279
	.uleb128 Ltmp280-Lfunc_begin2           ;     jumps to Ltmp280
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp279-Lfunc_begin2           ; >> Call Site 18 <<
	.uleb128 Ltmp295-Ltmp279                ;   Call between Ltmp279 and Ltmp295
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin2           ; >> Call Site 19 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp297-Lfunc_begin2           ;     jumps to Ltmp297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp298-Lfunc_begin2           ; >> Call Site 20 <<
	.uleb128 Ltmp305-Ltmp298                ;   Call between Ltmp298 and Ltmp305
	.uleb128 Ltmp316-Lfunc_begin2           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin2           ; >> Call Site 21 <<
	.uleb128 Lfunc_end2-Ltmp305             ;   Call between Ltmp305 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp456:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp456
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$FBSceneLayerManager$_setLayers$
__logos_method$_ungrouped$FBSceneLayerManager$_setLayers$: ; @"_logos_method$_ungrouped$FBSceneLayerManager$_setLayers$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh571:
	adrp	x8, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
Lloh572:
	ldr	x8, [x8, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF]
	blraaz	x8
Lloh573:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
Lloh574:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh576:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp457
	brk	#0xc471
Ltmp457:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdrp	Lloh573, Lloh575
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpLdr	Lloh571, Lloh572
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBIconView$applicationShortcutItems
__logos_method$_ungrouped$SBIconView$applicationShortcutItems: ; @"_logos_method$_ungrouped$SBIconView$applicationShortcutItems"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x0
Lloh577:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh578:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh579:
	ldr	x8, [x8]
	str	x8, [sp, #8]
Lloh580:
	adrp	x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh581:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh583:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbnz	w0, #0, LBB23_2
; %bb.1:
Lloh584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh585:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_6
LBB23_2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB23_6
; %bb.3:
	mov	x20, x0
Lloh586:
	adrp	x0, l__unnamed_cfstring_.397@PAGE
Lloh587:
	add	x0, x0, l__unnamed_cfstring_.397@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB23_7
; %bb.4:
	bl	_objc_alloc_init
	mov	x21, x0
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
Lloh590:
	adrp	x2, l__unnamed_cfstring_.400@PAGE
Lloh591:
	add	x2, x2, l__unnamed_cfstring_.400@PAGEOFF
	bl	_objc_msgSend
Lloh592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.404@PAGE
Lloh593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.404@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Lloh596:
	adrp	x2, l__unnamed_cfstring_.160@PAGE
Lloh597:
	add	x2, x2, l__unnamed_cfstring_.160@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x19, LBB23_8
; %bb.5:
Lloh598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh599:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB23_9
LBB23_6:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB23_11
LBB23_7:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB23_10
LBB23_8:
	str	x21, [sp]
Lloh600:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.117@PAGE
Lloh601:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.117@PAGEOFF]
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh603:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	mov	x2, sp
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB23_9:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
LBB23_10:
	mov	x0, x20
	bl	_objc_release
LBB23_11:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #8]
Lloh604:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh605:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh606:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB23_13
; %bb.12:
	mov	x0, x22
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp458
	brk	#0xc471
Ltmp458:
	b	_objc_autoreleaseReturnValue
LBB23_13:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpLdrGotLdr	Lloh577, Lloh578, Lloh579
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpAdrp	Lloh600, Lloh602
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpLdrGotLdr	Lloh604, Lloh605, Lloh606
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x20, x4
	mov	x23, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh608:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh610:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Lloh611:
	adrp	x2, l__unnamed_cfstring_.160@PAGE
Lloh612:
	add	x2, x2, l__unnamed_cfstring_.160@PAGEOFF
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB24_2
; %bb.1:
	mov	x0, x23
	bl	_mw_openInWindow
	b	LBB24_3
LBB24_2:
Lloh613:
	adrp	x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh614:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x23
	mov	x4, x20
	blraaz	x8
LBB24_3:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp459
	brk	#0xc471
Ltmp459:
	b	_objc_release
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpLdr	Lloh613, Lloh614
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$
__logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$: ; @"_logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	bl	_mw_handleShortcut
	tbz	w0, #0, LBB25_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB25_3
LBB25_2:
Lloh615:
	adrp	x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh616:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
	mov	x21, x0
LBB25_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh615, Lloh616
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	_mw_handleShortcut
	tbnz	w0, #0, LBB26_2
; %bb.1:
Lloh617:
	adrp	x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh618:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
LBB26_2:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp460
	brk	#0xc471
Ltmp460:
	b	_objc_release
	.loh AdrpLdr	Lloh617, Lloh618
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_89a1da1b_block_invoke
____logosLocalCtor_89a1da1b_block_invoke: ; @___logosLocalCtor_89a1da1b_block_invoke
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #608
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh619:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh620:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh621:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh622:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh623:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp317:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp318:
; %bb.1:
	mov	x19, x0
	bl	_objc_release
	cbnz	x19, LBB27_24
; %bb.2:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Ltmp319:
	bl	_objc_alloc_init
Ltmp320:
; %bb.3:
	mov	x19, x0
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp321:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp322:
; %bb.4:
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Ltmp323:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp324:
; %bb.5:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGEOFF]
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh629:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp325:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp326:
; %bb.6:
	mov	x22, x0
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh631:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp327:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp328:
; %bb.7:
	mov	x0, x22
	bl	_objc_release
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp329:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp330:
; %bb.8:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh635:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp331:
	bl	_objc_msgSend
Ltmp332:
; %bb.9:
	cbz	w0, LBB27_18
; %bb.10:
Lloh636:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGE
Lloh637:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGEOFF]
Ltmp333:
	bl	_objc_alloc_init
Ltmp334:
; %bb.11:
	mov	x22, x0
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp335:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp336:
; %bb.12:
Lloh640:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
Lloh641:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
Ltmp337:
	bl	_objc_alloc_init
Ltmp338:
; %bb.13:
	mov	x23, x0
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.280@PAGE
Lloh643:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.280@PAGEOFF]
Ltmp339:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp340:
; %bb.14:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.266@PAGEOFF]
Ltmp341:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp342:
; %bb.15:
	mov	x21, x0
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.282@PAGE
Lloh645:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.282@PAGEOFF]
Ltmp343:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.16:
Ltmp345:
	mov	x24, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp346:
; %bb.17:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB27_18:
Lloh646:
	adrp	x8, _UIWindowLevelStatusBar@GOTPAGE
Lloh647:
	ldr	x8, [x8, _UIWindowLevelStatusBar@GOTPAGEOFF]
Lloh648:
	ldr	d0, [x8]
	mov	x8, #-4591138345127510016       ; =0xc049000000000000
	fmov	d1, x8
	fadd	d0, d0, d1
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp347:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp348:
; %bb.19:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
Ltmp349:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp350:
; %bb.20:
Lloh653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.288@PAGE
Lloh654:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.288@PAGEOFF]
Ltmp351:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp352:
; %bb.21:
Ltmp353:
	bl	_mw_startFollowingDisplay
Ltmp354:
; %bb.22:
Ltmp355:
Lloh655:
	adrp	x0, l__unnamed_cfstring_.436@PAGE
Lloh656:
	add	x0, x0, l__unnamed_cfstring_.436@PAGEOFF
	bl	_rl_log
Ltmp356:
; %bb.23:
	mov	x0, x19
	bl	_objc_release
LBB27_24:
Lloh657:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGE
Lloh658:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Lloh659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh660:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
Ltmp357:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
Ltmp358:
; %bb.25:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh662:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
Ltmp359:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.26:
	mov	x22, x0
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh664:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp361:
	add	x2, sp, #144
	sub	x3, x29, #224
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp362:
; %bb.27:
	mov	x23, x0
	cbz	x0, LBB27_36
; %bb.28:
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
LBB27_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_30 Depth 2
	mov	x19, #0                         ; =0x0
LBB27_30:                               ;   Parent Loop BB27_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB27_32
; %bb.31:                               ;   in Loop: Header=BB27_30 Depth=2
Ltmp363:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp364:
LBB27_32:                               ;   in Loop: Header=BB27_30 Depth=2
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x19, lsl #3]
Ltmp365:
	bl	_mw_attachGestureToView
Ltmp366:
; %bb.33:                               ;   in Loop: Header=BB27_30 Depth=2
	add	x19, x19, #1
	subs	x23, x23, #1
	b.ne	LBB27_30
; %bb.34:                               ;   in Loop: Header=BB27_29 Depth=1
Ltmp368:
	add	x2, sp, #144
	sub	x3, x29, #224
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp369:
; %bb.35:                               ;   in Loop: Header=BB27_29 Depth=1
	mov	x23, x0
	cbnz	x0, LBB27_29
LBB27_36:
Ltmp371:
	mov	x0, x22
	bl	_objc_release
Ltmp372:
; %bb.37:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh666:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp373:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp374:
; %bb.38:
Ltmp375:
	mov	x22, x0
	add	x2, sp, #80
	add	x3, sp, #336
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp376:
; %bb.39:
	mov	x23, x0
	cbz	x0, LBB27_62
; %bb.40:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
LBB27_41:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_42 Depth 2
                                        ;       Child Loop BB27_51 Depth 3
                                        ;         Child Loop BB27_52 Depth 4
	mov	x28, #0                         ; =0x0
LBB27_42:                               ;   Parent Loop BB27_41 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB27_51 Depth 3
                                        ;         Child Loop BB27_52 Depth 4
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB27_44
; %bb.43:                               ;   in Loop: Header=BB27_42 Depth=2
Ltmp378:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp379:
LBB27_44:                               ;   in Loop: Header=BB27_42 Depth=2
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x28, lsl #3]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Ltmp380:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp381:
; %bb.45:                               ;   in Loop: Header=BB27_42 Depth=2
Ltmp382:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp383:
; %bb.46:                               ;   in Loop: Header=BB27_42 Depth=2
	tbz	w0, #0, LBB27_59
; %bb.47:                               ;   in Loop: Header=BB27_42 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Ltmp384:
	mov	x0, x24
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp385:
; %bb.48:                               ;   in Loop: Header=BB27_42 Depth=2
Ltmp386:
	mov	x24, x0
	add	x2, sp, #16
	add	x3, sp, #208
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp387:
; %bb.49:                               ;   in Loop: Header=BB27_42 Depth=2
	mov	x25, x0
	cbz	x0, LBB27_58
; %bb.50:                               ;   in Loop: Header=BB27_42 Depth=2
	ldr	x8, [sp, #32]
	ldr	x19, [x8]
LBB27_51:                               ;   Parent Loop BB27_41 Depth=1
                                        ;     Parent Loop BB27_42 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB27_52 Depth 4
	mov	x20, #0                         ; =0x0
LBB27_52:                               ;   Parent Loop BB27_41 Depth=1
                                        ;     Parent Loop BB27_42 Depth=2
                                        ;       Parent Loop BB27_51 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB27_54
; %bb.53:                               ;   in Loop: Header=BB27_52 Depth=4
Ltmp389:
	mov	x0, x24
	bl	_objc_enumerationMutation
Ltmp390:
LBB27_54:                               ;   in Loop: Header=BB27_52 Depth=4
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x20, lsl #3]
Ltmp391:
	bl	_mw_attachGestureToView
Ltmp392:
; %bb.55:                               ;   in Loop: Header=BB27_52 Depth=4
	add	x20, x20, #1
	subs	x25, x25, #1
	b.ne	LBB27_52
; %bb.56:                               ;   in Loop: Header=BB27_51 Depth=3
Ltmp394:
	add	x2, sp, #16
	add	x3, sp, #208
	mov	x0, x24
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp395:
; %bb.57:                               ;   in Loop: Header=BB27_51 Depth=3
	mov	x25, x0
	cbnz	x0, LBB27_51
LBB27_58:                               ;   in Loop: Header=BB27_42 Depth=2
Ltmp397:
	mov	x0, x24
	bl	_objc_release
Ltmp398:
LBB27_59:                               ;   in Loop: Header=BB27_42 Depth=2
	add	x28, x28, #1
	cmp	x28, x23
	b.ne	LBB27_42
; %bb.60:                               ;   in Loop: Header=BB27_41 Depth=1
Ltmp399:
	add	x2, sp, #80
	add	x3, sp, #336
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp400:
; %bb.61:                               ;   in Loop: Header=BB27_41 Depth=1
	mov	x23, x0
	cbnz	x0, LBB27_41
LBB27_62:
Ltmp402:
	mov	x0, x22
	bl	_objc_release
Ltmp403:
; %bb.63:
Ltmp404:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
Ltmp405:
	b	LBB27_76
LBB27_64:
Ltmp377:
	cbz	w1, LBB27_68
	b	LBB27_74
LBB27_65:
Ltmp401:
	b	LBB27_73
LBB27_66:
Ltmp370:
	b	LBB27_73
LBB27_67:
Ltmp406:
LBB27_68:
	bl	__Unwind_Resume
LBB27_69:
Ltmp367:
	b	LBB27_73
LBB27_70:
Ltmp388:
	b	LBB27_73
LBB27_71:
Ltmp396:
	b	LBB27_73
LBB27_72:
Ltmp393:
LBB27_73:
	mov	x8, x1
	cbz	w8, LBB27_68
LBB27_74:
	cmp	w1, #1
	b.ne	LBB27_68
; %bb.75:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB27_76:
	ldur	x8, [x29, #-96]
Lloh667:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh668:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh669:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_78
; %bb.77:
	add	sp, sp, #608
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB27_78:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdrGotLdr	Lloh619, Lloh620, Lloh621
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpLdrGotLdr	Lloh646, Lloh647, Lloh648
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpAdrp	Lloh657, Lloh659
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdrGotLdr	Lloh667, Lloh668, Lloh669
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp317-Lfunc_begin3           ; >> Call Site 1 <<
	.uleb128 Ltmp318-Ltmp317                ;   Call between Ltmp317 and Ltmp318
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp318-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp319-Ltmp318                ;   Call between Ltmp318 and Ltmp319
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp319-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp328-Ltmp319                ;   Call between Ltmp319 and Ltmp328
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp328-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp329-Ltmp328                ;   Call between Ltmp328 and Ltmp329
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp329-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp346-Ltmp329                ;   Call between Ltmp329 and Ltmp346
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp346-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp347-Ltmp346                ;   Call between Ltmp346 and Ltmp347
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp347-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp356-Ltmp347                ;   Call between Ltmp347 and Ltmp356
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp356-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp357-Ltmp356                ;   Call between Ltmp356 and Ltmp357
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp357-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp362-Ltmp357                ;   Call between Ltmp357 and Ltmp362
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp366-Ltmp363                ;   Call between Ltmp363 and Ltmp366
	.uleb128 Ltmp367-Lfunc_begin3           ;     jumps to Ltmp367
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp368-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp369-Ltmp368                ;   Call between Ltmp368 and Ltmp369
	.uleb128 Ltmp370-Lfunc_begin3           ;     jumps to Ltmp370
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp371-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Ltmp372-Ltmp371                ;   Call between Ltmp371 and Ltmp372
	.uleb128 Ltmp406-Lfunc_begin3           ;     jumps to Ltmp406
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin3           ; >> Call Site 13 <<
	.uleb128 Ltmp376-Ltmp373                ;   Call between Ltmp373 and Ltmp376
	.uleb128 Ltmp377-Lfunc_begin3           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp378-Lfunc_begin3           ; >> Call Site 14 <<
	.uleb128 Ltmp387-Ltmp378                ;   Call between Ltmp378 and Ltmp387
	.uleb128 Ltmp388-Lfunc_begin3           ;     jumps to Ltmp388
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp389-Lfunc_begin3           ; >> Call Site 15 <<
	.uleb128 Ltmp392-Ltmp389                ;   Call between Ltmp389 and Ltmp392
	.uleb128 Ltmp393-Lfunc_begin3           ;     jumps to Ltmp393
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp394-Lfunc_begin3           ; >> Call Site 16 <<
	.uleb128 Ltmp395-Ltmp394                ;   Call between Ltmp394 and Ltmp395
	.uleb128 Ltmp396-Lfunc_begin3           ;     jumps to Ltmp396
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp397-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp398-Ltmp397                ;   Call between Ltmp397 and Ltmp398
	.uleb128 Ltmp406-Lfunc_begin3           ;     jumps to Ltmp406
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp399-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp400-Ltmp399                ;   Call between Ltmp399 and Ltmp400
	.uleb128 Ltmp401-Lfunc_begin3           ;     jumps to Ltmp401
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp402-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp405-Ltmp402                ;   Call between Ltmp402 and Ltmp405
	.uleb128 Ltmp406-Lfunc_begin3           ;     jumps to Ltmp406
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp405-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Lfunc_end3-Ltmp405             ;   Call between Ltmp405 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp461:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp461
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_startFollowingDisplay
_mw_startFollowingDisplay:              ; @mw_startFollowingDisplay
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x21, _mw_displayTimer@PAGE
	ldr	x8, [x21, _mw_displayTimer@PAGEOFF]
	cbnz	x8, LBB28_3
; %bb.1:
Lloh670:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
Lloh671:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB28_3
; %bb.2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh674:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh675:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	ldr	x8, [x21, _mw_displayTimer@PAGEOFF]
	str	x0, [x21, _mw_displayTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, _mw_displayTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #51712                      ; =0xca00
	movk	w2, #15258, lsl #16
	mov	w3, #49664                      ; =0xc200
	movk	w3, #3051, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _mw_displayTimer@PAGEOFF]
Lloh676:
	adrp	x0, ___block_literal_global.293@PAGE
Lloh677:
	add	x0, x0, ___block_literal_global.293@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_samae_timer_handler
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _mw_displayTimer@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp462
	brk	#0xc471
Ltmp462:
	b	_dispatch_resume
LBB28_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpAdrp	Lloh670, Lloh672
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpLdrGot	Lloh674, Lloh675
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_startFollowingDisplay_block_invoke
___mw_startFollowingDisplay_block_invoke: ; @__mw_startFollowingDisplay_block_invoke
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #240]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #256]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #272]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #288]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #304]            ; 16-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh678:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh679:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh680:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Ltmp407:
	bl	_mw_followActiveDisplay
Ltmp408:
; %bb.1:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh681:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh682:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp409:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp410:
; %bb.2:
	mov	x19, x0
	cbz	x0, LBB29_22
; %bb.3:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh683:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh684:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp411:
	bl	_objc_msgSend
Ltmp412:
; %bb.4:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh685:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh686:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp413:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp414:
; %bb.5:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh687:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh688:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp415:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp416:
; %bb.6:
	mov	x22, x0
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.297@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.297@PAGEOFF]
Ltmp417:
	bl	_objc_msgSend
Ltmp418:
; %bb.7:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh691:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh692:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp419:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp420:
; %bb.8:
	mov	x23, x0
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	cbz	x0, LBB29_20
; %bb.9:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x27, _OBJC_SELECTOR_REFERENCES_.299@PAGE
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
LBB29_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB29_11 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x24, [x27, _OBJC_SELECTOR_REFERENCES_.299@PAGEOFF]
LBB29_11:                               ;   Parent Loop BB29_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB29_13
; %bb.12:                               ;   in Loop: Header=BB29_11 Depth=2
Ltmp422:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp423:
LBB29_13:                               ;   in Loop: Header=BB29_11 Depth=2
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp424:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp425:
; %bb.14:                               ;   in Loop: Header=BB29_11 Depth=2
Ltmp426:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp427:
; %bb.15:                               ;   in Loop: Header=BB29_11 Depth=2
	tbz	w0, #0, LBB29_17
; %bb.16:                               ;   in Loop: Header=BB29_11 Depth=2
Ltmp428:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp429:
LBB29_17:                               ;   in Loop: Header=BB29_11 Depth=2
	add	x20, x20, #1
	subs	x23, x23, #1
	b.ne	LBB29_11
; %bb.18:                               ;   in Loop: Header=BB29_10 Depth=1
Ltmp431:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp432:
; %bb.19:                               ;   in Loop: Header=BB29_10 Depth=1
	mov	x23, x0
	cbnz	x0, LBB29_10
LBB29_20:
Ltmp434:
	mov	x0, x21
	bl	_objc_release
Ltmp435:
; %bb.21:
Ltmp436:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp437:
LBB29_22:
Ltmp438:
	mov	x0, x19
	bl	_objc_release
Ltmp439:
LBB29_23:
	ldur	x8, [x29, #-96]
Lloh693:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh694:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh695:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB29_25
; %bb.24:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB29_25:
	bl	___stack_chk_fail
LBB29_26:
Ltmp440:
LBB29_27:
	bl	__Unwind_Resume
LBB29_28:
Ltmp421:
	cbz	w1, LBB29_27
	b	LBB29_32
LBB29_29:
Ltmp433:
	b	LBB29_31
LBB29_30:
Ltmp430:
LBB29_31:
	mov	x8, x1
	cbz	w8, LBB29_27
LBB29_32:
	cmp	w1, #1
	b.ne	LBB29_27
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_23
	.loh AdrpLdrGotLdr	Lloh678, Lloh679, Lloh680
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpLdrGotLdr	Lloh693, Lloh694, Lloh695
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp407-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp418-Ltmp407                ;   Call between Ltmp407 and Ltmp418
	.uleb128 Ltmp421-Lfunc_begin4           ;     jumps to Ltmp421
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp418-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp419-Ltmp418                ;   Call between Ltmp418 and Ltmp419
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp420-Ltmp419                ;   Call between Ltmp419 and Ltmp420
	.uleb128 Ltmp421-Lfunc_begin4           ;     jumps to Ltmp421
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp422-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp429-Ltmp422                ;   Call between Ltmp422 and Ltmp429
	.uleb128 Ltmp430-Lfunc_begin4           ;     jumps to Ltmp430
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp431-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp432-Ltmp431                ;   Call between Ltmp431 and Ltmp432
	.uleb128 Ltmp433-Lfunc_begin4           ;     jumps to Ltmp433
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp434-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp439-Ltmp434                ;   Call between Ltmp434 and Ltmp439
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp439             ;   Call between Ltmp439 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp463:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp463
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_bundleIDFromLayout
_mw_bundleIDFromLayout:                 ; @mw_bundleIDFromLayout
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh696:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh697:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh698:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB30_27
; %bb.1:
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh700:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB30_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh702:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB30_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.215@PAGE
LBB30_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB30_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
LBB30_5:                                ;   Parent Loop BB30_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB30_7
; %bb.6:                                ;   in Loop: Header=BB30_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB30_7:                                ;   in Loop: Header=BB30_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB30_9
; %bb.8:                                ;   in Loop: Header=BB30_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB30_15
LBB30_9:                                ;   in Loop: Header=BB30_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB30_5
; %bb.10:                               ;   in Loop: Header=BB30_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB30_4
LBB30_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB30_12:
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh704:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB30_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh706:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB30_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB30_31
LBB30_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB30_30
LBB30_16:
	mov	x0, x20
	bl	_objc_release
LBB30_17:
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh708:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB30_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB30_23
LBB30_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh709:
	adrp	x1, l_.str.304@PAGE
Lloh710:
	add	x1, x1, l_.str.304@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB30_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB30_22
LBB30_21:
	mov	x20, #0                         ; =0x0
LBB30_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB30_27
LBB30_23:
Lloh711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh713:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh714:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB30_28
; %bb.24:
Lloh715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh716:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh718:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB30_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB30_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB30_29
LBB30_27:
	mov	x23, #0                         ; =0x0
	b	LBB30_32
LBB30_28:
	mov	x23, #0                         ; =0x0
LBB30_29:
	mov	x0, x21
LBB30_30:
	bl	_objc_release
LBB30_31:
	mov	x0, x20
	bl	_objc_release
LBB30_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh719:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh720:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh721:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp464
	brk	#0xc471
Ltmp464:
	b	_objc_autoreleaseReturnValue
LBB30_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh696, Lloh697, Lloh698
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpLdrGotLdr	Lloh719, Lloh720, Lloh721
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_sceneIDFromLayout
_mw_sceneIDFromLayout:                  ; @mw_sceneIDFromLayout
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh722:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh723:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh724:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB31_27
; %bb.1:
Lloh725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh726:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB31_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh727:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh728:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB31_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.310@PAGE
LBB31_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB31_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
LBB31_5:                                ;   Parent Loop BB31_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB31_7
; %bb.6:                                ;   in Loop: Header=BB31_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB31_7:                                ;   in Loop: Header=BB31_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB31_9
; %bb.8:                                ;   in Loop: Header=BB31_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB31_15
LBB31_9:                                ;   in Loop: Header=BB31_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB31_5
; %bb.10:                               ;   in Loop: Header=BB31_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB31_4
LBB31_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB31_12:
Lloh729:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh730:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB31_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh732:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB31_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB31_31
LBB31_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB31_30
LBB31_16:
	mov	x0, x20
	bl	_objc_release
LBB31_17:
Lloh733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh734:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB31_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB31_23
LBB31_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh735:
	adrp	x1, l_.str.304@PAGE
Lloh736:
	add	x1, x1, l_.str.304@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB31_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB31_22
LBB31_21:
	mov	x20, #0                         ; =0x0
LBB31_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB31_27
LBB31_23:
Lloh737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh739:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh740:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB31_28
; %bb.24:
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh743:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh744:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB31_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB31_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB31_29
LBB31_27:
	mov	x23, #0                         ; =0x0
	b	LBB31_32
LBB31_28:
	mov	x23, #0                         ; =0x0
LBB31_29:
	mov	x0, x21
LBB31_30:
	bl	_objc_release
LBB31_31:
	mov	x0, x20
	bl	_objc_release
LBB31_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh745:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh746:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh747:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB31_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp465
	brk	#0xc471
Ltmp465:
	b	_objc_autoreleaseReturnValue
LBB31_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh722, Lloh723, Lloh724
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpLdr	Lloh729, Lloh730
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpLdrGotLdr	Lloh745, Lloh746, Lloh747
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_findAppLayout
_mw_findAppLayout:                      ; @mw_findAppLayout
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	bl	_objc_retain
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB32_5
; %bb.1:
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.322@PAGE
Lloh749:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.322@PAGEOFF]
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh751:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
	mov	x22, x19
LBB32_2:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB32_4
; %bb.3:                                ;   in Loop: Header=BB32_2 Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB32_6
LBB32_4:                                ;   in Loop: Header=BB32_2 Depth=1
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x23
	cbnz	x23, LBB32_2
	b	LBB32_7
LBB32_5:
	mov	x23, #0                         ; =0x0
	b	LBB32_7
LBB32_6:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
LBB32_7:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp466
	brk	#0xc471
Ltmp466:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpAdrp	Lloh748, Lloh750
	.loh AdrpLdr	Lloh748, Lloh749
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_openInWindow
lCPI33_0:
	.long	838860800                       ; 0x32000000
	.long	48                              ; 0x30
lCPI33_1:
	.long	536870912                       ; 0x20000000
	.long	32                              ; 0x20
lCPI33_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_openInWindow:                       ; @mw_openInWindow
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_objc_retain
	mov	x19, x0
Lloh752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.412@PAGE
Lloh753:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.412@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB33_3
; %bb.1:
	str	x19, [sp]
Lloh754:
	adrp	x0, l__unnamed_cfstring_.415@PAGE
Lloh755:
	add	x0, x0, l__unnamed_cfstring_.415@PAGEOFF
	bl	_rl_log
Lloh756:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGE
Lloh757:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Lloh758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh760:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.420@PAGE
Lloh761:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.420@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	sub	x21, x29, #80
	stp	xzr, x21, [x29, #-80]
Lloh762:
	adrp	x8, lCPI33_0@PAGE
Lloh763:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	stur	d0, [x29, #-64]
	add	x8, x21, #24
	adrp	x16, ___Block_byref_object_copy_@PAGE
	add	x16, x16, ___Block_byref_object_copy_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-56]
	add	x8, x21, #32
	adrp	x16, ___Block_byref_object_dispose_@PAGE
	add	x16, x16, ___Block_byref_object_dispose_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-48]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh764:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh765:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	stur	x0, [x29, #-40]
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x20, [x8, #40]
	mov	x0, #0                          ; =0x0
	mov	x1, #0                          ; =0x0
	bl	_dispatch_walltime
	mov	x1, x0
	mov	x0, x20
	mov	w2, #41728                      ; =0xa300
	movk	w2, #4577, lsl #16
	mov	x3, #0                          ; =0x0
	bl	_dispatch_source_set_timer
	add	x8, sp, #64
	stp	xzr, x8, [sp, #64]
Lloh766:
	adrp	x9, lCPI33_1@PAGE
Lloh767:
	ldr	d0, [x9, lCPI33_1@PAGEOFF]
	str	d0, [sp, #80]
	str	wzr, [sp, #88]
	ldur	x9, [x29, #-72]
	ldr	x20, [x9, #40]
	add	x9, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh768:
	adrp	x10, lCPI33_2@PAGE
Lloh769:
	ldr	d0, [x10, lCPI33_2@PAGEOFF]
	str	d0, [sp, #16]
	add	x9, x9, #16
	adrp	x16, ___mw_openInWindow_block_invoke@PAGE
	add	x16, x16, ___mw_openInWindow_block_invoke@PAGEOFF
	pacia	x16, x9
Lloh770:
	adrp	x9, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGE
Lloh771:
	add	x9, x9, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGEOFF
	stp	x16, x9, [sp, #24]
	str	x8, [sp, #48]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #40]
	str	x21, [sp, #56]
Ltmp441:
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp442:
; %bb.2:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_samae_timer_handler
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x0, [x8, #40]
	bl	_dispatch_resume
	ldr	x0, [sp, #40]
	bl	_objc_release
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldur	x0, [x29, #-40]
	bl	_objc_release
LBB33_3:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB33_4:
Ltmp443:
	mov	x19, x0
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdrGot	Lloh764, Lloh765
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpAdrp	Lloh756, Lloh758
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdd	Lloh754, Lloh755
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp441-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp441
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp443-Lfunc_begin5           ;     jumps to Ltmp443
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp442-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp442             ;   Call between Ltmp442 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __Block_byref_object_copy_
___Block_byref_object_copy_:            ; @__Block_byref_object_copy_
	.cfi_startproc
; %bb.0:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __Block_byref_object_dispose_
___Block_byref_object_dispose_:         ; @__Block_byref_object_dispose_
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #40]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_openInWindow_block_invoke
___mw_openInWindow_block_invoke:        ; @__mw_openInWindow_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w9, w9, #1
	str	w9, [x8, #24]
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	cmp	w8, #21
	b.lt	LBB36_2
; %bb.1:
	ldr	x8, [x19, #32]
	str	x8, [sp]
Lloh772:
	adrp	x0, l__unnamed_cfstring_.423@PAGE
Lloh773:
	add	x0, x0, l__unnamed_cfstring_.423@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x20, [x8, #40]
	str	xzr, [x8, #40]
	b	LBB36_6
LBB36_2:
Lloh774:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh775:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh777:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB36_6
; %bb.3:
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh779:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB36_6
; %bb.4:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB36_6
; %bb.5:
	mov	x21, x0
	ldr	x8, [x19, #32]
	stp	x0, x8, [sp]
Lloh780:
	adrp	x0, l__unnamed_cfstring_.426@PAGE
Lloh781:
	add	x0, x0, l__unnamed_cfstring_.426@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	_mw_createWindowForApp
	mov	x0, x21
	bl	_objc_release
LBB36_6:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp467
	brk	#0xc471
Ltmp467:
	b	_objc_release
	.loh AdrpAdd	Lloh772, Lloh773
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpAdrp	Lloh774, Lloh776
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpAdd	Lloh780, Lloh781
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40r48r ; -- Begin function __copy_helper_block_e8_32s40r48r
	.globl	___copy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40r48r
	.p2align	2
___copy_helper_block_e8_32s40r48r:      ; @__copy_helper_block_e8_32s40r48r
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x1, [x19, #40]
	add	x0, x20, #40
	mov	w2, #8                          ; =0x8
	bl	__Block_object_assign
	ldr	x1, [x19, #48]
	add	x0, x20, #48
	mov	w2, #8                          ; =0x8
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp468
	brk	#0xc471
Ltmp468:
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40r48r ; -- Begin function __destroy_helper_block_e8_32s40r48r
	.globl	___destroy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40r48r
	.p2align	2
___destroy_helper_block_e8_32s40r48r:   ; @__destroy_helper_block_e8_32s40r48r
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #48]
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #40]
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp469
	brk	#0xc471
Ltmp469:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_handleShortcut
lCPI39_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_handleShortcut:                     ; @mw_handleShortcut
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh783:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_4
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Lloh786:
	adrp	x2, l__unnamed_cfstring_.160@PAGE
Lloh787:
	add	x2, x2, l__unnamed_cfstring_.160@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB39_4
; %bb.2:
	cbz	x20, LBB39_5
; %bb.3:
	mov	x0, x20
	bl	_objc_retain
	b	LBB39_6
LBB39_4:
	mov	w21, #0                         ; =0x0
	b	LBB39_7
LBB39_5:
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB39_6:
	mov	x21, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh790:
	adrp	x9, lCPI39_0@PAGE
Lloh791:
	ldr	d0, [x9, lCPI39_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___mw_handleShortcut_block_invoke@PAGE
	add	x16, x16, ___mw_handleShortcut_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh792:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh793:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x21, [sp, #40]
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_dispatch_async
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	w21, #1                         ; =0x1
LBB39_7:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpLdr	Lloh790, Lloh791
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_handleShortcut_block_invoke
___mw_handleShortcut_block_invoke:      ; @__mw_handleShortcut_block_invoke
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_mw_openInWindow
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_attachGestureToView
_mw_attachGestureToView:                ; @mw_attachGestureToView
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
Lloh794:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh795:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh796:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	mov	x19, x0
	bl	_rl_object_getClassName
	cbz	x0, LBB41_6
; %bb.1:
	mov	x20, x0
Lloh797:
	adrp	x1, l_.str.185@PAGE
Lloh798:
	add	x1, x1, l_.str.185@PAGEOFF
	bl	_strstr
	cbnz	x0, LBB41_3
; %bb.2:
Lloh799:
	adrp	x1, l_.str.190@PAGE
Lloh800:
	add	x1, x1, l_.str.190@PAGEOFF
	mov	x0, x20
	bl	_strstr
	cbz	x0, LBB41_6
LBB41_3:
Lloh801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh802:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB41_6
; %bb.4:
Lloh803:
	adrp	x1, l_.str.437@PAGE
Lloh804:
	add	x1, x1, l_.str.437@PAGEOFF
	mov	x0, x19
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_release
	cbnz	x22, LBB41_6
; %bb.5:
Lloh805:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGE
Lloh806:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.311@PAGEOFF]
	bl	_objc_alloc
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
	mov	x2, x19
	mov	x3, x21
	bl	_objc_msgSend
	mov	x21, x0
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh811:
	adrp	x1, l_.str.437@PAGE
Lloh812:
	add	x1, x1, l_.str.437@PAGEOFF
	mov	x0, x19
	mov	x2, x21
	mov	w3, #769                        ; =0x301
	bl	_rl_objc_setAssociatedObject
	str	x20, [sp]
Lloh813:
	adrp	x0, l__unnamed_cfstring_.440@PAGE
Lloh814:
	add	x0, x0, l__unnamed_cfstring_.440@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
LBB41_6:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh816:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh818:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB41_13
; %bb.7:
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x23, [x8]
LBB41_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_9 Depth 2
	mov	x24, #0                         ; =0x0
LBB41_9:                                ;   Parent Loop BB41_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB41_11
; %bb.10:                               ;   in Loop: Header=BB41_9 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB41_11:                               ;   in Loop: Header=BB41_9 Depth=2
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x24, lsl #3]
	bl	_mw_attachGestureToView
	add	x24, x24, #1
	subs	x22, x22, #1
	b.ne	LBB41_9
; %bb.12:                               ;   in Loop: Header=BB41_8 Depth=1
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB41_8
LBB41_13:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-72]
Lloh819:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh820:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh821:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_15
; %bb.14:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
LBB41_15:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh794, Lloh795, Lloh796
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpLdrGotLdr	Lloh819, Lloh820, Lloh821
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,__activeAssertions,8,3 ; @_activeAssertions
.zerofill __DATA,__bss,_mw_displayTimer,8,3 ; @mw_displayTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[MilkyWayReborn] Creating window for %@ (scene: %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	51                              ; 0x33

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_MWBackgrounderManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"setForegroundSceneID:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"setForeground:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.5"
_OBJC_CLASSLIST_REFERENCES_$_.5:
	.quad	_OBJC_CLASS_$_MWSceneHelper

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"wakeUpScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.8"
_OBJC_CLASSLIST_REFERENCES_$_.8:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"[MilkyWayReborn] ERROR: No host window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"getFBScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__cstring,cstring_literals
l_.str.15:                              ; @.str.15
	.asciz	"[MilkyWayReborn] Scene lookup result: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.16
l__unnamed_cfstring_.16:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.15
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"[MilkyWayReborn] Scene retry with sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"[MilkyWayReborn] ERROR: Could not find FBScene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.22
l__unnamed_cfstring_.22:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.21
	.quad	53                              ; 0x35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"setSceneForeground:foreground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"[MilkyWayReborn] Container created: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"layerManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.32:               ; @OBJC_METH_VAR_NAME_.32
	.asciz	"layers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.33
_OBJC_SELECTOR_REFERENCES_.33:
	.quad	l_OBJC_METH_VAR_NAME_.32

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"[MilkyWayReborn] Scene layers count: %lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.35
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"_createHostViewForLayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"createLayerHostView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__cstring,cstring_literals
l_.str.52:                              ; @.str.52
	.asciz	"[MilkyWayReborn] ERROR: Could not create content view for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.53
l__unnamed_cfstring_.53:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.52
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.56"
_OBJC_CLASSLIST_REFERENCES_$_.56:
	.quad	_OBJC_CLASS_$_MWWindowView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"initWithContentView:identifier:scene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__cstring,cstring_literals
l_.str.60:                              ; @.str.60
	.asciz	"SBApplicationController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.61
l__unnamed_cfstring_.61:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.60
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"applicationWithBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"displayName"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"titleLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"contentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"layoutContentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"addWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"startKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"[MilkyWayReborn] Window created successfully for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"pid"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.83"
_OBJC_CLASSLIST_REFERENCES_$_.83:
	.quad	_OBJC_CLASS_$_NSInvocation

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"methodSignatureForSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"invocationWithMethodSignature:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"setSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"setTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"invoke"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"getReturnValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"processState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"[MilkyWayReborn] App %@ PID: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"RBSTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"RBSLegacyAttribute"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"RBSAssertion"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"targetWithPid:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"attributeWithReason:flags:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__TEXT,__cstring,cstring_literals
l_.str.115:                             ; @.str.115
	.asciz	"MilkyWayReborn keeping app alive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.116
l__unnamed_cfstring_.116:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.115
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.117"
_OBJC_CLASSLIST_REFERENCES_$_.117:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"initWithExplanation:target:attributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"acquireWithError:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"setProcessAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.126"
_OBJC_CLASSLIST_REFERENCES_$_.126:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"[MilkyWayReborn] RBSAssertion acquired AND retained for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.131
l__unnamed_cfstring_.131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.130
	.quad	66                              ; 0x42

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"[MilkyWayReborn] task_resume(%d) = %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"[MilkyWayReborn] task_for_pid(%d) failed: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"[MilkyWayReborn] Sent SIGCONT to %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"[MilkyWayReborn] RBSAssertion FAILED for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.145:                             ; @.str.145
	.asciz	"[MilkyWayReborn] RBS classes missing: target=%d attr=%d assertion=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.146
l__unnamed_cfstring_.146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.145
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"[MilkyWayReborn] Could not get PID for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.149
l__unnamed_cfstring_.149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.148
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"[MilkyWayReborn] RBSAssertion exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.152
l__unnamed_cfstring_.152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.151
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"updateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"layoutSubviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__cstring,cstring_literals
l_.str.157:                             ; @.str.157
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_40_e8_32s_e5_v8?0l" ; @"__block_descriptor_40_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.157
	.quad	256                             ; 0x100

	.private_extern	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40s48s_e5_v8\01?0l"
	.globl	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40s48s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	l_.str.157
	.quad	768                             ; 0x300

	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"com.milkyway.reborn.openwindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"[MilkyWayReborn] Loaded (iOS %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.164"
_OBJC_CLASSLIST_REFERENCES_$_.164:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"systemVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"SBApplication"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"isMedusaCapable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBApplication$isMedusaCapable,8,3 ; @"_logos_orig$_ungrouped$SBApplication$isMedusaCapable"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"_didExitWithContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBApplication$_didExitWithContext$,8,3 ; @"_logos_orig$_ungrouped$SBApplication$_didExitWithContext$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"SpringBoard"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"applicationDidFinishLaunching:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.176
_OBJC_SELECTOR_REFERENCES_.176:
	.quad	l_OBJC_METH_VAR_NAME_.175

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$,8,3 ; @"_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"SBAppLayout"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"mw_bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"mw_sceneIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"rolesToLayoutItemsMap"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"SBFluidSwitcherItemContainer"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"mw_longPressAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"SBAppSwitcherPageView"

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
l_.str.191:                             ; @.str.191
	.asciz	"FBScene"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"updateSettings:withTransitionContext:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

.zerofill __DATA,__bss,__logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$,8,3 ; @"_logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.194:                             ; @.str.194
	.asciz	"UIMutableApplicationSceneSettings"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.195:              ; @OBJC_METH_VAR_NAME_.195
	.asciz	"setDeactivationReasons:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.196
_OBJC_SELECTOR_REFERENCES_.196:
	.quad	l_OBJC_METH_VAR_NAME_.195

.zerofill __DATA,__bss,__logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$,8,3 ; @"_logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.197:                             ; @.str.197
	.asciz	"_UISceneHostingActivationStateHostComponent"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"setForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.199
_OBJC_SELECTOR_REFERENCES_.199:
	.quad	l_OBJC_METH_VAR_NAME_.198

.zerofill __DATA,__bss,__logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$,8,3 ; @"_logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"FBSceneLayerManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"_setLayers:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.202
_OBJC_SELECTOR_REFERENCES_.202:
	.quad	l_OBJC_METH_VAR_NAME_.201

.zerofill __DATA,__bss,__logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$,8,3 ; @"_logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.204:              ; @OBJC_METH_VAR_NAME_.204
	.asciz	"applicationShortcutItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.205
_OBJC_SELECTOR_REFERENCES_.205:
	.quad	l_OBJC_METH_VAR_NAME_.204

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBIconView$applicationShortcutItems,8,3 ; @"_logos_orig$_ungrouped$SBIconView$applicationShortcutItems"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"activateShortcut:withBundleIdentifier:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.207
_OBJC_SELECTOR_REFERENCES_.207:
	.quad	l_OBJC_METH_VAR_NAME_.206

.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"SBHIconViewApplicationShortcutsContextMenuProvider"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"shouldActivateApplicationShortcutItem:atIndex:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.210
_OBJC_SELECTOR_REFERENCES_.210:
	.quad	l_OBJC_METH_VAR_NAME_.209

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$,8,3 ; @"_logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.211"
_OBJC_CLASSLIST_REFERENCES_$_.211:
	.quad	_OBJC_CLASS_$_NSBundle

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"mainBundle"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.214:              ; @OBJC_METH_VAR_NAME_.214
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.215
_OBJC_SELECTOR_REFERENCES_.215:
	.quad	l_OBJC_METH_VAR_NAME_.214

	.section	__TEXT,__cstring,cstring_literals
l_.str.217:                             ; @.str.217
	.asciz	"com.apple.springboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.218
l__unnamed_cfstring_.218:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.217
	.quad	21                              ; 0x15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.157
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_89a1da1b_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.221:              ; @OBJC_METH_VAR_NAME_.221
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.222
_OBJC_SELECTOR_REFERENCES_.222:
	.quad	l_OBJC_METH_VAR_NAME_.221

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.226
_OBJC_SELECTOR_REFERENCES_.226:
	.quad	l_OBJC_METH_VAR_NAME_.225

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.228
_OBJC_SELECTOR_REFERENCES_.228:
	.quad	l_OBJC_METH_VAR_NAME_.227

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__cstring,cstring_literals
l_.str.232:                             ; @.str.232
	.asciz	"[MilkyWayReborn] Host window moved to the active display scene %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.233
l__unnamed_cfstring_.233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.232
	.quad	65                              ; 0x41

	.section	__TEXT,__cstring,cstring_literals
l_.str.235:                             ; @.str.235
	.asciz	"_UISceneLayerHostContainerView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.236
l__unnamed_cfstring_.236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.235
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.237:              ; @OBJC_METH_VAR_NAME_.237
	.asciz	"initWithScene:debugDescription:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.238
_OBJC_SELECTOR_REFERENCES_.238:
	.quad	l_OBJC_METH_VAR_NAME_.237

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"instancesRespondToSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.240
_OBJC_SELECTOR_REFERENCES_.240:
	.quad	l_OBJC_METH_VAR_NAME_.239

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"MilkyWayReborn"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"initWithScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.245
_OBJC_SELECTOR_REFERENCES_.245:
	.quad	l_OBJC_METH_VAR_NAME_.244

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.246"
_OBJC_CLASSLIST_REFERENCES_$_.246:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	67                              ; 0x43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.251
_OBJC_SELECTOR_REFERENCES_.251:
	.quad	l_OBJC_METH_VAR_NAME_.250

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.253
_OBJC_SELECTOR_REFERENCES_.253:
	.quad	l_OBJC_METH_VAR_NAME_.252

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"removeWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.259
_OBJC_SELECTOR_REFERENCES_.259:
	.quad	l_OBJC_METH_VAR_NAME_.258

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.261
_OBJC_SELECTOR_REFERENCES_.261:
	.quad	l_OBJC_METH_VAR_NAME_.260

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"[MilkyWayReborn] SpringBoard launched, setting up MilkyWay Reborn"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	65                              ; 0x41

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.265"
_OBJC_CLASSLIST_REFERENCES_$_.265:
	.quad	_OBJC_CLASS_$_MWThemeManager

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.266"
_OBJC_CLASSLIST_REFERENCES_$_.266:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.268
_OBJC_SELECTOR_REFERENCES_.268:
	.quad	l_OBJC_METH_VAR_NAME_.267

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.269:              ; @OBJC_METH_VAR_NAME_.269
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.270
_OBJC_SELECTOR_REFERENCES_.270:
	.quad	l_OBJC_METH_VAR_NAME_.269

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.272
_OBJC_SELECTOR_REFERENCES_.272:
	.quad	l_OBJC_METH_VAR_NAME_.271

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.274
_OBJC_SELECTOR_REFERENCES_.274:
	.quad	l_OBJC_METH_VAR_NAME_.273

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.275"
_OBJC_CLASSLIST_REFERENCES_$_.275:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"setRootViewController:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.278"
_OBJC_CLASSLIST_REFERENCES_$_.278:
	.quad	_OBJC_CLASS_$_MWPassthroughView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.279:              ; @OBJC_METH_VAR_NAME_.279
	.asciz	"setView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.280
_OBJC_SELECTOR_REFERENCES_.280:
	.quad	l_OBJC_METH_VAR_NAME_.279

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.281:              ; @OBJC_METH_VAR_NAME_.281
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.282
_OBJC_SELECTOR_REFERENCES_.282:
	.quad	l_OBJC_METH_VAR_NAME_.281

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.283:              ; @OBJC_METH_VAR_NAME_.283
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.284
_OBJC_SELECTOR_REFERENCES_.284:
	.quad	l_OBJC_METH_VAR_NAME_.283

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.285:              ; @OBJC_METH_VAR_NAME_.285
	.asciz	"setSharedInstance:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.286
_OBJC_SELECTOR_REFERENCES_.286:
	.quad	l_OBJC_METH_VAR_NAME_.285

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.287:              ; @OBJC_METH_VAR_NAME_.287
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.288
_OBJC_SELECTOR_REFERENCES_.288:
	.quad	l_OBJC_METH_VAR_NAME_.287

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"[MilkyWayReborn] Passthrough window created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	43                              ; 0x2b

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.293
___block_literal_global.293:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___mw_startFollowingDisplay_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.295
_OBJC_SELECTOR_REFERENCES_.295:
	.quad	l_OBJC_METH_VAR_NAME_.294

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.296:              ; @OBJC_METH_VAR_NAME_.296
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.297
_OBJC_SELECTOR_REFERENCES_.297:
	.quad	l_OBJC_METH_VAR_NAME_.296

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"followContentOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.299
_OBJC_SELECTOR_REFERENCES_.299:
	.quad	l_OBJC_METH_VAR_NAME_.298

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"allItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.301
_OBJC_SELECTOR_REFERENCES_.301:
	.quad	l_OBJC_METH_VAR_NAME_.300

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"centerItem"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.303
_OBJC_SELECTOR_REFERENCES_.303:
	.quad	l_OBJC_METH_VAR_NAME_.302

	.section	__TEXT,__cstring,cstring_literals
l_.str.304:                             ; @.str.304
	.asciz	"_rolesToLayoutItemsMap"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"allValues"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.306
_OBJC_SELECTOR_REFERENCES_.306:
	.quad	l_OBJC_METH_VAR_NAME_.305

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"uniqueIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.311"
_OBJC_CLASSLIST_REFERENCES_$_.311:
	.quad	_OBJC_CLASS_$_UILongPressGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.312:              ; @OBJC_METH_VAR_NAME_.312
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.313
_OBJC_SELECTOR_REFERENCES_.313:
	.quad	l_OBJC_METH_VAR_NAME_.312

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.314:              ; @OBJC_METH_VAR_NAME_.314
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.315
_OBJC_SELECTOR_REFERENCES_.315:
	.quad	l_OBJC_METH_VAR_NAME_.314

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.316:              ; @OBJC_METH_VAR_NAME_.316
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.317
_OBJC_SELECTOR_REFERENCES_.317:
	.quad	l_OBJC_METH_VAR_NAME_.316

	.section	__TEXT,__cstring,cstring_literals
l_.str.319:                             ; @.str.319
	.asciz	"[MilkyWayReborn] Long press detected on SBFluidSwitcherItemContainer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.320
l__unnamed_cfstring_.320:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.319
	.quad	68                              ; 0x44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.321:              ; @OBJC_METH_VAR_NAME_.321
	.asciz	"appLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.322
_OBJC_SELECTOR_REFERENCES_.322:
	.quad	l_OBJC_METH_VAR_NAME_.321

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"[MilkyWayReborn] appLayout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.325
l__unnamed_cfstring_.325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.324
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.327:                             ; @.str.327
	.asciz	"[MilkyWayReborn] bundleID: %@, sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"isRunning"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.330
_OBJC_SELECTOR_REFERENCES_.330:
	.quad	l_OBJC_METH_VAR_NAME_.329

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"[MilkyWayReborn] App not running: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"SBMainSwitcherViewController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"SBAppLayout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"_dismissSwitcherNoninteractivelyToAppLayout:dismissFloatingSwitcher:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.341
_OBJC_SELECTOR_REFERENCES_.341:
	.quad	l_OBJC_METH_VAR_NAME_.340

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.342:              ; @OBJC_METH_VAR_NAME_.342
	.asciz	"homeScreenAppLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.343
_OBJC_SELECTOR_REFERENCES_.343:
	.quad	l_OBJC_METH_VAR_NAME_.342

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.345
_OBJC_SELECTOR_REFERENCES_.345:
	.quad	l_OBJC_METH_VAR_NAME_.344

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"[MilkyWayReborn] Long press detected on SBAppSwitcherPageView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"[MilkyWayReborn] appLayout from superview walk: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"shouldKeepForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.353
_OBJC_SELECTOR_REFERENCES_.353:
	.quad	l_OBJC_METH_VAR_NAME_.352

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.355
_OBJC_SELECTOR_REFERENCES_.355:
	.quad	l_OBJC_METH_VAR_NAME_.354

	.section	__TEXT,__cstring,cstring_literals
l_.str.357:                             ; @.str.357
	.asciz	"_identifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.358
l__unnamed_cfstring_.358:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.357
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"_sceneIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.361
l__unnamed_cfstring_.361:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.360
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"_bundleIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.364
l__unnamed_cfstring_.364:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.363
	.quad	17                              ; 0x11

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.358
	.quad	l__unnamed_cfstring_.361
	.quad	l__unnamed_cfstring_.364

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"identifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"foregroundBundleIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched bundleID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	61                              ; 0x3d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"foregroundSceneIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched sceneID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"hostScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.382
_OBJC_SELECTOR_REFERENCES_.382:
	.quad	l_OBJC_METH_VAR_NAME_.381

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"persistentIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.384
_OBJC_SELECTOR_REFERENCES_.384:
	.quad	l_OBJC_METH_VAR_NAME_.383

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.386
_OBJC_SELECTOR_REFERENCES_.386:
	.quad	l_OBJC_METH_VAR_NAME_.385

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"identityToken"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"notifyUpdateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.390
_OBJC_SELECTOR_REFERENCES_.390:
	.quad	l_OBJC_METH_VAR_NAME_.389

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"applicationBundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"applicationBundleIdentifierForShortcuts"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.394
_OBJC_SELECTOR_REFERENCES_.394:
	.quad	l_OBJC_METH_VAR_NAME_.393

	.section	__TEXT,__cstring,cstring_literals
l_.str.396:                             ; @.str.396
	.asciz	"SBSApplicationShortcutItem"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.397
l__unnamed_cfstring_.397:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.396
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"Open in Window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"setLocalizedTitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.403:              ; @OBJC_METH_VAR_NAME_.403
	.asciz	"setBundleIdentifierToLaunch:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.404
_OBJC_SELECTOR_REFERENCES_.404:
	.quad	l_OBJC_METH_VAR_NAME_.403

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"setType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.406
_OBJC_SELECTOR_REFERENCES_.406:
	.quad	l_OBJC_METH_VAR_NAME_.405

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"arrayByAddingObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.412
_OBJC_SELECTOR_REFERENCES_.412:
	.quad	l_OBJC_METH_VAR_NAME_.411

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"[MilkyWayReborn] Open in Window shortcut for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	47                              ; 0x2f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.416"
_OBJC_CLASSLIST_REFERENCES_$_.416:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.418
_OBJC_SELECTOR_REFERENCES_.418:
	.quad	l_OBJC_METH_VAR_NAME_.417

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"launchApplicationWithIdentifier:suspended:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.420
_OBJC_SELECTOR_REFERENCES_.420:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__cstring,cstring_literals
l_.str.422:                             ; @.str.422
	.asciz	"[MilkyWayReborn] Timed out waiting for scene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.423
l__unnamed_cfstring_.423:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.422
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"[MilkyWayReborn] Scene found: %@ for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	39                              ; 0x27

	.private_extern	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40r48r_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40r48r_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	l_.str.157
	.quad	288                             ; 0x120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"bundleIdentifierToLaunch"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.429:              ; @OBJC_METH_VAR_NAME_.429
	.asciz	"windows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.433"
_OBJC_CLASSLIST_REFERENCES_$_.433:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"[MilkyWayReborn] Passthrough window created at RUNTIME (no respring)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"mw_gr"

l_.str.439:                             ; @.str.439
	.asciz	"[MilkyWayReborn] Attached long-press to existing %s at runtime"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.440
l__unnamed_cfstring_.440:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.439
	.quad	62                              ; 0x3e

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_89a1da1b
	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "CoreMotion"
	.linker_option "-framework", "CoreLocation"
	.linker_option "-framework", "_LocationEssentials"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-framework", "UIUtilities"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"MilkyWay"
.subsections_via_symbols
