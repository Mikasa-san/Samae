	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ; -- Begin function -[ARITweakManager init]
lCPI0_0:
	.long	0x3c23d70a                      ; float 0.00999999977
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARITweakManager init]":              ; @"\01-[ARITweakManager init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	d13, d12, [sp, #32]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #16]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #16
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_5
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
	mov	x23, x0
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh12:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh13:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	str	x0, [x19, #48]
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh19:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	str	x23, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh22:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh23:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	bl	_objc_msgSend
	strb	w0, [x19, #56]
	mov	x0, x20
	bl	_objc_release
Lloh24:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.18@PAGE
Lloh25:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.18@PAGEOFF]
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
Lloh30:
	adrp	x2, l__unnamed_cfstring_.23@PAGE
Lloh31:
	add	x2, x2, l__unnamed_cfstring_.23@PAGEOFF
	bl	_objc_msgSend
	strb	w0, [x19, #57]
	mov	x0, x20
	bl	_objc_release
Lloh32:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh33:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	bl	_objc_alloc
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh35:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Lloh36:
	adrp	x2, l__unnamed_cfstring_.29@PAGE
Lloh37:
	add	x2, x2, l__unnamed_cfstring_.29@PAGEOFF
	bl	_objc_msgSend
	ldr	x8, [x19, #16]
	str	x0, [x19, #16]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, #16]
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh39:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh40:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh41:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB0_3
; %bb.2:
	ldr	x0, [x19, #16]
Lloh42:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh43:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	strb	w0, [x19, #8]
	mov	x0, x21
	bl	_objc_release
	b	LBB0_4
LBB0_3:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19, #8]
LBB0_4:
	mov	x0, x20
	bl	_objc_release
Lloh46:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	w2, #5                          ; =0x5
	mov	w3, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #40]
	str	x0, [x19, #40]
	mov	x0, x8
	bl	_objc_release
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	bl	_objc_opt_new
	ldr	x8, [x19, #64]
	str	x0, [x19, #64]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh50:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #72]
	str	x0, [x19, #72]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #88]
	str	x0, [x19, #88]
	mov	x0, x8
	bl	_objc_release
Lloh51:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.45@PAGE
Lloh52:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.45@PAGEOFF]
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #96]
	str	x0, [x19, #96]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #104]
	str	x0, [x19, #104]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #112]
	str	x0, [x19, #112]
	mov	x0, x8
	bl	_objc_release
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
	bl	_objc_alloc
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	w2, #50                         ; =0x32
	bl	_objc_msgSend
	ldr	x8, [x19, #24]
	str	x0, [x19, #24]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	bl	_objc_alloc_init
	ldr	x8, [x19, #32]
	str	x0, [x19, #32]
	mov	x0, x8
	bl	_objc_release
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh62:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Lloh63:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh64:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
Lloh65:
	adrp	x22, ___kCFBooleanTrue@GOTPAGE
Lloh66:
	ldr	x22, [x22, ___kCFBooleanTrue@GOTPAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh67:
	adrp	x2, l__unnamed_cfstring_.60@PAGE
Lloh68:
	add	x2, x2, l__unnamed_cfstring_.60@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh69:
	adrp	x2, l__unnamed_cfstring_.63@PAGE
Lloh70:
	add	x2, x2, l__unnamed_cfstring_.63@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh71:
	adrp	x2, l__unnamed_cfstring_.66@PAGE
Lloh72:
	add	x2, x2, l__unnamed_cfstring_.66@PAGEOFF
Lloh73:
	adrp	x4, l__unnamed_cfstring_.69@PAGE
Lloh74:
	add	x4, x4, l__unnamed_cfstring_.69@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh75:
	adrp	x2, l__unnamed_cfstring_.72@PAGE
Lloh76:
	add	x2, x2, l__unnamed_cfstring_.72@PAGEOFF
Lloh77:
	adrp	x20, l__unnamed_cfstring_.75@PAGE
Lloh78:
	add	x20, x20, l__unnamed_cfstring_.75@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x20
	bl	_objc_msgSend
Lloh79:
	adrp	x2, l__unnamed_cfstring_.78@PAGE
Lloh80:
	add	x2, x2, l__unnamed_cfstring_.78@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x20
	bl	_objc_msgSend
Lloh81:
	adrp	x2, l__unnamed_cfstring_.81@PAGE
Lloh82:
	add	x2, x2, l__unnamed_cfstring_.81@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh83:
	adrp	x2, l__unnamed_cfstring_.84@PAGE
Lloh84:
	add	x2, x2, l__unnamed_cfstring_.84@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh85:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh86:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh87:
	adrp	x2, l__unnamed_cfstring_.90@PAGE
Lloh88:
	add	x2, x2, l__unnamed_cfstring_.90@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh89:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh90:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh91:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh92:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh93:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh94:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh95:
	adrp	x2, l__unnamed_cfstring_.102@PAGE
Lloh96:
	add	x2, x2, l__unnamed_cfstring_.102@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh97:
	adrp	x2, l__unnamed_cfstring_.105@PAGE
Lloh98:
	add	x2, x2, l__unnamed_cfstring_.105@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh99:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh100:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	mov	x4, x22
	bl	_objc_msgSend
Lloh101:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh102:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
Lloh103:
	adrp	x4, l__unnamed_nsconstantintegernumber_@PAGE
Lloh104:
	add	x4, x4, l__unnamed_nsconstantintegernumber_@PAGEOFF
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh105:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh106:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
Lloh107:
	adrp	x3, l__unnamed_cfstring_.118@PAGE
Lloh108:
	add	x3, x3, l__unnamed_cfstring_.118@PAGEOFF
Lloh109:
	adrp	x4, l__unnamed_nsconstantintegernumber_.120@PAGE
Lloh110:
	add	x4, x4, l__unnamed_nsconstantintegernumber_.120@PAGEOFF
	fmov	s0, #2.00000000
	fmov	s1, #20.00000000
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh111:
	adrp	x2, l__unnamed_cfstring_.123@PAGE
Lloh112:
	add	x2, x2, l__unnamed_cfstring_.123@PAGEOFF
Lloh113:
	adrp	x26, l__unnamed_cfstring_.126@PAGE
Lloh114:
	add	x26, x26, l__unnamed_cfstring_.126@PAGEOFF
Lloh115:
	adrp	x27, l__unnamed_nsconstantintegernumber_.128@PAGE
Lloh116:
	add	x27, x27, l__unnamed_nsconstantintegernumber_.128@PAGEOFF
	fmov	s0, #2.00000000
	fmov	s1, #20.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, x26
	mov	x4, x27
	bl	_objc_msgSend
Lloh117:
	adrp	x2, l__unnamed_cfstring_.131@PAGE
Lloh118:
	add	x2, x2, l__unnamed_cfstring_.131@PAGEOFF
Lloh119:
	adrp	x3, l__unnamed_cfstring_.134@PAGE
Lloh120:
	add	x3, x3, l__unnamed_cfstring_.134@PAGEOFF
Lloh121:
	adrp	x20, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh122:
	add	x20, x20, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh123:
	adrp	x8, lCPI0_0@PAGE
Lloh124:
	ldr	s11, [x8, lCPI0_0@PAGEOFF]
	fmov	s1, #2.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x4, x20
	mov.16b	v0, v11
	bl	_objc_msgSend
Lloh125:
	adrp	x2, l__unnamed_cfstring_.137@PAGE
Lloh126:
	add	x2, x2, l__unnamed_cfstring_.137@PAGEOFF
Lloh127:
	adrp	x3, l__unnamed_cfstring_.140@PAGE
Lloh128:
	add	x3, x3, l__unnamed_cfstring_.140@PAGEOFF
	fmov	s1, #3.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x4, x20
	mov.16b	v0, v11
	bl	_objc_msgSend
Lloh129:
	adrp	x2, l__unnamed_cfstring_.143@PAGE
Lloh130:
	add	x2, x2, l__unnamed_cfstring_.143@PAGEOFF
Lloh131:
	adrp	x3, l__unnamed_cfstring_.146@PAGE
Lloh132:
	add	x3, x3, l__unnamed_cfstring_.146@PAGEOFF
Lloh133:
	adrp	x22, l__unnamed_nsconstantintegernumber_.148@PAGE
Lloh134:
	add	x22, x22, l__unnamed_nsconstantintegernumber_.148@PAGEOFF
	mov	w8, #-1027080192                ; =0xc2c80000
	fmov	s12, w8
	mov	w8, #1120403456                 ; =0x42c80000
	fmov	s10, w8
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v12
	mov.16b	v1, v10
	bl	_objc_msgSend
Lloh135:
	adrp	x2, l__unnamed_cfstring_.151@PAGE
Lloh136:
	add	x2, x2, l__unnamed_cfstring_.151@PAGEOFF
Lloh137:
	adrp	x28, l__unnamed_cfstring_.154@PAGE
Lloh138:
	add	x28, x28, l__unnamed_cfstring_.154@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x28
	mov	x4, x22
	mov.16b	v0, v12
	mov.16b	v1, v10
	bl	_objc_msgSend
Lloh139:
	adrp	x2, l__unnamed_cfstring_.157@PAGE
Lloh140:
	add	x2, x2, l__unnamed_cfstring_.157@PAGEOFF
Lloh141:
	adrp	x20, l__unnamed_cfstring_.160@PAGE
Lloh142:
	add	x20, x20, l__unnamed_cfstring_.160@PAGEOFF
	mov	w8, #-1018691584                ; =0xc3480000
	fmov	s8, w8
	mov	w8, #1128792064                 ; =0x43480000
	fmov	s9, w8
	mov	x0, x19
	mov	x1, x21
	mov	x3, x20
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh143:
	adrp	x2, l__unnamed_cfstring_.163@PAGE
Lloh144:
	add	x2, x2, l__unnamed_cfstring_.163@PAGEOFF
Lloh145:
	adrp	x23, l__unnamed_cfstring_.166@PAGE
Lloh146:
	add	x23, x23, l__unnamed_cfstring_.166@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x23
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh147:
	adrp	x2, l__unnamed_cfstring_.169@PAGE
Lloh148:
	add	x2, x2, l__unnamed_cfstring_.169@PAGEOFF
Lloh149:
	adrp	x24, l__unnamed_cfstring_.172@PAGE
Lloh150:
	add	x24, x24, l__unnamed_cfstring_.172@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x24
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh151:
	adrp	x2, l__unnamed_cfstring_.175@PAGE
Lloh152:
	add	x2, x2, l__unnamed_cfstring_.175@PAGEOFF
Lloh153:
	adrp	x25, l__unnamed_cfstring_.178@PAGE
Lloh154:
	add	x25, x25, l__unnamed_cfstring_.178@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x25
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh155:
	adrp	x2, l__unnamed_cfstring_.181@PAGE
Lloh156:
	add	x2, x2, l__unnamed_cfstring_.181@PAGEOFF
Lloh157:
	adrp	x3, l__unnamed_cfstring_.184@PAGE
Lloh158:
	add	x3, x3, l__unnamed_cfstring_.184@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh159:
	adrp	x2, l__unnamed_cfstring_.187@PAGE
Lloh160:
	add	x2, x2, l__unnamed_cfstring_.187@PAGEOFF
Lloh161:
	adrp	x3, l__unnamed_cfstring_.190@PAGE
Lloh162:
	add	x3, x3, l__unnamed_cfstring_.190@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh163:
	adrp	x2, l__unnamed_cfstring_.193@PAGE
Lloh164:
	add	x2, x2, l__unnamed_cfstring_.193@PAGEOFF
Lloh165:
	adrp	x3, l__unnamed_cfstring_.196@PAGE
Lloh166:
	add	x3, x3, l__unnamed_cfstring_.196@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh167:
	adrp	x2, l__unnamed_cfstring_.199@PAGE
Lloh168:
	add	x2, x2, l__unnamed_cfstring_.199@PAGEOFF
Lloh169:
	adrp	x3, l__unnamed_cfstring_.202@PAGE
Lloh170:
	add	x3, x3, l__unnamed_cfstring_.202@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh171:
	adrp	x2, l__unnamed_cfstring_.205@PAGE
Lloh172:
	add	x2, x2, l__unnamed_cfstring_.205@PAGEOFF
	fmov	s0, #2.00000000
	fmov	s1, #20.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, x26
	mov	x4, x27
	bl	_objc_msgSend
Lloh173:
	adrp	x2, l__unnamed_cfstring_.208@PAGE
Lloh174:
	add	x2, x2, l__unnamed_cfstring_.208@PAGEOFF
Lloh175:
	adrp	x26, l__unnamed_nsconstantintegernumber_.210@PAGE
Lloh176:
	add	x26, x26, l__unnamed_nsconstantintegernumber_.210@PAGEOFF
	fmov	s0, #1.00000000
	fmov	s1, #5.00000000
	mov	x0, x19
	mov	x1, x21
Lloh177:
	adrp	x3, l__unnamed_cfstring_.118@PAGE
Lloh178:
	add	x3, x3, l__unnamed_cfstring_.118@PAGEOFF
	mov	x4, x26
	bl	_objc_msgSend
Lloh179:
	adrp	x2, l__unnamed_cfstring_.213@PAGE
Lloh180:
	add	x2, x2, l__unnamed_cfstring_.213@PAGEOFF
	fmov	s1, #2.00000000
	mov	x0, x19
	mov	x1, x21
Lloh181:
	adrp	x3, l__unnamed_cfstring_.134@PAGE
Lloh182:
	add	x3, x3, l__unnamed_cfstring_.134@PAGEOFF
	mov	x4, x26
	mov.16b	v0, v11
	bl	_objc_msgSend
Lloh183:
	adrp	x2, l__unnamed_cfstring_.216@PAGE
Lloh184:
	add	x2, x2, l__unnamed_cfstring_.216@PAGEOFF
Lloh185:
	adrp	x27, l__unnamed_cfstring_.219@PAGE
Lloh186:
	add	x27, x27, l__unnamed_cfstring_.219@PAGEOFF
	movi.2d	v0, #0000000000000000
	fmov	s1, #1.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, x27
	mov	x4, x26
	bl	_objc_msgSend
Lloh187:
	adrp	x2, l__unnamed_cfstring_.222@PAGE
Lloh188:
	add	x2, x2, l__unnamed_cfstring_.222@PAGEOFF
	mov	x0, x19
	mov	x1, x21
Lloh189:
	adrp	x3, l__unnamed_cfstring_.146@PAGE
Lloh190:
	add	x3, x3, l__unnamed_cfstring_.146@PAGEOFF
	mov	x4, x22
	mov.16b	v0, v12
	mov.16b	v1, v10
	bl	_objc_msgSend
Lloh191:
	adrp	x2, l__unnamed_cfstring_.225@PAGE
Lloh192:
	add	x2, x2, l__unnamed_cfstring_.225@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x28
	mov	x4, x22
	mov.16b	v0, v12
	mov.16b	v1, v10
	bl	_objc_msgSend
Lloh193:
	adrp	x2, l__unnamed_cfstring_.228@PAGE
Lloh194:
	add	x2, x2, l__unnamed_cfstring_.228@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x20
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh195:
	adrp	x2, l__unnamed_cfstring_.231@PAGE
Lloh196:
	add	x2, x2, l__unnamed_cfstring_.231@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x23
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh197:
	adrp	x2, l__unnamed_cfstring_.234@PAGE
Lloh198:
	add	x2, x2, l__unnamed_cfstring_.234@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x24
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh199:
	adrp	x2, l__unnamed_cfstring_.237@PAGE
Lloh200:
	add	x2, x2, l__unnamed_cfstring_.237@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x25
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh201:
	adrp	x2, l__unnamed_cfstring_.240@PAGE
Lloh202:
	add	x2, x2, l__unnamed_cfstring_.240@PAGEOFF
Lloh203:
	adrp	x3, l__unnamed_cfstring_.243@PAGE
Lloh204:
	add	x3, x3, l__unnamed_cfstring_.243@PAGEOFF
Lloh205:
	adrp	x4, l__unnamed_nsconstantintegernumber_.245@PAGE
Lloh206:
	add	x4, x4, l__unnamed_nsconstantintegernumber_.245@PAGEOFF
	mov	w8, #1114636288                 ; =0x42700000
	fmov	s1, w8
	fmov	s0, #1.00000000
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh207:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh208:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
Lloh209:
	adrp	x3, l__unnamed_cfstring_.251@PAGE
Lloh210:
	add	x3, x3, l__unnamed_cfstring_.251@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh211:
	adrp	x2, l__unnamed_cfstring_.254@PAGE
Lloh212:
	add	x2, x2, l__unnamed_cfstring_.254@PAGEOFF
Lloh213:
	adrp	x3, l__unnamed_cfstring_.257@PAGE
Lloh214:
	add	x3, x3, l__unnamed_cfstring_.257@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh215:
	adrp	x2, l__unnamed_cfstring_.260@PAGE
Lloh216:
	add	x2, x2, l__unnamed_cfstring_.260@PAGEOFF
	movi.2d	v0, #0000000000000000
	fmov	s1, #1.00000000
	mov	x0, x19
	mov	x1, x21
	mov	x3, x27
	mov	x4, x26
	bl	_objc_msgSend
Lloh217:
	adrp	x2, l__unnamed_cfstring_.263@PAGE
Lloh218:
	add	x2, x2, l__unnamed_cfstring_.263@PAGEOFF
Lloh219:
	adrp	x3, l__unnamed_cfstring_.266@PAGE
Lloh220:
	add	x3, x3, l__unnamed_cfstring_.266@PAGEOFF
Lloh221:
	adrp	x4, l__unnamed_nsconstantintegernumber_.268@PAGE
Lloh222:
	add	x4, x4, l__unnamed_nsconstantintegernumber_.268@PAGEOFF
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov	x1, x21
	mov.16b	v1, v10
	bl	_objc_msgSend
Lloh223:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh224:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
Lloh225:
	adrp	x3, l__unnamed_cfstring_.274@PAGE
Lloh226:
	add	x3, x3, l__unnamed_cfstring_.274@PAGEOFF
Lloh227:
	adrp	x4, l__unnamed_nsconstantfloatnumber_@PAGE
Lloh228:
	add	x4, x4, l__unnamed_nsconstantfloatnumber_@PAGEOFF
	movi.2d	v0, #0000000000000000
	fmov	s1, #1.00000000
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh229:
	adrp	x2, l__unnamed_cfstring_.277@PAGE
Lloh230:
	add	x2, x2, l__unnamed_cfstring_.277@PAGEOFF
Lloh231:
	adrp	x3, l__unnamed_cfstring_.280@PAGE
Lloh232:
	add	x3, x3, l__unnamed_cfstring_.280@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh233:
	adrp	x2, l__unnamed_cfstring_.283@PAGE
Lloh234:
	add	x2, x2, l__unnamed_cfstring_.283@PAGEOFF
Lloh235:
	adrp	x3, l__unnamed_cfstring_.286@PAGE
Lloh236:
	add	x3, x3, l__unnamed_cfstring_.286@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh237:
	adrp	x2, l__unnamed_cfstring_.289@PAGE
Lloh238:
	add	x2, x2, l__unnamed_cfstring_.289@PAGEOFF
Lloh239:
	adrp	x3, l__unnamed_cfstring_.292@PAGE
Lloh240:
	add	x3, x3, l__unnamed_cfstring_.292@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh241:
	adrp	x2, l__unnamed_cfstring_.295@PAGE
Lloh242:
	add	x2, x2, l__unnamed_cfstring_.295@PAGEOFF
Lloh243:
	adrp	x3, l__unnamed_cfstring_.298@PAGE
Lloh244:
	add	x3, x3, l__unnamed_cfstring_.298@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
Lloh245:
	adrp	x2, l__unnamed_cfstring_.301@PAGE
Lloh246:
	add	x2, x2, l__unnamed_cfstring_.301@PAGEOFF
Lloh247:
	adrp	x3, l__unnamed_cfstring_.304@PAGE
Lloh248:
	add	x3, x3, l__unnamed_cfstring_.304@PAGEOFF
	mov	w8, #-1021968384                ; =0xc3160000
	fmov	s0, w8
	mov	w8, #1125515264                 ; =0x43160000
	fmov	s1, w8
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	bl	_objc_msgSend
Lloh249:
	adrp	x2, l__unnamed_cfstring_.307@PAGE
Lloh250:
	add	x2, x2, l__unnamed_cfstring_.307@PAGEOFF
Lloh251:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh252:
	add	x3, x3, l__unnamed_cfstring_.310@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x4, x22
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
LBB0_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdrp	Lloh24, Lloh26
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdrp	Lloh4, Lloh6
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh251, Lloh252
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpAdd	Lloh243, Lloh244
	.loh AdrpAdd	Lloh241, Lloh242
	.loh AdrpAdd	Lloh239, Lloh240
	.loh AdrpAdd	Lloh237, Lloh238
	.loh AdrpAdd	Lloh235, Lloh236
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpAdd	Lloh205, Lloh206
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpAdd	Lloh197, Lloh198
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpAdd	Lloh191, Lloh192
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpAdd	Lloh183, Lloh184
	.loh AdrpAdd	Lloh181, Lloh182
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpLdrGot	Lloh65, Lloh66
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpAdrp	Lloh51, Lloh53
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh46, Lloh65
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function +[ARITweakManager sharedInstance]
lCPI1_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"+[ARITweakManager sharedInstance]":    ; @"\01+[ARITweakManager sharedInstance]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh253:
	adrp	x9, lCPI1_0@PAGE
Lloh254:
	ldr	d0, [x9, lCPI1_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___33+[ARITweakManager sharedInstance]_block_invoke"@PAGE
	add	x16, x16, "___33+[ARITweakManager sharedInstance]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh255:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh256:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x0, [sp, #40]
Lloh257:
	adrp	x8, _sharedInstance.token@PAGE
Lloh258:
	ldr	x8, [x8, _sharedInstance.token@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB1_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB1_2:
Lloh259:
	adrp	x8, _sharedInstance.manager@PAGE
Lloh260:
	ldr	x0, [x8, _sharedInstance.manager@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_retainAutoreleaseReturnValue
LBB1_3:
Lloh261:
	adrp	x0, _sharedInstance.token@PAGE
Lloh262:
	add	x0, x0, _sharedInstance.token@PAGEOFF
	add	x1, sp, #8
	bl	_dispatch_once
	b	LBB1_2
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpAdd	Lloh261, Lloh262
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __33+[ARITweakManager sharedInstance]_block_invoke
"___33+[ARITweakManager sharedInstance]_block_invoke": ; @"__33+[ARITweakManager sharedInstance]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldr	x0, [x0, #32]
	bl	_objc_alloc_init
	adrp	x9, _sharedInstance.manager@PAGE
	ldr	x8, [x9, _sharedInstance.manager@PAGEOFF]
	str	x0, [x9, _sharedInstance.manager@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager _migrateSettings]
"-[ARITweakManager _migrateSettings]":  ; @"\01-[ARITweakManager _migrateSettings]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #432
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
	mov	x20, x0
Lloh263:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh264:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh265:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
Lloh268:
	adrp	x2, l__unnamed_cfstring_.314@PAGE
Lloh269:
	add	x2, x2, l__unnamed_cfstring_.314@PAGEOFF
	bl	_objc_msgSend
	cmp	w0, #0
	b.gt	LBB3_22
; %bb.1:
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.324@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
Lloh272:
	adrp	x2, l__unnamed_cfstring_.319@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.319@PAGEOFF
Lloh274:
	adrp	x3, l__unnamed_cfstring_.322@PAGE
Lloh275:
	add	x3, x3, l__unnamed_cfstring_.322@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Lloh278:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh279:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	str	x20, [sp, #120]                 ; 8-byte Folded Spill
	cbz	x0, LBB3_3
; %bb.2:
	mov	x0, x21
	bl	_objc_retain
	b	LBB3_4
LBB3_3:
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
LBB3_4:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.334@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.334@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
	str	x20, [sp, #48]                  ; 8-byte Folded Spill
	cbz	x0, LBB3_7
; %bb.5:
	mov	x22, x0
	mov	x21, #0                         ; =0x0
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh287:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.346@PAGE
Lloh289:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.346@PAGEOFF]
Lloh290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh291:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh293:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
LBB3_6:                                 ; =>This Inner Loop Header: Depth=1
	ldr	x26, [x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
	mov	x0, x20
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
Lloh294:
	adrp	x2, l__unnamed_cfstring_.341@PAGE
Lloh295:
	add	x2, x2, l__unnamed_cfstring_.341@PAGEOFF
Lloh296:
	adrp	x3, l__unnamed_cfstring_.344@PAGE
Lloh297:
	add	x3, x3, l__unnamed_cfstring_.344@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp]
	mov	x0, x26
	mov	x1, x24
Lloh298:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh299:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	mov	x3, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	LBB3_6
LBB3_7:
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh302:
	adrp	x3, l__unnamed_cfstring_.327@PAGE
Lloh303:
	add	x3, x3, l__unnamed_cfstring_.327@PAGEOFF
	ldr	x19, [sp, #120]                 ; 8-byte Folded Reload
	mov	x0, x19
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	mov	x2, x20
	bl	_objc_msgSend
	ldr	x0, [x19, #16]
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.354@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.354@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #128
	add	x3, sp, #192
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	ldr	x24, [sp, #64]                  ; 8-byte Folded Reload
	cbz	x0, LBB3_21
; %bb.8:
	mov	x26, x0
	ldr	x8, [sp, #144]
	ldr	x27, [x8]
Lloh310:
	adrp	x23, l__unnamed_cfstring_.341@PAGE
Lloh311:
	add	x23, x23, l__unnamed_cfstring_.341@PAGEOFF
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
LBB3_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_10 Depth 2
	mov	x21, #0                         ; =0x0
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh313:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh315:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh317:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	stp	x8, x9, [sp, #104]              ; 16-byte Folded Spill
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
Lloh319:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.346@PAGE
Lloh321:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.346@PAGEOFF]
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh323:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh325:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
LBB3_10:                                ;   Parent Loop BB3_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB3_12
; %bb.11:                               ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB3_12:                                ;   in Loop: Header=BB3_10 Depth=2
	ldr	x8, [sp, #136]
	ldr	x28, [x8, x21, lsl #3]
	mov	x0, x28
	mov	x1, x25
Lloh326:
	adrp	x2, l__unnamed_cfstring_.361@PAGE
Lloh327:
	add	x2, x2, l__unnamed_cfstring_.361@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB3_15
; %bb.13:                               ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x28
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	mov	w3, #7                          ; =0x7
Lloh328:
	adrp	x4, l__unnamed_cfstring_.364@PAGE
Lloh329:
	add	x4, x4, l__unnamed_cfstring_.364@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x28
	mov	x3, x19
	bl	_objc_msgSend
LBB3_14:                                ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x19
	bl	_objc_release
Lloh330:
	adrp	x23, l__unnamed_cfstring_.341@PAGE
Lloh331:
	add	x23, x23, l__unnamed_cfstring_.341@PAGEOFF
	b	LBB3_16
LBB3_15:                                ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	cmp	x0, #4
	b.hs	LBB3_17
LBB3_16:                                ;   in Loop: Header=BB3_10 Depth=2
	add	x21, x21, #1
	subs	x26, x26, #1
	b.ne	LBB3_10
	b	LBB3_20
LBB3_17:                                ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x28
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
	cbz	w0, LBB3_14
; %bb.18:                               ;   in Loop: Header=BB3_10 Depth=2
	mov	x0, x19
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	cbz	w0, LBB3_14
; %bb.19:                               ;   in Loop: Header=BB3_10 Depth=2
Lloh332:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh333:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	mov	x0, x19
	ldr	x20, [sp, #80]                  ; 8-byte Folded Reload
	mov	x1, x20
	mov	x2, x23
Lloh334:
	adrp	x24, l__unnamed_cfstring_.344@PAGE
Lloh335:
	add	x24, x24, l__unnamed_cfstring_.344@PAGEOFF
	mov	x3, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	mov	x3, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stp	x23, x0, [sp]
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
Lloh336:
	adrp	x2, l__unnamed_cfstring_.375@PAGE
Lloh337:
	add	x2, x2, l__unnamed_cfstring_.375@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x24, [sp, #64]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x28
	mov	x3, x20
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #56]                  ; 8-byte Folded Reload
	bl	_objc_release
	b	LBB3_14
LBB3_20:                                ;   in Loop: Header=BB3_9 Depth=1
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x20
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB3_9
LBB3_21:
	mov	x0, x20
	bl	_objc_release
Lloh338:
	adrp	x2, l__unnamed_nsconstantintegernumber_.210@PAGE
Lloh339:
	add	x2, x2, l__unnamed_nsconstantintegernumber_.210@PAGEOFF
Lloh340:
	adrp	x3, l__unnamed_cfstring_.314@PAGE
Lloh341:
	add	x3, x3, l__unnamed_cfstring_.314@PAGEOFF
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB3_22:
	ldur	x8, [x29, #-96]
Lloh342:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh343:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh344:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB3_24
; %bb.23:
	ldp	x29, x30, [sp, #416]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #400]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #384]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #368]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #352]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #336]            ; 16-byte Folded Reload
	add	sp, sp, #432
	retab
LBB3_24:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdrGotLdr	Lloh263, Lloh264, Lloh265
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpAdrp	Lloh290, Lloh292
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdrp	Lloh288, Lloh290
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdrp	Lloh320, Lloh322
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh314
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdrGotLdr	Lloh342, Lloh343, Lloh344
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager _migrateSettingFromKey:toKey:]
"-[ARITweakManager _migrateSettingFromKey:toKey:]": ; @"\01-[ARITweakManager _migrateSettingFromKey:toKey:]"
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
	mov	x19, x2
	mov	x20, x0
	ldr	x21, [x0, #16]
Lloh345:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh346:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh348:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x20, #16]
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.379@PAGE
Lloh350:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.379@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_release
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdr	Lloh345, Lloh346
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager _registerOption:translation:defaultValue:lowerLimit:upperLimit:]
"-[ARITweakManager _registerOption:translation:defaultValue:lowerLimit:upperLimit:]": ; @"\01-[ARITweakManager _registerOption:translation:defaultValue:lowerLimit:upperLimit:]"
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
	mov	x20, x3
	mov	x21, x2
	mov	x19, x0
Lloh351:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh352:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh353:
	ldr	x8, [x8]
	str	x8, [sp, #8]
	stp	s0, s1, [sp]
Lloh354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGE
Lloh355:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGEOFF]
	mov	x0, x4
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	_objc_alloc
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
	mov	x5, sp
	mov	x2, x21
	mov	x3, x24
	mov	x4, x23
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh361:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
	cbz	w0, LBB5_2
; %bb.1:
	ldr	x22, [x19, #24]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB5_2:
	ldr	x19, [x19, #32]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x8, [sp, #8]
Lloh366:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh367:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh368:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_4
; %bb.3:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB5_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdrGotLdr	Lloh351, Lloh352, Lloh353
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpLdrGotLdr	Lloh366, Lloh367, Lloh368
	.loh AdrpLdr	Lloh364, Lloh365
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager updateLayoutForEditing:]
"-[ARITweakManager updateLayoutForEditing:]": ; @"\01-[ARITweakManager updateLayoutForEditing:]"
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
	mov	x20, x2
	mov	x21, x0
Lloh369:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.389@PAGE
Lloh370:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.389@PAGEOFF]
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB6_8
; %bb.1:
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh376:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Lloh377:
	adrp	x2, l__unnamed_cfstring_.396@PAGE
Lloh378:
	add	x2, x2, l__unnamed_cfstring_.396@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB6_3
; %bb.2:
Lloh379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh380:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	b	LBB6_8
LBB6_3:
Lloh383:
	adrp	x2, l__unnamed_cfstring_.405@PAGE
Lloh384:
	add	x2, x2, l__unnamed_cfstring_.405@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB6_5
; %bb.4:
Lloh385:
	adrp	x2, l__unnamed_cfstring_.364@PAGE
Lloh386:
	add	x2, x2, l__unnamed_cfstring_.364@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	tbz	w0, #0, LBB6_6
LBB6_5:
	mov	w23, #1                         ; =0x1
	b	LBB6_7
LBB6_6:
Lloh387:
	adrp	x2, l__unnamed_cfstring_.408@PAGE
Lloh388:
	add	x2, x2, l__unnamed_cfstring_.408@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x23, x0
LBB6_7:
Lloh389:
	adrp	x2, l__unnamed_cfstring_.411@PAGE
Lloh390:
	add	x2, x2, l__unnamed_cfstring_.411@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x3, x0
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
	mov	x0, x21
	mov	x2, x23
	mov	x4, x20
	bl	_objc_msgSend
LBB6_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_release
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh369, Lloh371
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpAdd	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdd	Lloh389, Lloh390
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARITweakManager updateLayoutForRoot:forDock:animated:]
lCPI7_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI7_1:
	.quad	0x3fe3333340000000              ; double 0.60000002384185791
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARITweakManager updateLayoutForRoot:forDock:animated:]": ; @"\01-[ARITweakManager updateLayoutForRoot:forDock:animated:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x0
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh395:
	adrp	x9, lCPI7_0@PAGE
Lloh396:
	ldr	d8, [x9, lCPI7_0@PAGEOFF]
	str	d8, [sp, #64]
	add	x8, x8, #16
	adrp	x16, "___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke"@PAGE
	add	x16, x16, "___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh397:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh398:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #72]
	str	x23, [sp, #88]
	add	x0, sp, #56
	bl	_objc_retainBlock
	mov	x19, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	add	x8, x8, #16
Lloh399:
	adrp	x9, "___block_descriptor_50_e8_32s40s_e5_v8?0l"@PAGE
Lloh400:
	add	x9, x9, "___block_descriptor_50_e8_32s40s_e5_v8?0l"@PAGEOFF
	adrp	x16, "___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke.425"@PAGE
	add	x16, x16, "___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke.425"@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #16]
	strb	w21, [sp, #48]
	str	x23, [sp, #32]
	mov	x0, x24
	bl	_objc_retain
	mov	x21, x0
	str	x0, [sp, #40]
	strb	w22, [sp, #49]
	mov	x0, sp
	bl	_objc_retainBlock
	mov	x22, x0
	cbz	w20, LBB7_2
; %bb.1:
Lloh401:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.460@PAGE
Lloh402:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.460@PAGEOFF]
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.462@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.462@PAGEOFF]
Lloh405:
	adrp	x8, lCPI7_1@PAGE
Lloh406:
	ldr	d0, [x8, lCPI7_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	mov	x2, #0                          ; =0x0
	mov	x3, x22
	mov	x4, x19
	bl	_objc_msgSend
	b	LBB7_3
LBB7_2:
	mov	x8, x22
	ldr	x9, [x8, #16]!
	mov	x0, x22
	blraa	x9, x8
	mov	x8, x19
	ldr	x9, [x8, #16]!
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	blraa	x9, x8
LBB7_3:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpAdd	Lloh399, Lloh400
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpAdrp	Lloh403, Lloh405
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh401, Lloh403
	.loh AdrpLdr	Lloh401, Lloh402
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke
"___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke": ; @"__56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke"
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
	mov	x20, x0
	ldr	x0, [x0, #32]
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.415@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.415@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #32]
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.417@PAGE
Lloh410:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.417@PAGEOFF]
Lloh411:
	adrp	x2, l__unnamed_cfstring_.123@PAGE
Lloh412:
	add	x2, x2, l__unnamed_cfstring_.123@PAGEOFF
	mov	x1, x22
	mov	x3, x19
	bl	_objc_msgSend
                                        ; kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	ldr	x0, [x20, #32]
Lloh413:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh414:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
	mov	x1, x22
	mov	x3, x19
	bl	_objc_msgSend
                                        ; kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.419@PAGE
Lloh416:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.419@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_2
; %bb.1:
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	mov	x3, x21
	mov	x4, #0                          ; =0x0
	mov	x5, x20
	bl	_objc_msgSend
	b	LBB8_6
LBB8_2:
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.421@PAGE
Lloh418:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.421@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_4
; %bb.3:
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	mov	x3, x21
	bl	_objc_msgSend
LBB8_4:
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.423@PAGE
Lloh420:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.423@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_6
; %bb.5:
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_objc_msgSend
LBB8_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_release
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh419, Lloh420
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
	.p2align	2                               ; -- Begin function __56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke.425
"___56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke.425": ; @"__56-[ARITweakManager updateLayoutForRoot:forDock:animated:]_block_invoke.425"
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
	sub	sp, sp, #832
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
	mov	x22, x0
Lloh421:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh422:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh423:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldrb	w8, [x0, #48]
	cmp	w8, #1
	b.ne	LBB11_7
; %bb.1:
	ldr	x0, [x22, #32]
	bl	_objc_opt_class
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh425:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	bl	_objc_msgSend
	tbz	w0, #0, LBB11_5
; %bb.2:
Lloh426:
	adrp	x0, l_.str.439@PAGE
Lloh427:
	add	x0, x0, l_.str.439@PAGEOFF
	bl	_rl_getClass
Lloh428:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh429:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh430:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.443@PAGE
Lloh431:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.443@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh433:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh436:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh437:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh438:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh439:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB11_4
; %bb.3:
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
LBB11_4:
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	b	LBB11_6
LBB11_5:
	ldr	x0, [x22, #40]
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh447:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Lloh448:
	adrp	x2, l__unnamed_cfstring_.430@PAGE
Lloh449:
	add	x2, x2, l__unnamed_cfstring_.430@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, #40]
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
LBB11_6:
	mov	x0, x20
	bl	_objc_release
LBB11_7:
	ldrb	w8, [x22, #49]
	cmp	w8, #1
	b.ne	LBB11_41
; %bb.8:
Lloh456:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh457:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	ldr	x0, [x22, #32]
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh461:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #240
	sub	x3, x29, #224
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cbz	x0, LBB11_24
; %bb.9:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
LBB11_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_11 Depth 2
                                        ;       Child Loop BB11_15 Depth 3
                                        ;         Child Loop BB11_16 Depth 4
	mov	x22, #0                         ; =0x0
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh463:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
LBB11_11:                               ;   Parent Loop BB11_10 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB11_15 Depth 3
                                        ;         Child Loop BB11_16 Depth 4
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB11_13
; %bb.12:                               ;   in Loop: Header=BB11_11 Depth=2
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB11_13:                               ;   in Loop: Header=BB11_11 Depth=2
	ldr	x8, [sp, #248]
	ldr	x0, [x8, x22, lsl #3]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #176
	add	x3, sp, #560
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB11_22
; %bb.14:                               ;   in Loop: Header=BB11_11 Depth=2
	mov	x26, x0
	ldr	x8, [sp, #192]
	ldr	x24, [x8]
LBB11_15:                               ;   Parent Loop BB11_10 Depth=1
                                        ;     Parent Loop BB11_11 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB11_16 Depth 4
	mov	x23, #0                         ; =0x0
Lloh464:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh465:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
Lloh466:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh467:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
LBB11_16:                               ;   Parent Loop BB11_10 Depth=1
                                        ;     Parent Loop BB11_11 Depth=2
                                        ;       Parent Loop BB11_15 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB11_18
; %bb.17:                               ;   in Loop: Header=BB11_16 Depth=4
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB11_18:                               ;   in Loop: Header=BB11_16 Depth=4
	ldr	x8, [sp, #184]
	ldr	x19, [x8, x23, lsl #3]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_20
; %bb.19:                               ;   in Loop: Header=BB11_16 Depth=4
	mov	x0, x21
	mov	x1, x28
	mov	x2, x19
	bl	_objc_msgSend
LBB11_20:                               ;   in Loop: Header=BB11_16 Depth=4
	add	x23, x23, #1
	subs	x26, x26, #1
	b.ne	LBB11_16
; %bb.21:                               ;   in Loop: Header=BB11_15 Depth=3
	add	x2, sp, #176
	add	x3, sp, #560
	mov	x0, x25
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB11_15
LBB11_22:                               ;   in Loop: Header=BB11_11 Depth=2
	mov	x0, x25
	bl	_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	cmp	x22, x8
	b.ne	LBB11_11
; %bb.23:                               ;   in Loop: Header=BB11_10 Depth=1
	add	x2, sp, #240
	sub	x3, x29, #224
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cbnz	x0, LBB11_10
LBB11_24:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x8, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x0, [x8, #32]
Lloh468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh469:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #112
	add	x3, sp, #432
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB11_33
; %bb.25:
	mov	x22, x0
	ldr	x8, [sp, #128]
	ldr	x28, [x8]
LBB11_26:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_27 Depth 2
	mov	x23, #0                         ; =0x0
Lloh470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh471:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
Lloh472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh473:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
LBB11_27:                               ;   Parent Loop BB11_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB11_29
; %bb.28:                               ;   in Loop: Header=BB11_27 Depth=2
	mov	x0, x19
	bl	_objc_enumerationMutation
LBB11_29:                               ;   in Loop: Header=BB11_27 Depth=2
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x23, lsl #3]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_31
; %bb.30:                               ;   in Loop: Header=BB11_27 Depth=2
	mov	x0, x21
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
LBB11_31:                               ;   in Loop: Header=BB11_27 Depth=2
	add	x23, x23, #1
	subs	x22, x22, #1
	b.ne	LBB11_27
; %bb.32:                               ;   in Loop: Header=BB11_26 Depth=1
	add	x2, sp, #112
	add	x3, sp, #432
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB11_26
LBB11_33:
	mov	x0, x19
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x21
	bl	_objc_retain
	mov	x19, x0
	add	x2, sp, #48
	add	x3, sp, #304
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB11_40
; %bb.34:
	mov	x21, x0
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.438@PAGE
LBB11_35:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_36 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
LBB11_36:                               ;   Parent Loop BB11_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB11_38
; %bb.37:                               ;   in Loop: Header=BB11_36 Depth=2
	mov	x0, x19
	bl	_objc_enumerationMutation
LBB11_38:                               ;   in Loop: Header=BB11_36 Depth=2
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x22
	bl	_objc_msgSend
	add	x25, x25, #1
	subs	x21, x21, #1
	b.ne	LBB11_36
; %bb.39:                               ;   in Loop: Header=BB11_35 Depth=1
	add	x2, sp, #48
	add	x3, sp, #304
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x21, x0
	cbnz	x0, LBB11_35
LBB11_40:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB11_41:
	ldur	x8, [x29, #-96]
Lloh474:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh475:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh476:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB11_43
; %bb.42:
	add	sp, sp, #832
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB11_43:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh421, Lloh422, Lloh423
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpLdr	Lloh434, Lloh435
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpLdr	Lloh428, Lloh429
	.loh AdrpAdd	Lloh426, Lloh427
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpLdr	Lloh466, Lloh467
	.loh AdrpAdrp	Lloh464, Lloh466
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpLdr	Lloh468, Lloh469
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpAdrp	Lloh470, Lloh472
	.loh AdrpLdr	Lloh470, Lloh471
	.loh AdrpLdrGotLdr	Lloh474, Lloh475, Lloh476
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
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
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
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager relayoutEntireIconModel]
"-[ARITweakManager relayoutEntireIconModel]": ; @"\01-[ARITweakManager relayoutEntireIconModel]"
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
Lloh477:
	adrp	x0, l_.str.463@PAGE
Lloh478:
	add	x0, x0, l_.str.463@PAGEOFF
	bl	_rl_getClass
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh482:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh484:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh486:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh488:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	mov	w3, #0                          ; =0x0
	mov	w4, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdd	Lloh477, Lloh478
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager feedbackForButton]
"-[ARITweakManager feedbackForButton]": ; @"\01-[ARITweakManager feedbackForButton]"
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
	adrp	x19, _feedbackForButton.generator@PAGE
	ldr	x0, [x19, _feedbackForButton.generator@PAGEOFF]
	cbnz	x0, LBB15_2
; %bb.1:
Lloh489:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh490:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
	bl	_objc_alloc
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh492:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
	ldr	x8, [x19, _feedbackForButton.generator@PAGEOFF]
	str	x0, [x19, _feedbackForButton.generator@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _feedbackForButton.generator@PAGEOFF]
LBB15_2:
Lloh493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh494:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpLdr	Lloh493, Lloh494
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager onSpringboardLaunched]
"-[ARITweakManager onSpringboardLaunched]": ; @"\01-[ARITweakManager onSpringboardLaunched]"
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
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh496:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Lloh497:
	adrp	x2, l__unnamed_cfstring_.477@PAGE
Lloh498:
	add	x2, x2, l__unnamed_cfstring_.477@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB16_2
; %bb.1:
Lloh499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh500:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	b	LBB16_3
LBB16_2:
	mov	x0, x19
	bl	_objc_opt_class
Lloh501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh502:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cbz	w0, LBB16_4
LBB16_3:
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh504:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Lloh505:
	adrp	x2, l__unnamed_cfstring_.205@PAGE
Lloh506:
	add	x2, x2, l__unnamed_cfstring_.205@PAGEOFF
Lloh507:
	adrp	x3, l__unnamed_cfstring_.126@PAGE
Lloh508:
	add	x3, x3, l__unnamed_cfstring_.126@PAGEOFF
Lloh509:
	adrp	x4, l__unnamed_nsconstantintegernumber_.481@PAGE
Lloh510:
	add	x4, x4, l__unnamed_nsconstantintegernumber_.481@PAGEOFF
	fmov	s0, #2.00000000
	fmov	s1, #20.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh512:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB16_4:
	mov	x0, x19
	bl	_objc_opt_class
	mov	x1, x20
	bl	_objc_msgSend
	cbz	w0, LBB16_6
; %bb.5:
Lloh513:
	adrp	x0, l_.str.439@PAGE
Lloh514:
	add	x0, x0, l_.str.439@PAGEOFF
	bl	_rl_getClass
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh516:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh517:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh518:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh519:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh520:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh521:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh522:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp9
	brk	#0xc471
Ltmp9:
	b	_objc_release
LBB16_6:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh497, Lloh498
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpAdd	Lloh507, Lloh508
	.loh AdrpAdd	Lloh505, Lloh506
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh521, Lloh522
	.loh AdrpLdr	Lloh519, Lloh520
	.loh AdrpLdr	Lloh517, Lloh518
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpAdd	Lloh513, Lloh514
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager rootFolderController]
"-[ARITweakManager rootFolderController]": ; @"\01-[ARITweakManager rootFolderController]"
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
Lloh523:
	adrp	x0, l_.str.463@PAGE
Lloh524:
	add	x0, x0, l_.str.463@PAGEOFF
	bl	_rl_getClass
Lloh525:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh526:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh527:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh528:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB17_2
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB17_3
LBB17_2:
	mov	x20, #0                         ; =0x0
LBB17_3:
Lloh529:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh530:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB17_5
; %bb.4:
	mov	x0, x20
	b	LBB17_7
LBB17_5:
Lloh531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.487@PAGE
Lloh532:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.487@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB17_8
; %bb.6:
	mov	x0, x19
LBB17_7:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB17_9
LBB17_8:
	mov	x21, #0                         ; =0x0
LBB17_9:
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
	tbz	x16, #62, Ltmp10
	brk	#0xc471
Ltmp10:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpAdd	Lloh523, Lloh524
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpLdr	Lloh531, Lloh532
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager rootFolderView]
"-[ARITweakManager rootFolderView]":    ; @"\01-[ARITweakManager rootFolderView]"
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
Lloh533:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh534:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh535:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh536:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	bl	_objc_msgSend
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
	tbz	x16, #62, Ltmp11
	brk	#0xc471
Ltmp11:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh535, Lloh536
	.loh AdrpLdr	Lloh533, Lloh534
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager homeScreenViewController]
"-[ARITweakManager homeScreenViewController]": ; @"\01-[ARITweakManager homeScreenViewController]"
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
	mov	x20, x0
Lloh537:
	adrp	x0, l_.str.463@PAGE
Lloh538:
	add	x0, x0, l_.str.463@PAGEOFF
	bl	_rl_getClass
Lloh539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh541:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGE
Lloh542:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB19_2
; %bb.1:
	mov	x0, x19
	bl	_objc_retain
	b	LBB19_3
LBB19_2:
Lloh543:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh544:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB19_3:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp12
	brk	#0xc471
Ltmp12:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh541, Lloh542
	.loh AdrpLdr	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpLdr	Lloh543, Lloh544
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager allRootListViews]
"-[ARITweakManager allRootListViews]":  ; @"\01-[ARITweakManager allRootListViews]"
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
Lloh545:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh546:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh547:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh548:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
	bl	_objc_msgSend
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
	tbz	x16, #62, Ltmp13
	brk	#0xc471
Ltmp13:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpLdr	Lloh545, Lloh546
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager indexOfListView:]
"-[ARITweakManager indexOfListView:]":  ; @"\01-[ARITweakManager indexOfListView:]"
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
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.490@PAGE
Lloh550:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.490@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh551:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.492@PAGE
Lloh552:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpLdr	Lloh549, Lloh550
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager firstIconListView]
"-[ARITweakManager firstIconListView]": ; @"\01-[ARITweakManager firstIconListView]"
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
Lloh553:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh554:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.494@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.494@PAGEOFF]
	bl	_objc_msgSend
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
	tbz	x16, #62, Ltmp14
	brk	#0xc471
Ltmp14:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpLdr	Lloh553, Lloh554
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager currentListView]
"-[ARITweakManager currentListView]":   ; @"\01-[ARITweakManager currentListView]"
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
Lloh557:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh558:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh560:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
	bl	_objc_msgSend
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
	tbz	x16, #62, Ltmp15
	brk	#0xc471
Ltmp15:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpLdr	Lloh557, Lloh558
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager prefixForListView:]
"-[ARITweakManager prefixForListView:]": ; @"\01-[ARITweakManager prefixForListView:]"
	.cfi_startproc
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB24_7
; %bb.1:
	bl	_CFAbsoluteTimeGetCurrent
	mov.16b	v8, v0
	ldr	d0, [x20, #80]
	fsub	d0, d8, d0
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.le	LBB24_3
; %bb.2:
	ldr	x0, [x20, #72]
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
	bl	_objc_msgSend
	str	d8, [x20, #80]
LBB24_3:
	ldr	x0, [x20, #72]
Lloh563:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh564:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, LBB24_12
; %bb.4:
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.505@PAGE
Lloh568:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.505@PAGEOFF]
Lloh569:
	adrp	x2, l__unnamed_cfstring_.503@PAGE
Lloh570:
	add	x2, x2, l__unnamed_cfstring_.503@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB24_8
; %bb.5:
Lloh571:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.507@PAGE
Lloh572:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.507@PAGEOFF]
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB24_9
; %bb.6:
	mov	x0, x22
	bl	_objc_retain
	b	LBB24_10
LBB24_7:
Lloh573:
	adrp	x20, l__unnamed_cfstring_.344@PAGE
Lloh574:
	add	x20, x20, l__unnamed_cfstring_.344@PAGEOFF
	b	LBB24_13
LBB24_8:
Lloh575:
	adrp	x22, l__unnamed_cfstring_.344@PAGE
Lloh576:
	add	x22, x22, l__unnamed_cfstring_.344@PAGEOFF
	b	LBB24_11
LBB24_9:
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh578:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB24_10:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh579:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh580:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh581:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh582:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.492@PAGE
Lloh584:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh586:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	str	x0, [sp]
Lloh587:
	adrp	x2, l__unnamed_cfstring_.510@PAGE
Lloh588:
	add	x2, x2, l__unnamed_cfstring_.510@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB24_11:
	ldr	x0, [x20, #72]
Lloh589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh590:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x2, x22
	mov	x3, x19
	bl	_objc_msgSend
LBB24_12:
	mov	x0, x22
	bl	_objc_retain
	mov	x20, x0
	bl	_objc_release
LBB24_13:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp16
	brk	#0xc471
Ltmp16:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpLdr	Lloh571, Lloh572
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh579, Lloh581
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpLdr	Lloh589, Lloh590
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager rootFolderViewContaining:]
"-[ARITweakManager rootFolderViewContaining:]": ; @"\01-[ARITweakManager rootFolderViewContaining:]"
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh591:
	adrp	x0, l_.str.511@PAGE
Lloh592:
	add	x0, x0, l_.str.511@PAGEOFF
	bl	_rl_getClass
	mov	x21, x0
Lloh593:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.513@PAGE
Lloh594:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.513@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	ccmp	x21, #0, #4, ne
	b.eq	LBB25_3
LBB25_1:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB25_4
; %bb.2:                                ;   in Loop: Header=BB25_1 Depth=1
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
	mov	x20, x23
	cbnz	x23, LBB25_1
LBB25_3:
	mov	x21, #0                         ; =0x0
	b	LBB25_5
LBB25_4:
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x21, x0
LBB25_5:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp17
	brk	#0xc471
Ltmp17:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager noteListView:]
"-[ARITweakManager noteListView:]":     ; @"\01-[ARITweakManager noteListView:]"
	.cfi_startproc
; %bb.0:
	cbz	x2, LBB26_2
; %bb.1:
	ldr	x0, [x0, #96]
Lloh595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	b	_objc_msgSend
LBB26_2:
	ret
	.loh AdrpLdr	Lloh595, Lloh596
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager knownRootListViews]
"-[ARITweakManager knownRootListViews]": ; @"\01-[ARITweakManager knownRootListViews]"
	.cfi_startproc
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
	mov	x20, x0
Lloh597:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh598:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh599:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh600:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh601:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	ldr	x0, [x20, #96]
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.515@PAGE
Lloh603:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.515@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh605:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #32
	add	x3, sp, #96
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB27_10
; %bb.1:
	mov	x22, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
LBB27_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_3 Depth 2
	mov	x27, #0                         ; =0x0
Lloh606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.517@PAGE
Lloh607:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.517@PAGEOFF]
Lloh608:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh609:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Lloh610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.505@PAGE
Lloh611:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.505@PAGEOFF]
Lloh612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh613:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
LBB27_3:                                ;   Parent Loop BB27_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB27_5
; %bb.4:                                ;   in Loop: Header=BB27_3 Depth=2
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB27_5:                                ;   in Loop: Header=BB27_3 Depth=2
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB27_8
; %bb.6:                                ;   in Loop: Header=BB27_3 Depth=2
	mov	x21, x0
	mov	x0, x28
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x26
Lloh614:
	adrp	x2, l__unnamed_cfstring_.503@PAGE
Lloh615:
	add	x2, x2, l__unnamed_cfstring_.503@PAGEOFF
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w23, LBB27_8
; %bb.7:                                ;   in Loop: Header=BB27_3 Depth=2
	ldp	x0, x1, [sp, #8]                ; 16-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
LBB27_8:                                ;   in Loop: Header=BB27_3 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB27_3
; %bb.9:                                ;   in Loop: Header=BB27_2 Depth=1
	add	x2, sp, #32
	add	x3, sp, #96
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB27_2
LBB27_10:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh616:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh617:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh618:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_12
; %bb.11:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp18
	brk	#0xc471
Ltmp18:
	b	_objc_autoreleaseReturnValue
LBB27_12:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh604, Lloh605
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpLdrGotLdr	Lloh597, Lloh598, Lloh599
	.loh AdrpLdr	Lloh612, Lloh613
	.loh AdrpAdrp	Lloh610, Lloh612
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpAdrp	Lloh608, Lloh610
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpAdrp	Lloh606, Lloh608
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpLdrGotLdr	Lloh616, Lloh617, Lloh618
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager _stockGridForConfiguration:]
"-[ARITweakManager _stockGridForConfiguration:]": ; @"\01-[ARITweakManager _stockGridForConfiguration:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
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
	mov	x20, x0
Lloh619:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh620:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh621:
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB28_3
; %bb.1:
	ldr	x0, [x20, #88]
Lloh622:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh623:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, LBB28_4
; %bb.2:
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGE
	ldr	x21, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.520@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.520@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x2, x0
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.522@PAGE
Lloh627:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.522@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #8]
	ldr	x22, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.524@PAGE
Lloh629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.524@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #16]
	ldr	x24, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.526@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.526@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #24]
	ldr	x25, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.528@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.528@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #32]
Lloh634:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.529@PAGE
Lloh635:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.529@PAGEOFF]
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.531@PAGE
Lloh637:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.531@PAGEOFF]
	add	x2, sp, #8
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, #88]
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x2, x23
	mov	x3, x19
	bl	_objc_msgSend
	b	LBB28_4
LBB28_3:
	mov	x23, #0                         ; =0x0
LBB28_4:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #40]
Lloh640:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh641:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh642:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_6
; %bb.5:
	mov	x0, x23
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp19
	brk	#0xc471
Ltmp19:
	b	_objc_autoreleaseReturnValue
LBB28_6:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh619, Lloh620, Lloh621
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh634, Lloh636
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdrGotLdr	Lloh640, Lloh641, Lloh642
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager landscapeKeepsPortraitGridForConfiguration:]
"-[ARITweakManager landscapeKeepsPortraitGridForConfiguration:]": ; @"\01-[ARITweakManager landscapeKeepsPortraitGridForConfiguration:]"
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
Lloh643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.533@PAGE
Lloh644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.533@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB29_2
; %bb.1:
Lloh645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh646:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.535@PAGE
Lloh648:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.535@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cmp	x20, #0
	ccmp	x24, #0, #4, ne
	ccmp	x20, x24, #4, ne
	ccmp	x25, x20, #0, ne
	ccmp	x22, x24, #0, eq
	cset	w20, eq
	b	LBB29_3
LBB29_2:
	mov	w20, #0                         ; =0x0
LBB29_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpLdr	Lloh645, Lloh646
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager setColumns:rows:onConfiguration:stockFrom:]
"-[ARITweakManager setColumns:rows:onConfiguration:stockFrom:]": ; @"\01-[ARITweakManager setColumns:rows:onConfiguration:stockFrom:]"
	.cfi_startproc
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
	mov	x20, x5
	mov	x21, x3
	mov	x22, x2
	mov	x23, x0
Lloh649:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh650:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh651:
	ldr	x8, [x8]
	str	x8, [sp, #24]
	mov	x0, x4
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	cmp	x0, #0
	csel	x2, x0, x19, ne
Lloh652:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.537@PAGE
Lloh653:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.537@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x27, x0
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.545@PAGE
	cmp	x19, x20
	b.eq	LBB30_2
; %bb.1:
	cbnz	x20, LBB30_3
LBB30_2:
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.533@PAGE
Lloh655:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.533@PAGEOFF]
	mov	x0, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.539@PAGE
Lloh657:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.539@PAGEOFF]
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh659:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.535@PAGE
	str	w27, [sp, #4]                   ; 4-byte Folded Spill
Lloh661:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.535@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	_rl_when_app_gone
	mov	x0, x24
	bl	_objc_release
Lloh662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.541@PAGE
Lloh663:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.541@PAGEOFF]
	mov	x0, x25
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_rl_when_app_gone
	mov	x0, x28
	bl	_objc_release
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.543@PAGE
Lloh665:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.543@PAGEOFF]
	mov	x0, x25
	mov	x1, x26
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_rl_when_app_gone
	mov	x0, x28
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.545@PAGE
	bl	_objc_release
	ldr	x24, [x28, _OBJC_SELECTOR_REFERENCES_.545@PAGEOFF]
	mov	x0, x25
	mov	x1, x26
	mov	w2, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	ldr	w27, [sp, #4]                   ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_rl_when_app_gone
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
LBB30_3:
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
Lloh666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.522@PAGE
Lloh667:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.522@PAGEOFF]
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #8]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.518@PAGEOFF]
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #16]
Lloh668:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.529@PAGE
Lloh669:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.529@PAGEOFF]
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.531@PAGE
Lloh671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.531@PAGEOFF]
	add	x2, sp, #8
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	cmp	x19, x20
	b.eq	LBB30_5
; %bb.4:
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.539@PAGE
Lloh673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.539@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Lloh674:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.541@PAGE
Lloh675:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.541@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	cmp	w27, #0
	csel	x2, x22, x21, ne
Lloh676:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.543@PAGE
Lloh677:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.543@PAGEOFF]
	csel	x21, x21, x22, ne
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.545@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	b	LBB30_7
LBB30_5:
	ldr	x0, [x23, #104]
Lloh678:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh679:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh680:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh681:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
	mov	x2, x25
	bl	_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	bl	_objc_release
	tbnz	w26, #0, LBB30_7
; %bb.6:
Lloh682:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.539@PAGE
Lloh683:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.539@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Lloh684:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.541@PAGE
Lloh685:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.541@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	cmp	w27, #0
	csel	x2, x22, x21, ne
Lloh686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.543@PAGE
Lloh687:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.543@PAGEOFF]
	csel	x21, x21, x22, ne
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.545@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x23, #104]
Lloh688:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh689:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x2, x25
	mov	x3, x19
	bl	_objc_msgSend
LBB30_7:
	mov	x0, x25
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #24]
Lloh690:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh691:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh692:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_9
; %bb.8:
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB30_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpLdrGotLdr	Lloh649, Lloh650, Lloh651
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpAdrp	Lloh656, Lloh658
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdrp	Lloh668, Lloh670
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpLdr	Lloh666, Lloh667
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh678, Lloh679
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdrGotLdr	Lloh690, Lloh691, Lloh692
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager editorSettingsKeys]
"-[ARITweakManager editorSettingsKeys]": ; @"\01-[ARITweakManager editorSettingsKeys]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #24]
	b	_objc_retainAutoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager getSettingByKey:]
"-[ARITweakManager getSettingByKey:]":  ; @"\01-[ARITweakManager getSettingByKey:]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.549@PAGE
Lloh694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.549@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh693, Lloh694
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager _pref:]
"-[ARITweakManager _pref:]":            ; @"\01-[ARITweakManager _pref:]"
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB33_7
; %bb.1:
	ldr	x0, [x20, #64]
Lloh695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.549@PAGE
Lloh696:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.549@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.553@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.555@PAGE
	cbnz	x0, LBB33_15
; %bb.2:
Lloh697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh699:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh700:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB33_5
; %bb.3:
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh702:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Lloh703:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh704:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB33_5
; %bb.4:
Lloh705:
	adrp	x2, l__unnamed_cfstring_.60@PAGE
Lloh706:
	add	x2, x2, l__unnamed_cfstring_.60@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	w0, LBB33_8
LBB33_5:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.552@PAGE
Lloh708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.552@PAGEOFF]
	bl	_objc_msgSend
	mov	x1, x0
Lloh709:
	adrp	x0, l_.str.550@PAGE
Lloh710:
	add	x0, x0, l_.str.550@PAGEOFF
	bl	_rl_pref
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w26, #0                         ; =0x0
	mov	w25, #1                         ; =0x1
	cbz	x21, LBB33_9
LBB33_6:
	mov	x0, x21
	bl	_objc_retain
	b	LBB33_10
LBB33_7:
	mov	x20, #0                         ; =0x0
	b	LBB33_16
LBB33_8:
	ldr	x0, [x20, #16]
Lloh711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w25, #0                         ; =0x0
	mov	w26, #1                         ; =0x1
	cbnz	x21, LBB33_6
LBB33_9:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.553@PAGEOFF]
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB33_10:
	mov	x22, x0
	cbz	w26, LBB33_12
; %bb.11:
	mov	x0, x21
	bl	_objc_release
LBB33_12:
	cbz	w25, LBB33_14
; %bb.13:
	mov	x0, x21
	bl	_objc_release
LBB33_14:
	ldr	x0, [x20, #64]
Lloh713:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh714:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	mov	x2, x22
	mov	x3, x19
	bl	_objc_msgSend
LBB33_15:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.553@PAGEOFF]
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x22, x0
	csel	x0, xzr, x22, eq
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB33_16:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp20
	brk	#0xc471
Ltmp20:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpLdr	Lloh713, Lloh714
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager invalidatePreferenceCache]
"-[ARITweakManager invalidatePreferenceCache]": ; @"\01-[ARITweakManager invalidatePreferenceCache]"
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
	ldr	x0, [x0, #64]
Lloh715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh716:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x19, #72]
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x8, [x19, #120]
	add	x8, x8, #1
	str	x8, [x19, #120]
	adrp	x19, _ariOptionalHookCount@PAGE
	ldr	w8, [x19, _ariOptionalHookCount@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB34_3
; %bb.1:
	mov	x20, #0                         ; =0x0
Lloh717:
	adrp	x21, _ariOptionalHooks@PAGE
Lloh718:
	add	x21, x21, _ariOptionalHooks@PAGEOFF
LBB34_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x21, x20, lsl #3]
	blraaz	x8
	add	x20, x20, #1
	ldrsw	x8, [x19, _ariOptionalHookCount@PAGEOFF]
	cmp	x20, x8
	b.lt	LBB34_2
LBB34_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpAdd	Lloh717, Lloh718
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager wantsIconScale]
"-[ARITweakManager wantsIconScale]":    ; @"\01-[ARITweakManager wantsIconScale]"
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
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.559@PAGE
Lloh720:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.559@PAGEOFF]
Lloh721:
	adrp	x2, l__unnamed_cfstring_.131@PAGE
Lloh722:
	add	x2, x2, l__unnamed_cfstring_.131@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	fmov	s8, #1.00000000
	fcmp	s0, s8
	b.ne	LBB35_3
; %bb.1:
Lloh723:
	adrp	x2, l__unnamed_cfstring_.213@PAGE
Lloh724:
	add	x2, x2, l__unnamed_cfstring_.213@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	fcmp	s0, s8
	b.ne	LBB35_3
; %bb.2:
Lloh725:
	adrp	x2, l__unnamed_cfstring_.137@PAGE
Lloh726:
	add	x2, x2, l__unnamed_cfstring_.137@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	fmov	s1, #1.00000000
	fcmp	s0, s1
	b.eq	LBB35_5
LBB35_3:
	mov	w19, #1                         ; =0x1
LBB35_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB35_5:
Lloh727:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh728:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Lloh729:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh730:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.334@PAGE
Lloh732:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.334@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w19, ne
	mov	x0, x20
	bl	_objc_release
	b	LBB35_4
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh727, Lloh728
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager layoutsOfProvider:]
"-[ARITweakManager layoutsOfProvider:]": ; @"\01-[ARITweakManager layoutsOfProvider:]"
	.cfi_startproc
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
	mov	x21, x0
Lloh733:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh734:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh735:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB36_3
; %bb.1:
	ldr	x0, [x21, #112]
Lloh736:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh737:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB36_4
; %bb.2:
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	b	LBB36_14
LBB36_3:
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	b	LBB36_15
LBB36_4:
	stp	x21, x20, [sp]                  ; 16-byte Folded Spill
Lloh738:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh739:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	bl	_objc_opt_new
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
Lloh740:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh741:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
Lloh742:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh743:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB36_13
; %bb.5:
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x26, [x8]
Lloh744:
	adrp	x24, l__unnamed_cfstring_.622@PAGE
Lloh745:
	add	x24, x24, l__unnamed_cfstring_.622@PAGEOFF
LBB36_6:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB36_7 Depth 2
	mov	x20, #0                         ; =0x0
Lloh746:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh747:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh749:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh751:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
LBB36_7:                                ;   Parent Loop BB36_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB36_9
; %bb.8:                                ;   in Loop: Header=BB36_7 Depth=2
Lloh752:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh753:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	bl	_objc_enumerationMutation
LBB36_9:                                ;   in Loop: Header=BB36_7 Depth=2
	ldr	x8, [sp, #40]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB36_11
; %bb.10:                               ;   in Loop: Header=BB36_7 Depth=2
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	mov	x2, x23
	mov	x3, x21
	bl	_objc_msgSend
LBB36_11:                               ;   in Loop: Header=BB36_7 Depth=2
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	add	x20, x20, #1
	subs	x25, x25, #1
	b.ne	LBB36_7
; %bb.12:                               ;   in Loop: Header=BB36_6 Depth=1
	add	x2, sp, #32
	add	x3, sp, #96
Lloh754:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh755:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x25, x0
	cbnz	x0, LBB36_6
LBB36_13:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x0, [x8, #112]
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh757:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	ldr	x2, [sp, #24]                   ; 8-byte Folded Reload
	mov	x3, x19
	bl	_objc_msgSend
	ldr	x20, [sp, #8]                   ; 8-byte Folded Reload
LBB36_14:
	mov	x0, x20
	bl	_objc_release
LBB36_15:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh758:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh759:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh760:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB36_17
; %bb.16:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp21
	brk	#0xc471
Ltmp21:
	b	_objc_autoreleaseReturnValue
LBB36_17:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh733, Lloh734, Lloh735
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpAdd	Lloh742, Lloh743
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpAdd	Lloh744, Lloh745
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpAdrp	Lloh748, Lloh750
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpAdrp	Lloh746, Lloh748
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpLdrGotLdr	Lloh758, Lloh759, Lloh760
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager allRootFolderViews]
"-[ARITweakManager allRootFolderViews]": ; @"\01-[ARITweakManager allRootFolderViews]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #368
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
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh761:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh762:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh763:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh764:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh765:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
Lloh766:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.627@PAGE
Lloh767:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.627@PAGEOFF]
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh770:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.631@PAGE
Lloh771:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.631@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Lloh772:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh773:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #64
	add	x3, sp, #128
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB37_18
; %bb.1:
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x21, [x8]
LBB37_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB37_3 Depth 2
	mov	x24, #0                         ; =0x0
Lloh774:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
Lloh775:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.633@PAGEOFF]
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh777:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh779:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh781:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh783:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh785:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	stp	x8, x9, [sp, #24]               ; 16-byte Folded Spill
LBB37_3:                                ;   Parent Loop BB37_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB37_5
; %bb.4:                                ;   in Loop: Header=BB37_3 Depth=2
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB37_5:                                ;   in Loop: Header=BB37_3 Depth=2
	ldr	x8, [sp, #72]
	ldr	x19, [x8, x24, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB37_16
; %bb.6:                                ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x19
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB37_8
; %bb.7:                                ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB37_9
LBB37_8:                                ;   in Loop: Header=BB37_3 Depth=2
	mov	x20, #0                         ; =0x0
LBB37_9:                                ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x20
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB37_11
; %bb.10:                               ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB37_12
LBB37_11:                               ;   in Loop: Header=BB37_3 Depth=2
	mov	x19, #0                         ; =0x0
LBB37_12:                               ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x19
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, LBB37_15
; %bb.13:                               ;   in Loop: Header=BB37_3 Depth=2
	ldp	x1, x0, [sp, #32]               ; 16-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	tbnz	w0, #0, LBB37_15
; %bb.14:                               ;   in Loop: Header=BB37_3 Depth=2
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
LBB37_15:                               ;   in Loop: Header=BB37_3 Depth=2
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB37_16:                               ;   in Loop: Header=BB37_3 Depth=2
	add	x24, x24, #1
	subs	x23, x23, #1
	b.ne	LBB37_3
; %bb.17:                               ;   in Loop: Header=BB37_2 Depth=1
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB37_2
	b	LBB37_19
LBB37_18:
Lloh786:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh787:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
LBB37_19:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB37_22
; %bb.20:
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB37_22
; %bb.21:
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
LBB37_22:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh792:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh793:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh794:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB37_24
; %bb.23:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
	add	sp, sp, #368
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp22
	brk	#0xc471
Ltmp22:
	b	_objc_autoreleaseReturnValue
LBB37_24:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpLdr	Lloh770, Lloh771
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdrp	Lloh766, Lloh768
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpLdrGotLdr	Lloh761, Lloh762, Lloh763
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpAdrp	Lloh782, Lloh784
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdrp	Lloh778, Lloh780
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpAdrp	Lloh776, Lloh778
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpAdrp	Lloh774, Lloh776
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdr	Lloh786, Lloh787
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpLdrGotLdr	Lloh792, Lloh793, Lloh794
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager intValueForKey:]
"-[ARITweakManager intValueForKey:]":   ; @"\01-[ARITweakManager intValueForKey:]"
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
	mov	x20, x0
Lloh795:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh796:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB38_2
; %bb.1:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB38_3
LBB38_2:
	ldr	x0, [x20, #32]
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh802:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB38_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpLdr	Lloh799, Lloh800
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager boolValueForKey:]
"-[ARITweakManager boolValueForKey:]":  ; @"\01-[ARITweakManager boolValueForKey:]"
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
	mov	x20, x0
Lloh805:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh806:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB39_2
; %bb.1:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB39_3
LBB39_2:
	ldr	x0, [x20, #32]
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh812:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh813:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh814:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB39_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpLdr	Lloh813, Lloh814
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager floatValueForKey:]
"-[ARITweakManager floatValueForKey:]": ; @"\01-[ARITweakManager floatValueForKey:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-64]!             ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x20, x0
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh816:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB40_2
; %bb.1:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh818:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	b	LBB40_3
LBB40_2:
	ldr	x0, [x20, #32]
Lloh819:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh820:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh821:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh822:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh823:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh824:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
LBB40_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpLdr	Lloh819, Lloh820
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager rawValueForKey:]
"-[ARITweakManager rawValueForKey:]":   ; @"\01-[ARITweakManager rawValueForKey:]"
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
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh825:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh826:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB41_2
; %bb.1:
	mov	x0, x20
	bl	_objc_retain
	mov	x21, x0
	b	LBB41_3
LBB41_2:
	ldr	x0, [x21, #32]
Lloh827:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh828:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh829:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh830:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB41_3:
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
	tbz	x16, #62, Ltmp23
	brk	#0xc471
Ltmp23:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh825, Lloh826
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpLdr	Lloh827, Lloh828
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager setValue:forKey:]
"-[ARITweakManager setValue:forKey:]":  ; @"\01-[ARITweakManager setValue:forKey:]"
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
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	ldr	x0, [x21, #32]
Lloh831:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.549@PAGE
Lloh832:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.549@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh836:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	cbz	w25, LBB42_2
; %bb.1:
Lloh837:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.641@PAGE
Lloh838:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.641@PAGEOFF]
	mov	x0, x21
	b	LBB42_7
LBB42_2:
Lloh839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	tbnz	w22, #0, LBB42_4
; %bb.3:
	ldr	x0, [x21, #16]
Lloh841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh842:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
LBB42_4:
	ldr	x0, [x21, #64]
	cbz	x19, LBB42_6
; %bb.5:
Lloh843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh844:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
	b	LBB42_8
LBB42_6:
Lloh845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.379@PAGE
Lloh846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.379@PAGEOFF]
LBB42_7:
	mov	x2, x20
	bl	_objc_msgSend
LBB42_8:
	ldr	x8, [x21, #120]
	add	x8, x8, #1
	str	x8, [x21, #120]
	adrp	x21, _ariOptionalHookCount@PAGE
	ldr	w8, [x21, _ariOptionalHookCount@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB42_11
; %bb.9:
	mov	x22, #0                         ; =0x0
Lloh847:
	adrp	x23, _ariOptionalHooks@PAGE
Lloh848:
	add	x23, x23, _ariOptionalHooks@PAGEOFF
LBB42_10:                               ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x23, x22, lsl #3]
	blraaz	x8
	add	x22, x22, #1
	ldrsw	x8, [x21, _ariOptionalHookCount@PAGEOFF]
	cmp	x22, x8
	b.lt	LBB42_10
LBB42_11:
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
	tbz	x16, #62, Ltmp24
	brk	#0xc471
Ltmp24:
	b	_objc_release
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpLdr	Lloh843, Lloh844
	.loh AdrpLdr	Lloh845, Lloh846
	.loh AdrpAdd	Lloh847, Lloh848
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager resetValueForKey:]
"-[ARITweakManager resetValueForKey:]": ; @"\01-[ARITweakManager resetValueForKey:]"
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #16]
Lloh849:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.379@PAGE
Lloh850:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.379@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh851:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.553@PAGE
Lloh852:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.553@PAGEOFF]
Lloh853:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh854:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #64]
Lloh855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh856:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	mov	x2, x21
	mov	x3, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x8, [x20, #120]
	add	x8, x8, #1
	str	x8, [x20, #120]
	adrp	x20, _ariOptionalHookCount@PAGE
	ldr	w8, [x20, _ariOptionalHookCount@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB43_3
; %bb.1:
	mov	x21, #0                         ; =0x0
Lloh857:
	adrp	x22, _ariOptionalHooks@PAGE
Lloh858:
	add	x22, x22, _ariOptionalHooks@PAGEOFF
LBB43_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x22, x21, lsl #3]
	blraaz	x8
	add	x21, x21, #1
	ldrsw	x8, [x20, _ariOptionalHookCount@PAGEOFF]
	cmp	x21, x8
	b.lt	LBB43_2
LBB43_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp25
	brk	#0xc471
Ltmp25:
	b	_objc_release
	.loh AdrpLdr	Lloh855, Lloh856
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpAdrp	Lloh851, Lloh853
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpAdd	Lloh857, Lloh858
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager intValueForKey:forListView:]
"-[ARITweakManager intValueForKey:forListView:]": ; @"\01-[ARITweakManager intValueForKey:forListView:]"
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
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh859:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh860:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh861:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh862:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh863:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh864:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x19, [sp]
Lloh865:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh866:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh868:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB44_2
; %bb.1:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh869:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh870:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB44_3
LBB44_2:
Lloh871:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh872:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x21, x0
LBB44_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpLdr	Lloh863, Lloh864
	.loh AdrpLdr	Lloh861, Lloh862
	.loh AdrpAdrp	Lloh859, Lloh861
	.loh AdrpLdr	Lloh859, Lloh860
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpLdr	Lloh871, Lloh872
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager boolValueForKey:forListView:]
"-[ARITweakManager boolValueForKey:forListView:]": ; @"\01-[ARITweakManager boolValueForKey:forListView:]"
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
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh873:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh874:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh875:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh876:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh877:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh878:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x19, [sp]
Lloh879:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh880:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh881:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh882:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB45_2
; %bb.1:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB45_3
LBB45_2:
Lloh885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x21, x0
LBB45_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpLdr	Lloh877, Lloh878
	.loh AdrpLdr	Lloh875, Lloh876
	.loh AdrpAdrp	Lloh873, Lloh875
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpLdr	Lloh885, Lloh886
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager rawValueForKey:forListView:]
"-[ARITweakManager rawValueForKey:forListView:]": ; @"\01-[ARITweakManager rawValueForKey:forListView:]"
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh887:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh888:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh891:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh892:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x19, [sp]
Lloh893:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh894:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh896:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB46_2
; %bb.1:
	mov	x0, x22
	bl	_objc_retain
	b	LBB46_3
LBB46_2:
Lloh897:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh898:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB46_3:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp26
	brk	#0xc471
Ltmp26:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdd	Lloh893, Lloh894
	.loh AdrpLdr	Lloh891, Lloh892
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpAdrp	Lloh887, Lloh889
	.loh AdrpLdr	Lloh887, Lloh888
	.loh AdrpLdr	Lloh897, Lloh898
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager floatValueForKey:forListView:]
"-[ARITweakManager floatValueForKey:forListView:]": ; @"\01-[ARITweakManager floatValueForKey:forListView:]"
	.cfi_startproc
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
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh899:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh900:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh901:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh902:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh903:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh904:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x19, [sp]
Lloh905:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh906:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh907:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh908:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB47_2
; %bb.1:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh909:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh910:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
	b	LBB47_3
LBB47_2:
Lloh911:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.559@PAGE
Lloh912:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.559@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
LBB47_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh907, Lloh908
	.loh AdrpAdd	Lloh905, Lloh906
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpLdr	Lloh901, Lloh902
	.loh AdrpAdrp	Lloh899, Lloh901
	.loh AdrpLdr	Lloh899, Lloh900
	.loh AdrpLdr	Lloh909, Lloh910
	.loh AdrpLdr	Lloh911, Lloh912
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager setValue:forKey:forListView:]
"-[ARITweakManager setValue:forKey:forListView:]": ; @"\01-[ARITweakManager setValue:forKey:forListView:]"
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
	mov	x20, x2
	mov	x19, x0
	cbz	x4, LBB48_2
; %bb.1:
	mov	x21, x4
Lloh913:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh914:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh915:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh916:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x25, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh917:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh918:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x24, [sp]
Lloh919:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh920:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
Lloh921:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh922:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x0, x19
	mov	x2, x25
	mov	x3, x21
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	b	LBB48_3
LBB48_2:
Lloh923:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh924:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	mov	x3, x21
	bl	_objc_msgSend
LBB48_3:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp27
	brk	#0xc471
Ltmp27:
	b	_objc_release
	.loh AdrpLdr	Lloh921, Lloh922
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpLdr	Lloh917, Lloh918
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpAdrp	Lloh913, Lloh915
	.loh AdrpLdr	Lloh913, Lloh914
	.loh AdrpLdr	Lloh923, Lloh924
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager resetValueForKey:forListView:]
"-[ARITweakManager resetValueForKey:forListView:]": ; @"\01-[ARITweakManager resetValueForKey:forListView:]"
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
	mov	x19, x0
	cbz	x3, LBB49_2
; %bb.1:
	mov	x20, x3
Lloh925:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh926:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh927:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh928:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh929:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh930:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
	stp	x0, x23, [sp]
Lloh931:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh932:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh933:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.641@PAGE
Lloh934:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.641@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	b	LBB49_3
LBB49_2:
Lloh935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.641@PAGE
Lloh936:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.641@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
LBB49_3:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp28
	brk	#0xc471
Ltmp28:
	b	_objc_release
	.loh AdrpLdr	Lloh933, Lloh934
	.loh AdrpAdd	Lloh931, Lloh932
	.loh AdrpLdr	Lloh929, Lloh930
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpAdrp	Lloh925, Lloh927
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpLdr	Lloh935, Lloh936
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager deleteCustomForListView:]
"-[ARITweakManager deleteCustomForListView:]": ; @"\01-[ARITweakManager deleteCustomForListView:]"
	.cfi_startproc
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
	mov	x20, x0
Lloh937:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh938:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh939:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh941:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #16]
Lloh942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.354@PAGE
Lloh943:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.354@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh947:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB50_9
; %bb.1:
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
LBB50_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB50_3 Depth 2
	mov	x21, #0                         ; =0x0
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh949:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.641@PAGE
Lloh951:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.641@PAGEOFF]
LBB50_3:                                ;   Parent Loop BB50_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB50_5
; %bb.4:                                ;   in Loop: Header=BB50_3 Depth=2
	mov	x0, x22
	bl	_objc_enumerationMutation
LBB50_5:                                ;   in Loop: Header=BB50_3 Depth=2
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x19
	bl	_objc_msgSend
	cbz	w0, LBB50_7
; %bb.6:                                ;   in Loop: Header=BB50_3 Depth=2
	mov	x0, x20
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
LBB50_7:                                ;   in Loop: Header=BB50_3 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	b.ne	LBB50_3
; %bb.8:                                ;   in Loop: Header=BB50_2 Depth=1
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB50_2
LBB50_9:
	mov	x0, x22
	bl	_objc_release
Lloh952:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh953:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Lloh954:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh955:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh957:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	cbz	x0, LBB50_11
; %bb.10:
	mov	x0, x24
	bl	_objc_retain
	b	LBB50_12
LBB50_11:
Lloh958:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh959:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
LBB50_12:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.648@PAGE
Lloh961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.648@PAGEOFF]
	mov	x0, x22
	mov	x2, x19
	bl	_objc_msgSend
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh964:
	adrp	x3, l__unnamed_cfstring_.327@PAGE
Lloh965:
	add	x3, x3, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Lloh966:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh967:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh968:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh969:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh970:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB50_14
; %bb.13:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB50_14:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpLdrGotLdr	Lloh937, Lloh938, Lloh939
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpAdrp	Lloh948, Lloh950
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpAdd	Lloh954, Lloh955
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdrGotLdr	Lloh968, Lloh969, Lloh970
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpLdr	Lloh960, Lloh961
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager createCustomForListView:]
"-[ARITweakManager createCustomForListView:]": ; @"\01-[ARITweakManager createCustomForListView:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
	add	x29, sp, #336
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
Lloh971:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh972:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh973:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh974:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh975:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Lloh976:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh977:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Lloh978:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh979:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh980:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh981:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x0, LBB51_2
; %bb.1:
	mov	x0, x23
	bl	_objc_retain
	b	LBB51_3
LBB51_2:
Lloh982:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGE
Lloh983:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.332@PAGEOFF]
	bl	_objc_opt_new
LBB51_3:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
	mov	x0, x20
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Lloh986:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh987:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh988:
	adrp	x3, l__unnamed_cfstring_.327@PAGE
Lloh989:
	add	x3, x3, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x19
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	mov	x2, x20
	bl	_objc_msgSend
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [x19, #24]
	bl	_objc_retain
Lloh990:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh991:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #112
	stp	x1, x0, [sp, #24]               ; 16-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB51_12
; %bb.4:
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x26, [x8]
LBB51_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB51_6 Depth 2
	mov	x20, #0                         ; =0x0
Lloh992:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh993:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Lloh994:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh995:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Lloh996:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh997:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
LBB51_6:                                ;   Parent Loop BB51_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB51_8
; %bb.7:                                ;   in Loop: Header=BB51_6 Depth=2
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB51_8:                                ;   in Loop: Header=BB51_6 Depth=2
	ldr	x8, [sp, #56]
	ldr	x23, [x8, x20, lsl #3]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh998:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh999:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	stp	x8, x23, [sp]
	mov	x1, x27
Lloh1000:
	adrp	x2, l__unnamed_cfstring_.644@PAGE
Lloh1001:
	add	x2, x2, l__unnamed_cfstring_.644@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, #16]
	mov	x1, x28
	mov	x2, x24
	mov	x3, x23
	bl	_objc_msgSend
	cbz	x24, LBB51_10
; %bb.9:                                ;   in Loop: Header=BB51_6 Depth=2
	ldr	x0, [x19, #64]
	mov	x1, x22
	mov	x2, x24
	mov	x3, x23
	bl	_objc_msgSend
LBB51_10:                               ;   in Loop: Header=BB51_6 Depth=2
	ldr	x8, [x19, #120]
	add	x8, x8, #1
	str	x8, [x19, #120]
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	add	x20, x20, #1
	subs	x25, x25, #1
	b.ne	LBB51_6
; %bb.11:                               ;   in Loop: Header=BB51_5 Depth=1
	add	x2, sp, #48
	add	x3, sp, #112
	ldp	x1, x0, [sp, #24]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x25, x0
	cbnz	x0, LBB51_5
LBB51_12:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh1002:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh1003:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh1004:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1005:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1006:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB51_14
; %bb.13:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB51_14:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpLdrGotLdr	Lloh971, Lloh972, Lloh973
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpLdr	Lloh990, Lloh991
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpAdrp	Lloh994, Lloh996
	.loh AdrpLdr	Lloh994, Lloh995
	.loh AdrpAdrp	Lloh992, Lloh994
	.loh AdrpLdr	Lloh992, Lloh993
	.loh AdrpAdd	Lloh1000, Lloh1001
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpLdrGotLdr	Lloh1004, Lloh1005, Lloh1006
	.loh AdrpLdr	Lloh1002, Lloh1003
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager doesCustomConfigForListViewExist:]
"-[ARITweakManager doesCustomConfigForListViewExist:]": ; @"\01-[ARITweakManager doesCustomConfigForListViewExist:]"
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
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh1007:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh1008:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Lloh1009:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh1010:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB52_2
; %bb.1:
Lloh1011:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh1012:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1013:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.457@PAGE
Lloh1014:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.457@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB52_3
LBB52_2:
	mov	w21, #0                         ; =0x0
LBB52_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1009, Lloh1010
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1011, Lloh1012
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager registerOptionalHooks:]
"+[ARITweakManager registerOptionalHooks:]": ; @"\01+[ARITweakManager registerOptionalHooks:]"
	.cfi_startproc
; %bb.0:
	cbz	x2, LBB53_3
; %bb.1:
	adrp	x9, _ariOptionalHookCount@PAGE
	ldr	w8, [x9, _ariOptionalHookCount@PAGEOFF]
	cmp	w8, #7
	b.gt	LBB53_3
; %bb.2:
	add	w10, w8, #1
	str	w10, [x9, _ariOptionalHookCount@PAGEOFF]
Lloh1015:
	adrp	x9, _ariOptionalHooks@PAGE
Lloh1016:
	add	x9, x9, _ariOptionalHooks@PAGEOFF
	str	x2, [x9, x8, lsl #3]
	braaz	x2
LBB53_3:
	cbz	x2, LBB53_5
; %bb.4:
	braaz	x2
LBB53_5:
	ret
	.loh AdrpAdd	Lloh1015, Lloh1016
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager installsEveryHook]
"+[ARITweakManager installsEveryHook]": ; @"\01+[ARITweakManager installsEveryHook]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1017:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh1018:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
	bl	_objc_msgSend
	eor	w0, w0, #0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1017, Lloh1018
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function +[ARITweakManager usesNativeLabels]
lCPI55_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"+[ARITweakManager usesNativeLabels]":  ; @"\01+[ARITweakManager usesNativeLabels]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh1019:
	adrp	x9, lCPI55_0@PAGE
Lloh1020:
	ldr	d0, [x9, lCPI55_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___35+[ARITweakManager usesNativeLabels]_block_invoke"@PAGE
	add	x16, x16, "___35+[ARITweakManager usesNativeLabels]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh1021:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh1022:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x0, [sp, #40]
Lloh1023:
	adrp	x8, _usesNativeLabels.once@PAGE
Lloh1024:
	ldr	x8, [x8, _usesNativeLabels.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB55_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB55_2:
	adrp	x8, _usesNativeLabels.native@PAGE
	ldrb	w0, [x8, _usesNativeLabels.native@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB55_3:
Lloh1025:
	adrp	x0, _usesNativeLabels.once@PAGE
Lloh1026:
	add	x0, x0, _usesNativeLabels.once@PAGEOFF
	add	x1, sp, #8
	bl	_dispatch_once
	b	LBB55_2
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdd	Lloh1025, Lloh1026
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __35+[ARITweakManager usesNativeLabels]_block_invoke
"___35+[ARITweakManager usesNativeLabels]_block_invoke": ; @"__35+[ARITweakManager usesNativeLabels]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldr	x0, [x0, #32]
Lloh1027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh1028:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB56_2
; %bb.1:
Lloh1029:
	adrp	x0, l_.str.653@PAGE
Lloh1030:
	add	x0, x0, l_.str.653@PAGEOFF
	bl	_rl_getClass
Lloh1031:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.655@PAGE
Lloh1032:
	ldr	x2, [x8, _OBJC_SELECTOR_REFERENCES_.655@PAGEOFF]
Lloh1033:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.657@PAGE
Lloh1034:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.657@PAGEOFF]
	bl	_objc_msgSend
LBB56_2:
	adrp	x8, _usesNativeLabels.native@PAGE
	strb	w0, [x8, _usesNativeLabels.native@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1027, Lloh1028
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpAdrp	Lloh1031, Lloh1033
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1029, Lloh1030
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager usesNativeLayout]
"+[ARITweakManager usesNativeLayout]":  ; @"\01+[ARITweakManager usesNativeLayout]"
	.cfi_startproc
; %bb.0:
Lloh1035:
	adrp	x8, _usesNativeLayout.once@PAGE
Lloh1036:
	ldr	x8, [x8, _usesNativeLayout.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB57_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB57_2:
	adrp	x8, _usesNativeLayout.native@PAGE
	ldrb	w0, [x8, _usesNativeLayout.native@PAGEOFF]
	ret
LBB57_3:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	"+[ARITweakManager usesNativeLayout].cold.1"
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	b	LBB57_2
	.loh AdrpLdr	Lloh1035, Lloh1036
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __35+[ARITweakManager usesNativeLayout]_block_invoke
"___35+[ARITweakManager usesNativeLayout]_block_invoke": ; @"__35+[ARITweakManager usesNativeLayout]_block_invoke"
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
Lloh1037:
	adrp	x0, l_.str.658@PAGE
Lloh1038:
	add	x0, x0, l_.str.658@PAGEOFF
	bl	_rl_getClass
	cbz	x0, LBB58_3
; %bb.1:
Lloh1039:
	adrp	x0, l_.str.659@PAGE
Lloh1040:
	add	x0, x0, l_.str.659@PAGEOFF
	bl	_rl_getClass
Lloh1041:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.661@PAGE
Lloh1042:
	ldr	x2, [x8, _OBJC_SELECTOR_REFERENCES_.661@PAGEOFF]
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.657@PAGE
Lloh1044:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.657@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB58_3
; %bb.2:
Lloh1045:
	adrp	x0, l_.str.662@PAGE
Lloh1046:
	add	x0, x0, l_.str.662@PAGEOFF
	bl	_rl_getClass
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh1048:
	ldr	x2, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
LBB58_3:
	adrp	x8, _usesNativeLayout.native@PAGE
	strb	w0, [x8, _usesNativeLayout.native@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1037, Lloh1038
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpAdrp	Lloh1041, Lloh1043
	.loh AdrpLdr	Lloh1041, Lloh1042
	.loh AdrpAdd	Lloh1039, Lloh1040
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpAdd	Lloh1045, Lloh1046
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager currentDeviceOrientation]
"+[ARITweakManager currentDeviceOrientation]": ; @"\01+[ARITweakManager currentDeviceOrientation]"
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
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.627@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.627@PAGEOFF]
Lloh1049:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh1050:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1051:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh1052:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB59_2
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x21, x0
	cbnz	x0, LBB59_3
LBB59_2:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.627@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1053:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh1054:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1055:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh1056:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh1057:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.672@PAGE
Lloh1058:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.672@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh1059:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.674@PAGE
Lloh1060:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.674@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB59_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpLdr	Lloh1049, Lloh1050
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpLdr	Lloh1057, Lloh1058
	.loh AdrpLdr	Lloh1055, Lloh1056
	.loh AdrpLdr	Lloh1053, Lloh1054
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager orientationForView:]
"+[ARITweakManager orientationForView:]": ; @"\01+[ARITweakManager orientationForView:]"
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh1061:
	adrp	x0, l_.str.659@PAGE
Lloh1062:
	add	x0, x0, l_.str.659@PAGEOFF
	bl	_rl_getClass
	mov	x21, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB60_7
; %bb.1:
	mov	x0, x19
	cbz	x21, LBB60_7
; %bb.2:
Lloh1063:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.676@PAGE
Lloh1064:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.676@PAGEOFF]
Lloh1065:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.513@PAGE
Lloh1066:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.513@PAGEOFF]
	mov	x23, x19
LBB60_3:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x23
	mov	x1, x21
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB60_5
; %bb.4:                                ;   in Loop: Header=BB60_3 Depth=1
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	tbnz	w0, #0, LBB60_10
LBB60_5:                                ;   in Loop: Header=BB60_3 Depth=1
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	_objc_release
	mov	x23, x25
	cbnz	x25, LBB60_3
; %bb.6:
	mov	x0, #0                          ; =0x0
LBB60_7:
	bl	_objc_release
LBB60_8:
Lloh1067:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.517@PAGE
Lloh1068:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.517@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1069:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.672@PAGE
Lloh1070:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.672@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh1071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.674@PAGE
Lloh1072:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.674@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	cbnz	x21, LBB60_11
; %bb.9:
Lloh1073:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.678@PAGE
Lloh1074:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.678@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB60_11
LBB60_10:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x21, LBB60_8
LBB60_11:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpLdr	Lloh1065, Lloh1066
	.loh AdrpAdrp	Lloh1063, Lloh1065
	.loh AdrpLdr	Lloh1063, Lloh1064
	.loh AdrpLdr	Lloh1071, Lloh1072
	.loh AdrpLdr	Lloh1069, Lloh1070
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpLdr	Lloh1073, Lloh1074
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager isUsingFloatingDock]
"+[ARITweakManager isUsingFloatingDock]": ; @"\01+[ARITweakManager isUsingFloatingDock]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1075:
	adrp	x0, l_.str.439@PAGE
Lloh1076:
	add	x0, x0, l_.str.439@PAGEOFF
	bl	_rl_getClass
Lloh1077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.680@PAGE
Lloh1078:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.680@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp29
	brk	#0xc471
Ltmp29:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh1077, Lloh1078
	.loh AdrpAdd	Lloh1075, Lloh1076
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager dismissFloatingDockIfPossible]
"+[ARITweakManager dismissFloatingDockIfPossible]": ; @"\01+[ARITweakManager dismissFloatingDockIfPossible]"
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
Lloh1079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh1080:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB62_2
; %bb.1:
Lloh1081:
	adrp	x0, l_.str.439@PAGE
Lloh1082:
	add	x0, x0, l_.str.439@PAGEOFF
	bl	_rl_getClass
Lloh1083:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh1084:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1085:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.682@PAGE
Lloh1086:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.682@PAGEOFF]
	mov	w2, #1                          ; =0x1
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp30
	brk	#0xc471
Ltmp30:
	b	_objc_release
LBB62_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpLdr	Lloh1083, Lloh1084
	.loh AdrpAdd	Lloh1081, Lloh1082
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager presentFloatingDockIfPossible]
"+[ARITweakManager presentFloatingDockIfPossible]": ; @"\01+[ARITweakManager presentFloatingDockIfPossible]"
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
Lloh1087:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh1088:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB63_2
; %bb.1:
Lloh1089:
	adrp	x0, l_.str.439@PAGE
Lloh1090:
	add	x0, x0, l_.str.439@PAGEOFF
	bl	_rl_getClass
Lloh1091:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh1092:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1093:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.684@PAGE
Lloh1094:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.684@PAGEOFF]
	mov	w2, #1                          ; =0x1
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp31
	brk	#0xc471
Ltmp31:
	b	_objc_release
LBB63_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpLdr	Lloh1093, Lloh1094
	.loh AdrpLdr	Lloh1091, Lloh1092
	.loh AdrpAdd	Lloh1089, Lloh1090
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager isEnabled]
"-[ARITweakManager isEnabled]":         ; @"\01-[ARITweakManager isEnabled]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #8]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager preferences]
"-[ARITweakManager preferences]":       ; @"\01-[ARITweakManager preferences]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager firmwareVersion]
"-[ARITweakManager firmwareVersion]":   ; @"\01-[ARITweakManager firmwareVersion]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #48]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager isDeviceIPad]
"-[ARITweakManager isDeviceIPad]":      ; @"\01-[ARITweakManager isDeviceIPad]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #56]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager isShyLabelsInstalled]
"-[ARITweakManager isShyLabelsInstalled]": ; @"\01-[ARITweakManager isShyLabelsInstalled]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #57]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager listViewModelMap]
"-[ARITweakManager listViewModelMap]":  ; @"\01-[ARITweakManager listViewModelMap]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager settingsGeneration]
"-[ARITweakManager settingsGeneration]": ; @"\01-[ARITweakManager settingsGeneration]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #120]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARITweakManager .cxx_destruct]
"-[ARITweakManager .cxx_destruct]":     ; @"\01-[ARITweakManager .cxx_destruct]"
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
	add	x0, x0, #112
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #104
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #96
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #88
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #72
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #64
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp32
	brk	#0xc471
Ltmp32:
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARITweakManager usesNativeLayout].cold.1
"+[ARITweakManager usesNativeLayout].cold.1": ; @"\01+[ARITweakManager usesNativeLayout].cold.1"
	.cfi_startproc
; %bb.0:
Lloh1095:
	adrp	x0, _usesNativeLayout.once@PAGE
Lloh1096:
	add	x0, x0, _usesNativeLayout.once@PAGEOFF
Lloh1097:
	adrp	x1, ___block_literal_global@PAGE
Lloh1098:
	add	x1, x1, ___block_literal_global@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh1097, Lloh1098
	.loh AdrpAdd	Lloh1095, Lloh1096
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARITweakManager   ; @"OBJC_CLASS_$_ARITweakManager"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARITweakManager:
	.quad	_OBJC_METACLASS_$_ARITweakManager@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARITweakManager@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARITweakManager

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
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"systemVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"model"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__cstring,cstring_literals
l_.str.14:                              ; @.str.14
	.asciz	"iPad"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.15
l__unnamed_cfstring_.15:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.14
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.18"
_OBJC_CLASSLIST_REFERENCES_$_.18:
	.quad	_OBJC_CLASS_$_NSFileManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"defaultManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

	.section	__TEXT,__cstring,cstring_literals
l_.str.22:                              ; @.str.22
	.asciz	"/var/jb/Library/MobileSubstrate/DynamicLibraries/ShyLabels.dylib"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.23
l__unnamed_cfstring_.23:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.22
	.quad	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"fileExistsAtPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.26"
_OBJC_CLASSLIST_REFERENCES_$_.26:
	.quad	_OBJC_CLASS_$_NSUserDefaults

	.section	__TEXT,__cstring,cstring_literals
l_.str.28:                              ; @.str.28
	.asciz	"me.lau.AtriaPrefs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.29
l__unnamed_cfstring_.29:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.28
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"initWithSuiteName:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"enabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.39"
_OBJC_CLASSLIST_REFERENCES_$_.39:
	.quad	_OBJC_CLASS_$_NSMapTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"mapTableWithKeyOptions:valueOptions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.42"
_OBJC_CLASSLIST_REFERENCES_$_.42:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"weakToStrongObjectsMapTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.45"
_OBJC_CLASSLIST_REFERENCES_$_.45:
	.quad	_OBJC_CLASS_$_NSHashTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"weakObjectsHashTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"_migrateSettings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.50"
_OBJC_CLASSLIST_REFERENCES_$_.50:
	.quad	_OBJC_CLASS_$_NSMutableOrderedSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"initWithCapacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"showWelcome"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"_registerOption:translation:defaultValue:lowerLimit:upperLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"showWeatherIcon"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"showTooltips"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"labelText"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"%GREETING%, user"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"labelTextColor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"#FFFFFF"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"blurTintColor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.80:                              ; @.str.80
	.asciz	"layoutEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.81
l__unnamed_cfstring_.81:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.80
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.83:                              ; @.str.83
	.asciz	"enableAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.84
l__unnamed_cfstring_.84:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.83
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"saveIconState"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"hideLabelsAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"hideLabels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"hideLabelsFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"scaleInsideFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"dynamicWidgetSizing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"floatingDockAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"floatingDockRecents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"maxFloatingDockRecents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.112:                             ; @.str.112
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"hs_rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"Rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	4                               ; 0x4

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.120
l__unnamed_nsconstantintegernumber_.120:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"hs_columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"Columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.126
l__unnamed_cfstring_.126:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.125
	.quad	7                               ; 0x7

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.128
l__unnamed_nsconstantintegernumber_.128:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"hs_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.131
l__unnamed_cfstring_.131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.130
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"Icon Scale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	10                              ; 0xa

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x3ff0000000000000              ; double 1

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"hs_widgetIconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"Widget Scale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"hs_spacing_x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.145:                             ; @.str.145
	.asciz	"Icon Spacing X"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.146
l__unnamed_cfstring_.146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.145
	.quad	14                              ; 0xe

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.148
l__unnamed_nsconstantintegernumber_.148:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"hs_spacing_y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"Icon Spacing Y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"hs_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"Top Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"hs_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"Left Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.166
l__unnamed_cfstring_.166:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.165
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.168:                             ; @.str.168
	.asciz	"hs_inset_bottom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.169
l__unnamed_cfstring_.169:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.168
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"Bottom Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"hs_inset_right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.175
l__unnamed_cfstring_.175:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.174
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"Right Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"hs_offset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"Page Top Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"hs_offset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"Page Left Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"hs_widgetXOffset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"Widget X Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"hs_widgetYOffset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"Widget Y Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"dock_columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"dock_rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.207
	.quad	9                               ; 0x9

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.210
l__unnamed_nsconstantintegernumber_.210:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"dock_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"dock_bg"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"Background Alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"dock_spacing_x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.224:                             ; @.str.224
	.asciz	"dock_spacing_y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.225
l__unnamed_cfstring_.225:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.224
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.227:                             ; @.str.227
	.asciz	"dock_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.228
l__unnamed_cfstring_.228:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.227
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.230:                             ; @.str.230
	.asciz	"dock_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.231
l__unnamed_cfstring_.231:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.230
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"dock_inset_bottom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"dock_inset_right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"label_textSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"Text Size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	9                               ; 0x9

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.245
l__unnamed_nsconstantintegernumber_.245:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	27                              ; 0x1b

	.section	__TEXT,__cstring,cstring_literals
l_.str.247:                             ; @.str.247
	.asciz	"label_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.248
l__unnamed_cfstring_.248:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.247
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.250:                             ; @.str.250
	.asciz	"Side Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.251
l__unnamed_cfstring_.251:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.250
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.253:                             ; @.str.253
	.asciz	"label_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.254
l__unnamed_cfstring_.254:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.253
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.256:                             ; @.str.256
	.asciz	"Vertical Inset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.257
l__unnamed_cfstring_.257:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.256
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"blur_alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"blur_corner_radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.263
l__unnamed_cfstring_.263:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.262
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"Corner Radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.266
l__unnamed_cfstring_.266:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.265
	.quad	13                              ; 0xd

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.268
l__unnamed_nsconstantintegernumber_.268:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.270:                             ; @.str.270
	.asciz	"blur_intensity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.271
l__unnamed_cfstring_.271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.270
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.273:                             ; @.str.273
	.asciz	"Tint Intensity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.274
l__unnamed_cfstring_.274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.273
	.quad	14                              ; 0xe

	.section	__DATA,__objc_floatobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantfloatnumber_
l__unnamed_nsconstantfloatnumber_:
	.quad	_OBJC_CLASS_$_NSConstantFloatNumber@AUTH(da,27361,addr)
	.long	0x3f000000                      ; float 0.5
	.space	4

	.section	__TEXT,__cstring,cstring_literals
l_.str.276:                             ; @.str.276
	.asciz	"blur_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.277
l__unnamed_cfstring_.277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.276
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.279:                             ; @.str.279
	.asciz	"Top Position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.280
l__unnamed_cfstring_.280:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.279
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.282:                             ; @.str.282
	.asciz	"blur_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.283
l__unnamed_cfstring_.283:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.282
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.285:                             ; @.str.285
	.asciz	"Left Position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.286
l__unnamed_cfstring_.286:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.285
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.288:                             ; @.str.288
	.asciz	"blur_inset_bottom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.289
l__unnamed_cfstring_.289:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.288
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.291:                             ; @.str.291
	.asciz	"Bottom Position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.292
l__unnamed_cfstring_.292:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.291
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.294:                             ; @.str.294
	.asciz	"blur_inset_right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.295
l__unnamed_cfstring_.295:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.294
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.297:                             ; @.str.297
	.asciz	"Right Position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.298
l__unnamed_cfstring_.298:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.297
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"pagedot_offsetX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"Dot X Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.306:                             ; @.str.306
	.asciz	"pagedot_offsetY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.307
l__unnamed_cfstring_.307:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.306
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.309:                             ; @.str.309
	.asciz	"Dot Y Offset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.310
l__unnamed_cfstring_.310:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.309
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_sharedInstance.token,8,3 ; @sharedInstance.token
.zerofill __DATA,__bss,_sharedInstance.manager,8,3 ; @sharedInstance.manager
	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"v8@?0"

l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.space	1

	.private_extern	"___block_descriptor_40_e5_v8?0l" ; @"__block_descriptor_40_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	l_.str.311
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__TEXT,__cstring,cstring_literals
l_.str.313:                             ; @.str.313
	.asciz	"_settingsMigrationVersion"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.314
l__unnamed_cfstring_.314:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.313
	.quad	25                              ; 0x19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"intValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.316
_OBJC_SELECTOR_REFERENCES_.316:
	.quad	l_OBJC_METH_VAR_NAME_.315

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"saveState"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.321:                             ; @.str.321
	.asciz	"_saveState"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.322
l__unnamed_cfstring_.322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.321
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"_migrateSettingFromKey:toKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.324
_OBJC_SELECTOR_REFERENCES_.324:
	.quad	l_OBJC_METH_VAR_NAME_.323

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"_perPageListViews"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"rawValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.329
_OBJC_SELECTOR_REFERENCES_.329:
	.quad	l_OBJC_METH_VAR_NAME_.328

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.332"
_OBJC_CLASSLIST_REFERENCES_$_.332:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.334
_OBJC_SELECTOR_REFERENCES_.334:
	.quad	l_OBJC_METH_VAR_NAME_.333

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.335"
_OBJC_CLASSLIST_REFERENCES_$_.335:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.337:                             ; @.str.337
	.asciz	"Page%@_"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.338
l__unnamed_cfstring_.338:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.337
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.340:                             ; @.str.340
	.asciz	"_"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.341
l__unnamed_cfstring_.341:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.340
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.343:                             ; @.str.343
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.344
l__unnamed_cfstring_.344:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.343
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"stringByReplacingOccurrencesOfString:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.346
_OBJC_SELECTOR_REFERENCES_.346:
	.quad	l_OBJC_METH_VAR_NAME_.345

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.348
_OBJC_SELECTOR_REFERENCES_.348:
	.quad	l_OBJC_METH_VAR_NAME_.347

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"replaceObjectAtIndex:withObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.350
_OBJC_SELECTOR_REFERENCES_.350:
	.quad	l_OBJC_METH_VAR_NAME_.349

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"dictionaryRepresentation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.354
_OBJC_SELECTOR_REFERENCES_.354:
	.quad	l_OBJC_METH_VAR_NAME_.353

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"allKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.356
_OBJC_SELECTOR_REFERENCES_.356:
	.quad	l_OBJC_METH_VAR_NAME_.355

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.358
_OBJC_SELECTOR_REFERENCES_.358:
	.quad	l_OBJC_METH_VAR_NAME_.357

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"welcome"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.361
l__unnamed_cfstring_.361:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.360
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"label"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.364
l__unnamed_cfstring_.364:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.363
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"stringByReplacingCharactersInRange:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"substringToIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"Page%@_%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.378:              ; @OBJC_METH_VAR_NAME_.378
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.379
_OBJC_SELECTOR_REFERENCES_.379:
	.quad	l_OBJC_METH_VAR_NAME_.378

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.380"
_OBJC_CLASSLIST_REFERENCES_$_.380:
	.quad	_OBJC_CLASS_$_ARIOption

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"initWithKey:translation:defaultValue:range:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.382
_OBJC_SELECTOR_REFERENCES_.382:
	.quad	l_OBJC_METH_VAR_NAME_.381

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"accessibleWithEditor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.384
_OBJC_SELECTOR_REFERENCES_.384:
	.quad	l_OBJC_METH_VAR_NAME_.383

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"settingKey"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.386
_OBJC_SELECTOR_REFERENCES_.386:
	.quad	l_OBJC_METH_VAR_NAME_.385

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.389"
_OBJC_CLASSLIST_REFERENCES_$_.389:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.390:              ; @OBJC_METH_VAR_NAME_.390
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.391
_OBJC_SELECTOR_REFERENCES_.391:
	.quad	l_OBJC_METH_VAR_NAME_.390

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"editingLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.393
_OBJC_SELECTOR_REFERENCES_.393:
	.quad	l_OBJC_METH_VAR_NAME_.392

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"pagedot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.397:              ; @OBJC_METH_VAR_NAME_.397
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.398
_OBJC_SELECTOR_REFERENCES_.398:
	.quad	l_OBJC_METH_VAR_NAME_.397

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"rootFolderView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.400
_OBJC_SELECTOR_REFERENCES_.400:
	.quad	l_OBJC_METH_VAR_NAME_.399

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"layoutPageControlWithMetrics:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.asciz	"hs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.407:                             ; @.str.407
	.asciz	"blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.408
l__unnamed_cfstring_.408:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.407
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.410:                             ; @.str.410
	.asciz	"dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.411
l__unnamed_cfstring_.411:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.410
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.412:              ; @OBJC_METH_VAR_NAME_.412
	.asciz	"updateLayoutForRoot:forDock:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.413
_OBJC_SELECTOR_REFERENCES_.413:
	.quad	l_OBJC_METH_VAR_NAME_.412

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"currentListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.415
_OBJC_SELECTOR_REFERENCES_.415:
	.quad	l_OBJC_METH_VAR_NAME_.414

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.416:              ; @OBJC_METH_VAR_NAME_.416
	.asciz	"intValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.417
_OBJC_SELECTOR_REFERENCES_.417:
	.quad	l_OBJC_METH_VAR_NAME_.416

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.418:              ; @OBJC_METH_VAR_NAME_.418
	.asciz	"setVisibleColumnRange:visibleRowRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.419
_OBJC_SELECTOR_REFERENCES_.419:
	.quad	l_OBJC_METH_VAR_NAME_.418

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.420:              ; @OBJC_METH_VAR_NAME_.420
	.asciz	"setVisibleColumnRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.421
_OBJC_SELECTOR_REFERENCES_.421:
	.quad	l_OBJC_METH_VAR_NAME_.420

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.422:              ; @OBJC_METH_VAR_NAME_.422
	.asciz	"setVisibleRowRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.423
_OBJC_SELECTOR_REFERENCES_.423:
	.quad	l_OBJC_METH_VAR_NAME_.422

	.section	__TEXT,__cstring,cstring_literals
l_.str.424:                             ; @.str.424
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
	.quad	l_.str.424
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.426:              ; @OBJC_METH_VAR_NAME_.426
	.asciz	"isUsingFloatingDock"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.427
_OBJC_SELECTOR_REFERENCES_.427:
	.quad	l_OBJC_METH_VAR_NAME_.426

	.section	__TEXT,__cstring,cstring_literals
l_.str.429:                             ; @.str.429
	.asciz	"_dockListView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.430
l__unnamed_cfstring_.430:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.429
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"valueForKeyPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.433:              ; @OBJC_METH_VAR_NAME_.433
	.asciz	"dockView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.434
_OBJC_SELECTOR_REFERENCES_.434:
	.quad	l_OBJC_METH_VAR_NAME_.433

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"_atriaUpdateDockForSettingsChanged"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.436
_OBJC_SELECTOR_REFERENCES_.436:
	.quad	l_OBJC_METH_VAR_NAME_.435

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"layoutIconsNow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__TEXT,__cstring,cstring_literals
l_.str.439:                             ; @.str.439
	.asciz	"SBFloatingDockController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.440:              ; @OBJC_METH_VAR_NAME_.440
	.asciz	"_atriaSharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.441
_OBJC_SELECTOR_REFERENCES_.441:
	.quad	l_OBJC_METH_VAR_NAME_.440

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.442:              ; @OBJC_METH_VAR_NAME_.442
	.asciz	"userIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.443
_OBJC_SELECTOR_REFERENCES_.443:
	.quad	l_OBJC_METH_VAR_NAME_.442

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.444:              ; @OBJC_METH_VAR_NAME_.444
	.asciz	"suggestionsIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.445
_OBJC_SELECTOR_REFERENCES_.445:
	.quad	l_OBJC_METH_VAR_NAME_.444

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.446:              ; @OBJC_METH_VAR_NAME_.446
	.asciz	"floatingDockViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.447
_OBJC_SELECTOR_REFERENCES_.447:
	.quad	l_OBJC_METH_VAR_NAME_.446

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"libraryPodIconView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"_atriaUpdateIconContentScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"allRootFolderViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.454:              ; @OBJC_METH_VAR_NAME_.454
	.asciz	"iconListViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.455
_OBJC_SELECTOR_REFERENCES_.455:
	.quad	l_OBJC_METH_VAR_NAME_.454

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.456:              ; @OBJC_METH_VAR_NAME_.456
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.457
_OBJC_SELECTOR_REFERENCES_.457:
	.quad	l_OBJC_METH_VAR_NAME_.456

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"knownRootListViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.private_extern	"___block_descriptor_50_e8_32s40s_e5_v8?0l" ; @"__block_descriptor_50_e8_32s40s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_50_e8_32s40s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_50_e8_32s40s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_50_e8_32s40s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	50                              ; 0x32
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.311
	.quad	512                             ; 0x200

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.460"
_OBJC_CLASSLIST_REFERENCES_$_.460:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.461:              ; @OBJC_METH_VAR_NAME_.461
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.462
_OBJC_SELECTOR_REFERENCES_.462:
	.quad	l_OBJC_METH_VAR_NAME_.461

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"SBIconController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"iconManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"iconModel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"layout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

.zerofill __DATA,__bss,_feedbackForButton.generator,8,3 ; @feedbackForButton.generator
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.470"
_OBJC_CLASSLIST_REFERENCES_$_.470:
	.quad	_OBJC_CLASS_$_UIImpactFeedbackGenerator

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.471:              ; @OBJC_METH_VAR_NAME_.471
	.asciz	"initWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.472
_OBJC_SELECTOR_REFERENCES_.472:
	.quad	l_OBJC_METH_VAR_NAME_.471

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.473:              ; @OBJC_METH_VAR_NAME_.473
	.asciz	"impactOccurred"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.474
_OBJC_SELECTOR_REFERENCES_.474:
	.quad	l_OBJC_METH_VAR_NAME_.473

	.section	__TEXT,__cstring,cstring_literals
l_.str.476:                             ; @.str.476
	.asciz	"forceFloatingDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.477
l__unnamed_cfstring_.477:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.476
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.481
l__unnamed_nsconstantintegernumber_.481:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.112
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.482:              ; @OBJC_METH_VAR_NAME_.482
	.asciz	"relayoutEntireIconModel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.483
_OBJC_SELECTOR_REFERENCES_.483:
	.quad	l_OBJC_METH_VAR_NAME_.482

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.484:              ; @OBJC_METH_VAR_NAME_.484
	.asciz	"rootFolderController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.485
_OBJC_SELECTOR_REFERENCES_.485:
	.quad	l_OBJC_METH_VAR_NAME_.484

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.486:              ; @OBJC_METH_VAR_NAME_.486
	.asciz	"_rootFolderController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.487
_OBJC_SELECTOR_REFERENCES_.487:
	.quad	l_OBJC_METH_VAR_NAME_.486

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.488"
_OBJC_CLASSLIST_REFERENCES_$_.488:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.489:              ; @OBJC_METH_VAR_NAME_.489
	.asciz	"allRootListViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.490
_OBJC_SELECTOR_REFERENCES_.490:
	.quad	l_OBJC_METH_VAR_NAME_.489

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.491:              ; @OBJC_METH_VAR_NAME_.491
	.asciz	"indexOfObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.492
_OBJC_SELECTOR_REFERENCES_.492:
	.quad	l_OBJC_METH_VAR_NAME_.491

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.493:              ; @OBJC_METH_VAR_NAME_.493
	.asciz	"firstIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.494
_OBJC_SELECTOR_REFERENCES_.494:
	.quad	l_OBJC_METH_VAR_NAME_.493

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.495:              ; @OBJC_METH_VAR_NAME_.495
	.asciz	"currentIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.496
_OBJC_SELECTOR_REFERENCES_.496:
	.quad	l_OBJC_METH_VAR_NAME_.495

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.497:              ; @OBJC_METH_VAR_NAME_.497
	.asciz	"removeAllObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.498
_OBJC_SELECTOR_REFERENCES_.498:
	.quad	l_OBJC_METH_VAR_NAME_.497

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.499:              ; @OBJC_METH_VAR_NAME_.499
	.asciz	"iconLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.500
_OBJC_SELECTOR_REFERENCES_.500:
	.quad	l_OBJC_METH_VAR_NAME_.499

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"SBIconLocationRoot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.504:              ; @OBJC_METH_VAR_NAME_.504
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.505
_OBJC_SELECTOR_REFERENCES_.505:
	.quad	l_OBJC_METH_VAR_NAME_.504

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.506:              ; @OBJC_METH_VAR_NAME_.506
	.asciz	"rootFolderViewContaining:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.507
_OBJC_SELECTOR_REFERENCES_.507:
	.quad	l_OBJC_METH_VAR_NAME_.506

	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"Page%d_"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.510
l__unnamed_cfstring_.510:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.509
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.511:                             ; @.str.511
	.asciz	"SBRootFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.512:              ; @OBJC_METH_VAR_NAME_.512
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.513
_OBJC_SELECTOR_REFERENCES_.513:
	.quad	l_OBJC_METH_VAR_NAME_.512

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.514:              ; @OBJC_METH_VAR_NAME_.514
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.515
_OBJC_SELECTOR_REFERENCES_.515:
	.quad	l_OBJC_METH_VAR_NAME_.514

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.516:              ; @OBJC_METH_VAR_NAME_.516
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.517
_OBJC_SELECTOR_REFERENCES_.517:
	.quad	l_OBJC_METH_VAR_NAME_.516

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.518"
_OBJC_CLASSLIST_REFERENCES_$_.518:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.519:              ; @OBJC_METH_VAR_NAME_.519
	.asciz	"numberOfPortraitColumns"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.520
_OBJC_SELECTOR_REFERENCES_.520:
	.quad	l_OBJC_METH_VAR_NAME_.519

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.521:              ; @OBJC_METH_VAR_NAME_.521
	.asciz	"numberWithUnsignedInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.522
_OBJC_SELECTOR_REFERENCES_.522:
	.quad	l_OBJC_METH_VAR_NAME_.521

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.523:              ; @OBJC_METH_VAR_NAME_.523
	.asciz	"numberOfPortraitRows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.524
_OBJC_SELECTOR_REFERENCES_.524:
	.quad	l_OBJC_METH_VAR_NAME_.523

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.525:              ; @OBJC_METH_VAR_NAME_.525
	.asciz	"numberOfLandscapeColumns"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.526
_OBJC_SELECTOR_REFERENCES_.526:
	.quad	l_OBJC_METH_VAR_NAME_.525

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.527:              ; @OBJC_METH_VAR_NAME_.527
	.asciz	"numberOfLandscapeRows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.528
_OBJC_SELECTOR_REFERENCES_.528:
	.quad	l_OBJC_METH_VAR_NAME_.527

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.529"
_OBJC_CLASSLIST_REFERENCES_$_.529:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.530:              ; @OBJC_METH_VAR_NAME_.530
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.531
_OBJC_SELECTOR_REFERENCES_.531:
	.quad	l_OBJC_METH_VAR_NAME_.530

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.532:              ; @OBJC_METH_VAR_NAME_.532
	.asciz	"_stockGridForConfiguration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.533
_OBJC_SELECTOR_REFERENCES_.533:
	.quad	l_OBJC_METH_VAR_NAME_.532

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.534:              ; @OBJC_METH_VAR_NAME_.534
	.asciz	"unsignedIntegerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.535
_OBJC_SELECTOR_REFERENCES_.535:
	.quad	l_OBJC_METH_VAR_NAME_.534

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.536:              ; @OBJC_METH_VAR_NAME_.536
	.asciz	"landscapeKeepsPortraitGridForConfiguration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.537
_OBJC_SELECTOR_REFERENCES_.537:
	.quad	l_OBJC_METH_VAR_NAME_.536

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.538:              ; @OBJC_METH_VAR_NAME_.538
	.asciz	"setNumberOfPortraitColumns:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.539
_OBJC_SELECTOR_REFERENCES_.539:
	.quad	l_OBJC_METH_VAR_NAME_.538

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.540:              ; @OBJC_METH_VAR_NAME_.540
	.asciz	"setNumberOfPortraitRows:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.541
_OBJC_SELECTOR_REFERENCES_.541:
	.quad	l_OBJC_METH_VAR_NAME_.540

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.542:              ; @OBJC_METH_VAR_NAME_.542
	.asciz	"setNumberOfLandscapeColumns:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.543
_OBJC_SELECTOR_REFERENCES_.543:
	.quad	l_OBJC_METH_VAR_NAME_.542

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.544:              ; @OBJC_METH_VAR_NAME_.544
	.asciz	"setNumberOfLandscapeRows:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.545
_OBJC_SELECTOR_REFERENCES_.545:
	.quad	l_OBJC_METH_VAR_NAME_.544

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.546:              ; @OBJC_METH_VAR_NAME_.546
	.asciz	"isEqual:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.547
_OBJC_SELECTOR_REFERENCES_.547:
	.quad	l_OBJC_METH_VAR_NAME_.546

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.548:              ; @OBJC_METH_VAR_NAME_.548
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.549
_OBJC_SELECTOR_REFERENCES_.549:
	.quad	l_OBJC_METH_VAR_NAME_.548

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"Atria"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.551:              ; @OBJC_METH_VAR_NAME_.551
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.552
_OBJC_SELECTOR_REFERENCES_.552:
	.quad	l_OBJC_METH_VAR_NAME_.551

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.553"
_OBJC_CLASSLIST_REFERENCES_$_.553:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.554:              ; @OBJC_METH_VAR_NAME_.554
	.asciz	"null"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.555
_OBJC_SELECTOR_REFERENCES_.555:
	.quad	l_OBJC_METH_VAR_NAME_.554

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.558:              ; @OBJC_METH_VAR_NAME_.558
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.559
_OBJC_SELECTOR_REFERENCES_.559:
	.quad	l_OBJC_METH_VAR_NAME_.558

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"Root"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.562
l__unnamed_cfstring_.562:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.561
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.564:                             ; @.str.564
	.asciz	"RootWithWidgets"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.565
l__unnamed_cfstring_.565:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.564
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.567:                             ; @.str.567
	.asciz	"Dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.568
l__unnamed_cfstring_.568:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.567
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.570:                             ; @.str.570
	.asciz	"FloatingDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.571
l__unnamed_cfstring_.571:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.570
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"FloatingDockUtilities"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"FloatingDockSuggestions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"Folder"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"AppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"AppLibraryCategoryPod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.586
l__unnamed_cfstring_.586:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.585
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.588:                             ; @.str.588
	.asciz	"AppLibraryCategoryPodAdditionalItems"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.589
l__unnamed_cfstring_.589:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.588
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"AppLibraryCategoryPodExpanded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.594:                             ; @.str.594
	.asciz	"AppLibraryCategoryPodRecents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.595
l__unnamed_cfstring_.595:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.594
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"AppLibraryCategoryPodSuggestions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.600:                             ; @.str.600
	.asciz	"AppLibraryOverlay"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	"AppLibrarySearch"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.604
l__unnamed_cfstring_.604:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.603
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.606:                             ; @.str.606
	.asciz	"TodayView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.607
l__unnamed_cfstring_.607:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.606
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.609:                             ; @.str.609
	.asciz	"TodayViewOverlay"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.610
l__unnamed_cfstring_.610:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.609
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.612:                             ; @.str.612
	.asciz	"StackConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.613
l__unnamed_cfstring_.613:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.612
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.615:                             ; @.str.615
	.asciz	"WidgetConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.616
l__unnamed_cfstring_.616:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.615
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.618:                             ; @.str.618
	.asciz	"AddWidgetSheet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	14                              ; 0xe

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.562
	.quad	l__unnamed_cfstring_.565
	.quad	l__unnamed_cfstring_.568
	.quad	l__unnamed_cfstring_.571
	.quad	l__unnamed_cfstring_.574
	.quad	l__unnamed_cfstring_.577
	.quad	l__unnamed_cfstring_.580
	.quad	l__unnamed_cfstring_.583
	.quad	l__unnamed_cfstring_.586
	.quad	l__unnamed_cfstring_.589
	.quad	l__unnamed_cfstring_.592
	.quad	l__unnamed_cfstring_.595
	.quad	l__unnamed_cfstring_.598
	.quad	l__unnamed_cfstring_.601
	.quad	l__unnamed_cfstring_.604
	.quad	l__unnamed_cfstring_.607
	.quad	l__unnamed_cfstring_.610
	.quad	l__unnamed_cfstring_.613
	.quad	l__unnamed_cfstring_.616
	.quad	l__unnamed_cfstring_.619

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	20                              ; 0x14
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	"SBIconLocation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.622
l__unnamed_cfstring_.622:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.621
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.623:              ; @OBJC_METH_VAR_NAME_.623
	.asciz	"stringByAppendingString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.624
_OBJC_SELECTOR_REFERENCES_.624:
	.quad	l_OBJC_METH_VAR_NAME_.623

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.625:              ; @OBJC_METH_VAR_NAME_.625
	.asciz	"layoutForIconLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.626
_OBJC_SELECTOR_REFERENCES_.626:
	.quad	l_OBJC_METH_VAR_NAME_.625

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.627"
_OBJC_CLASSLIST_REFERENCES_$_.627:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.628:              ; @OBJC_METH_VAR_NAME_.628
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.629
_OBJC_SELECTOR_REFERENCES_.629:
	.quad	l_OBJC_METH_VAR_NAME_.628

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.630:              ; @OBJC_METH_VAR_NAME_.630
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.631
_OBJC_SELECTOR_REFERENCES_.631:
	.quad	l_OBJC_METH_VAR_NAME_.630

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.632:              ; @OBJC_METH_VAR_NAME_.632
	.asciz	"homeScreenController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.633
_OBJC_SELECTOR_REFERENCES_.633:
	.quad	l_OBJC_METH_VAR_NAME_.632

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"_pref:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"defaultValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.638:              ; @OBJC_METH_VAR_NAME_.638
	.asciz	"floatValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.639
_OBJC_SELECTOR_REFERENCES_.639:
	.quad	l_OBJC_METH_VAR_NAME_.638

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.640:              ; @OBJC_METH_VAR_NAME_.640
	.asciz	"resetValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.641
_OBJC_SELECTOR_REFERENCES_.641:
	.quad	l_OBJC_METH_VAR_NAME_.640

	.section	__TEXT,__cstring,cstring_literals
l_.str.643:                             ; @.str.643
	.asciz	"%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.644
l__unnamed_cfstring_.644:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.643
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.645:              ; @OBJC_METH_VAR_NAME_.645
	.asciz	"prefixForListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.646
_OBJC_SELECTOR_REFERENCES_.646:
	.quad	l_OBJC_METH_VAR_NAME_.645

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.647:              ; @OBJC_METH_VAR_NAME_.647
	.asciz	"removeObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.648
_OBJC_SELECTOR_REFERENCES_.648:
	.quad	l_OBJC_METH_VAR_NAME_.647

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.649:              ; @OBJC_METH_VAR_NAME_.649
	.asciz	"updateLayoutForEditing:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.650
_OBJC_SELECTOR_REFERENCES_.650:
	.quad	l_OBJC_METH_VAR_NAME_.649

.zerofill __DATA,__bss,_ariOptionalHookCount,4,2 ; @ariOptionalHookCount
.zerofill __DATA,__bss,_ariOptionalHooks,64,3 ; @ariOptionalHooks
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.651:              ; @OBJC_METH_VAR_NAME_.651
	.asciz	"usesNativeLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.652
_OBJC_SELECTOR_REFERENCES_.652:
	.quad	l_OBJC_METH_VAR_NAME_.651

.zerofill __DATA,__bss,_usesNativeLabels.native,1,0 ; @usesNativeLabels.native
.zerofill __DATA,__bss,_usesNativeLabels.once,8,3 ; @usesNativeLabels.once
	.section	__TEXT,__cstring,cstring_literals
l_.str.653:                             ; @.str.653
	.asciz	"SBIconListGridLayoutConfiguration"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.654:              ; @OBJC_METH_VAR_NAME_.654
	.asciz	"setShowsLabels:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.655
_OBJC_SELECTOR_REFERENCES_.655:
	.quad	l_OBJC_METH_VAR_NAME_.654

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.656:              ; @OBJC_METH_VAR_NAME_.656
	.asciz	"instancesRespondToSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.657
_OBJC_SELECTOR_REFERENCES_.657:
	.quad	l_OBJC_METH_VAR_NAME_.656

.zerofill __DATA,__bss,_usesNativeLayout.native,1,0 ; @usesNativeLayout.native
.zerofill __DATA,__bss,_usesNativeLayout.once,8,3 ; @usesNativeLayout.once
	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.311
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	"___35+[ARITweakManager usesNativeLayout]_block_invoke"@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.658:                             ; @.str.658
	.asciz	"SBHCustomIconListLayoutProvider"

l_.str.659:                             ; @.str.659
	.asciz	"SBIconListView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.660:              ; @OBJC_METH_VAR_NAME_.660
	.asciz	"setLayoutProvider:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.661
_OBJC_SELECTOR_REFERENCES_.661:
	.quad	l_OBJC_METH_VAR_NAME_.660

	.section	__TEXT,__cstring,cstring_literals
l_.str.662:                             ; @.str.662
	.asciz	"SBFolderView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.663:              ; @OBJC_METH_VAR_NAME_.663
	.asciz	"listLayoutProvider"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.664
_OBJC_SELECTOR_REFERENCES_.664:
	.quad	l_OBJC_METH_VAR_NAME_.663

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.667:              ; @OBJC_METH_VAR_NAME_.667
	.asciz	"windows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.668
_OBJC_SELECTOR_REFERENCES_.668:
	.quad	l_OBJC_METH_VAR_NAME_.667

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.669:              ; @OBJC_METH_VAR_NAME_.669
	.asciz	"firstObject"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.670
_OBJC_SELECTOR_REFERENCES_.670:
	.quad	l_OBJC_METH_VAR_NAME_.669

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.671:              ; @OBJC_METH_VAR_NAME_.671
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.672
_OBJC_SELECTOR_REFERENCES_.672:
	.quad	l_OBJC_METH_VAR_NAME_.671

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.673:              ; @OBJC_METH_VAR_NAME_.673
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.674
_OBJC_SELECTOR_REFERENCES_.674:
	.quad	l_OBJC_METH_VAR_NAME_.673

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.675:              ; @OBJC_METH_VAR_NAME_.675
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.676
_OBJC_SELECTOR_REFERENCES_.676:
	.quad	l_OBJC_METH_VAR_NAME_.675

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.677:              ; @OBJC_METH_VAR_NAME_.677
	.asciz	"currentDeviceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.678
_OBJC_SELECTOR_REFERENCES_.678:
	.quad	l_OBJC_METH_VAR_NAME_.677

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.679:              ; @OBJC_METH_VAR_NAME_.679
	.asciz	"isFloatingDockSupported"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.680
_OBJC_SELECTOR_REFERENCES_.680:
	.quad	l_OBJC_METH_VAR_NAME_.679

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.681:              ; @OBJC_METH_VAR_NAME_.681
	.asciz	"_dismissFloatingDockIfPresentedAnimated:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.682
_OBJC_SELECTOR_REFERENCES_.682:
	.quad	l_OBJC_METH_VAR_NAME_.681

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.683:              ; @OBJC_METH_VAR_NAME_.683
	.asciz	"_presentFloatingDockIfDismissedAnimated:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.684
_OBJC_SELECTOR_REFERENCES_.684:
	.quad	l_OBJC_METH_VAR_NAME_.683

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARITweakManager"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.685:              ; @OBJC_METH_VAR_NAME_.685
	.asciz	"registerOptionalHooks:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.686:              ; @OBJC_METH_VAR_TYPE_.686
	.asciz	"v24@0:8^?16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.687:              ; @OBJC_METH_VAR_NAME_.687
	.asciz	"installsEveryHook"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.688:              ; @OBJC_METH_VAR_TYPE_.688
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"usesNativeLabels"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.690:              ; @OBJC_METH_VAR_TYPE_.690
	.asciz	"q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.691:              ; @OBJC_METH_VAR_NAME_.691
	.asciz	"orientationForView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.692:              ; @OBJC_METH_VAR_TYPE_.692
	.asciz	"q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.693:              ; @OBJC_METH_VAR_NAME_.693
	.asciz	"dismissFloatingDockIfPossible"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.694:              ; @OBJC_METH_VAR_TYPE_.694
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.695:              ; @OBJC_METH_VAR_NAME_.695
	.asciz	"presentFloatingDockIfPossible"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_CLASS_METHODS_ARITweakManager"
__OBJC_$_CLASS_METHODS_ARITweakManager:
	.long	24                              ; 0x18
	.long	10                              ; 0xa
	.quad	l_OBJC_METH_VAR_NAME_.390
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"+[ARITweakManager sharedInstance]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.685
	.quad	l_OBJC_METH_VAR_TYPE_.686
	.quad	"+[ARITweakManager registerOptionalHooks:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.687
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"+[ARITweakManager installsEveryHook]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.689
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"+[ARITweakManager usesNativeLabels]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.651
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"+[ARITweakManager usesNativeLayout]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.677
	.quad	l_OBJC_METH_VAR_TYPE_.690
	.quad	"+[ARITweakManager currentDeviceOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.691
	.quad	l_OBJC_METH_VAR_TYPE_.692
	.quad	"+[ARITweakManager orientationForView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.426
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"+[ARITweakManager isUsingFloatingDock]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.693
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"+[ARITweakManager dismissFloatingDockIfPossible]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.695
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"+[ARITweakManager presentFloatingDockIfPossible]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARITweakManager"
__OBJC_METACLASS_RO_$_ARITweakManager:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_CLASS_METHODS_ARITweakManager@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARITweakManager ; @"OBJC_METACLASS_$_ARITweakManager"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARITweakManager:
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARITweakManager@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.697:              ; @OBJC_LAYOUT_BITMAP_.697
	.asciz	"\024\"\024"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.698:              ; @OBJC_METH_VAR_TYPE_.698
	.asciz	"v32@0:8@16@24"

l_OBJC_METH_VAR_TYPE_.699:              ; @OBJC_METH_VAR_TYPE_.699
	.asciz	"v48@0:8@16@24@32f40f44"

l_OBJC_METH_VAR_TYPE_.700:              ; @OBJC_METH_VAR_TYPE_.700
	.asciz	"v20@0:8B16"

l_OBJC_METH_VAR_TYPE_.701:              ; @OBJC_METH_VAR_TYPE_.701
	.asciz	"v28@0:8B16B20B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.702:              ; @OBJC_METH_VAR_NAME_.702
	.asciz	"feedbackForButton"

l_OBJC_METH_VAR_NAME_.703:              ; @OBJC_METH_VAR_NAME_.703
	.asciz	"onSpringboardLaunched"

l_OBJC_METH_VAR_NAME_.704:              ; @OBJC_METH_VAR_NAME_.704
	.asciz	"homeScreenViewController"

l_OBJC_METH_VAR_NAME_.705:              ; @OBJC_METH_VAR_NAME_.705
	.asciz	"indexOfListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.706:              ; @OBJC_METH_VAR_TYPE_.706
	.asciz	"Q24@0:8@16"

l_OBJC_METH_VAR_TYPE_.707:              ; @OBJC_METH_VAR_TYPE_.707
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.708:              ; @OBJC_METH_VAR_NAME_.708
	.asciz	"noteListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.709:              ; @OBJC_METH_VAR_TYPE_.709
	.asciz	"v24@0:8@16"

l_OBJC_METH_VAR_TYPE_.710:              ; @OBJC_METH_VAR_TYPE_.710
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.711:              ; @OBJC_METH_VAR_NAME_.711
	.asciz	"setColumns:rows:onConfiguration:stockFrom:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.712:              ; @OBJC_METH_VAR_TYPE_.712
	.asciz	"v48@0:8Q16Q24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"editorSettingsKeys"

l_OBJC_METH_VAR_NAME_.714:              ; @OBJC_METH_VAR_NAME_.714
	.asciz	"getSettingByKey:"

l_OBJC_METH_VAR_NAME_.715:              ; @OBJC_METH_VAR_NAME_.715
	.asciz	"invalidatePreferenceCache"

l_OBJC_METH_VAR_NAME_.716:              ; @OBJC_METH_VAR_NAME_.716
	.asciz	"wantsIconScale"

l_OBJC_METH_VAR_NAME_.717:              ; @OBJC_METH_VAR_NAME_.717
	.asciz	"layoutsOfProvider:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.718:              ; @OBJC_METH_VAR_TYPE_.718
	.asciz	"i24@0:8@16"

l_OBJC_METH_VAR_TYPE_.719:              ; @OBJC_METH_VAR_TYPE_.719
	.asciz	"f24@0:8@16"

l_OBJC_METH_VAR_TYPE_.720:              ; @OBJC_METH_VAR_TYPE_.720
	.asciz	"i32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.721:              ; @OBJC_METH_VAR_NAME_.721
	.asciz	"boolValueForKey:forListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.722:              ; @OBJC_METH_VAR_TYPE_.722
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.723:              ; @OBJC_METH_VAR_NAME_.723
	.asciz	"rawValueForKey:forListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.724:              ; @OBJC_METH_VAR_TYPE_.724
	.asciz	"@32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.725:              ; @OBJC_METH_VAR_NAME_.725
	.asciz	"floatValueForKey:forListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.726:              ; @OBJC_METH_VAR_TYPE_.726
	.asciz	"f32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.727:              ; @OBJC_METH_VAR_NAME_.727
	.asciz	"setValue:forKey:forListView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.728:              ; @OBJC_METH_VAR_TYPE_.728
	.asciz	"v40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.729:              ; @OBJC_METH_VAR_NAME_.729
	.asciz	"resetValueForKey:forListView:"

l_OBJC_METH_VAR_NAME_.730:              ; @OBJC_METH_VAR_NAME_.730
	.asciz	"deleteCustomForListView:"

l_OBJC_METH_VAR_NAME_.731:              ; @OBJC_METH_VAR_NAME_.731
	.asciz	"createCustomForListView:"

l_OBJC_METH_VAR_NAME_.732:              ; @OBJC_METH_VAR_NAME_.732
	.asciz	"doesCustomConfigForListViewExist:"

l_OBJC_METH_VAR_NAME_.733:              ; @OBJC_METH_VAR_NAME_.733
	.asciz	"isEnabled"

l_OBJC_METH_VAR_NAME_.734:              ; @OBJC_METH_VAR_NAME_.734
	.asciz	"preferences"

l_OBJC_METH_VAR_NAME_.735:              ; @OBJC_METH_VAR_NAME_.735
	.asciz	"firmwareVersion"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.736:              ; @OBJC_METH_VAR_TYPE_.736
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.737:              ; @OBJC_METH_VAR_NAME_.737
	.asciz	"isDeviceIPad"

l_OBJC_METH_VAR_NAME_.738:              ; @OBJC_METH_VAR_NAME_.738
	.asciz	"isShyLabelsInstalled"

l_OBJC_METH_VAR_NAME_.739:              ; @OBJC_METH_VAR_NAME_.739
	.asciz	"listViewModelMap"

l_OBJC_METH_VAR_NAME_.740:              ; @OBJC_METH_VAR_NAME_.740
	.asciz	"settingsGeneration"

l_OBJC_METH_VAR_NAME_.741:              ; @OBJC_METH_VAR_NAME_.741
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARITweakManager"
__OBJC_$_INSTANCE_METHODS_ARITweakManager:
	.long	24                              ; 0x18
	.long	53                              ; 0x35
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.48
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager _migrateSettings]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.323
	.quad	l_OBJC_METH_VAR_TYPE_.698
	.quad	"-[ARITweakManager _migrateSettingFromKey:toKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.56
	.quad	l_OBJC_METH_VAR_TYPE_.699
	.quad	"-[ARITweakManager _registerOption:translation:defaultValue:lowerLimit:upperLimit:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.649
	.quad	l_OBJC_METH_VAR_TYPE_.700
	.quad	"-[ARITweakManager updateLayoutForEditing:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.412
	.quad	l_OBJC_METH_VAR_TYPE_.701
	.quad	"-[ARITweakManager updateLayoutForRoot:forDock:animated:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.482
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager relayoutEntireIconModel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.702
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager feedbackForButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.703
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager onSpringboardLaunched]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.484
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager rootFolderController]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.399
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager rootFolderView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.704
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager homeScreenViewController]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.489
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager allRootListViews]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.705
	.quad	l_OBJC_METH_VAR_TYPE_.706
	.quad	"-[ARITweakManager indexOfListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.493
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager firstIconListView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.414
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager currentListView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.645
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager prefixForListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.506
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager rootFolderViewContaining:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.708
	.quad	l_OBJC_METH_VAR_TYPE_.709
	.quad	"-[ARITweakManager noteListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.458
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager knownRootListViews]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.532
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager _stockGridForConfiguration:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.536
	.quad	l_OBJC_METH_VAR_TYPE_.710
	.quad	"-[ARITweakManager landscapeKeepsPortraitGridForConfiguration:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.711
	.quad	l_OBJC_METH_VAR_TYPE_.712
	.quad	"-[ARITweakManager setColumns:rows:onConfiguration:stockFrom:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.713
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager editorSettingsKeys]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.714
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager getSettingByKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.634
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager _pref:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.715
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager invalidatePreferenceCache]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.716
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"-[ARITweakManager wantsIconScale]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.717
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager layoutsOfProvider:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.452
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager allRootFolderViews]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.315
	.quad	l_OBJC_METH_VAR_TYPE_.718
	.quad	"-[ARITweakManager intValueForKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.478
	.quad	l_OBJC_METH_VAR_TYPE_.710
	.quad	"-[ARITweakManager boolValueForKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.558
	.quad	l_OBJC_METH_VAR_TYPE_.719
	.quad	"-[ARITweakManager floatValueForKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.328
	.quad	l_OBJC_METH_VAR_TYPE_.707
	.quad	"-[ARITweakManager rawValueForKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.351
	.quad	l_OBJC_METH_VAR_TYPE_.698
	.quad	"-[ARITweakManager setValue:forKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.640
	.quad	l_OBJC_METH_VAR_TYPE_.709
	.quad	"-[ARITweakManager resetValueForKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.416
	.quad	l_OBJC_METH_VAR_TYPE_.720
	.quad	"-[ARITweakManager intValueForKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.721
	.quad	l_OBJC_METH_VAR_TYPE_.722
	.quad	"-[ARITweakManager boolValueForKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.723
	.quad	l_OBJC_METH_VAR_TYPE_.724
	.quad	"-[ARITweakManager rawValueForKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.725
	.quad	l_OBJC_METH_VAR_TYPE_.726
	.quad	"-[ARITweakManager floatValueForKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.727
	.quad	l_OBJC_METH_VAR_TYPE_.728
	.quad	"-[ARITweakManager setValue:forKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.729
	.quad	l_OBJC_METH_VAR_TYPE_.698
	.quad	"-[ARITweakManager resetValueForKey:forListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.730
	.quad	l_OBJC_METH_VAR_TYPE_.709
	.quad	"-[ARITweakManager deleteCustomForListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.731
	.quad	l_OBJC_METH_VAR_TYPE_.709
	.quad	"-[ARITweakManager createCustomForListView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.732
	.quad	l_OBJC_METH_VAR_TYPE_.710
	.quad	"-[ARITweakManager doesCustomConfigForListViewExist:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.733
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"-[ARITweakManager isEnabled]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.734
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager preferences]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.735
	.quad	l_OBJC_METH_VAR_TYPE_.736
	.quad	"-[ARITweakManager firmwareVersion]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.737
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"-[ARITweakManager isDeviceIPad]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.738
	.quad	l_OBJC_METH_VAR_TYPE_.688
	.quad	"-[ARITweakManager isShyLabelsInstalled]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.739
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARITweakManager listViewModelMap]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.740
	.quad	l_OBJC_METH_VAR_TYPE_.736
	.quad	"-[ARITweakManager settingsGeneration]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.741
	.quad	l_OBJC_METH_VAR_TYPE_.694
	.quad	"-[ARITweakManager .cxx_destruct]"@AUTH(ia,0,addr)

	.private_extern	_OBJC_IVAR_$_ARITweakManager._enabled ; @"OBJC_IVAR_$_ARITweakManager._enabled"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._enabled
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._enabled:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.742:              ; @OBJC_METH_VAR_NAME_.742
	.asciz	"_enabled"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.743:              ; @OBJC_METH_VAR_TYPE_.743
	.asciz	"B"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._preferences ; @"OBJC_IVAR_$_ARITweakManager._preferences"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._preferences
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._preferences:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.744:              ; @OBJC_METH_VAR_NAME_.744
	.asciz	"_preferences"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.745:              ; @OBJC_METH_VAR_TYPE_.745
	.asciz	"@\"NSUserDefaults\""

	.private_extern	_OBJC_IVAR_$_ARITweakManager._orderedSettingKeys ; @"OBJC_IVAR_$_ARITweakManager._orderedSettingKeys"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._orderedSettingKeys
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._orderedSettingKeys:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.746:              ; @OBJC_METH_VAR_NAME_.746
	.asciz	"_orderedSettingKeys"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.747:              ; @OBJC_METH_VAR_TYPE_.747
	.asciz	"@\"NSMutableOrderedSet\""

	.private_extern	_OBJC_IVAR_$_ARITweakManager._optionsRegistry ; @"OBJC_IVAR_$_ARITweakManager._optionsRegistry"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._optionsRegistry
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._optionsRegistry:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.748:              ; @OBJC_METH_VAR_NAME_.748
	.asciz	"_optionsRegistry"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.749:              ; @OBJC_METH_VAR_TYPE_.749
	.asciz	"@\"NSMutableDictionary\""

	.private_extern	_OBJC_IVAR_$_ARITweakManager._listViewModelMap ; @"OBJC_IVAR_$_ARITweakManager._listViewModelMap"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._listViewModelMap
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._listViewModelMap:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.750:              ; @OBJC_METH_VAR_NAME_.750
	.asciz	"_listViewModelMap"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.751:              ; @OBJC_METH_VAR_TYPE_.751
	.asciz	"@\"NSMapTable\""

	.private_extern	_OBJC_IVAR_$_ARITweakManager._firmwareVersion ; @"OBJC_IVAR_$_ARITweakManager._firmwareVersion"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._firmwareVersion
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._firmwareVersion:
	.long	48                              ; 0x30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.752:              ; @OBJC_METH_VAR_NAME_.752
	.asciz	"_firmwareVersion"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.753:              ; @OBJC_METH_VAR_TYPE_.753
	.asciz	"Q"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._deviceIPad ; @"OBJC_IVAR_$_ARITweakManager._deviceIPad"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._deviceIPad
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._deviceIPad:
	.long	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.754:              ; @OBJC_METH_VAR_NAME_.754
	.asciz	"_deviceIPad"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._shyLabelsInstalled ; @"OBJC_IVAR_$_ARITweakManager._shyLabelsInstalled"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._shyLabelsInstalled
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._shyLabelsInstalled:
	.long	57                              ; 0x39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.755:              ; @OBJC_METH_VAR_NAME_.755
	.asciz	"_shyLabelsInstalled"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._prefCache ; @"OBJC_IVAR_$_ARITweakManager._prefCache"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._prefCache
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._prefCache:
	.long	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.756:              ; @OBJC_METH_VAR_NAME_.756
	.asciz	"_prefCache"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._prefixCache ; @"OBJC_IVAR_$_ARITweakManager._prefixCache"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._prefixCache
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._prefixCache:
	.long	72                              ; 0x48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.757:              ; @OBJC_METH_VAR_NAME_.757
	.asciz	"_prefixCache"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._prefixCacheTime ; @"OBJC_IVAR_$_ARITweakManager._prefixCacheTime"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._prefixCacheTime
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._prefixCacheTime:
	.long	80                              ; 0x50

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.758:              ; @OBJC_METH_VAR_NAME_.758
	.asciz	"_prefixCacheTime"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.759:              ; @OBJC_METH_VAR_TYPE_.759
	.asciz	"d"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._stockGrids ; @"OBJC_IVAR_$_ARITweakManager._stockGrids"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._stockGrids
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._stockGrids:
	.long	88                              ; 0x58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.760:              ; @OBJC_METH_VAR_NAME_.760
	.asciz	"_stockGrids"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._knownListViews ; @"OBJC_IVAR_$_ARITweakManager._knownListViews"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._knownListViews
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._knownListViews:
	.long	96                              ; 0x60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.761:              ; @OBJC_METH_VAR_NAME_.761
	.asciz	"_knownListViews"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.762:              ; @OBJC_METH_VAR_TYPE_.762
	.asciz	"@\"NSHashTable\""

	.private_extern	_OBJC_IVAR_$_ARITweakManager._appliedGrids ; @"OBJC_IVAR_$_ARITweakManager._appliedGrids"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._appliedGrids
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._appliedGrids:
	.long	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.763:              ; @OBJC_METH_VAR_NAME_.763
	.asciz	"_appliedGrids"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._providerLayouts ; @"OBJC_IVAR_$_ARITweakManager._providerLayouts"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._providerLayouts
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._providerLayouts:
	.long	112                             ; 0x70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.764:              ; @OBJC_METH_VAR_NAME_.764
	.asciz	"_providerLayouts"

	.private_extern	_OBJC_IVAR_$_ARITweakManager._settingsGeneration ; @"OBJC_IVAR_$_ARITweakManager._settingsGeneration"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARITweakManager._settingsGeneration
	.p2align	2, 0x0
_OBJC_IVAR_$_ARITweakManager._settingsGeneration:
	.long	120                             ; 0x78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.765:              ; @OBJC_METH_VAR_NAME_.765
	.asciz	"_settingsGeneration"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARITweakManager"
__OBJC_$_INSTANCE_VARIABLES_ARITweakManager:
	.long	32                              ; 0x20
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_ARITweakManager._enabled
	.quad	l_OBJC_METH_VAR_NAME_.742
	.quad	l_OBJC_METH_VAR_TYPE_.743
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARITweakManager._preferences
	.quad	l_OBJC_METH_VAR_NAME_.744
	.quad	l_OBJC_METH_VAR_TYPE_.745
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._orderedSettingKeys
	.quad	l_OBJC_METH_VAR_NAME_.746
	.quad	l_OBJC_METH_VAR_TYPE_.747
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._optionsRegistry
	.quad	l_OBJC_METH_VAR_NAME_.748
	.quad	l_OBJC_METH_VAR_TYPE_.749
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._listViewModelMap
	.quad	l_OBJC_METH_VAR_NAME_.750
	.quad	l_OBJC_METH_VAR_TYPE_.751
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._firmwareVersion
	.quad	l_OBJC_METH_VAR_NAME_.752
	.quad	l_OBJC_METH_VAR_TYPE_.753
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._deviceIPad
	.quad	l_OBJC_METH_VAR_NAME_.754
	.quad	l_OBJC_METH_VAR_TYPE_.743
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARITweakManager._shyLabelsInstalled
	.quad	l_OBJC_METH_VAR_NAME_.755
	.quad	l_OBJC_METH_VAR_TYPE_.743
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARITweakManager._prefCache
	.quad	l_OBJC_METH_VAR_NAME_.756
	.quad	l_OBJC_METH_VAR_TYPE_.749
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._prefixCache
	.quad	l_OBJC_METH_VAR_NAME_.757
	.quad	l_OBJC_METH_VAR_TYPE_.751
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._prefixCacheTime
	.quad	l_OBJC_METH_VAR_NAME_.758
	.quad	l_OBJC_METH_VAR_TYPE_.759
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._stockGrids
	.quad	l_OBJC_METH_VAR_NAME_.760
	.quad	l_OBJC_METH_VAR_TYPE_.751
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._knownListViews
	.quad	l_OBJC_METH_VAR_NAME_.761
	.quad	l_OBJC_METH_VAR_TYPE_.762
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._appliedGrids
	.quad	l_OBJC_METH_VAR_NAME_.763
	.quad	l_OBJC_METH_VAR_TYPE_.751
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._providerLayouts
	.quad	l_OBJC_METH_VAR_NAME_.764
	.quad	l_OBJC_METH_VAR_TYPE_.751
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARITweakManager._settingsGeneration
	.quad	l_OBJC_METH_VAR_NAME_.765
	.quad	l_OBJC_METH_VAR_TYPE_.753
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"enabled"

l_OBJC_PROP_NAME_ATTR_.766:             ; @OBJC_PROP_NAME_ATTR_.766
	.asciz	"TB,R,N,GisEnabled,V_enabled"

l_OBJC_PROP_NAME_ATTR_.767:             ; @OBJC_PROP_NAME_ATTR_.767
	.asciz	"preferences"

l_OBJC_PROP_NAME_ATTR_.768:             ; @OBJC_PROP_NAME_ATTR_.768
	.asciz	"T@\"NSUserDefaults\",R,N,V_preferences"

l_OBJC_PROP_NAME_ATTR_.769:             ; @OBJC_PROP_NAME_ATTR_.769
	.asciz	"listViewModelMap"

l_OBJC_PROP_NAME_ATTR_.770:             ; @OBJC_PROP_NAME_ATTR_.770
	.asciz	"T@\"NSMapTable\",R,N,V_listViewModelMap"

l_OBJC_PROP_NAME_ATTR_.771:             ; @OBJC_PROP_NAME_ATTR_.771
	.asciz	"firmwareVersion"

l_OBJC_PROP_NAME_ATTR_.772:             ; @OBJC_PROP_NAME_ATTR_.772
	.asciz	"TQ,R,N,V_firmwareVersion"

l_OBJC_PROP_NAME_ATTR_.773:             ; @OBJC_PROP_NAME_ATTR_.773
	.asciz	"deviceIPad"

l_OBJC_PROP_NAME_ATTR_.774:             ; @OBJC_PROP_NAME_ATTR_.774
	.asciz	"TB,R,N,GisDeviceIPad,V_deviceIPad"

l_OBJC_PROP_NAME_ATTR_.775:             ; @OBJC_PROP_NAME_ATTR_.775
	.asciz	"shyLabelsInstalled"

l_OBJC_PROP_NAME_ATTR_.776:             ; @OBJC_PROP_NAME_ATTR_.776
	.asciz	"TB,R,N,GisShyLabelsInstalled,V_shyLabelsInstalled"

l_OBJC_PROP_NAME_ATTR_.777:             ; @OBJC_PROP_NAME_ATTR_.777
	.asciz	"settingsGeneration"

l_OBJC_PROP_NAME_ATTR_.778:             ; @OBJC_PROP_NAME_ATTR_.778
	.asciz	"TQ,R,N,V_settingsGeneration"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARITweakManager"
__OBJC_$_PROP_LIST_ARITweakManager:
	.long	16                              ; 0x10
	.long	7                               ; 0x7
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.766
	.quad	l_OBJC_PROP_NAME_ATTR_.767
	.quad	l_OBJC_PROP_NAME_ATTR_.768
	.quad	l_OBJC_PROP_NAME_ATTR_.769
	.quad	l_OBJC_PROP_NAME_ATTR_.770
	.quad	l_OBJC_PROP_NAME_ATTR_.771
	.quad	l_OBJC_PROP_NAME_ATTR_.772
	.quad	l_OBJC_PROP_NAME_ATTR_.773
	.quad	l_OBJC_PROP_NAME_ATTR_.774
	.quad	l_OBJC_PROP_NAME_ATTR_.775
	.quad	l_OBJC_PROP_NAME_ATTR_.776
	.quad	l_OBJC_PROP_NAME_ATTR_.777
	.quad	l_OBJC_PROP_NAME_ATTR_.778

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARITweakManager"
__OBJC_CLASS_RO_$_ARITweakManager:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	128                             ; 0x80
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_.697
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARITweakManager@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARITweakManager
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARITweakManager

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARITweakManager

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
	.asciz	"ARITweakManager"
l_rl_sn_0:
	.asciz	"NSObject"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARITweakManager
.subsections_via_symbols
