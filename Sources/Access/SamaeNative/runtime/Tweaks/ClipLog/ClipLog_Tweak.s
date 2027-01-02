	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel initWithFrame:]
"-[CLPanel initWithFrame:]":            ; @"\01-[CLPanel initWithFrame:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov.16b	v9, v3
	mov.16b	v8, v2
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #16]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #16
	mov	x1, x25
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh4:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh5:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	mov	x20, x0
Lloh6:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh7:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.3@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.3@PAGEOFF]
	mov	w2, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh13:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x28
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh15:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	x0, x20
	mov	x1, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh17:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #4632796641680687104        ; =0x404b000000000000
	fmov	d10, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x25
	mov.16b	v2, v8
	mov.16b	v3, v10
	bl	_objc_msgSend
	mov	x21, x0
	mov	x1, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_alloc
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	fmov	d1, #-20.00000000
	fadd	d0, d0, d1
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d2, x8
	fmov	d1, #7.00000000
	fmov	d3, #5.00000000
	mov	x1, x25
	bl	_objc_msgSend
	mov	x23, x0
Lloh18:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh19:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	x0, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	fmov	d0, #2.50000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x24
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Lloh28:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGE
Lloh29:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #4641240890982006784        ; =0x4069000000000000
	fmov	d2, x8
	fmov	d0, #18.00000000
	fmov	d1, #18.00000000
	fmov	d3, #28.00000000
	mov	x1, x25
	bl	_objc_msgSend
	mov	x25, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Lloh32:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Lloh34:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGE
Lloh35:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGEOFF]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	fmov	d0, #20.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x25
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
Lloh40:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
Lloh41:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w2, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x8, #-4591701295080931328       ; =0xc047000000000000
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d1, #16.00000000
	fmov	d2, #30.00000000
	fmov	d3, #30.00000000
	mov	x1, x28
	bl	_objc_msgSend
	mov	x0, x27
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh45:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x27
	mov	x2, x19
	mov	x3, x20
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
Lloh48:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh49:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	bl	_objc_alloc
Lloh50:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh51:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
	mov	x28, x0
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	w2, #8                          ; =0x8
	bl	_objc_msgSend
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x0, x21
	mov	x2, x28
	bl	_objc_msgSend
Lloh56:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGE
Lloh57:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.44@PAGEOFF]
	bl	_objc_alloc
	mov	x8, #-4590575395174088704       ; =0xc04b000000000000
	fmov	d0, x8
	fadd	d3, d9, d0
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	movi.2d	v0, #0000000000000000
	mov.16b	v1, v10
	mov.16b	v2, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x20, x0
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh63:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
Lloh64:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh65:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d0, x8
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	movi.2d	v0, #0000000000000000
	fmov	d1, #18.00000000
	movi.2d	v2, #0000000000000000
	fmov	d3, #18.00000000
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
LBB0_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdrp	Lloh64, Lloh66
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdrp	Lloh44, Lloh46
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpAdrp	Lloh40, Lloh42
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdrp	Lloh34, Lloh36
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpLdr	Lloh4, Lloh5
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel cl_close:]
"-[CLPanel cl_close:]":                 ; @"\01-[CLPanel cl_close:]"
	.cfi_startproc
; %bb.0:
	b	_clClose
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clClose
lCPI2_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clClose:                               ; @clClose
	.cfi_startproc
; %bb.0:
	adrp	x8, _clOpen@PAGE
	ldrb	w9, [x8, _clOpen@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB2_2
; %bb.1:
	pacibsp
	sub	sp, sp, #208
	stp	d13, d12, [sp, #112]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #128]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
	add	x29, sp, #192
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh76:
	adrp	x8, _clWindow@PAGE
Lloh77:
	ldr	x0, [x8, _clWindow@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
	mov	w0, #0                          ; =0x0
	bl	_clPlace
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh78:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
Lloh79:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh80:
	adrp	x9, lCPI2_0@PAGE
Lloh81:
	ldr	d12, [x9, lCPI2_0@PAGEOFF]
	str	d12, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___clClose_block_invoke@PAGE
	add	x16, x16, ___clClose_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh82:
	adrp	x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGE
Lloh83:
	add	x8, x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #72]
	stp	d8, d9, [sp, #80]
	stp	d10, d11, [sp, #96]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d12, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___clClose_block_invoke.450@PAGE
	add	x16, x16, ___clClose_block_invoke.450@PAGEOFF
	pacia	x16, x8
Lloh84:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh85:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x0, [sp, #32]
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh87:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
	bl	_objc_retain
	mov	x21, x0
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [sp, #32]
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #128]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	autibsp
LBB2_2:
	ret
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel gestureRecognizerShouldBegin:]
"-[CLPanel gestureRecognizerShouldBegin:]": ; @"\01-[CLPanel gestureRecognizerShouldBegin:]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh88:
	adrp	x8, _clSwipes@PAGE
Lloh89:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp0:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	mov	x22, x0
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB3_3
; %bb.2:
	mov	w25, #1                         ; =0x1
	b	LBB3_35
LBB3_3:
Ltmp3:
	bl	_clOrientation
Ltmp4:
; %bb.4:
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB3_34
; %bb.5:
	mov	x20, x0
	and	w8, w22, #0x3
Lloh92:
	adrp	x9, "_gestureRecognizerShouldBegin:.up"@PAGE
Lloh93:
	add	x9, x9, "_gestureRecognizerShouldBegin:.up"@PAGEOFF
	ldr	w9, [x9, x0, lsl #2]
	cmp	w8, w9
	b.ne	LBB3_34
; %bb.6:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp6:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp7:
; %bb.7:
	mov	x21, x0
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
Ltmp10:
; %bb.8:
	lsr	x2, x22, #2
	cmp	x2, x0
	b.hs	LBB3_10
; %bb.9:
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Ltmp13:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp14:
	b	LBB3_11
LBB3_10:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp12:
LBB3_11:
	mov	x22, x0
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp16:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.12:
	mov	x23, x0
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp19:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp20:
; %bb.13:
	mov.16b	v8, v0
	mov.16b	v9, v1
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp21:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp22:
; %bb.14:
	mov	x24, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
Ltmp23:
	mov	x0, x23
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x2, x24
	bl	_objc_msgSend
Ltmp24:
; %bb.15:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x24
	bl	_objc_release
Lloh110:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGE
Lloh111:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGEOFF]
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp26:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.16:
	mov	x25, x0
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp28:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp29:
; %bb.17:
	mov	x26, x0
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
Ltmp30:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp31:
; %bb.18:
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp33:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp34:
; %bb.19:
	mov	x26, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp35:
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x2, x26
	bl	_objc_msgSend
Ltmp36:
; %bb.20:
	mov	x25, x0
	mov	x0, x26
	bl	_objc_release
	cbz	w25, LBB3_22
; %bb.21:
Ltmp37:
	str	x20, [sp, #16]
	stp	d8, d9, [sp]
Lloh122:
	adrp	x0, l__unnamed_cfstring_.93@PAGE
Lloh123:
	add	x0, x0, l__unnamed_cfstring_.93@PAGEOFF
	bl	_rl_log
Ltmp38:
LBB3_22:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	b	LBB3_35
LBB3_23:
Ltmp18:
	b	LBB3_31
LBB3_24:
Ltmp8:
	b	LBB3_31
LBB3_25:
Ltmp15:
	b	LBB3_31
LBB3_26:
Ltmp39:
	b	LBB3_31
LBB3_27:
Ltmp32:
	b	LBB3_31
LBB3_28:
Ltmp25:
	b	LBB3_31
LBB3_29:
Ltmp5:
	b	LBB3_31
LBB3_30:
Ltmp2:
LBB3_31:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB3_37
; %bb.32:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp40:
	str	x0, [sp]
Lloh124:
	adrp	x0, l__unnamed_cfstring_.96@PAGE
Lloh125:
	add	x0, x0, l__unnamed_cfstring_.96@PAGEOFF
	bl	_rl_log
Ltmp41:
; %bb.33:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB3_34:
	mov	w25, #0                         ; =0x0
LBB3_35:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB3_36:
Ltmp42:
	mov	x20, x0
	bl	_objc_end_catch
LBB3_37:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdrp	Lloh88, Lloh90
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpAdrp	Lloh110, Lloh112
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh124, Lloh125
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
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp12-Ltmp9                   ;   Call between Ltmp9 and Ltmp12
	.uleb128 Ltmp15-Lfunc_begin0            ;     jumps to Ltmp15
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp16-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp17-Ltmp16                  ;   Call between Ltmp16 and Ltmp17
	.uleb128 Ltmp18-Lfunc_begin0            ;     jumps to Ltmp18
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp24-Ltmp19                  ;   Call between Ltmp19 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp24-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp26-Ltmp24                  ;   Call between Ltmp24 and Ltmp26
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp31-Ltmp26                  ;   Call between Ltmp26 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp33-Ltmp31                  ;   Call between Ltmp31 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp36-Ltmp33                  ;   Call between Ltmp33 and Ltmp36
	.uleb128 Ltmp39-Lfunc_begin0            ;     jumps to Ltmp39
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp38-Ltmp37                  ;   Call between Ltmp37 and Ltmp38
	.uleb128 Ltmp39-Lfunc_begin0            ;     jumps to Ltmp39
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp40-Ltmp38                  ;   Call between Ltmp38 and Ltmp40
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp41-Ltmp40                  ;   Call between Ltmp40 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin0            ;     jumps to Ltmp42
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp41-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Lfunc_end0-Ltmp41              ;   Call between Ltmp41 and Lfunc_end0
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
Ltmp538:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp538
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clOrientation
_clOrientation:                         ; @clOrientation
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh126:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGE
Lloh127:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGEOFF]
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh129:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp43:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp44:
; %bb.1:
	mov	x19, x0
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh131:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp45:
	bl	_objc_msgSend
Ltmp46:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB4_3:
	sub	x8, x20, #1
	cmp	x8, #4
	csinc	x0, x20, xzr, lo
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB4_4:
Ltmp47:
	cmp	w1, #1
	b.ne	LBB4_6
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #1                         ; =0x1
	b	LBB4_3
LBB4_6:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdrp	Lloh126, Lloh128
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpLdr	Lloh130, Lloh131
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp46-Ltmp43                  ;   Call between Ltmp43 and Ltmp46
	.uleb128 Ltmp47-Lfunc_begin1            ;     jumps to Ltmp47
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp46-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp46              ;   Call between Ltmp46 and Lfunc_end1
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
Ltmp539:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp539
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel cl_keyboard:]
"-[CLPanel cl_keyboard:]":              ; @"\01-[CLPanel cl_keyboard:]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbnz	w8, #0, LBB5_2
; %bb.1:
Ltmp48:
	bl	_clShow
Ltmp49:
LBB5_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp540
	brk	#0xc471
Ltmp540:
	b	_objc_release
LBB5_3:
Ltmp50:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB5_7
; %bb.4:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp51:
	str	x0, [sp]
Lloh132:
	adrp	x0, l__unnamed_cfstring_.96@PAGE
Lloh133:
	add	x0, x0, l__unnamed_cfstring_.96@PAGEOFF
	bl	_rl_log
Ltmp52:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB5_2
LBB5_6:
Ltmp53:
	mov	x20, x0
	bl	_objc_end_catch
LBB5_7:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh132, Lloh133
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp48-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp48
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin2            ;     jumps to Ltmp50
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp49-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp51-Ltmp49                  ;   Call between Ltmp49 and Ltmp51
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp52-Ltmp51                  ;   Call between Ltmp51 and Ltmp52
	.uleb128 Ltmp53-Lfunc_begin2            ;     jumps to Ltmp53
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp52-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Lfunc_end2-Ltmp52              ;   Call between Ltmp52 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp541:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp541
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clShow
lCPI6_0:
	.quad	0x4091340000000000              ; double 1101
lCPI6_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI6_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI6_3:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI6_4:
	.quad	0x3fec28f5c28f5c29              ; double 0.88
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clShow:                                ; @clShow
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	d15, d14, [sp, #144]            ; 16-byte Folded Spill
	stp	d13, d12, [sp, #160]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #176]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #192]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	adrp	x21, _clOpen@PAGE
	ldrb	w8, [x21, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB6_2
; %bb.1:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #176]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #160]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp542
	brk	#0xc471
Ltmp542:
	b	_clClose
LBB6_2:
	bl	_clLook
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB6_8
; %bb.3:
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh137:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
	bl	_objc_msgSend
	adrp	x23, _clScreen.0@PAGE
	str	d2, [x23, _clScreen.0@PAGEOFF]
	adrp	x24, _clScreen.1@PAGE
	str	d3, [x24, _clScreen.1@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_clOrientation
	adrp	x25, _clTurned@PAGE
	str	x0, [x25, _clTurned@PAGEOFF]
	mov	w0, #1                          ; =0x1
	bl	_clPlace
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	mov	w0, #0                          ; =0x0
	bl	_clPlace
	mov.16b	v12, v0
	mov.16b	v13, v1
	mov.16b	v14, v2
	mov.16b	v15, v3
	adrp	x22, _clWindow@PAGE
	ldr	x0, [x22, _clWindow@PAGEOFF]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.7@PAGE
	adrp	x27, _clPanel@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.452@PAGE
	cbnz	x0, LBB6_5
; %bb.4:
Lloh138:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.464@PAGE
Lloh139:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.464@PAGEOFF]
	bl	_objc_alloc
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.466@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.466@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x8, [x22, _clWindow@PAGEOFF]
	str	x0, [x22, _clWindow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.468@PAGE
Lloh143:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.468@PAGEOFF]
Lloh144:
	adrp	x8, lCPI6_0@PAGE
Lloh145:
	ldr	d0, [x8, lCPI6_0@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.470@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.470@PAGEOFF]
	mov	w2, #19527                      ; =0x4c47
	movk	w2, #67, lsl #16
	bl	_objc_msgSend
Lloh148:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh149:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	fmov	d0, #22.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_objc_msgSend
Lloh160:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGE
Lloh161:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.473@PAGEOFF]
	bl	_objc_alloc
	ldr	d0, [x23, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d2, d0, d1
	ldr	d0, [x24, _clScreen.1@PAGEOFF]
Lloh162:
	adrp	x8, lCPI6_1@PAGE
Lloh163:
	ldr	d1, [x8, lCPI6_1@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d3, d0
Lloh164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh165:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	bl	_objc_msgSend
	ldr	x8, [x27, _clPanel@PAGEOFF]
	str	x0, [x27, _clPanel@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x2, [x27, _clPanel@PAGEOFF]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
	ldr	x0, [x22, _clWindow@PAGEOFF]
LBB6_5:
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cmp	x20, x19
	b.eq	LBB6_7
; %bb.6:
	ldr	x0, [x22, _clWindow@PAGEOFF]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB6_7:
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_objc_msgSend
	bl	_clLayPanel
	ldr	x0, [x27, _clPanel@PAGEOFF]
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _clWindow@PAGEOFF]
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _clOpen@PAGEOFF]
	adrp	x8, _clTurn@PAGE
	ldr	w9, [x8, _clTurn@PAGEOFF]
	add	w0, w9, #1
	str	w0, [x8, _clTurn@PAGEOFF]
	bl	_clWatch
	ldr	x0, [x22, _clWindow@PAGEOFF]
	bl	_objc_retain
Lloh176:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
Lloh177:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	add	x8, sp, #64
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #64]
Lloh178:
	adrp	x9, lCPI6_2@PAGE
Lloh179:
	ldr	d0, [x9, lCPI6_2@PAGEOFF]
	str	d0, [sp, #72]
	add	x8, x8, #16
	adrp	x16, ___clShow_block_invoke@PAGE
	add	x16, x16, ___clShow_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh180:
	adrp	x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGE
Lloh181:
	add	x8, x8, "___block_descriptor_72_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #80]
	str	x0, [sp, #96]
	stp	d8, d9, [sp, #104]
	stp	d10, d11, [sp, #120]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh183:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
Lloh184:
	adrp	x8, lCPI6_3@PAGE
Lloh185:
	ldr	d0, [x8, lCPI6_3@PAGEOFF]
Lloh186:
	adrp	x8, lCPI6_4@PAGE
Lloh187:
	ldr	d2, [x8, lCPI6_4@PAGEOFF]
	movi.2d	v1, #0000000000000000
	movi.2d	v3, #0000000000000000
	add	x3, sp, #64
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	d0, [x23, _clScreen.0@PAGEOFF]
	ldr	d1, [x24, _clScreen.1@PAGEOFF]
	ldr	x8, [x25, _clTurned@PAGEOFF]
	stp	d10, d11, [sp, #40]
	stp	d8, d9, [sp, #24]
	str	x8, [sp, #16]
Lloh188:
	adrp	x0, l__unnamed_cfstring_.482@PAGE
Lloh189:
	add	x0, x0, l__unnamed_cfstring_.482@PAGEOFF
	stp	d0, d1, [sp]
	bl	_rl_log
	ldr	x0, [sp, #96]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB6_8:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #176]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #160]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdrp	Lloh162, Lloh164
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpAdrp	Lloh148, Lloh150
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh142, Lloh144
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdrp	Lloh184, Lloh186
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel cl_swiped:]
"-[CLPanel cl_swiped:]":                ; @"\01-[CLPanel cl_swiped:]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Ltmp54:
	bl	_clShow
Ltmp55:
LBB7_1:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp543
	brk	#0xc471
Ltmp543:
	b	_objc_release
LBB7_2:
Ltmp56:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB7_6
; %bb.3:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp57:
	str	x0, [sp]
Lloh190:
	adrp	x0, l__unnamed_cfstring_.99@PAGE
Lloh191:
	add	x0, x0, l__unnamed_cfstring_.99@PAGEOFF
	bl	_rl_log
Ltmp58:
; %bb.4:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_1
LBB7_5:
Ltmp59:
	mov	x20, x0
	bl	_objc_end_catch
LBB7_6:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh190, Lloh191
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
	.uleb128 Ltmp54-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp54
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp55-Ltmp54                  ;   Call between Ltmp54 and Ltmp55
	.uleb128 Ltmp56-Lfunc_begin3            ;     jumps to Ltmp56
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp55-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp57-Ltmp55                  ;   Call between Ltmp55 and Ltmp57
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin3            ;     jumps to Ltmp59
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin3            ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp58              ;   Call between Ltmp58 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp544:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp544
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[CLPanel numberOfSectionsInTableView:]
"-[CLPanel numberOfSectionsInTableView:]": ; @"\01-[CLPanel numberOfSectionsInTableView:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #2                          ; =0x2
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:numberOfRowsInSection:]
"-[CLPanel tableView:numberOfRowsInSection:]": ; @"\01-[CLPanel tableView:numberOfRowsInSection:]"
	.cfi_startproc
; %bb.0:
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh193:
	adrp	x9, _clKept@PAGE
Lloh194:
	add	x9, x9, _clKept@PAGEOFF
Lloh195:
	adrp	x10, _clRecent@PAGE
Lloh196:
	add	x10, x10, _clRecent@PAGEOFF
Lloh197:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	cmp	x3, #0
	csel	x8, x9, x10, eq
	ldr	x0, [x8]
	b	_objc_msgSend
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpLdr	Lloh192, Lloh197
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:titleForHeaderInSection:]
"-[CLPanel tableView:titleForHeaderInSection:]": ; @"\01-[CLPanel tableView:titleForHeaderInSection:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	cbz	x3, LBB10_2
; %bb.1:
Lloh200:
	adrp	x8, _clRecent@PAGE
Lloh201:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	bl	_objc_msgSend
Lloh202:
	adrp	x8, l__unnamed_cfstring_.102@PAGE
Lloh203:
	add	x8, x8, l__unnamed_cfstring_.102@PAGEOFF
Lloh204:
	adrp	x9, l__unnamed_cfstring_.105@PAGE
Lloh205:
	add	x9, x9, l__unnamed_cfstring_.105@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	b	LBB10_3
LBB10_2:
Lloh206:
	adrp	x8, _clKept@PAGE
Lloh207:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_msgSend
Lloh208:
	adrp	x8, l__unnamed_cfstring_.108@PAGE
Lloh209:
	add	x8, x8, l__unnamed_cfstring_.108@PAGEOFF
	cmp	x0, #0
	csel	x0, xzr, x8, eq
LBB10_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp545
	brk	#0xc471
Ltmp545:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpLdr	Lloh206, Lloh207
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:cellForRowAtIndexPath:]
"-[CLPanel tableView:cellForRowAtIndexPath:]": ; @"\01-[CLPanel tableView:cellForRowAtIndexPath:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x3
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh211:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh212:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh213:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh214:
	adrp	x8, l__unnamed_cfstring_.116@PAGE
Lloh215:
	add	x8, x8, l__unnamed_cfstring_.116@PAGEOFF
Lloh216:
	adrp	x9, l__unnamed_cfstring_.119@PAGE
Lloh217:
	add	x9, x9, l__unnamed_cfstring_.119@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x22, [sp, #24]                  ; 8-byte Folded Spill
	cbz	x0, LBB11_2
; %bb.1:
	mov	x0, x19
	bl	_objc_retain
	b	LBB11_3
LBB11_2:
Lloh220:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh221:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	bl	_objc_alloc
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	mov	w2, #3                          ; =0x3
	mov	x3, x22
	bl	_objc_msgSend
LBB11_3:
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x0, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x0, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Lloh234:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGE
Lloh235:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.25@PAGEOFF]
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	fmov	d0, #15.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x24
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	mov	x0, x25
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh244:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGE
Lloh245:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.137@PAGEOFF]
Lloh246:
	adrp	x2, l__unnamed_cfstring_.140@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.140@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x22, x0
	cbnz	x0, LBB11_5
; %bb.4:
Lloh248:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh249:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
LBB11_5:
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbnz	x19, LBB11_7
; %bb.6:
	mov	x0, x22
	bl	_objc_release
LBB11_7:
	mov	x0, x19
	bl	_objc_release
Ltmp60:
Lloh254:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh255:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp61:
; %bb.8:
	mov	x19, x0
	bl	_objc_release
	cbz	x19, LBB11_23
; %bb.9:
	adrp	x22, _clThumbs@PAGE
	ldr	x20, [x22, _clThumbs@PAGEOFF]
Ltmp63:
Lloh256:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp64:
; %bb.10:
	mov	x19, x0
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
Ltmp65:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp66:
; %bb.11:
	mov	x28, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x28, LBB11_35
; %bb.12:
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGE
Lloh261:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGEOFF]
Ltmp67:
	mov	x0, x21
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp68:
; %bb.13:
	mov	x20, x0
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
Ltmp69:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp70:
; %bb.14:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
Ltmp72:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp73:
; %bb.15:
	fmov	d2, #1.00000000
	fcmp	d0, #0.0
	b.le	LBB11_18
; %bb.16:
	fcmp	d1, #0.0
	b.le	LBB11_18
; %bb.17:
	fcmp	d0, d1
	fcsel	d2, d1, d0, mi
	mov	x8, #4632515166703976448        ; =0x404a000000000000
	fmov	d3, x8
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	fcmp	d2, d3
	fcsel	d2, d3, d2, gt
LBB11_18:
	cbz	x19, LBB11_33
; %bb.19:
	fmul	d0, d0, d2
	fmul	d1, d1, d2
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
Ltmp75:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp76:
; %bb.20:
	mov	x20, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	_objc_release
	ldr	x22, [x22, _clThumbs@PAGEOFF]
Ltmp77:
Lloh268:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh269:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp78:
; %bb.21:
	mov	x20, x0
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp79:
	mov	x0, x22
	mov	x2, x28
	mov	x3, x20
	bl	_objc_msgSend
Ltmp80:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	b	LBB11_34
LBB11_23:
Ltmp99:
Lloh272:
	adrp	x2, l__unnamed_cfstring_.119@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.119@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp100:
; %bb.24:
	mov	x19, x0
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
Ltmp101:
	bl	_objc_msgSend
Ltmp102:
; %bb.25:
	mov	x20, x0
	mov	x22, x19
	cmp	x0, #301
	b.lo	LBB11_28
; %bb.26:
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
Ltmp103:
	mov	x0, x19
	mov	w2, #300                        ; =0x12c
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp104:
; %bb.27:
	mov	x22, x0
LBB11_28:
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh279:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp105:
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
Ltmp106:
; %bb.29:
	cmp	x20, #301
	b.lo	LBB11_31
; %bb.30:
	mov	x0, x22
	bl	_objc_release
LBB11_31:
Ltmp107:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Ltmp108:
; %bb.32:
	mov	x0, x19
	b	LBB11_44
LBB11_33:
	mov	x28, #0                         ; =0x0
LBB11_34:
	mov	x0, x19
	bl	_objc_release
LBB11_35:
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp82:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp83:
; %bb.36:
	mov	x19, x0
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh283:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp84:
	mov	x2, x28
	bl	_objc_msgSend
Ltmp85:
; %bb.37:
	mov	x0, x19
	bl	_objc_release
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh285:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp86:
Lloh286:
	adrp	x2, l__unnamed_cfstring_.163@PAGE
Lloh287:
	add	x2, x2, l__unnamed_cfstring_.163@PAGEOFF
	mov	x0, x24
	mov	x1, x19
	bl	_objc_msgSend
Ltmp87:
; %bb.38:
Lloh288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGE
Lloh289:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGEOFF]
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh291:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
Ltmp88:
Lloh292:
	adrp	x2, l__unnamed_cfstring_.171@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp89:
; %bb.39:
	mov	x27, x0
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp90:
	bl	_objc_msgSend
Ltmp91:
; %bb.40:
	mov	x2, x0
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp92:
	mov	x0, x22
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp93:
; %bb.41:
	mov	x22, x0
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.177@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.177@PAGEOFF]
Ltmp94:
	stp	x0, x26, [sp]
Lloh300:
	adrp	x2, l__unnamed_cfstring_.167@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.167@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp95:
; %bb.42:
Ltmp96:
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp97:
; %bb.43:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
LBB11_44:
	bl	_objc_release
LBB11_45:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp546
	brk	#0xc471
Ltmp546:
	b	_objc_autoreleaseReturnValue
LBB11_46:
Ltmp74:
	b	LBB11_52
LBB11_47:
Ltmp81:
	b	LBB11_52
LBB11_48:
Ltmp71:
	b	LBB11_52
LBB11_49:
Ltmp62:
	b	LBB11_52
LBB11_50:
Ltmp109:
	b	LBB11_52
LBB11_51:
Ltmp98:
LBB11_52:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB11_56
; %bb.53:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp110:
	str	x0, [sp]
Lloh302:
	adrp	x0, l__unnamed_cfstring_.184@PAGE
Lloh303:
	add	x0, x0, l__unnamed_cfstring_.184@PAGEOFF
	bl	_rl_log
Ltmp111:
; %bb.54:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB11_45
LBB11_55:
Ltmp112:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpAdd	Lloh216, Lloh217
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh234, Lloh236
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpAdrp	Lloh248, Lloh250
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpAdd	Lloh254, Lloh255
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdrp	Lloh288, Lloh290
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpAdd	Lloh302, Lloh303
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp60-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp60
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin4            ;     jumps to Ltmp62
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Ltmp63-Ltmp61                  ;   Call between Ltmp61 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin4            ; >> Call Site 4 <<
	.uleb128 Ltmp66-Ltmp63                  ;   Call between Ltmp63 and Ltmp66
	.uleb128 Ltmp98-Lfunc_begin4            ;     jumps to Ltmp98
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp66-Lfunc_begin4            ; >> Call Site 5 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin4            ; >> Call Site 6 <<
	.uleb128 Ltmp70-Ltmp67                  ;   Call between Ltmp67 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin4            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp70-Lfunc_begin4            ; >> Call Site 7 <<
	.uleb128 Ltmp72-Ltmp70                  ;   Call between Ltmp70 and Ltmp72
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin4            ; >> Call Site 8 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin4            ;     jumps to Ltmp74
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp75-Lfunc_begin4            ; >> Call Site 9 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp81-Lfunc_begin4            ;     jumps to Ltmp81
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp76-Lfunc_begin4            ; >> Call Site 10 <<
	.uleb128 Ltmp77-Ltmp76                  ;   Call between Ltmp76 and Ltmp77
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin4            ; >> Call Site 11 <<
	.uleb128 Ltmp80-Ltmp77                  ;   Call between Ltmp77 and Ltmp80
	.uleb128 Ltmp81-Lfunc_begin4            ;     jumps to Ltmp81
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp80-Lfunc_begin4            ; >> Call Site 12 <<
	.uleb128 Ltmp99-Ltmp80                  ;   Call between Ltmp80 and Ltmp99
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp99-Lfunc_begin4            ; >> Call Site 13 <<
	.uleb128 Ltmp106-Ltmp99                 ;   Call between Ltmp99 and Ltmp106
	.uleb128 Ltmp109-Lfunc_begin4           ;     jumps to Ltmp109
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp106-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp107-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp108-Ltmp107                ;   Call between Ltmp107 and Ltmp108
	.uleb128 Ltmp109-Lfunc_begin4           ;     jumps to Ltmp109
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp108-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp82-Ltmp108                 ;   Call between Ltmp108 and Ltmp82
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp82-Lfunc_begin4            ; >> Call Site 17 <<
	.uleb128 Ltmp85-Ltmp82                  ;   Call between Ltmp82 and Ltmp85
	.uleb128 Ltmp98-Lfunc_begin4            ;     jumps to Ltmp98
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp85-Lfunc_begin4            ; >> Call Site 18 <<
	.uleb128 Ltmp86-Ltmp85                  ;   Call between Ltmp85 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin4            ; >> Call Site 19 <<
	.uleb128 Ltmp97-Ltmp86                  ;   Call between Ltmp86 and Ltmp97
	.uleb128 Ltmp98-Lfunc_begin4            ;     jumps to Ltmp98
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp97-Lfunc_begin4            ; >> Call Site 20 <<
	.uleb128 Ltmp110-Ltmp97                 ;   Call between Ltmp97 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.uleb128 Ltmp112-Lfunc_begin4           ;     jumps to Ltmp112
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Lfunc_end4-Ltmp111             ;   Call between Ltmp111 and Lfunc_end4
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
Ltmp547:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp547
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clEntry
_clEntry:                               ; @clEntry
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
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.194@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.194@PAGEOFF]
	bl	_objc_msgSend
Lloh306:
	adrp	x8, _clRecent@PAGE
Lloh307:
	add	x8, x8, _clRecent@PAGEOFF
Lloh308:
	adrp	x9, _clKept@PAGE
Lloh309:
	add	x9, x9, _clKept@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x0, [x8]
	bl	_objc_retain
	mov	x20, x0
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh311:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x22, x0
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x22, x0
	b.ge	LBB12_2
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x2, x0
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB12_3
LBB12_2:
	mov	x21, #0                         ; =0x0
LBB12_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp548
	brk	#0xc471
Ltmp548:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh314, Lloh315
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clPath
_clPath:                                ; @clPath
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
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh318:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh319:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.508@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.508@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh323:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp549
	brk	#0xc471
Ltmp549:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpLdr	Lloh316, Lloh317
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel tableView:didSelectRowAtIndexPath:]
"-[CLPanel tableView:didSelectRowAtIndexPath:]": ; @"\01-[CLPanel tableView:didSelectRowAtIndexPath:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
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
	mov	x20, x3
	mov	x0, x2
Lloh324:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh325:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh326:
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp113:
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp114:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB14_51
; %bb.2:
Lloh327:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh328:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
Ltmp115:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp116:
; %bb.3:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Lloh329:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGE
Lloh330:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp117:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp118:
; %bb.4:
	mov	x23, x0
Lloh333:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh334:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Ltmp119:
Lloh335:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh336:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp120:
; %bb.5:
	mov	x25, x0
	bl	_objc_release
	cbz	x25, LBB14_26
; %bb.6:
Lloh337:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.513@PAGE
Lloh338:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.513@PAGEOFF]
Ltmp121:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp122:
; %bb.7:
	mov	x26, x0
Lloh339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.515@PAGE
Lloh340:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.515@PAGEOFF]
Ltmp123:
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp124:
; %bb.8:
	mov	x25, x0
	mov	x0, x26
	bl	_objc_release
Lloh341:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGE
Lloh342:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGEOFF]
Ltmp125:
	bl	_objc_alloc
Ltmp126:
; %bb.9:
Lloh343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.518@PAGE
Lloh344:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.518@PAGEOFF]
Ltmp127:
	mov	x2, x25
	bl	_objc_msgSend
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp128:
; %bb.10:
Lloh345:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.519@PAGE
Lloh346:
	ldr	x26, [x8, _OBJC_CLASSLIST_REFERENCES_$_.519@PAGEOFF]
Ltmp129:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.11:
	mov	x28, x0
Lloh347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.521@PAGE
Lloh348:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.521@PAGEOFF]
Ltmp131:
	mov	x0, x26
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp132:
; %bb.12:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh350:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
Ltmp133:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp134:
; %bb.13:
	cbz	x0, LBB14_19
; %bb.14:
Ltmp135:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp136:
; %bb.15:
	cmp	x0, #64, lsl #12                ; =262144
	b.hi	LBB14_19
; %bb.16:
Ltmp137:
Lloh351:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh352:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp138:
; %bb.17:
	mov	x26, x0
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.526@PAGE
Lloh354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.526@PAGEOFF]
Ltmp139:
	mov	x0, x23
	mov	x2, x27
	mov	x3, x26
	bl	_objc_msgSend
Ltmp140:
; %bb.18:
	mov	x0, x26
	b	LBB14_34
LBB14_19:
Ltmp141:
Lloh355:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh356:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp142:
; %bb.20:
	mov	x28, x0
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Ltmp143:
Lloh359:
	adrp	x2, l__unnamed_cfstring_.529@PAGE
Lloh360:
	add	x2, x2, l__unnamed_cfstring_.529@PAGEOFF
	bl	_objc_msgSend
Ltmp144:
; %bb.21:
	mov	x26, x0
	mov	x0, x28
	bl	_objc_release
	tbz	w26, #0, LBB14_29
; %bb.22:
	ldr	x8, [sp, #8]                    ; 8-byte Folded Reload
	cbz	x8, LBB14_35
; %bb.23:
	ldr	x8, [sp, #8]                    ; 8-byte Folded Reload
	str	x8, [sp, #16]
Lloh361:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.216@PAGE
Lloh362:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.216@PAGEOFF]
Lloh363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh364:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
Ltmp151:
	add	x2, sp, #16
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp152:
; %bb.24:
	mov	x26, x0
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.531@PAGE
Lloh366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.531@PAGEOFF]
Ltmp153:
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp154:
; %bb.25:
Ltmp155:
	mov	x0, x26
	bl	_objc_release
Ltmp156:
	b	LBB14_35
LBB14_26:
Ltmp163:
Lloh367:
	adrp	x2, l__unnamed_cfstring_.119@PAGE
Lloh368:
	add	x2, x2, l__unnamed_cfstring_.119@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp164:
; %bb.27:
	mov	x25, x0
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.533@PAGE
Lloh370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.533@PAGEOFF]
Ltmp165:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp166:
; %bb.28:
	mov	x0, x25
	bl	_objc_release
	b	LBB14_38
LBB14_29:
Lloh371:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGE
Lloh372:
	ldr	x28, [x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGEOFF]
Ltmp145:
	mov	x0, x22
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp146:
; %bb.30:
	mov	x26, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
Ltmp147:
	mov	x0, x28
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp148:
; %bb.31:
	mov	x28, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x28, LBB14_33
; %bb.32:
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh376:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp149:
	mov	x0, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp150:
LBB14_33:
	mov	x0, x28
LBB14_34:
	bl	_objc_release
LBB14_35:
Ltmp157:
	mov	x0, x27
	bl	_objc_release
Ltmp158:
; %bb.36:
Ltmp159:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp160:
; %bb.37:
Ltmp161:
	mov	x0, x25
	bl	_objc_release
Ltmp162:
LBB14_38:
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
Ltmp167:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp168:
; %bb.39:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
Ltmp169:
Lloh379:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh380:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp170:
; %bb.40:
	mov	x24, x0
Lloh381:
	adrp	x8, l__unnamed_cfstring_.116@PAGE
Lloh382:
	add	x8, x8, l__unnamed_cfstring_.116@PAGEOFF
Lloh383:
	adrp	x9, l__unnamed_cfstring_.119@PAGE
Lloh384:
	add	x9, x9, l__unnamed_cfstring_.119@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp171:
	str	x8, [sp]
Lloh385:
	adrp	x0, l__unnamed_cfstring_.536@PAGE
Lloh386:
	add	x0, x0, l__unnamed_cfstring_.536@PAGEOFF
	bl	_rl_log
Ltmp172:
; %bb.41:
Ltmp173:
	mov	x0, x24
	bl	_objc_release
Ltmp174:
; %bb.42:
Ltmp175:
	mov	x0, x23
	bl	_objc_release
Ltmp176:
; %bb.43:
Ltmp177:
	mov	x0, x22
	bl	_objc_release
Ltmp178:
; %bb.44:
Ltmp179:
	bl	_clClose
Ltmp180:
; %bb.45:
Ltmp181:
Lloh387:
	adrp	x0, l_.str.187@PAGE
Lloh388:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh389:
	adrp	x1, l_.str.188@PAGE
Lloh390:
	add	x1, x1, l_.str.188@PAGEOFF
	bl	_rl_pref_bool
Ltmp182:
; %bb.46:
	cbz	w0, LBB14_51
; %bb.47:
	mov	x0, #0                          ; =0x0
	mov	w1, #53632                      ; =0xd180
	movk	w1, #2288, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp183:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp184:
; %bb.48:
Ltmp185:
	mov	x22, x0
Lloh391:
	adrp	x0, ___block_literal_global@PAGE
Lloh392:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp186:
; %bb.49:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	_dispatch_after
Ltmp195:
	mov	x0, x24
	bl	_objc_release
Ltmp196:
; %bb.50:
Ltmp197:
	mov	x0, x22
	bl	_objc_release
Ltmp198:
LBB14_51:
Ltmp199:
	mov	x0, x21
	bl	_objc_release
Ltmp200:
; %bb.52:
Ltmp201:
	mov	x0, x20
	bl	_objc_release
Ltmp202:
; %bb.53:
Ltmp203:
	mov	x0, x19
	bl	_objc_release
Ltmp204:
; %bb.54:
	ldr	x8, [sp, #24]
Lloh393:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh394:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh395:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_56
; %bb.55:
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB14_56:
	bl	___stack_chk_fail
LBB14_57:
Ltmp187:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB14_64
; %bb.58:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp188:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp189:
; %bb.59:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp190:
	str	x0, [sp]
Lloh396:
	adrp	x0, l__unnamed_cfstring_.192@PAGE
Lloh397:
	add	x0, x0, l__unnamed_cfstring_.192@PAGEOFF
	bl	_rl_log
Ltmp191:
; %bb.60:
Ltmp193:
	mov	x0, x22
	bl	_objc_release
Ltmp194:
; %bb.61:
	bl	_objc_end_catch
	b	LBB14_51
LBB14_62:
Ltmp192:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB14_64
LBB14_63:
Ltmp205:
	mov	x22, x0
LBB14_64:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh324, Lloh325, Lloh326
	.loh AdrpLdr	Lloh327, Lloh328
	.loh AdrpLdr	Lloh331, Lloh332
	.loh AdrpAdrp	Lloh329, Lloh331
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdd	Lloh335, Lloh336
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpAdd	Lloh351, Lloh352
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpAdrp	Lloh361, Lloh363
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpAdd	Lloh367, Lloh368
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpAdd	Lloh391, Lloh392
	.loh AdrpLdrGotLdr	Lloh393, Lloh394, Lloh395
	.loh AdrpAdd	Lloh396, Lloh397
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp113-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp113
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp113-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp114-Ltmp113                ;   Call between Ltmp113 and Ltmp114
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp120-Ltmp117                ;   Call between Ltmp117 and Ltmp120
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp121-Ltmp120                ;   Call between Ltmp120 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp124-Ltmp121                ;   Call between Ltmp121 and Ltmp124
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp125-Ltmp124                ;   Call between Ltmp124 and Ltmp125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp132-Ltmp125                ;   Call between Ltmp125 and Ltmp132
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp132-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp133-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp144-Ltmp133                ;   Call between Ltmp133 and Ltmp144
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp144-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp151-Ltmp144                ;   Call between Ltmp144 and Ltmp151
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp151-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp154-Ltmp151                ;   Call between Ltmp151 and Ltmp154
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp155-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp156-Ltmp155                ;   Call between Ltmp155 and Ltmp156
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp163-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp166-Ltmp163                ;   Call between Ltmp163 and Ltmp166
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp145-Ltmp166                ;   Call between Ltmp166 and Ltmp145
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp145-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp148-Ltmp145                ;   Call between Ltmp145 and Ltmp148
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp149-Ltmp148                ;   Call between Ltmp148 and Ltmp149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp150-Ltmp149                ;   Call between Ltmp149 and Ltmp150
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp157-Ltmp150                ;   Call between Ltmp150 and Ltmp157
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp157-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp162-Ltmp157                ;   Call between Ltmp157 and Ltmp162
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp172-Ltmp167                ;   Call between Ltmp167 and Ltmp172
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp173-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp178-Ltmp173                ;   Call between Ltmp173 and Ltmp178
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp179-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp186-Ltmp179                ;   Call between Ltmp179 and Ltmp186
	.uleb128 Ltmp187-Lfunc_begin5           ;     jumps to Ltmp187
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp204-Ltmp195                ;   Call between Ltmp195 and Ltmp204
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp188-Ltmp204                ;   Call between Ltmp204 and Ltmp188
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp188-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp189-Ltmp188                ;   Call between Ltmp188 and Ltmp189
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp189-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp191-Ltmp190                ;   Call between Ltmp190 and Ltmp191
	.uleb128 Ltmp192-Lfunc_begin5           ;     jumps to Ltmp192
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp193-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.uleb128 Ltmp205-Lfunc_begin5           ;     jumps to Ltmp205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Lfunc_end5-Ltmp194             ;   Call between Ltmp194 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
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
Ltmp550:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp550
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke
lCPI15_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke": ; @"__45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	mov	x19, #0                         ; =0x0
	mov	x23, #0                         ; =0x0
	add	x24, sp, #8
	add	x25, x24, #16
Lloh398:
	adrp	x8, lCPI15_0@PAGE
Lloh399:
	ldr	d8, [x8, lCPI15_0@PAGEOFF]
Lloh400:
	adrp	x26, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh401:
	add	x26, x26, "___block_descriptor_36_e5_v8?0l"@PAGEOFF
	mov	w27, #23040                     ; =0x5a00
	movk	w27, #610, lsl #16
LBB15_1:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, #0                          ; =0x0
	mov	x1, x19
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x24
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
	str	d8, [sp, #16]
	adrp	x16, ___clPaste_block_invoke@PAGE
	add	x16, x16, ___clPaste_block_invoke@PAGEOFF
	pacia	x16, x25
	stp	x16, x26, [sp, #24]
	str	w23, [sp, #40]
	add	x0, sp, #8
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
	add	x23, x23, #1
	add	x19, x19, x27
	cmp	x23, #4
	b.ne	LBB15_1
; %bb.2:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpLdr	Lloh398, Lloh399
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]
lCPI16_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]": ; @"\01-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #256
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #160]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #176]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #192]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #208]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #224]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #240]            ; 16-byte Folded Spill
	add	x29, sp, #240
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
	mov	x20, x3
	mov	x0, x2
Lloh402:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh403:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh404:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	bl	_clEntry
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB16_2
; %bb.1:
Lloh405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.194@PAGE
Lloh406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.194@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x22, x0
Lloh407:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.195@PAGE
Lloh408:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.195@PAGEOFF]
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh409:
	adrp	x9, lCPI16_0@PAGE
Lloh410:
	ldr	d8, [x9, lCPI16_0@PAGEOFF]
	str	d8, [sp, #64]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh411:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh412:
	add	x8, x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGEOFF
	stp	x16, x8, [sp, #72]
	mov	x0, x21
	bl	_objc_retain
	mov	x25, x0
	cmp	x22, #0
	cset	w19, eq
	str	x0, [sp, #88]
	strb	w19, [sp, #104]
Lloh413:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh414:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
Lloh415:
	adrp	x9, l__unnamed_cfstring_.208@PAGE
Lloh416:
	add	x9, x9, l__unnamed_cfstring_.208@PAGEOFF
	csel	x23, x9, x8, eq
	mov	x0, x28
	bl	_objc_retain
	mov	x26, x0
	str	x0, [sp, #96]
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.205@PAGE
Lloh418:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.205@PAGEOFF]
Lloh419:
	adrp	x3, l__unnamed_cfstring_.198@PAGE
Lloh420:
	add	x3, x3, l__unnamed_cfstring_.198@PAGEOFF
	add	x4, sp, #56
	mov	x0, x24
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.195@PAGE
Lloh422:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.195@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.212"@PAGE
	add	x16, x16, "___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.212"@PAGEOFF
	pacia	x16, x8
Lloh423:
	adrp	x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGE
Lloh424:
	add	x8, x8, "___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	strb	w19, [sp, #48]
	mov	x0, x25
	bl	_objc_retain
	str	x0, [sp, #32]
	mov	x0, x26
	bl	_objc_retain
	str	x0, [sp, #40]
	mov	x4, sp
	mov	x0, x24
	mov	x1, x27
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh425:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.215@PAGE
Lloh426:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.215@PAGEOFF]
	stp	x22, x0, [sp, #112]
Lloh427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.216@PAGE
Lloh428:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.216@PAGEOFF]
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	add	x2, sp, #112
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh432:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #96]
	bl	_objc_release
	ldr	x0, [sp, #88]
	bl	_objc_release
	b	LBB16_3
LBB16_2:
	mov	x23, #0                         ; =0x0
LBB16_3:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh433:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh434:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh435:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_5
; %bb.4:
	mov	x0, x23
	ldp	x29, x30, [sp, #240]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #224]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #208]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #192]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #176]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	add	sp, sp, #256
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp551
	brk	#0xc471
Ltmp551:
	b	_objc_autoreleaseReturnValue
LBB16_5:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh402, Lloh403, Lloh404
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdrp	Lloh427, Lloh429
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdrp	Lloh425, Lloh427
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdd	Lloh419, Lloh420
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpLdrGotLdr	Lloh433, Lloh434, Lloh435
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke
"___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke": ; @"__72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke"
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
	mov	x19, x0
	ldr	x20, [x0, #32]
	mov	x0, x3
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	_clDrop
	ldrb	w8, [x19, #48]
Lloh436:
	adrp	x9, _clKept@PAGE
Lloh437:
	add	x9, x9, _clKept@PAGEOFF
Lloh438:
	adrp	x10, _clRecent@PAGE
Lloh439:
	add	x10, x10, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x9, x10, ne
	ldr	x0, [x8]
	ldr	x2, [x19, #32]
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	bl	_objc_msgSend
	mov	x8, x21
	ldr	x9, [x8, #16]!
	mov	x0, x21
	mov	w1, #1                          ; =0x1
	blraa	x9, x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp552
	brk	#0xc471
Ltmp552:
	b	_objc_release
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpAdd	Lloh436, Lloh437
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clDrop
_clDrop:                                ; @clDrop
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
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh446:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh447:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB18_2
; %bb.1:
	mov	x0, x19
	bl	_clPath
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_retainAutorelease
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	mov	x0, x20
	bl	_objc_release
LBB18_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp553
	brk	#0xc471
Ltmp553:
	b	_objc_release
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh448, Lloh449
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clSave
_clSave:                                ; @clSave
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
Lloh450:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh451:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh452:
	ldr	x8, [x8]
	str	x8, [sp, #40]
Lloh453:
	adrp	x8, l__unnamed_cfstring_.550@PAGE
Lloh454:
	add	x8, x8, l__unnamed_cfstring_.550@PAGEOFF
Lloh455:
	adrp	x9, _clRecent@PAGE
Lloh456:
	ldr	x9, [x9, _clRecent@PAGEOFF]
Lloh457:
	adrp	x10, l__unnamed_cfstring_.553@PAGE
Lloh458:
	add	x10, x10, l__unnamed_cfstring_.553@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh459:
	adrp	x8, _clKept@PAGE
Lloh460:
	ldr	x8, [x8, _clKept@PAGEOFF]
	stp	x9, x8, [sp, #24]
Lloh461:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGE
Lloh462:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGEOFF]
Lloh463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.556@PAGE
Lloh464:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.556@PAGEOFF]
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
Lloh467:
	adrp	x2, l__unnamed_cfstring_.559@PAGE
Lloh468:
	add	x2, x2, l__unnamed_cfstring_.559@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.561@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.561@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #40]
Lloh471:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh472:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh473:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_2
; %bb.1:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB19_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh471, Lloh472, Lloh473
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpAdrp	Lloh461, Lloh463
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpLdrGotLdr	Lloh450, Lloh451, Lloh452
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s ; -- Begin function __copy_helper_block_e8_32s40s
	.globl	___copy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s
	.p2align	2
___copy_helper_block_e8_32s40s:         ; @__copy_helper_block_e8_32s40s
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
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp554
	brk	#0xc471
Ltmp554:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s ; -- Begin function __destroy_helper_block_e8_32s40s
	.globl	___destroy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s
	.p2align	2
___destroy_helper_block_e8_32s40s:      ; @__destroy_helper_block_e8_32s40s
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
	ldr	x0, [x0, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp555
	brk	#0xc471
Ltmp555:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.212
"___72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.212": ; @"__72-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]_block_invoke.212"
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
	mov	x19, x0
	ldrb	w8, [x0, #48]
Lloh474:
	adrp	x24, _clKept@PAGE
Lloh475:
	add	x24, x24, _clKept@PAGEOFF
Lloh476:
	adrp	x25, _clRecent@PAGE
Lloh477:
	add	x25, x25, _clRecent@PAGEOFF
	cmp	w8, #0
	csel	x8, x24, x25, ne
	ldr	x20, [x8]
	ldr	x21, [x0, #32]
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh479:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	ldrb	w8, [x19, #48]
	cmp	w8, #0
	csel	x8, x25, x24, ne
	ldr	x0, [x8]
	ldr	x2, [x19, #32]
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.214@PAGE
Lloh481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.214@PAGEOFF]
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	bl	_clSave
	ldr	x0, [x19, #40]
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	bl	_objc_msgSend
	mov	x8, x23
	ldr	x9, [x8, #16]!
	mov	x0, x23
	mov	w1, #1                          ; =0x1
	blraa	x9, x8
	mov	x0, x23
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp556
	brk	#0xc471
Ltmp556:
	b	_objc_release
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh474, Lloh475
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel table]
"-[CLPanel table]":                     ; @"\01-[CLPanel table]"
	.cfi_startproc
; %bb.0:
Lloh484:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh485:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh484, Lloh485
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel setTable:]
"-[CLPanel setTable:]":                 ; @"\01-[CLPanel setTable:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh486:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh487:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh486, Lloh487
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[CLPanel .cxx_destruct]
"-[CLPanel .cxx_destruct]":             ; @"\01-[CLPanel .cxx_destruct]"
	.cfi_startproc
; %bb.0:
Lloh488:
	adrp	x8, _OBJC_IVAR_$_CLPanel._table@PAGE
Lloh489:
	ldrsw	x8, [x8, _OBJC_IVAR_$_CLPanel._table@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh488, Lloh489
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logosLocalCtor_09f4a972
__logosLocalCtor_09f4a972:              ; @_logosLocalCtor_09f4a972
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
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_objc_retainAutorelease
Lloh490:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh491:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
	bl	_objc_msgSend
	mov	w1, #493                        ; =0x1ed
	bl	_mkdir
	mov	x0, x19
	bl	_objc_release
Lloh492:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGE
Lloh493:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGEOFF]
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh494:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh495:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
Lloh496:
	adrp	x2, l__unnamed_cfstring_.559@PAGE
Lloh497:
	add	x2, x2, l__unnamed_cfstring_.559@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh498:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.563@PAGE
Lloh499:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.563@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh501:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh502:
	adrp	x2, l__unnamed_cfstring_.550@PAGE
Lloh503:
	add	x2, x2, l__unnamed_cfstring_.550@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.565@PAGE
Lloh505:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.565@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB26_2
; %bb.1:
	mov	x0, x23
	bl	_objc_retain
	b	LBB26_3
LBB26_2:
Lloh506:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGE
Lloh507:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGEOFF]
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.568@PAGE
Lloh509:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.568@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB26_3:
	adrp	x9, _clRecent@PAGE
	ldr	x8, [x9, _clRecent@PAGEOFF]
	str	x0, [x9, _clRecent@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh510:
	adrp	x2, l__unnamed_cfstring_.553@PAGE
Lloh511:
	add	x2, x2, l__unnamed_cfstring_.553@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x21, x0
	cbz	x0, LBB26_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	b	LBB26_6
LBB26_5:
Lloh512:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGE
Lloh513:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGEOFF]
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.568@PAGE
Lloh515:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.568@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB26_6:
	adrp	x9, _clKept@PAGE
	ldr	x8, [x9, _clKept@PAGEOFF]
	str	x0, [x9, _clKept@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.427@PAGE
Lloh517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.427@PAGEOFF]
	bl	_objc_opt_new
	adrp	x19, _clThumbs@PAGE
	ldr	x8, [x19, _clThumbs@PAGEOFF]
	str	x0, [x19, _clThumbs@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _clThumbs@PAGEOFF]
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
	mov	w2, #60                         ; =0x3c
	bl	_objc_msgSend
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh520:
	adrp	x0, l_.str.430@PAGE
Lloh521:
	add	x0, x0, l_.str.430@PAGEOFF
Lloh522:
	adrp	x1, __logosLocalCtor_09f4a972.t1@PAGE
Lloh523:
	add	x1, x1, __logosLocalCtor_09f4a972.t1@PAGEOFF
Lloh524:
	adrp	x3, ___block_literal_global.433@PAGE
Lloh525:
	add	x3, x3, ___block_literal_global.433@PAGEOFF
	mov	x2, x19
	bl	_notify_register_dispatch
	mov	x0, x19
	bl	_objc_release
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh526:
	adrp	x0, l_.str.435@PAGE
Lloh527:
	add	x0, x0, l_.str.435@PAGEOFF
Lloh528:
	adrp	x1, __logosLocalCtor_09f4a972.t2@PAGE
Lloh529:
	add	x1, x1, __logosLocalCtor_09f4a972.t2@PAGEOFF
Lloh530:
	adrp	x3, ___block_literal_global.437@PAGE
Lloh531:
	add	x3, x3, ___block_literal_global.437@PAGEOFF
	mov	x2, x19
	bl	_notify_register_dispatch
	mov	x0, x19
	bl	_objc_release
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x19, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh532:
	adrp	x0, ___block_literal_global.439@PAGE
Lloh533:
	add	x0, x0, ___block_literal_global.439@PAGEOFF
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
Lloh534:
	adrp	x0, l_.str.187@PAGE
Lloh535:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh536:
	adrp	x1, ___block_literal_global.446@PAGE
Lloh537:
	add	x1, x1, ___block_literal_global.446@PAGEOFF
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp557
	brk	#0xc471
Ltmp557:
	b	_rl_pref_changed
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdrp	Lloh506, Lloh508
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpAdrp	Lloh512, Lloh514
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh516, Lloh517
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_09f4a972_block_invoke
____logosLocalCtor_09f4a972_block_invoke: ; @___logosLocalCtor_09f4a972_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh538:
	adrp	x0, l_.str.187@PAGE
Lloh539:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh540:
	adrp	x1, l_.str.434@PAGE
Lloh541:
	add	x1, x1, l_.str.434@PAGEOFF
	bl	_rl_pref_bool
	tbz	w0, #0, LBB27_2
; %bb.1:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB27_2:
	bl	_clLook
Lloh542:
	adrp	x8, _clSeen@PAGE
Lloh543:
	ldr	x0, [x8, _clSeen@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp558
	brk	#0xc471
Ltmp558:
	b	_clLookAgain
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh542, Lloh543
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLook
lCPI28_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLook:                                ; @clLook
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #480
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
Lloh544:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh545:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh546:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh547:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGE
Lloh548:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh550:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp206:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp207:
; %bb.1:
	mov	x19, x0
Lloh551:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh552:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
Ltmp209:
	bl	_objc_msgSend
Ltmp210:
; %bb.2:
	adrp	x8, _clSeen@PAGE
	ldr	x9, [x8, _clSeen@PAGEOFF]
	cmp	x0, x9
	b.eq	LBB28_40
; %bb.3:
	str	x0, [x8, _clSeen@PAGEOFF]
Lloh553:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh554:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Ltmp212:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp213:
; %bb.4:
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp214:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp215:
; %bb.5:
	cbz	x0, LBB28_39
; %bb.6:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_retain
	mov	x23, x0
Lloh557:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh558:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
Ltmp216:
	add	x2, sp, #32
	add	x3, sp, #208
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp217:
; %bb.7:
	mov	x22, x0
	cbz	x0, LBB28_19
; %bb.8:
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.575@PAGE
Lloh559:
	adrp	x24, l__unnamed_cfstring_.573@PAGE
Lloh560:
	add	x24, x24, l__unnamed_cfstring_.573@PAGEOFF
Lloh561:
	adrp	x25, l__unnamed_cfstring_.578@PAGE
Lloh562:
	add	x25, x25, l__unnamed_cfstring_.578@PAGEOFF
LBB28_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_10 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x28, _OBJC_SELECTOR_REFERENCES_.575@PAGEOFF]
LBB28_10:                               ;   Parent Loop BB28_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB28_12
; %bb.11:                               ;   in Loop: Header=BB28_10 Depth=2
Ltmp219:
	mov	x0, x23
	bl	_objc_enumerationMutation
Ltmp220:
LBB28_12:                               ;   in Loop: Header=BB28_10 Depth=2
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x20, lsl #3]
Ltmp221:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp222:
; %bb.13:                               ;   in Loop: Header=BB28_10 Depth=2
	tbnz	w0, #0, LBB28_38
; %bb.14:                               ;   in Loop: Header=BB28_10 Depth=2
Ltmp223:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp224:
; %bb.15:                               ;   in Loop: Header=BB28_10 Depth=2
	tbnz	w0, #0, LBB28_38
; %bb.16:                               ;   in Loop: Header=BB28_10 Depth=2
	add	x20, x20, #1
	subs	x22, x22, #1
	b.ne	LBB28_10
; %bb.17:                               ;   in Loop: Header=BB28_9 Depth=1
Ltmp226:
	add	x2, sp, #32
	add	x3, sp, #208
	mov	x0, x23
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp227:
; %bb.18:                               ;   in Loop: Header=BB28_9 Depth=1
	mov	x22, x0
	cbnz	x0, LBB28_9
LBB28_19:
Ltmp231:
	mov	x0, x23
	bl	_objc_release
Ltmp232:
; %bb.20:
Ltmp233:
Lloh563:
	adrp	x0, l_.str.187@PAGE
Lloh564:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh565:
	adrp	x1, l_.str.579@PAGE
Lloh566:
	add	x1, x1, l_.str.579@PAGEOFF
	bl	_rl_pref_bool
Ltmp234:
; %bb.21:
	cbz	w0, LBB28_37
; %bb.22:
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
Ltmp235:
Lloh567:
	adrp	x0, l__unnamed_nsarray_.633@PAGE
Lloh568:
	add	x0, x0, l__unnamed_nsarray_.633@PAGEOFF
	add	x2, sp, #144
	sub	x3, x29, #224
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp236:
; %bb.23:
	mov	x24, x0
	cbz	x0, LBB28_35
; %bb.24:
	ldr	x8, [sp, #160]
	ldr	x25, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.635@PAGE
LBB28_25:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_26 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	ldr	x28, [x9, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
LBB28_26:                               ;   Parent Loop BB28_25 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB28_28
; %bb.27:                               ;   in Loop: Header=BB28_26 Depth=2
Ltmp237:
Lloh569:
	adrp	x0, l__unnamed_nsarray_.633@PAGE
Lloh570:
	add	x0, x0, l__unnamed_nsarray_.633@PAGEOFF
	bl	_objc_enumerationMutation
Ltmp238:
LBB28_28:                               ;   in Loop: Header=BB28_26 Depth=2
	ldr	x8, [sp, #152]
	ldr	x27, [x8, x20, lsl #3]
Ltmp239:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp240:
; %bb.29:                               ;   in Loop: Header=BB28_26 Depth=2
Ltmp241:
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x22
	bl	_objc_msgSend
Ltmp242:
; %bb.30:                               ;   in Loop: Header=BB28_26 Depth=2
Ltmp244:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp245:
; %bb.31:                               ;   in Loop: Header=BB28_26 Depth=2
	cbnz	w21, LBB28_43
; %bb.32:                               ;   in Loop: Header=BB28_26 Depth=2
	add	x20, x20, #1
	subs	x24, x24, #1
	b.ne	LBB28_26
; %bb.33:                               ;   in Loop: Header=BB28_25 Depth=1
Ltmp246:
	add	x2, sp, #144
	sub	x3, x29, #224
Lloh571:
	adrp	x0, l__unnamed_nsarray_.633@PAGE
Lloh572:
	add	x0, x0, l__unnamed_nsarray_.633@PAGEOFF
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp247:
; %bb.34:                               ;   in Loop: Header=BB28_25 Depth=1
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.635@PAGE
	cbnz	x0, LBB28_25
LBB28_35:
Ltmp259:
	mov	x0, x23
	bl	_objc_release
Ltmp260:
; %bb.36:
Ltmp261:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp262:
LBB28_37:
Lloh573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.683@PAGE
Lloh574:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.683@PAGEOFF]
Ltmp263:
Lloh575:
	adrp	x3, ___block_literal_global.697@PAGE
Lloh576:
	add	x3, x3, ___block_literal_global.697@PAGEOFF
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_clFetch
Ltmp264:
	b	LBB28_39
LBB28_38:
Ltmp229:
	mov	x0, x23
	bl	_objc_release
Ltmp230:
LBB28_39:
Ltmp273:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp274:
LBB28_40:
Ltmp275:
	mov	x0, x19
	bl	_objc_release
Ltmp276:
LBB28_41:
	ldur	x8, [x29, #-96]
Lloh577:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh578:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh579:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_48
; %bb.42:
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB28_43:
Ltmp249:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp250:
; %bb.44:
	mov	x21, x0
Lloh580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh581:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	add	x8, sp, #104
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #104]
Lloh582:
	adrp	x9, lCPI28_0@PAGE
Lloh583:
	ldr	d0, [x9, lCPI28_0@PAGEOFF]
	str	d0, [sp, #112]
	add	x8, x8, #16
	adrp	x16, ___clTakeImage_block_invoke@PAGE
	add	x16, x16, ___clTakeImage_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh584:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGE
Lloh585:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v16?08l"@PAGEOFF
	stp	x16, x8, [sp, #120]
	str	x27, [sp, #136]
Ltmp251:
	add	x3, sp, #104
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x21
	bl	_clFetch
Ltmp252:
; %bb.45:
Ltmp253:
	mov	x0, x21
	bl	_objc_release
Ltmp254:
; %bb.46:
Ltmp255:
	mov	x0, x23
	bl	_objc_release
Ltmp256:
; %bb.47:
Ltmp257:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp258:
	b	LBB28_39
LBB28_48:
	bl	___stack_chk_fail
LBB28_49:
Ltmp248:
	b	LBB28_57
LBB28_50:
Ltmp228:
	b	LBB28_57
LBB28_51:
Ltmp218:
	b	LBB28_57
LBB28_52:
Ltmp211:
	b	LBB28_57
LBB28_53:
Ltmp208:
	b	LBB28_57
LBB28_54:
Ltmp265:
	b	LBB28_57
LBB28_55:
Ltmp243:
	b	LBB28_57
LBB28_56:
Ltmp225:
LBB28_57:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_64
; %bb.58:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp266:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp267:
; %bb.59:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp268:
	str	x0, [sp]
Lloh586:
	adrp	x0, l__unnamed_cfstring_.582@PAGE
Lloh587:
	add	x0, x0, l__unnamed_cfstring_.582@PAGEOFF
	bl	_rl_log
Ltmp269:
; %bb.60:
Ltmp271:
	mov	x0, x19
	bl	_objc_release
Ltmp272:
; %bb.61:
	bl	_objc_end_catch
	b	LBB28_41
LBB28_62:
Ltmp270:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB28_64
LBB28_63:
Ltmp277:
	mov	x19, x0
LBB28_64:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpAdrp	Lloh547, Lloh549
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpLdrGotLdr	Lloh544, Lloh545, Lloh546
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpLdr	Lloh557, Lloh558
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdd	Lloh559, Lloh560
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpLdrGotLdr	Lloh577, Lloh578, Lloh579
	.loh AdrpAdd	Lloh584, Lloh585
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdd	Lloh586, Lloh587
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp206-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp208-Lfunc_begin6           ;     jumps to Ltmp208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp209-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp211-Lfunc_begin6           ;     jumps to Ltmp211
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp212-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp215-Ltmp212                ;   Call between Ltmp212 and Ltmp215
	.uleb128 Ltmp265-Lfunc_begin6           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp215-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp216-Ltmp215                ;   Call between Ltmp215 and Ltmp216
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp216-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp217-Ltmp216                ;   Call between Ltmp216 and Ltmp217
	.uleb128 Ltmp218-Lfunc_begin6           ;     jumps to Ltmp218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp219-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp224-Ltmp219                ;   Call between Ltmp219 and Ltmp224
	.uleb128 Ltmp225-Lfunc_begin6           ;     jumps to Ltmp225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp226-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp227-Ltmp226                ;   Call between Ltmp226 and Ltmp227
	.uleb128 Ltmp228-Lfunc_begin6           ;     jumps to Ltmp228
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp231-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp232-Ltmp231                ;   Call between Ltmp231 and Ltmp232
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp233-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp234-Ltmp233                ;   Call between Ltmp233 and Ltmp234
	.uleb128 Ltmp265-Lfunc_begin6           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp235-Ltmp234                ;   Call between Ltmp234 and Ltmp235
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp235-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp236-Ltmp235                ;   Call between Ltmp235 and Ltmp236
	.uleb128 Ltmp265-Lfunc_begin6           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp237-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp242-Ltmp237                ;   Call between Ltmp237 and Ltmp242
	.uleb128 Ltmp243-Lfunc_begin6           ;     jumps to Ltmp243
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp244-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp245-Ltmp244                ;   Call between Ltmp244 and Ltmp245
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp247-Ltmp246                ;   Call between Ltmp246 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin6           ;     jumps to Ltmp248
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp259-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Ltmp262-Ltmp259                ;   Call between Ltmp259 and Ltmp262
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin6           ; >> Call Site 16 <<
	.uleb128 Ltmp264-Ltmp263                ;   Call between Ltmp263 and Ltmp264
	.uleb128 Ltmp265-Lfunc_begin6           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp229-Lfunc_begin6           ; >> Call Site 17 <<
	.uleb128 Ltmp276-Ltmp229                ;   Call between Ltmp229 and Ltmp276
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin6           ; >> Call Site 18 <<
	.uleb128 Ltmp252-Ltmp249                ;   Call between Ltmp249 and Ltmp252
	.uleb128 Ltmp265-Lfunc_begin6           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp253-Lfunc_begin6           ; >> Call Site 19 <<
	.uleb128 Ltmp258-Ltmp253                ;   Call between Ltmp253 and Ltmp258
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp258-Lfunc_begin6           ; >> Call Site 20 <<
	.uleb128 Ltmp266-Ltmp258                ;   Call between Ltmp258 and Ltmp266
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin6           ; >> Call Site 21 <<
	.uleb128 Ltmp267-Ltmp266                ;   Call between Ltmp266 and Ltmp267
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin6           ; >> Call Site 22 <<
	.uleb128 Ltmp268-Ltmp267                ;   Call between Ltmp267 and Ltmp268
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp268-Lfunc_begin6           ; >> Call Site 23 <<
	.uleb128 Ltmp269-Ltmp268                ;   Call between Ltmp268 and Ltmp269
	.uleb128 Ltmp270-Lfunc_begin6           ;     jumps to Ltmp270
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp271-Lfunc_begin6           ; >> Call Site 24 <<
	.uleb128 Ltmp272-Ltmp271                ;   Call between Ltmp271 and Ltmp272
	.uleb128 Ltmp277-Lfunc_begin6           ;     jumps to Ltmp277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin6           ; >> Call Site 25 <<
	.uleb128 Lfunc_end6-Ltmp272             ;   Call between Ltmp272 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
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
Ltmp559:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp559
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLookAgain
lCPI29_0:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI29_1:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLookAgain:                           ; @clLookAgain
	.cfi_startproc
; %bb.0:
	cmp	w1, #2
	b.gt	LBB29_2
; %bb.1:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x1
	mov	x20, x0
Lloh588:
	adrp	x8, _clLookAgain.after@PAGE
Lloh589:
	add	x8, x8, _clLookAgain.after@PAGEOFF
	ldr	d0, [x8, w1, sxtw #3]
Lloh590:
	adrp	x8, lCPI29_0@PAGE
Lloh591:
	ldr	d1, [x8, lCPI29_0@PAGEOFF]
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x21, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh592:
	adrp	x9, lCPI29_1@PAGE
Lloh593:
	ldr	d0, [x9, lCPI29_1@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
Lloh594:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh595:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___clLookAgain_block_invoke@PAGE
	add	x16, x16, ___clLookAgain_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #16]
	str	x20, [sp, #32]
	str	w19, [sp, #40]
	mov	x0, sp
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_dispatch_after
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
LBB29_2:
	ret
	.loh AdrpAdd	Lloh594, Lloh595
	.loh AdrpAdrp	Lloh592, Lloh594
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpAdd	Lloh588, Lloh589
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_09f4a972_block_invoke_2
____logosLocalCtor_09f4a972_block_invoke_2: ; @___logosLocalCtor_09f4a972_block_invoke_2
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Ltmp278:
	bl	_clShow
Ltmp279:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB30_2:
Ltmp280:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp281:
	str	x0, [sp]
Lloh596:
	adrp	x0, l__unnamed_cfstring_.99@PAGE
Lloh597:
	add	x0, x0, l__unnamed_cfstring_.99@PAGEOFF
	bl	_rl_log
Ltmp282:
; %bb.4:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp560
	brk	#0xc471
Ltmp560:
	b	_objc_end_catch
LBB30_5:
Ltmp283:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh596, Lloh597
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp278-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp279-Ltmp278                ;   Call between Ltmp278 and Ltmp279
	.uleb128 Ltmp280-Lfunc_begin7           ;     jumps to Ltmp280
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp279-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp281-Ltmp279                ;   Call between Ltmp279 and Ltmp281
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp283-Lfunc_begin7           ;     jumps to Ltmp283
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp282-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Lfunc_end7-Ltmp282             ;   Call between Ltmp282 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp561:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp561
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_09f4a972_block_invoke_3
____logosLocalCtor_09f4a972_block_invoke_3: ; @___logosLocalCtor_09f4a972_block_invoke_3
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
Lloh598:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGE
Lloh599:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.440@PAGEOFF]
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.442@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.442@PAGEOFF]
Ltmp284:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp285:
; %bb.1:
	mov	x19, x0
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.444@PAGE
Lloh603:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.444@PAGEOFF]
Ltmp286:
	bl	_objc_msgSend
Ltmp287:
; %bb.2:
	adrp	x8, _clSeen@PAGE
	str	x0, [x8, _clSeen@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
LBB31_3:
	bl	_clPlaceSwipe
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp562
	brk	#0xc471
Ltmp562:
	b	_clPlaceStrip
LBB31_4:
Ltmp288:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB31_3
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdrp	Lloh598, Lloh600
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh602, Lloh603
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp284-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp287-Ltmp284                ;   Call between Ltmp284 and Ltmp287
	.uleb128 Ltmp288-Lfunc_begin8           ;     jumps to Ltmp288
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp287-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp287             ;   Call between Ltmp287 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp563:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp563
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clPlaceSwipe
_clPlaceSwipe:                          ; @clPlaceSwipe
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #688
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
Lloh604:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh605:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh606:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Ltmp289:
Lloh607:
	adrp	x0, l_.str.187@PAGE
Lloh608:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh609:
	adrp	x1, l_.str.699@PAGE
Lloh610:
	add	x1, x1, l_.str.699@PAGEOFF
	bl	_rl_pref_choice
Ltmp290:
; %bb.1:
	cbz	w0, LBB32_13
; %bb.2:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
Lloh611:
	adrp	x8, _clSwipes@PAGE
Lloh612:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh614:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
Ltmp291:
	add	x2, sp, #224
	sub	x3, x29, #224
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp292:
; %bb.3:
	mov	x21, x0
	cbz	x0, LBB32_12
; %bb.4:
	ldr	x8, [sp, #240]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.701@PAGE
LBB32_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_6 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.701@PAGEOFF]
LBB32_6:                                ;   Parent Loop BB32_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB32_8
; %bb.7:                                ;   in Loop: Header=BB32_6 Depth=2
Ltmp294:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp295:
LBB32_8:                                ;   in Loop: Header=BB32_6 Depth=2
	ldr	x8, [sp, #232]
	ldr	x0, [x8, x25, lsl #3]
Ltmp296:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp297:
; %bb.9:                                ;   in Loop: Header=BB32_6 Depth=2
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB32_6
; %bb.10:                               ;   in Loop: Header=BB32_5 Depth=1
Ltmp299:
	add	x2, sp, #224
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp300:
; %bb.11:                               ;   in Loop: Header=BB32_5 Depth=1
	mov	x21, x0
	cbnz	x0, LBB32_5
LBB32_12:
Ltmp302:
	mov	x0, x19
	bl	_objc_release
Ltmp303:
	b	LBB32_64
LBB32_13:
Lloh615:
	adrp	x8, _clPanel@PAGE
Lloh616:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbnz	x8, LBB32_17
; %bb.14:
Ltmp304:
	bl	_clShow
Ltmp305:
; %bb.15:
Lloh617:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh618:
	adrp	x8, _clWindow@PAGE
Lloh619:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh621:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp306:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp307:
; %bb.16:
Lloh622:
	adrp	x8, _clPanel@PAGE
Lloh623:
	ldr	x8, [x8, _clPanel@PAGEOFF]
	cbz	x8, LBB32_66
LBB32_17:
Lloh624:
	adrp	x8, _clSwipes@PAGE
Lloh625:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	cbz	x0, LBB32_19
; %bb.18:
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh627:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
	b	LBB32_51
LBB32_19:
Lloh628:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGE
Lloh629:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.566@PAGEOFF]
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.568@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.568@PAGEOFF]
Ltmp308:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp309:
; %bb.20:
	adrp	x9, _clSwipes@PAGE
	ldr	x8, [x9, _clSwipes@PAGEOFF]
	str	x0, [x9, _clSwipes@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp310:
Lloh632:
	adrp	x0, l_.str.705@PAGE
Lloh633:
	add	x0, x0, l_.str.705@PAGEOFF
	bl	_rl_getClass
Ltmp311:
; %bb.21:
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.707@PAGE
Lloh635:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.707@PAGEOFF]
Ltmp312:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp313:
; %bb.22:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
Lloh636:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh637:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp315:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp316:
; %bb.23:
	mov	x20, x0
Lloh640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh641:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
Ltmp317:
	add	x2, sp, #160
	add	x3, sp, #416
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp318:
; %bb.24:
	str	x19, [sp, #16]                  ; 8-byte Folded Spill
	cbz	x0, LBB32_48
; %bb.25:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	stp	x20, x8, [sp, #24]              ; 16-byte Folded Spill
LBB32_26:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_27 Depth 2
                                        ;       Child Loop BB32_30 Depth 3
	mov	x19, #0                         ; =0x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
LBB32_27:                               ;   Parent Loop BB32_26 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB32_30 Depth 3
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB32_29
; %bb.28:                               ;   in Loop: Header=BB32_27 Depth=2
Ltmp320:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp321:
LBB32_29:                               ;   in Loop: Header=BB32_27 Depth=2
	mov	w23, #0                         ; =0x0
	ldr	x8, [sp, #168]
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	ldr	x9, [x8, x19, lsl #3]
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.708@PAGE
Lloh643:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.708@PAGEOFF]
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh645:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
Lloh646:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh647:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh649:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.710@PAGE
Lloh651:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.710@PAGEOFF]
Lloh652:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.715@PAGE
Lloh653:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.715@PAGEOFF]
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh655:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.727@PAGE
Lloh657:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.727@PAGEOFF]
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.701@PAGE
Lloh659:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.701@PAGEOFF]
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.729@PAGE
Lloh661:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
LBB32_30:                               ;   Parent Loop BB32_26 Depth=1
                                        ;     Parent Loop BB32_27 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Lloh662:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh663:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
Ltmp323:
	bl	_objc_alloc
Ltmp324:
; %bb.31:                               ;   in Loop: Header=BB32_30 Depth=3
Lloh664:
	adrp	x8, _clPanel@PAGE
Lloh665:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp325:
	ldp	x1, x3, [sp, #80]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp326:
; %bb.32:                               ;   in Loop: Header=BB32_30 Depth=3
	mov	x21, x0
	cmp	w23, #2
	mov	w8, #1                          ; =0x1
	cinc	x8, x8, eq
	cmp	w23, #1
	mov	w9, #8                          ; =0x8
	csel	x8, x9, x8, eq
	cmp	w23, #0
	mov	w9, #4                          ; =0x4
	csel	x2, x9, x8, eq
Ltmp327:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp328:
; %bb.33:                               ;   in Loop: Header=BB32_30 Depth=3
Lloh666:
	adrp	x8, _clPanel@PAGE
Lloh667:
	ldr	x2, [x8, _clPanel@PAGEOFF]
Ltmp329:
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
Ltmp330:
; %bb.34:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp331:
	mov	x0, x21
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp332:
; %bb.35:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp333:
	mov	x0, x21
	mov	x1, x26
Lloh668:
	adrp	x2, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh669:
	add	x2, x2, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh670:
	adrp	x3, l__unnamed_cfstring_.713@PAGE
Lloh671:
	add	x3, x3, l__unnamed_cfstring_.713@PAGEOFF
	bl	_objc_msgSend
Ltmp334:
; %bb.36:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp335:
	mov	x0, x21
	mov	x1, x26
Lloh672:
	adrp	x2, l__unnamed_nsconstantdoublenumber_.717@PAGE
Lloh673:
	add	x2, x2, l__unnamed_nsconstantdoublenumber_.717@PAGEOFF
Lloh674:
	adrp	x3, l__unnamed_cfstring_.720@PAGE
Lloh675:
	add	x3, x3, l__unnamed_cfstring_.720@PAGEOFF
	bl	_objc_msgSend
Ltmp336:
; %bb.37:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp337:
	mov	x0, x21
	mov	x1, x26
Lloh676:
	adrp	x2, l__unnamed_nsconstantdoublenumber_.722@PAGE
Lloh677:
	add	x2, x2, l__unnamed_nsconstantdoublenumber_.722@PAGEOFF
Lloh678:
	adrp	x3, l__unnamed_cfstring_.725@PAGE
Lloh679:
	add	x3, x3, l__unnamed_cfstring_.725@PAGEOFF
	bl	_objc_msgSend
Ltmp338:
; %bb.38:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp339:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.39:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp341:
	mov	x22, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, x21
	mov	x3, x22
	bl	_objc_msgSend
Ltmp342:
; %bb.40:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp343:
	mov	x0, x22
	bl	_objc_release
Ltmp344:
; %bb.41:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp345:
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	bl	_rl_when_app_gone
Ltmp346:
; %bb.42:                               ;   in Loop: Header=BB32_30 Depth=3
Lloh680:
	adrp	x8, _clSwipes@PAGE
Lloh681:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Ltmp347:
	mov	x1, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp348:
; %bb.43:                               ;   in Loop: Header=BB32_30 Depth=3
Ltmp350:
	mov	x0, x21
	bl	_objc_release
Ltmp351:
; %bb.44:                               ;   in Loop: Header=BB32_30 Depth=3
	add	w23, w23, #1
	cmp	w23, #4
	b.ne	LBB32_30
; %bb.45:                               ;   in Loop: Header=BB32_27 Depth=2
	ldp	x0, x19, [sp, #40]              ; 16-byte Folded Reload
	add	x19, x19, #1
	cmp	x19, x0
	ldr	x20, [sp, #24]                  ; 8-byte Folded Reload
	b.ne	LBB32_27
; %bb.46:                               ;   in Loop: Header=BB32_26 Depth=1
Ltmp352:
	add	x2, sp, #160
	add	x3, sp, #416
	mov	x0, x20
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp353:
; %bb.47:                               ;   in Loop: Header=BB32_26 Depth=1
	cbnz	x0, LBB32_26
LBB32_48:
Ltmp355:
	mov	x0, x20
	bl	_objc_release
Ltmp356:
; %bb.49:
Ltmp357:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp358:
; %bb.50:
Lloh682:
	adrp	x8, _clSwipes@PAGE
Lloh683:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
	ldr	x20, [sp, #16]                  ; 8-byte Folded Reload
LBB32_51:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	bl	_objc_retain
	mov	x19, x0
Ltmp359:
	add	x2, sp, #96
	add	x3, sp, #288
	mov	x25, x20
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp360:
; %bb.52:
	mov	x20, x0
	cbz	x0, LBB32_61
; %bb.53:
	ldr	x8, [sp, #112]
	ldr	x22, [x8]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.701@PAGE
LBB32_54:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_55 Depth 2
	mov	x24, #0                         ; =0x0
	ldr	x21, [x23, _OBJC_SELECTOR_REFERENCES_.701@PAGEOFF]
LBB32_55:                               ;   Parent Loop BB32_54 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB32_57
; %bb.56:                               ;   in Loop: Header=BB32_55 Depth=2
Ltmp362:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp363:
LBB32_57:                               ;   in Loop: Header=BB32_55 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x24, lsl #3]
Ltmp364:
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp365:
; %bb.58:                               ;   in Loop: Header=BB32_55 Depth=2
	add	x24, x24, #1
	subs	x20, x20, #1
	b.ne	LBB32_55
; %bb.59:                               ;   in Loop: Header=BB32_54 Depth=1
Ltmp367:
	add	x2, sp, #96
	add	x3, sp, #288
	mov	x0, x19
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp368:
; %bb.60:                               ;   in Loop: Header=BB32_54 Depth=1
	mov	x20, x0
	cbnz	x0, LBB32_54
LBB32_61:
Ltmp370:
	mov	x0, x19
	bl	_objc_release
Ltmp371:
; %bb.62:
Lloh684:
	adrp	x8, _clSwipes@PAGE
Lloh685:
	ldr	x0, [x8, _clSwipes@PAGEOFF]
Lloh686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh687:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp372:
	bl	_objc_msgSend
Ltmp373:
; %bb.63:
	lsr	x8, x0, #2
Ltmp374:
	str	x8, [sp]
Lloh688:
	adrp	x0, l__unnamed_cfstring_.732@PAGE
Lloh689:
	add	x0, x0, l__unnamed_cfstring_.732@PAGEOFF
	bl	_rl_log
Ltmp375:
LBB32_64:
	ldur	x8, [x29, #-96]
Lloh690:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh691:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh692:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB32_67
; %bb.65:
	add	sp, sp, #688
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB32_66:
Ltmp376:
Lloh693:
	adrp	x0, l__unnamed_cfstring_.704@PAGE
Lloh694:
	add	x0, x0, l__unnamed_cfstring_.704@PAGEOFF
	bl	_rl_log
Ltmp377:
	b	LBB32_64
LBB32_67:
	bl	___stack_chk_fail
LBB32_68:
Ltmp319:
	b	LBB32_80
LBB32_69:
Ltmp314:
	b	LBB32_80
LBB32_70:
Ltmp361:
	b	LBB32_80
LBB32_71:
Ltmp293:
	b	LBB32_80
LBB32_72:
Ltmp354:
	b	LBB32_80
LBB32_73:
Ltmp378:
	b	LBB32_80
LBB32_74:
Ltmp369:
	b	LBB32_80
LBB32_75:
Ltmp301:
	b	LBB32_80
LBB32_76:
Ltmp322:
	b	LBB32_80
LBB32_77:
Ltmp366:
	b	LBB32_80
LBB32_78:
Ltmp298:
	b	LBB32_80
LBB32_79:
Ltmp349:
LBB32_80:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_87
; %bb.81:
	mov	x0, x19
	bl	_objc_begin_catch
Ltmp379:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp380:
; %bb.82:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp381:
	str	x0, [sp]
Lloh695:
	adrp	x0, l__unnamed_cfstring_.96@PAGE
Lloh696:
	add	x0, x0, l__unnamed_cfstring_.96@PAGEOFF
	bl	_rl_log
Ltmp382:
; %bb.83:
Ltmp384:
	mov	x0, x19
	bl	_objc_release
Ltmp385:
; %bb.84:
	bl	_objc_end_catch
	b	LBB32_64
LBB32_85:
Ltmp383:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB32_87
LBB32_86:
Ltmp386:
	mov	x19, x0
LBB32_87:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdrGotLdr	Lloh604, Lloh605, Lloh606
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpAdrp	Lloh618, Lloh620
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpAdrp	Lloh617, Lloh618
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpAdrp	Lloh628, Lloh630
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpAdd	Lloh632, Lloh633
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpAdrp	Lloh636, Lloh638
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpAdrp	Lloh658, Lloh660
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpAdrp	Lloh656, Lloh658
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpAdrp	Lloh654, Lloh656
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpAdrp	Lloh652, Lloh654
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpAdrp	Lloh650, Lloh652
	.loh AdrpLdr	Lloh650, Lloh651
	.loh AdrpAdrp	Lloh648, Lloh650
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpAdrp	Lloh642, Lloh644
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpLdr	Lloh666, Lloh667
	.loh AdrpAdd	Lloh670, Lloh671
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpLdrGotLdr	Lloh690, Lloh691, Lloh692
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdd	Lloh695, Lloh696
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp289-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp290-Ltmp289                ;   Call between Ltmp289 and Ltmp290
	.uleb128 Ltmp378-Lfunc_begin9           ;     jumps to Ltmp378
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp290-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp291-Ltmp290                ;   Call between Ltmp290 and Ltmp291
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp291-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp293-Lfunc_begin9           ;     jumps to Ltmp293
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp294-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp297-Ltmp294                ;   Call between Ltmp294 and Ltmp297
	.uleb128 Ltmp298-Lfunc_begin9           ;     jumps to Ltmp298
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp299-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp300-Ltmp299                ;   Call between Ltmp299 and Ltmp300
	.uleb128 Ltmp301-Lfunc_begin9           ;     jumps to Ltmp301
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp302-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp303-Ltmp302                ;   Call between Ltmp302 and Ltmp303
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp304-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp309-Ltmp304                ;   Call between Ltmp304 and Ltmp309
	.uleb128 Ltmp378-Lfunc_begin9           ;     jumps to Ltmp378
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp309-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp310-Ltmp309                ;   Call between Ltmp309 and Ltmp310
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp310-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp313-Ltmp310                ;   Call between Ltmp310 and Ltmp313
	.uleb128 Ltmp314-Lfunc_begin9           ;     jumps to Ltmp314
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp315-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp318-Ltmp315                ;   Call between Ltmp315 and Ltmp318
	.uleb128 Ltmp319-Lfunc_begin9           ;     jumps to Ltmp319
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp320-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp321-Ltmp320                ;   Call between Ltmp320 and Ltmp321
	.uleb128 Ltmp322-Lfunc_begin9           ;     jumps to Ltmp322
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp323-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp342-Ltmp323                ;   Call between Ltmp323 and Ltmp342
	.uleb128 Ltmp349-Lfunc_begin9           ;     jumps to Ltmp349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp345-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp348-Ltmp345                ;   Call between Ltmp345 and Ltmp348
	.uleb128 Ltmp349-Lfunc_begin9           ;     jumps to Ltmp349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp350-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp352-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp353-Ltmp352                ;   Call between Ltmp352 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin9           ;     jumps to Ltmp354
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp358-Ltmp355                ;   Call between Ltmp355 and Ltmp358
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.uleb128 Ltmp361-Lfunc_begin9           ;     jumps to Ltmp361
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp362-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp365-Ltmp362                ;   Call between Ltmp362 and Ltmp365
	.uleb128 Ltmp366-Lfunc_begin9           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp367-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp368-Ltmp367                ;   Call between Ltmp367 and Ltmp368
	.uleb128 Ltmp369-Lfunc_begin9           ;     jumps to Ltmp369
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp370-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp371-Ltmp370                ;   Call between Ltmp370 and Ltmp371
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp377-Ltmp372                ;   Call between Ltmp372 and Ltmp377
	.uleb128 Ltmp378-Lfunc_begin9           ;     jumps to Ltmp378
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp377-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp379-Ltmp377                ;   Call between Ltmp377 and Ltmp379
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp379-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Ltmp380-Ltmp379                ;   Call between Ltmp379 and Ltmp380
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp380-Lfunc_begin9           ; >> Call Site 26 <<
	.uleb128 Ltmp381-Ltmp380                ;   Call between Ltmp380 and Ltmp381
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin9           ; >> Call Site 27 <<
	.uleb128 Ltmp382-Ltmp381                ;   Call between Ltmp381 and Ltmp382
	.uleb128 Ltmp383-Lfunc_begin9           ;     jumps to Ltmp383
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp384-Lfunc_begin9           ; >> Call Site 28 <<
	.uleb128 Ltmp385-Ltmp384                ;   Call between Ltmp384 and Ltmp385
	.uleb128 Ltmp386-Lfunc_begin9           ;     jumps to Ltmp386
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp385-Lfunc_begin9           ; >> Call Site 29 <<
	.uleb128 Lfunc_end9-Ltmp385             ;   Call between Ltmp385 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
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
Ltmp564:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp564
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlaceStrip
lCPI33_0:
	.quad	0x4091300000000000              ; double 1100
lCPI33_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI33_2:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clPlaceStrip:                          ; @clPlaceStrip
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
Ltmp387:
Lloh697:
	adrp	x0, l_.str.187@PAGE
Lloh698:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh699:
	adrp	x1, l_.str.699@PAGE
Lloh700:
	add	x1, x1, l_.str.699@PAGEOFF
	bl	_rl_pref_choice
Ltmp388:
; %bb.1:
	sub	w21, w0, #1
	cmp	w21, #1
	b.hi	LBB33_26
; %bb.2:
Ltmp390:
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp391:
; %bb.3:
	mov	x19, x0
	cbz	x0, LBB33_26
; %bb.4:
	adrp	x23, _clPanel@PAGE
	ldr	x8, [x23, _clPanel@PAGEOFF]
	cbnz	x8, LBB33_7
; %bb.5:
Ltmp392:
	bl	_clShow
Ltmp393:
; %bb.6:
Lloh701:
	adrp	x8, _clOpen@PAGE
	strb	wzr, [x8, _clOpen@PAGEOFF]
Lloh702:
	adrp	x8, _clWindow@PAGE
Lloh703:
	ldr	x0, [x8, _clWindow@PAGEOFF]
Lloh704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp394:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp395:
LBB33_7:
Lloh706:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh707:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp396:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp397:
; %bb.8:
	mov	x20, x0
Lloh708:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh709:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp398:
	bl	_objc_msgSend
Ltmp399:
; %bb.9:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x20
	bl	_objc_release
	adrp	x22, _clStrip@PAGE
	ldr	x8, [x22, _clStrip@PAGEOFF]
	cbnz	x8, LBB33_22
; %bb.10:
Lloh710:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.464@PAGE
Lloh711:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.464@PAGEOFF]
Ltmp401:
	bl	_objc_alloc
Ltmp402:
; %bb.11:
Lloh712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.466@PAGE
Lloh713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.466@PAGEOFF]
Ltmp403:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp404:
; %bb.12:
	ldr	x8, [x22, _clStrip@PAGEOFF]
	str	x0, [x22, _clStrip@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh714:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.468@PAGE
Lloh715:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.468@PAGEOFF]
Ltmp405:
Lloh716:
	adrp	x8, lCPI33_0@PAGE
Lloh717:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	bl	_objc_msgSend
Ltmp406:
; %bb.13:
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh718:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.470@PAGE
Lloh719:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.470@PAGEOFF]
Ltmp407:
	mov	w2, #19527                      ; =0x4c47
	movk	w2, #67, lsl #16
	bl	_objc_msgSend
Ltmp408:
; %bb.14:
Lloh720:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh721:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh722:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh723:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp409:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp410:
; %bb.15:
	mov	x20, x0
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh724:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh725:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp411:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp412:
; %bb.16:
	mov	x0, x20
	bl	_objc_release
Lloh726:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh727:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
Ltmp413:
	bl	_objc_alloc
Ltmp414:
; %bb.17:
	ldr	x2, [x23, _clPanel@PAGEOFF]
Lloh728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.733@PAGE
Lloh729:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.733@PAGEOFF]
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp415:
	bl	_objc_msgSend
Ltmp416:
; %bb.18:
	mov	x20, x0
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh733:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
Ltmp417:
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
Ltmp418:
; %bb.19:
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh734:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh735:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp419:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp420:
; %bb.20:
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh736:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh737:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp421:
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp422:
; %bb.21:
	mov	x0, x20
	bl	_objc_release
LBB33_22:
Ltmp424:
	bl	_clOrientation
Ltmp425:
; %bb.23:
	fmov	d0, #-14.00000000
	fadd	d0, d9, d0
	cmp	w21, #0
	movi.2d	v1, #0000000000000000
	fcsel	d0, d0, d1, eq
Lloh738:
	adrp	x8, lCPI33_1@PAGE
Lloh739:
	ldr	d1, [x8, lCPI33_1@PAGEOFF]
	fmul	d1, d8, d1
	frinta	d1, d1
Lloh740:
	adrp	x8, lCPI33_2@PAGE
Lloh741:
	ldr	d2, [x8, lCPI33_2@PAGEOFF]
	fmul	d2, d8, d2
	frinta	d3, d2
Ltmp426:
	fmov	d2, #14.00000000
	mov.16b	v4, v9
	mov.16b	v5, v8
	bl	_clFixed
Ltmp427:
; %bb.24:
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh743:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
Ltmp428:
	bl	_objc_msgSend
Ltmp429:
; %bb.25:
	ldr	x0, [x22, _clStrip@PAGEOFF]
Lloh744:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh745:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp430:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp431:
	b	LBB33_28
LBB33_26:
Lloh746:
	adrp	x8, _clStrip@PAGE
Lloh747:
	ldr	x0, [x8, _clStrip@PAGEOFF]
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp433:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp434:
; %bb.27:
	mov	x19, #0                         ; =0x0
LBB33_28:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp565
	brk	#0xc471
Ltmp565:
	b	_objc_release
LBB33_29:
Ltmp423:
	b	LBB33_34
LBB33_30:
Ltmp400:
	b	LBB33_34
LBB33_31:
Ltmp389:
	b	LBB33_34
LBB33_32:
Ltmp435:
	b	LBB33_34
LBB33_33:
Ltmp432:
LBB33_34:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_38
; %bb.35:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp436:
	str	x0, [sp]
Lloh750:
	adrp	x0, l__unnamed_cfstring_.736@PAGE
Lloh751:
	add	x0, x0, l__unnamed_cfstring_.736@PAGEOFF
	bl	_rl_log
Ltmp437:
; %bb.36:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp566
	brk	#0xc471
Ltmp566:
	b	_objc_end_catch
LBB33_37:
Ltmp438:
	mov	x19, x0
	bl	_objc_end_catch
LBB33_38:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpAdrp	Lloh702, Lloh704
	.loh AdrpLdr	Lloh702, Lloh703
	.loh AdrpAdrp	Lloh701, Lloh702
	.loh AdrpLdr	Lloh706, Lloh707
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpLdr	Lloh710, Lloh711
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpAdrp	Lloh714, Lloh716
	.loh AdrpLdr	Lloh714, Lloh715
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpLdr	Lloh722, Lloh723
	.loh AdrpAdrp	Lloh720, Lloh722
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpLdr	Lloh724, Lloh725
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpAdrp	Lloh728, Lloh730
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpAdrp	Lloh738, Lloh740
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpAdrp	Lloh746, Lloh748
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpAdd	Lloh750, Lloh751
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp387-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp388-Ltmp387                ;   Call between Ltmp387 and Ltmp388
	.uleb128 Ltmp389-Lfunc_begin10          ;     jumps to Ltmp389
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp390-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp395-Ltmp390                ;   Call between Ltmp390 and Ltmp395
	.uleb128 Ltmp435-Lfunc_begin10          ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp396-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp399-Ltmp396                ;   Call between Ltmp396 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin10          ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp401-Ltmp399                ;   Call between Ltmp399 and Ltmp401
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp404-Ltmp401                ;   Call between Ltmp401 and Ltmp404
	.uleb128 Ltmp432-Lfunc_begin10          ;     jumps to Ltmp432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp404-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp405-Ltmp404                ;   Call between Ltmp404 and Ltmp405
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp405-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp412-Ltmp405                ;   Call between Ltmp405 and Ltmp412
	.uleb128 Ltmp432-Lfunc_begin10          ;     jumps to Ltmp432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp412-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp413-Ltmp412                ;   Call between Ltmp412 and Ltmp413
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp422-Ltmp413                ;   Call between Ltmp413 and Ltmp422
	.uleb128 Ltmp423-Lfunc_begin10          ;     jumps to Ltmp423
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp422-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp424-Ltmp422                ;   Call between Ltmp422 and Ltmp424
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp424-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp431-Ltmp424                ;   Call between Ltmp424 and Ltmp431
	.uleb128 Ltmp432-Lfunc_begin10          ;     jumps to Ltmp432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp433-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp434-Ltmp433                ;   Call between Ltmp433 and Ltmp434
	.uleb128 Ltmp435-Lfunc_begin10          ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp434-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp436-Ltmp434                ;   Call between Ltmp434 and Ltmp436
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp436-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp437-Ltmp436                ;   Call between Ltmp436 and Ltmp437
	.uleb128 Ltmp438-Lfunc_begin10          ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Lfunc_end10-Ltmp437            ;   Call between Ltmp437 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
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
Ltmp567:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp567
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_09f4a972_block_invoke_4
____logosLocalCtor_09f4a972_block_invoke_4: ; @___logosLocalCtor_09f4a972_block_invoke_4
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_clPlaceSwipe
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp568
	brk	#0xc471
Ltmp568:
	b	_clPlaceStrip
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logosLocalInit
__logosLocalInit:                       ; @_logosLocalInit
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh752:
	adrp	x0, l_.str.447@PAGE
Lloh753:
	add	x0, x0, l_.str.447@PAGEOFF
	bl	_rl_getClass
Lloh754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Lloh756:
	adrp	x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh757:
	add	x3, x3, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF
	paciza	x16
	mov	x2, x16
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp569
	brk	#0xc471
Ltmp569:
	b	_MSHookMessageEx
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpAdd	Lloh752, Lloh753
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$
lCPI36_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$: ; @"_logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$"
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh758:
	adrp	x0, l_.str.187@PAGE
Lloh759:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh760:
	adrp	x1, l_.str.737@PAGE
Lloh761:
	add	x1, x1, l_.str.737@PAGEOFF
	bl	_rl_pref_choice
	cmp	w0, #1
	b.lt	LBB36_13
; %bb.1:
Ltmp439:
	mov	x22, x0
	bl	_CFAbsoluteTimeGetCurrent
Ltmp440:
; %bb.2:
	adrp	x25, _clAsked@PAGE
	ldr	d1, [x25, _clAsked@PAGEOFF]
	fsub	d0, d0, d1
	fmov	d1, #5.00000000
	fcmp	d0, d1
	b.pl	LBB36_13
; %bb.3:
Ltmp441:
Lloh762:
	adrp	x0, l_.str.738@PAGE
Lloh763:
	add	x0, x0, l_.str.738@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp442:
; %bb.4:
Ltmp443:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp444:
; %bb.5:
	tbz	w0, #0, LBB36_13
; %bb.6:
Lloh764:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.743@PAGE
Lloh765:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.743@PAGEOFF]
Ltmp445:
Lloh766:
	adrp	x2, l__unnamed_cfstring_.741@PAGE
Lloh767:
	add	x2, x2, l__unnamed_cfstring_.741@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp446:
; %bb.7:
	mov	x23, x0
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Ltmp447:
Lloh770:
	adrp	x2, l__unnamed_cfstring_.746@PAGE
Lloh771:
	add	x2, x2, l__unnamed_cfstring_.746@PAGEOFF
	bl	_objc_msgSend
Ltmp448:
; %bb.8:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB36_13
; %bb.9:
	str	xzr, [x25, _clAsked@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x8, sp, #16
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #16]
Lloh772:
	adrp	x9, lCPI36_0@PAGE
Lloh773:
	ldr	d0, [x9, lCPI36_0@PAGEOFF]
	str	d0, [sp, #24]
	add	x8, x8, #16
	adrp	x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGE
	add	x16, x16, ____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh774:
	adrp	x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGE
Lloh775:
	add	x8, x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #48]
	str	w22, [sp, #56]
	add	x0, sp, #16
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_dispatch_async
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #48]
	bl	_objc_release
	b	LBB36_14
LBB36_10:
Ltmp449:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB36_16
; %bb.11:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Ltmp450:
	str	x0, [sp]
Lloh776:
	adrp	x0, l__unnamed_cfstring_.749@PAGE
Lloh777:
	add	x0, x0, l__unnamed_cfstring_.749@PAGEOFF
	bl	_rl_log
Ltmp451:
; %bb.12:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
LBB36_13:
Lloh778:
	adrp	x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGE
Lloh779:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
LBB36_14:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB36_15:
Ltmp452:
	mov	x22, x0
	bl	_objc_end_catch
LBB36_16:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpAdd	Lloh766, Lloh767
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdd	Lloh774, Lloh775
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdd	Lloh776, Lloh777
	.loh AdrpLdr	Lloh778, Lloh779
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table36:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp439-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp439
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp448-Ltmp439                ;   Call between Ltmp439 and Ltmp448
	.uleb128 Ltmp449-Lfunc_begin11          ;     jumps to Ltmp449
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp448-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp450-Ltmp448                ;   Call between Ltmp448 and Ltmp450
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp450-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp451-Ltmp450                ;   Call between Ltmp450 and Ltmp451
	.uleb128 Ltmp452-Lfunc_begin11          ;     jumps to Ltmp452
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Lfunc_end11-Ltmp451            ;   Call between Ltmp451 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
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
Ltmp570:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp570
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clPlace
lCPI37_0:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clPlace:                               ; @clPlace
	.cfi_startproc
; %bb.0:
Lloh780:
	adrp	x8, _clScreen.0@PAGE
Lloh781:
	ldr	d4, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d0, x8
	fminnm	d2, d4, d0
Lloh782:
	adrp	x8, _clScreen.1@PAGE
Lloh783:
	ldr	d5, [x8, _clScreen.1@PAGEOFF]
Lloh784:
	adrp	x8, lCPI37_0@PAGE
Lloh785:
	ldr	d0, [x8, lCPI37_0@PAGEOFF]
	fmul	d0, d5, d0
	frinta	d3, d0
	fsub	d0, d4, d2
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	cmp	w0, #0
	movi.2d	v1, #0000000000000000
	fcsel	d1, d3, d1, ne
	fsub	d1, d5, d1
Lloh786:
	adrp	x8, _clTurned@PAGE
Lloh787:
	ldr	x0, [x8, _clTurned@PAGEOFF]
	b	_clFixed
	.loh AdrpLdr	Lloh786, Lloh787
	.loh AdrpAdrp	Lloh784, Lloh786
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpAdrp	Lloh782, Lloh784
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpLdr	Lloh780, Lloh781
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clClose_block_invoke
___clClose_block_invoke:                ; @__clClose_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh788, Lloh789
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
	.p2align	2                               ; -- Begin function __clClose_block_invoke.450
___clClose_block_invoke.450:            ; @__clClose_block_invoke.450
	.cfi_startproc
; %bb.0:
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	tbz	w8, #0, LBB41_2
; %bb.1:
	ret
LBB41_2:
	ldr	x0, [x0, #32]
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
	mov	w2, #1                          ; =0x1
	b	_objc_msgSend
	.loh AdrpLdr	Lloh790, Lloh791
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clFixed
_clFixed:                               ; @clFixed
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	.cfi_offset b12, -72
	.cfi_offset b13, -80
	.cfi_offset b14, -88
	.cfi_offset b15, -96
	mov	x19, x0
	mov.16b	v8, v5
	mov.16b	v9, v4
	mov.16b	v10, v3
	mov.16b	v11, v2
	mov.16b	v12, v1
	mov.16b	v13, v0
	bl	_CGRectGetMidX
	fmov	d14, #0.50000000
	fmul	d9, d9, d14
	fsub	d15, d0, d9
	mov.16b	v0, v13
	mov.16b	v1, v12
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_CGRectGetMidY
	fmul	d1, d8, d14
	fsub	d0, d0, d1
	fneg	d2, d15
	fneg	d3, d0
	cmp	x19, #3
	fcsel	d4, d1, d9, lt
	fcsel	d5, d9, d1, lt
	fcsel	d6, d10, d11, lt
	fcsel	d7, d11, d10, lt
	cmp	x19, #2
	fcsel	d4, d4, d1, ne
	fcsel	d5, d5, d9, ne
	fcsel	d16, d0, d3, ne
	fcsel	d17, d15, d2, ne
	fcsel	d6, d6, d10, ne
	fcsel	d7, d7, d11, ne
	cmp	x19, #3
	fcsel	d4, d9, d4, eq
	fcsel	d5, d1, d5, eq
	fcsel	d16, d15, d16, eq
	fcsel	d3, d3, d17, eq
	fcsel	d6, d11, d6, eq
	fcsel	d7, d10, d7, eq
	cmp	x19, #4
	fcsel	d4, d9, d4, eq
	fcsel	d1, d1, d5, eq
	fcsel	d5, d2, d16, eq
	fcsel	d0, d0, d3, eq
	fcsel	d3, d11, d6, eq
	fcsel	d2, d10, d7, eq
	fadd	d0, d0, d1
	fmul	d1, d2, d14
	fsub	d0, d0, d1
	fadd	d1, d5, d4
	fmul	d4, d3, d14
	fsub	d1, d1, d4
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #96             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clScene
_clScene:                               ; @clScene
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
Lloh792:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh793:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh794:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh795:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGE
Lloh796:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.80@PAGEOFF]
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp453:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp454:
; %bb.1:
	mov	x20, x0
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.484@PAGE
Lloh800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.484@PAGEOFF]
Ltmp455:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp456:
; %bb.2:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh802:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
Ltmp458:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp459:
; %bb.3:
	mov	x26, x0
	mov	x0, x19
	bl	_objc_release
	cbnz	x26, LBB43_27
LBB43_4:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Ltmp461:
Lloh803:
	adrp	x0, l_.str.487@PAGE
Lloh804:
	add	x0, x0, l_.str.487@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
; %bb.5:
	mov	x19, x0
Lloh805:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh806:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
Ltmp463:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp464:
; %bb.6:
	mov	x20, #0                         ; =0x0
	mov	x22, x0
	cbz	x0, LBB43_23
; %bb.7:
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.475@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.493@PAGE
LBB43_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_9 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	ldr	x24, [x9, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
	ldr	x25, [x10, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
LBB43_9:                                ;   Parent Loop BB43_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB43_11
; %bb.10:                               ;   in Loop: Header=BB43_9 Depth=2
Ltmp465:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp466:
LBB43_11:                               ;   in Loop: Header=BB43_9 Depth=2
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x21, lsl #3]
Ltmp467:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp468:
; %bb.12:                               ;   in Loop: Header=BB43_9 Depth=2
Ltmp469:
	mov	x27, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp470:
; %bb.13:                               ;   in Loop: Header=BB43_9 Depth=2
Ltmp471:
	mov	x26, x0
	mov	x0, x27
	bl	_objc_release
Ltmp472:
; %bb.14:                               ;   in Loop: Header=BB43_9 Depth=2
	cbz	x26, LBB43_19
; %bb.15:                               ;   in Loop: Header=BB43_9 Depth=2
	cbnz	x20, LBB43_17
; %bb.16:                               ;   in Loop: Header=BB43_9 Depth=2
	mov	x0, x26
	bl	_objc_retain
	mov	x20, x0
LBB43_17:                               ;   in Loop: Header=BB43_9 Depth=2
Ltmp473:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp474:
; %bb.18:                               ;   in Loop: Header=BB43_9 Depth=2
	cbz	x0, LBB43_25
LBB43_19:                               ;   in Loop: Header=BB43_9 Depth=2
Ltmp477:
	mov	x0, x26
	bl	_objc_release
Ltmp478:
; %bb.20:                               ;   in Loop: Header=BB43_9 Depth=2
	add	x21, x21, #1
	subs	x22, x22, #1
	b.ne	LBB43_9
; %bb.21:                               ;   in Loop: Header=BB43_8 Depth=1
Ltmp479:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp480:
; %bb.22:                               ;   in Loop: Header=BB43_8 Depth=1
	mov	x22, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.475@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.493@PAGE
	cbnz	x0, LBB43_8
LBB43_23:
Ltmp481:
	mov	x0, x19
	bl	_objc_release
Ltmp482:
; %bb.24:
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x26, x0
	b	LBB43_26
LBB43_25:
Ltmp475:
	mov	x0, x19
	bl	_objc_release
Ltmp476:
LBB43_26:
Ltmp483:
	mov	x0, x20
	bl	_objc_release
Ltmp484:
LBB43_27:
	ldur	x8, [x29, #-96]
Lloh807:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh808:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh809:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB43_29
; %bb.28:
	mov	x0, x26
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp571
	brk	#0xc471
Ltmp571:
	b	_objc_autoreleaseReturnValue
LBB43_29:
	bl	___stack_chk_fail
LBB43_30:
Ltmp460:
	b	LBB43_32
LBB43_31:
Ltmp457:
LBB43_32:
	cmp	w1, #1
	b.ne	LBB43_35
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB43_4
LBB43_34:
Ltmp485:
LBB43_35:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpAdrp	Lloh795, Lloh797
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpLdrGotLdr	Lloh792, Lloh793, Lloh794
	.loh AdrpLdr	Lloh799, Lloh800
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdrGotLdr	Lloh807, Lloh808, Lloh809
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp453-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp456-Ltmp453                ;   Call between Ltmp453 and Ltmp456
	.uleb128 Ltmp457-Lfunc_begin12          ;     jumps to Ltmp457
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp456-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp458-Ltmp456                ;   Call between Ltmp456 and Ltmp458
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp458-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp459-Ltmp458                ;   Call between Ltmp458 and Ltmp459
	.uleb128 Ltmp460-Lfunc_begin12          ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp459-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp461-Ltmp459                ;   Call between Ltmp459 and Ltmp461
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp472-Ltmp461                ;   Call between Ltmp461 and Ltmp472
	.uleb128 Ltmp485-Lfunc_begin12          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp472-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp473-Ltmp472                ;   Call between Ltmp472 and Ltmp473
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp473-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp482-Ltmp473                ;   Call between Ltmp473 and Ltmp482
	.uleb128 Ltmp485-Lfunc_begin12          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp475-Ltmp482                ;   Call between Ltmp482 and Ltmp475
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp475-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp484-Ltmp475                ;   Call between Ltmp475 and Ltmp484
	.uleb128 Ltmp485-Lfunc_begin12          ;     jumps to Ltmp485
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp484-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Lfunc_end12-Ltmp484            ;   Call between Ltmp484 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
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
Ltmp572:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp572
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clLayPanel
lCPI44_0:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI44_1:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI44_2:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI44_3:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clLayPanel:                            ; @clLayPanel
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
Lloh810:
	adrp	x8, _clScreen.0@PAGE
Lloh811:
	ldr	d0, [x8, _clScreen.0@PAGEOFF]
	mov	x8, #4647151865492930560        ; =0x407e000000000000
	fmov	d1, x8
	fminnm	d8, d0, d1
Lloh812:
	adrp	x8, _clScreen.1@PAGE
Lloh813:
	ldr	d0, [x8, _clScreen.1@PAGEOFF]
Lloh814:
	adrp	x8, lCPI44_0@PAGE
Lloh815:
	ldr	d1, [x8, lCPI44_0@PAGEOFF]
	fmul	d0, d0, d1
	frinta	d9, d0
	adrp	x21, _clTurned@PAGE
	ldr	x22, [x21, _clTurned@PAGEOFF]
	adrp	x20, _clPanel@PAGE
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh816:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh817:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
Lloh818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.495@PAGE
Lloh819:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.495@PAGEOFF]
	add	x2, sp, #48
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	cmp	x22, #2
	fcsel	d0, d9, d8, gt
	fcsel	d1, d8, d9, gt
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fmul	d0, d0, d2
	ldr	x0, [x20, _clPanel@PAGEOFF]
Lloh822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.499@PAGE
Lloh823:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x21, _clTurned@PAGEOFF]
	cmp	x8, #2
	b.eq	LBB44_3
; %bb.1:
	cmp	x8, #3
	b.ne	LBB44_4
; %bb.2:
Lloh824:
	adrp	x8, lCPI44_2@PAGE
Lloh825:
	ldr	d0, [x8, lCPI44_2@PAGEOFF]
	b	LBB44_5
LBB44_3:
Lloh826:
	adrp	x8, lCPI44_1@PAGE
Lloh827:
	ldr	d0, [x8, lCPI44_1@PAGEOFF]
	b	LBB44_5
LBB44_4:
	cmp	x8, #4
Lloh828:
	adrp	x8, lCPI44_3@PAGE
Lloh829:
	ldr	d0, [x8, lCPI44_3@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d0, d1, eq
LBB44_5:
	mov	x8, sp
	bl	_CGAffineTransformMakeRotation
	ldr	x0, [x20, _clPanel@PAGEOFF]
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #32]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x19
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh822, Lloh823
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpLdr	Lloh818, Lloh819
	.loh AdrpLdrGot	Lloh816, Lloh817
	.loh AdrpAdrp	Lloh814, Lloh816
	.loh AdrpLdr	Lloh814, Lloh815
	.loh AdrpAdrp	Lloh812, Lloh814
	.loh AdrpLdr	Lloh812, Lloh813
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpLdr	Lloh828, Lloh829
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWatch
lCPI45_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clWatch:                               ; @clWatch
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x0
	mov	x0, #0                          ; =0x0
	mov	w1, #33792                      ; =0x8400
	movk	w1, #6103, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh830:
	adrp	x9, lCPI45_0@PAGE
Lloh831:
	ldr	d0, [x9, lCPI45_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___clWatch_block_invoke@PAGE
	add	x16, x16, ___clWatch_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh832:
	adrp	x8, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh833:
	add	x8, x8, "___block_descriptor_36_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	w19, [sp, #40]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_dispatch_after
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpAdd	Lloh832, Lloh833
	.loh AdrpLdr	Lloh830, Lloh831
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clShow_block_invoke
___clShow_block_invoke:                 ; @__clShow_block_invoke
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
Lloh834:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh835:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh834, Lloh835
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWatch_block_invoke
___clWatch_block_invoke:                ; @__clWatch_block_invoke
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	adrp	x24, _clOpen@PAGE
	ldrb	w8, [x24, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB47_17
; %bb.1:
	mov	x19, x0
	ldr	w8, [x0, #32]
Lloh836:
	adrp	x9, _clTurn@PAGE
Lloh837:
	ldr	w9, [x9, _clTurn@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB47_17
; %bb.2:
Ltmp486:
	bl	_clScene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp487:
; %bb.3:
	mov	x20, x0
Lloh838:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh839:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp489:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp490:
; %bb.4:
	mov	x21, x0
Lloh840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh841:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp491:
	bl	_objc_msgSend
Ltmp492:
; %bb.5:
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x21
	bl	_objc_release
Ltmp494:
	bl	_clOrientation
Ltmp495:
; %bb.6:
	mov	x21, x0
	adrp	x25, _clWindow@PAGE
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh842:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh843:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp496:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp497:
; %bb.7:
	mov	x22, x0
Lloh844:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh845:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Ltmp498:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp499:
; %bb.8:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB47_18
; %bb.9:
	adrp	x8, _clTurned@PAGE
	ldr	x11, [x8, _clTurned@PAGEOFF]
	adrp	x9, _clScreen.0@PAGE
	adrp	x10, _clScreen.1@PAGE
	cmp	x21, x11
	b.ne	LBB47_12
; %bb.10:
	ldr	d0, [x9, _clScreen.0@PAGEOFF]
	fcmp	d8, d0
	b.ne	LBB47_12
; %bb.11:
	ldr	d0, [x10, _clScreen.1@PAGEOFF]
	fcmp	d9, d0
	b.eq	LBB47_15
LBB47_12:
	str	d8, [x9, _clScreen.0@PAGEOFF]
	str	d9, [x10, _clScreen.1@PAGEOFF]
	str	x21, [x8, _clTurned@PAGEOFF]
Ltmp502:
	mov	w0, #1                          ; =0x1
	bl	_clPlace
Ltmp503:
; %bb.13:
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
Ltmp504:
	bl	_objc_msgSend
Ltmp505:
; %bb.14:
Ltmp506:
	bl	_clLayPanel
Ltmp507:
LBB47_15:
	mov	x0, x20
	bl	_objc_release
LBB47_16:
	ldr	w0, [x19, #32]
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp573
	brk	#0xc471
Ltmp573:
	b	_clWatch
LBB47_17:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB47_18:
	strb	wzr, [x24, _clOpen@PAGEOFF]
	ldr	x0, [x25, _clWindow@PAGEOFF]
Lloh848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh849:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp500:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp501:
; %bb.19:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp574
	brk	#0xc471
Ltmp574:
	b	_objc_release
LBB47_20:
Ltmp488:
	b	LBB47_23
LBB47_21:
Ltmp493:
	b	LBB47_23
LBB47_22:
Ltmp508:
LBB47_23:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB47_27
; %bb.24:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp509:
	str	x0, [sp]
Lloh850:
	adrp	x0, l__unnamed_cfstring_.503@PAGE
Lloh851:
	add	x0, x0, l__unnamed_cfstring_.503@PAGEOFF
	bl	_rl_log
Ltmp510:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB47_16
LBB47_26:
Ltmp511:
	mov	x20, x0
	bl	_objc_end_catch
LBB47_27:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh836, Lloh837
	.loh AdrpLdr	Lloh838, Lloh839
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpLdr	Lloh842, Lloh843
	.loh AdrpLdr	Lloh844, Lloh845
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpAdd	Lloh850, Lloh851
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table47:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp486-Lfunc_begin13          ; >> Call Site 1 <<
	.uleb128 Ltmp487-Ltmp486                ;   Call between Ltmp486 and Ltmp487
	.uleb128 Ltmp488-Lfunc_begin13          ;     jumps to Ltmp488
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp489-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp492-Ltmp489                ;   Call between Ltmp489 and Ltmp492
	.uleb128 Ltmp493-Lfunc_begin13          ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp492-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp494-Ltmp492                ;   Call between Ltmp492 and Ltmp494
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp499-Ltmp494                ;   Call between Ltmp494 and Ltmp499
	.uleb128 Ltmp508-Lfunc_begin13          ;     jumps to Ltmp508
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp499-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp502-Ltmp499                ;   Call between Ltmp499 and Ltmp502
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp507-Ltmp502                ;   Call between Ltmp502 and Ltmp507
	.uleb128 Ltmp508-Lfunc_begin13          ;     jumps to Ltmp508
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp507-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp500-Ltmp507                ;   Call between Ltmp507 and Ltmp500
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp501-Ltmp500                ;   Call between Ltmp500 and Ltmp501
	.uleb128 Ltmp508-Lfunc_begin13          ;     jumps to Ltmp508
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp501-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp509-Ltmp501                ;   Call between Ltmp501 and Ltmp509
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp509-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp510-Ltmp509                ;   Call between Ltmp509 and Ltmp510
	.uleb128 Ltmp511-Lfunc_begin13          ;     jumps to Ltmp511
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp510-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Lfunc_end13-Ltmp510            ;   Call between Ltmp510 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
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
Ltmp575:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp575
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function clFolder
_clFolder:                              ; @clFolder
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
	adrp	x21, _clFolder.f@PAGE
	ldr	x0, [x21, _clFolder.f@PAGEOFF]
	cbnz	x0, LBB48_2
; %bb.1:
	mov	w0, #5                          ; =0x5
	mov	w1, #1                          ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh852:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.512@PAGE
Lloh853:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.512@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh854:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh855:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
Lloh856:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh857:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _clFolder.f@PAGEOFF]
	str	x0, [x21, _clFolder.f@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _clFolder.f@PAGEOFF]
LBB48_2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp576
	brk	#0xc471
Ltmp576:
	b	_objc_retainAutoreleaseReturnValue
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpLdr	Lloh854, Lloh855
	.loh AdrpLdr	Lloh852, Lloh853
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clPaste_block_invoke
___clPaste_block_invoke:                ; @__clPaste_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
Lloh858:
	adrp	x8, _clPaste.keys@PAGE
Lloh859:
	add	x8, x8, _clPaste.keys@PAGEOFF
	ldrsw	x9, [x0, #32]
	add	x8, x8, x9, lsl #3
	ldpsw	x19, x21, [x8]
	adrp	x20, _clKey.client@PAGE
	ldr	x8, [x20, _clKey.client@PAGEOFF]
	cbnz	x8, LBB49_2
; %bb.1:
	str	xzr, [sp]
Lloh860:
	adrp	x0, l_.str.537@PAGE
Lloh861:
	add	x0, x0, l_.str.537@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [x20, _clKey.client@PAGEOFF]
	cbz	x0, LBB49_4
LBB49_2:
Lloh862:
	adrp	x0, l_.str.539@PAGE
Lloh863:
	add	x0, x0, l_.str.539@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
	stp	x21, xzr, [sp, #32]
	mov	w8, #7                          ; =0x7
	stp	x8, x19, [sp, #16]
	stp	xzr, x0, [sp]
Lloh864:
	adrp	x0, l_.str.538@PAGE
Lloh865:
	add	x0, x0, l_.str.538@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
	cbz	x0, LBB49_5
; %bb.3:
	mov	x19, x0
	mov	x8, #37749                      ; =0x9375
	movk	x8, #5937, lsl #16
	movk	x8, #8, lsl #32
	movk	x8, #32768, lsl #48
	stp	x0, x8, [sp]
Lloh866:
	adrp	x0, l_.str.543@PAGE
Lloh867:
	add	x0, x0, l_.str.543@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	ldr	x8, [x20, _clKey.client@PAGEOFF]
	stp	x8, x19, [sp]
Lloh868:
	adrp	x0, l_.str.544@PAGE
Lloh869:
	add	x0, x0, l_.str.544@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	str	x19, [sp]
Lloh870:
	adrp	x0, l_.str.545@PAGE
Lloh871:
	add	x0, x0, l_.str.545@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
LBB49_4:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB49_5:
Lloh872:
	adrp	x0, l__unnamed_cfstring_.542@PAGE
Lloh873:
	add	x0, x0, l__unnamed_cfstring_.542@PAGEOFF
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp577
	brk	#0xc471
Ltmp577:
	b	_rl_log
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpAdd	Lloh872, Lloh873
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clFetch
_clFetch:                               ; @clFetch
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
	mov	x21, x3
	mov	x20, x2
	mov	x22, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	adrp	x23, _clFetch.queue@PAGE
	ldr	x8, [x23, _clFetch.queue@PAGEOFF]
	cbnz	x8, LBB50_2
; %bb.1:
Lloh874:
	adrp	x0, l_.str.661@PAGE
Lloh875:
	add	x0, x0, l_.str.661@PAGEOFF
	bl	_rl_getClass
	bl	_objc_opt_new
	ldr	x8, [x23, _clFetch.queue@PAGEOFF]
	str	x0, [x23, _clFetch.queue@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _clFetch.queue@PAGEOFF]
Lloh876:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.663@PAGE
Lloh877:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.663@PAGEOFF]
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
LBB50_2:
Lloh878:
	adrp	x0, l_.str.664@PAGE
Lloh879:
	add	x0, x0, l_.str.664@PAGEOFF
	bl	_rl_getClass
	bl	_objc_alloc
Lloh880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
	mov	x2, x19
	mov	x3, x22
	mov	x4, x20
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x0, LBB50_4
; %bb.3:
	bl	_CFAbsoluteTimeGetCurrent
Lloh882:
	adrp	x8, _clAsked@PAGE
	str	d0, [x8, _clAsked@PAGEOFF]
	ldr	x0, [x23, _clFetch.queue@PAGEOFF]
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
Lloh885:
	adrp	x8, _clSeen@PAGE
Lloh886:
	ldr	x1, [x8, _clSeen@PAGEOFF]
	mov	x0, x22
	mov	w2, #80                         ; =0x50
	mov	x3, x21
	bl	_clWait
LBB50_4:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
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
	tbz	x16, #62, Ltmp578
	brk	#0xc471
Ltmp578:
	b	_objc_release
	.loh AdrpLdr	Lloh876, Lloh877
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpAdd	Lloh878, Lloh879
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpAdrp	Lloh882, Lloh883
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __clTakeImage_block_invoke
lCPI51_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___clTakeImage_block_invoke:            ; @__clTakeImage_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #272
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
	add	x29, sp, #256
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
	mov	x22, x0
Lloh887:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh888:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh889:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	_objc_retain
	mov	x19, x0
Lloh890:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGE
Lloh891:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.164@PAGEOFF]
Lloh892:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh893:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Lloh894:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh895:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh897:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
	bl	_objc_msgSend
Lloh898:
	adrp	x8, lCPI51_0@PAGE
Lloh899:
	ldr	d1, [x8, lCPI51_0@PAGEOFF]
	fmul	d8, d0, d1
	ldr	x0, [x22, #32]
Lloh900:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh901:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh902:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.177@PAGE
Lloh903:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.177@PAGEOFF]
	str	x0, [sp, #8]
	str	d8, [sp]
Lloh904:
	adrp	x2, l__unnamed_cfstring_.640@PAGE
Lloh905:
	add	x2, x2, l__unnamed_cfstring_.640@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	bl	_clFolder
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh907:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
Lloh908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh909:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
	mov	x0, x19
	mov	x1, x25
	bl	_objc_msgSend
	cbz	x0, LBB51_6
; %bb.1:
Lloh910:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.561@PAGE
Lloh911:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.561@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	tbz	w0, #0, LBB51_6
; %bb.2:
Lloh912:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.519@PAGE
Lloh913:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.519@PAGEOFF]
Lloh914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.678@PAGE
Lloh915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.678@PAGEOFF]
	mov	x2, x21
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	cbz	x0, LBB51_7
; %bb.3:
	stp	x24, x23, [sp, #24]             ; 16-byte Folded Spill
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x26
	bl	_objc_retainAutorelease
Lloh916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.680@PAGE
Lloh917:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.680@PAGEOFF]
	bl	_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	mov	x1, x0
	add	x24, sp, #112
	add	x2, sp, #112
	mov	x0, x27
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_CC_SHA256
Lloh918:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.681@PAGE
Lloh919:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.681@PAGEOFF]
Lloh920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.683@PAGE
Lloh921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.683@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x22, #0                         ; =0x0
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh923:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
	mov	w23, #16                        ; =0x10
Lloh924:
	adrp	x28, l__unnamed_cfstring_.686@PAGE
Lloh925:
	add	x28, x28, l__unnamed_cfstring_.686@PAGEOFF
LBB51_4:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w8, [x24, x22]
	str	x8, [sp]
	mov	x0, x25
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB51_4
; %bb.5:
	ldp	x23, x22, [sp, #32]             ; 16-byte Folded Reload
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB51_8
LBB51_6:
Lloh926:
	adrp	x0, l__unnamed_cfstring_.645@PAGE
Lloh927:
	add	x0, x0, l__unnamed_cfstring_.645@PAGEOFF
	bl	_rl_log
	b	LBB51_13
LBB51_7:
	mov	x25, #0                         ; =0x0
LBB51_8:
	mov	x0, x26
	bl	_objc_release
	cbz	x25, LBB51_11
; %bb.9:
	mov	w8, #50049                      ; =0xc381
	movk	w8, #457, lsl #16
	cmp	x24, x8
	b.hs	LBB51_11
; %bb.10:
Lloh928:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh929:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x20, [sp, #80]
Lloh930:
	adrp	x9, l__unnamed_cfstring_.524@PAGE
Lloh931:
	add	x9, x9, l__unnamed_cfstring_.524@PAGEOFF
	stp	x8, x9, [sp, #48]
	ldr	x0, [x22, #32]
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh932:
	adrp	x8, l__unnamed_cfstring_.651@PAGE
Lloh933:
	add	x8, x8, l__unnamed_cfstring_.651@PAGEOFF
	stp	x0, x25, [sp, #88]
Lloh934:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh935:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
	stp	x8, x9, [sp, #64]
Lloh936:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.652@PAGE
Lloh937:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.652@PAGEOFF]
Lloh938:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.654@PAGE
Lloh939:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.654@PAGEOFF]
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
Lloh940:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGE
Lloh941:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGEOFF]
Lloh942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.556@PAGE
Lloh943:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.556@PAGEOFF]
	add	x2, sp, #80
	add	x3, sp, #48
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.565@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.565@PAGEOFF]
	bl	_objc_msgSend
	mov	x27, x0
	bl	_clAdd
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	lsr	x8, x24, #10
	str	x8, [sp]
Lloh946:
	adrp	x0, l__unnamed_cfstring_.657@PAGE
Lloh947:
	add	x0, x0, l__unnamed_cfstring_.657@PAGEOFF
	b	LBB51_12
LBB51_11:
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
	bl	_objc_msgSend
	bl	_unlink
	str	x24, [sp]
Lloh950:
	adrp	x0, l__unnamed_cfstring_.648@PAGE
Lloh951:
	add	x0, x0, l__unnamed_cfstring_.648@PAGEOFF
LBB51_12:
	bl	_rl_log
	mov	x0, x25
	bl	_objc_release
LBB51_13:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh952:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh953:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh954:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB51_15
; %bb.14:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB51_15:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh908, Lloh909
	.loh AdrpLdr	Lloh906, Lloh907
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpLdr	Lloh902, Lloh903
	.loh AdrpLdr	Lloh900, Lloh901
	.loh AdrpAdrp	Lloh898, Lloh900
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpLdr	Lloh894, Lloh895
	.loh AdrpAdrp	Lloh892, Lloh894
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpAdrp	Lloh890, Lloh892
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpLdrGotLdr	Lloh887, Lloh888, Lloh889
	.loh AdrpLdr	Lloh910, Lloh911
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpAdrp	Lloh912, Lloh914
	.loh AdrpLdr	Lloh912, Lloh913
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpAdrp	Lloh918, Lloh920
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpAdd	Lloh926, Lloh927
	.loh AdrpAdd	Lloh946, Lloh947
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpAdrp	Lloh940, Lloh942
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpLdr	Lloh938, Lloh939
	.loh AdrpAdrp	Lloh936, Lloh938
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpAdd	Lloh934, Lloh935
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpAdd	Lloh930, Lloh931
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdrGotLdr	Lloh952, Lloh953, Lloh954
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function clAdd
_clAdd:                                 ; @clAdd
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
	sub	sp, sp, #432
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
Lloh955:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh956:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh957:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
	mov	x27, x0
Lloh958:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh959:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh960:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh961:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh962:
	adrp	x8, l__unnamed_cfstring_.651@PAGE
Lloh963:
	add	x8, x8, l__unnamed_cfstring_.651@PAGEOFF
Lloh964:
	adrp	x9, l__unnamed_cfstring_.119@PAGE
Lloh965:
	add	x9, x9, l__unnamed_cfstring_.119@PAGEOFF
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	_objc_retain
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh966:
	adrp	x8, _clKept@PAGE
Lloh967:
	ldr	x0, [x8, _clKept@PAGEOFF]
	bl	_objc_retain
	mov	x23, x0
Lloh968:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh969:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB52_8
; %bb.1:
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x22, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
LBB52_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB52_3 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
LBB52_3:                                ;   Parent Loop BB52_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB52_5
; %bb.4:                                ;   in Loop: Header=BB52_3 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB52_5:                                ;   in Loop: Header=BB52_3 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x21, lsl #3]
	mov	x1, x20
	ldr	x28, [sp, #24]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x19, x27
	mov	x0, x27
	mov	x1, x20
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	cbnz	w28, LBB52_24
; %bb.6:                                ;   in Loop: Header=BB52_3 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	mov	x27, x19
	b.ne	LBB52_3
; %bb.7:                                ;   in Loop: Header=BB52_2 Depth=1
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
	cbnz	x0, LBB52_2
LBB52_8:
	str	x27, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh970:
	adrp	x8, _clRecent@PAGE
Lloh971:
	ldr	x0, [x8, _clRecent@PAGEOFF]
Lloh972:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh973:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
	bl	_objc_msgSend
	add	x2, sp, #32
	add	x3, sp, #160
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB52_17
; %bb.9:
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
LBB52_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB52_11 Depth 2
	mov	x21, #0                         ; =0x0
Lloh974:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh975:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Lloh976:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh977:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
LBB52_11:                               ;   Parent Loop BB52_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB52_13
; %bb.12:                               ;   in Loop: Header=BB52_11 Depth=2
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB52_13:                               ;   in Loop: Header=BB52_11 Depth=2
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x20
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	cbz	w19, LBB52_15
; %bb.14:                               ;   in Loop: Header=BB52_11 Depth=2
	mov	x0, x27
	bl	_clDrop
Lloh978:
	adrp	x8, _clRecent@PAGE
Lloh979:
	ldr	x0, [x8, _clRecent@PAGEOFF]
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
LBB52_15:                               ;   in Loop: Header=BB52_11 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	b.ne	LBB52_11
; %bb.16:                               ;   in Loop: Header=BB52_10 Depth=1
	add	x2, sp, #32
	add	x3, sp, #160
	ldp	x1, x0, [sp]                    ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB52_10
LBB52_17:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Lloh980:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh981:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Lloh982:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh983:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Lloh986:
	adrp	x3, l__unnamed_cfstring_.140@PAGE
Lloh987:
	add	x3, x3, l__unnamed_cfstring_.140@PAGEOFF
	ldr	x21, [sp, #16]                  ; 8-byte Folded Reload
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	adrp	x9, _clRecent@PAGE
	ldr	x0, [x9, _clRecent@PAGEOFF]
Lloh988:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.214@PAGE
Lloh989:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.214@PAGEOFF]
	mov	x2, x21
	mov	x21, x9
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh990:
	adrp	x0, l_.str.187@PAGE
Lloh991:
	add	x0, x0, l_.str.187@PAGEOFF
Lloh992:
	adrp	x1, l_.str.693@PAGE
Lloh993:
	add	x1, x1, l_.str.693@PAGEOFF
	bl	_rl_pref_double
	fcvtzs	x8, d0
	cmp	x8, #10
	mov	w9, #100                        ; =0x64
	csel	x28, x9, x8, lt
Lloh994:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh995:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #1
	b.lt	LBB52_23
; %bb.18:
	mov	x23, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
Lloh996:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh997:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Lloh998:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.695@PAGE
Lloh999:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.695@PAGEOFF]
	str	x8, [sp, #8]                    ; 8-byte Folded Spill
Lloh1000:
	adrp	x26, l__unnamed_cfstring_.111@PAGE
Lloh1001:
	add	x26, x26, l__unnamed_cfstring_.111@PAGEOFF
LBB52_19:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	cmp	x27, #0
	cset	w8, ne
	cinc	x25, x25, ne
	cmp	x25, #40
	csel	w8, wzr, w8, ls
	cmp	x23, x28
	b.ge	LBB52_21
; %bb.20:                               ;   in Loop: Header=BB52_19 Depth=1
	cbz	w8, LBB52_22
LBB52_21:                               ;   in Loop: Header=BB52_19 Depth=1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_clDrop
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _clRecent@PAGEOFF]
	sub	x19, x23, #1
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x23, x19
LBB52_22:                               ;   in Loop: Header=BB52_19 Depth=1
	add	x23, x23, #1
	ldr	x0, [x21, _clRecent@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x23, x0
	b.lt	LBB52_19
LBB52_23:
	bl	_clSave
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
	b	LBB52_25
LBB52_24:
	mov	x0, x19
	bl	_clDrop
	mov	x0, x23
	bl	_objc_release
LBB52_25:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh1002:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1003:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1004:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB52_27
; %bb.26:
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB52_27:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdrGotLdr	Lloh955, Lloh956, Lloh957
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdrp	Lloh970, Lloh972
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpLdr	Lloh978, Lloh979
	.loh AdrpLdr	Lloh994, Lloh995
	.loh AdrpAdd	Lloh992, Lloh993
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpLdr	Lloh988, Lloh989
	.loh AdrpAdd	Lloh986, Lloh987
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpAdrp	Lloh980, Lloh982
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdd	Lloh1000, Lloh1001
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpAdrp	Lloh996, Lloh998
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpLdrGotLdr	Lloh1002, Lloh1003, Lloh1004
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function clWait
lCPI53_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_clWait:                                ; @clWait
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	mov	x0, #0                          ; =0x0
	mov	w1, #45696                      ; =0xb280
	movk	w1, #3814, lsl #16
	bl	_dispatch_time
	mov	x23, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh1005:
	adrp	x9, lCPI53_0@PAGE
Lloh1006:
	ldr	d0, [x9, lCPI53_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___clWait_block_invoke@PAGE
	add	x16, x16, ___clWait_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh1007:
	adrp	x8, "___block_descriptor_60_e8_32s40bs_e5_v8?0l"@PAGE
Lloh1008:
	add	x8, x8, "___block_descriptor_60_e8_32s40bs_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	stp	x19, x21, [sp, #40]
	str	w20, [sp, #56]
	str	x22, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	_objc_retain
	mov	x20, x0
	mov	x0, sp
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x21
	bl	_dispatch_after
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpAdd	Lloh1007, Lloh1008
	.loh AdrpLdr	Lloh1005, Lloh1006
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clWait_block_invoke
___clWait_block_invoke:                 ; @__clWait_block_invoke
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	ldr	x8, [x0, #48]
Lloh1009:
	adrp	x9, _clSeen@PAGE
Lloh1010:
	ldr	x9, [x9, _clSeen@PAGEOFF]
	cmp	x8, x9
	b.ne	LBB54_12
; %bb.1:
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh1011:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh1012:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
Ltmp512:
	bl	_objc_msgSend
Ltmp513:
; %bb.2:
	tbz	w0, #0, LBB54_9
; %bb.3:
	ldp	x0, x20, [x19, #32]
Lloh1013:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1014:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp518:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp519:
; %bb.4:
	mov	x19, x0
	mov	x8, x20
	ldr	x9, [x8, #16]!
Ltmp520:
	mov	x0, x20
	mov	x1, x19
	blraa	x9, x8
Ltmp521:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _clOpen@PAGE
	ldrb	w8, [x8, _clOpen@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB54_12
; %bb.6:
Lloh1015:
	adrp	x8, _clPanel@PAGE
Lloh1016:
	ldr	x0, [x8, _clPanel@PAGEOFF]
Lloh1017:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh1018:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp522:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp523:
; %bb.7:
	mov	x19, x0
Lloh1019:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh1020:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
Ltmp524:
	bl	_objc_msgSend
Ltmp525:
; %bb.8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp579
	brk	#0xc471
Ltmp579:
	b	_objc_release
LBB54_9:
	ldr	w8, [x19, #56]
	subs	w2, w8, #1
	b.lt	LBB54_11
; %bb.10:
	ldp	x3, x1, [x19, #40]
	ldr	x0, [x19, #32]
Ltmp516:
	bl	_clWait
Ltmp517:
	b	LBB54_12
LBB54_11:
Ltmp514:
Lloh1021:
	adrp	x0, l__unnamed_cfstring_.673@PAGE
Lloh1022:
	add	x0, x0, l__unnamed_cfstring_.673@PAGEOFF
	bl	_rl_log
Ltmp515:
LBB54_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB54_13:
Ltmp526:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB54_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp527:
	str	x0, [sp]
Lloh1023:
	adrp	x0, l__unnamed_cfstring_.582@PAGE
Lloh1024:
	add	x0, x0, l__unnamed_cfstring_.582@PAGEOFF
	bl	_rl_log
Ltmp528:
; %bb.15:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp580
	brk	#0xc471
Ltmp580:
	b	_objc_end_catch
LBB54_16:
Ltmp529:
	mov	x19, x0
	bl	_objc_end_catch
LBB54_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpLdr	Lloh1011, Lloh1012
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpAdrp	Lloh1015, Lloh1017
	.loh AdrpLdr	Lloh1015, Lloh1016
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpAdd	Lloh1023, Lloh1024
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table54:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp512-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp521-Ltmp512                ;   Call between Ltmp512 and Ltmp521
	.uleb128 Ltmp526-Lfunc_begin14          ;     jumps to Ltmp526
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp521-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp522-Ltmp521                ;   Call between Ltmp521 and Ltmp522
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp522-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp525-Ltmp522                ;   Call between Ltmp522 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin14          ;     jumps to Ltmp526
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp525-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp516-Ltmp525                ;   Call between Ltmp525 and Ltmp516
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp515-Ltmp516                ;   Call between Ltmp516 and Ltmp515
	.uleb128 Ltmp526-Lfunc_begin14          ;     jumps to Ltmp526
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp515-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp527-Ltmp515                ;   Call between Ltmp515 and Ltmp527
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp527-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp528-Ltmp527                ;   Call between Ltmp527 and Ltmp528
	.uleb128 Ltmp529-Lfunc_begin14          ;     jumps to Ltmp529
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp528-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Lfunc_end14-Ltmp528            ;   Call between Ltmp528 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp581:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp581
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_e8_32s40b ; -- Begin function __copy_helper_block_e8_32s40b
	.globl	___copy_helper_block_e8_32s40b
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40b
	.p2align	2
___copy_helper_block_e8_32s40b:         ; @__copy_helper_block_e8_32s40b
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
	mov	w2, #7                          ; =0x7
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp582
	brk	#0xc471
Ltmp582:
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clTakeText_block_invoke
___clTakeText_block_invoke:             ; @__clTakeText_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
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
	mov	x0, x1
Lloh1025:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1026:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1027:
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	_objc_retain
	mov	x19, x0
Lloh1028:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh1029:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB56_3
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	lsr	x8, x0, #5
	cmp	x8, #3124
	b.hi	LBB56_3
; %bb.2:
Lloh1030:
	adrp	x8, l__unnamed_cfstring_.119@PAGE
Lloh1031:
	add	x8, x8, l__unnamed_cfstring_.119@PAGEOFF
	str	x8, [sp, #8]
Lloh1032:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh1033:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	str	x0, [sp, #16]
Lloh1034:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGE
Lloh1035:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.554@PAGEOFF]
Lloh1036:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.556@PAGE
Lloh1037:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.556@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1038:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.565@PAGE
Lloh1039:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.565@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	bl	_clAdd
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB56_3:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #24]
Lloh1040:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1041:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1042:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB56_5
; %bb.4:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB56_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1028, Lloh1029
	.loh AdrpLdrGotLdr	Lloh1025, Lloh1026, Lloh1027
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpAdrp	Lloh1034, Lloh1036
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpLdr	Lloh1032, Lloh1033
	.loh AdrpAdd	Lloh1030, Lloh1031
	.loh AdrpLdrGotLdr	Lloh1040, Lloh1041, Lloh1042
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __clLookAgain_block_invoke
___clLookAgain_block_invoke:            ; @__clLookAgain_block_invoke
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
	adrp	x20, _clSeen@PAGE
	ldr	x8, [x20, _clSeen@PAGEOFF]
	ldr	x9, [x0, #32]
	cmp	x8, x9
	b.ne	LBB57_3
; %bb.1:
	mov	x19, x0
	bl	_clLook
	ldr	x0, [x20, _clSeen@PAGEOFF]
	ldr	x8, [x19, #32]
	cmp	x0, x8
	b.ne	LBB57_3
; %bb.2:
	ldr	w8, [x19, #40]
	add	w1, w8, #1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp583
	brk	#0xc471
Ltmp583:
	b	_clLookAgain
LBB57_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke
____logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke: ; @"___logos_method$_ungrouped$SBAlertItemsController$activateAlertItem$_block_invoke"
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #32]
	ldr	w8, [x19, #40]
	cmp	w8, #1
	cset	w2, eq
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.751@PAGE
Lloh1044:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.751@PAGEOFF]
Ltmp530:
	bl	_objc_msgSend
Ltmp531:
; %bb.1:
	ldr	w8, [x19, #40]
Lloh1045:
	adrp	x9, l__unnamed_cfstring_.760@PAGE
Lloh1046:
	add	x9, x9, l__unnamed_cfstring_.760@PAGEOFF
Lloh1047:
	adrp	x10, l__unnamed_cfstring_.757@PAGE
Lloh1048:
	add	x10, x10, l__unnamed_cfstring_.757@PAGEOFF
	cmp	w8, #1
	csel	x8, x10, x9, eq
Ltmp532:
	str	x8, [sp]
Lloh1049:
	adrp	x0, l__unnamed_cfstring_.754@PAGE
Lloh1050:
	add	x0, x0, l__unnamed_cfstring_.754@PAGEOFF
	bl	_rl_log
Ltmp533:
; %bb.2:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB58_3:
Ltmp534:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB58_7
; %bb.4:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp535:
	str	x0, [sp]
Lloh1051:
	adrp	x0, l__unnamed_cfstring_.749@PAGE
Lloh1052:
	add	x0, x0, l__unnamed_cfstring_.749@PAGEOFF
	bl	_rl_log
Ltmp536:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp584
	brk	#0xc471
Ltmp584:
	b	_objc_end_catch
LBB58_6:
Ltmp537:
	mov	x19, x0
	bl	_objc_end_catch
LBB58_7:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpAdd	Lloh1047, Lloh1048
	.loh AdrpAdd	Lloh1045, Lloh1046
	.loh AdrpAdd	Lloh1051, Lloh1052
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table58:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Ltmp530-Lfunc_begin15          ; >> Call Site 1 <<
	.uleb128 Ltmp533-Ltmp530                ;   Call between Ltmp530 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin15          ;     jumps to Ltmp534
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp533-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp535-Ltmp533                ;   Call between Ltmp533 and Ltmp535
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp535-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp536-Ltmp535                ;   Call between Ltmp535 and Ltmp536
	.uleb128 Ltmp537-Lfunc_begin15          ;     jumps to Ltmp537
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp536-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Lfunc_end15-Ltmp536            ;   Call between Ltmp536 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp585:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp585
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_CLPanel           ; @"OBJC_CLASS_$_CLPanel"
	.p2align	3, 0x0
_OBJC_CLASS_$_CLPanel:
	.quad	_OBJC_METACLASS_$_CLPanel@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_CLPanel@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIVisualEffectView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_UIBlurEffect

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"effectWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.3
_OBJC_SELECTOR_REFERENCES_.3:
	.quad	l_OBJC_METH_VAR_NAME_.2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"initWithEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.12"
_OBJC_CLASSLIST_REFERENCES_$_.12:
	.quad	_OBJC_CLASS_$_UIView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"tertiaryLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.22"
_OBJC_CLASSLIST_REFERENCES_$_.22:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"ClipLog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.25"
_OBJC_CLASSLIST_REFERENCES_$_.25:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.30"
_OBJC_CLASSLIST_REFERENCES_$_.30:
	.quad	_OBJC_CLASS_$_UIButton

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"buttonWithType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"cl_close:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.37"
_OBJC_CLASSLIST_REFERENCES_$_.37:
	.quad	_OBJC_CLASS_$_UISwipeGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"setDirection:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.44"
_OBJC_CLASSLIST_REFERENCES_$_.44:
	.quad	_OBJC_CLASS_$_UITableView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"initWithFrame:style:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"setTable:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"table"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"setRowHeight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setLayoutMargins:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setDataSource:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setDelegate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

.zerofill __DATA,__bss,_clSwipes,8,3    ; @clSwipes
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"indexOfObjectIdenticalTo:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @"gestureRecognizerShouldBegin:.up"
"_gestureRecognizerShouldBegin:.up":
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	3                               ; 0x3
	.long	2                               ; 0x2

.zerofill __DATA,__bss,_clOpen,1,0      ; @clOpen
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"screens"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"fixedCoordinateSpace"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"convertPoint:toCoordinateSpace:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.80"
_OBJC_CLASSLIST_REFERENCES_$_.80:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"systemUIScenesCoordinator"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"inputUISceneController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"displayIdentity"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"pointInScreenFixedCoordinateSpace:isInsideKeyboardContentOnDisplay:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"[ClipLog] swipe up on the keyboard from %.0f,%.0f, orientation %ld"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	66                              ; 0x42

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"[ClipLog] keyboard swipe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"[ClipLog] panel: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_clRecent,8,3    ; @clRecent
.zerofill __DATA,__bss,_clKept,8,3      ; @clKept
	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"Recent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"Nothing copied yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	18                              ; 0x12

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.107
l_.str.107:
	.short	9733                            ; 0x2605
	.short	32                              ; 0x20
	.short	70                              ; 0x46
	.short	97                              ; 0x61
	.short	118                             ; 0x76
	.short	111                             ; 0x6f
	.short	117                             ; 0x75
	.short	114                             ; 0x72
	.short	105                             ; 0x69
	.short	116                             ; 0x74
	.short	101                             ; 0x65
	.short	115                             ; 0x73
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.107
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"file"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__TEXT,__cstring,cstring_literals
l_.str.115:                             ; @.str.115
	.asciz	"image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.116
l__unnamed_cfstring_.116:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.115
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.118:                             ; @.str.118
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.119
l__unnamed_cfstring_.119:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.118
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"dequeueReusableCellWithIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.122"
_OBJC_CLASSLIST_REFERENCES_$_.122:
	.quad	_OBJC_CLASS_$_UITableViewCell

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"initWithStyle:reuseIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"textLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.126
_OBJC_SELECTOR_REFERENCES_.126:
	.quad	l_OBJC_METH_VAR_NAME_.125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"detailTextLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"systemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"secondaryLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.134
_OBJC_SELECTOR_REFERENCES_.134:
	.quad	l_OBJC_METH_VAR_NAME_.133

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.136
_OBJC_SELECTOR_REFERENCES_.136:
	.quad	l_OBJC_METH_VAR_NAME_.135

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.137"
_OBJC_CLASSLIST_REFERENCES_$_.137:
	.quad	_OBJC_CLASS_$_NSDateFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"date"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.141"
_OBJC_CLASSLIST_REFERENCES_$_.141:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"localizedStringFromDate:dateStyle:timeStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

.zerofill __DATA,__bss,_clThumbs,8,3    ; @clThumbs
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.148"
_OBJC_CLASSLIST_REFERENCES_$_.148:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"imageWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"size"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.152
_OBJC_SELECTOR_REFERENCES_.152:
	.quad	l_OBJC_METH_VAR_NAME_.151

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"imageByPreparingThumbnailOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"imageView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.158
_OBJC_SELECTOR_REFERENCES_.158:
	.quad	l_OBJC_METH_VAR_NAME_.157

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.160
_OBJC_SELECTOR_REFERENCES_.160:
	.quad	l_OBJC_METH_VAR_NAME_.159

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"Image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	5                               ; 0x5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.164"
_OBJC_CLASSLIST_REFERENCES_$_.164:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"%@, %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	6                               ; 0x6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.168"
_OBJC_CLASSLIST_REFERENCES_$_.168:
	.quad	_OBJC_CLASS_$_NSByteCountFormatter

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"longLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"stringFromByteCount:countStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.176:              ; @OBJC_METH_VAR_NAME_.176
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.177
_OBJC_SELECTOR_REFERENCES_.177:
	.quad	l_OBJC_METH_VAR_NAME_.176

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.179
_OBJC_SELECTOR_REFERENCES_.179:
	.quad	l_OBJC_METH_VAR_NAME_.178

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"substringToIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.181
_OBJC_SELECTOR_REFERENCES_.181:
	.quad	l_OBJC_METH_VAR_NAME_.180

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"[ClipLog] row: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.185:              ; @OBJC_METH_VAR_NAME_.185
	.asciz	"deselectRowAtIndexPath:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.186
_OBJC_SELECTOR_REFERENCES_.186:
	.quad	l_OBJC_METH_VAR_NAME_.185

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"ClipLog"

l_.str.188:                             ; @.str.188
	.asciz	"paste"

l_.str.189:                             ; @.str.189
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.189
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	"___45-[CLPanel tableView:didSelectRowAtIndexPath:]_block_invoke"@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.191:                             ; @.str.191
	.asciz	"[ClipLog] pick: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.192
l__unnamed_cfstring_.192:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.191
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.193:              ; @OBJC_METH_VAR_NAME_.193
	.asciz	"section"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.194
_OBJC_SELECTOR_REFERENCES_.194:
	.quad	l_OBJC_METH_VAR_NAME_.193

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.195"
_OBJC_CLASSLIST_REFERENCES_$_.195:
	.quad	_OBJC_CLASS_$_UIContextualAction

	.section	__TEXT,__cstring,cstring_literals
l_.str.197:                             ; @.str.197
	.asciz	"Delete"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.198
l__unnamed_cfstring_.198:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.197
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.199:              ; @OBJC_METH_VAR_NAME_.199
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.200
_OBJC_SELECTOR_REFERENCES_.200:
	.quad	l_OBJC_METH_VAR_NAME_.199

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"reloadData"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.202
_OBJC_SELECTOR_REFERENCES_.202:
	.quad	l_OBJC_METH_VAR_NAME_.201

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"v32@?0@\"UIContextualAction\"8@\"UIView\"16@?<v@?B>24"

	.private_extern	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l" ; @"__block_descriptor_49_e8_32s40s_e49_v32\01?0\01\22UIContextualAction\228\01\22UIView\2216\01?<v\01?B>24l"
	.section	__DATA,__const
	.globl	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"
	.weak_def_can_be_hidden	"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l"
	.p2align	3, 0x0
"___block_descriptor_49_e8_32s40s_e49_v32?0\"UIContextualAction\"8\"UIView\"16?<v?B>24l":
	.quad	0                               ; 0x0
	.quad	49                              ; 0x31
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.203
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.204:              ; @OBJC_METH_VAR_NAME_.204
	.asciz	"contextualActionWithStyle:title:handler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.205
_OBJC_SELECTOR_REFERENCES_.205:
	.quad	l_OBJC_METH_VAR_NAME_.204

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.207
l_.str.207:
	.short	9734                            ; 0x2606
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.207
	.quad	1                               ; 0x1

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.210
l_.str.210:
	.short	9733                            ; 0x2605
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.210
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.213:              ; @OBJC_METH_VAR_NAME_.213
	.asciz	"insertObject:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.214
_OBJC_SELECTOR_REFERENCES_.214:
	.quad	l_OBJC_METH_VAR_NAME_.213

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.215"
_OBJC_CLASSLIST_REFERENCES_$_.215:
	.quad	_OBJC_CLASS_$_UISwipeActionsConfiguration

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.216"
_OBJC_CLASSLIST_REFERENCES_$_.216:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"configurationWithActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.private_extern	_OBJC_IVAR_$_CLPanel._table ; @"OBJC_IVAR_$_CLPanel._table"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_CLPanel._table
	.p2align	2, 0x0
_OBJC_IVAR_$_CLPanel._table:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"CLPanel"

l_OBJC_CLASS_NAME_.221:                 ; @OBJC_CLASS_NAME_.221
	.asciz	"UITableViewDataSource"

l_OBJC_CLASS_NAME_.222:                 ; @OBJC_CLASS_NAME_.222
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.225:              ; @OBJC_METH_VAR_TYPE_.225
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.227:              ; @OBJC_METH_VAR_TYPE_.227
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.229:              ; @OBJC_METH_VAR_TYPE_.229
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.231:              ; @OBJC_METH_VAR_TYPE_.231
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.233:              ; @OBJC_METH_VAR_TYPE_.233
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.235:              ; @OBJC_METH_VAR_TYPE_.235
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.237:              ; @OBJC_METH_VAR_TYPE_.237
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.241:              ; @OBJC_METH_VAR_TYPE_.241
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.244:              ; @OBJC_METH_VAR_TYPE_.244
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.245:              ; @OBJC_METH_VAR_NAME_.245
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.247:              ; @OBJC_METH_VAR_TYPE_.247
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.249:              ; @OBJC_METH_VAR_TYPE_.249
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.223
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.224
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.226
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.228
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.230
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.234
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.239
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.240
	.quad	l_OBJC_METH_VAR_TYPE_.241
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.242
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.243
	.quad	l_OBJC_METH_VAR_TYPE_.244
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.245
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.248
	.quad	l_OBJC_METH_VAR_TYPE_.249
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.250
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.251
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.252
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.253
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.254:             ; @OBJC_PROP_NAME_ATTR_.254
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.255:             ; @OBJC_PROP_NAME_ATTR_.255
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.256:             ; @OBJC_PROP_NAME_ATTR_.256
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.257:             ; @OBJC_PROP_NAME_ATTR_.257
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.258:             ; @OBJC_PROP_NAME_ATTR_.258
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.259:             ; @OBJC_PROP_NAME_ATTR_.259
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.260:             ; @OBJC_PROP_NAME_ATTR_.260
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.254
	.quad	l_OBJC_PROP_NAME_ATTR_.255
	.quad	l_OBJC_PROP_NAME_ATTR_.256
	.quad	l_OBJC_PROP_NAME_ATTR_.257
	.quad	l_OBJC_PROP_NAME_ATTR_.258
	.quad	l_OBJC_PROP_NAME_ATTR_.259
	.quad	l_OBJC_PROP_NAME_ATTR_.260

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.261:              ; @OBJC_METH_VAR_TYPE_.261
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.262:              ; @OBJC_METH_VAR_TYPE_.262
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	l_OBJC_METH_VAR_TYPE_.261
	.quad	l_OBJC_METH_VAR_TYPE_.241
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.244
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	l_OBJC_METH_VAR_TYPE_.249
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	l_OBJC_METH_VAR_TYPE_.262
	.quad	l_OBJC_METH_VAR_TYPE_.262

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.222
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject
	.quad	0
	.quad	__OBJC_$_PROP_LIST_NSObject
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_NSObject ; @"_OBJC_LABEL_PROTOCOL_$_NSObject"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_NSObject:
	.quad	__OBJC_PROTOCOL_$_NSObject

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UITableViewDataSource"
__OBJC_$_PROTOCOL_REFS_UITableViewDataSource:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"tableView:numberOfRowsInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.264:              ; @OBJC_METH_VAR_TYPE_.264
	.asciz	"q32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"tableView:cellForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.266:              ; @OBJC_METH_VAR_TYPE_.266
	.asciz	"@32@0:8@16@24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.263
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"numberOfSectionsInTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.268:              ; @OBJC_METH_VAR_TYPE_.268
	.asciz	"q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.269:              ; @OBJC_METH_VAR_NAME_.269
	.asciz	"tableView:titleForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.270:              ; @OBJC_METH_VAR_TYPE_.270
	.asciz	"@32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"tableView:titleForFooterInSection:"

l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"tableView:canEditRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.273:              ; @OBJC_METH_VAR_TYPE_.273
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"tableView:canMoveRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.275:              ; @OBJC_METH_VAR_NAME_.275
	.asciz	"sectionIndexTitlesForTableView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.276:              ; @OBJC_METH_VAR_TYPE_.276
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.277:              ; @OBJC_METH_VAR_NAME_.277
	.asciz	"tableView:sectionForSectionIndexTitle:atIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.278:              ; @OBJC_METH_VAR_TYPE_.278
	.asciz	"q40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.279:              ; @OBJC_METH_VAR_NAME_.279
	.asciz	"tableView:commitEditingStyle:forRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.280:              ; @OBJC_METH_VAR_TYPE_.280
	.asciz	"v40@0:8@16q24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.281:              ; @OBJC_METH_VAR_NAME_.281
	.asciz	"tableView:moveRowAtIndexPath:toIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.282:              ; @OBJC_METH_VAR_TYPE_.282
	.asciz	"v40@0:8@16@24@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource:
	.long	24                              ; 0x18
	.long	9                               ; 0x9
	.quad	l_OBJC_METH_VAR_NAME_.267
	.quad	l_OBJC_METH_VAR_TYPE_.268
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.269
	.quad	l_OBJC_METH_VAR_TYPE_.270
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.271
	.quad	l_OBJC_METH_VAR_TYPE_.270
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.272
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.274
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.275
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.277
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.279
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.281
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.283:              ; @OBJC_METH_VAR_TYPE_.283
	.asciz	"q32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.284:              ; @OBJC_METH_VAR_TYPE_.284
	.asciz	"@\"UITableViewCell\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.285:              ; @OBJC_METH_VAR_TYPE_.285
	.asciz	"q24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.286:              ; @OBJC_METH_VAR_TYPE_.286
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.287:              ; @OBJC_METH_VAR_TYPE_.287
	.asciz	"B32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.288:              ; @OBJC_METH_VAR_TYPE_.288
	.asciz	"@\"NSArray\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.289:              ; @OBJC_METH_VAR_TYPE_.289
	.asciz	"q40@0:8@\"UITableView\"16@\"NSString\"24q32"

l_OBJC_METH_VAR_TYPE_.290:              ; @OBJC_METH_VAR_TYPE_.290
	.asciz	"v40@0:8@\"UITableView\"16q24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.291:              ; @OBJC_METH_VAR_TYPE_.291
	.asciz	"v40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource:
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	l_OBJC_METH_VAR_TYPE_.284
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	l_OBJC_METH_VAR_TYPE_.289
	.quad	l_OBJC_METH_VAR_TYPE_.290
	.quad	l_OBJC_METH_VAR_TYPE_.291

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDataSource ; @"_OBJC_PROTOCOL_$_UITableViewDataSource"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDataSource
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDataSource
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDataSource:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.221
	.quad	__OBJC_$_PROTOCOL_REFS_UITableViewDataSource
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_UITableViewDataSource
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDataSource
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDataSource
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource ; @"_OBJC_LABEL_PROTOCOL_$_UITableViewDataSource"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource:
	.quad	__OBJC_PROTOCOL_$_UITableViewDataSource

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.292:                 ; @OBJC_CLASS_NAME_.292
	.asciz	"UITableViewDelegate"

l_OBJC_CLASS_NAME_.293:                 ; @OBJC_CLASS_NAME_.293
	.asciz	"UIScrollViewDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	"scrollViewDidScroll:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.295:              ; @OBJC_METH_VAR_TYPE_.295
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.296:              ; @OBJC_METH_VAR_NAME_.296
	.asciz	"scrollViewDidZoom:"

l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"scrollViewWillBeginDragging:"

l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"scrollViewWillEndDragging:withVelocity:targetContentOffset:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.299:              ; @OBJC_METH_VAR_TYPE_.299
	.asciz	"v48@0:8@16{CGPoint=dd}24N^{CGPoint=dd}40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"scrollViewDidEndDragging:willDecelerate:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.301:              ; @OBJC_METH_VAR_TYPE_.301
	.asciz	"v28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"scrollViewWillBeginDecelerating:"

l_OBJC_METH_VAR_NAME_.303:              ; @OBJC_METH_VAR_NAME_.303
	.asciz	"scrollViewDidEndDecelerating:"

l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"scrollViewDidEndScrollingAnimation:"

l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"viewForZoomingInScrollView:"

l_OBJC_METH_VAR_NAME_.306:              ; @OBJC_METH_VAR_NAME_.306
	.asciz	"scrollViewWillBeginZooming:withView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.307:              ; @OBJC_METH_VAR_TYPE_.307
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"scrollViewDidEndZooming:withView:atScale:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.309:              ; @OBJC_METH_VAR_TYPE_.309
	.asciz	"v40@0:8@16@24d32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"scrollViewShouldScrollToTop:"

l_OBJC_METH_VAR_NAME_.311:              ; @OBJC_METH_VAR_NAME_.311
	.asciz	"scrollViewDidScrollToTop:"

l_OBJC_METH_VAR_NAME_.312:              ; @OBJC_METH_VAR_NAME_.312
	.asciz	"scrollViewDidChangeAdjustedContentInset:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_.294
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.296
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.297
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.298
	.quad	l_OBJC_METH_VAR_TYPE_.299
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.300
	.quad	l_OBJC_METH_VAR_TYPE_.301
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.302
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.303
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.304
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.305
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.306
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.308
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.310
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.311
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.312
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.313:              ; @OBJC_METH_VAR_TYPE_.313
	.asciz	"v24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.314:              ; @OBJC_METH_VAR_TYPE_.314
	.asciz	"v48@0:8@\"UIScrollView\"16{CGPoint=dd}24N^{CGPoint=dd}40"

l_OBJC_METH_VAR_TYPE_.315:              ; @OBJC_METH_VAR_TYPE_.315
	.asciz	"v28@0:8@\"UIScrollView\"16B24"

l_OBJC_METH_VAR_TYPE_.316:              ; @OBJC_METH_VAR_TYPE_.316
	.asciz	"@\"UIView\"24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.317:              ; @OBJC_METH_VAR_TYPE_.317
	.asciz	"v32@0:8@\"UIScrollView\"16@\"UIView\"24"

l_OBJC_METH_VAR_TYPE_.318:              ; @OBJC_METH_VAR_TYPE_.318
	.asciz	"v40@0:8@\"UIScrollView\"16@\"UIView\"24d32"

l_OBJC_METH_VAR_TYPE_.319:              ; @OBJC_METH_VAR_TYPE_.319
	.asciz	"B24@0:8@\"UIScrollView\"16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.314
	.quad	l_OBJC_METH_VAR_TYPE_.315
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.316
	.quad	l_OBJC_METH_VAR_TYPE_.317
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	l_OBJC_METH_VAR_TYPE_.319
	.quad	l_OBJC_METH_VAR_TYPE_.313
	.quad	l_OBJC_METH_VAR_TYPE_.313

	.private_extern	__OBJC_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIScrollViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.293
	.quad	__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UITableViewDelegate"
__OBJC_$_PROTOCOL_REFS_UITableViewDelegate:
	.quad	2                               ; 0x2
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.320:              ; @OBJC_METH_VAR_NAME_.320
	.asciz	"tableView:willDisplayCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.321:              ; @OBJC_METH_VAR_NAME_.321
	.asciz	"tableView:willDisplayHeaderView:forSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.322:              ; @OBJC_METH_VAR_TYPE_.322
	.asciz	"v40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"tableView:willDisplayFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.324:              ; @OBJC_METH_VAR_NAME_.324
	.asciz	"tableView:didEndDisplayingCell:forRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"tableView:didEndDisplayingHeaderView:forSection:"

l_OBJC_METH_VAR_NAME_.326:              ; @OBJC_METH_VAR_NAME_.326
	.asciz	"tableView:didEndDisplayingFooterView:forSection:"

l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"tableView:heightForRowAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.328:              ; @OBJC_METH_VAR_TYPE_.328
	.asciz	"d32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"tableView:heightForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.330:              ; @OBJC_METH_VAR_TYPE_.330
	.asciz	"d32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.331:              ; @OBJC_METH_VAR_NAME_.331
	.asciz	"tableView:heightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"tableView:estimatedHeightForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"tableView:estimatedHeightForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"tableView:estimatedHeightForFooterInSection:"

l_OBJC_METH_VAR_NAME_.335:              ; @OBJC_METH_VAR_NAME_.335
	.asciz	"tableView:viewForHeaderInSection:"

l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"tableView:viewForFooterInSection:"

l_OBJC_METH_VAR_NAME_.337:              ; @OBJC_METH_VAR_NAME_.337
	.asciz	"tableView:accessoryTypeForRowWithIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.338:              ; @OBJC_METH_VAR_TYPE_.338
	.asciz	"q32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"tableView:accessoryButtonTappedForRowWithIndexPath:"

l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"tableView:shouldHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"tableView:didHighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.342:              ; @OBJC_METH_VAR_NAME_.342
	.asciz	"tableView:didUnhighlightRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.343:              ; @OBJC_METH_VAR_NAME_.343
	.asciz	"tableView:willSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"tableView:willDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"tableView:didSelectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.346:              ; @OBJC_METH_VAR_NAME_.346
	.asciz	"tableView:didDeselectRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"tableView:canPerformPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.348:              ; @OBJC_METH_VAR_NAME_.348
	.asciz	"tableView:performPrimaryActionForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"tableView:editingStyleForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"tableView:titleForDeleteConfirmationButtonForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"tableView:editActionsForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"tableView:leadingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"tableView:shouldIndentWhileEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"tableView:willBeginEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"tableView:didEndEditingRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"tableView:targetIndexPathForMoveFromRowAtIndexPath:toProposedIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.358:              ; @OBJC_METH_VAR_TYPE_.358
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"tableView:indentationLevelForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"tableView:shouldShowMenuForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"tableView:canPerformAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.362:              ; @OBJC_METH_VAR_TYPE_.362
	.asciz	"B48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"tableView:performAction:forRowAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.364:              ; @OBJC_METH_VAR_TYPE_.364
	.asciz	"v48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"tableView:canFocusRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.366:              ; @OBJC_METH_VAR_NAME_.366
	.asciz	"tableView:shouldUpdateFocusInContext:"

l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"tableView:didUpdateFocusInContext:withAnimationCoordinator:"

l_OBJC_METH_VAR_NAME_.368:              ; @OBJC_METH_VAR_NAME_.368
	.asciz	"indexPathForPreferredFocusedViewInTableView:"

l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"tableView:selectionFollowsFocusForRowAtIndexPath:"

l_OBJC_METH_VAR_NAME_.370:              ; @OBJC_METH_VAR_NAME_.370
	.asciz	"tableView:shouldSpringLoadRowAtIndexPath:withContext:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.371:              ; @OBJC_METH_VAR_TYPE_.371
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.372:              ; @OBJC_METH_VAR_NAME_.372
	.asciz	"tableView:shouldBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"tableView:didBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"tableViewDidEndMultipleSelectionInteraction:"

l_OBJC_METH_VAR_NAME_.375:              ; @OBJC_METH_VAR_NAME_.375
	.asciz	"tableView:contextMenuConfigurationForRowAtIndexPath:point:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.376:              ; @OBJC_METH_VAR_TYPE_.376
	.asciz	"@48@0:8@16@24{CGPoint=dd}32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.377:              ; @OBJC_METH_VAR_NAME_.377
	.asciz	"tableView:previewForHighlightingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.378:              ; @OBJC_METH_VAR_NAME_.378
	.asciz	"tableView:previewForDismissingContextMenuWithConfiguration:"

l_OBJC_METH_VAR_NAME_.379:              ; @OBJC_METH_VAR_NAME_.379
	.asciz	"tableView:willPerformPreviewActionForMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.380:              ; @OBJC_METH_VAR_NAME_.380
	.asciz	"tableView:willDisplayContextMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"tableView:willEndContextMenuInteractionWithConfiguration:animator:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate:
	.long	24                              ; 0x18
	.long	53                              ; 0x35
	.quad	l_OBJC_METH_VAR_NAME_.320
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.321
	.quad	l_OBJC_METH_VAR_TYPE_.322
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.323
	.quad	l_OBJC_METH_VAR_TYPE_.322
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.324
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.325
	.quad	l_OBJC_METH_VAR_TYPE_.322
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.326
	.quad	l_OBJC_METH_VAR_TYPE_.322
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.328
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.331
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.332
	.quad	l_OBJC_METH_VAR_TYPE_.328
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.333
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.334
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.335
	.quad	l_OBJC_METH_VAR_TYPE_.270
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.336
	.quad	l_OBJC_METH_VAR_TYPE_.270
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.337
	.quad	l_OBJC_METH_VAR_TYPE_.338
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.339
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.340
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.341
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.342
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.343
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.344
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.345
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.346
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.347
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.348
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_.338
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.350
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.351
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.352
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.353
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.354
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.355
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.356
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.357
	.quad	l_OBJC_METH_VAR_TYPE_.358
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.359
	.quad	l_OBJC_METH_VAR_TYPE_.338
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.360
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.361
	.quad	l_OBJC_METH_VAR_TYPE_.362
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.363
	.quad	l_OBJC_METH_VAR_TYPE_.364
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.365
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.366
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.367
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.368
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.369
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.370
	.quad	l_OBJC_METH_VAR_TYPE_.371
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.372
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.373
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.374
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.375
	.quad	l_OBJC_METH_VAR_TYPE_.376
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.377
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.378
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.379
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.380
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.381
	.quad	l_OBJC_METH_VAR_TYPE_.282
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.382:              ; @OBJC_METH_VAR_TYPE_.382
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewCell\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.383:              ; @OBJC_METH_VAR_TYPE_.383
	.asciz	"v40@0:8@\"UITableView\"16@\"UIView\"24q32"

l_OBJC_METH_VAR_TYPE_.384:              ; @OBJC_METH_VAR_TYPE_.384
	.asciz	"d32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.385:              ; @OBJC_METH_VAR_TYPE_.385
	.asciz	"d32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.386:              ; @OBJC_METH_VAR_TYPE_.386
	.asciz	"@\"UIView\"32@0:8@\"UITableView\"16q24"

l_OBJC_METH_VAR_TYPE_.387:              ; @OBJC_METH_VAR_TYPE_.387
	.asciz	"q32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.388:              ; @OBJC_METH_VAR_TYPE_.388
	.asciz	"v32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.389:              ; @OBJC_METH_VAR_TYPE_.389
	.asciz	"@\"NSIndexPath\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.390:              ; @OBJC_METH_VAR_TYPE_.390
	.asciz	"@\"NSString\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.391:              ; @OBJC_METH_VAR_TYPE_.391
	.asciz	"@\"NSArray\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.392:              ; @OBJC_METH_VAR_TYPE_.392
	.asciz	"@\"UISwipeActionsConfiguration\"32@0:8@\"UITableView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.393:              ; @OBJC_METH_VAR_TYPE_.393
	.asciz	"@\"NSIndexPath\"40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.394:              ; @OBJC_METH_VAR_TYPE_.394
	.asciz	"B48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.395:              ; @OBJC_METH_VAR_TYPE_.395
	.asciz	"v48@0:8@\"UITableView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.396:              ; @OBJC_METH_VAR_TYPE_.396
	.asciz	"B32@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24"

l_OBJC_METH_VAR_TYPE_.397:              ; @OBJC_METH_VAR_TYPE_.397
	.asciz	"v40@0:8@\"UITableView\"16@\"UITableViewFocusUpdateContext\"24@\"UIFocusAnimationCoordinator\"32"

l_OBJC_METH_VAR_TYPE_.398:              ; @OBJC_METH_VAR_TYPE_.398
	.asciz	"@\"NSIndexPath\"24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.399:              ; @OBJC_METH_VAR_TYPE_.399
	.asciz	"B40@0:8@\"UITableView\"16@\"NSIndexPath\"24@\"<UISpringLoadedInteractionContext>\"32"

l_OBJC_METH_VAR_TYPE_.400:              ; @OBJC_METH_VAR_TYPE_.400
	.asciz	"v24@0:8@\"UITableView\"16"

l_OBJC_METH_VAR_TYPE_.401:              ; @OBJC_METH_VAR_TYPE_.401
	.asciz	"@\"UIContextMenuConfiguration\"48@0:8@\"UITableView\"16@\"NSIndexPath\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.402:              ; @OBJC_METH_VAR_TYPE_.402
	.asciz	"@\"UITargetedPreview\"32@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24"

l_OBJC_METH_VAR_TYPE_.403:              ; @OBJC_METH_VAR_TYPE_.403
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionCommitAnimating>\"32"

l_OBJC_METH_VAR_TYPE_.404:              ; @OBJC_METH_VAR_TYPE_.404
	.asciz	"v40@0:8@\"UITableView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionAnimating>\"32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.389
	.quad	l_OBJC_METH_VAR_TYPE_.389
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	l_OBJC_METH_VAR_TYPE_.391
	.quad	l_OBJC_METH_VAR_TYPE_.392
	.quad	l_OBJC_METH_VAR_TYPE_.392
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.394
	.quad	l_OBJC_METH_VAR_TYPE_.395
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.quad	l_OBJC_METH_VAR_TYPE_.397
	.quad	l_OBJC_METH_VAR_TYPE_.398
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.399
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.388
	.quad	l_OBJC_METH_VAR_TYPE_.400
	.quad	l_OBJC_METH_VAR_TYPE_.401
	.quad	l_OBJC_METH_VAR_TYPE_.402
	.quad	l_OBJC_METH_VAR_TYPE_.402
	.quad	l_OBJC_METH_VAR_TYPE_.403
	.quad	l_OBJC_METH_VAR_TYPE_.404
	.quad	l_OBJC_METH_VAR_TYPE_.404

	.private_extern	__OBJC_PROTOCOL_$_UITableViewDelegate ; @"_OBJC_PROTOCOL_$_UITableViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITableViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UITableViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITableViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.292
	.quad	__OBJC_$_PROTOCOL_REFS_UITableViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITableViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UITableViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UITableViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UITableViewDelegate

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.405:                 ; @OBJC_CLASS_NAME_.405
	.asciz	"UIGestureRecognizerDelegate"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"gestureRecognizerShouldBegin:"

l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.408:              ; @OBJC_METH_VAR_NAME_.408
	.asciz	"gestureRecognizer:shouldRequireFailureOfGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:"

l_OBJC_METH_VAR_NAME_.410:              ; @OBJC_METH_VAR_NAME_.410
	.asciz	"gestureRecognizer:shouldReceiveTouch:"

l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"gestureRecognizer:shouldReceivePress:"

l_OBJC_METH_VAR_NAME_.412:              ; @OBJC_METH_VAR_NAME_.412
	.asciz	"gestureRecognizer:shouldReceiveEvent:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate:
	.long	24                              ; 0x18
	.long	7                               ; 0x7
	.quad	l_OBJC_METH_VAR_NAME_.406
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.407
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.408
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.409
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.410
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.411
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.412
	.quad	l_OBJC_METH_VAR_TYPE_.273
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.413:              ; @OBJC_METH_VAR_TYPE_.413
	.asciz	"B24@0:8@\"UIGestureRecognizer\"16"

l_OBJC_METH_VAR_TYPE_.414:              ; @OBJC_METH_VAR_TYPE_.414
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIGestureRecognizer\"24"

l_OBJC_METH_VAR_TYPE_.415:              ; @OBJC_METH_VAR_TYPE_.415
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UITouch\"24"

l_OBJC_METH_VAR_TYPE_.416:              ; @OBJC_METH_VAR_TYPE_.416
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIPress\"24"

l_OBJC_METH_VAR_TYPE_.417:              ; @OBJC_METH_VAR_TYPE_.417
	.asciz	"B32@0:8@\"UIGestureRecognizer\"16@\"UIEvent\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.413
	.quad	l_OBJC_METH_VAR_TYPE_.414
	.quad	l_OBJC_METH_VAR_TYPE_.414
	.quad	l_OBJC_METH_VAR_TYPE_.414
	.quad	l_OBJC_METH_VAR_TYPE_.415
	.quad	l_OBJC_METH_VAR_TYPE_.416
	.quad	l_OBJC_METH_VAR_TYPE_.417

	.private_extern	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate ; @"_OBJC_PROTOCOL_$_UIGestureRecognizerDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.405
	.quad	__OBJC_$_PROTOCOL_REFS_UIGestureRecognizerDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIGestureRecognizerDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UIGestureRecognizerDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate:
	.quad	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_CLPanel"
__OBJC_CLASS_PROTOCOLS_$_CLPanel:
	.quad	3                               ; 0x3
	.quad	__OBJC_PROTOCOL_$_UITableViewDataSource
	.quad	__OBJC_PROTOCOL_$_UITableViewDelegate
	.quad	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_CLPanel"
__OBJC_METACLASS_RO_$_CLPanel:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	__OBJC_CLASS_PROTOCOLS_$_CLPanel
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_CLPanel       ; @"OBJC_METACLASS_$_CLPanel"
	.p2align	3, 0x0
_OBJC_METACLASS_$_CLPanel:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_CLPanel@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\001"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.418:              ; @OBJC_METH_VAR_TYPE_.418
	.asciz	"@48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"cl_keyboard:"

l_OBJC_METH_VAR_NAME_.420:              ; @OBJC_METH_VAR_NAME_.420
	.asciz	"cl_swiped:"

l_OBJC_METH_VAR_NAME_.421:              ; @OBJC_METH_VAR_NAME_.421
	.asciz	".cxx_destruct"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.422:              ; @OBJC_METH_VAR_TYPE_.422
	.asciz	"v16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_CLPanel"
__OBJC_$_INSTANCE_METHODS_CLPanel:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_.418
	.quad	"-[CLPanel initWithFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.33
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	"-[CLPanel cl_close:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.406
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[CLPanel gestureRecognizerShouldBegin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.419
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	"-[CLPanel cl_keyboard:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.420
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	"-[CLPanel cl_swiped:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.267
	.quad	l_OBJC_METH_VAR_TYPE_.268
	.quad	"-[CLPanel numberOfSectionsInTableView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.263
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	"-[CLPanel tableView:numberOfRowsInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.269
	.quad	l_OBJC_METH_VAR_TYPE_.270
	.quad	"-[CLPanel tableView:titleForHeaderInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	"-[CLPanel tableView:cellForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.345
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.quad	"-[CLPanel tableView:didSelectRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.353
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	"-[CLPanel tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.49
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	"-[CLPanel table]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.47
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	"-[CLPanel setTable:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.421
	.quad	l_OBJC_METH_VAR_TYPE_.422
	.quad	"-[CLPanel .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.423:              ; @OBJC_METH_VAR_NAME_.423
	.asciz	"_table"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.424:              ; @OBJC_METH_VAR_TYPE_.424
	.asciz	"@\"UITableView\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_CLPanel"
__OBJC_$_INSTANCE_VARIABLES_CLPanel:
	.long	32                              ; 0x20
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_CLPanel._table
	.quad	l_OBJC_METH_VAR_NAME_.423
	.quad	l_OBJC_METH_VAR_TYPE_.424
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.425:             ; @OBJC_PROP_NAME_ATTR_.425
	.asciz	"table"

l_OBJC_PROP_NAME_ATTR_.426:             ; @OBJC_PROP_NAME_ATTR_.426
	.asciz	"T@\"UITableView\",&,N,V_table"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_CLPanel"
__OBJC_$_PROP_LIST_CLPanel:
	.long	16                              ; 0x10
	.long	5                               ; 0x5
	.quad	l_OBJC_PROP_NAME_ATTR_.425
	.quad	l_OBJC_PROP_NAME_ATTR_.426
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.254
	.quad	l_OBJC_PROP_NAME_ATTR_.255
	.quad	l_OBJC_PROP_NAME_ATTR_.256
	.quad	l_OBJC_PROP_NAME_ATTR_.257
	.quad	l_OBJC_PROP_NAME_ATTR_.258
	.quad	l_OBJC_PROP_NAME_ATTR_.259
	.quad	l_OBJC_PROP_NAME_ATTR_.260

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_CLPanel"
__OBJC_CLASS_RO_$_CLPanel:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	16                              ; 0x10
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_CLPanel@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_CLPanel
	.quad	__OBJC_$_INSTANCE_VARIABLES_CLPanel
	.quad	0
	.quad	__OBJC_$_PROP_LIST_CLPanel

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.427"
_OBJC_CLASSLIST_REFERENCES_$_.427:
	.quad	_OBJC_CLASS_$_NSCache

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"setCountLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.429
_OBJC_SELECTOR_REFERENCES_.429:
	.quad	l_OBJC_METH_VAR_NAME_.428

.zerofill __DATA,__bss,__logosLocalCtor_09f4a972.t1,4,2 ; @_logosLocalCtor_09f4a972.t1
.zerofill __DATA,__bss,__logosLocalCtor_09f4a972.t2,4,2 ; @_logosLocalCtor_09f4a972.t2
	.section	__TEXT,__cstring,cstring_literals
l_.str.430:                             ; @.str.430
	.asciz	"com.apple.pasteboard.notify.changed"

l_.str.431:                             ; @.str.431
	.asciz	"v12@?0i8"

	.private_extern	"___block_descriptor_32_e8_v12?0i8l" ; @"__block_descriptor_32_e8_v12\01?0i8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_v12?0i8l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_v12?0i8l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_v12?0i8l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.431
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.433
___block_literal_global.433:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_09f4a972_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_v12?0i8l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	"late"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @clSeen
_clSeen:
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"com.34306.cliplog.toggle"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.437
___block_literal_global.437:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_09f4a972_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_v12?0i8l"

	.p2align	3, 0x0                          ; @__block_literal_global.439
___block_literal_global.439:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_09f4a972_block_invoke_3@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.440"
_OBJC_CLASSLIST_REFERENCES_$_.440:
	.quad	_OBJC_CLASS_$_UIPasteboard

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.441:              ; @OBJC_METH_VAR_NAME_.441
	.asciz	"generalPasteboard"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.442
_OBJC_SELECTOR_REFERENCES_.442:
	.quad	l_OBJC_METH_VAR_NAME_.441

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.443:              ; @OBJC_METH_VAR_NAME_.443
	.asciz	"changeCount"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.444
_OBJC_SELECTOR_REFERENCES_.444:
	.quad	l_OBJC_METH_VAR_NAME_.443

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.446
___block_literal_global.446:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_09f4a972_block_invoke_4@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.447:                             ; @.str.447
	.asciz	"SBAlertItemsController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"activateAlertItem:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$,8,3 ; @"_logos_orig$_ungrouped$SBAlertItemsController$activateAlertItem$"
.zerofill __DATA,__bss,_clWindow,8,3    ; @clWindow
.zerofill __DATA,__bss,_clStrip,8,3     ; @clStrip
.zerofill __DATA,__bss,_clPanel,8,3     ; @clPanel
	.private_extern	"___block_descriptor_72_e8_32s_e5_v8?0l" ; @"__block_descriptor_72_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_72_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_72_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_72_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	72                              ; 0x48
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.189
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.451:              ; @OBJC_METH_VAR_NAME_.451
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.452
_OBJC_SELECTOR_REFERENCES_.452:
	.quad	l_OBJC_METH_VAR_NAME_.451

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"v12@?0B8"

	.private_extern	"___block_descriptor_40_e8_32s_e8_v12?0B8l" ; @"__block_descriptor_40_e8_32s_e8_v12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e8_v12?0B8l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.453
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.456:              ; @OBJC_METH_VAR_NAME_.456
	.asciz	"animateWithDuration:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.457
_OBJC_SELECTOR_REFERENCES_.457:
	.quad	l_OBJC_METH_VAR_NAME_.456

.zerofill __DATA,__bss,_clScreen.0,8,3  ; @clScreen.0
.zerofill __DATA,__bss,_clScreen.1,8,3  ; @clScreen.1
.zerofill __DATA,__bss,_clTurned,8,3    ; @clTurned
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.464"
_OBJC_CLASSLIST_REFERENCES_$_.464:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.465:              ; @OBJC_METH_VAR_NAME_.465
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.466
_OBJC_SELECTOR_REFERENCES_.466:
	.quad	l_OBJC_METH_VAR_NAME_.465

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.467:              ; @OBJC_METH_VAR_NAME_.467
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.468
_OBJC_SELECTOR_REFERENCES_.468:
	.quad	l_OBJC_METH_VAR_NAME_.467

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.469:              ; @OBJC_METH_VAR_NAME_.469
	.asciz	"setTag:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.470
_OBJC_SELECTOR_REFERENCES_.470:
	.quad	l_OBJC_METH_VAR_NAME_.469

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.471:              ; @OBJC_METH_VAR_NAME_.471
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.472
_OBJC_SELECTOR_REFERENCES_.472:
	.quad	l_OBJC_METH_VAR_NAME_.471

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.473"
_OBJC_CLASSLIST_REFERENCES_$_.473:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

.zerofill __DATA,__bss,_clTurn,4,2      ; @clTurn
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"[ClipLog] panel: screen %.0fx%.0f, orientation %ld, window %.0f,%.0f %.0fx%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.482
l__unnamed_cfstring_.482:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.481
	.quad	78                              ; 0x4e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.483:              ; @OBJC_METH_VAR_NAME_.483
	.asciz	"windowSceneManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.484
_OBJC_SELECTOR_REFERENCES_.484:
	.quad	l_OBJC_METH_VAR_NAME_.483

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.485:              ; @OBJC_METH_VAR_NAME_.485
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.486
_OBJC_SELECTOR_REFERENCES_.486:
	.quad	l_OBJC_METH_VAR_NAME_.485

	.section	__TEXT,__cstring,cstring_literals
l_.str.487:                             ; @.str.487
	.asciz	"SBRootFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.488:              ; @OBJC_METH_VAR_NAME_.488
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.489
_OBJC_SELECTOR_REFERENCES_.489:
	.quad	l_OBJC_METH_VAR_NAME_.488

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.492:              ; @OBJC_METH_VAR_NAME_.492
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.493
_OBJC_SELECTOR_REFERENCES_.493:
	.quad	l_OBJC_METH_VAR_NAME_.492

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.494:              ; @OBJC_METH_VAR_NAME_.494
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.495
_OBJC_SELECTOR_REFERENCES_.495:
	.quad	l_OBJC_METH_VAR_NAME_.494

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.496:              ; @OBJC_METH_VAR_NAME_.496
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.497
_OBJC_SELECTOR_REFERENCES_.497:
	.quad	l_OBJC_METH_VAR_NAME_.496

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.498:              ; @OBJC_METH_VAR_NAME_.498
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.499
_OBJC_SELECTOR_REFERENCES_.499:
	.quad	l_OBJC_METH_VAR_NAME_.498

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.500
_OBJC_SELECTOR_REFERENCES_.500:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"[ClipLog] turn: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.504:              ; @OBJC_LAYOUT_BITMAP_.504
	.space	1

	.private_extern	"___block_descriptor_36_e5_v8?0l" ; @"__block_descriptor_36_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_36_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_36_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_36_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	36                              ; 0x24
	.quad	l_.str.189
	.quad	l_OBJC_LAYOUT_BITMAP_.504

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.505:              ; @OBJC_METH_VAR_NAME_.505
	.asciz	"row"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.506
_OBJC_SELECTOR_REFERENCES_.506:
	.quad	l_OBJC_METH_VAR_NAME_.505

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.507:              ; @OBJC_METH_VAR_NAME_.507
	.asciz	"lastPathComponent"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.508
_OBJC_SELECTOR_REFERENCES_.508:
	.quad	l_OBJC_METH_VAR_NAME_.507

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.509:              ; @OBJC_METH_VAR_NAME_.509
	.asciz	"stringByAppendingPathComponent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.510
_OBJC_SELECTOR_REFERENCES_.510:
	.quad	l_OBJC_METH_VAR_NAME_.509

.zerofill __DATA,__bss,_clFolder.f,8,3  ; @clFolder.f
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.511:              ; @OBJC_METH_VAR_NAME_.511
	.asciz	"firstObject"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.512
_OBJC_SELECTOR_REFERENCES_.512:
	.quad	l_OBJC_METH_VAR_NAME_.511

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.513"
_OBJC_CLASSLIST_REFERENCES_$_.513:
	.quad	_OBJC_CLASS_$_NSURL

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.514:              ; @OBJC_METH_VAR_NAME_.514
	.asciz	"fileURLWithPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.515
_OBJC_SELECTOR_REFERENCES_.515:
	.quad	l_OBJC_METH_VAR_NAME_.514

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.516"
_OBJC_CLASSLIST_REFERENCES_$_.516:
	.quad	_OBJC_CLASS_$_NSItemProvider

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.517:              ; @OBJC_METH_VAR_NAME_.517
	.asciz	"initWithContentsOfURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.518
_OBJC_SELECTOR_REFERENCES_.518:
	.quad	l_OBJC_METH_VAR_NAME_.517

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.519"
_OBJC_CLASSLIST_REFERENCES_$_.519:
	.quad	_OBJC_CLASS_$_NSData

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.520:              ; @OBJC_METH_VAR_NAME_.520
	.asciz	"dataWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.521
_OBJC_SELECTOR_REFERENCES_.521:
	.quad	l_OBJC_METH_VAR_NAME_.520

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"type"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.525:              ; @OBJC_METH_VAR_NAME_.525
	.asciz	"setData:forPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.526
_OBJC_SELECTOR_REFERENCES_.526:
	.quad	l_OBJC_METH_VAR_NAME_.525

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"com.compuserve.gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.530:              ; @OBJC_METH_VAR_NAME_.530
	.asciz	"setItemProviders:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.531
_OBJC_SELECTOR_REFERENCES_.531:
	.quad	l_OBJC_METH_VAR_NAME_.530

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.532:              ; @OBJC_METH_VAR_NAME_.532
	.asciz	"setString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.533
_OBJC_SELECTOR_REFERENCES_.533:
	.quad	l_OBJC_METH_VAR_NAME_.532

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"[ClipLog] %@ is on the pasteboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	33                              ; 0x21

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @clPaste.keys
_clPaste.keys:
	.long	227                             ; 0xe3
	.long	1                               ; 0x1
	.long	25                              ; 0x19
	.long	1                               ; 0x1
	.long	25                              ; 0x19
	.long	0                               ; 0x0
	.long	227                             ; 0xe3
	.long	0                               ; 0x0

.zerofill __DATA,__bss,_clKey.client,8,3 ; @clKey.client
	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"IOHIDEventSystemClientCreate"

l_.str.538:                             ; @.str.538
	.asciz	"IOHIDEventCreateKeyboardEvent"

l_.str.539:                             ; @.str.539
	.asciz	"mach_absolute_time"

l_.str.541:                             ; @.str.541
	.asciz	"[ClipLog] no key event"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.543:                             ; @.str.543
	.asciz	"IOHIDEventSetSenderID"

l_.str.544:                             ; @.str.544
	.asciz	"IOHIDEventSystemClientDispatchEvent"

l_.str.545:                             ; @.str.545
	.asciz	"CFRelease"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.546:              ; @OBJC_METH_VAR_NAME_.546
	.asciz	"fileSystemRepresentation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.547
_OBJC_SELECTOR_REFERENCES_.547:
	.quad	l_OBJC_METH_VAR_NAME_.546

	.section	__TEXT,__cstring,cstring_literals
l_.str.549:                             ; @.str.549
	.asciz	"recents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.550
l__unnamed_cfstring_.550:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.549
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.552:                             ; @.str.552
	.asciz	"favorites"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.553
l__unnamed_cfstring_.553:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.552
	.quad	9                               ; 0x9

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.554"
_OBJC_CLASSLIST_REFERENCES_$_.554:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.555:              ; @OBJC_METH_VAR_NAME_.555
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.556
_OBJC_SELECTOR_REFERENCES_.556:
	.quad	l_OBJC_METH_VAR_NAME_.555

	.section	__TEXT,__cstring,cstring_literals
l_.str.558:                             ; @.str.558
	.asciz	"history.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.559
l__unnamed_cfstring_.559:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.558
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.560:              ; @OBJC_METH_VAR_NAME_.560
	.asciz	"writeToFile:atomically:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.561
_OBJC_SELECTOR_REFERENCES_.561:
	.quad	l_OBJC_METH_VAR_NAME_.560

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.562:              ; @OBJC_METH_VAR_NAME_.562
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.563
_OBJC_SELECTOR_REFERENCES_.563:
	.quad	l_OBJC_METH_VAR_NAME_.562

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.564:              ; @OBJC_METH_VAR_NAME_.564
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.565
_OBJC_SELECTOR_REFERENCES_.565:
	.quad	l_OBJC_METH_VAR_NAME_.564

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.566"
_OBJC_CLASSLIST_REFERENCES_$_.566:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.567:              ; @OBJC_METH_VAR_NAME_.567
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.568
_OBJC_SELECTOR_REFERENCES_.568:
	.quad	l_OBJC_METH_VAR_NAME_.567

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"pasteboardTypes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"ConcealedType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.574:              ; @OBJC_METH_VAR_NAME_.574
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.575
_OBJC_SELECTOR_REFERENCES_.575:
	.quad	l_OBJC_METH_VAR_NAME_.574

	.section	__TEXT,__cstring,cstring_literals
l_.str.577:                             ; @.str.577
	.asciz	"TransientType"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.578
l__unnamed_cfstring_.578:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.577
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"images"

l_.str.581:                             ; @.str.581
	.asciz	"[ClipLog] pasteboard: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.582
l__unnamed_cfstring_.582:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.581
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.584:                             ; @.str.584
	.asciz	"gif"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.585
l__unnamed_cfstring_.585:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.584
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.529
	.quad	l__unnamed_cfstring_.585

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
	.asciz	"public.png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.588
l__unnamed_cfstring_.588:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.587
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.590:                             ; @.str.590
	.asciz	"png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.591
l__unnamed_cfstring_.591:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.590
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.593
__unnamed_array_storage.593:
	.quad	l__unnamed_cfstring_.588
	.quad	l__unnamed_cfstring_.591

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.594
l__unnamed_nsarray_.594:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.593

	.section	__TEXT,__cstring,cstring_literals
l_.str.596:                             ; @.str.596
	.asciz	"public.jpeg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.597
l__unnamed_cfstring_.597:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.596
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.599:                             ; @.str.599
	.asciz	"jpg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.600
l__unnamed_cfstring_.600:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.599
	.quad	3                               ; 0x3

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.602
__unnamed_array_storage.602:
	.quad	l__unnamed_cfstring_.597
	.quad	l__unnamed_cfstring_.600

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.603
l__unnamed_nsarray_.603:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.602

	.section	__TEXT,__cstring,cstring_literals
l_.str.605:                             ; @.str.605
	.asciz	"public.heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.606
l__unnamed_cfstring_.606:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.605
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"heic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.611
__unnamed_array_storage.611:
	.quad	l__unnamed_cfstring_.606
	.quad	l__unnamed_cfstring_.609

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.612
l__unnamed_nsarray_.612:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.611

	.section	__TEXT,__cstring,cstring_literals
l_.str.614:                             ; @.str.614
	.asciz	"org.webmproject.webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.615
l__unnamed_cfstring_.615:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.614
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.617:                             ; @.str.617
	.asciz	"webp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.618
l__unnamed_cfstring_.618:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.617
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.620
__unnamed_array_storage.620:
	.quad	l__unnamed_cfstring_.615
	.quad	l__unnamed_cfstring_.618

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.621
l__unnamed_nsarray_.621:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.620

	.section	__TEXT,__cstring,cstring_literals
l_.str.623:                             ; @.str.623
	.asciz	"public.tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.624
l__unnamed_cfstring_.624:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.623
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.626:                             ; @.str.626
	.asciz	"tiff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.627
l__unnamed_cfstring_.627:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.626
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.629
__unnamed_array_storage.629:
	.quad	l__unnamed_cfstring_.624
	.quad	l__unnamed_cfstring_.627

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.630
l__unnamed_nsarray_.630:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.629

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.632
__unnamed_array_storage.632:
	.quad	l__unnamed_nsarray_
	.quad	l__unnamed_nsarray_.594
	.quad	l__unnamed_nsarray_.603
	.quad	l__unnamed_nsarray_.612
	.quad	l__unnamed_nsarray_.621
	.quad	l__unnamed_nsarray_.630

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.633
l__unnamed_nsarray_.633:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	6                               ; 0x6
	.quad	__unnamed_array_storage.632

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"dataForPasteboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"%.0f.%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.641:              ; @OBJC_METH_VAR_NAME_.641
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.642
_OBJC_SELECTOR_REFERENCES_.642:
	.quad	l_OBJC_METH_VAR_NAME_.641

	.section	__TEXT,__cstring,cstring_literals
l_.str.644:                             ; @.str.644
	.asciz	"[ClipLog] no image data"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.645
l__unnamed_cfstring_.645:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.644
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.647:                             ; @.str.647
	.asciz	"[ClipLog] image left out (%llu bytes)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.648
l__unnamed_cfstring_.648:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.647
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.650:                             ; @.str.650
	.asciz	"hash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.651
l__unnamed_cfstring_.651:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.650
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.652"
_OBJC_CLASSLIST_REFERENCES_$_.652:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.653:              ; @OBJC_METH_VAR_NAME_.653
	.asciz	"numberWithUnsignedLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.654
_OBJC_SELECTOR_REFERENCES_.654:
	.quad	l_OBJC_METH_VAR_NAME_.653

	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"[ClipLog] image, %llu KB"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.657
l__unnamed_cfstring_.657:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.656
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.658:                             ; @.str.658
	.asciz	"v16@?0@8"

	.private_extern	"___block_descriptor_40_e8_32s_e8_v16?08l" ; @"__block_descriptor_40_e8_32s_e8_v16\01?0\018l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e8_v16?08l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e8_v16?08l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e8_v16?08l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.658
	.quad	256                             ; 0x100

.zerofill __DATA,__bss,_clFetch.queue,8,3 ; @clFetch.queue
	.section	__TEXT,__cstring,cstring_literals
l_.str.661:                             ; @.str.661
	.asciz	"NSOperationQueue"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.662:              ; @OBJC_METH_VAR_NAME_.662
	.asciz	"setMaxConcurrentOperationCount:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.663
_OBJC_SELECTOR_REFERENCES_.663:
	.quad	l_OBJC_METH_VAR_NAME_.662

	.section	__TEXT,__cstring,cstring_literals
l_.str.664:                             ; @.str.664
	.asciz	"NSInvocationOperation"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"initWithTarget:selector:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

.zerofill __DATA,__bss,_clAsked,8,3     ; @clAsked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.667:              ; @OBJC_METH_VAR_NAME_.667
	.asciz	"addOperation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.668
_OBJC_SELECTOR_REFERENCES_.668:
	.quad	l_OBJC_METH_VAR_NAME_.667

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.669:              ; @OBJC_METH_VAR_NAME_.669
	.asciz	"isFinished"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.670
_OBJC_SELECTOR_REFERENCES_.670:
	.quad	l_OBJC_METH_VAR_NAME_.669

	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"[ClipLog] the app that copied did not hand it over"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.674:              ; @OBJC_METH_VAR_NAME_.674
	.asciz	"result"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.675
_OBJC_SELECTOR_REFERENCES_.675:
	.quad	l_OBJC_METH_VAR_NAME_.674

	.private_extern	"___block_descriptor_60_e8_32s40bs_e5_v8?0l" ; @"__block_descriptor_60_e8_32s40bs_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_60_e8_32s40bs_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_60_e8_32s40bs_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_60_e8_32s40bs_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	60                              ; 0x3c
	.quad	___copy_helper_block_e8_32s40b@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.189
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.677:              ; @OBJC_METH_VAR_NAME_.677
	.asciz	"dataWithContentsOfFile:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.678
_OBJC_SELECTOR_REFERENCES_.678:
	.quad	l_OBJC_METH_VAR_NAME_.677

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.679:              ; @OBJC_METH_VAR_NAME_.679
	.asciz	"bytes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.680
_OBJC_SELECTOR_REFERENCES_.680:
	.quad	l_OBJC_METH_VAR_NAME_.679

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.681"
_OBJC_CLASSLIST_REFERENCES_$_.681:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.682:              ; @OBJC_METH_VAR_NAME_.682
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.683
_OBJC_SELECTOR_REFERENCES_.683:
	.quad	l_OBJC_METH_VAR_NAME_.682

	.section	__TEXT,__cstring,cstring_literals
l_.str.685:                             ; @.str.685
	.asciz	"%02x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.686
l__unnamed_cfstring_.686:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.685
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.687:              ; @OBJC_METH_VAR_NAME_.687
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.688
_OBJC_SELECTOR_REFERENCES_.688:
	.quad	l_OBJC_METH_VAR_NAME_.687

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.691:              ; @OBJC_METH_VAR_NAME_.691
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.692
_OBJC_SELECTOR_REFERENCES_.692:
	.quad	l_OBJC_METH_VAR_NAME_.691

	.section	__TEXT,__cstring,cstring_literals
l_.str.693:                             ; @.str.693
	.asciz	"items"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.694:              ; @OBJC_METH_VAR_NAME_.694
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.695
_OBJC_SELECTOR_REFERENCES_.695:
	.quad	l_OBJC_METH_VAR_NAME_.694

	.private_extern	"___block_descriptor_32_e8_v16?08l" ; @"__block_descriptor_32_e8_v16\01?0\018l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e8_v16?08l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e8_v16?08l"
	.p2align	3, 0x0
"___block_descriptor_32_e8_v16?08l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.658
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global.697
___block_literal_global.697:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___clTakeText_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e8_v16?08l"

	.section	__TEXT,__const
	.p2align	3, 0x0                          ; @clLookAgain.after
_clLookAgain.after:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
	.quad	0x4000000000000000              ; double 2

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.698:              ; @OBJC_LAYOUT_BITMAP_.698
	.space	1

	.private_extern	"___block_descriptor_44_e5_v8?0l" ; @"__block_descriptor_44_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	l_.str.189
	.quad	l_OBJC_LAYOUT_BITMAP_.698

	.section	__TEXT,__cstring,cstring_literals
l_.str.699:                             ; @.str.699
	.asciz	"open"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.700:              ; @OBJC_METH_VAR_NAME_.700
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.701
_OBJC_SELECTOR_REFERENCES_.701:
	.quad	l_OBJC_METH_VAR_NAME_.700

	.section	__TEXT,__cstring,cstring_literals
l_.str.703:                             ; @.str.703
	.asciz	"[ClipLog] no panel yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.704
l__unnamed_cfstring_.704:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.703
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.705:                             ; @.str.705
	.asciz	"_UISystemGestureManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.706:              ; @OBJC_METH_VAR_NAME_.706
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.707
_OBJC_SELECTOR_REFERENCES_.707:
	.quad	l_OBJC_METH_VAR_NAME_.706

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.708
_OBJC_SELECTOR_REFERENCES_.708:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.709:              ; @OBJC_METH_VAR_NAME_.709
	.asciz	"setDelaysTouchesEnded:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.710
_OBJC_SELECTOR_REFERENCES_.710:
	.quad	l_OBJC_METH_VAR_NAME_.709

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x405b800000000000              ; double 110

	.section	__TEXT,__cstring,cstring_literals
l_.str.712:                             ; @.str.712
	.asciz	"minimumPrimaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.713
l__unnamed_cfstring_.713:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.712
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.714:              ; @OBJC_METH_VAR_NAME_.714
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.715
_OBJC_SELECTOR_REFERENCES_.715:
	.quad	l_OBJC_METH_VAR_NAME_.714

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.717
l__unnamed_nsconstantdoublenumber_.717:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4056800000000000              ; double 90

	.section	__TEXT,__cstring,cstring_literals
l_.str.719:                             ; @.str.719
	.asciz	"maximumSecondaryMovement"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.720
l__unnamed_cfstring_.720:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.719
	.quad	24                              ; 0x18

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.722
l__unnamed_nsconstantdoublenumber_.722:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x3fe999999999999a              ; double 0.80000000000000004

	.section	__TEXT,__cstring,cstring_literals
l_.str.724:                             ; @.str.724
	.asciz	"maximumDuration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.725
l__unnamed_cfstring_.725:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.724
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.726:              ; @OBJC_METH_VAR_NAME_.726
	.asciz	"addGestureRecognizer:toDisplayWithIdentity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.727
_OBJC_SELECTOR_REFERENCES_.727:
	.quad	l_OBJC_METH_VAR_NAME_.726

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.728:              ; @OBJC_METH_VAR_NAME_.728
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.729
_OBJC_SELECTOR_REFERENCES_.729:
	.quad	l_OBJC_METH_VAR_NAME_.728

	.section	__TEXT,__cstring,cstring_literals
l_.str.731:                             ; @.str.731
	.asciz	"[ClipLog] swipe up on the keyboard is on (%lu displays)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.732
l__unnamed_cfstring_.732:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.731
	.quad	55                              ; 0x37

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.733
_OBJC_SELECTOR_REFERENCES_.733:
	.quad	l_OBJC_METH_VAR_NAME_.420

	.section	__TEXT,__cstring,cstring_literals
l_.str.735:                             ; @.str.735
	.asciz	"[ClipLog] strip: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.736
l__unnamed_cfstring_.736:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.735
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.737:                             ; @.str.737
	.asciz	"allow"

l_.str.738:                             ; @.str.738
	.asciz	"SBUserNotificationAlert"

l_.str.740:                             ; @.str.740
	.asciz	"alertSource"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.741
l__unnamed_cfstring_.741:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.740
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.742:              ; @OBJC_METH_VAR_NAME_.742
	.asciz	"valueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.743
_OBJC_SELECTOR_REFERENCES_.743:
	.quad	l_OBJC_METH_VAR_NAME_.742

	.section	__TEXT,__cstring,cstring_literals
l_.str.745:                             ; @.str.745
	.asciz	"pasted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.746
l__unnamed_cfstring_.746:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.745
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.748:                             ; @.str.748
	.asciz	"[ClipLog] question: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.749
l__unnamed_cfstring_.749:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.748
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.750:              ; @OBJC_METH_VAR_NAME_.750
	.asciz	"_sendResponseAndCleanUp:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.751
_OBJC_SELECTOR_REFERENCES_.751:
	.quad	l_OBJC_METH_VAR_NAME_.750

	.section	__TEXT,__cstring,cstring_literals
l_.str.753:                             ; @.str.753
	.asciz	"[ClipLog] the paste was %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.754
l__unnamed_cfstring_.754:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.753
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.756:                             ; @.str.756
	.asciz	"allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.757
l__unnamed_cfstring_.757:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.756
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.759:                             ; @.str.759
	.asciz	"not allowed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.760
l__unnamed_cfstring_.760:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.759
	.quad	11                              ; 0xb

	.private_extern	"___block_descriptor_44_e8_32s_e5_v8?0l" ; @"__block_descriptor_44_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.189
	.quad	256                             ; 0x100

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_CLPanel

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_09f4a972
	.quad	l_rl_tweak_name
	.quad	__logosLocalInit
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UIGestureRecognizerDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITableViewDataSource
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITableViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_UIGestureRecognizerDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_UITableViewDataSource
	.no_dead_strip	__OBJC_PROTOCOL_$_UITableViewDelegate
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
	.asciz	"ClipLog"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"CLPanel"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_CLPanel
.subsections_via_symbols
