	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logosLocalCtor_7d006fd9
__logosLocalCtor_7d006fd9:              ; @_logosLocalCtor_7d006fd9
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
	bl	_foRead
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x19, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh0:
	adrp	x0, ___block_literal_global@PAGE
Lloh1:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_dispatch_after
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh2:
	adrp	x0, l_.str.1@PAGE
Lloh3:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh4:
	adrp	x1, ___block_literal_global.3@PAGE
Lloh5:
	add	x1, x1, ___block_literal_global.3@PAGEOFF
	bl	_rl_pref_changed
Lloh6:
	adrp	x0, l_.str.4@PAGE
Lloh7:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh10:
	adrp	x3, __logos_orig$_ungrouped$UILabel$setFont$@PAGE
Lloh11:
	add	x3, x3, __logos_orig$_ungrouped$UILabel$setFont$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$UILabel$setFont$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UILabel$setFont$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh12:
	adrp	x0, l_.str.7@PAGE
Lloh13:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_rl_getClass
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
Lloh16:
	adrp	x3, __logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGE
Lloh17:
	add	x3, x3, __logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGEOFF
	paciza	x16
	mov	x2, x16
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp181
	brk	#0xc471
Ltmp181:
	b	_MSHookMessageEx
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function foRead
lCPI1_0:
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
lCPI1_1:
	.quad	0x3ff4cccccccccccd              ; double 1.3
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_foRead:                                ; @foRead
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
Lloh18:
	adrp	x20, l_.str.1@PAGE
Lloh19:
	add	x20, x20, l_.str.1@PAGEOFF
Lloh20:
	adrp	x1, l_.str.10@PAGE
Lloh21:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh22:
	adrp	x1, l_.str.11@PAGE
Lloh23:
	add	x1, x1, l_.str.11@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d0, d0, d1
Lloh24:
	adrp	x8, lCPI1_0@PAGE
Lloh25:
	ldr	d1, [x8, lCPI1_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
Lloh26:
	adrp	x8, lCPI1_1@PAGE
Lloh27:
	ldr	d1, [x8, lCPI1_1@PAGEOFF]
	fminnm	d0, d0, d1
Lloh28:
	adrp	x8, _foScale@PAGE
	str	d0, [x8, _foScale@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh30:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Lloh31:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh32:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbz	w0, #0, LBB1_4
LBB1_1:
Lloh33:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh34:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB1_3
; %bb.2:
	str	x19, [sp]
Lloh35:
	adrp	x0, l__unnamed_cfstring_.17@PAGE
Lloh36:
	add	x0, x0, l__unnamed_cfstring_.17@PAGEOFF
	bl	_rl_log
LBB1_3:
	mov	x0, x19
	bl	_objc_release
	mov	x19, #0                         ; =0x0
	b	LBB1_6
LBB1_4:
	cbz	x19, LBB1_6
; %bb.5:
	fmov	d0, #17.00000000
	mov	x0, x19
	mov	w1, #0                          ; =0x0
	bl	_samae_font
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB1_1
LBB1_6:
Lloh37:
	adrp	x0, _foName@PAGE
Lloh38:
	add	x0, x0, _foName@PAGEOFF
	mov	x1, x19
	bl	_objc_storeStrong
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh40:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _foNew@PAGE
	ldr	x8, [x9, _foNew@PAGEOFF]
	str	x0, [x9, _foNew@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x21, _foOld@PAGE
	ldr	x8, [x21, _foOld@PAGEOFF]
	cbnz	x8, LBB1_8
; %bb.7:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _foOld@PAGEOFF]
	str	x0, [x21, _foOld@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB1_8:
	adrp	x25, _foKept@PAGE
	ldr	x8, [x25, _foKept@PAGEOFF]
	cbnz	x8, LBB1_13
; %bb.9:
Lloh41:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh42:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
Lloh47:
	adrp	x2, l__unnamed_cfstring_.25@PAGE
Lloh48:
	add	x2, x2, l__unnamed_cfstring_.25@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB1_11
; %bb.10:
	mov	x0, x23
	bl	_objc_retain
	b	LBB1_12
LBB1_11:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB1_12:
	ldr	x8, [x25, _foKept@PAGEOFF]
	str	x0, [x25, _foKept@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB1_13:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp182
	brk	#0xc471
Ltmp182:
	b	_objc_release
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdrp	Lloh24, Lloh26
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh35, Lloh36
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdrp	Lloh41, Lloh43
	.loh AdrpLdr	Lloh41, Lloh42
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_7d006fd9_block_invoke
____logosLocalCtor_7d006fd9_block_invoke: ; @___logosLocalCtor_7d006fd9_block_invoke
	.cfi_startproc
; %bb.0:
Lloh51:
	adrp	x8, _foName@PAGE
Lloh52:
	ldr	x8, [x8, _foName@PAGEOFF]
	cbnz	x8, LBB2_2
; %bb.1:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh53:
	adrp	x8, _foKept@PAGE
Lloh54:
	ldr	x0, [x8, _foKept@PAGEOFF]
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	cbz	x0, LBB2_3
LBB2_2:
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp183
	brk	#0xc471
Ltmp183:
	b	_foAll
LBB2_3:
	ret
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpAdrp	Lloh53, Lloh55
	.loh AdrpLdr	Lloh53, Lloh54
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function foAll
_foAll:                                 ; @foAll
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #528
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh57:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh58:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh59:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
Ltmp0:
Lloh60:
	adrp	x0, l_.str.4@PAGE
Lloh61:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp1:
; %bb.1:
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh63:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp2:
	add	x2, sp, #192
	sub	x3, x29, #240
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp3:
; %bb.2:
	mov	x21, x0
	cbz	x0, LBB3_53
; %bb.3:
	str	xzr, [sp, #80]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
LBB3_4:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_5 Depth 2
	mov	x25, #0                         ; =0x0
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh65:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh67:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh69:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh71:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh73:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh75:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh77:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh79:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh81:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	stp	x8, x9, [sp, #40]               ; 16-byte Folded Spill
LBB3_5:                                 ;   Parent Loop BB3_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB3_7
; %bb.6:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp4:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp5:
LBB3_7:                                 ;   in Loop: Header=BB3_5 Depth=2
	ldr	x8, [sp, #200]
	ldr	x27, [x8, x25, lsl #3]
Ltmp6:
	mov	x0, x27
	bl	_objc_opt_class
Ltmp7:
; %bb.8:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp8:
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp9:
; %bb.9:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp10:
	mov	x19, x0
	mov	x1, x23
Lloh82:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh83:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	bl	_objc_msgSend
Ltmp11:
; %bb.10:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp13:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Ltmp14:
; %bb.11:                               ;   in Loop: Header=BB3_5 Depth=2
	tbnz	w20, #0, LBB3_44
; %bb.12:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp15:
	mov	x0, x27
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp16:
; %bb.13:                               ;   in Loop: Header=BB3_5 Depth=2
	mov	x26, x0
	cbz	x0, LBB3_18
; %bb.14:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp18:
	mov	x0, x26
	bl	_foKey
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp19:
; %bb.15:                               ;   in Loop: Header=BB3_5 Depth=2
	bl	_objc_retain
	mov	x28, x0
Lloh84:
	adrp	x8, _foOld@PAGE
Lloh85:
	ldr	x0, [x8, _foOld@PAGEOFF]
Ltmp20:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp21:
; %bb.16:                               ;   in Loop: Header=BB3_5 Depth=2
	mov	x19, x0
	cbz	x0, LBB3_19
; %bb.17:                               ;   in Loop: Header=BB3_5 Depth=2
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB3_31
LBB3_18:                                ;   in Loop: Header=BB3_5 Depth=2
	mov	x19, #0                         ; =0x0
	mov	x20, #0                         ; =0x0
	b	LBB3_41
LBB3_19:                                ;   in Loop: Header=BB3_5 Depth=2
Lloh86:
	adrp	x8, _foKept@PAGE
Lloh87:
	ldr	x0, [x8, _foKept@PAGEOFF]
Ltmp22:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp23:
; %bb.20:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp24:
	mov	x20, x0
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp25:
; %bb.21:                               ;   in Loop: Header=BB3_5 Depth=2
	cmp	x0, #2
	b.ne	LBB3_29
; %bb.22:                               ;   in Loop: Header=BB3_5 Depth=2
Lloh88:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh89:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Ltmp26:
	mov	x0, x20
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp27:
; %bb.23:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp28:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp29:
; %bb.24:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp30:
	mov.16b	v8, v0
	mov	x0, x20
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp31:
; %bb.25:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp32:
	mov	x24, x0
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp33:
; %bb.26:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp34:
	mov.16b	v1, v0
	mov	x0, x22
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp35:
; %bb.27:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp37:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Ltmp38:
; %bb.28:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp39:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp40:
	b	LBB3_30
LBB3_29:                                ;   in Loop: Header=BB3_5 Depth=2
	mov	x22, #0                         ; =0x0
LBB3_30:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp41:
	mov	x0, x20
	bl	_objc_release
Ltmp42:
LBB3_31:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp43:
	mov	x0, x19
	bl	_objc_release
Ltmp44:
; %bb.32:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp45:
	mov	x0, x28
	bl	_objc_release
Ltmp46:
; %bb.33:                               ;   in Loop: Header=BB3_5 Depth=2
	cmp	x22, #0
	csel	x0, x26, x22, eq
	bl	_objc_retain
	mov	x19, x0
Ltmp47:
	mov	x0, x22
	bl	_objc_release
Ltmp48:
; %bb.34:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp49:
	mov	x0, x28
	bl	_objc_release
Ltmp50:
; %bb.35:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp51:
	mov	x0, x19
	bl	_foFor
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.36:                               ;   in Loop: Header=BB3_5 Depth=2
	mov	x20, x0
	cbz	x0, LBB3_41
; %bb.37:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp53:
	mov	x0, x20
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
Ltmp54:
; %bb.38:                               ;   in Loop: Header=BB3_5 Depth=2
	tbnz	w0, #0, LBB3_41
; %bb.39:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp55:
	mov	x0, x27
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp56:
; %bb.40:                               ;   in Loop: Header=BB3_5 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	add	w8, w8, #1
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
LBB3_41:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp58:
	mov	x0, x20
	bl	_objc_release
Ltmp59:
; %bb.42:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp60:
	mov	x0, x19
	bl	_objc_release
Ltmp61:
; %bb.43:                               ;   in Loop: Header=BB3_5 Depth=2
Ltmp62:
	mov	x0, x26
	bl	_objc_release
Ltmp63:
LBB3_44:                                ;   in Loop: Header=BB3_5 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB3_5
	b	LBB3_51
LBB3_45:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp17:
	b	LBB3_49
LBB3_46:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp57:
	b	LBB3_49
LBB3_47:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp36:
	b	LBB3_49
LBB3_48:                                ;   in Loop: Header=BB3_5 Depth=2
Ltmp12:
LBB3_49:                                ;   in Loop: Header=BB3_5 Depth=2
	cmp	w1, #1
	b.ne	LBB3_74
; %bb.50:                               ;   in Loop: Header=BB3_5 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_44
LBB3_51:                                ;   in Loop: Header=BB3_4 Depth=1
Ltmp64:
	add	x2, sp, #192
	sub	x3, x29, #240
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp65:
; %bb.52:                               ;   in Loop: Header=BB3_4 Depth=1
	mov	x21, x0
	cbnz	x0, LBB3_4
	b	LBB3_54
LBB3_53:
	str	xzr, [sp, #80]                  ; 8-byte Folded Spill
LBB3_54:
Ltmp66:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp67:
; %bb.55:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
Ltmp68:
Lloh90:
	adrp	x0, l_.str.39@PAGE
Lloh91:
	add	x0, x0, l_.str.39@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp69:
; %bb.56:
Ltmp70:
	mov	x19, x0
	add	x2, sp, #128
	add	x3, sp, #256
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp71:
; %bb.57:
	mov	x20, x0
	cbz	x0, LBB3_68
; %bb.58:
	ldr	x8, [sp, #144]
	ldr	x22, [x8]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.41@PAGE
LBB3_59:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_60 Depth 2
	mov	x24, #0                         ; =0x0
	ldr	x21, [x23, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
LBB3_60:                                ;   Parent Loop BB3_59 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB3_62
; %bb.61:                               ;   in Loop: Header=BB3_60 Depth=2
Ltmp72:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp73:
LBB3_62:                                ;   in Loop: Header=BB3_60 Depth=2
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x24, lsl #3]
Ltmp74:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp75:
LBB3_63:                                ;   in Loop: Header=BB3_60 Depth=2
	add	x24, x24, #1
	subs	x20, x20, #1
	b.ne	LBB3_60
	b	LBB3_66
LBB3_64:                                ;   in Loop: Header=BB3_60 Depth=2
Ltmp76:
	cmp	w1, #1
	b.ne	LBB3_74
; %bb.65:                               ;   in Loop: Header=BB3_60 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_63
LBB3_66:                                ;   in Loop: Header=BB3_59 Depth=1
Ltmp77:
	add	x2, sp, #128
	add	x3, sp, #256
	mov	x0, x19
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp78:
; %bb.67:                               ;   in Loop: Header=BB3_59 Depth=1
	mov	x20, x0
	cbnz	x0, LBB3_59
LBB3_68:
Ltmp79:
	mov	x0, x19
	bl	_objc_release
Ltmp80:
; %bb.69:
Lloh92:
	adrp	x8, _foName@PAGE
Lloh93:
	ldr	x8, [x8, _foName@PAGEOFF]
Lloh94:
	adrp	x9, l__unnamed_cfstring_.47@PAGE
Lloh95:
	add	x9, x9, l__unnamed_cfstring_.47@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Ltmp81:
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	stp	x8, x9, [sp]
Lloh96:
	adrp	x0, l__unnamed_cfstring_.44@PAGE
Lloh97:
	add	x0, x0, l__unnamed_cfstring_.44@PAGEOFF
	bl	_rl_log
Ltmp82:
; %bb.70:
	ldur	x8, [x29, #-112]
Lloh98:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh99:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh100:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB3_72
; %bb.71:
	add	sp, sp, #528
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB3_72:
	bl	___stack_chk_fail
LBB3_73:
Ltmp83:
LBB3_74:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdrGotLdr	Lloh57, Lloh58, Lloh59
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpAdrp	Lloh74, Lloh76
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpAdrp	Lloh70, Lloh72
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpAdrp	Lloh66, Lloh68
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdrp	Lloh64, Lloh66
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdrGotLdr	Lloh98, Lloh99, Lloh100
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp5-Ltmp0                    ;   Call between Ltmp0 and Ltmp5
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp11-Ltmp6                   ;   Call between Ltmp6 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 3 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp19-Ltmp18                  ;   Call between Ltmp18 and Ltmp19
	.uleb128 Ltmp36-Lfunc_begin0            ;     jumps to Ltmp36
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp20-Ltmp19                  ;   Call between Ltmp19 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp36-Lfunc_begin0            ;     jumps to Ltmp36
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp22-Ltmp21                  ;   Call between Ltmp21 and Ltmp22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp35-Ltmp22                  ;   Call between Ltmp22 and Ltmp35
	.uleb128 Ltmp36-Lfunc_begin0            ;     jumps to Ltmp36
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp46-Ltmp37                  ;   Call between Ltmp37 and Ltmp46
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp47-Ltmp46                  ;   Call between Ltmp46 and Ltmp47
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp47-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp50-Ltmp47                  ;   Call between Ltmp47 and Ltmp50
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp56-Ltmp51                  ;   Call between Ltmp51 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin0            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp63-Ltmp58                  ;   Call between Ltmp58 and Ltmp63
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp73-Ltmp64                  ;   Call between Ltmp64 and Ltmp73
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin0            ;     jumps to Ltmp76
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp77-Ltmp75                  ;   Call between Ltmp75 and Ltmp77
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp82-Ltmp77                  ;   Call between Ltmp77 and Ltmp82
	.uleb128 Ltmp83-Lfunc_begin0            ;     jumps to Ltmp83
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp82-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Lfunc_end0-Ltmp82              ;   Call between Ltmp82 and Lfunc_end0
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
Ltmp184:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp184
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_7d006fd9_block_invoke_2
____logosLocalCtor_7d006fd9_block_invoke_2: ; @___logosLocalCtor_7d006fd9_block_invoke_2
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_foRead
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp185
	brk	#0xc471
Ltmp185:
	b	_foAll
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UILabel$setFont$
__logos_method$_ungrouped$UILabel$setFont$: ; @"_logos_method$_ungrouped$UILabel$setFont$"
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
	mov	x19, x1
	mov	x20, x0
Lloh101:
	adrp	x8, __logos_orig$_ungrouped$UILabel$setFont$@PAGE
Lloh102:
	ldr	x22, [x8, __logos_orig$_ungrouped$UILabel$setFont$@PAGEOFF]
	mov	x0, x2
	bl	_foFor
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blraaz	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp186
	brk	#0xc471
Ltmp186:
	b	_objc_release
	.loh AdrpLdr	Lloh101, Lloh102
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBIconLabelImageParametersBuilder$font
__logos_method$_ungrouped$SBIconLabelImageParametersBuilder$font: ; @"_logos_method$_ungrouped$SBIconLabelImageParametersBuilder$font"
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
Lloh103:
	adrp	x8, __logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGE
Lloh104:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_foFor
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp187
	brk	#0xc471
Ltmp187:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh103, Lloh104
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function foKey
_foKey:                                 ; @foKey
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
Lloh105:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh106:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh108:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	bl	_objc_retain
	mov	x21, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	str	d8, [sp, #8]
	str	x20, [sp]
Lloh113:
	adrp	x2, l__unnamed_cfstring_.60@PAGE
Lloh114:
	add	x2, x2, l__unnamed_cfstring_.60@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp188
	brk	#0xc471
Ltmp188:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpAdrp	Lloh105, Lloh107
	.loh AdrpLdr	Lloh105, Lloh106
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function foFor
_foFor:                                 ; @foFor
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #272]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #288]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #304]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #320]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #336]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #352]            ; 16-byte Folded Spill
	add	x29, sp, #352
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh115:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh116:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh117:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB8_32
; %bb.1:
Lloh118:
	adrp	x8, _foName@PAGE
Lloh119:
	ldr	x8, [x8, _foName@PAGEOFF]
	cbz	x8, LBB8_32
; %bb.2:
Ltmp84:
	mov	x0, x19
	bl	_foKey
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp85:
; %bb.3:
	bl	_objc_retain
	mov	x20, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh121:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp86:
Lloh122:
	adrp	x2, l__unnamed_cfstring_.88@PAGE
Lloh123:
	add	x2, x2, l__unnamed_cfstring_.88@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp87:
; %bb.4:
	tbnz	w0, #0, LBB8_7
; %bb.5:
Ltmp88:
Lloh124:
	adrp	x2, l__unnamed_cfstring_.91@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.91@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp89:
; %bb.6:
	tbz	w0, #0, LBB8_33
LBB8_7:
	mov	x0, x20
	bl	_objc_release
LBB8_8:
Lloh126:
	adrp	x8, _foNew@PAGE
Lloh127:
	ldr	x0, [x8, _foNew@PAGEOFF]
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh129:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Ltmp93:
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.9:
	mov	x21, x0
	cbnz	x0, LBB8_65
; %bb.10:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh131:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp96:
Lloh132:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh133:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp97:
; %bb.11:
	mov	x22, x0
	str	x23, [sp, #24]                  ; 8-byte Folded Spill
	mov	w28, #0                         ; =0x0
	cbz	x0, LBB8_20
; %bb.12:
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh134:
	adrp	x24, l__unnamed_nsarray_@PAGE
Lloh135:
	add	x24, x24, l__unnamed_nsarray_@PAGEOFF
LBB8_13:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_14 Depth 2
	mov	x23, #0                         ; =0x0
	ldr	x25, [x26, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
LBB8_14:                                ;   Parent Loop BB8_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB8_16
; %bb.15:                               ;   in Loop: Header=BB8_14 Depth=2
Ltmp99:
	mov	x0, x24
	bl	_objc_enumerationMutation
Ltmp100:
LBB8_16:                                ;   in Loop: Header=BB8_14 Depth=2
	ldr	x8, [sp, #40]
	ldr	x2, [x8, x23, lsl #3]
Ltmp101:
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
Ltmp102:
; %bb.17:                               ;   in Loop: Header=BB8_14 Depth=2
	orr	w28, w0, w28
	add	x23, x23, #1
	subs	x22, x22, #1
	b.ne	LBB8_14
; %bb.18:                               ;   in Loop: Header=BB8_13 Depth=1
Ltmp104:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp105:
; %bb.19:                               ;   in Loop: Header=BB8_13 Depth=1
	mov	x22, x0
	cbnz	x0, LBB8_13
LBB8_20:
Lloh136:
	adrp	x8, _foName@PAGE
Lloh137:
	ldr	x21, [x8, _foName@PAGEOFF]
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh139:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp107:
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
Ltmp108:
; %bb.21:
Lloh140:
	adrp	x8, _foScale@PAGE
Lloh141:
	ldr	d1, [x8, _foScale@PAGEOFF]
	fmul	d0, d0, d1
Ltmp109:
	and	w1, w28, #0x1
	mov	x0, x21
	bl	_samae_font
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp110:
; %bb.22:
	mov	x21, x0
	cbz	x0, LBB8_35
; %bb.23:
Lloh142:
	adrp	x8, _foNew@PAGE
Lloh143:
	ldr	x0, [x8, _foNew@PAGEOFF]
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh145:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp111:
	mov	x1, x25
	mov	x2, x21
	mov	x3, x20
	bl	_objc_msgSend
Ltmp112:
; %bb.24:
Ltmp114:
	mov	x0, x21
	bl	_foKey
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp115:
; %bb.25:
	mov	x22, x0
Lloh146:
	adrp	x8, _foOld@PAGE
Lloh147:
	ldr	x0, [x8, _foOld@PAGEOFF]
Ltmp116:
	mov	x1, x25
	mov	x2, x19
	mov	x3, x22
	bl	_objc_msgSend
Ltmp117:
; %bb.26:
Lloh148:
	adrp	x8, _foKept@PAGE
Lloh149:
	ldr	x0, [x8, _foKept@PAGEOFF]
Ltmp118:
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.27:
	cmp	x0, #0
	cset	w23, eq
Ltmp120:
	bl	_objc_release
Ltmp121:
; %bb.28:
	cbz	w23, LBB8_63
; %bb.29:
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_retain
	mov	x23, x0
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh151:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	mov	x0, x22
	bl	_objc_retain
	mov	x27, x0
Ltmp122:
Lloh152:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh153:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	str	x23, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x28
	bl	_objc_msgSend
Ltmp123:
; %bb.30:
	cbz	w0, LBB8_36
; %bb.31:
Lloh154:
	adrp	x8, _UIFontWeightSemibold@GOTPAGE
Lloh155:
	ldr	x8, [x8, _UIFontWeightSemibold@GOTPAGEOFF]
	b	LBB8_47
LBB8_32:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	b	LBB8_66
LBB8_33:
Ltmp90:
Lloh156:
	adrp	x2, l__unnamed_cfstring_.94@PAGE
Lloh157:
	add	x2, x2, l__unnamed_cfstring_.94@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp91:
; %bb.34:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	tbnz	w21, #0, LBB8_8
LBB8_35:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	b	LBB8_65
LBB8_36:
Ltmp124:
Lloh158:
	adrp	x2, l__unnamed_cfstring_.72@PAGE
Lloh159:
	add	x2, x2, l__unnamed_cfstring_.72@PAGEOFF
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
Ltmp125:
; %bb.37:
	cbz	w0, LBB8_39
; %bb.38:
Lloh160:
	adrp	x8, _UIFontWeightBold@GOTPAGE
Lloh161:
	ldr	x8, [x8, _UIFontWeightBold@GOTPAGEOFF]
	b	LBB8_47
LBB8_39:
Ltmp126:
Lloh162:
	adrp	x2, l__unnamed_cfstring_.75@PAGE
Lloh163:
	add	x2, x2, l__unnamed_cfstring_.75@PAGEOFF
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
Ltmp127:
; %bb.40:
	cbz	w0, LBB8_42
; %bb.41:
Lloh164:
	adrp	x8, _UIFontWeightHeavy@GOTPAGE
Lloh165:
	ldr	x8, [x8, _UIFontWeightHeavy@GOTPAGEOFF]
	b	LBB8_47
LBB8_42:
Ltmp128:
Lloh166:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh167:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
Ltmp129:
; %bb.43:
	cbz	w0, LBB8_45
; %bb.44:
Lloh168:
	adrp	x8, _UIFontWeightMedium@GOTPAGE
Lloh169:
	ldr	x8, [x8, _UIFontWeightMedium@GOTPAGEOFF]
	b	LBB8_47
LBB8_45:
Ltmp130:
Lloh170:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh171:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
Ltmp131:
; %bb.46:
Lloh172:
	adrp	x8, _UIFontWeightLight@GOTPAGE
Lloh173:
	ldr	x8, [x8, _UIFontWeightLight@GOTPAGEOFF]
Lloh174:
	adrp	x9, _UIFontWeightRegular@GOTPAGE
Lloh175:
	ldr	x9, [x9, _UIFontWeightRegular@GOTPAGEOFF]
	cmp	w0, #0
	csel	x8, x8, x9, ne
LBB8_47:
	ldr	d8, [x8]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x28, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp132:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x26
	bl	_objc_msgSend
Ltmp133:
; %bb.48:
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh177:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp134:
	mov	x0, x28
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp135:
; %bb.49:
	mov	x26, x0
	stur	x0, [x29, #-128]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp136:
	mov	x1, x23
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp137:
; %bb.50:
	mov	x28, x0
	stur	x0, [x29, #-120]
Lloh178:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
Lloh179:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh181:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Ltmp138:
	sub	x2, x29, #128
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp139:
; %bb.51:
	mov	x23, x0
Lloh182:
	adrp	x8, _foKept@PAGE
Lloh183:
	ldr	x0, [x8, _foKept@PAGEOFF]
Ltmp140:
	mov	x1, x25
	mov	x2, x23
	mov	x3, x27
	bl	_objc_msgSend
Ltmp141:
; %bb.52:
Ltmp142:
	mov	x0, x27
	bl	_objc_release
Ltmp143:
; %bb.53:
Ltmp144:
	mov	x0, x23
	bl	_objc_release
Ltmp145:
; %bb.54:
Ltmp146:
	mov	x0, x28
	bl	_objc_release
Ltmp147:
; %bb.55:
Ltmp148:
	mov	x0, x26
	bl	_objc_release
Ltmp149:
; %bb.56:
Lloh184:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGE
Lloh185:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.20@PAGEOFF]
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Ltmp150:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.57:
	mov	x25, x0
Lloh188:
	adrp	x8, _foKept@PAGE
Lloh189:
	ldr	x0, [x8, _foKept@PAGEOFF]
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp152:
	bl	_objc_msgSend
Ltmp153:
; %bb.58:
	mov	x23, x0
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
Ltmp154:
Lloh194:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh195:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x25
	mov	x2, x23
	bl	_objc_msgSend
Ltmp155:
; %bb.59:
Ltmp164:
	mov	x0, x23
	bl	_objc_release
Ltmp165:
; %bb.60:
Ltmp166:
	mov	x0, x25
	bl	_objc_release
Ltmp167:
; %bb.61:
Ltmp168:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp169:
; %bb.62:
Ltmp170:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp171:
LBB8_63:
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
Ltmp172:
	mov	x0, x22
	bl	_objc_release
Ltmp173:
; %bb.64:
Ltmp174:
	mov	x0, x21
	bl	_objc_release
Ltmp175:
LBB8_65:
Ltmp176:
	mov	x0, x20
	bl	_objc_release
Ltmp177:
LBB8_66:
Ltmp178:
	mov	x0, x19
	bl	_objc_release
Ltmp179:
; %bb.67:
	ldur	x8, [x29, #-112]
Lloh196:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh197:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh198:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_69
; %bb.68:
	mov	x0, x21
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
	add	sp, sp, #368
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp189
	brk	#0xc471
Ltmp189:
	b	_objc_autoreleaseReturnValue
LBB8_69:
	bl	___stack_chk_fail
LBB8_70:
Ltmp98:
	b	LBB8_77
LBB8_71:
Ltmp113:
	b	LBB8_77
LBB8_72:
Ltmp95:
	b	LBB8_77
LBB8_73:
Ltmp156:
	b	LBB8_77
LBB8_74:
Ltmp92:
	b	LBB8_77
LBB8_75:
Ltmp106:
	b	LBB8_77
LBB8_76:
Ltmp103:
LBB8_77:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB8_84
; %bb.78:
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp157:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp158:
; %bb.79:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp159:
	str	x0, [sp]
Lloh199:
	adrp	x0, l__unnamed_cfstring_.85@PAGE
Lloh200:
	add	x0, x0, l__unnamed_cfstring_.85@PAGEOFF
	bl	_rl_log
Ltmp160:
; %bb.80:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
Ltmp162:
	mov	x0, x20
	bl	_objc_release
Ltmp163:
; %bb.81:
	bl	_objc_end_catch
	b	LBB8_66
LBB8_82:
Ltmp161:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB8_84
LBB8_83:
Ltmp180:
	mov	x20, x0
LBB8_84:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh115, Lloh116, Lloh117
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdrp	Lloh126, Lloh128
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpAdrp	Lloh136, Lloh138
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh142, Lloh144
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdrGot	Lloh154, Lloh155
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpLdrGot	Lloh160, Lloh161
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpLdrGot	Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpLdrGot	Lloh168, Lloh169
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpLdrGot	Lloh174, Lloh175
	.loh AdrpLdrGot	Lloh172, Lloh173
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpAdrp	Lloh178, Lloh180
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdrp	Lloh184, Lloh186
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdrp	Lloh188, Lloh190
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdrGotLdr	Lloh196, Lloh197, Lloh198
	.loh AdrpAdd	Lloh199, Lloh200
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp84-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp84
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp92-Lfunc_begin1            ;     jumps to Ltmp92
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp85-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp86-Ltmp85                  ;   Call between Ltmp85 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp89-Ltmp86                  ;   Call between Ltmp86 and Ltmp89
	.uleb128 Ltmp92-Lfunc_begin1            ;     jumps to Ltmp92
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp89-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp93-Ltmp89                  ;   Call between Ltmp89 and Ltmp93
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp93-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp94-Ltmp93                  ;   Call between Ltmp93 and Ltmp94
	.uleb128 Ltmp95-Lfunc_begin1            ;     jumps to Ltmp95
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp97-Ltmp96                  ;   Call between Ltmp96 and Ltmp97
	.uleb128 Ltmp98-Lfunc_begin1            ;     jumps to Ltmp98
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp102-Ltmp99                 ;   Call between Ltmp99 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin1           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin1           ; >> Call Site 9 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp106-Lfunc_begin1           ;     jumps to Ltmp106
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp107-Lfunc_begin1           ; >> Call Site 10 <<
	.uleb128 Ltmp112-Ltmp107                ;   Call between Ltmp107 and Ltmp112
	.uleb128 Ltmp113-Lfunc_begin1           ;     jumps to Ltmp113
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp114-Lfunc_begin1           ; >> Call Site 11 <<
	.uleb128 Ltmp119-Ltmp114                ;   Call between Ltmp114 and Ltmp119
	.uleb128 Ltmp156-Lfunc_begin1           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin1           ; >> Call Site 12 <<
	.uleb128 Ltmp121-Ltmp120                ;   Call between Ltmp120 and Ltmp121
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin1           ; >> Call Site 13 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin1           ; >> Call Site 14 <<
	.uleb128 Ltmp123-Ltmp122                ;   Call between Ltmp122 and Ltmp123
	.uleb128 Ltmp156-Lfunc_begin1           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp123-Lfunc_begin1           ; >> Call Site 15 <<
	.uleb128 Ltmp90-Ltmp123                 ;   Call between Ltmp123 and Ltmp90
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp90-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp91-Ltmp90                  ;   Call between Ltmp90 and Ltmp91
	.uleb128 Ltmp92-Lfunc_begin1            ;     jumps to Ltmp92
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp91-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp124-Ltmp91                 ;   Call between Ltmp91 and Ltmp124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin1           ; >> Call Site 18 <<
	.uleb128 Ltmp141-Ltmp124                ;   Call between Ltmp124 and Ltmp141
	.uleb128 Ltmp156-Lfunc_begin1           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin1           ; >> Call Site 19 <<
	.uleb128 Ltmp149-Ltmp142                ;   Call between Ltmp142 and Ltmp149
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp150-Lfunc_begin1           ; >> Call Site 20 <<
	.uleb128 Ltmp155-Ltmp150                ;   Call between Ltmp150 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin1           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp164-Lfunc_begin1           ; >> Call Site 21 <<
	.uleb128 Ltmp171-Ltmp164                ;   Call between Ltmp164 and Ltmp171
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp171-Lfunc_begin1           ; >> Call Site 22 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin1           ; >> Call Site 23 <<
	.uleb128 Ltmp179-Ltmp172                ;   Call between Ltmp172 and Ltmp179
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp179-Lfunc_begin1           ; >> Call Site 24 <<
	.uleb128 Ltmp157-Ltmp179                ;   Call between Ltmp179 and Ltmp157
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp157-Lfunc_begin1           ; >> Call Site 25 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin1           ; >> Call Site 26 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp159-Lfunc_begin1           ; >> Call Site 27 <<
	.uleb128 Ltmp160-Ltmp159                ;   Call between Ltmp159 and Ltmp160
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin1           ; >> Call Site 28 <<
	.uleb128 Ltmp162-Ltmp160                ;   Call between Ltmp160 and Ltmp162
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin1           ; >> Call Site 29 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp180-Lfunc_begin1           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp163-Lfunc_begin1           ; >> Call Site 30 <<
	.uleb128 Lfunc_end1-Ltmp163             ;   Call between Ltmp163 and Lfunc_end1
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
Ltmp190:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp190
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_7d006fd9_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

.zerofill __DATA,__bss,_foName,8,3      ; @foName
.zerofill __DATA,__bss,_foKept,8,3      ; @foKept
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.1:                               ; @.str.1
	.asciz	"Fonts"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.3
___block_literal_global.3:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_7d006fd9_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"UILabel"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__logos_orig$_ungrouped$UILabel$setFont$,8,3 ; @"_logos_orig$_ungrouped$UILabel$setFont$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"SBIconLabelImageParametersBuilder"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"font"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font,8,3 ; @"_logos_orig$_ungrouped$SBIconLabelImageParametersBuilder$font"
.zerofill __DATA,__bss,_foNew,8,3       ; @foNew
.zerofill __DATA,__bss,_foOld,8,3       ; @foOld
	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"font"

l_.str.11:                              ; @.str.11
	.asciz	"size"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @foScale
_foScale:
	.quad	0x3ff0000000000000              ; double 1

	.section	__TEXT,__cstring,cstring_literals
l_.str.12:                              ; @.str.12
	.asciz	"None"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.12
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"[Fonts] \"%@\" cannot be used"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.17
l__unnamed_cfstring_.17:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.16
	.quad	27                              ; 0x1b

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.20"
_OBJC_CLASSLIST_REFERENCES_$_.20:
	.quad	_OBJC_CLASS_$_NSUserDefaults

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"standardUserDefaults"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"fonts.stock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.25
l__unnamed_cfstring_.25:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.24
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"dictionaryForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"STUIStatusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"isEqual:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"_updateLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__cstring,cstring_literals
l_.str.43:                              ; @.str.43
	.asciz	"[Fonts] %@: %d labels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.44
l__unnamed_cfstring_.44:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.43
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.46:                              ; @.str.46
	.asciz	"font of iOS"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.47
l__unnamed_cfstring_.47:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.46
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.50"
_OBJC_CLASSLIST_REFERENCES_$_.50:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.57"
_OBJC_CLASSLIST_REFERENCES_$_.57:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"%@ %.2f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"fontName"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"pointSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"Semibold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"Bold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"Heavy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"Black"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	5                               ; 0x5

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.69
	.quad	l__unnamed_cfstring_.72
	.quad	l__unnamed_cfstring_.75
	.quad	l__unnamed_cfstring_.78

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"[Fonts] %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.87:                              ; @.str.87
	.asciz	".SF"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.88
l__unnamed_cfstring_.88:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.87
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.90:                              ; @.str.90
	.asciz	".AppleSystem"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.91
l__unnamed_cfstring_.91:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.90
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"SFPro"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.94
l__unnamed_cfstring_.94:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.93
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"Medium"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"Light"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	5                               ; 0x5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.101"
_OBJC_CLASSLIST_REFERENCES_$_.101:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.104"
_OBJC_CLASSLIST_REFERENCES_$_.104:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_7d006fd9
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
	.asciz	"Fonts"
.subsections_via_symbols
