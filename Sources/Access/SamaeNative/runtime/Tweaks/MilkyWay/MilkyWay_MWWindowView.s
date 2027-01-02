	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView init]
"-[MWWindowView init]":                 ; @"\01-[MWWindowView init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	d9, d8, [sp, #112]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #128]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #144]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #160]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #176]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #192]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #208]            ; 16-byte Folded Spill
	add	x29, sp, #208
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
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #96]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #96
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh4:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh5:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x25, x0
	bl	_objc_msgSend
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d8, x8
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov.16b	v1, v8
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh13:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x1, x27
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh15:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	str	x23, [sp, #16]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh19:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh25:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh30:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	bl	_objc_alloc
	mov	x21, x0
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x25
	bl	_objc_msgSend
	mov.16b	v3, v0
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x21
	mov	x20, x1
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x21, x0
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh36:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh38:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	mov	w2, #6                          ; =0x6
	bl	_objc_msgSend
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh40:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	bl	_objc_alloc_init
	mov	x21, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh47:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh48:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x0, x22
	mov	x23, x20
	mov	x1, x20
	bl	_objc_msgSend
	mov	x21, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x21
	str	x21, [sp, #88]                  ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh55:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh56:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh58:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
Lloh59:
	adrp	x8, _UIFontWeightBold@GOTPAGE
Lloh60:
	ldr	x8, [x8, _UIFontWeightBold@GOTPAGEOFF]
Lloh61:
	ldr	d1, [x8]
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh63:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh68:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh69:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x0, x21
	str	x24, [sp]                       ; 8-byte Folded Spill
	mov	x1, x24
	mov	w2, #62                         ; =0x3e
	bl	_objc_msgSend
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh74:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh76:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x21, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x26, x27
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x21
	ldr	x27, [sp, #16]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh84:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh86:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	mov	x0, x21
	str	x21, [sp, #80]                  ; 8-byte Folded Spill
	mov	x1, x20
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x23
	mov	x24, x23
	bl	_objc_msgSend
	mov	x23, x0
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh92:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x26
	mov	x28, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	mov	x26, x27
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [sp, #56]                  ; 8-byte Folded Reload
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x23
	ldr	x27, [sp]                       ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh98:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	x0, x23
	str	x23, [sp, #64]                  ; 8-byte Folded Spill
	mov	x1, x20
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Lloh101:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh102:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x23, x0
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x23
	mov	x1, x27
	bl	_objc_msgSend
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh112:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
	mov	x0, x19
	mov	x2, x23
	str	x23, [sp, #8]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
Lloh115:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh116:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x20, x25
	mov	x0, x25
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x25, x0
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh120:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x28
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_retainAutorelease
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x25
	mov	x1, x27
	bl	_objc_msgSend
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
Lloh129:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	bl	_objc_alloc
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh131:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh133:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh135:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	ldr	x28, [sp, #72]                  ; 8-byte Folded Reload
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.121@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.121@PAGEOFF]
	bl	_objc_alloc
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh137:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	bl	_objc_alloc
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh139:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.121@PAGEOFF]
	bl	_objc_alloc
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh141:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x24, x0
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh143:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x0, x25
	mov	x1, x27
	mov	x2, x24
	bl	_objc_msgSend
Lloh144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.130@PAGE
Lloh145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.130@PAGEOFF]
	bl	_objc_alloc
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh147:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Lloh148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh149:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	mov	x0, x28
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	ldr	x23, [sp, #40]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov.16b	v1, v0
Lloh150:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh152:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #3                          ; =0x3
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh154:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #2                          ; =0x2
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #4                          ; =0x4
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB0_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh153, Lloh154
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh130, Lloh132
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpAdrp	Lloh129, Lloh150
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpAdrp	Lloh83, Lloh85
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdrGotLdr	Lloh59, Lloh60, Lloh61
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpAdrp	Lloh55, Lloh57
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdrp	Lloh30, Lloh74
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdrp	Lloh4, Lloh6
	.loh AdrpLdr	Lloh4, Lloh5
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView initWithContentView:identifier:scene:]
"-[MWWindowView initWithContentView:identifier:scene:]": ; @"\01-[MWWindowView initWithContentView:identifier:scene:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x21, x4
	mov	x20, x3
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Lloh155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh156:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x21, x0
	cbz	x0, LBB1_5
; %bb.1:
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh160:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x0, x21
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh162:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh164:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x21
	mov	x1, x25
	bl	_objc_msgSend
	mov.16b	v0, v2
	mov.16b	v1, v3
	str	xzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x22
	bl	_mw_keyboard_scene_view
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #8]
	bl	_objc_retain
	mov	x24, x0
	cbz	x23, LBB1_4
; %bb.2:
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh168:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x19
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB1_4
; %bb.3:
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
LBB1_4:
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh172:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	mov	x0, x26
	mov	x2, x27
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	mov	x1, x25
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh177:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh178:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v10, v0
	mov	x0, x25
	bl	_objc_release
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh186:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	cmp	x0, #1
	fcsel	d0, d8, d9, eq
	fcsel	d1, d9, d8, eq
	fmov	d3, #0.50000000
	fmul	d2, d0, d3
	fmadd	d3, d1, d3, d10
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	movi.2d	v0, #0000000000000000
	mov	x0, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB1_5:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpAdrp	Lloh177, Lloh179
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView applyHostOrientation]
"-[MWWindowView applyHostOrientation]": ; @"\01-[MWWindowView applyHostOrientation]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	mov	x21, x0
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh188:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB2_50
; %bb.1:
	mov	x19, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	cbz	w22, LBB2_50
; %bb.2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.3:
Ltmp3:
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp4:
; %bb.4:
	mov	x22, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp6:
; %bb.5:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	sub	x8, x23, #5
	cmn	x8, #4
	b.lo	LBB2_10
; %bb.6:
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh196:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp7:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp8:
; %bb.7:
	tbz	w0, #0, LBB2_10
; %bb.8:
Ltmp9:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
Ltmp10:
; %bb.9:
	cmp	x0, x23
	b.ne	LBB2_12
LBB2_10:
	mov	w20, #0                         ; =0x0
LBB2_11:
	mov	x0, x19
	bl	_objc_release
	b	LBB2_51
LBB2_12:
Ltmp12:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp13:
; %bb.13:
	mov	x24, x0
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh198:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
Ltmp14:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp15:
; %bb.14:
	tbz	w0, #0, LBB2_18
; %bb.15:
Ltmp16:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.16:
Ltmp18:
	mov	x25, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp19:
; %bb.17:
	mov	x22, x0
	mov	x0, x25
	bl	_objc_release
	b	LBB2_19
LBB2_18:
	mov	x22, #0                         ; =0x0
LBB2_19:
	mov	x0, x24
	bl	_objc_release
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh200:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
Ltmp20:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp21:
; %bb.20:
	tbz	w0, #0, LBB2_24
; %bb.21:
Ltmp23:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp24:
; %bb.22:
	cbz	x0, LBB2_24
; %bb.23:
	mov	w8, #1                          ; =0x1
	lsl	w8, w8, w23
	tst	x0, x8
	b.eq	LBB2_42
LBB2_24:
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
Ltmp26:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp27:
; %bb.25:
	mov	x24, x0
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh204:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Ltmp28:
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
Ltmp29:
; %bb.26:
	tbz	w0, #0, LBB2_39
; %bb.27:
Ltmp30:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
Ltmp31:
; %bb.28:
Ltmp32:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.29:
	mov	x25, x0
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh206:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp34:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp35:
; %bb.30:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbz	w26, #0, LBB2_33
; %bb.31:
Ltmp44:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.32:
Ltmp46:
	mov	x20, x0
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp47:
	b	LBB2_38
LBB2_33:
Ltmp36:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp37:
; %bb.34:
	mov	x25, x0
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh208:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Ltmp38:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp39:
; %bb.35:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbz	w26, #0, LBB2_39
; %bb.36:
Ltmp40:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp41:
; %bb.37:
Ltmp42:
	mov	x20, x0
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp43:
LBB2_38:
	mov	x0, x20
	bl	_objc_release
	mov	w20, #1                         ; =0x1
	b	LBB2_40
LBB2_39:
	mov	w20, #0                         ; =0x0
LBB2_40:
	mov	x0, x24
	bl	_objc_release
LBB2_41:
	mov	x0, x22
	bl	_objc_release
	b	LBB2_11
LBB2_42:
	mov	w20, #0                         ; =0x0
	b	LBB2_41
LBB2_43:
Ltmp25:
	b	LBB2_48
LBB2_44:
Ltmp22:
	b	LBB2_48
LBB2_45:
Ltmp48:
	b	LBB2_48
LBB2_46:
Ltmp2:
	b	LBB2_48
LBB2_47:
Ltmp11:
LBB2_48:
	cmp	w1, #1
	b.ne	LBB2_52
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB2_50:
	mov	w20, #0                         ; =0x0
LBB2_51:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
LBB2_52:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh207, Lloh208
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
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp6-Ltmp3                    ;   Call between Ltmp3 and Ltmp6
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp10-Ltmp7                   ;   Call between Ltmp7 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp12-Ltmp10                  ;   Call between Ltmp10 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp19-Ltmp12                  ;   Call between Ltmp12 and Ltmp19
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp20-Ltmp19                  ;   Call between Ltmp19 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp35-Ltmp26                  ;   Call between Ltmp26 and Ltmp35
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp44-Ltmp35                  ;   Call between Ltmp35 and Ltmp44
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp39-Ltmp44                  ;   Call between Ltmp44 and Ltmp39
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp43-Ltmp40                  ;   Call between Ltmp40 and Ltmp43
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Lfunc_end0-Ltmp43              ;   Call between Ltmp43 and Lfunc_end0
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
Ltmp158:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp158
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentIsCounterRotated]
"-[MWWindowView contentIsCounterRotated]": ; @"\01-[MWWindowView contentIsCounterRotated]"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh210:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB3_9
; %bb.1:
	mov	x21, x0
Lloh211:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
Lloh212:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB3_9
; %bb.2:
Ltmp49:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp50:
; %bb.3:
	mov	x20, x0
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp51:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.4:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh218:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
Ltmp53:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp54:
; %bb.5:
	tbz	w0, #0, LBB3_8
; %bb.6:
Ltmp55:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp56:
; %bb.7:
	cmp	x0, #100
	cset	w20, eq
	mov	x0, x19
	bl	_objc_release
	b	LBB3_10
LBB3_8:
	mov	x0, x19
	bl	_objc_release
LBB3_9:
	mov	w20, #0                         ; =0x0
LBB3_10:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB3_11:
Ltmp57:
	cmp	w1, #1
	b.ne	LBB3_13
; %bb.12:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_9
LBB3_13:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdrp	Lloh211, Lloh213
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh217, Lloh218
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp49-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp49
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp52-Ltmp49                  ;   Call between Ltmp49 and Ltmp52
	.uleb128 Ltmp57-Lfunc_begin1            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp52-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp53-Ltmp52                  ;   Call between Ltmp52 and Ltmp53
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp56-Ltmp53                  ;   Call between Ltmp53 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin1            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp56              ;   Call between Ltmp56 and Lfunc_end1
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
Ltmp159:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp159
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentViewOrientation]
"-[MWWindowView contentViewOrientation]": ; @"\01-[MWWindowView contentViewOrientation]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	mov	x19, x0
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh220:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB4_28
; %bb.1:
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
Ltmp58:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp59:
; %bb.2:
	cbz	w0, LBB4_13
; %bb.3:
Ltmp60:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp61:
; %bb.4:
	mov	x22, x0
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh224:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
Ltmp62:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp63:
; %bb.5:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB4_13
; %bb.6:
Ltmp65:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp66:
; %bb.7:
Ltmp67:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp68:
; %bb.8:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh226:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp69:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp70:
; %bb.9:
	tbz	w0, #0, LBB4_12
; %bb.10:
Ltmp72:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp73:
; %bb.11:
	mov	x22, x0
	sub	x8, x0, #5
	cmn	x8, #4
	b.hs	LBB4_30
LBB4_12:
	mov	x0, x21
	bl	_objc_release
LBB4_13:
Ltmp75:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp76:
; %bb.14:
	mov	x22, x0
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh228:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp77:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp78:
; %bb.15:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB4_28
; %bb.16:
Ltmp80:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp81:
; %bb.17:
Ltmp82:
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp83:
; %bb.18:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh230:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp84:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp85:
; %bb.19:
	tbz	w0, #0, LBB4_27
; %bb.20:
Lloh231:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGE
Lloh232:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGEOFF]
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp87:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp88:
; %bb.21:
	mov	x22, x0
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp89:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.22:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp91:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp92:
; %bb.23:
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp93:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp94:
; %bb.24:
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp95:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp96:
; %bb.25:
	str	xzr, [sp, #8]
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp98:
	add	x2, sp, #8
	mov	x0, x20
	bl	_objc_msgSend
Ltmp99:
; %bb.26:
	ldr	x22, [sp, #8]
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	b	LBB4_31
LBB4_27:
	mov	x0, x19
	bl	_objc_release
LBB4_28:
	mov	w22, #1                         ; =0x1
LBB4_29:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB4_30:
	mov	x0, x21
LBB4_31:
	bl	_objc_release
	b	LBB4_29
LBB4_32:
Ltmp74:
	b	LBB4_41
LBB4_33:
Ltmp100:
	b	LBB4_38
LBB4_34:
Ltmp71:
	b	LBB4_41
LBB4_35:
Ltmp97:
	b	LBB4_38
LBB4_36:
Ltmp86:
	b	LBB4_38
LBB4_37:
Ltmp79:
LBB4_38:
	cmp	w1, #1
	b.ne	LBB4_43
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB4_28
LBB4_40:
Ltmp64:
LBB4_41:
	cmp	w1, #1
	b.ne	LBB4_43
; %bb.42:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB4_13
LBB4_43:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpAdrp	Lloh231, Lloh233
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh243, Lloh244
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp58-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp63-Ltmp58                  ;   Call between Ltmp58 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin2            ;     jumps to Ltmp64
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp63-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp65-Ltmp63                  ;   Call between Ltmp63 and Ltmp65
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp68-Ltmp65                  ;   Call between Ltmp65 and Ltmp68
	.uleb128 Ltmp71-Lfunc_begin2            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin2            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp72-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin2            ;     jumps to Ltmp74
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp75-Ltmp73                  ;   Call between Ltmp73 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp78-Ltmp75                  ;   Call between Ltmp75 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin2            ;     jumps to Ltmp79
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp78-Lfunc_begin2            ; >> Call Site 10 <<
	.uleb128 Ltmp80-Ltmp78                  ;   Call between Ltmp78 and Ltmp80
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin2            ; >> Call Site 11 <<
	.uleb128 Ltmp83-Ltmp80                  ;   Call between Ltmp80 and Ltmp83
	.uleb128 Ltmp86-Lfunc_begin2            ;     jumps to Ltmp86
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin2            ; >> Call Site 12 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin2            ; >> Call Site 13 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp86-Lfunc_begin2            ;     jumps to Ltmp86
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp87-Lfunc_begin2            ; >> Call Site 14 <<
	.uleb128 Ltmp90-Ltmp87                  ;   Call between Ltmp87 and Ltmp90
	.uleb128 Ltmp97-Lfunc_begin2            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp90-Lfunc_begin2            ; >> Call Site 15 <<
	.uleb128 Ltmp91-Ltmp90                  ;   Call between Ltmp90 and Ltmp91
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp91-Lfunc_begin2            ; >> Call Site 16 <<
	.uleb128 Ltmp96-Ltmp91                  ;   Call between Ltmp91 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin2            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp98-Lfunc_begin2            ; >> Call Site 17 <<
	.uleb128 Ltmp99-Ltmp98                  ;   Call between Ltmp98 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin2           ;     jumps to Ltmp100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin2            ; >> Call Site 18 <<
	.uleb128 Lfunc_end2-Ltmp99              ;   Call between Ltmp99 and Lfunc_end2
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp160:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp160
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentViewFrame]
"-[MWWindowView contentViewFrame]":     ; @"\01-[MWWindowView contentViewFrame]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov	x19, x0
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh246:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB5_18
; %bb.1:
Ltmp101:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.2:
	mov	x22, x0
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh248:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp103:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp104:
; %bb.3:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB5_18
; %bb.4:
Ltmp106:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.5:
Ltmp108:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp109:
; %bb.6:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh250:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
Ltmp110:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp111:
; %bb.7:
	tbz	w0, #0, LBB5_17
; %bb.8:
Lloh251:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGE
Lloh252:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGEOFF]
Lloh253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh254:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp113:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp114:
; %bb.9:
	mov	x23, x0
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh256:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp115:
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp116:
; %bb.10:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp117:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp118:
; %bb.11:
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp119:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp120:
; %bb.12:
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh262:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp121:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp122:
; %bb.13:
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh264:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp123:
	mov	x2, sp
	mov	x0, x21
	bl	_objc_msgSend
Ltmp124:
; %bb.14:
	ldp	d9, d8, [sp, #16]
	mov	x0, x21
	bl	_objc_release
	fcmp	d9, #0.0
	b.le	LBB5_17
; %bb.15:
	fcmp	d8, #0.0
	b.le	LBB5_17
; %bb.16:
	mov	x0, x20
	bl	_objc_release
	ldp	d0, d1, [sp]
	ldp	d2, d3, [sp, #16]
	b	LBB5_19
LBB5_17:
	mov	x0, x20
	bl	_objc_release
LBB5_18:
Lloh265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
Lloh266:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB5_19:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB5_20:
Ltmp125:
	b	LBB5_23
LBB5_21:
Ltmp112:
	b	LBB5_23
LBB5_22:
Ltmp105:
LBB5_23:
	cmp	w1, #1
	b.ne	LBB5_25
; %bb.24:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_18
LBB5_25:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpAdrp	Lloh251, Lloh253
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpAdrp	Lloh265, Lloh267
	.loh AdrpLdr	Lloh265, Lloh266
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp101-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp101
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp101-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp104-Ltmp101                ;   Call between Ltmp101 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin3           ;     jumps to Ltmp105
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp104-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp106-Ltmp104                ;   Call between Ltmp104 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp109-Ltmp106                ;   Call between Ltmp106 and Ltmp109
	.uleb128 Ltmp112-Lfunc_begin3           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp110-Ltmp109                ;   Call between Ltmp109 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.uleb128 Ltmp112-Lfunc_begin3           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp113-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp116-Ltmp113                ;   Call between Ltmp113 and Ltmp116
	.uleb128 Ltmp125-Lfunc_begin3           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp124-Ltmp117                ;   Call between Ltmp117 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin3           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Lfunc_end3-Ltmp124             ;   Call between Ltmp124 and Lfunc_end3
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp161:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp161
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView updateContentViewFrame:]
"-[MWWindowView updateContentViewFrame:]": ; @"\01-[MWWindowView updateContentViewFrame:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x0
	stp	d0, d1, [sp]
	stp	d2, d3, [sp, #16]
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh270:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB6_24
; %bb.1:
Ltmp126:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.2:
	mov	x22, x0
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.205@PAGE
Lloh272:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.205@PAGEOFF]
Ltmp128:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp129:
; %bb.3:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB6_22
; %bb.4:
Ltmp130:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp131:
; %bb.5:
Ltmp132:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.6:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB6_23
; %bb.7:
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh274:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp134:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp135:
; %bb.8:
	tbz	w0, #0, LBB6_16
; %bb.9:
Lloh275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGE
Lloh276:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.187@PAGEOFF]
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp136:
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp137:
; %bb.10:
	mov	x24, x0
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp138:
	mov	x0, x22
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp139:
; %bb.11:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp140:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp141:
; %bb.12:
Lloh283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp142:
	mov	x0, x22
	mov	x2, x21
	bl	_objc_msgSend
Ltmp143:
; %bb.13:
Lloh285:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.207@PAGE
Lloh286:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.207@PAGEOFF]
Ltmp144:
	mov	x2, sp
	mov	x0, x22
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp145:
; %bb.14:
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp146:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp147:
; %bb.15:
	mov	x0, x22
	bl	_objc_release
LBB6_16:
Ltmp149:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp150:
; %bb.17:
	mov	x23, x0
Lloh289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh290:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Ltmp151:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp152:
; %bb.18:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB6_23
; %bb.19:
Ltmp153:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.20:
Ltmp155:
	mov	x19, x0
	mov	x1, x22
	mov	x2, x21
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp156:
; %bb.21:
	mov	x0, x19
	bl	_objc_release
	b	LBB6_23
LBB6_22:
	mov	x21, #0                         ; =0x0
LBB6_23:
	mov	x0, x21
	bl	_objc_release
LBB6_24:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB6_25:
Ltmp148:
	b	LBB6_27
LBB6_26:
Ltmp157:
LBB6_27:
	cmp	w1, #1
	b.ne	LBB6_29
; %bb.28:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_24
LBB6_29:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdrp	Lloh275, Lloh277
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpLdr	Lloh289, Lloh290
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp126-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp126                ;   Call between Ltmp126 and Ltmp129
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp129-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp130-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp133-Ltmp130                ;   Call between Ltmp130 and Ltmp133
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp139-Ltmp136                ;   Call between Ltmp136 and Ltmp139
	.uleb128 Ltmp148-Lfunc_begin4           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp147-Ltmp140                ;   Call between Ltmp140 and Ltmp147
	.uleb128 Ltmp148-Lfunc_begin4           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp149-Ltmp147                ;   Call between Ltmp147 and Ltmp149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp152-Ltmp149                ;   Call between Ltmp149 and Ltmp152
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp156-Ltmp153                ;   Call between Ltmp153 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Lfunc_end4-Ltmp156             ;   Call between Ltmp156 and Lfunc_end4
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
Ltmp162:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp162
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView layoutTitleBar]
"-[MWWindowView layoutTitleBar]":       ; @"\01-[MWWindowView layoutTitleBar]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #416
	stp	d15, d14, [sp, #256]            ; 16-byte Folded Spill
	stp	d13, d12, [sp, #272]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #288]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #304]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #320]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #336]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #352]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #368]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #384]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #400]            ; 16-byte Folded Spill
	add	x29, sp, #400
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
	mov	x19, x0
Lloh291:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh292:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh293:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB7_15
; %bb.1:
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x20
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #80]
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #88]
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #96]
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #104]
Lloh308:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGE
Lloh309:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGEOFF]
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	add	x2, sp, #80
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh313:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB7_11
; %bb.2:
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	fmov	d0, #0.50000000
	fmul	d10, d8, d0
	fmul	d14, d9, d0
	movi.2d	v12, #0000000000000000
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.203@PAGE
	mov.16b	v13, v9
LBB7_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_4 Depth 2
	mov	x19, #0                         ; =0x0
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh315:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh317:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	ldr	x25, [x28, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
LBB7_4:                                 ;   Parent Loop BB7_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB7_6
; %bb.5:                                ;   in Loop: Header=BB7_4 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB7_6:                                 ;   in Loop: Header=BB7_4 Depth=2
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v11, v0
	mov	x0, x26
	mov	x1, x24
	mov.16b	v1, v10
	bl	_objc_msgSend
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
	fcmp	d11, d14
	b.pl	LBB7_8
; %bb.7:                                ;   in Loop: Header=BB7_4 Depth=2
	bl	_CGRectGetMaxX
	fcmp	d12, d0
	fcsel	d12, d0, d12, mi
	b	LBB7_9
LBB7_8:                                 ;   in Loop: Header=BB7_4 Depth=2
	bl	_CGRectGetMinX
	fcmp	d13, d0
	fcsel	d13, d13, d0, mi
LBB7_9:                                 ;   in Loop: Header=BB7_4 Depth=2
	add	x19, x19, #1
	subs	x22, x22, #1
	b.ne	LBB7_4
; %bb.10:                               ;   in Loop: Header=BB7_3 Depth=1
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB7_3
	b	LBB7_12
LBB7_11:
	movi.2d	v12, #0000000000000000
	mov.16b	v13, v9
LBB7_12:
	mov	x0, x20
	bl	_objc_release
	fsub	d0, d9, d13
	fcmp	d12, d0
	fcsel	d1, d0, d12, mi
	fmov	d0, #6.00000000
	fadd	d10, d1, d0
	fmov	d1, #-2.00000000
	fmadd	d9, d10, d1, d9
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d1, x8
	fcmp	d9, d1
	b.ge	LBB7_14
; %bb.13:
	fadd	d10, d12, d0
	fsub	d0, d13, d12
	fmov	d1, #-12.00000000
	fadd	d0, d0, d1
	movi.2d	v1, #0000000000000000
	fmaxnm	d9, d0, d1
LBB7_14:
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	movi.2d	v1, #0000000000000000
	mov.16b	v0, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
LBB7_15:
	ldur	x8, [x29, #-160]
Lloh322:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh323:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh324:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_17
; %bb.16:
	ldp	x29, x30, [sp, #400]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #384]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #304]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #288]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #272]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #256]            ; 16-byte Folded Reload
	add	sp, sp, #416
	retab
LBB7_17:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdrGotLdr	Lloh291, Lloh292, Lloh293
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh308, Lloh310
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdrGotLdr	Lloh322, Lloh323, Lloh324
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView layoutSubviews]
lCPI8_0:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI8_1:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
lCPI8_2:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView layoutSubviews]":       ; @"\01-[MWWindowView layoutSubviews]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #464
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
	mov	x20, x0
Lloh325:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh326:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh327:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh328:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh329:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #312]
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	add	x0, sp, #312
	bl	_objc_msgSendSuper2
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.236@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.236@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Lloh338:
	adrp	x2, l__unnamed_cfstring_.240@PAGE
Lloh339:
	add	x2, x2, l__unnamed_cfstring_.240@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh343:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh344:
	adrp	x0, l__unnamed_cfstring_.245@PAGE
Lloh345:
	add	x0, x0, l__unnamed_cfstring_.245@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB8_5
; %bb.1:
	mov	x24, x0
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh347:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	_objc_release
	cbz	x25, LBB8_5
; %bb.2:
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh353:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_6
; %bb.3:
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	cbz	w0, LBB8_6
; %bb.4:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	b	LBB8_7
LBB8_5:
	mov	w23, #0                         ; =0x0
	b	LBB8_8
LBB8_6:
	mov	w23, #0                         ; =0x0
LBB8_7:
	mov	x0, x24
	bl	_objc_release
LBB8_8:
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh361:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov.16b	v11, v2
	mov.16b	v10, v3
	mov	x0, x25
	bl	_objc_release
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB8_12
; %bb.9:
	cmp	x21, #3
	b.eq	LBB8_17
; %bb.10:
	cmp	x21, #4
	b.ne	LBB8_18
; %bb.11:
Lloh366:
	adrp	x8, lCPI8_0@PAGE
Lloh367:
	ldr	d12, [x8, lCPI8_0@PAGEOFF]
	b	LBB8_19
LBB8_12:
	cbz	w23, LBB8_15
; %bb.13:
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh369:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh370:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh371:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #256]
	ldr	q0, [x8, #32]
	str	q0, [sp, #288]
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	add	x2, sp, #256
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x20
	cmp	x21, #1
	b.ne	LBB8_31
; %bb.14:
	mov.16b	v2, v11
	mov.16b	v3, v10
	b	LBB8_32
LBB8_15:
	cmp	x21, #3
	fcsel	d1, d9, d8, lo
	fcsel	d0, d8, d9, lo
	fdiv	d0, d11, d0
	fdiv	d1, d10, d1
	add	x8, sp, #48
	bl	_CGAffineTransformMakeScale
Lloh378:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh379:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp, #256]
	ldr	q0, [sp, #80]
	str	q0, [sp, #288]
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh381:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	add	x2, sp, #256
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v11, v0
	mov.16b	v10, v1
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh383:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov.16b	v0, v11
	mov.16b	v1, v10
	cmp	x21, #2
	b.hi	LBB8_33
; %bb.16:
	mov.16b	v2, v8
	mov.16b	v3, v9
	b	LBB8_34
LBB8_17:
Lloh384:
	adrp	x8, lCPI8_1@PAGE
Lloh385:
	ldr	d12, [x8, lCPI8_1@PAGEOFF]
	b	LBB8_19
LBB8_18:
	cmp	x21, #2
Lloh386:
	adrp	x8, lCPI8_2@PAGE
Lloh387:
	ldr	d0, [x8, lCPI8_2@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d12, d0, d1, eq
LBB8_19:
Lloh388:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh389:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #256]
	ldr	q2, [x8, #32]
	str	q2, [sp, #288]
	stp	q1, q0, [sp, #16]               ; 32-byte Folded Spill
	str	q2, [sp]                        ; 16-byte Folded Spill
	cbz	w23, LBB8_21
; %bb.20:
	cmp	x21, #2
	fcsel	d8, d10, d11, hi
	fcsel	d9, d11, d10, hi
Lloh390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh391:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x20
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	b	LBB8_24
LBB8_21:
	fcmp	d8, #0.0
	b.le	LBB8_24
; %bb.22:
	fcmp	d9, #0.0
	b.le	LBB8_24
; %bb.23:
	cmp	x21, #2
	fcsel	d0, d9, d8, hi
	fdiv	d0, d11, d0
	fcsel	d1, d8, d9, hi
	fdiv	d1, d10, d1
	add	x8, sp, #256
	bl	_CGAffineTransformMakeScale
LBB8_24:
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh393:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	q0, q1, [sp, #16]               ; 32-byte Folded Reload
	stp	q1, q0, [sp, #208]
	ldr	q0, [sp]                        ; 16-byte Folded Reload
	str	q0, [sp, #240]
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh395:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	add	x2, sp, #208
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh397:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	fmov	d0, #0.50000000
	fmul	d11, d11, d0
	fmul	d10, d10, d0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	mov.16b	v0, v11
	mov.16b	v1, v10
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldp	q0, q1, [sp, #256]
	stp	q0, q1, [sp, #208]
	ldr	q0, [sp, #288]
	str	q0, [sp, #240]
	add	x8, sp, #160
	add	x0, sp, #208
	mov.16b	v0, v12
	bl	_CGAffineTransformRotate
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #208]
	ldr	q0, [sp, #192]
	str	q0, [sp, #240]
	add	x2, sp, #208
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh403:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	add	x2, sp, #96
	add	x3, sp, #328
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB8_35
; %bb.25:
	mov	x22, x0
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.6@PAGE
LBB8_26:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_27 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x23, [x25, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
LBB8_27:                                ;   Parent Loop BB8_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB8_29
; %bb.28:                               ;   in Loop: Header=BB8_27 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB8_29:                                ;   in Loop: Header=BB8_27 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x26, lsl #3]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x23
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	add	x26, x26, #1
	subs	x22, x22, #1
	b.ne	LBB8_27
; %bb.30:                               ;   in Loop: Header=BB8_26 Depth=1
	add	x2, sp, #96
	add	x3, sp, #328
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB8_26
	b	LBB8_35
LBB8_31:
	mov.16b	v2, v10
	mov.16b	v3, v11
LBB8_32:
	bl	_objc_msgSend
	b	LBB8_36
LBB8_33:
	mov.16b	v2, v9
	mov.16b	v3, v8
LBB8_34:
	bl	_objc_msgSend
LBB8_35:
	mov	x0, x20
	bl	_objc_release
LBB8_36:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-136]
Lloh404:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh405:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh406:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_38
; %bb.37:
	add	sp, sp, #464
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	retab
LBB8_38:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpAdrp	Lloh334, Lloh336
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdrGotLdr	Lloh325, Lloh326, Lloh327
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpLdrGot	Lloh370, Lloh371
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpLdrGot	Lloh388, Lloh389
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdrGotLdr	Lloh404, Lloh405, Lloh406
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView followContentOrientation]
"-[MWWindowView followContentOrientation]": ; @"\01-[MWWindowView followContentOrientation]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d13, d12, [sp, #48]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x19, x0
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB9_9
; %bb.1:
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh410:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB9_9
; %bb.2:
Lloh411:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
Lloh412:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
Lloh413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh414:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB9_8
; %bb.3:
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x21, x0
	b.eq	LBB9_8
; %bb.4:
	cmp	x21, #2
	cset	w21, hi
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #3
	cset	w8, lo
	eor	w8, w21, w8
	tbnz	w8, #0, LBB9_7
; %bb.5:
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh420:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
	mov	x8, sp
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, sp
	bl	_CGAffineTransformIsIdentity
	cbz	w0, LBB9_7
; %bb.6:
Lloh421:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh422:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v12, v2
	mov.16b	v13, v3
	mov	x0, x21
	bl	_objc_release
	fsub	d0, d10, d12
	fadd	d2, d13, d0
	fsub	d0, d11, d13
	fadd	d3, d12, d0
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh426:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
LBB9_7:
Lloh427:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh428:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB9_8:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB9_9:
	mov	x0, x21
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp163
	brk	#0xc471
Ltmp163:
	b	_objc_release
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpAdrp	Lloh411, Lloh413
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpLdr	Lloh427, Lloh428
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView updateLayers]
lCPI10_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView updateLayers]":         ; @"\01-[MWWindowView updateLayers]"
	.cfi_startproc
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
	sub	sp, sp, #992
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
	mov	x28, x0
Lloh431:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh432:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh433:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbnz	x20, LBB10_48
; %bb.1:
Lloh436:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh437:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
	mov	x0, x28
	bl	_objc_msgSend
	cbz	w0, LBB10_48
; %bb.2:
Lloh438:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh439:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB10_48
; %bb.3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #400]
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x28
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
	str	x1, [sp, #112]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh445:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	add	x2, sp, #400
	sub	x3, x29, #240
	mov	x0, x22
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB10_10
; %bb.4:
	mov	x23, x0
	ldr	x8, [sp, #416]
	ldr	x24, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.277@PAGE
LBB10_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB10_6 Depth 2
	mov	x19, #0                         ; =0x0
	ldr	x25, [x26, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
LBB10_6:                                ;   Parent Loop BB10_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB10_8
; %bb.7:                                ;   in Loop: Header=BB10_6 Depth=2
	mov	x0, x22
	bl	_objc_enumerationMutation
LBB10_8:                                ;   in Loop: Header=BB10_6 Depth=2
	ldr	x8, [sp, #408]
	ldr	x0, [x8, x19, lsl #3]
	mov	x1, x25
	bl	_objc_msgSend
	add	x19, x19, #1
	subs	x23, x23, #1
	b.ne	LBB10_6
; %bb.9:                                ;   in Loop: Header=BB10_5 Depth=1
	add	x2, sp, #400
	sub	x3, x29, #240
	mov	x0, x22
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB10_5
LBB10_10:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh447:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	mov	x25, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w25, #0, LBB10_48
; %bb.11:
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	bl	_objc_release
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.281@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.281@PAGEOFF]
	mov	x0, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB10_47
; %bb.12:
	mov	x0, x28
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.283@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	bl	_objc_opt_respondsToSelector
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB10_47
; %bb.13:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	mov	x0, x24
	bl	_objc_retain
	mov	x21, x0
	add	x2, sp, #336
	add	x3, sp, #720
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cbz	x0, LBB10_36
; %bb.14:
	str	x21, [sp, #152]                 ; 8-byte Folded Spill
	stp	x24, x27, [sp, #24]             ; 16-byte Folded Spill
	mov	w26, #0                         ; =0x0
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	str	x8, [sp, #192]                  ; 8-byte Folded Spill
Lloh452:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh453:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh454:
	ldr	d0, [x8]
Lloh455:
	adrp	x8, lCPI10_0@PAGE
Lloh456:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fadd	d8, d0, d1
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.277@PAGE
	ldr	x19, [sp, #120]                 ; 8-byte Folded Reload
	ldr	x21, [sp, #104]                 ; 8-byte Folded Reload
	str	x28, [sp, #96]                  ; 8-byte Folded Spill
LBB10_15:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB10_16 Depth 2
                                        ;       Child Loop BB10_25 Depth 3
                                        ;         Child Loop BB10_26 Depth 4
	mov	x27, #0                         ; =0x0
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.288@PAGE
Lloh458:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.288@PAGEOFF]
Lloh459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.293@PAGE
Lloh460:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.293@PAGEOFF]
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh462:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh464:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	str	x8, [sp, #184]                  ; 8-byte Folded Spill
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh466:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	stp	x8, x9, [sp, #160]              ; 16-byte Folded Spill
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh468:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh470:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh472:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh474:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh476:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Lloh477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.302@PAGE
Lloh478:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.302@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.304@PAGE
Lloh480:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.304@PAGEOFF]
	str	x8, [sp, #176]                  ; 8-byte Folded Spill
Lloh481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh482:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh484:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
	stp	x8, x9, [sp, #128]              ; 16-byte Folded Spill
LBB10_16:                               ;   Parent Loop BB10_15 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB10_25 Depth 3
                                        ;         Child Loop BB10_26 Depth 4
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #192]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB10_18
; %bb.17:                               ;   in Loop: Header=BB10_16 Depth=2
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB10_18:                               ;   in Loop: Header=BB10_16 Depth=2
	ldr	x8, [sp, #344]
	ldr	x22, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB10_33
; %bb.19:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x22
	bl	_objc_opt_class
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
Lloh485:
	adrp	x2, l__unnamed_cfstring_.286@PAGE
Lloh486:
	add	x2, x2, l__unnamed_cfstring_.286@PAGEOFF
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_21
; %bb.20:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x23
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
Lloh487:
	adrp	x2, l__unnamed_cfstring_.291@PAGE
Lloh488:
	add	x2, x2, l__unnamed_cfstring_.291@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB10_31
LBB10_21:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x28
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x23, [sp]
Lloh489:
	adrp	x0, l__unnamed_cfstring_.296@PAGE
Lloh490:
	add	x0, x0, l__unnamed_cfstring_.296@PAGEOFF
	bl	_rl_log
	mov	x0, x25
	bl	_objc_release
Lloh491:
	adrp	x8, _updateLayers.kbWindow@PAGE
Lloh492:
	ldr	x0, [x8, _updateLayers.kbWindow@PAGEOFF]
	cbnz	x0, LBB10_23
; %bb.22:                               ;   in Loop: Header=BB10_16 Depth=2
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	adrp	x19, _updateLayers.kbWindow@PAGE
	ldr	x8, [x19, _updateLayers.kbWindow@PAGEOFF]
	str	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
	ldr	x2, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Lloh493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
LBB10_23:                               ;   in Loop: Header=BB10_16 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #272
	add	x3, sp, #592
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB10_30
; %bb.24:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x26, x0
	ldr	x8, [sp, #288]
	ldr	x19, [x8]
LBB10_25:                               ;   Parent Loop BB10_15 Depth=1
                                        ;     Parent Loop BB10_16 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB10_26 Depth 4
	mov	x21, #0                         ; =0x0
	ldr	x25, [x24, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
LBB10_26:                               ;   Parent Loop BB10_15 Depth=1
                                        ;     Parent Loop BB10_16 Depth=2
                                        ;       Parent Loop BB10_25 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB10_28
; %bb.27:                               ;   in Loop: Header=BB10_26 Depth=4
	mov	x0, x28
	bl	_objc_enumerationMutation
LBB10_28:                               ;   in Loop: Header=BB10_26 Depth=4
	ldr	x8, [sp, #280]
	ldr	x0, [x8, x21, lsl #3]
	mov	x1, x25
	bl	_objc_msgSend
	add	x21, x21, #1
	subs	x26, x26, #1
	b.ne	LBB10_26
; %bb.29:                               ;   in Loop: Header=BB10_25 Depth=3
	add	x2, sp, #272
	add	x3, sp, #592
	mov	x0, x28
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB10_25
LBB10_30:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x28
	bl	_objc_release
	adrp	x19, _updateLayers.kbWindow@PAGE
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x19, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	w26, #1                         ; =0x1
	ldr	x28, [sp, #96]                  ; 8-byte Folded Reload
	mov	x0, x28
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x19, [sp, #120]                 ; 8-byte Folded Reload
	ldr	x21, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB10_32
LBB10_31:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x28
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x28
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
LBB10_32:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x23
	bl	_objc_release
LBB10_33:                               ;   in Loop: Header=BB10_16 Depth=2
	mov	x0, x22
	bl	_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	cmp	x27, x8
	b.ne	LBB10_16
; %bb.34:                               ;   in Loop: Header=BB10_15 Depth=1
	add	x2, sp, #336
	add	x3, sp, #720
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cbnz	x0, LBB10_15
; %bb.35:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldp	x24, x27, [sp, #24]             ; 16-byte Folded Reload
	tbz	w26, #0, LBB10_37
	b	LBB10_46
LBB10_36:
	mov	x0, x21
	bl	_objc_release
LBB10_37:
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh496:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	mov	x0, x28
	bl	_objc_msgSend
	cbz	w0, LBB10_46
; %bb.38:
Lloh497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh498:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
	mov	x0, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
Lloh499:
	adrp	x8, _updateLayers.kbWindow@PAGE
Lloh500:
	ldr	x0, [x8, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh502:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	add	x2, sp, #208
	add	x3, sp, #464
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB10_45
; %bb.39:
	mov	x22, x0
	ldr	x8, [sp, #224]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.277@PAGE
LBB10_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB10_41 Depth 2
	mov	x19, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
LBB10_41:                               ;   Parent Loop BB10_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB10_43
; %bb.42:                               ;   in Loop: Header=BB10_41 Depth=2
	mov	x0, x21
	bl	_objc_enumerationMutation
LBB10_43:                               ;   in Loop: Header=BB10_41 Depth=2
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x19, lsl #3]
	mov	x1, x23
	bl	_objc_msgSend
	add	x19, x19, #1
	subs	x22, x22, #1
	b.ne	LBB10_41
; %bb.44:                               ;   in Loop: Header=BB10_40 Depth=1
	add	x2, sp, #208
	add	x3, sp, #464
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB10_40
LBB10_45:
	mov	x0, x21
	bl	_objc_release
Lloh503:
	adrp	x8, _updateLayers.kbWindow@PAGE
Lloh504:
	ldr	x0, [x8, _updateLayers.kbWindow@PAGEOFF]
Lloh505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.304@PAGE
Lloh506:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.304@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
LBB10_46:
Lloh507:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh508:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	mov	x0, x28
	bl	_objc_msgSend
LBB10_47:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
LBB10_48:
	ldur	x8, [x29, #-112]
Lloh509:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh510:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh511:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB10_50
; %bb.49:
	add	sp, sp, #992
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB10_50:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh434, Lloh435
	.loh AdrpLdrGotLdr	Lloh431, Lloh432, Lloh433
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpLdrGotLdr	Lloh452, Lloh453, Lloh454
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdrp	Lloh481, Lloh483
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdrp	Lloh475, Lloh477
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpAdrp	Lloh471, Lloh473
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdrp	Lloh459, Lloh461
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpAdrp	Lloh457, Lloh459
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpAdd	Lloh485, Lloh486
	.loh AdrpAdd	Lloh487, Lloh488
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpAdd	Lloh489, Lloh490
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpAdrp	Lloh503, Lloh505
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpLdrGotLdr	Lloh509, Lloh510, Lloh511
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBarPanAction:]
"-[MWWindowView titleBarPanAction:]":   ; @"\01-[MWWindowView titleBarPanAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-80]!             ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.312@PAGE
Lloh513:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.312@PAGEOFF]
	bl	_objc_msgSend
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh515:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
	cmp	x0, #1
	b.ne	LBB11_2
; %bb.1:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh517:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x23
	bl	_objc_release
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fsub	d0, d8, d0
	fsub	d1, d9, d1
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.320@PAGE
Lloh523:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.320@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	b	LBB11_3
LBB11_2:
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh525:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
LBB11_3:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x21
	bl	_objc_release
Lloh526:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.322@PAGE
Lloh527:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.322@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	fsub	d8, d8, d0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	fsub	d1, d9, d1
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh529:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp164
	brk	#0xc471
Ltmp164:
	b	_objc_release
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpLdr	Lloh526, Lloh527
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBarTapAction:]
"-[MWWindowView titleBarTapAction:]":   ; @"\01-[MWWindowView titleBarTapAction:]"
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
Lloh530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.320@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.320@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp165
	brk	#0xc471
Ltmp165:
	b	_objc_release
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh530, Lloh531
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView sizeChangePan:]
"-[MWWindowView sizeChangePan:]":       ; @"\01-[MWWindowView sizeChangePan:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-112]!          ; 16-byte Folded Spill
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
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	mov	x19, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.312@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.312@PAGEOFF]
	bl	_objc_msgSend
Lloh536:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh537:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.324@PAGE
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.203@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.326@PAGE
	cmp	x0, #1
	b.ne	LBB13_2
; %bb.1:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB13_2:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov.16b	v9, v0
	mov.16b	v8, v1
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.328@PAGE
Lloh539:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.328@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d10, d9, d0
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.330@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.330@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	w0, LBB13_4
; %bb.3:
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #1
	fdiv	d0, d8, d9
	fdiv	d1, d9, d8
	fcsel	d0, d0, d1, ne
	fmul	d8, d10, d0
	b	LBB13_5
LBB13_4:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d8, d8, d1
LBB13_5:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.332@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.332@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	fadd	d2, d10, d2
	fcvt	s4, d8
	fcvt	d4, s4
	fadd	d3, d3, d4
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh551:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.320@PAGE
Lloh553:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.320@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #112            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp166
	brk	#0xc471
Ltmp166:
	b	_objc_release
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh546, Lloh547
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView sizeChangeDoubleTap:]
lCPI14_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI14_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView sizeChangeDoubleTap:]": ; @"\01-[MWWindowView sizeChangeDoubleTap:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #208
	stp	d11, d10, [sp, #112]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	mov	x19, x0
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x20, #1
	fcsel	d9, d2, d3, eq
	fcsel	d10, d3, d2, eq
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh561:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x20
	bl	_objc_release
Lloh564:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh565:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x8, sp, #48
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #48]
Lloh566:
	adrp	x9, lCPI14_0@PAGE
Lloh567:
	ldr	d0, [x9, lCPI14_0@PAGEOFF]
	str	d0, [sp, #56]
	add	x8, x8, #16
	adrp	x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"@PAGE
	add	x16, x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh568:
	adrp	x8, "___block_descriptor_64_e8_32s_e5_v8?0l"@PAGE
Lloh569:
	add	x8, x8, "___block_descriptor_64_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #64]
	str	x19, [sp, #80]
	stp	d9, d10, [sp, #88]
	str	d8, [sp, #104]
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.334"@PAGE
	add	x16, x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.334"@PAGEOFF
	pacia	x16, x8
Lloh570:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh571:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x19, [sp, #40]
Lloh572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Lloh574:
	adrp	x8, lCPI14_1@PAGE
Lloh575:
	ldr	d0, [x8, lCPI14_1@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v1, #0000000000000000
	add	x3, sp, #48
	add	x4, sp, #8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.330@PAGE
Lloh577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.330@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	cbz	w0, LBB14_2
; %bb.1:
Lloh578:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh579:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh581:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh583:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh585:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	fmov	d8, #2.00000000
	b	LBB14_3
LBB14_2:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh587:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh589:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh591:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
LBB14_3:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	eor	w2, w20, #0x1
	mov	x0, x19
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	retab
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpAdrp	Lloh572, Lloh574
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpAdd	Lloh570, Lloh571
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdrp	Lloh578, Lloh580
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpLdr	Lloh592, Lloh593
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __36-[MWWindowView sizeChangeDoubleTap:]_block_invoke
"___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke": ; @"__36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh599:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	_objc_msgSend
	ldp	d2, d0, [x19, #40]
	ldr	d3, [x19, #56]
	fadd	d3, d0, d3
	ldr	x0, [x19, #32]
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp167
	brk	#0xc471
Ltmp167:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpLdr	Lloh598, Lloh599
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
	.p2align	2                               ; -- Begin function __36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.334
"___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.334": ; @"__36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.334"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh603:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh602, Lloh603
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView sizeChangeLongPressAction:]
lCPI19_0:
	.quad	0x4012d97c7f3321d2              ; double 4.7123889803846897
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView sizeChangeLongPressAction:]": ; @"\01-[MWWindowView sizeChangeLongPressAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x19, x0
Lloh604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.312@PAGE
Lloh605:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.312@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB19_6
; %bb.1:
Lloh606:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGE
Lloh607:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.340@PAGEOFF]
Lloh608:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh609:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.344@PAGE
Lloh611:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.344@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cmp	x20, #3
	b.eq	LBB19_4
; %bb.2:
	cmp	x20, #1
	b.ne	LBB19_6
; %bb.3:
Lloh612:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh613:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	b	LBB19_5
LBB19_4:
Lloh614:
	adrp	x8, lCPI19_0@PAGE
Lloh615:
	ldr	d0, [x8, lCPI19_0@PAGEOFF]
	mov	x8, sp
	bl	_CGAffineTransformMakeRotation
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #32]
LBB19_5:
	str	q0, [sp, #80]
Lloh616:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh617:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	add	x2, sp, #48
	mov	x0, x19
	bl	_objc_msgSend
LBB19_6:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh604, Lloh605
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpAdrp	Lloh606, Lloh608
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpLdrGot	Lloh612, Lloh613
	.loh AdrpLdr	Lloh614, Lloh615
	.loh AdrpLdr	Lloh616, Lloh617
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView closeButtonAction:]
"-[MWWindowView closeButtonAction:]":   ; @"\01-[MWWindowView closeButtonAction:]"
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
Lloh618:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.346@PAGE
Lloh619:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.346@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.151@PAGE
	cbz	x21, LBB20_4
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [x24, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB20_3
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB20_3:
Lloh620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh621:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB20_4:
Lloh622:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh623:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB20_8
; %bb.5:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [x24, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB20_7
; %bb.6:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB20_7:
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB20_8:
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh627:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_mw_keyboard_detach
	mov	x0, x20
	bl	_objc_release
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGE
	ldr	x20, [x23, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x20, LBB20_10
; %bb.9:
Lloh634:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGE
Lloh635:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGEOFF]
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh637:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
	mov	x2, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x22, [x23, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB20_10:
Lloh642:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
Lloh643:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh645:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
	mov	x0, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh646:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh647:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB20_12
; %bb.11:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB20_12:
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh649:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB20_14
; %bb.13:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB20_14:
Lloh650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh651:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh652:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh653:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp168
	brk	#0xc471
Ltmp168:
	b	_objc_release
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh634, Lloh636
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpLdr	Lloh650, Lloh651
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView minButtonAction:]
lCPI21_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI21_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView minButtonAction:]":     ; @"\01-[MWWindowView minButtonAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	x22, x21, [sp, #176]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #192]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #208]            ; 16-byte Folded Spill
	add	x29, sp, #208
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x0
Lloh654:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh655:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh659:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB21_2
; %bb.1:
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh661:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Lloh662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh663:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh665:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
Lloh666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh667:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh668:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh669:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh672:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh673:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	sub	x8, x29, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	stur	x16, [x29, #-80]
Lloh674:
	adrp	x9, lCPI21_0@PAGE
Lloh675:
	ldr	d0, [x9, lCPI21_0@PAGEOFF]
	stur	d0, [x29, #-72]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh676:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGE
Lloh677:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [x29, #-64]
	stp	x20, x19, [x29, #-48]
	add	x8, sp, #88
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #88]
	str	d0, [sp, #96]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke.371"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke.371"@PAGEOFF
	pacia	x16, x8
Lloh678:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh679:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #104]
	str	x20, [sp, #120]
Lloh680:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh681:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh682:
	adrp	x8, lCPI21_1@PAGE
Lloh683:
	ldr	d0, [x8, lCPI21_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	sub	x3, x29, #80
	add	x4, sp, #88
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh684:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh685:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldur	x0, [x29, #-40]
	b	LBB21_3
LBB21_2:
Lloh686:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh687:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh688:
	adrp	x9, lCPI21_0@PAGE
Lloh689:
	ldr	d0, [x9, lCPI21_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke_2"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke_2"@PAGEOFF
	pacia	x16, x8
Lloh690:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGE
Lloh691:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	stp	x20, x19, [sp, #72]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke_3"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke_3"@PAGEOFF
	pacia	x16, x8
Lloh692:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh693:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
Lloh694:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh695:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh696:
	adrp	x8, lCPI21_1@PAGE
Lloh697:
	ldr	d0, [x8, lCPI21_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh699:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [sp, #80]
LBB21_3:
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpAdrp	Lloh654, Lloh656
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpLdr	Lloh666, Lloh667
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpAdd	Lloh692, Lloh693
	.loh AdrpAdd	Lloh690, Lloh691
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpLdr	Lloh686, Lloh687
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke
"___32-[MWWindowView minButtonAction:]_block_invoke": ; @"__32-[MWWindowView minButtonAction:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh700:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh701:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh702:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh703:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	ldr	x0, [x19, #40]
Lloh706:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh707:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v3, v0
	ldr	x0, [x19, #32]
Lloh708:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh709:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d10, x8
	mov	x1, x21
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh711:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d3, #24.00000000
	mov	x1, x21
	mov.16b	v2, v10
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d3, #24.00000000
	mov	x1, x21
	mov.16b	v2, v10
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #40]
Lloh714:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh715:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh716:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh717:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp169
	brk	#0xc471
Ltmp169:
	b	_objc_release
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpLdr	Lloh714, Lloh715
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpLdr	Lloh710, Lloh711
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpLdr	Lloh706, Lloh707
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpLdr	Lloh702, Lloh703
	.loh AdrpLdr	Lloh700, Lloh701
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
	tbz	x16, #62, Ltmp170
	brk	#0xc471
Ltmp170:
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
	tbz	x16, #62, Ltmp171
	brk	#0xc471
Ltmp171:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke.371
"___32-[MWWindowView minButtonAction:]_block_invoke.371": ; @"__32-[MWWindowView minButtonAction:]_block_invoke.371"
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
Lloh718:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh719:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh720:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh721:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh722:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh723:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp172
	brk	#0xc471
Ltmp172:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh722, Lloh723
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpLdr	Lloh718, Lloh719
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke_2
"___32-[MWWindowView minButtonAction:]_block_invoke_2": ; @"__32-[MWWindowView minButtonAction:]_block_invoke_2"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh724:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh725:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh726:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh727:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh729:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	ldr	x0, [x19, #32]
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.373@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.373@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh733:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh734:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.375@PAGE
Lloh735:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.375@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	ldr	x0, [x19, #32]
Lloh736:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh737:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh738:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh739:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	ldr	x0, [x19, #32]
Lloh740:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh741:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #40]
Lloh742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh743:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh744:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh745:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp173
	brk	#0xc471
Ltmp173:
	b	_objc_release
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh724, Lloh725
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke_3
"___32-[MWWindowView minButtonAction:]_block_invoke_3": ; @"__32-[MWWindowView minButtonAction:]_block_invoke_3"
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
Lloh746:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh747:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh751:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp174
	brk	#0xc471
Ltmp174:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpLdr	Lloh746, Lloh747
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView maxButtonAction:]
lCPI28_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI28_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView maxButtonAction:]":     ; @"\01-[MWWindowView maxButtonAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh752:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh753:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x9, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh754:
	adrp	x10, lCPI28_0@PAGE
Lloh755:
	ldr	d0, [x10, lCPI28_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x9, x9, #16
	adrp	x16, "___32-[MWWindowView maxButtonAction:]_block_invoke"@PAGE
	add	x16, x16, "___32-[MWWindowView maxButtonAction:]_block_invoke"@PAGEOFF
	pacia	x16, x9
Lloh756:
	adrp	x9, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh757:
	add	x9, x9, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x9, [sp, #56]
	str	x0, [sp, #72]
	mov	x9, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d0, [sp, #8]
	add	x9, x9, #16
	adrp	x16, "___32-[MWWindowView maxButtonAction:]_block_invoke.380"@PAGE
	add	x16, x16, "___32-[MWWindowView maxButtonAction:]_block_invoke.380"@PAGEOFF
	pacia	x16, x9
Lloh758:
	adrp	x9, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh759:
	add	x9, x9, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x9, [sp, #16]
	str	x0, [sp, #32]
Lloh760:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh761:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Lloh762:
	adrp	x9, lCPI28_1@PAGE
Lloh763:
	ldr	d0, [x9, lCPI28_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpAdrp	Lloh760, Lloh762
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpLdr	Lloh752, Lloh753
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView maxButtonAction:]_block_invoke
"___32-[MWWindowView maxButtonAction:]_block_invoke": ; @"__32-[MWWindowView maxButtonAction:]_block_invoke"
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
Lloh764:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGE
Lloh765:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.162@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh767:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp175
	brk	#0xc471
Ltmp175:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpAdrp	Lloh764, Lloh766
	.loh AdrpLdr	Lloh764, Lloh765
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView maxButtonAction:]_block_invoke.380
"___32-[MWWindowView maxButtonAction:]_block_invoke.380": ; @"__32-[MWWindowView maxButtonAction:]_block_invoke.380"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh770:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh771:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh770, Lloh771
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView mainView]
"-[MWWindowView mainView]":             ; @"\01-[MWWindowView mainView]"
	.cfi_startproc
; %bb.0:
Lloh772:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh773:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh772, Lloh773
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMainView:]
"-[MWWindowView setMainView:]":         ; @"\01-[MWWindowView setMainView:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh774:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh775:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh774, Lloh775
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView bundleIdentifier]
"-[MWWindowView bundleIdentifier]":     ; @"\01-[MWWindowView bundleIdentifier]"
	.cfi_startproc
; %bb.0:
Lloh776:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh777:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh776, Lloh777
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setBundleIdentifier:]
"-[MWWindowView setBundleIdentifier:]": ; @"\01-[MWWindowView setBundleIdentifier:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh778:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh779:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh778, Lloh779
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView contentView]
"-[MWWindowView contentView]":          ; @"\01-[MWWindowView contentView]"
	.cfi_startproc
; %bb.0:
Lloh780:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh781:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh780, Lloh781
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setContentView:]
"-[MWWindowView setContentView:]":      ; @"\01-[MWWindowView setContentView:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh782:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh783:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh782, Lloh783
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleLabel]
"-[MWWindowView titleLabel]":           ; @"\01-[MWWindowView titleLabel]"
	.cfi_startproc
; %bb.0:
Lloh784:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh785:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh784, Lloh785
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setTitleLabel:]
"-[MWWindowView setTitleLabel:]":       ; @"\01-[MWWindowView setTitleLabel:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh786:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh787:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh786, Lloh787
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView oldRequester]
"-[MWWindowView oldRequester]":         ; @"\01-[MWWindowView oldRequester]"
	.cfi_startproc
; %bb.0:
Lloh788:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh789:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh788, Lloh789
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOldRequester:]
"-[MWWindowView setOldRequester:]":     ; @"\01-[MWWindowView setOldRequester:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh790:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh791:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh790, Lloh791
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBar]
"-[MWWindowView titleBar]":             ; @"\01-[MWWindowView titleBar]"
	.cfi_startproc
; %bb.0:
Lloh792:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh793:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh792, Lloh793
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setTitleBar:]
"-[MWWindowView setTitleBar:]":         ; @"\01-[MWWindowView setTitleBar:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh794:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh795:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh794, Lloh795
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView closeButton]
"-[MWWindowView closeButton]":          ; @"\01-[MWWindowView closeButton]"
	.cfi_startproc
; %bb.0:
Lloh796:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh797:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh796, Lloh797
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setCloseButton:]
"-[MWWindowView setCloseButton:]":      ; @"\01-[MWWindowView setCloseButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh798:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh799:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh798, Lloh799
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView minButton]
"-[MWWindowView minButton]":            ; @"\01-[MWWindowView minButton]"
	.cfi_startproc
; %bb.0:
Lloh800:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh801:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh800, Lloh801
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMinButton:]
"-[MWWindowView setMinButton:]":        ; @"\01-[MWWindowView setMinButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh802:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh803:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh802, Lloh803
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView maxButton]
"-[MWWindowView maxButton]":            ; @"\01-[MWWindowView maxButton]"
	.cfi_startproc
; %bb.0:
Lloh804:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh805:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh804, Lloh805
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMaxButton:]
"-[MWWindowView setMaxButton:]":        ; @"\01-[MWWindowView setMaxButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh806:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh807:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh806, Lloh807
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView sizeChanger]
"-[MWWindowView sizeChanger]":          ; @"\01-[MWWindowView sizeChanger]"
	.cfi_startproc
; %bb.0:
Lloh808:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh809:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh808, Lloh809
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSizeChanger:]
"-[MWWindowView setSizeChanger:]":      ; @"\01-[MWWindowView setSizeChanger:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh810:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh811:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh810, Lloh811
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView isOpen]
"-[MWWindowView isOpen]":               ; @"\01-[MWWindowView isOpen]"
	.cfi_startproc
; %bb.0:
Lloh812:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGE
Lloh813:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh812, Lloh813
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setIsOpen:]
"-[MWWindowView setIsOpen:]":           ; @"\01-[MWWindowView setIsOpen:]"
	.cfi_startproc
; %bb.0:
Lloh814:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGE
Lloh815:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh814, Lloh815
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView showsKeyboard]
"-[MWWindowView showsKeyboard]":        ; @"\01-[MWWindowView showsKeyboard]"
	.cfi_startproc
; %bb.0:
Lloh816:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._showsKeyboard@PAGE
Lloh817:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._showsKeyboard@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh816, Lloh817
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setShowsKeyboard:]
"-[MWWindowView setShowsKeyboard:]":    ; @"\01-[MWWindowView setShowsKeyboard:]"
	.cfi_startproc
; %bb.0:
Lloh818:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._showsKeyboard@PAGE
Lloh819:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._showsKeyboard@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh818, Lloh819
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView sceneViewController]
"-[MWWindowView sceneViewController]":  ; @"\01-[MWWindowView sceneViewController]"
	.cfi_startproc
; %bb.0:
Lloh820:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGE
Lloh821:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh820, Lloh821
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSceneViewController:]
"-[MWWindowView setSceneViewController:]": ; @"\01-[MWWindowView setSceneViewController:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh822:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGE
Lloh823:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh822, Lloh823
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView keyboardPath]
"-[MWWindowView keyboardPath]":         ; @"\01-[MWWindowView keyboardPath]"
	.cfi_startproc
; %bb.0:
Lloh824:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGE
Lloh825:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh824, Lloh825
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setKeyboardPath:]
"-[MWWindowView setKeyboardPath:]":     ; @"\01-[MWWindowView setKeyboardPath:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh826:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGE
Lloh827:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh826, Lloh827
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView offset]
"-[MWWindowView offset]":               ; @"\01-[MWWindowView offset]"
	.cfi_startproc
; %bb.0:
Lloh828:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._offset@PAGE
Lloh829:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._offset@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh828, Lloh829
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOffset:]
"-[MWWindowView setOffset:]":           ; @"\01-[MWWindowView setOffset:]"
	.cfi_startproc
; %bb.0:
Lloh830:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._offset@PAGE
Lloh831:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._offset@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh830, Lloh831
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView prevPos]
"-[MWWindowView prevPos]":              ; @"\01-[MWWindowView prevPos]"
	.cfi_startproc
; %bb.0:
Lloh832:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGE
Lloh833:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh832, Lloh833
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setPrevPos:]
"-[MWWindowView setPrevPos:]":          ; @"\01-[MWWindowView setPrevPos:]"
	.cfi_startproc
; %bb.0:
Lloh834:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGE
Lloh835:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh834, Lloh835
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView oldFrame]
"-[MWWindowView oldFrame]":             ; @"\01-[MWWindowView oldFrame]"
	.cfi_startproc
; %bb.0:
Lloh836:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGE
Lloh837:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh836, Lloh837
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOldFrame:]
"-[MWWindowView setOldFrame:]":         ; @"\01-[MWWindowView setOldFrame:]"
	.cfi_startproc
; %bb.0:
Lloh838:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGE
Lloh839:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh838, Lloh839
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView prevFrame]
"-[MWWindowView prevFrame]":            ; @"\01-[MWWindowView prevFrame]"
	.cfi_startproc
; %bb.0:
Lloh840:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGE
Lloh841:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh840, Lloh841
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setPrevFrame:]
"-[MWWindowView setPrevFrame:]":        ; @"\01-[MWWindowView setPrevFrame:]"
	.cfi_startproc
; %bb.0:
Lloh842:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGE
Lloh843:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh842, Lloh843
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView isAspectLock]
"-[MWWindowView isAspectLock]":         ; @"\01-[MWWindowView isAspectLock]"
	.cfi_startproc
; %bb.0:
Lloh844:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGE
Lloh845:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh844, Lloh845
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setIsAspectLock:]
"-[MWWindowView setIsAspectLock:]":     ; @"\01-[MWWindowView setIsAspectLock:]"
	.cfi_startproc
; %bb.0:
Lloh846:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGE
Lloh847:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh846, Lloh847
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView saveTitleLabelFrame]
"-[MWWindowView saveTitleLabelFrame]":  ; @"\01-[MWWindowView saveTitleLabelFrame]"
	.cfi_startproc
; %bb.0:
Lloh848:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGE
Lloh849:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh848, Lloh849
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSaveTitleLabelFrame:]
"-[MWWindowView setSaveTitleLabelFrame:]": ; @"\01-[MWWindowView setSaveTitleLabelFrame:]"
	.cfi_startproc
; %bb.0:
Lloh850:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGE
Lloh851:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh850, Lloh851
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView saveMinButtonFrame]
"-[MWWindowView saveMinButtonFrame]":   ; @"\01-[MWWindowView saveMinButtonFrame]"
	.cfi_startproc
; %bb.0:
Lloh852:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGE
Lloh853:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh852, Lloh853
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSaveMinButtonFrame:]
"-[MWWindowView setSaveMinButtonFrame:]": ; @"\01-[MWWindowView setSaveMinButtonFrame:]"
	.cfi_startproc
; %bb.0:
Lloh854:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGE
Lloh855:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh854, Lloh855
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView scene]
"-[MWWindowView scene]":                ; @"\01-[MWWindowView scene]"
	.cfi_startproc
; %bb.0:
Lloh856:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh857:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh856, Lloh857
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setScene:]
"-[MWWindowView setScene:]":            ; @"\01-[MWWindowView setScene:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh858:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh859:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh858, Lloh859
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView laidOutOrientation]
"-[MWWindowView laidOutOrientation]":   ; @"\01-[MWWindowView laidOutOrientation]"
	.cfi_startproc
; %bb.0:
Lloh860:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGE
Lloh861:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh860, Lloh861
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setLaidOutOrientation:]
"-[MWWindowView setLaidOutOrientation:]": ; @"\01-[MWWindowView setLaidOutOrientation:]"
	.cfi_startproc
; %bb.0:
Lloh862:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGE
Lloh863:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGEOFF]
	add	x8, x0, x8
	str	x2, [x8]
	ret
	.loh AdrpLdr	Lloh862, Lloh863
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView foregroundAssertion]
"-[MWWindowView foregroundAssertion]":  ; @"\01-[MWWindowView foregroundAssertion]"
	.cfi_startproc
; %bb.0:
Lloh864:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh865:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh864, Lloh865
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setForegroundAssertion:]
"-[MWWindowView setForegroundAssertion:]": ; @"\01-[MWWindowView setForegroundAssertion:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh866:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh867:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh866, Lloh867
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView processAssertion]
"-[MWWindowView processAssertion]":     ; @"\01-[MWWindowView processAssertion]"
	.cfi_startproc
; %bb.0:
Lloh868:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh869:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh868, Lloh869
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setProcessAssertion:]
"-[MWWindowView setProcessAssertion:]": ; @"\01-[MWWindowView setProcessAssertion:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh870:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh871:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh870, Lloh871
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView .cxx_destruct]
"-[MWWindowView .cxx_destruct]":        ; @"\01-[MWWindowView .cxx_destruct]"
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
Lloh872:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh873:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh874:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh875:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh876:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh877:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh878:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGE
Lloh879:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._keyboardPath@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh880:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGE
Lloh881:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sceneViewController@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh882:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh883:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh884:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh885:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh886:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh887:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh888:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh889:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh890:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh891:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh892:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh893:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh894:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh895:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh896:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh897:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh898:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh899:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh900:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh901:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp176
	brk	#0xc471
Ltmp176:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh900, Lloh901
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpLdr	Lloh894, Lloh895
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpLdr	Lloh888, Lloh889
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpLdr	Lloh876, Lloh877
	.loh AdrpLdr	Lloh874, Lloh875
	.loh AdrpLdr	Lloh872, Lloh873
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_MWWindowView      ; @"OBJC_CLASS_$_MWWindowView"
	.p2align	3, 0x0
_OBJC_CLASS_$_MWWindowView:
	.quad	_OBJC_METACLASS_$_MWWindowView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_MWWindowView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_MWWindowView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_MWThemeManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"reload"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"grayColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setBorderColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"setIsAspectLock:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"setIsOpen:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.26"
_OBJC_CLASSLIST_REFERENCES_$_.26:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"titleBarHeight"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"titleBarColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setTitleBar:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"darkGrayColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"setMainView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.43"
_OBJC_CLASSLIST_REFERENCES_$_.43:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"titleLabelFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"titleLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"setTextColor:"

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
	.asciz	"titleLabelFontSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"setTitleLabel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_UIButton

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"closeButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"closeButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"closeButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"closeButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"closeButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"setCloseButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"minButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"minButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"minButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"minButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"minButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"setMinButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"maxButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"maxButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"maxButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"maxButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"maxButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"setMaxButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"stretchButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"stretchButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"stretchButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"setBorderWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"stretchButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"setSizeChanger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.114"
_OBJC_CLASSLIST_REFERENCES_$_.114:
	.quad	_OBJC_CLASS_$_UIPanGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"titleBarPanAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.121"
_OBJC_CLASSLIST_REFERENCES_$_.121:
	.quad	_OBJC_CLASS_$_UITapGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"titleBarTapAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"sizeChangePan:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"sizeChangeDoubleTap:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"setNumberOfTapsRequired:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.130"
_OBJC_CLASSLIST_REFERENCES_$_.130:
	.quad	_OBJC_CLASS_$_UILongPressGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"sizeChangeLongPressAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.134
_OBJC_SELECTOR_REFERENCES_.134:
	.quad	l_OBJC_METH_VAR_NAME_.133

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.135"
_OBJC_CLASSLIST_REFERENCES_$_.135:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"constraintWithItem:attribute:relatedBy:toItem:attribute:multiplier:constant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"addConstraint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"setBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"setContentView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"setScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"contentViewFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"setSceneViewController:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"applyHostOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"mainView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.155
_OBJC_SELECTOR_REFERENCES_.155:
	.quad	l_OBJC_METH_VAR_NAME_.154

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"contentView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"contentViewOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.162"
_OBJC_CLASSLIST_REFERENCES_$_.162:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"systemInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"settings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"clientSettings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.172
_OBJC_SELECTOR_REFERENCES_.172:
	.quad	l_OBJC_METH_VAR_NAME_.171

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"supportedInterfaceOrientations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.174
_OBJC_SELECTOR_REFERENCES_.174:
	.quad	l_OBJC_METH_VAR_NAME_.173

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.176
_OBJC_SELECTOR_REFERENCES_.176:
	.quad	l_OBJC_METH_VAR_NAME_.175

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"setInterfaceOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"updateSettings:withTransitionContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"updateSettings:withTransitionContext:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"interfaceOrientationMode"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.185:              ; @OBJC_METH_VAR_NAME_.185
	.asciz	"contentIsCounterRotated"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.186
_OBJC_SELECTOR_REFERENCES_.186:
	.quad	l_OBJC_METH_VAR_NAME_.185

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.187"
_OBJC_CLASSLIST_REFERENCES_$_.187:
	.quad	_OBJC_CLASS_$_NSInvocation

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"methodSignatureForSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"invocationWithMethodSignature:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"setSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"setTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"invoke"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"getReturnValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.199
_OBJC_SELECTOR_REFERENCES_.199:
	.quad	l_OBJC_METH_VAR_NAME_.198

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.202:              ; @OBJC_METH_VAR_NAME_.202
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.203
_OBJC_SELECTOR_REFERENCES_.203:
	.quad	l_OBJC_METH_VAR_NAME_.202

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.204:              ; @OBJC_METH_VAR_NAME_.204
	.asciz	"mutableSettings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.205
_OBJC_SELECTOR_REFERENCES_.205:
	.quad	l_OBJC_METH_VAR_NAME_.204

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"setArgument:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.207
_OBJC_SELECTOR_REFERENCES_.207:
	.quad	l_OBJC_METH_VAR_NAME_.206

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"isOpen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.209
_OBJC_SELECTOR_REFERENCES_.209:
	.quad	l_OBJC_METH_VAR_NAME_.208

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"titleBar"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.214:              ; @OBJC_METH_VAR_NAME_.214
	.asciz	"closeButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.215
_OBJC_SELECTOR_REFERENCES_.215:
	.quad	l_OBJC_METH_VAR_NAME_.214

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.216:              ; @OBJC_METH_VAR_NAME_.216
	.asciz	"minButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.217
_OBJC_SELECTOR_REFERENCES_.217:
	.quad	l_OBJC_METH_VAR_NAME_.216

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"maxButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.219
_OBJC_SELECTOR_REFERENCES_.219:
	.quad	l_OBJC_METH_VAR_NAME_.218

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"sizeChanger"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.221
_OBJC_SELECTOR_REFERENCES_.221:
	.quad	l_OBJC_METH_VAR_NAME_.220

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.222"
_OBJC_CLASSLIST_REFERENCES_$_.222:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.226
_OBJC_SELECTOR_REFERENCES_.226:
	.quad	l_OBJC_METH_VAR_NAME_.225

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"center"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.228
_OBJC_SELECTOR_REFERENCES_.228:
	.quad	l_OBJC_METH_VAR_NAME_.227

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"titleLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.232
_OBJC_SELECTOR_REFERENCES_.232:
	.quad	l_OBJC_METH_VAR_NAME_.231

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"layoutSubviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.234
_OBJC_SELECTOR_REFERENCES_.234:
	.quad	l_OBJC_METH_VAR_NAME_.233

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"layoutTitleBar"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.236
_OBJC_SELECTOR_REFERENCES_.236:
	.quad	l_OBJC_METH_VAR_NAME_.235

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.237"
_OBJC_CLASSLIST_REFERENCES_$_.237:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	67                              ; 0x43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.section	__TEXT,__cstring,cstring_literals
l_.str.244:                             ; @.str.244
	.asciz	"SBApplicationController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.245
l__unnamed_cfstring_.245:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.244
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.247
_OBJC_SELECTOR_REFERENCES_.247:
	.quad	l_OBJC_METH_VAR_NAME_.246

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"applicationWithBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.249
_OBJC_SELECTOR_REFERENCES_.249:
	.quad	l_OBJC_METH_VAR_NAME_.248

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"isMedusaCapable"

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
	.asciz	"setLaidOutOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"updateContentViewFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.259
_OBJC_SELECTOR_REFERENCES_.259:
	.quad	l_OBJC_METH_VAR_NAME_.258

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.261
_OBJC_SELECTOR_REFERENCES_.261:
	.quad	l_OBJC_METH_VAR_NAME_.260

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.263
_OBJC_SELECTOR_REFERENCES_.263:
	.quad	l_OBJC_METH_VAR_NAME_.262

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.265
_OBJC_SELECTOR_REFERENCES_.265:
	.quad	l_OBJC_METH_VAR_NAME_.264

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"laidOutOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.267
_OBJC_SELECTOR_REFERENCES_.267:
	.quad	l_OBJC_METH_VAR_NAME_.266

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"transform"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"setNeedsLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"layoutIfNeeded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.273
_OBJC_SELECTOR_REFERENCES_.273:
	.quad	l_OBJC_METH_VAR_NAME_.272

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"sceneViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.275
_OBJC_SELECTOR_REFERENCES_.275:
	.quad	l_OBJC_METH_VAR_NAME_.274

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"layerManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.280:              ; @OBJC_METH_VAR_NAME_.280
	.asciz	"layers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.281
_OBJC_SELECTOR_REFERENCES_.281:
	.quad	l_OBJC_METH_VAR_NAME_.280

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"_createHostViewForLayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.283
_OBJC_SELECTOR_REFERENCES_.283:
	.quad	l_OBJC_METH_VAR_NAME_.282

.zerofill __DATA,__bss,_updateLayers.kbWindow,8,3 ; @updateLayers.kbWindow
	.section	__TEXT,__cstring,cstring_literals
l_.str.285:                             ; @.str.285
	.asciz	"_UIExternalSceneLayerHostView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.286
l__unnamed_cfstring_.286:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.285
	.quad	29                              ; 0x1d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.287:              ; @OBJC_METH_VAR_NAME_.287
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.288
_OBJC_SELECTOR_REFERENCES_.288:
	.quad	l_OBJC_METH_VAR_NAME_.287

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"Keyboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.292:              ; @OBJC_METH_VAR_NAME_.292
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.293
_OBJC_SELECTOR_REFERENCES_.293:
	.quad	l_OBJC_METH_VAR_NAME_.292

	.section	__TEXT,__cstring,cstring_literals
l_.str.295:                             ; @.str.295
	.asciz	"[MilkyWay] keyboard layer of %@ in a %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.296
l__unnamed_cfstring_.296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.295
	.quad	39                              ; 0x27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"initWithNoRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.298
_OBJC_SELECTOR_REFERENCES_.298:
	.quad	l_OBJC_METH_VAR_NAME_.297

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.300
_OBJC_SELECTOR_REFERENCES_.300:
	.quad	l_OBJC_METH_VAR_NAME_.299

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.301:              ; @OBJC_METH_VAR_NAME_.301
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.302
_OBJC_SELECTOR_REFERENCES_.302:
	.quad	l_OBJC_METH_VAR_NAME_.301

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.303:              ; @OBJC_METH_VAR_NAME_.303
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.304
_OBJC_SELECTOR_REFERENCES_.304:
	.quad	l_OBJC_METH_VAR_NAME_.303

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"setShowsKeyboard:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.306
_OBJC_SELECTOR_REFERENCES_.306:
	.quad	l_OBJC_METH_VAR_NAME_.305

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"showsKeyboard"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.311:              ; @OBJC_METH_VAR_NAME_.311
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.312
_OBJC_SELECTOR_REFERENCES_.312:
	.quad	l_OBJC_METH_VAR_NAME_.311

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.314
_OBJC_SELECTOR_REFERENCES_.314:
	.quad	l_OBJC_METH_VAR_NAME_.313

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.316
_OBJC_SELECTOR_REFERENCES_.316:
	.quad	l_OBJC_METH_VAR_NAME_.315

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"setOffset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.318
_OBJC_SELECTOR_REFERENCES_.318:
	.quad	l_OBJC_METH_VAR_NAME_.317

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.319:              ; @OBJC_METH_VAR_NAME_.319
	.asciz	"bringSubviewToFront:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.320
_OBJC_SELECTOR_REFERENCES_.320:
	.quad	l_OBJC_METH_VAR_NAME_.319

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.321:              ; @OBJC_METH_VAR_NAME_.321
	.asciz	"offset"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.322
_OBJC_SELECTOR_REFERENCES_.322:
	.quad	l_OBJC_METH_VAR_NAME_.321

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"setPrevPos:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.324
_OBJC_SELECTOR_REFERENCES_.324:
	.quad	l_OBJC_METH_VAR_NAME_.323

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"setOldFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.326
_OBJC_SELECTOR_REFERENCES_.326:
	.quad	l_OBJC_METH_VAR_NAME_.325

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"prevPos"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.328
_OBJC_SELECTOR_REFERENCES_.328:
	.quad	l_OBJC_METH_VAR_NAME_.327

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"isAspectLock"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.330
_OBJC_SELECTOR_REFERENCES_.330:
	.quad	l_OBJC_METH_VAR_NAME_.329

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.331:              ; @OBJC_METH_VAR_NAME_.331
	.asciz	"oldFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.332
_OBJC_SELECTOR_REFERENCES_.332:
	.quad	l_OBJC_METH_VAR_NAME_.331

	.section	__TEXT,__cstring,cstring_literals
l_.str.333:                             ; @.str.333
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_64_e8_32s_e5_v8?0l" ; @"__block_descriptor_64_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_64_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_64_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_64_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	64                              ; 0x40
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.333
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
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
	.quad	l_.str.335
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.339
_OBJC_SELECTOR_REFERENCES_.339:
	.quad	l_OBJC_METH_VAR_NAME_.338

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.340"
_OBJC_CLASSLIST_REFERENCES_$_.340:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.342
_OBJC_SELECTOR_REFERENCES_.342:
	.quad	l_OBJC_METH_VAR_NAME_.341

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.343:              ; @OBJC_METH_VAR_NAME_.343
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.344
_OBJC_SELECTOR_REFERENCES_.344:
	.quad	l_OBJC_METH_VAR_NAME_.343

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"foregroundAssertion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.346
_OBJC_SELECTOR_REFERENCES_.346:
	.quad	l_OBJC_METH_VAR_NAME_.345

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"setForegroundAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.348
_OBJC_SELECTOR_REFERENCES_.348:
	.quad	l_OBJC_METH_VAR_NAME_.347

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"processAssertion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.350
_OBJC_SELECTOR_REFERENCES_.350:
	.quad	l_OBJC_METH_VAR_NAME_.349

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"setProcessAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.353"
_OBJC_CLASSLIST_REFERENCES_$_.353:
	.quad	_OBJC_CLASS_$_MWSceneHelper

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"stopKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.355
_OBJC_SELECTOR_REFERENCES_.355:
	.quad	l_OBJC_METH_VAR_NAME_.354

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"identifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.357
_OBJC_SELECTOR_REFERENCES_.357:
	.quad	l_OBJC_METH_VAR_NAME_.356

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.358"
_OBJC_CLASSLIST_REFERENCES_$_.358:
	.quad	_OBJC_CLASS_$_MWBackgrounderManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"setForegroundSceneID:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.360
_OBJC_SELECTOR_REFERENCES_.360:
	.quad	l_OBJC_METH_VAR_NAME_.359

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"sleepScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.362
_OBJC_SELECTOR_REFERENCES_.362:
	.quad	l_OBJC_METH_VAR_NAME_.361

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"removeWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.364
_OBJC_SELECTOR_REFERENCES_.364:
	.quad	l_OBJC_METH_VAR_NAME_.363

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"setPrevFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"setSaveTitleLabelFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"setSaveMinButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.private_extern	"___block_descriptor_48_e8_32s40s_e5_v8?0l" ; @"__block_descriptor_48_e8_32s40s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_e8_32s40s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_48_e8_32s40s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_48_e8_32s40s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.333
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.372:              ; @OBJC_METH_VAR_NAME_.372
	.asciz	"prevFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.373
_OBJC_SELECTOR_REFERENCES_.373:
	.quad	l_OBJC_METH_VAR_NAME_.372

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"saveMinButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.375
_OBJC_SELECTOR_REFERENCES_.375:
	.quad	l_OBJC_METH_VAR_NAME_.374

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"saveTitleLabelFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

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
	.quad	l_.str.333
	.quad	256                             ; 0x100

	.private_extern	_OBJC_IVAR_$_MWWindowView._mainView ; @"OBJC_IVAR_$_MWWindowView._mainView"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWWindowView._mainView
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._mainView:
	.long	16                              ; 0x10

	.private_extern	_OBJC_IVAR_$_MWWindowView._bundleIdentifier ; @"OBJC_IVAR_$_MWWindowView._bundleIdentifier"
	.globl	_OBJC_IVAR_$_MWWindowView._bundleIdentifier
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._bundleIdentifier:
	.long	24                              ; 0x18

	.private_extern	_OBJC_IVAR_$_MWWindowView._contentView ; @"OBJC_IVAR_$_MWWindowView._contentView"
	.globl	_OBJC_IVAR_$_MWWindowView._contentView
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._contentView:
	.long	32                              ; 0x20

	.private_extern	_OBJC_IVAR_$_MWWindowView._titleLabel ; @"OBJC_IVAR_$_MWWindowView._titleLabel"
	.globl	_OBJC_IVAR_$_MWWindowView._titleLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._titleLabel:
	.long	40                              ; 0x28

	.private_extern	_OBJC_IVAR_$_MWWindowView._oldRequester ; @"OBJC_IVAR_$_MWWindowView._oldRequester"
	.globl	_OBJC_IVAR_$_MWWindowView._oldRequester
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._oldRequester:
	.long	48                              ; 0x30

	.private_extern	_OBJC_IVAR_$_MWWindowView._titleBar ; @"OBJC_IVAR_$_MWWindowView._titleBar"
	.globl	_OBJC_IVAR_$_MWWindowView._titleBar
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._titleBar:
	.long	56                              ; 0x38

	.private_extern	_OBJC_IVAR_$_MWWindowView._closeButton ; @"OBJC_IVAR_$_MWWindowView._closeButton"
	.globl	_OBJC_IVAR_$_MWWindowView._closeButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._closeButton:
	.long	64                              ; 0x40

	.private_extern	_OBJC_IVAR_$_MWWindowView._minButton ; @"OBJC_IVAR_$_MWWindowView._minButton"
	.globl	_OBJC_IVAR_$_MWWindowView._minButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._minButton:
	.long	72                              ; 0x48

	.private_extern	_OBJC_IVAR_$_MWWindowView._maxButton ; @"OBJC_IVAR_$_MWWindowView._maxButton"
	.globl	_OBJC_IVAR_$_MWWindowView._maxButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._maxButton:
	.long	80                              ; 0x50

	.private_extern	_OBJC_IVAR_$_MWWindowView._sizeChanger ; @"OBJC_IVAR_$_MWWindowView._sizeChanger"
	.globl	_OBJC_IVAR_$_MWWindowView._sizeChanger
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._sizeChanger:
	.long	88                              ; 0x58

	.private_extern	_OBJC_IVAR_$_MWWindowView._isOpen ; @"OBJC_IVAR_$_MWWindowView._isOpen"
	.globl	_OBJC_IVAR_$_MWWindowView._isOpen
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._isOpen:
	.long	8                               ; 0x8

	.private_extern	_OBJC_IVAR_$_MWWindowView._showsKeyboard ; @"OBJC_IVAR_$_MWWindowView._showsKeyboard"
	.globl	_OBJC_IVAR_$_MWWindowView._showsKeyboard
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._showsKeyboard:
	.long	9                               ; 0x9

	.private_extern	_OBJC_IVAR_$_MWWindowView._sceneViewController ; @"OBJC_IVAR_$_MWWindowView._sceneViewController"
	.globl	_OBJC_IVAR_$_MWWindowView._sceneViewController
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._sceneViewController:
	.long	96                              ; 0x60

	.private_extern	_OBJC_IVAR_$_MWWindowView._keyboardPath ; @"OBJC_IVAR_$_MWWindowView._keyboardPath"
	.globl	_OBJC_IVAR_$_MWWindowView._keyboardPath
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._keyboardPath:
	.long	104                             ; 0x68

	.private_extern	_OBJC_IVAR_$_MWWindowView._offset ; @"OBJC_IVAR_$_MWWindowView._offset"
	.globl	_OBJC_IVAR_$_MWWindowView._offset
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._offset:
	.long	144                             ; 0x90

	.private_extern	_OBJC_IVAR_$_MWWindowView._prevPos ; @"OBJC_IVAR_$_MWWindowView._prevPos"
	.globl	_OBJC_IVAR_$_MWWindowView._prevPos
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._prevPos:
	.long	160                             ; 0xa0

	.private_extern	_OBJC_IVAR_$_MWWindowView._oldFrame ; @"OBJC_IVAR_$_MWWindowView._oldFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._oldFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._oldFrame:
	.long	176                             ; 0xb0

	.private_extern	_OBJC_IVAR_$_MWWindowView._prevFrame ; @"OBJC_IVAR_$_MWWindowView._prevFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._prevFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._prevFrame:
	.long	208                             ; 0xd0

	.private_extern	_OBJC_IVAR_$_MWWindowView._isAspectLock ; @"OBJC_IVAR_$_MWWindowView._isAspectLock"
	.globl	_OBJC_IVAR_$_MWWindowView._isAspectLock
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._isAspectLock:
	.long	10                              ; 0xa

	.private_extern	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame ; @"OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame:
	.long	240                             ; 0xf0

	.private_extern	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame ; @"OBJC_IVAR_$_MWWindowView._saveMinButtonFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame:
	.long	272                             ; 0x110

	.private_extern	_OBJC_IVAR_$_MWWindowView._scene ; @"OBJC_IVAR_$_MWWindowView._scene"
	.globl	_OBJC_IVAR_$_MWWindowView._scene
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._scene:
	.long	112                             ; 0x70

	.private_extern	_OBJC_IVAR_$_MWWindowView._laidOutOrientation ; @"OBJC_IVAR_$_MWWindowView._laidOutOrientation"
	.globl	_OBJC_IVAR_$_MWWindowView._laidOutOrientation
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._laidOutOrientation:
	.long	120                             ; 0x78

	.private_extern	_OBJC_IVAR_$_MWWindowView._foregroundAssertion ; @"OBJC_IVAR_$_MWWindowView._foregroundAssertion"
	.globl	_OBJC_IVAR_$_MWWindowView._foregroundAssertion
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._foregroundAssertion:
	.long	128                             ; 0x80

	.private_extern	_OBJC_IVAR_$_MWWindowView._processAssertion ; @"OBJC_IVAR_$_MWWindowView._processAssertion"
	.globl	_OBJC_IVAR_$_MWWindowView._processAssertion
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._processAssertion:
	.long	136                             ; 0x88

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"MWWindowView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_MWWindowView"
__OBJC_METACLASS_RO_$_MWWindowView:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_MWWindowView  ; @"OBJC_METACLASS_$_MWWindowView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_MWWindowView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_MWWindowView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\035\022"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"initWithContentView:identifier:scene:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.382:              ; @OBJC_METH_VAR_TYPE_.382
	.asciz	"@40@0:8@16@24@32"

l_OBJC_METH_VAR_TYPE_.383:              ; @OBJC_METH_VAR_TYPE_.383
	.asciz	"B16@0:8"

l_OBJC_METH_VAR_TYPE_.384:              ; @OBJC_METH_VAR_TYPE_.384
	.asciz	"Q16@0:8"

l_OBJC_METH_VAR_TYPE_.385:              ; @OBJC_METH_VAR_TYPE_.385
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8"

l_OBJC_METH_VAR_TYPE_.386:              ; @OBJC_METH_VAR_TYPE_.386
	.asciz	"v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

l_OBJC_METH_VAR_TYPE_.387:              ; @OBJC_METH_VAR_TYPE_.387
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.388:              ; @OBJC_METH_VAR_NAME_.388
	.asciz	"followContentOrientation"

l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"updateLayers"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.390:              ; @OBJC_METH_VAR_TYPE_.390
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"oldRequester"

l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"setOldRequester:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.393:              ; @OBJC_METH_VAR_TYPE_.393
	.asciz	"v20@0:8B16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.394:              ; @OBJC_METH_VAR_NAME_.394
	.asciz	"keyboardPath"

l_OBJC_METH_VAR_NAME_.395:              ; @OBJC_METH_VAR_NAME_.395
	.asciz	"setKeyboardPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.396:              ; @OBJC_METH_VAR_TYPE_.396
	.asciz	"{CGPoint=dd}16@0:8"

l_OBJC_METH_VAR_TYPE_.397:              ; @OBJC_METH_VAR_TYPE_.397
	.asciz	"v32@0:8{CGPoint=dd}16"

l_OBJC_METH_VAR_TYPE_.398:              ; @OBJC_METH_VAR_TYPE_.398
	.asciz	"v24@0:8Q16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_MWWindowView"
__OBJC_$_INSTANCE_METHODS_MWWindowView:
	.long	24                              ; 0x18
	.long	70                              ; 0x46
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.381
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.quad	"-[MWWindowView initWithContentView:identifier:scene:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.152
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	"-[MWWindowView applyHostOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.185
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	"-[MWWindowView contentIsCounterRotated]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.158
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	"-[MWWindowView contentViewOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	"-[MWWindowView contentViewFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.258
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	"-[MWWindowView updateContentViewFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.235
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	"-[MWWindowView layoutTitleBar]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.233
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	"-[MWWindowView layoutSubviews]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.388
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	"-[MWWindowView followContentOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.389
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	"-[MWWindowView updateLayers]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.115
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView titleBarPanAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.122
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView titleBarTapAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.124
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView sizeChangePan:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.126
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView sizeChangeDoubleTap:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.131
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView sizeChangeLongPressAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.72
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView closeButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.86
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView minButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.98
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView maxButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.154
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView mainView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.41
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setMainView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView bundleIdentifier]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setBundleIdentifier:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.156
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView contentView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setContentView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.231
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView titleLabel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.61
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setTitleLabel:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.391
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView oldRequester]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.392
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setOldRequester:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.210
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView titleBar]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.35
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setTitleBar:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.214
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView closeButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.76
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setCloseButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.216
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView minButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.88
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setMinButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.218
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView maxButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.100
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setMaxButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.220
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView sizeChanger]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.112
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setSizeChanger:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.208
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	"-[MWWindowView isOpen]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.24
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	"-[MWWindowView setIsOpen:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.307
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	"-[MWWindowView showsKeyboard]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.305
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	"-[MWWindowView setShowsKeyboard:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.274
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView sceneViewController]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.148
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setSceneViewController:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.394
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView keyboardPath]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.395
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setKeyboardPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.321
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.quad	"-[MWWindowView offset]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.317
	.quad	l_OBJC_METH_VAR_TYPE_.397
	.quad	"-[MWWindowView setOffset:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.quad	"-[MWWindowView prevPos]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.323
	.quad	l_OBJC_METH_VAR_TYPE_.397
	.quad	"-[MWWindowView setPrevPos:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.331
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	"-[MWWindowView oldFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.325
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	"-[MWWindowView setOldFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.372
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	"-[MWWindowView prevFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.365
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	"-[MWWindowView setPrevFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.383
	.quad	"-[MWWindowView isAspectLock]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.22
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.quad	"-[MWWindowView setIsAspectLock:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.376
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	"-[MWWindowView saveTitleLabelFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.367
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	"-[MWWindowView setSaveTitleLabelFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.374
	.quad	l_OBJC_METH_VAR_TYPE_.385
	.quad	"-[MWWindowView saveMinButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.369
	.quad	l_OBJC_METH_VAR_TYPE_.386
	.quad	"-[MWWindowView setSaveMinButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.160
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView scene]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.144
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setScene:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.266
	.quad	l_OBJC_METH_VAR_TYPE_.384
	.quad	"-[MWWindowView laidOutOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.256
	.quad	l_OBJC_METH_VAR_TYPE_.398
	.quad	"-[MWWindowView setLaidOutOrientation:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.345
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView foregroundAssertion]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.347
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setForegroundAssertion:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView processAssertion]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.351
	.quad	l_OBJC_METH_VAR_TYPE_.390
	.quad	"-[MWWindowView setProcessAssertion:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.399
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.quad	"-[MWWindowView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.400:              ; @OBJC_METH_VAR_NAME_.400
	.asciz	"_isOpen"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.401:              ; @OBJC_METH_VAR_TYPE_.401
	.asciz	"B"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"_showsKeyboard"

l_OBJC_METH_VAR_NAME_.403:              ; @OBJC_METH_VAR_NAME_.403
	.asciz	"_isAspectLock"

l_OBJC_METH_VAR_NAME_.404:              ; @OBJC_METH_VAR_NAME_.404
	.asciz	"_mainView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.405:              ; @OBJC_METH_VAR_TYPE_.405
	.asciz	"@\"UIView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"_bundleIdentifier"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.407:              ; @OBJC_METH_VAR_TYPE_.407
	.asciz	"@\"NSString\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.408:              ; @OBJC_METH_VAR_NAME_.408
	.asciz	"_contentView"

l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"_titleLabel"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.410:              ; @OBJC_METH_VAR_TYPE_.410
	.asciz	"@\"UILabel\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"_oldRequester"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.412:              ; @OBJC_METH_VAR_TYPE_.412
	.asciz	"@"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.413:              ; @OBJC_METH_VAR_NAME_.413
	.asciz	"_titleBar"

l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"_closeButton"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.415:              ; @OBJC_METH_VAR_TYPE_.415
	.asciz	"@\"UIButton\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.416:              ; @OBJC_METH_VAR_NAME_.416
	.asciz	"_minButton"

l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"_maxButton"

l_OBJC_METH_VAR_NAME_.418:              ; @OBJC_METH_VAR_NAME_.418
	.asciz	"_sizeChanger"

l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"_sceneViewController"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.420:              ; @OBJC_METH_VAR_TYPE_.420
	.asciz	"@\"UIViewController\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.421:              ; @OBJC_METH_VAR_NAME_.421
	.asciz	"_keyboardPath"

l_OBJC_METH_VAR_NAME_.422:              ; @OBJC_METH_VAR_NAME_.422
	.asciz	"_scene"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.423:              ; @OBJC_METH_VAR_TYPE_.423
	.asciz	"@\"FBScene\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.424:              ; @OBJC_METH_VAR_NAME_.424
	.asciz	"_laidOutOrientation"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.425:              ; @OBJC_METH_VAR_TYPE_.425
	.asciz	"Q"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.426:              ; @OBJC_METH_VAR_NAME_.426
	.asciz	"_foregroundAssertion"

l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"_processAssertion"

l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"_offset"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.429:              ; @OBJC_METH_VAR_TYPE_.429
	.asciz	"{CGPoint=\"x\"d\"y\"d}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"_prevPos"

l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"_oldFrame"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.432:              ; @OBJC_METH_VAR_TYPE_.432
	.asciz	"{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.433:              ; @OBJC_METH_VAR_NAME_.433
	.asciz	"_prevFrame"

l_OBJC_METH_VAR_NAME_.434:              ; @OBJC_METH_VAR_NAME_.434
	.asciz	"_saveTitleLabelFrame"

l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"_saveMinButtonFrame"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_MWWindowView"
__OBJC_$_INSTANCE_VARIABLES_MWWindowView:
	.long	32                              ; 0x20
	.long	25                              ; 0x19
	.quad	_OBJC_IVAR_$_MWWindowView._isOpen
	.quad	l_OBJC_METH_VAR_NAME_.400
	.quad	l_OBJC_METH_VAR_TYPE_.401
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWWindowView._showsKeyboard
	.quad	l_OBJC_METH_VAR_NAME_.402
	.quad	l_OBJC_METH_VAR_TYPE_.401
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWWindowView._isAspectLock
	.quad	l_OBJC_METH_VAR_NAME_.403
	.quad	l_OBJC_METH_VAR_TYPE_.401
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWWindowView._mainView
	.quad	l_OBJC_METH_VAR_NAME_.404
	.quad	l_OBJC_METH_VAR_TYPE_.405
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._bundleIdentifier
	.quad	l_OBJC_METH_VAR_NAME_.406
	.quad	l_OBJC_METH_VAR_TYPE_.407
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._contentView
	.quad	l_OBJC_METH_VAR_NAME_.408
	.quad	l_OBJC_METH_VAR_TYPE_.405
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._titleLabel
	.quad	l_OBJC_METH_VAR_NAME_.409
	.quad	l_OBJC_METH_VAR_TYPE_.410
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._oldRequester
	.quad	l_OBJC_METH_VAR_NAME_.411
	.quad	l_OBJC_METH_VAR_TYPE_.412
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._titleBar
	.quad	l_OBJC_METH_VAR_NAME_.413
	.quad	l_OBJC_METH_VAR_TYPE_.405
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._closeButton
	.quad	l_OBJC_METH_VAR_NAME_.414
	.quad	l_OBJC_METH_VAR_TYPE_.415
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._minButton
	.quad	l_OBJC_METH_VAR_NAME_.416
	.quad	l_OBJC_METH_VAR_TYPE_.415
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._maxButton
	.quad	l_OBJC_METH_VAR_NAME_.417
	.quad	l_OBJC_METH_VAR_TYPE_.415
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._sizeChanger
	.quad	l_OBJC_METH_VAR_NAME_.418
	.quad	l_OBJC_METH_VAR_TYPE_.405
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._sceneViewController
	.quad	l_OBJC_METH_VAR_NAME_.419
	.quad	l_OBJC_METH_VAR_TYPE_.420
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._keyboardPath
	.quad	l_OBJC_METH_VAR_NAME_.421
	.quad	l_OBJC_METH_VAR_TYPE_.420
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._scene
	.quad	l_OBJC_METH_VAR_NAME_.422
	.quad	l_OBJC_METH_VAR_TYPE_.423
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._laidOutOrientation
	.quad	l_OBJC_METH_VAR_NAME_.424
	.quad	l_OBJC_METH_VAR_TYPE_.425
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._foregroundAssertion
	.quad	l_OBJC_METH_VAR_NAME_.426
	.quad	l_OBJC_METH_VAR_TYPE_.412
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._processAssertion
	.quad	l_OBJC_METH_VAR_NAME_.427
	.quad	l_OBJC_METH_VAR_TYPE_.412
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._offset
	.quad	l_OBJC_METH_VAR_NAME_.428
	.quad	l_OBJC_METH_VAR_TYPE_.429
	.long	3                               ; 0x3
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_MWWindowView._prevPos
	.quad	l_OBJC_METH_VAR_NAME_.430
	.quad	l_OBJC_METH_VAR_TYPE_.429
	.long	3                               ; 0x3
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_MWWindowView._oldFrame
	.quad	l_OBJC_METH_VAR_NAME_.431
	.quad	l_OBJC_METH_VAR_TYPE_.432
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._prevFrame
	.quad	l_OBJC_METH_VAR_NAME_.433
	.quad	l_OBJC_METH_VAR_TYPE_.432
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame
	.quad	l_OBJC_METH_VAR_NAME_.434
	.quad	l_OBJC_METH_VAR_TYPE_.432
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.435
	.quad	l_OBJC_METH_VAR_TYPE_.432
	.long	3                               ; 0x3
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"mainView"

l_OBJC_PROP_NAME_ATTR_.436:             ; @OBJC_PROP_NAME_ATTR_.436
	.asciz	"T@\"UIView\",&,N,V_mainView"

l_OBJC_PROP_NAME_ATTR_.437:             ; @OBJC_PROP_NAME_ATTR_.437
	.asciz	"bundleIdentifier"

l_OBJC_PROP_NAME_ATTR_.438:             ; @OBJC_PROP_NAME_ATTR_.438
	.asciz	"T@\"NSString\",&,N,V_bundleIdentifier"

l_OBJC_PROP_NAME_ATTR_.439:             ; @OBJC_PROP_NAME_ATTR_.439
	.asciz	"contentView"

l_OBJC_PROP_NAME_ATTR_.440:             ; @OBJC_PROP_NAME_ATTR_.440
	.asciz	"T@\"UIView\",&,N,V_contentView"

l_OBJC_PROP_NAME_ATTR_.441:             ; @OBJC_PROP_NAME_ATTR_.441
	.asciz	"titleLabel"

l_OBJC_PROP_NAME_ATTR_.442:             ; @OBJC_PROP_NAME_ATTR_.442
	.asciz	"T@\"UILabel\",&,N,V_titleLabel"

l_OBJC_PROP_NAME_ATTR_.443:             ; @OBJC_PROP_NAME_ATTR_.443
	.asciz	"oldRequester"

l_OBJC_PROP_NAME_ATTR_.444:             ; @OBJC_PROP_NAME_ATTR_.444
	.asciz	"T@,&,N,V_oldRequester"

l_OBJC_PROP_NAME_ATTR_.445:             ; @OBJC_PROP_NAME_ATTR_.445
	.asciz	"titleBar"

l_OBJC_PROP_NAME_ATTR_.446:             ; @OBJC_PROP_NAME_ATTR_.446
	.asciz	"T@\"UIView\",&,N,V_titleBar"

l_OBJC_PROP_NAME_ATTR_.447:             ; @OBJC_PROP_NAME_ATTR_.447
	.asciz	"closeButton"

l_OBJC_PROP_NAME_ATTR_.448:             ; @OBJC_PROP_NAME_ATTR_.448
	.asciz	"T@\"UIButton\",&,N,V_closeButton"

l_OBJC_PROP_NAME_ATTR_.449:             ; @OBJC_PROP_NAME_ATTR_.449
	.asciz	"minButton"

l_OBJC_PROP_NAME_ATTR_.450:             ; @OBJC_PROP_NAME_ATTR_.450
	.asciz	"T@\"UIButton\",&,N,V_minButton"

l_OBJC_PROP_NAME_ATTR_.451:             ; @OBJC_PROP_NAME_ATTR_.451
	.asciz	"maxButton"

l_OBJC_PROP_NAME_ATTR_.452:             ; @OBJC_PROP_NAME_ATTR_.452
	.asciz	"T@\"UIButton\",&,N,V_maxButton"

l_OBJC_PROP_NAME_ATTR_.453:             ; @OBJC_PROP_NAME_ATTR_.453
	.asciz	"sizeChanger"

l_OBJC_PROP_NAME_ATTR_.454:             ; @OBJC_PROP_NAME_ATTR_.454
	.asciz	"T@\"UIView\",&,N,V_sizeChanger"

l_OBJC_PROP_NAME_ATTR_.455:             ; @OBJC_PROP_NAME_ATTR_.455
	.asciz	"isOpen"

l_OBJC_PROP_NAME_ATTR_.456:             ; @OBJC_PROP_NAME_ATTR_.456
	.asciz	"TB,N,V_isOpen"

l_OBJC_PROP_NAME_ATTR_.457:             ; @OBJC_PROP_NAME_ATTR_.457
	.asciz	"showsKeyboard"

l_OBJC_PROP_NAME_ATTR_.458:             ; @OBJC_PROP_NAME_ATTR_.458
	.asciz	"TB,N,V_showsKeyboard"

l_OBJC_PROP_NAME_ATTR_.459:             ; @OBJC_PROP_NAME_ATTR_.459
	.asciz	"sceneViewController"

l_OBJC_PROP_NAME_ATTR_.460:             ; @OBJC_PROP_NAME_ATTR_.460
	.asciz	"T@\"UIViewController\",&,N,V_sceneViewController"

l_OBJC_PROP_NAME_ATTR_.461:             ; @OBJC_PROP_NAME_ATTR_.461
	.asciz	"keyboardPath"

l_OBJC_PROP_NAME_ATTR_.462:             ; @OBJC_PROP_NAME_ATTR_.462
	.asciz	"T@\"UIViewController\",&,N,V_keyboardPath"

l_OBJC_PROP_NAME_ATTR_.463:             ; @OBJC_PROP_NAME_ATTR_.463
	.asciz	"offset"

l_OBJC_PROP_NAME_ATTR_.464:             ; @OBJC_PROP_NAME_ATTR_.464
	.asciz	"T{CGPoint=dd},N,V_offset"

l_OBJC_PROP_NAME_ATTR_.465:             ; @OBJC_PROP_NAME_ATTR_.465
	.asciz	"prevPos"

l_OBJC_PROP_NAME_ATTR_.466:             ; @OBJC_PROP_NAME_ATTR_.466
	.asciz	"T{CGPoint=dd},N,V_prevPos"

l_OBJC_PROP_NAME_ATTR_.467:             ; @OBJC_PROP_NAME_ATTR_.467
	.asciz	"oldFrame"

l_OBJC_PROP_NAME_ATTR_.468:             ; @OBJC_PROP_NAME_ATTR_.468
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_oldFrame"

l_OBJC_PROP_NAME_ATTR_.469:             ; @OBJC_PROP_NAME_ATTR_.469
	.asciz	"prevFrame"

l_OBJC_PROP_NAME_ATTR_.470:             ; @OBJC_PROP_NAME_ATTR_.470
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_prevFrame"

l_OBJC_PROP_NAME_ATTR_.471:             ; @OBJC_PROP_NAME_ATTR_.471
	.asciz	"isAspectLock"

l_OBJC_PROP_NAME_ATTR_.472:             ; @OBJC_PROP_NAME_ATTR_.472
	.asciz	"TB,N,V_isAspectLock"

l_OBJC_PROP_NAME_ATTR_.473:             ; @OBJC_PROP_NAME_ATTR_.473
	.asciz	"saveTitleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.474:             ; @OBJC_PROP_NAME_ATTR_.474
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_saveTitleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.475:             ; @OBJC_PROP_NAME_ATTR_.475
	.asciz	"saveMinButtonFrame"

l_OBJC_PROP_NAME_ATTR_.476:             ; @OBJC_PROP_NAME_ATTR_.476
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_saveMinButtonFrame"

l_OBJC_PROP_NAME_ATTR_.477:             ; @OBJC_PROP_NAME_ATTR_.477
	.asciz	"scene"

l_OBJC_PROP_NAME_ATTR_.478:             ; @OBJC_PROP_NAME_ATTR_.478
	.asciz	"T@\"FBScene\",&,N,V_scene"

l_OBJC_PROP_NAME_ATTR_.479:             ; @OBJC_PROP_NAME_ATTR_.479
	.asciz	"laidOutOrientation"

l_OBJC_PROP_NAME_ATTR_.480:             ; @OBJC_PROP_NAME_ATTR_.480
	.asciz	"TQ,N,V_laidOutOrientation"

l_OBJC_PROP_NAME_ATTR_.481:             ; @OBJC_PROP_NAME_ATTR_.481
	.asciz	"foregroundAssertion"

l_OBJC_PROP_NAME_ATTR_.482:             ; @OBJC_PROP_NAME_ATTR_.482
	.asciz	"T@,&,N,V_foregroundAssertion"

l_OBJC_PROP_NAME_ATTR_.483:             ; @OBJC_PROP_NAME_ATTR_.483
	.asciz	"processAssertion"

l_OBJC_PROP_NAME_ATTR_.484:             ; @OBJC_PROP_NAME_ATTR_.484
	.asciz	"T@,&,N,V_processAssertion"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_MWWindowView"
__OBJC_$_PROP_LIST_MWWindowView:
	.long	16                              ; 0x10
	.long	25                              ; 0x19
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.436
	.quad	l_OBJC_PROP_NAME_ATTR_.437
	.quad	l_OBJC_PROP_NAME_ATTR_.438
	.quad	l_OBJC_PROP_NAME_ATTR_.439
	.quad	l_OBJC_PROP_NAME_ATTR_.440
	.quad	l_OBJC_PROP_NAME_ATTR_.441
	.quad	l_OBJC_PROP_NAME_ATTR_.442
	.quad	l_OBJC_PROP_NAME_ATTR_.443
	.quad	l_OBJC_PROP_NAME_ATTR_.444
	.quad	l_OBJC_PROP_NAME_ATTR_.445
	.quad	l_OBJC_PROP_NAME_ATTR_.446
	.quad	l_OBJC_PROP_NAME_ATTR_.447
	.quad	l_OBJC_PROP_NAME_ATTR_.448
	.quad	l_OBJC_PROP_NAME_ATTR_.449
	.quad	l_OBJC_PROP_NAME_ATTR_.450
	.quad	l_OBJC_PROP_NAME_ATTR_.451
	.quad	l_OBJC_PROP_NAME_ATTR_.452
	.quad	l_OBJC_PROP_NAME_ATTR_.453
	.quad	l_OBJC_PROP_NAME_ATTR_.454
	.quad	l_OBJC_PROP_NAME_ATTR_.455
	.quad	l_OBJC_PROP_NAME_ATTR_.456
	.quad	l_OBJC_PROP_NAME_ATTR_.457
	.quad	l_OBJC_PROP_NAME_ATTR_.458
	.quad	l_OBJC_PROP_NAME_ATTR_.459
	.quad	l_OBJC_PROP_NAME_ATTR_.460
	.quad	l_OBJC_PROP_NAME_ATTR_.461
	.quad	l_OBJC_PROP_NAME_ATTR_.462
	.quad	l_OBJC_PROP_NAME_ATTR_.463
	.quad	l_OBJC_PROP_NAME_ATTR_.464
	.quad	l_OBJC_PROP_NAME_ATTR_.465
	.quad	l_OBJC_PROP_NAME_ATTR_.466
	.quad	l_OBJC_PROP_NAME_ATTR_.467
	.quad	l_OBJC_PROP_NAME_ATTR_.468
	.quad	l_OBJC_PROP_NAME_ATTR_.469
	.quad	l_OBJC_PROP_NAME_ATTR_.470
	.quad	l_OBJC_PROP_NAME_ATTR_.471
	.quad	l_OBJC_PROP_NAME_ATTR_.472
	.quad	l_OBJC_PROP_NAME_ATTR_.473
	.quad	l_OBJC_PROP_NAME_ATTR_.474
	.quad	l_OBJC_PROP_NAME_ATTR_.475
	.quad	l_OBJC_PROP_NAME_ATTR_.476
	.quad	l_OBJC_PROP_NAME_ATTR_.477
	.quad	l_OBJC_PROP_NAME_ATTR_.478
	.quad	l_OBJC_PROP_NAME_ATTR_.479
	.quad	l_OBJC_PROP_NAME_ATTR_.480
	.quad	l_OBJC_PROP_NAME_ATTR_.481
	.quad	l_OBJC_PROP_NAME_ATTR_.482
	.quad	l_OBJC_PROP_NAME_ATTR_.483
	.quad	l_OBJC_PROP_NAME_ATTR_.484

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_MWWindowView"
__OBJC_CLASS_RO_$_MWWindowView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	304                             ; 0x130
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_MWWindowView@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_MWWindowView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_MWWindowView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_MWWindowView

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
l_rl_cn_0:
	.asciz	"MWWindowView"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_MWWindowView
.subsections_via_symbols
