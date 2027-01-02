	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_keyboard_scene_view         ; -- Begin function mw_keyboard_scene_view
	.p2align	2
_mw_keyboard_scene_view:                ; @mw_keyboard_scene_view
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #336]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #352]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #368]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #384]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #400]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #416]            ; 16-byte Folded Spill
	add	x29, sp, #416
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
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov.16b	v8, v1
	mov.16b	v9, v0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
Ltmp0:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_mw_scene_manager
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	mov	x19, x0
Lloh3:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh4:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2:
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp3:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh6:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp4:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp5:
; %bb.3:
	str	x20, [sp, #32]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB0_12
; %bb.4:
Ltmp7:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp8:
; %bb.5:
	mov	x20, x0
	cbz	x0, LBB0_13
; %bb.6:
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp9:
	mov	x0, x20
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	w2, #1                          ; =0x1
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp10:
; %bb.7:
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp11:
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp12:
; %bb.8:
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp14:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp15:
; %bb.9:
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh14:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp17:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp18:
; %bb.10:
	tbz	w0, #0, LBB0_14
; %bb.11:
Ltmp19:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp20:
	b	LBB0_15
LBB0_12:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_59
LBB0_13:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_58
LBB0_14:
	str	xzr, [sp, #8]                   ; 8-byte Folded Spill
LBB0_15:
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	cbz	x8, LBB0_55
; %bb.16:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x9, [sp, #8]                    ; 8-byte Folded Reload
	cbz	x9, LBB0_19
; %bb.17:
	cmp	x9, x8
	b.eq	LBB0_19
; %bb.18:
	stp	x8, x9, [sp, #160]
	add	x2, sp, #160
	mov	w3, #2                          ; =0x2
	b	LBB0_20
LBB0_19:
	str	x8, [sp, #152]
	add	x2, sp, #152
	mov	w3, #1                          ; =0x1
LBB0_20:
Lloh15:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh16:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh18:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
Ltmp21:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp22:
; %bb.21:
	mov	x19, x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp23:
	add	x2, sp, #80
	add	x3, sp, #176
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp24:
; %bb.22:
	mov	x27, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	cbz	x0, LBB0_50
; %bb.23:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #64]              ; 16-byte Folded Spill
LBB0_24:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_25 Depth 2
	mov	x25, #0                         ; =0x0
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh22:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh24:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh26:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh28:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh30:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh32:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
LBB0_25:                                ;   Parent Loop BB0_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB0_27
; %bb.26:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp26:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp27:
LBB0_27:                                ;   in Loop: Header=BB0_25 Depth=2
	ldr	x8, [sp, #88]
	ldr	x26, [x8, x25, lsl #3]
Ltmp28:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x26
	mov	x1, x21
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp29:
; %bb.28:                               ;   in Loop: Header=BB0_25 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x26, x0
Ltmp31:
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp32:
; %bb.29:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_31
; %bb.30:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp33:
	mov	x0, x26
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp34:
LBB0_31:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp35:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp36:
; %bb.32:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_34
; %bb.33:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp37:
	mov	x0, x26
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp38:
LBB0_34:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp39:
	mov	x0, x26
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp40:
; %bb.35:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_37
; %bb.36:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp41:
	mov	x0, x26
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp42:
LBB0_37:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp43:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp44:
; %bb.38:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_40
; %bb.39:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp45:
	mov	x0, x26
	mov	x1, x23
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp46:
LBB0_40:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp47:
	mov	x0, x26
	mov	x1, x28
	bl	_objc_opt_respondsToSelector
Ltmp48:
; %bb.41:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp49:
	mov	x0, x26
	mov	x1, x28
	mov	w2, #4                          ; =0x4
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp50:
LBB0_43:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp51:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp52:
; %bb.44:                               ;   in Loop: Header=BB0_25 Depth=2
	tbz	w0, #0, LBB0_46
; %bb.45:                               ;   in Loop: Header=BB0_25 Depth=2
Ltmp53:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_msgSend
Ltmp54:
LBB0_46:                                ;   in Loop: Header=BB0_25 Depth=2
Ltmp56:
	mov	x0, x26
	bl	_objc_release
Ltmp57:
; %bb.47:                               ;   in Loop: Header=BB0_25 Depth=2
	add	x25, x25, #1
	subs	x27, x27, #1
	b.ne	LBB0_25
; %bb.48:                               ;   in Loop: Header=BB0_24 Depth=1
Ltmp58:
	add	x2, sp, #80
	add	x3, sp, #176
	ldp	x1, x19, [sp, #56]              ; 16-byte Folded Reload
	mov	x0, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp59:
; %bb.49:                               ;   in Loop: Header=BB0_24 Depth=1
	mov	x27, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	cbnz	x0, LBB0_24
	b	LBB0_51
LBB0_50:
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
LBB0_51:
Ltmp61:
	mov	x0, x19
	bl	_objc_release
Ltmp62:
; %bb.52:
Ltmp63:
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	mov	x0, x19
	mov	x1, x28
	mov	w2, #4                          ; =0x4
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp64:
; %bb.53:
Ltmp73:
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp74:
; %bb.54:
	ldp	x9, x8, [sp, #16]               ; 16-byte Folded Reload
	str	x9, [x8]
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_retain
LBB0_55:
Ltmp75:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp76:
; %bb.56:
Ltmp77:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp78:
; %bb.57:
	ldr	x20, [sp, #16]                  ; 8-byte Folded Reload
LBB0_58:
Ltmp79:
	mov	x0, x20
	bl	_objc_release
Ltmp80:
LBB0_59:
Ltmp81:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp82:
LBB0_60:
Ltmp83:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp84:
; %bb.61:
	ldur	x8, [x29, #-112]
Lloh33:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh34:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh35:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_63
; %bb.62:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #416]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #400]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #384]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #368]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #352]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #336]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #320]              ; 16-byte Folded Reload
	add	sp, sp, #432
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp259
	brk	#0xc471
Ltmp259:
	b	_objc_autoreleaseReturnValue
LBB0_63:
	bl	___stack_chk_fail
LBB0_64:
Ltmp16:
	b	LBB0_72
LBB0_65:
Ltmp25:
	b	LBB0_72
LBB0_66:
Ltmp65:
	b	LBB0_72
LBB0_67:
Ltmp13:
	b	LBB0_72
LBB0_68:
Ltmp6:
	b	LBB0_72
LBB0_69:
Ltmp60:
	b	LBB0_72
LBB0_70:
Ltmp30:
	b	LBB0_72
LBB0_71:
Ltmp55:
LBB0_72:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB0_79
; %bb.73:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp66:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp67:
; %bb.74:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp68:
	str	x0, [sp]
Lloh36:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh37:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp69:
; %bb.75:
Ltmp71:
	mov	x0, x19
	bl	_objc_release
Ltmp72:
; %bb.76:
	bl	_objc_end_catch
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	b	LBB0_60
LBB0_77:
Ltmp70:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB0_79
LBB0_78:
Ltmp85:
	mov	x19, x0
LBB0_79:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdrp	Lloh29, Lloh31
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh27, Lloh29
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpAdrp	Lloh25, Lloh27
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdrp	Lloh23, Lloh25
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdrp	Lloh21, Lloh23
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdrGotLdr	Lloh33, Lloh34, Lloh35
	.loh AdrpAdd	Lloh36, Lloh37
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp3-Ltmp0                    ;   Call between Ltmp0 and Ltmp3
	.uleb128 Ltmp6-Lfunc_begin0             ;     jumps to Ltmp6
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp5-Ltmp4                    ;   Call between Ltmp4 and Ltmp5
	.uleb128 Ltmp6-Lfunc_begin0             ;     jumps to Ltmp6
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp12-Ltmp7                   ;   Call between Ltmp7 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin0            ;     jumps to Ltmp13
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp20-Ltmp17                  ;   Call between Ltmp17 and Ltmp20
	.uleb128 Ltmp65-Lfunc_begin0            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp24-Ltmp21                  ;   Call between Ltmp21 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp29-Ltmp26                  ;   Call between Ltmp26 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin0            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp29-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp31-Ltmp29                  ;   Call between Ltmp29 and Ltmp31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp54-Ltmp31                  ;   Call between Ltmp31 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin0            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp59-Ltmp58                  ;   Call between Ltmp58 and Ltmp59
	.uleb128 Ltmp60-Lfunc_begin0            ;     jumps to Ltmp60
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp62-Ltmp61                  ;   Call between Ltmp61 and Ltmp62
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin0            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp74-Ltmp73                  ;   Call between Ltmp73 and Ltmp74
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp84-Ltmp75                  ;   Call between Ltmp75 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp66-Ltmp84                  ;   Call between Ltmp84 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp68-Ltmp67                  ;   Call between Ltmp67 and Ltmp68
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.uleb128 Ltmp70-Lfunc_begin0            ;     jumps to Ltmp70
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp72-Ltmp71                  ;   Call between Ltmp71 and Ltmp72
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Lfunc_end0-Ltmp72              ;   Call between Ltmp72 and Lfunc_end0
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
Ltmp260:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp260
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_scene_manager
_mw_scene_manager:                      ; @mw_scene_manager
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh38:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh39:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh40:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
Lloh41:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGE
Lloh42:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGEOFF]
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp86:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp87:
; %bb.1:
	mov	x20, x0
Lloh45:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGE
Lloh46:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
Ltmp88:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp89:
; %bb.2:
	mov	x21, x0
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh50:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Ltmp90:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp91:
; %bb.3:
	tbz	w0, #0, LBB1_8
; %bb.4:
Ltmp93:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.5:
	mov	x22, x0
	cbz	x0, LBB1_7
; %bb.6:
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
Ltmp95:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp96:
LBB1_7:
	mov	x0, x22
	bl	_objc_release
LBB1_8:
	mov	x0, x21
	bl	_objc_release
LBB1_9:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp98:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.10:
	mov	x21, x0
	cbz	x0, LBB1_12
; %bb.11:
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
Ltmp100:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp101:
LBB1_12:
	mov	x0, x21
	bl	_objc_release
LBB1_13:
Lloh57:
	adrp	x0, l__unnamed_cfstring_.120@PAGE
Lloh58:
	add	x0, x0, l__unnamed_cfstring_.120@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x21, x0
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh60:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
Ltmp103:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp104:
; %bb.14:
	tbz	w0, #0, LBB1_19
; %bb.15:
Ltmp106:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.16:
	mov	x21, x0
	cbz	x0, LBB1_18
; %bb.17:
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
Ltmp108:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp109:
LBB1_18:
	mov	x0, x21
	bl	_objc_release
LBB1_19:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh64:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp111:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp112:
; %bb.20:
	mov	x22, x0
	cbz	x0, LBB1_30
; %bb.21:
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_@PAGE
LBB1_22:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_23 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
LBB1_23:                                ;   Parent Loop BB1_22 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB1_25
; %bb.24:                               ;   in Loop: Header=BB1_23 Depth=2
Ltmp113:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp114:
LBB1_25:                                ;   in Loop: Header=BB1_23 Depth=2
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x27, lsl #3]
Ltmp115:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp116:
; %bb.26:                               ;   in Loop: Header=BB1_23 Depth=2
	tbnz	w0, #0, LBB1_31
; %bb.27:                               ;   in Loop: Header=BB1_23 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB1_23
; %bb.28:                               ;   in Loop: Header=BB1_22 Depth=1
Ltmp117:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp118:
; %bb.29:                               ;   in Loop: Header=BB1_22 Depth=1
	mov	x22, x0
	cbnz	x0, LBB1_22
LBB1_30:
	mov	x21, #0                         ; =0x0
	b	LBB1_32
LBB1_31:
	mov	x0, x24
	bl	_objc_retain
	mov	x21, x0
LBB1_32:
Ltmp119:
	mov	x0, x20
	bl	_objc_release
Ltmp120:
; %bb.33:
Ltmp121:
	mov	x0, x20
	bl	_objc_release
Ltmp122:
; %bb.34:
Ltmp123:
	mov	x0, x19
	bl	_objc_release
Ltmp124:
; %bb.35:
	ldur	x8, [x29, #-88]
Lloh65:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh66:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh67:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_37
; %bb.36:
	mov	x0, x21
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp261
	brk	#0xc471
Ltmp261:
	b	_objc_autoreleaseReturnValue
LBB1_37:
	bl	___stack_chk_fail
LBB1_38:
Ltmp97:
	b	LBB1_46
LBB1_39:
Ltmp110:
	b	LBB1_41
LBB1_40:
Ltmp105:
LBB1_41:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.42:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_19
LBB1_43:
Ltmp102:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.44:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_13
LBB1_45:
Ltmp92:
LBB1_46:
	cmp	w1, #1
	b.ne	LBB1_49
; %bb.47:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_9
LBB1_48:
Ltmp125:
LBB1_49:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdrp	Lloh41, Lloh43
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdrGotLdr	Lloh38, Lloh39, Lloh40
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh45, Lloh47
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdrGotLdr	Lloh65, Lloh66, Lloh67
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp86-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp88-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp91-Ltmp88                  ;   Call between Ltmp88 and Ltmp91
	.uleb128 Ltmp92-Lfunc_begin1            ;     jumps to Ltmp92
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp93-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp96-Ltmp93                  ;   Call between Ltmp93 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin1            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp98-Ltmp96                  ;   Call between Ltmp96 and Ltmp98
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp98-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp101-Ltmp98                 ;   Call between Ltmp98 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin1           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp101-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Ltmp103-Ltmp101                ;   Call between Ltmp101 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin1           ; >> Call Site 8 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin1           ;     jumps to Ltmp105
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp106-Lfunc_begin1           ; >> Call Site 9 <<
	.uleb128 Ltmp109-Ltmp106                ;   Call between Ltmp106 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin1           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin1           ; >> Call Site 10 <<
	.uleb128 Ltmp111-Ltmp109                ;   Call between Ltmp109 and Ltmp111
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin1           ; >> Call Site 11 <<
	.uleb128 Ltmp118-Ltmp111                ;   Call between Ltmp111 and Ltmp118
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin1           ; >> Call Site 12 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp119-Lfunc_begin1           ; >> Call Site 13 <<
	.uleb128 Ltmp124-Ltmp119                ;   Call between Ltmp119 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin1           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin1           ; >> Call Site 14 <<
	.uleb128 Lfunc_end1-Ltmp124             ;   Call between Ltmp124 and Lfunc_end1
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
Ltmp262:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp262
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_mw_keyboard_attach             ; -- Begin function mw_keyboard_attach
	.p2align	2
_mw_keyboard_attach:                    ; @mw_keyboard_attach
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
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
Lloh68:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh69:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh70:
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	_objc_retain
	mov	x19, x0
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Ltmp126:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.1:
	mov	x20, x0
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp128:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp129:
; %bb.2:
	mov	x21, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB2_37
; %bb.3:
Lloh75:
	adrp	x8, _mw_keyboard_attach.once@PAGE
Lloh76:
	ldr	x8, [x8, _mw_keyboard_attach.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB2_42
; %bb.4:
	; InlineAsm Start
	; InlineAsm End
LBB2_5:
	mov	x0, x21
	bl	_mw_keyboard_detach
Ltmp132:
	mov	x0, x20
	bl	_mw_scene_manager
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.6:
	mov	x22, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp135:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp136:
; %bb.7:
	mov	x23, x0
	cbz	x0, LBB2_31
; %bb.8:
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp137:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp138:
; %bb.9:
	mov	x24, x0
	cbnz	x0, LBB2_13
; %bb.10:
Lloh81:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.54@PAGE
Lloh82:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.54@PAGEOFF]
Ltmp139:
	bl	_objc_alloc_init
Ltmp140:
; %bb.11:
	mov	x24, x0
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp141:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp142:
; %bb.12:
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh86:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp143:
	mov	x0, x19
	mov	x2, x24
	bl	_objc_msgSend
Ltmp144:
LBB2_13:
Lloh87:
	adrp	x8, l__unnamed_cfstring_.61@PAGE
Lloh88:
	add	x8, x8, l__unnamed_cfstring_.61@PAGEOFF
Lloh89:
	adrp	x9, l__unnamed_cfstring_.64@PAGE
Lloh90:
	add	x9, x9, l__unnamed_cfstring_.64@PAGEOFF
	stp	x8, x9, [sp, #24]
	stp	x23, x22, [sp, #48]
Lloh91:
	adrp	x8, l__unnamed_cfstring_.67@PAGE
Lloh92:
	add	x8, x8, l__unnamed_cfstring_.67@PAGEOFF
	str	x8, [sp, #40]
	str	x24, [sp, #64]
Lloh93:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGE
Lloh94:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.68@PAGEOFF]
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp145:
	add	x2, sp, #48
	add	x3, sp, #24
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp146:
; %bb.14:
	mov	x25, x0
Lloh97:
	adrp	x8, _mw_attached@PAGE
Lloh98:
	ldr	x0, [x8, _mw_attached@PAGEOFF]
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp147:
	mov	x2, x25
	mov	x3, x21
	bl	_objc_msgSend
Ltmp148:
; %bb.15:
Ltmp149:
	mov	x0, x25
	bl	_objc_release
Ltmp150:
; %bb.16:
Ltmp151:
	mov	x0, x22
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_mw_list
Ltmp152:
; %bb.17:
Ltmp154:
Lloh101:
	adrp	x0, l__unnamed_cfstring_.75@PAGE
Lloh102:
	add	x0, x0, l__unnamed_cfstring_.75@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp155:
; %bb.18:
Ltmp157:
	mov	x25, x0
Lloh103:
	adrp	x0, l__unnamed_cfstring_.78@PAGE
Lloh104:
	add	x0, x0, l__unnamed_cfstring_.78@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp158:
; %bb.19:
	cbz	x25, LBB2_33
; %bb.20:
	mov	x26, x0
	cbz	x0, LBB2_33
; %bb.21:
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
Ltmp161:
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Ltmp162:
; %bb.22:
	tbnz	w0, #0, LBB2_24
; %bb.23:
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp163:
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Ltmp164:
LBB2_24:
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp166:
	mov	x0, x20
	mov	x2, x25
	mov	x3, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp167:
; %bb.25:
	mov	x25, x0
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp168:
Lloh113:
	adrp	x3, l__unnamed_cfstring_.90@PAGE
Lloh114:
	add	x3, x3, l__unnamed_cfstring_.90@PAGEOFF
	mov	x2, x24
	bl	_objc_msgSend
Ltmp169:
; %bb.26:
	strb	wzr, [sp, #23]
Ltmp171:
Lloh115:
	adrp	x1, l_.str.93@PAGE
Lloh116:
	add	x1, x1, l_.str.93@PAGEOFF
	add	x2, sp, #23
	mov	x0, x25
	mov	w3, #1                          ; =0x1
	mov	w4, #0                          ; =0x0
	bl	_rl_ivar_bytes
Ltmp172:
; %bb.27:
	ldrb	w8, [sp, #23]
	tbnz	w8, #0, LBB2_29
; %bb.28:
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
Ltmp173:
	mov	x0, x25
	mov	x2, x20
	bl	_objc_msgSend
Ltmp174:
LBB2_29:
Ltmp175:
	stp	x21, x25, [sp]
Lloh119:
	adrp	x0, l__unnamed_cfstring_.98@PAGE
Lloh120:
	add	x0, x0, l__unnamed_cfstring_.98@PAGEOFF
	bl	_rl_log
Ltmp176:
; %bb.30:
Ltmp178:
	mov	x0, x25
	bl	_objc_release
Ltmp179:
	b	LBB2_34
LBB2_31:
Ltmp186:
	stp	x21, x22, [sp]
Lloh121:
	adrp	x0, l__unnamed_cfstring_.51@PAGE
Lloh122:
	add	x0, x0, l__unnamed_cfstring_.51@PAGEOFF
	bl	_rl_log
Ltmp187:
; %bb.32:
	mov	x0, x22
	bl	_objc_release
	b	LBB2_37
LBB2_33:
Ltmp159:
Lloh123:
	adrp	x0, l__unnamed_cfstring_.81@PAGE
Lloh124:
	add	x0, x0, l__unnamed_cfstring_.81@PAGEOFF
	bl	_rl_log
Ltmp160:
LBB2_34:
Ltmp180:
	mov	x0, x24
	bl	_objc_release
Ltmp181:
; %bb.35:
Ltmp182:
	mov	x0, x23
	bl	_objc_release
Ltmp183:
; %bb.36:
Ltmp184:
	mov	x0, x22
	bl	_objc_release
Ltmp185:
LBB2_37:
Ltmp196:
	mov	x0, x21
	bl	_objc_release
Ltmp197:
; %bb.38:
Ltmp198:
	mov	x0, x20
	bl	_objc_release
Ltmp199:
; %bb.39:
Ltmp200:
	mov	x0, x19
	bl	_objc_release
Ltmp201:
; %bb.40:
	ldr	x8, [sp, #72]
Lloh125:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh126:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh127:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_43
; %bb.41:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB2_42:
Ltmp130:
	bl	_mw_keyboard_attach.cold.1
Ltmp131:
	b	LBB2_5
LBB2_43:
	bl	___stack_chk_fail
LBB2_44:
Ltmp170:
	b	LBB2_51
LBB2_45:
Ltmp156:
	b	LBB2_51
LBB2_46:
Ltmp177:
	b	LBB2_51
LBB2_47:
Ltmp134:
	b	LBB2_51
LBB2_48:
Ltmp188:
	b	LBB2_51
LBB2_49:
Ltmp165:
	b	LBB2_51
LBB2_50:
Ltmp153:
LBB2_51:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB2_58
; %bb.52:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp189:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp190:
; %bb.53:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp191:
	stp	x21, x0, [sp]
Lloh128:
	adrp	x0, l__unnamed_cfstring_.101@PAGE
Lloh129:
	add	x0, x0, l__unnamed_cfstring_.101@PAGEOFF
	bl	_rl_log
Ltmp192:
; %bb.54:
Ltmp194:
	mov	x0, x22
	bl	_objc_release
Ltmp195:
; %bb.55:
	bl	_objc_end_catch
	b	LBB2_37
LBB2_56:
Ltmp193:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB2_58
LBB2_57:
Ltmp202:
	mov	x22, x0
LBB2_58:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdrGotLdr	Lloh68, Lloh69, Lloh70
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpAdrp	Lloh93, Lloh95
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdrp	Lloh97, Lloh99
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpLdrGotLdr	Lloh125, Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp126-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp126                ;   Call between Ltmp126 and Ltmp129
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp132-Ltmp129                ;   Call between Ltmp129 and Ltmp132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin2           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.uleb128 Ltmp188-Lfunc_begin2           ;     jumps to Ltmp188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp148-Ltmp137                ;   Call between Ltmp137 and Ltmp148
	.uleb128 Ltmp153-Lfunc_begin2           ;     jumps to Ltmp153
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp149-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp150-Ltmp149                ;   Call between Ltmp149 and Ltmp150
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp151-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp152-Ltmp151                ;   Call between Ltmp151 and Ltmp152
	.uleb128 Ltmp153-Lfunc_begin2           ;     jumps to Ltmp153
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp154-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp164-Ltmp157                ;   Call between Ltmp157 and Ltmp164
	.uleb128 Ltmp165-Lfunc_begin2           ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp169-Ltmp166                ;   Call between Ltmp166 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin2           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp176-Ltmp171                ;   Call between Ltmp171 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin2           ;     jumps to Ltmp177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp178-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp179-Ltmp178                ;   Call between Ltmp178 and Ltmp179
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp186-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.uleb128 Ltmp188-Lfunc_begin2           ;     jumps to Ltmp188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp187-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp159-Ltmp187                ;   Call between Ltmp187 and Ltmp159
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp159-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp160-Ltmp159                ;   Call between Ltmp159 and Ltmp160
	.uleb128 Ltmp165-Lfunc_begin2           ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp180-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Ltmp131-Ltmp180                ;   Call between Ltmp180 and Ltmp131
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin2           ; >> Call Site 18 <<
	.uleb128 Ltmp189-Ltmp131                ;   Call between Ltmp131 and Ltmp189
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp189-Lfunc_begin2           ; >> Call Site 19 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin2           ; >> Call Site 20 <<
	.uleb128 Ltmp191-Ltmp190                ;   Call between Ltmp190 and Ltmp191
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp191-Lfunc_begin2           ; >> Call Site 21 <<
	.uleb128 Ltmp192-Ltmp191                ;   Call between Ltmp191 and Ltmp192
	.uleb128 Ltmp193-Lfunc_begin2           ;     jumps to Ltmp193
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin2           ; >> Call Site 22 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp195-Lfunc_begin2           ; >> Call Site 23 <<
	.uleb128 Lfunc_end2-Ltmp195             ;   Call between Ltmp195 and Lfunc_end2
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
Ltmp263:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp263
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __mw_keyboard_attach_block_invoke
___mw_keyboard_attach_block_invoke:     ; @__mw_keyboard_attach_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
Lloh131:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _mw_attached@PAGE
	ldr	x8, [x9, _mw_attached@PAGEOFF]
	str	x0, [x9, _mw_attached@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh134:
	adrp	x0, l__unnamed_cfstring_.39@PAGE
Lloh135:
	add	x0, x0, l__unnamed_cfstring_.39@PAGEOFF
Lloh136:
	adrp	x1, l__unnamed_cfstring_.42@PAGE
Lloh137:
	add	x1, x1, l__unnamed_cfstring_.42@PAGEOFF
Lloh138:
	adrp	x3, _orig_tracking@PAGE
Lloh139:
	add	x3, x3, _orig_tracking@PAGEOFF
	adrp	x16, _mw_tracking@PAGE
	add	x16, x16, _mw_tracking@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_mw_hook
Lloh140:
	adrp	x0, l__unnamed_cfstring_.45@PAGE
Lloh141:
	add	x0, x0, l__unnamed_cfstring_.45@PAGEOFF
Lloh142:
	adrp	x1, l__unnamed_cfstring_.48@PAGE
Lloh143:
	add	x1, x1, l__unnamed_cfstring_.48@PAGEOFF
Lloh144:
	adrp	x3, _orig_shell@PAGE
Lloh145:
	add	x3, x3, _orig_shell@PAGEOFF
	adrp	x16, _mw_shell@PAGE
	add	x16, x16, _mw_shell@PAGEOFF
	paciza	x16
	mov	x2, x16
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp264
	brk	#0xc471
Ltmp264:
	b	_mw_hook
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpAdd	Lloh136, Lloh137
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh130, Lloh132
	.loh AdrpLdr	Lloh130, Lloh131
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_hook
_mw_hook:                               ; @mw_hook
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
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
	mov	x21, x3
	mov	x22, x2
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	_rl_NSClassFromString
	mov	x23, x0
	mov	x0, x20
	bl	_NSSelectorFromString
	cbz	x23, LBB4_3
; %bb.1:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x24
	bl	_rl_class_getInstanceMethod
	cbz	x0, LBB4_3
; %bb.2:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x22
	mov	x3, x21
	bl	_MSHookMessageEx
	b	LBB4_4
LBB4_3:
	stp	x19, x20, [sp]
Lloh146:
	adrp	x0, l__unnamed_cfstring_.125@PAGE
Lloh147:
	add	x0, x0, l__unnamed_cfstring_.125@PAGEOFF
	bl	_rl_log
LBB4_4:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp265
	brk	#0xc471
Ltmp265:
	b	_objc_release
	.loh AdrpAdd	Lloh146, Lloh147
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_tracking
_mw_tracking:                           ; @mw_tracking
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
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_mw_host
	tbz	w0, #0, LBB5_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB5_3
LBB5_2:
Lloh148:
	adrp	x8, _orig_tracking@PAGE
Lloh149:
	ldr	x8, [x8, _orig_tracking@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	mov	x21, x0
LBB5_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh148, Lloh149
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_shell
_mw_shell:                              ; @mw_shell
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
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_mw_host
	tbz	w0, #0, LBB6_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB6_3
LBB6_2:
Lloh150:
	adrp	x8, _orig_shell@PAGE
Lloh151:
	ldr	x8, [x8, _orig_shell@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	mov	x21, x0
LBB6_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh150, Lloh151
	.cfi_endproc
                                        ; -- End function
	.globl	_mw_keyboard_detach             ; -- Begin function mw_keyboard_detach
	.p2align	2
_mw_keyboard_detach:                    ; @mw_keyboard_detach
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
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
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB7_7
; %bb.1:
	adrp	x22, _mw_attached@PAGE
	ldr	x0, [x22, _mw_attached@PAGEOFF]
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh153:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB7_7
; %bb.2:
	mov	x20, x0
	ldr	x0, [x22, _mw_attached@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Ltmp203:
Lloh156:
	adrp	x2, l__unnamed_cfstring_.64@PAGE
Lloh157:
	add	x2, x2, l__unnamed_cfstring_.64@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp204:
; %bb.3:
Ltmp205:
	mov	x22, x0
Lloh158:
	adrp	x2, l__unnamed_cfstring_.61@PAGE
Lloh159:
	add	x2, x2, l__unnamed_cfstring_.61@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp206:
; %bb.4:
Ltmp207:
	mov	x21, x0
	mov	x0, x22
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_mw_list
Ltmp208:
; %bb.5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB7_6:
	mov	x0, x20
	bl	_objc_release
LBB7_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp266
	brk	#0xc471
Ltmp266:
	b	_objc_release
LBB7_8:
Ltmp209:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB7_12
; %bb.9:
	mov	x0, x21
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp210:
	stp	x19, x0, [sp]
Lloh160:
	adrp	x0, l__unnamed_cfstring_.101@PAGE
Lloh161:
	add	x0, x0, l__unnamed_cfstring_.101@PAGEOFF
	bl	_rl_log
Ltmp211:
; %bb.10:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_6
LBB7_11:
Ltmp212:
	mov	x21, x0
	bl	_objc_end_catch
LBB7_12:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpAdd	Lloh160, Lloh161
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp203-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp203
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp208-Ltmp203                ;   Call between Ltmp203 and Ltmp208
	.uleb128 Ltmp209-Lfunc_begin3           ;     jumps to Ltmp209
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp210-Ltmp208                ;   Call between Ltmp208 and Ltmp210
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.uleb128 Ltmp212-Lfunc_begin3           ;     jumps to Ltmp212
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp211             ;   Call between Ltmp211 and Lfunc_end3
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
Ltmp267:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp267
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_list
_mw_list:                               ; @mw_list
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #256]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #272]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #288]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #320]            ; 16-byte Folded Spill
	add	x29, sp, #320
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
	mov	x21, x2
	mov	x20, x1
Lloh162:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh163:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh164:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp213:
Lloh167:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh168:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp214:
; %bb.1:
	mov	x23, x0
	cbz	x0, LBB8_27
; %bb.2:
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
LBB8_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_4 Depth 2
	mov	x28, #0                         ; =0x0
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh170:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Lloh171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh172:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh174:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
LBB8_4:                                 ;   Parent Loop BB8_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB8_6
; %bb.5:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp215:
Lloh175:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh176:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	bl	_objc_enumerationMutation
Ltmp216:
LBB8_6:                                 ;   in Loop: Header=BB8_4 Depth=2
	ldr	x8, [sp, #40]
	ldr	x22, [x8, x28, lsl #3]
Ltmp217:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp218:
; %bb.7:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp219:
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
Ltmp220:
; %bb.8:                                ;   in Loop: Header=BB8_4 Depth=2
	mov	x25, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x24, x0
Ltmp221:
	bl	_rl_object_getClass
Ltmp222:
; %bb.9:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp223:
	mov	x1, x25
	bl	_rl_class_getInstanceVariable
Ltmp224:
; %bb.10:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	x0, LBB8_13
; %bb.11:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp225:
	bl	_rl_ivar_getOffset
Ltmp226:
; %bb.12:                               ;   in Loop: Header=BB8_4 Depth=2
	ldr	x0, [x24, x0]
	bl	_objc_retain
	mov	x25, x0
	b	LBB8_14
LBB8_13:                                ;   in Loop: Header=BB8_4 Depth=2
	mov	x25, #0                         ; =0x0
LBB8_14:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp228:
	mov	x0, x24
	bl	_objc_release
Ltmp229:
; %bb.15:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	x25, LBB8_23
; %bb.16:                               ;   in Loop: Header=BB8_4 Depth=2
	cbz	w21, LBB8_19
; %bb.17:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp234:
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp235:
; %bb.18:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp236:
	mov	x0, x25
	bl	_objc_release
Ltmp237:
	b	LBB8_24
LBB8_19:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp230:
	mov	x0, x25
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp231:
; %bb.20:                               ;   in Loop: Header=BB8_4 Depth=2
Ltmp232:
	mov	x0, x25
	bl	_objc_release
Ltmp233:
	b	LBB8_24
LBB8_21:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp227:
	cmp	w1, #1
	b.ne	LBB8_41
; %bb.22:                               ;   in Loop: Header=BB8_4 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB8_23:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp238:
	str	x22, [sp]
Lloh177:
	adrp	x0, l__unnamed_cfstring_.143@PAGE
Lloh178:
	add	x0, x0, l__unnamed_cfstring_.143@PAGEOFF
	bl	_rl_log
Ltmp239:
LBB8_24:                                ;   in Loop: Header=BB8_4 Depth=2
	add	x28, x28, #1
	subs	x23, x23, #1
	b.ne	LBB8_4
; %bb.25:                               ;   in Loop: Header=BB8_3 Depth=1
Ltmp240:
	add	x2, sp, #32
	add	x3, sp, #96
Lloh179:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh180:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp241:
; %bb.26:                               ;   in Loop: Header=BB8_3 Depth=1
	mov	x23, x0
	cbnz	x0, LBB8_3
LBB8_27:
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh182:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh184:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	cmp	w21, #0
	csel	x24, x22, x23, ne
Ltmp242:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp243:
; %bb.28:
	tbz	w0, #0, LBB8_31
; %bb.29:
	cbz	w21, LBB8_34
; %bb.30:
Ltmp252:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
Ltmp253:
	b	LBB8_35
LBB8_31:
Ltmp244:
	mov	x0, x24
	bl	_NSStringFromSelector
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp245:
; %bb.32:
Ltmp246:
	mov	x21, x0
	str	x0, [sp]
Lloh185:
	adrp	x0, l__unnamed_cfstring_.152@PAGE
Lloh186:
	add	x0, x0, l__unnamed_cfstring_.152@PAGEOFF
	bl	_rl_log
Ltmp247:
; %bb.33:
Ltmp248:
	mov	x0, x21
	bl	_objc_release
Ltmp249:
	b	LBB8_35
LBB8_34:
Ltmp250:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
Ltmp251:
LBB8_35:
Ltmp254:
	mov	x0, x20
	bl	_objc_release
Ltmp255:
; %bb.36:
Ltmp256:
	mov	x0, x19
	bl	_objc_release
Ltmp257:
; %bb.37:
	ldur	x8, [x29, #-96]
Lloh187:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh188:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh189:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_39
; %bb.38:
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	retab
LBB8_39:
	bl	___stack_chk_fail
LBB8_40:
Ltmp258:
LBB8_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdrGotLdr	Lloh162, Lloh163, Lloh164
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdrp	Lloh171, Lloh173
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpAdrp	Lloh169, Lloh171
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdrp	Lloh181, Lloh183
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpLdrGotLdr	Lloh187, Lloh188, Lloh189
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp213-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp213
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp218-Ltmp213                ;   Call between Ltmp213 and Ltmp218
	.uleb128 Ltmp258-Lfunc_begin4           ;     jumps to Ltmp258
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp219-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp220-Ltmp219                ;   Call between Ltmp219 and Ltmp220
	.uleb128 Ltmp227-Lfunc_begin4           ;     jumps to Ltmp227
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp220-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp221-Ltmp220                ;   Call between Ltmp220 and Ltmp221
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp221-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp226-Ltmp221                ;   Call between Ltmp221 and Ltmp226
	.uleb128 Ltmp227-Lfunc_begin4           ;     jumps to Ltmp227
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp226-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp228-Ltmp226                ;   Call between Ltmp226 and Ltmp228
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp228-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp233-Ltmp228                ;   Call between Ltmp228 and Ltmp233
	.uleb128 Ltmp258-Lfunc_begin4           ;     jumps to Ltmp258
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp233-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp238-Ltmp233                ;   Call between Ltmp233 and Ltmp238
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp238-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp257-Ltmp238                ;   Call between Ltmp238 and Ltmp257
	.uleb128 Ltmp258-Lfunc_begin4           ;     jumps to Ltmp258
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp257-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Lfunc_end4-Ltmp257             ;   Call between Ltmp257 and Lfunc_end4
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
Ltmp268:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp268
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_host
_mw_host:                               ; @mw_host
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
	bl	_objc_retain
	mov	x19, x0
Lloh190:
	adrp	x8, _mw_attached@PAGE
Lloh191:
	ldr	x0, [x8, _mw_attached@PAGEOFF]
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	bl	_objc_msgSend
	mov	w20, #0                         ; =0x0
	cbz	x19, LBB9_3
; %bb.1:
	cbz	x0, LBB9_3
; %bb.2:
	mov	x0, x19
	bl	_objc_opt_class
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
Lloh196:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB9_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdrp	Lloh190, Lloh192
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_keyboard_attach.cold.1
_mw_keyboard_attach.cold.1:             ; @mw_keyboard_attach.cold.1
	.cfi_startproc
; %bb.0:
Lloh198:
	adrp	x0, _mw_keyboard_attach.once@PAGE
Lloh199:
	add	x0, x0, _mw_keyboard_attach.once@PAGEOFF
Lloh200:
	adrp	x1, ___block_literal_global@PAGE
Lloh201:
	add	x1, x1, ___block_literal_global@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpAdd	Lloh198, Lloh199
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"existingSceneHandleForScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"newSceneViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"setContentReferenceSize:withContentOrientation:andContainerOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setSceneResizesHostedContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"_sceneView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"setActive:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"setVisible:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"setOcclusionState:inSteadyState:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"_updateReferenceSize:andOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"setDisplayMode:animationFactory:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"_refresh"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[MilkyWay] keyboard: no scene view: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

.zerofill __DATA,__bss,_mw_keyboard_attach.once,8,3 ; @mw_keyboard_attach.once
	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.33
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___mw_keyboard_attach_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.34"
_OBJC_CLASSLIST_REFERENCES_$_.34:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

.zerofill __DATA,__bss,_mw_attached,8,3 ; @mw_attached
	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"SBKeyboardFocusCoordinator"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"shouldAllowInteractionTrackingKeyboardFocusUpdateForWindow:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	59                              ; 0x3b

.zerofill __DATA,__bss,_orig_tracking,8,3 ; @orig_tracking
	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"_systemShellAllowsInteractionTrackingKeyboardFocusUpdateForWindow:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	66                              ; 0x42

.zerofill __DATA,__bss,_orig_shell,8,3  ; @orig_shell
	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"[MilkyWay] keyboard: no scene handle for %@ (manager %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"keyboardPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.54"
_OBJC_CLASSLIST_REFERENCES_$_.54:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setKeyboardPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__cstring,cstring_literals
l_.str.60:                              ; @.str.60
	.asciz	"handle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.61
l__unnamed_cfstring_.61:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.60
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.63:                              ; @.str.63
	.asciz	"manager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.64
l__unnamed_cfstring_.64:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.63
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.66:                              ; @.str.66
	.asciz	"path"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.67
l__unnamed_cfstring_.67:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.66
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.68"
_OBJC_CLASSLIST_REFERENCES_$_.68:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"_UISceneEventDeferringExtension"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"_UISceneEventDeferringHostComponent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.80:                              ; @.str.80
	.asciz	"[MilkyWay] keyboard: UIKit has no event deferring for scenes here"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.81
l__unnamed_cfstring_.81:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.80
	.quad	65                              ; 0x41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"conformsToExtension:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"addExtension:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"componentForExtension:ofClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"_firstResponderTrackingSelectionPath"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	36                              ; 0x24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"_flags"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"sceneDidActivate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__cstring,cstring_literals
l_.str.97:                              ; @.str.97
	.asciz	"[MilkyWay] keyboard: ready for %@ (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.98
l__unnamed_cfstring_.98:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.97
	.quad	38                              ; 0x26

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"[MilkyWay] keyboard: %@: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	27                              ; 0x1b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.106"
_OBJC_CLASSLIST_REFERENCES_$_.106:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.109"
_OBJC_CLASSLIST_REFERENCES_$_.109:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"sceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.114:              ; @OBJC_METH_VAR_NAME_.114
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.115
_OBJC_SELECTOR_REFERENCES_.115:
	.quad	l_OBJC_METH_VAR_NAME_.114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"delegate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"SBSceneManagerCoordinator"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	25                              ; 0x19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"mainDisplaySceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__cstring,cstring_literals
l_.str.124:                             ; @.str.124
	.asciz	"[MilkyWay] keyboard: no -[%@ %@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.125
l__unnamed_cfstring_.125:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.124
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"MWPassthrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__cstring,cstring_literals
l_.str.134:                             ; @.str.134
	.asciz	"_externalApplicationSceneHandles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.135
l__unnamed_cfstring_.135:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.134
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.137:                             ; @.str.137
	.asciz	"_externalForegroundApplicationSceneHandles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.138
l__unnamed_cfstring_.138:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.137
	.quad	42                              ; 0x2a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.135
	.quad	l__unnamed_cfstring_.138

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.140
_OBJC_SELECTOR_REFERENCES_.140:
	.quad	l_OBJC_METH_VAR_NAME_.139

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"[MilkyWay] keyboard: no %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"_addReportedForegroundExternalApplicationSceneHandle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"_removeReportedForegroundExternalApplicationSceneHandle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"[MilkyWay] keyboard: no -[SBSceneManager %@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.152
l__unnamed_cfstring_.152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.151
	.quad	44                              ; 0x2c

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

.subsections_via_symbols
