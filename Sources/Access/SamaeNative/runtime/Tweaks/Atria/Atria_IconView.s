	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector
__ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector: ; @"_ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp606
	brk	#0xc471
Ltmp606:
	b	_objc_autoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView
__ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView: ; @"_ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView"
	.cfi_startproc
; %bb.0:
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	mov	w3, #1                          ; =0x1
	b	_rl_objc_setAssociatedObject
	.cfi_endproc
                                        ; -- End function
	.globl	_ARIIconViewOptionalHooks       ; -- Begin function ARIIconViewOptionalHooks
	.p2align	2
_ARIIconViewOptionalHooks:              ; @ARIIconViewOptionalHooks
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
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
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh0:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	mov	x20, x0
	adrp	x22, __ZL14ariScaleHooked@PAGE
	ldrb	w8, [x22, __ZL14ariScaleHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_9
; %bb.2:
	tbnz	w20, #0, LBB2_5
; %bb.3:
Lloh4:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp2:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp3:
; %bb.4:
	cbz	w0, LBB2_11
LBB2_5:
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, __ZL14ariScaleHooked@PAGEOFF]
Ltmp4:
Lloh6:
	adrp	x0, l_.str@PAGE
Lloh7:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp5:
; %bb.6:
	mov	x21, x0
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp6:
Lloh10:
	adrp	x3, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGE
Lloh11:
	add	x3, x3, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGEOFF
	adrp	x16, __ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp7:
; %bb.7:
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh13:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp8:
Lloh14:
	adrp	x3, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGE
Lloh15:
	add	x3, x3, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGEOFF
	adrp	x16, __ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp9:
; %bb.8:
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp10:
Lloh18:
	adrp	x3, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGE
Lloh19:
	add	x3, x3, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGEOFF
	adrp	x16, __ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord@PAGE
	add	x16, x16, __ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp11:
LBB2_9:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_17
; %bb.10:
	tbz	w20, #0, LBB2_12
	b	LBB2_14
LBB2_11:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_17
LBB2_12:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp13:
Lloh22:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh23:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp14:
; %bb.13:
	cbz	w0, LBB2_17
LBB2_14:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL15ariShadowHooked@PAGEOFF]
Ltmp15:
Lloh24:
	adrp	x0, l_.str@PAGE
Lloh25:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp16:
; %bb.15:
	mov	x21, x0
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp17:
Lloh28:
	adrp	x3, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGE
Lloh29:
	add	x3, x3, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGEOFF
	adrp	x16, __ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb@PAGE
	add	x16, x16, __ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp18:
; %bb.16:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp19:
Lloh32:
	adrp	x3, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGE
Lloh33:
	add	x3, x3, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGEOFF
	adrp	x16, __ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect@PAGE
	add	x16, x16, __ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp20:
LBB2_17:
	adrp	x21, __ZL15ariLabelsHooked@PAGE
	ldrb	w8, [x21, __ZL15ariLabelsHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_23
; %bb.18:
	tbnz	w20, #0, LBB2_21
; %bb.19:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh35:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
Ltmp22:
	bl	_objc_msgSend
Ltmp23:
; %bb.20:
	tbnz	w0, #0, LBB2_23
LBB2_21:
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, __ZL15ariLabelsHooked@PAGEOFF]
Ltmp24:
Lloh36:
	adrp	x0, l_.str@PAGE
Lloh37:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp25:
; %bb.22:
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp26:
Lloh40:
	adrp	x3, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGE
Lloh41:
	add	x3, x3, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGEOFF
	adrp	x16, __ZL55_logos_method$IconLabels$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL55_logos_method$IconLabels$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp27:
LBB2_23:
	adrp	x8, __ZL14ariMovesHooked@PAGE
	ldrb	w9, [x8, __ZL14ariMovesHooked@PAGEOFF]
	tbnz	w9, #0, LBB2_29
; %bb.24:
	ldrb	w9, [x22, __ZL14ariScaleHooked@PAGEOFF]
	tbnz	w9, #0, LBB2_27
; %bb.25:
	adrp	x9, __ZL15ariShadowHooked@PAGE
	ldrb	w9, [x9, __ZL15ariShadowHooked@PAGEOFF]
	tbnz	w9, #0, LBB2_27
; %bb.26:
	ldrb	w9, [x21, __ZL15ariLabelsHooked@PAGEOFF]
	cbz	w9, LBB2_29
LBB2_27:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL14ariMovesHooked@PAGEOFF]
Ltmp29:
Lloh42:
	adrp	x0, l_.str@PAGE
Lloh43:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp30:
; %bb.28:
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp31:
Lloh46:
	adrp	x3, __ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview@PAGE
Lloh47:
	add	x3, x3, __ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview@PAGEOFF
	adrp	x16, __ZL53_logos_method$IconMoves$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL53_logos_method$IconMoves$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp32:
LBB2_29:
	adrp	x22, __ZL14ariBadgeHooked@PAGE
	ldrb	w8, [x22, __ZL14ariBadgeHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_36
; %bb.30:
	tbnz	w20, #0, LBB2_33
; %bb.31:
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh49:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp34:
Lloh50:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh51:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp35:
; %bb.32:
	cbz	w0, LBB2_39
LBB2_33:
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, __ZL14ariBadgeHooked@PAGEOFF]
Ltmp36:
Lloh52:
	adrp	x0, l_.str.27@PAGE
Lloh53:
	add	x0, x0, l_.str.27@PAGEOFF
	bl	_rl_getClass
Ltmp37:
; %bb.34:
	mov	x21, x0
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp38:
Lloh56:
	adrp	x3, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGE
Lloh57:
	add	x3, x3, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGEOFF
	adrp	x16, __ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector@PAGE
	add	x16, x16, __ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp39:
; %bb.35:
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp40:
Lloh60:
	adrp	x3, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGE
Lloh61:
	add	x3, x3, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGEOFF
	adrp	x16, __ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord@PAGE
	add	x16, x16, __ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp41:
LBB2_36:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	ldrb	w8, [x8, __ZL13ariDotsHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_44
; %bb.37:
	tbnz	w20, #0, LBB2_42
; %bb.38:
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh63:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB2_40
LBB2_39:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	ldrb	w8, [x8, __ZL13ariDotsHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_44
LBB2_40:
Ltmp43:
Lloh64:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh65:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp44:
; %bb.41:
	cbz	w0, LBB2_44
LBB2_42:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL13ariDotsHooked@PAGEOFF]
Ltmp46:
Lloh66:
	adrp	x0, l_.str.35@PAGE
Lloh67:
	add	x0, x0, l_.str.35@PAGEOFF
	bl	_rl_getClass
Ltmp47:
; %bb.43:
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Ltmp48:
Lloh70:
	adrp	x3, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGE
Lloh71:
	add	x3, x3, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGEOFF
	adrp	x16, __ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb@PAGE
	add	x16, x16, __ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp49:
LBB2_44:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp607
	brk	#0xc471
Ltmp607:
	b	_objc_release
LBB2_45:
Ltmp33:
	b	LBB2_52
LBB2_46:
Ltmp50:
	b	LBB2_52
LBB2_47:
Ltmp28:
	b	LBB2_52
LBB2_48:
Ltmp21:
	b	LBB2_52
LBB2_49:
Ltmp42:
	b	LBB2_52
LBB2_50:
Ltmp12:
	b	LBB2_52
LBB2_51:
Ltmp45:
LBB2_52:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpAdd	Lloh64, Lloh65
	.loh AdrpAdd	Lloh66, Lloh67
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp3-Ltmp0                    ;   Call between Ltmp0 and Ltmp3
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp11-Ltmp4                   ;   Call between Ltmp4 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp20-Ltmp15                  ;   Call between Ltmp15 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin0            ;     jumps to Ltmp21
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp24-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp27-Ltmp24                  ;   Call between Ltmp24 and Ltmp27
	.uleb128 Ltmp28-Lfunc_begin0            ;     jumps to Ltmp28
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp29-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp32-Ltmp29                  ;   Call between Ltmp29 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp35-Ltmp34                  ;   Call between Ltmp34 and Ltmp35
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp41-Ltmp36                  ;   Call between Ltmp36 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin0            ;     jumps to Ltmp42
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp49-Ltmp46                  ;   Call between Ltmp46 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin0            ;     jumps to Ltmp50
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Lfunc_end0-Ltmp49              ;   Call between Ltmp49 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector
__ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector: ; @"_ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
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
	mov	x21, x1
	mov	x20, x0
Lloh72:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh73:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh76:
	adrp	x8, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGE
Lloh77:
	ldr	x8, [x8, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGEOFF]
Ltmp51:
	mov	x0, x20
	mov	x1, x21
	blraaz	x8
Ltmp52:
; %bb.1:
	mov.16b	v8, v0
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh79:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp53:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp54:
; %bb.2:
	cbz	w0, LBB3_18
; %bb.3:
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh81:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp55:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp56:
; %bb.4:
	mov	x21, x0
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh83:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp57:
Lloh84:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh85:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	bl	_objc_msgSend
Ltmp58:
; %bb.5:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w23, LBB3_9
; %bb.6:
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp72:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp73:
; %bb.7:
	mov	x21, x0
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp75:
Lloh90:
	adrp	x2, l__unnamed_cfstring_.92@PAGE
Lloh91:
	add	x2, x2, l__unnamed_cfstring_.92@PAGEOFF
	mov	x0, x19
	mov	x3, x21
	bl	_objc_msgSend
Ltmp76:
; %bb.8:
	fcvt	d8, s0
	mov	x0, x21
	bl	_objc_release
	b	LBB3_18
LBB3_9:
Ltmp60:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp61:
; %bb.10:
	mov	x21, x0
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh93:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp62:
Lloh94:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh95:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp63:
; %bb.11:
	cbz	w0, LBB3_13
; %bb.12:
	mov	x0, x21
	bl	_objc_release
	b	LBB3_16
LBB3_13:
Ltmp64:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp65:
; %bb.14:
Ltmp67:
	mov	x22, x0
Lloh96:
	adrp	x2, l__unnamed_cfstring_.102@PAGE
Lloh97:
	add	x2, x2, l__unnamed_cfstring_.102@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp68:
; %bb.15:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w20, LBB3_18
LBB3_16:
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
Ltmp70:
Lloh100:
	adrp	x2, l__unnamed_cfstring_.105@PAGE
Lloh101:
	add	x2, x2, l__unnamed_cfstring_.105@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp71:
; %bb.17:
	fcvt	d8, s0
LBB3_18:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	retab
LBB3_19:
Ltmp69:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB3_24
LBB3_20:
Ltmp77:
	b	LBB3_23
LBB3_21:
Ltmp66:
	b	LBB3_23
LBB3_22:
Ltmp59:
LBB3_23:
	mov	x20, x0
LBB3_24:
	mov	x0, x21
	bl	_objc_release
	b	LBB3_26
LBB3_25:
Ltmp74:
	mov	x20, x0
LBB3_26:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdrp	Lloh72, Lloh74
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp51-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp51
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp56-Ltmp51                  ;   Call between Ltmp51 and Ltmp56
	.uleb128 Ltmp74-Lfunc_begin1            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin1            ;     jumps to Ltmp59
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp72-Ltmp58                  ;   Call between Ltmp58 and Ltmp72
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin1            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin1            ;     jumps to Ltmp77
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp60-Ltmp76                  ;   Call between Ltmp76 and Ltmp60
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp74-Lfunc_begin1            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp66-Lfunc_begin1            ;     jumps to Ltmp66
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp65-Ltmp64                  ;   Call between Ltmp64 and Ltmp65
	.uleb128 Ltmp66-Lfunc_begin1            ;     jumps to Ltmp66
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp68-Ltmp67                  ;   Call between Ltmp67 and Ltmp68
	.uleb128 Ltmp69-Lfunc_begin1            ;     jumps to Ltmp69
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp70-Ltmp68                  ;   Call between Ltmp68 and Ltmp70
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp71-Ltmp70                  ;   Call between Ltmp70 and Ltmp71
	.uleb128 Ltmp74-Lfunc_begin1            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Lfunc_end1-Ltmp71              ;   Call between Ltmp71 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb
__ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb: ; @"_ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb"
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
Lloh102:
	adrp	x8, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGE
Lloh103:
	ldr	x8, [x8, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGEOFF]
	blraaz	x8
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp608
	brk	#0xc471
Ltmp608:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord
__ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord: ; @"_ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord"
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
Lloh106:
	adrp	x8, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGE
Lloh107:
	ldr	x8, [x8, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGEOFF]
	blraaz	x8
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp609
	brk	#0xc471
Ltmp609:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb
__ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb: ; @"_ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb"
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
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	bl	_objc_msgSend
Lloh112:
	adrp	x8, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGE
Lloh113:
	ldr	x4, [x8, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp610
	brk	#0xc471
Ltmp610:
	braaz	x4
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect
__ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect: ; @"_ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-64]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	mov	x19, x0
Lloh114:
	adrp	x8, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGE
Lloh115:
	ldr	x8, [x8, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGEOFF]
	blraaz	x8
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp611
	brk	#0xc471
Ltmp611:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL55_logos_method$IconLabels$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb
__ZL55_logos_method$IconLabels$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb: ; @"_ZL55_logos_method$IconLabels$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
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
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
Lloh118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh119:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp78:
	bl	_objc_msgSend
Ltmp79:
; %bb.1:
	cbz	w0, LBB8_3
; %bb.2:
Lloh124:
	adrp	x8, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGE
Lloh125:
	ldr	x8, [x8, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGEOFF]
Ltmp100:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
Ltmp101:
	b	LBB8_15
LBB8_3:
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp80:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp81:
; %bb.4:
	mov	x23, x0
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh129:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp83:
Lloh130:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh131:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp84:
; %bb.5:
	cbz	w0, LBB8_7
; %bb.6:
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp95:
Lloh134:
	adrp	x2, l__unnamed_cfstring_.112@PAGE
Lloh135:
	add	x2, x2, l__unnamed_cfstring_.112@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp96:
	b	LBB8_12
LBB8_7:
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh137:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp85:
Lloh138:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh139:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp86:
; %bb.8:
	tbnz	w0, #0, LBB8_11
; %bb.9:
Ltmp87:
Lloh140:
	adrp	x2, l__unnamed_cfstring_.118@PAGE
Lloh141:
	add	x2, x2, l__unnamed_cfstring_.118@PAGEOFF
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp88:
; %bb.10:
	cbz	w0, LBB8_16
LBB8_11:
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh143:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp93:
Lloh144:
	adrp	x2, l__unnamed_cfstring_.121@PAGE
Lloh145:
	add	x2, x2, l__unnamed_cfstring_.121@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp94:
LBB8_12:
	eor	w8, w0, #0x1
	and	w20, w20, w8
LBB8_13:
Lloh146:
	adrp	x8, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGE
Lloh147:
	ldr	x8, [x8, __ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$@PAGEOFF]
Ltmp97:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
Ltmp98:
; %bb.14:
	mov	x0, x23
	bl	_objc_release
LBB8_15:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp612
	brk	#0xc471
Ltmp612:
	b	_objc_release
LBB8_16:
Ltmp89:
Lloh148:
	adrp	x2, l__unnamed_cfstring_.124@PAGE
Lloh149:
	add	x2, x2, l__unnamed_cfstring_.124@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp90:
; %bb.17:
	cbz	w0, LBB8_13
; %bb.18:
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp91:
Lloh152:
	adrp	x2, l__unnamed_cfstring_.127@PAGE
Lloh153:
	add	x2, x2, l__unnamed_cfstring_.127@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp92:
	b	LBB8_12
LBB8_19:
Ltmp82:
	b	LBB8_21
LBB8_20:
Ltmp102:
LBB8_21:
	mov	x20, x0
	b	LBB8_23
LBB8_22:
Ltmp99:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
LBB8_23:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdrp	Lloh118, Lloh120
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp78-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp78
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp78-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp101-Ltmp78                 ;   Call between Ltmp78 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin2           ;     jumps to Ltmp102
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin2            ;     jumps to Ltmp82
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp98-Ltmp83                  ;   Call between Ltmp83 and Ltmp98
	.uleb128 Ltmp99-Lfunc_begin2            ;     jumps to Ltmp99
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp98-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp89-Ltmp98                  ;   Call between Ltmp98 and Ltmp89
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp92-Ltmp89                  ;   Call between Ltmp89 and Ltmp92
	.uleb128 Ltmp99-Lfunc_begin2            ;     jumps to Ltmp99
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp92-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Lfunc_end2-Ltmp92              ;   Call between Ltmp92 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL53_logos_method$IconMoves$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector
__ZL53_logos_method$IconMoves$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector: ; @"_ZL53_logos_method$IconMoves$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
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
	mov	x20, x0
Lloh154:
	adrp	x8, __ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview@PAGE
Lloh155:
	ldr	x8, [x8, __ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview@PAGEOFF]
	blraaz	x8
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, __ZL14ariScaleHooked@PAGE
	cbz	x0, LBB9_9
; %bb.1:
Ltmp103:
Lloh158:
	adrp	x0, l_.str.130@PAGE
Lloh159:
	add	x0, x0, l_.str.130@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp104:
; %bb.2:
Ltmp105:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp106:
; %bb.3:
	tbz	w0, #0, LBB9_9
; %bb.4:
	ldrb	w8, [x23, __ZL14ariScaleHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_6
; %bb.5:
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp107:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp108:
LBB9_6:
	adrp	x8, __ZL15ariLabelsHooked@PAGE
	ldrb	w8, [x8, __ZL15ariLabelsHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_9
; %bb.7:
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh163:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
Ltmp109:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp110:
; %bb.8:
	mov	x2, x0
Lloh164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh165:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp111:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp112:
LBB9_9:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_16
; %bb.10:
Ltmp113:
Lloh166:
	adrp	x0, l_.str.133@PAGE
Lloh167:
	add	x0, x0, l_.str.133@PAGEOFF
	bl	_rl_getClass
Ltmp114:
; %bb.11:
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp115:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp116:
; %bb.12:
	mov	x21, x0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
Ltmp117:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp118:
; %bb.13:
	mov	x22, x0
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp120:
	bl	_objc_msgSend
Ltmp121:
; %bb.14:
	mov	x2, x0
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp122:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp123:
; %bb.15:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB9_16:
	ldrb	w8, [x23, __ZL14ariScaleHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB9_18
; %bb.17:
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp125:
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp126:
LBB9_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp613
	brk	#0xc471
Ltmp613:
	b	_objc_release
LBB9_19:
Ltmp119:
	mov	x20, x0
	b	LBB9_21
LBB9_20:
Ltmp124:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB9_21:
	mov	x0, x21
	bl	_objc_release
	b	LBB9_23
LBB9_22:
Ltmp127:
	mov	x20, x0
LBB9_23:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh176, Lloh177
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp103-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp116-Ltmp103                ;   Call between Ltmp103 and Ltmp116
	.uleb128 Ltmp127-Lfunc_begin3           ;     jumps to Ltmp127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp118-Ltmp117                ;   Call between Ltmp117 and Ltmp118
	.uleb128 Ltmp119-Lfunc_begin3           ;     jumps to Ltmp119
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp120-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp123-Ltmp120                ;   Call between Ltmp120 and Ltmp123
	.uleb128 Ltmp124-Lfunc_begin3           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp125-Ltmp123                ;   Call between Ltmp123 and Ltmp125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp126-Ltmp125                ;   Call between Ltmp125 and Ltmp126
	.uleb128 Ltmp127-Lfunc_begin3           ;     jumps to Ltmp127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Lfunc_end3-Ltmp126             ;   Call between Ltmp126 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector
__ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector: ; @"_ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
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
Lloh178:
	adrp	x8, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGE
Lloh179:
	ldr	x8, [x8, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGEOFF]
	blraaz	x8
	mov.16b	v8, v0
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB10_3
; %bb.1:
Lloh180:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh181:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp128:
Lloh186:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh187:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	bl	_objc_msgSend
Ltmp129:
; %bb.2:
	eor	w8, w0, #0x1
	ucvtf	d8, w8
	mov	x0, x19
	bl	_objc_release
LBB10_3:
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB10_4:
Ltmp130:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdrp	Lloh180, Lloh182
	.loh AdrpLdr	Lloh180, Lloh181
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp128-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp128
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp130-Lfunc_begin4           ;     jumps to Ltmp130
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp129             ;   Call between Ltmp129 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord
__ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord: ; @"_ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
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
	mov.16b	v8, v0
	mov	x20, x1
	mov	x21, x0
Lloh188:
	adrp	x8, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGE
Lloh189:
	ldr	x22, [x8, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGEOFF]
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB11_3
; %bb.1:
Lloh190:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh191:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp131:
Lloh196:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	bl	_objc_msgSend
Ltmp132:
; %bb.2:
	eor	w8, w0, #0x1
	ucvtf	d0, w8
	b	LBB11_4
LBB11_3:
                                        ; implicit-def: $x19
	mov.16b	v0, v8
LBB11_4:
Ltmp134:
	mov	x0, x21
	mov	x1, x20
	blraaz	x22
Ltmp135:
; %bb.5:
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB11_7
; %bb.6:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp614
	brk	#0xc471
Ltmp614:
	b	_objc_release
LBB11_7:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB11_8:
Ltmp133:
	mov	x20, x0
	b	LBB11_10
LBB11_9:
Ltmp136:
	mov	x20, x0
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB11_11
LBB11_10:
	mov	x0, x19
	bl	_objc_release
LBB11_11:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdrp	Lloh190, Lloh192
	.loh AdrpLdr	Lloh190, Lloh191
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp131-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp131
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.uleb128 Ltmp133-Lfunc_begin5           ;     jumps to Ltmp133
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp136-Lfunc_begin5           ;     jumps to Ltmp136
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp135-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Lfunc_end5-Ltmp135             ;   Call between Ltmp135 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb
__ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb: ; @"_ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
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
	mov	x19, x1
	mov	x21, x0
Lloh198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh199:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp137:
Lloh204:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh205:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	bl	_objc_msgSend
Ltmp138:
; %bb.1:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Lloh206:
	adrp	x8, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGE
Lloh207:
	ldr	x3, [x8, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGEOFF]
	orr	w2, w23, w20
	mov	x0, x21
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp615
	brk	#0xc471
Ltmp615:
	braaz	x3
LBB12_2:
Ltmp139:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpAdrp	Lloh198, Lloh200
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh206, Lloh207
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp137-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp137
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp137-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin6           ;     jumps to Ltmp139
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp138-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp138             ;   Call between Ltmp138 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL24_logosLocalCtor_54a21c86iPPcS0_
lCPI13_0:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI13_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	66                              ; 0x42
	.space	1
	.space	1
	.space	1
	.space	1
lCPI13_2:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL24_logosLocalCtor_54a21c86iPPcS0_:  ; @_ZL24_logosLocalCtor_54a21c86iPPcS0_
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1296
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
Lloh208:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh209:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh210:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp140:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp141:
; %bb.1:
	mov	x19, x0
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp142:
	bl	_objc_msgSend
Ltmp143:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	cbz	w20, LBB13_22
; %bb.3:
Lloh215:
	adrp	x8, l_.str.43@PAGE
Lloh216:
	add	x8, x8, l_.str.43@PAGEOFF
	str	x8, [sp]
Lloh217:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh218:
	add	x0, x0, l__unnamed_cfstring_.42@PAGEOFF
	bl	_rl_log
Lloh219:
	adrp	x0, l_.str@PAGE
Lloh220:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
	bl	_rl_object_getClass
	mov	x19, x0
Lloh221:
	adrp	x8, l_.str.44@PAGE
Lloh222:
	add	x8, x8, l_.str.44@PAGEOFF
Lloh223:
	adrp	x9, l_.str.45@PAGE
Lloh224:
	add	x9, x9, l_.str.45@PAGEOFF
	str	x8, [sp, #1032]
	str	x9, [sp, #1040]
Lloh225:
	adrp	x8, l_.str.46@PAGE
Lloh226:
	add	x8, x8, l_.str.46@PAGEOFF
Lloh227:
	adrp	x9, l_.str.47@PAGE
Lloh228:
	add	x9, x9, l_.str.47@PAGEOFF
	str	x8, [sp, #1048]
	str	x9, [sp, #1056]
Lloh229:
	adrp	x8, l_.str.48@PAGE
Lloh230:
	add	x8, x8, l_.str.48@PAGEOFF
	str	x8, [sp, #1064]
	str	x9, [sp, #1072]
Ltmp145:
Lloh231:
	adrp	x1, l_.str.49@PAGE
Lloh232:
	add	x1, x1, l_.str.49@PAGEOFF
	add	x2, sp, #1032
	mov	x0, x20
	mov	w3, #3                          ; =0x3
	bl	_rl_class_addProperty
Ltmp146:
; %bb.4:
Lloh233:
	adrp	x22, l_.str.51@PAGE
Lloh234:
	add	x22, x22, l_.str.51@PAGEOFF
	str	x22, [sp]
Lloh235:
	adrp	x2, l_.str.50@PAGE
Lloh236:
	add	x2, x2, l_.str.50@PAGEOFF
	add	x0, sp, #8
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp147:
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp148:
; %bb.5:
	str	x22, [sp]
Lloh239:
	adrp	x2, l_.str.54@PAGE
Lloh240:
	add	x2, x2, l_.str.54@PAGEOFF
	add	x0, sp, #8
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp149:
	adrp	x16, __ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView@PAGE
	add	x16, x16, __ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp150:
; %bb.6:
Lloh243:
	adrp	x8, lCPI13_0@PAGE
Lloh244:
	ldr	d0, [x8, lCPI13_0@PAGEOFF]
	str	s0, [sp, #8]
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp151:
	adrp	x16, __ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp152:
; %bb.7:
	mov	w8, #16502                      ; =0x4076
	strh	w8, [sp, #8]
	mov	w8, #58                         ; =0x3a
	strb	w8, [sp, #10]
Lloh247:
	adrp	x8, l_.str.59@PAGE
Lloh248:
	add	x8, x8, l_.str.59@PAGEOFF
	ldp	q0, q1, [x8]
	stur	q0, [sp, #11]
	stur	q1, [sp, #27]
	strb	wzr, [sp, #43]
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh250:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Ltmp153:
	adrp	x16, __ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect@PAGE
	add	x16, x16, __ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp154:
; %bb.8:
Lloh251:
	adrp	x8, lCPI13_1@PAGE
Lloh252:
	ldr	d0, [x8, lCPI13_1@PAGEOFF]
	str	s0, [sp, #8]
	strb	wzr, [sp, #12]
Lloh253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh254:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp155:
	adrp	x16, __ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp156:
; %bb.9:
Lloh255:
	adrp	x8, lCPI13_2@PAGE
Lloh256:
	ldr	d0, [x8, lCPI13_2@PAGEOFF]
	str	s0, [sp, #8]
	mov	w8, #64                         ; =0x40
	strh	w8, [sp, #12]
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp157:
	adrp	x16, __ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_@PAGE
	add	x16, x16, __ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp158:
; %bb.10:
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp159:
Lloh261:
	adrp	x3, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh262:
	add	x3, x3, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	adrp	x16, __ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp160:
; %bb.11:
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh264:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp161:
Lloh265:
	adrp	x3, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh266:
	add	x3, x3, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGE
	add	x16, x16, __ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp162:
; %bb.12:
Ltmp163:
Lloh267:
	adrp	x0, l_.str.71@PAGE
Lloh268:
	add	x0, x0, l_.str.71@PAGEOFF
	bl	_rl_getClass
Ltmp164:
; %bb.13:
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp165:
Lloh271:
	adrp	x3, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGE
Lloh272:
	add	x3, x3, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGEOFF
	adrp	x16, __ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object@PAGE
	add	x16, x16, __ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp166:
; %bb.14:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh274:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp167:
	adrp	x16, _ARIIconViewOptionalHooks@PAGE
	add	x16, x16, _ARIIconViewOptionalHooks@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_objc_msgSend
Ltmp168:
; %bb.15:
Ltmp169:
Lloh275:
	adrp	x0, l_.str.76@PAGE
Lloh276:
	add	x0, x0, l_.str.76@PAGEOFF
	bl	_rl_getClass
Ltmp170:
; %bb.16:
	cbz	x0, LBB13_22
; %bb.17:
Ltmp171:
Lloh277:
	adrp	x0, l_.str.76@PAGE
Lloh278:
	add	x0, x0, l_.str.76@PAGEOFF
	bl	_rl_getClass
Ltmp172:
; %bb.18:
Ltmp173:
	mov	x21, x0
	bl	_rl_object_getClass
Ltmp174:
; %bb.19:
	mov	x19, x0
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp175:
Lloh281:
	adrp	x3, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGE
Lloh282:
	add	x3, x3, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGEOFF
	adrp	x16, __ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView@PAGE
	add	x16, x16, __ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp176:
; %bb.20:
Lloh283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
Ltmp177:
Lloh285:
	adrp	x3, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh286:
	add	x3, x3, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	adrp	x16, __ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView@PAGE
	add	x16, x16, __ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp178:
; %bb.21:
Ltmp179:
Lloh287:
	adrp	x3, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh288:
	add	x3, x3, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGE
	add	x16, x16, __ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp180:
LBB13_22:
	ldur	x8, [x29, #-56]
Lloh289:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh290:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh291:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_24
; %bb.23:
	add	sp, sp, #1296
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #64             ; 16-byte Folded Reload
	retab
LBB13_24:
	bl	___stack_chk_fail
LBB13_25:
Ltmp144:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB13_27
LBB13_26:
Ltmp181:
	mov	x20, x0
LBB13_27:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdrGotLdr	Lloh208, Lloh209, Lloh210
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpAdd	Lloh235, Lloh236
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpAdd	Lloh239, Lloh240
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpAdrp	Lloh243, Lloh245
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpAdrp	Lloh251, Lloh253
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpAdd	Lloh261, Lloh262
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpAdd	Lloh265, Lloh266
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpAdd	Lloh267, Lloh268
	.loh AdrpAdd	Lloh271, Lloh272
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpAdd	Lloh277, Lloh278
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpLdrGotLdr	Lloh289, Lloh290, Lloh291
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp140-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp141-Ltmp140                ;   Call between Ltmp140 and Ltmp141
	.uleb128 Ltmp181-Lfunc_begin7           ;     jumps to Ltmp181
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp142-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp144-Lfunc_begin7           ;     jumps to Ltmp144
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp143-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp145-Ltmp143                ;   Call between Ltmp143 and Ltmp145
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp145-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp180-Ltmp145                ;   Call between Ltmp145 and Ltmp180
	.uleb128 Ltmp181-Lfunc_begin7           ;     jumps to Ltmp181
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Lfunc_end7-Ltmp180             ;   Call between Ltmp180 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector
__ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector: ; @"_ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception8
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
	sub	sp, sp, #768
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
	mov	x21, x0
Lloh292:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh293:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh297:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp182:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.1:
	mov	x20, x0
	cbz	x0, LBB14_3
; %bb.2:
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
Ltmp185:
	sub	x8, x29, #224
	mov	x0, x20
	bl	_objc_msgSend
Ltmp186:
	b	LBB14_4
LBB14_3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x29, #-128]
	stp	q0, q0, [x29, #-160]
	stp	q0, q0, [x29, #-192]
	stp	q0, q0, [x29, #-224]
LBB14_4:
	mov	x0, x20
	bl	_objc_release
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp188:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp189:
; %bb.5:
	mov	x20, x0
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh303:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp191:
Lloh304:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
Ltmp192:
; %bb.6:
	mov	x23, x0
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh307:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp194:
Lloh308:
	adrp	x2, l__unnamed_cfstring_.124@PAGE
Lloh309:
	add	x2, x2, l__unnamed_cfstring_.124@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp195:
; %bb.7:
Ltmp197:
	mov	x24, x0
Lloh310:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh311:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp198:
; %bb.8:
	tbnz	w0, #0, LBB14_11
; %bb.9:
Ltmp199:
Lloh312:
	adrp	x2, l__unnamed_cfstring_.102@PAGE
Lloh313:
	add	x2, x2, l__unnamed_cfstring_.102@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp200:
; %bb.10:
	tbz	w0, #0, LBB14_21
LBB14_11:
	mov	w25, #1                         ; =0x1
LBB14_12:
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
Ltmp213:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp214:
; %bb.13:
Ltmp215:
	mov	x26, x0
Lloh316:
	adrp	x0, l_.str.152@PAGE
Lloh317:
	add	x0, x0, l_.str.152@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp216:
; %bb.14:
Ltmp217:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp218:
; %bb.15:
	mov	x27, x0
	mov	x0, x26
	bl	_objc_release
	tbz	w27, #0, LBB14_18
; %bb.16:
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp232:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp233:
; %bb.17:
	mov	x23, x0
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp234:
Lloh322:
	adrp	x2, l__unnamed_cfstring_.155@PAGE
Lloh323:
	add	x2, x2, l__unnamed_cfstring_.155@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp235:
	b	LBB14_33
LBB14_18:
	tbz	w23, #0, LBB14_27
LBB14_19:
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh325:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp227:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp228:
; %bb.20:
	mov	x23, x0
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp229:
Lloh328:
	adrp	x2, l__unnamed_cfstring_.92@PAGE
Lloh329:
	add	x2, x2, l__unnamed_cfstring_.92@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp230:
	b	LBB14_33
LBB14_21:
Ltmp201:
Lloh330:
	adrp	x2, l__unnamed_cfstring_.144@PAGE
Lloh331:
	add	x2, x2, l__unnamed_cfstring_.144@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
Ltmp202:
; %bb.22:
	mov	x25, x0
	orr	w8, w0, w23
	tbnz	w8, #0, LBB14_12
; %bb.23:
	cbz	w24, LBB14_42
; %bb.24:
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp203:
Lloh334:
	adrp	x2, l__unnamed_cfstring_.147@PAGE
Lloh335:
	add	x2, x2, l__unnamed_cfstring_.147@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp204:
; %bb.25:
	tbz	w0, #0, LBB14_42
; %bb.26:
	mov	w25, #0                         ; =0x0
	b	LBB14_12
LBB14_27:
	cbz	w24, LBB14_30
; %bb.28:
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp220:
Lloh338:
	adrp	x2, l__unnamed_cfstring_.147@PAGE
Lloh339:
	add	x2, x2, l__unnamed_cfstring_.147@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp221:
; %bb.29:
	cbnz	w0, LBB14_19
LBB14_30:
	fmov	d8, #1.00000000
	cbz	w25, LBB14_34
; %bb.31:
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp222:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp223:
; %bb.32:
	mov	x23, x0
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp224:
Lloh344:
	adrp	x2, l__unnamed_cfstring_.105@PAGE
Lloh345:
	add	x2, x2, l__unnamed_cfstring_.105@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp225:
LBB14_33:
	fcvt	d8, s0
	mov	x0, x23
	bl	_objc_release
LBB14_34:
	ldur	d0, [x29, #-224]
	fcmp	d0, d8
	b.ne	LBB14_36
; %bb.35:
	ldur	d0, [x29, #-184]
	fcmp	d0, d8
	b.eq	LBB14_41
LBB14_36:
Ltmp237:
	mov	x8, sp
	fmov	d2, #1.00000000
	mov.16b	v0, v8
	mov.16b	v1, v8
	bl	_CATransform3DMakeScale
Ltmp238:
; %bb.37:
	ldp	q0, q1, [sp, #64]
	stp	q0, q1, [sp, #192]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #224]
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #128]
	ldp	q0, q1, [sp, #32]
	stp	q0, q1, [sp, #160]
Ltmp239:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp240:
; %bb.38:
	mov	x22, x0
	ldp	q0, q1, [sp, #192]
	stp	q0, q1, [sp, #320]
	ldp	q0, q1, [sp, #224]
	stp	q0, q1, [sp, #352]
	ldp	q0, q1, [sp, #128]
	stp	q0, q1, [sp, #256]
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #288]
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
Ltmp241:
	add	x2, sp, #256
	bl	_objc_msgSend
Ltmp242:
; %bb.39:
	mov	x0, x22
	bl	_objc_release
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
Ltmp244:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp245:
; %bb.40:
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Ltmp246:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp247:
LBB14_41:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	add	sp, sp, #768
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB14_42:
	ldur	d1, [x29, #-224]
	fmov	d0, #1.00000000
	fcmp	d1, d0
	b.ne	LBB14_44
; %bb.43:
	ldur	d1, [x29, #-184]
	fcmp	d1, d0
	b.eq	LBB14_41
LBB14_44:
Ltmp205:
	add	x8, sp, #384
	fmov	d1, #1.00000000
	fmov	d2, #1.00000000
	bl	_CATransform3DMakeScale
Ltmp206:
; %bb.45:
	ldp	q0, q1, [sp, #448]
	stp	q0, q1, [sp, #576]
	ldp	q0, q1, [sp, #480]
	stp	q0, q1, [sp, #608]
	ldp	q0, q1, [sp, #384]
	stp	q0, q1, [sp, #512]
	ldp	q0, q1, [sp, #416]
	stp	q0, q1, [sp, #544]
Ltmp207:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp208:
; %bb.46:
	mov	x22, x0
	ldp	q0, q1, [sp, #576]
	stp	q0, q1, [sp, #320]
	ldp	q0, q1, [sp, #608]
	stp	q0, q1, [sp, #352]
	ldp	q0, q1, [sp, #512]
	stp	q0, q1, [sp, #256]
	ldp	q0, q1, [sp, #544]
	stp	q0, q1, [sp, #288]
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
Ltmp210:
	add	x2, sp, #256
	bl	_objc_msgSend
Ltmp211:
; %bb.47:
	mov	x0, x22
	bl	_objc_release
	b	LBB14_41
LBB14_48:
Ltmp212:
	b	LBB14_52
LBB14_49:
Ltmp226:
	b	LBB14_54
LBB14_50:
Ltmp231:
	b	LBB14_54
LBB14_51:
Ltmp243:
LBB14_52:
	mov	x21, x0
	mov	x0, x22
	b	LBB14_62
LBB14_53:
Ltmp236:
LBB14_54:
	mov	x21, x0
	mov	x0, x23
	b	LBB14_62
LBB14_55:
Ltmp187:
	b	LBB14_65
LBB14_56:
Ltmp196:
	b	LBB14_65
LBB14_57:
Ltmp193:
	b	LBB14_65
LBB14_58:
Ltmp190:
	b	LBB14_60
LBB14_59:
Ltmp184:
LBB14_60:
	mov	x21, x0
	b	LBB14_67
LBB14_61:
Ltmp219:
	mov	x21, x0
	mov	x0, x26
LBB14_62:
	bl	_objc_release
	b	LBB14_66
LBB14_63:
Ltmp209:
	b	LBB14_65
LBB14_64:
Ltmp248:
LBB14_65:
	mov	x21, x0
LBB14_66:
	mov	x0, x20
	bl	_objc_release
LBB14_67:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdrp	Lloh292, Lloh294
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh352, Lloh353
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp182-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp182
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp183-Ltmp182                ;   Call between Ltmp182 and Ltmp183
	.uleb128 Ltmp184-Lfunc_begin8           ;     jumps to Ltmp184
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp185-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp186-Ltmp185                ;   Call between Ltmp185 and Ltmp186
	.uleb128 Ltmp187-Lfunc_begin8           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp186-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp188-Ltmp186                ;   Call between Ltmp186 and Ltmp188
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp188-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp189-Ltmp188                ;   Call between Ltmp188 and Ltmp189
	.uleb128 Ltmp190-Lfunc_begin8           ;     jumps to Ltmp190
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp191-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp192-Ltmp191                ;   Call between Ltmp191 and Ltmp192
	.uleb128 Ltmp193-Lfunc_begin8           ;     jumps to Ltmp193
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.uleb128 Ltmp196-Lfunc_begin8           ;     jumps to Ltmp196
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp200-Ltmp197                ;   Call between Ltmp197 and Ltmp200
	.uleb128 Ltmp209-Lfunc_begin8           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp214-Ltmp213                ;   Call between Ltmp213 and Ltmp214
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp215-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp218-Ltmp215                ;   Call between Ltmp215 and Ltmp218
	.uleb128 Ltmp219-Lfunc_begin8           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp232-Ltmp218                ;   Call between Ltmp218 and Ltmp232
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp232-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp233-Ltmp232                ;   Call between Ltmp232 and Ltmp233
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp234-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Ltmp235-Ltmp234                ;   Call between Ltmp234 and Ltmp235
	.uleb128 Ltmp236-Lfunc_begin8           ;     jumps to Ltmp236
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp227-Lfunc_begin8           ; >> Call Site 14 <<
	.uleb128 Ltmp228-Ltmp227                ;   Call between Ltmp227 and Ltmp228
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp229-Lfunc_begin8           ; >> Call Site 15 <<
	.uleb128 Ltmp230-Ltmp229                ;   Call between Ltmp229 and Ltmp230
	.uleb128 Ltmp231-Lfunc_begin8           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin8           ; >> Call Site 16 <<
	.uleb128 Ltmp204-Ltmp201                ;   Call between Ltmp201 and Ltmp204
	.uleb128 Ltmp209-Lfunc_begin8           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin8           ; >> Call Site 17 <<
	.uleb128 Ltmp223-Ltmp220                ;   Call between Ltmp220 and Ltmp223
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin8           ; >> Call Site 18 <<
	.uleb128 Ltmp225-Ltmp224                ;   Call between Ltmp224 and Ltmp225
	.uleb128 Ltmp226-Lfunc_begin8           ;     jumps to Ltmp226
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp225-Lfunc_begin8           ; >> Call Site 19 <<
	.uleb128 Ltmp237-Ltmp225                ;   Call between Ltmp225 and Ltmp237
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin8           ; >> Call Site 20 <<
	.uleb128 Ltmp240-Ltmp237                ;   Call between Ltmp237 and Ltmp240
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin8           ; >> Call Site 21 <<
	.uleb128 Ltmp242-Ltmp241                ;   Call between Ltmp241 and Ltmp242
	.uleb128 Ltmp243-Lfunc_begin8           ;     jumps to Ltmp243
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp242-Lfunc_begin8           ; >> Call Site 22 <<
	.uleb128 Ltmp244-Ltmp242                ;   Call between Ltmp242 and Ltmp244
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin8           ; >> Call Site 23 <<
	.uleb128 Ltmp247-Ltmp244                ;   Call between Ltmp244 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin8           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin8           ; >> Call Site 24 <<
	.uleb128 Ltmp205-Ltmp247                ;   Call between Ltmp247 and Ltmp205
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp205-Lfunc_begin8           ; >> Call Site 25 <<
	.uleb128 Ltmp208-Ltmp205                ;   Call between Ltmp205 and Ltmp208
	.uleb128 Ltmp209-Lfunc_begin8           ;     jumps to Ltmp209
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin8           ; >> Call Site 26 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.uleb128 Ltmp212-Lfunc_begin8           ;     jumps to Ltmp212
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin8           ; >> Call Site 27 <<
	.uleb128 Lfunc_end8-Ltmp211             ;   Call between Ltmp211 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect
__ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect: ; @"_ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect"
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	d13, d12, [sp, #128]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #144]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	mov	x19, x0
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh355:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
Ltmp249:
	bl	_objc_msgSend
Ltmp250:
; %bb.1:
	mov.16b	v12, v0
	mov	x0, x21
	bl	_objc_release
	fcmp	d12, #0.0
	b.le	LBB15_10
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB15_5
; %bb.3:
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
Ltmp252:
	mov	x8, sp
	mov	x0, x21
	bl	_objc_msgSend
Ltmp253:
; %bb.4:
	ldr	d0, [sp]
	fcvt	s0, d0
	fcvt	d12, s0
	b	LBB15_6
LBB15_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	movi.2d	v12, #0000000000000000
	stp	q0, q0, [sp]
LBB15_6:
	mov	x0, x21
	bl	_objc_release
	fmul	d0, d9, d9
	fmul	d0, d0, d12
	fsqrt	d0, d0
	fsub	d0, d9, d0
	fmov	d1, #0.50000000
	fmul	d4, d0, d1
	fmul	d0, d8, d8
	fmul	d0, d0, d12
	fsqrt	d0, d0
	fsub	d0, d8, d0
	fmul	d5, d0, d1
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_CGRectInset
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh360:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGE
Lloh361:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.160@PAGEOFF]
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v4, v0
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	mov	x0, x21
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh367:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
Ltmp255:
	bl	_objc_msgSend
Ltmp256:
; %bb.7:
Ltmp257:
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp258:
; %bb.8:
	mov	x20, x0
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp260:
	mov	x2, x22
	bl	_objc_msgSend
Ltmp261:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB15_10:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #144]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB15_11:
Ltmp254:
	b	LBB15_15
LBB15_12:
Ltmp262:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB15_16
LBB15_13:
Ltmp259:
	b	LBB15_15
LBB15_14:
Ltmp251:
LBB15_15:
	mov	x19, x0
LBB15_16:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdrp	Lloh360, Lloh362
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh368, Lloh369
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp249-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp249
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin9           ;     jumps to Ltmp251
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp250-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp252-Ltmp250                ;   Call between Ltmp250 and Ltmp252
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp254-Lfunc_begin9           ;     jumps to Ltmp254
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp255-Ltmp253                ;   Call between Ltmp253 and Ltmp255
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp259-Lfunc_begin9           ;     jumps to Ltmp259
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp260-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.uleb128 Ltmp262-Lfunc_begin9           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Lfunc_end9-Ltmp261             ;   Call between Ltmp261 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ; -- Begin function _ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb
lCPI16_0:
	.long	0x3ecccccd                      ; float 0.400000006
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb: ; @"_ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb"
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception10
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
	mov	x21, x2
	mov	x20, x0
Lloh370:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh371:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp263:
Lloh376:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh377:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Ltmp264:
; %bb.1:
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
Lloh378:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh379:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh381:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp266:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp267:
; %bb.2:
	tbz	w0, #0, LBB16_5
; %bb.3:
Ltmp268:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp269:
; %bb.4:
	mov	x23, x0
	bl	_objc_release
	cbnz	x23, LBB16_8
LBB16_5:
Ltmp271:
Lloh382:
	adrp	x0, l_.str.152@PAGE
Lloh383:
	add	x0, x0, l_.str.152@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp272:
; %bb.6:
Ltmp273:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp274:
; %bb.7:
	tbz	w0, #0, LBB16_9
LBB16_8:
	mov	w0, #1                          ; =0x1
	b	LBB16_11
LBB16_9:
Ltmp275:
Lloh384:
	adrp	x0, l_.str.171@PAGE
Lloh385:
	add	x0, x0, l_.str.171@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp276:
; %bb.10:
Ltmp277:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp278:
LBB16_11:
	eor	w8, w21, #0x1
	and	w8, w22, w8
	cmp	w8, #1
	b.ne	LBB16_16
; %bb.12:
	tbz	w0, #0, LBB16_16
; %bb.13:
Lloh386:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh387:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp279:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp280:
; %bb.14:
	mov	x21, x0
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp281:
Lloh390:
	adrp	x2, l__unnamed_cfstring_.144@PAGE
Lloh391:
	add	x2, x2, l__unnamed_cfstring_.144@PAGEOFF
	bl	_objc_msgSend
Ltmp282:
; %bb.15:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB16_22
LBB16_16:
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh393:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp323:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp324:
; %bb.17:
	mov	x22, x0
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp325:
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Ltmp326:
; %bb.18:
	mov	x0, x22
	bl	_objc_release
Ltmp328:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp329:
; %bb.19:
	mov	x21, x0
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.177@PAGE
Lloh397:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.177@PAGEOFF]
Ltmp331:
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Ltmp332:
; %bb.20:
	mov	x0, x21
	bl	_objc_release
LBB16_21:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp616
	brk	#0xc471
Ltmp616:
	b	_objc_release
LBB16_22:
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh399:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp284:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp285:
; %bb.23:
	mov	x22, x0
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
Ltmp286:
	bl	_objc_msgSend
Ltmp287:
; %bb.24:
	mov.16b	v8, v0
	mov	x0, x22
	bl	_objc_release
	fcmp	d8, #0.0
	b.gt	LBB16_21
; %bb.25:
Ltmp289:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.26:
	mov	x22, x0
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh403:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp291:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp292:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
Ltmp294:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp295:
; %bb.28:
	mov	x22, x0
Lloh404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp296:
Lloh406:
	adrp	x8, lCPI16_0@PAGE
Lloh407:
	ldr	s0, [x8, lCPI16_0@PAGEOFF]
	bl	_objc_msgSend
Ltmp297:
; %bb.29:
	mov	x0, x22
	bl	_objc_release
Ltmp299:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp300:
; %bb.30:
	mov	x22, x0
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.177@PAGE
Lloh409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.177@PAGEOFF]
Ltmp301:
	fmov	d0, #5.00000000
	bl	_objc_msgSend
Ltmp302:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
Lloh410:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.178@PAGE
Lloh411:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.178@PAGEOFF]
Lloh412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh413:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp304:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp305:
; %bb.32:
	mov	x22, x0
	bl	_objc_retainAutorelease
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh415:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Ltmp306:
	bl	_objc_msgSend
Ltmp307:
; %bb.33:
Ltmp308:
	mov	x24, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp309:
; %bb.34:
	mov	x23, x0
Lloh416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh417:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
Ltmp311:
	mov	x2, x24
	bl	_objc_msgSend
Ltmp312:
; %bb.35:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Ltmp314:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp315:
; %bb.36:
	mov	x21, x0
Lloh418:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh419:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
Ltmp316:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp317:
; %bb.37:
	mov	x0, x21
	bl	_objc_release
Lloh420:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh421:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
Ltmp319:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp320:
; %bb.38:
Lloh422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Ltmp321:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp322:
	b	LBB16_21
LBB16_39:
Ltmp318:
	b	LBB16_48
LBB16_40:
Ltmp313:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB16_51
LBB16_41:
Ltmp303:
	b	LBB16_50
LBB16_42:
Ltmp298:
	b	LBB16_50
LBB16_43:
Ltmp293:
	b	LBB16_50
LBB16_44:
Ltmp310:
	b	LBB16_50
LBB16_45:
Ltmp288:
	b	LBB16_50
LBB16_46:
Ltmp283:
	b	LBB16_48
LBB16_47:
Ltmp333:
LBB16_48:
	mov	x20, x0
	mov	x0, x21
	b	LBB16_52
LBB16_49:
Ltmp327:
LBB16_50:
	mov	x20, x0
LBB16_51:
	mov	x0, x22
LBB16_52:
	bl	_objc_release
	b	LBB16_57
LBB16_53:
Ltmp265:
	b	LBB16_56
LBB16_54:
Ltmp270:
	b	LBB16_56
LBB16_55:
Ltmp330:
LBB16_56:
	mov	x20, x0
LBB16_57:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdrp	Lloh370, Lloh372
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh404, Lloh406
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpAdrp	Lloh410, Lloh412
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpLdr	Lloh416, Lloh417
	.loh AdrpLdr	Lloh418, Lloh419
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpLdr	Lloh422, Lloh423
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp263-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp263
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp264-Ltmp263                ;   Call between Ltmp263 and Ltmp264
	.uleb128 Ltmp265-Lfunc_begin10          ;     jumps to Ltmp265
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp264-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp266-Ltmp264                ;   Call between Ltmp264 and Ltmp266
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp269-Ltmp266                ;   Call between Ltmp266 and Ltmp269
	.uleb128 Ltmp270-Lfunc_begin10          ;     jumps to Ltmp270
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp271-Ltmp269                ;   Call between Ltmp269 and Ltmp271
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp271-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp280-Ltmp271                ;   Call between Ltmp271 and Ltmp280
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp283-Lfunc_begin10          ;     jumps to Ltmp283
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp282-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp323-Ltmp282                ;   Call between Ltmp282 and Ltmp323
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp324-Ltmp323                ;   Call between Ltmp323 and Ltmp324
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp325-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp326-Ltmp325                ;   Call between Ltmp325 and Ltmp326
	.uleb128 Ltmp327-Lfunc_begin10          ;     jumps to Ltmp327
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp328-Ltmp326                ;   Call between Ltmp326 and Ltmp328
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp328-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp329-Ltmp328                ;   Call between Ltmp328 and Ltmp329
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.uleb128 Ltmp333-Lfunc_begin10          ;     jumps to Ltmp333
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp332-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp284-Ltmp332                ;   Call between Ltmp332 and Ltmp284
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp284-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp285-Ltmp284                ;   Call between Ltmp284 and Ltmp285
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp288-Lfunc_begin10          ;     jumps to Ltmp288
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp287-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp289-Ltmp287                ;   Call between Ltmp287 and Ltmp289
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Ltmp290-Ltmp289                ;   Call between Ltmp289 and Ltmp290
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp291-Lfunc_begin10          ; >> Call Site 19 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp293-Lfunc_begin10          ;     jumps to Ltmp293
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp292-Lfunc_begin10          ; >> Call Site 20 <<
	.uleb128 Ltmp294-Ltmp292                ;   Call between Ltmp292 and Ltmp294
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin10          ; >> Call Site 21 <<
	.uleb128 Ltmp295-Ltmp294                ;   Call between Ltmp294 and Ltmp295
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp296-Lfunc_begin10          ; >> Call Site 22 <<
	.uleb128 Ltmp297-Ltmp296                ;   Call between Ltmp296 and Ltmp297
	.uleb128 Ltmp298-Lfunc_begin10          ;     jumps to Ltmp298
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin10          ; >> Call Site 23 <<
	.uleb128 Ltmp299-Ltmp297                ;   Call between Ltmp297 and Ltmp299
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp299-Lfunc_begin10          ; >> Call Site 24 <<
	.uleb128 Ltmp300-Ltmp299                ;   Call between Ltmp299 and Ltmp300
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp301-Lfunc_begin10          ; >> Call Site 25 <<
	.uleb128 Ltmp302-Ltmp301                ;   Call between Ltmp301 and Ltmp302
	.uleb128 Ltmp303-Lfunc_begin10          ;     jumps to Ltmp303
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp302-Lfunc_begin10          ; >> Call Site 26 <<
	.uleb128 Ltmp304-Ltmp302                ;   Call between Ltmp302 and Ltmp304
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp304-Lfunc_begin10          ; >> Call Site 27 <<
	.uleb128 Ltmp305-Ltmp304                ;   Call between Ltmp304 and Ltmp305
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin10          ; >> Call Site 28 <<
	.uleb128 Ltmp306-Ltmp305                ;   Call between Ltmp305 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin10          ; >> Call Site 29 <<
	.uleb128 Ltmp309-Ltmp306                ;   Call between Ltmp306 and Ltmp309
	.uleb128 Ltmp310-Lfunc_begin10          ;     jumps to Ltmp310
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp311-Lfunc_begin10          ; >> Call Site 30 <<
	.uleb128 Ltmp312-Ltmp311                ;   Call between Ltmp311 and Ltmp312
	.uleb128 Ltmp313-Lfunc_begin10          ;     jumps to Ltmp313
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp312-Lfunc_begin10          ; >> Call Site 31 <<
	.uleb128 Ltmp314-Ltmp312                ;   Call between Ltmp312 and Ltmp314
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin10          ; >> Call Site 32 <<
	.uleb128 Ltmp315-Ltmp314                ;   Call between Ltmp314 and Ltmp315
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp316-Lfunc_begin10          ; >> Call Site 33 <<
	.uleb128 Ltmp317-Ltmp316                ;   Call between Ltmp316 and Ltmp317
	.uleb128 Ltmp318-Lfunc_begin10          ;     jumps to Ltmp318
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp317-Lfunc_begin10          ; >> Call Site 34 <<
	.uleb128 Ltmp319-Ltmp317                ;   Call between Ltmp317 and Ltmp319
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp319-Lfunc_begin10          ; >> Call Site 35 <<
	.uleb128 Ltmp322-Ltmp319                ;   Call between Ltmp319 and Ltmp322
	.uleb128 Ltmp330-Lfunc_begin10          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp322-Lfunc_begin10          ; >> Call Site 36 <<
	.uleb128 Lfunc_end10-Ltmp322            ;   Call between Ltmp322 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_
__ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_: ; @"_ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_"
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception11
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
	mov	x20, x3
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp334:
Lloh424:
	adrp	x0, l_.str.187@PAGE
Lloh425:
	add	x0, x0, l_.str.187@PAGEOFF
	bl	_rl_getClass
Ltmp335:
; %bb.1:
Ltmp336:
	bl	_objc_alloc_init
Ltmp337:
; %bb.2:
	mov	x21, x0
Lloh426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh427:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp339:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp340:
; %bb.3:
Lloh428:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh429:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp341:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp342:
; %bb.4:
Lloh430:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.192@PAGE
Lloh431:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.192@PAGEOFF]
Lloh432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh433:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp344:
Lloh434:
	adrp	x2, l__unnamed_cfstring_.195@PAGE
Lloh435:
	add	x2, x2, l__unnamed_cfstring_.195@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp345:
; %bb.5:
	mov	x23, x0
Lloh436:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.178@PAGE
Lloh437:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.178@PAGEOFF]
Lloh438:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh439:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp347:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp348:
; %bb.6:
	mov	x24, x0
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
Ltmp350:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp351:
; %bb.7:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Ltmp353:
	mov	x0, x22
	bl	_rl_UIImagePNGRepresentation
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.8:
Ltmp356:
	mov	x23, x0
Lloh442:
	adrp	x0, l_.str.202@PAGE
Lloh443:
	add	x0, x0, l_.str.202@PAGEOFF
	bl	_rl_getClass
Ltmp357:
; %bb.9:
Ltmp358:
	bl	_objc_alloc
Ltmp359:
; %bb.10:
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.204@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.204@PAGEOFF]
Ltmp360:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp361:
; %bb.11:
	mov	x24, x0
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh447:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp363:
	mov	x0, x21
	mov	x2, x24
	bl	_objc_msgSend
Ltmp364:
; %bb.12:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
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
	tbz	x16, #62, Ltmp617
	brk	#0xc471
Ltmp617:
	b	_objc_autoreleaseReturnValue
LBB17_13:
Ltmp365:
	mov	x1, x24
	mov	x24, x0
	mov	x0, x1
	bl	_objc_release
	b	LBB17_23
LBB17_14:
Ltmp355:
	mov	x24, x0
	b	LBB17_24
LBB17_15:
Ltmp352:
	mov	x1, x24
	mov	x24, x0
	mov	x0, x1
	bl	_objc_release
	b	LBB17_17
LBB17_16:
Ltmp349:
	mov	x24, x0
LBB17_17:
	mov	x22, x23
	b	LBB17_24
LBB17_18:
Ltmp346:
	b	LBB17_20
LBB17_19:
Ltmp343:
LBB17_20:
	mov	x24, x0
	b	LBB17_25
LBB17_21:
Ltmp338:
	mov	x24, x0
	b	LBB17_26
LBB17_22:
Ltmp362:
	mov	x24, x0
LBB17_23:
	mov	x0, x23
	bl	_objc_release
LBB17_24:
	mov	x0, x22
	bl	_objc_release
LBB17_25:
	mov	x0, x21
	bl	_objc_release
LBB17_26:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh424, Lloh425
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpLdr	Lloh428, Lloh429
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpAdrp	Lloh430, Lloh432
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpAdrp	Lloh436, Lloh438
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpAdd	Lloh442, Lloh443
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh446, Lloh447
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp334-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp334
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp334-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp337-Ltmp334                ;   Call between Ltmp334 and Ltmp337
	.uleb128 Ltmp338-Lfunc_begin11          ;     jumps to Ltmp338
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp342-Ltmp339                ;   Call between Ltmp339 and Ltmp342
	.uleb128 Ltmp343-Lfunc_begin11          ;     jumps to Ltmp343
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp344-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp345-Ltmp344                ;   Call between Ltmp344 and Ltmp345
	.uleb128 Ltmp346-Lfunc_begin11          ;     jumps to Ltmp346
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp347-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp348-Ltmp347                ;   Call between Ltmp347 and Ltmp348
	.uleb128 Ltmp349-Lfunc_begin11          ;     jumps to Ltmp349
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp350-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.uleb128 Ltmp352-Lfunc_begin11          ;     jumps to Ltmp352
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp353-Ltmp351                ;   Call between Ltmp351 and Ltmp353
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp353-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp354-Ltmp353                ;   Call between Ltmp353 and Ltmp354
	.uleb128 Ltmp355-Lfunc_begin11          ;     jumps to Ltmp355
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp356-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp361-Ltmp356                ;   Call between Ltmp356 and Ltmp361
	.uleb128 Ltmp362-Lfunc_begin11          ;     jumps to Ltmp362
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp365-Lfunc_begin11          ;     jumps to Ltmp365
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp364-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Lfunc_end11-Ltmp364            ;   Call between Ltmp364 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector
__ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector: ; @"_ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector"
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception12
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
	mov	x23, x1
	mov	x20, x0
Lloh448:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh449:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh451:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh453:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp366:
Lloh454:
	adrp	x2, l__unnamed_cfstring_.209@PAGE
Lloh455:
	add	x2, x2, l__unnamed_cfstring_.209@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp367:
; %bb.1:
	tbz	w0, #0, LBB18_3
; %bb.2:
	mov	x0, x19
	bl	_objc_release
	b	LBB18_5
LBB18_3:
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp368:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp369:
; %bb.4:
	mov	x24, x0
	mov	x0, x19
	bl	_objc_release
	tbz	w24, #0, LBB18_6
LBB18_5:
Lloh458:
	adrp	x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh459:
	ldr	x8, [x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB18_46
LBB18_6:
Lloh460:
	adrp	x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh461:
	ldr	x8, [x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh463:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Ltmp371:
	bl	_objc_msgSend
Ltmp372:
; %bb.7:
	mov	x19, x0
	mov	x0, x23
	bl	_objc_release
Lloh464:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh465:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp374:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp375:
; %bb.8:
	mov	x25, x0
Lloh466:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh467:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp376:
Lloh468:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh469:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp377:
; %bb.9:
	tbnz	w0, #0, LBB18_14
; %bb.10:
Ltmp378:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp379:
; %bb.11:
	mov	x26, x0
Lloh470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh471:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp381:
Lloh472:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh473:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
Ltmp382:
; %bb.12:
	cbz	w0, LBB18_36
; %bb.13:
	mov	x0, x26
	bl	_objc_release
LBB18_14:
	mov	x0, x25
	bl	_objc_release
LBB18_15:
	cbnz	x19, LBB18_18
; %bb.16:
Lloh474:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGE
Lloh475:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGEOFF]
Ltmp389:
	bl	_objc_opt_new
Ltmp390:
; %bb.17:
	mov	x19, x0
LBB18_18:
Ltmp391:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp392:
; %bb.19:
Ltmp393:
	mov	x25, x0
Lloh476:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh477:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp394:
; %bb.20:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
	cbz	w24, LBB18_32
; %bb.21:
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh479:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp411:
Lloh480:
	adrp	x2, l__unnamed_cfstring_.215@PAGE
Lloh481:
	add	x2, x2, l__unnamed_cfstring_.215@PAGEOFF
Lloh482:
	adrp	x3, l__unnamed_cfstring_.218@PAGE
Lloh483:
	add	x3, x3, l__unnamed_cfstring_.218@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp412:
; %bb.22:
	mov	x25, x0
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh485:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Ltmp413:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp414:
; %bb.23:
	mov	x0, x25
	bl	_objc_release
Ltmp416:
Lloh486:
	adrp	x2, l__unnamed_cfstring_.223@PAGE
Lloh487:
	add	x2, x2, l__unnamed_cfstring_.223@PAGEOFF
Lloh488:
	adrp	x3, l__unnamed_cfstring_.226@PAGE
Lloh489:
	add	x3, x3, l__unnamed_cfstring_.226@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp417:
; %bb.24:
Ltmp418:
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp419:
; %bb.25:
	mov	x0, x25
	bl	_objc_release
Ltmp421:
Lloh490:
	adrp	x2, l__unnamed_cfstring_.229@PAGE
Lloh491:
	add	x2, x2, l__unnamed_cfstring_.229@PAGEOFF
Lloh492:
	adrp	x3, l__unnamed_cfstring_.232@PAGE
Lloh493:
	add	x3, x3, l__unnamed_cfstring_.232@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp422:
; %bb.26:
Ltmp423:
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp424:
; %bb.27:
	mov	x0, x25
	bl	_objc_release
Lloh494:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh495:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp426:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp427:
; %bb.28:
Ltmp428:
	mov	x22, x0
Lloh496:
	adrp	x2, l__unnamed_cfstring_.235@PAGE
Lloh497:
	add	x2, x2, l__unnamed_cfstring_.235@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp429:
; %bb.29:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	w21, LBB18_45
; %bb.30:
Ltmp431:
Lloh498:
	adrp	x2, l__unnamed_cfstring_.238@PAGE
Lloh499:
	add	x2, x2, l__unnamed_cfstring_.238@PAGEOFF
Lloh500:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh501:
	add	x3, x3, l__unnamed_cfstring_.241@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp432:
; %bb.31:
Ltmp434:
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
Ltmp435:
	b	LBB18_44
LBB18_32:
Ltmp396:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp397:
; %bb.33:
	mov	x21, x0
Lloh502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh503:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp398:
Lloh504:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh505:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
Ltmp399:
; %bb.34:
	cbz	w0, LBB18_39
; %bb.35:
	mov	x0, x21
	bl	_objc_release
	b	LBB18_42
LBB18_36:
Ltmp383:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp384:
; %bb.37:
Ltmp386:
	mov	x28, x0
Lloh506:
	adrp	x2, l__unnamed_cfstring_.102@PAGE
Lloh507:
	add	x2, x2, l__unnamed_cfstring_.102@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
Ltmp387:
; %bb.38:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	tbnz	w27, #0, LBB18_15
	b	LBB18_45
LBB18_39:
Ltmp400:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp401:
; %bb.40:
Ltmp403:
	mov	x23, x0
Lloh508:
	adrp	x2, l__unnamed_cfstring_.102@PAGE
Lloh509:
	add	x2, x2, l__unnamed_cfstring_.102@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
Ltmp404:
; %bb.41:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB18_45
LBB18_42:
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp406:
Lloh512:
	adrp	x2, l__unnamed_cfstring_.244@PAGE
Lloh513:
	add	x2, x2, l__unnamed_cfstring_.244@PAGEOFF
Lloh514:
	adrp	x3, l__unnamed_cfstring_.247@PAGE
Lloh515:
	add	x3, x3, l__unnamed_cfstring_.247@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp407:
; %bb.43:
	mov	x21, x0
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh517:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Ltmp408:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp409:
LBB18_44:
	mov	x0, x21
	bl	_objc_release
LBB18_45:
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	bl	_objc_release
LBB18_46:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp618
	brk	#0xc471
Ltmp618:
	b	_objc_autoreleaseReturnValue
LBB18_47:
Ltmp436:
	b	LBB18_56
LBB18_48:
Ltmp405:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB18_57
LBB18_49:
Ltmp388:
	mov	x20, x0
	mov	x0, x28
	bl	_objc_release
	b	LBB18_59
LBB18_50:
Ltmp410:
	b	LBB18_56
LBB18_51:
Ltmp430:
	mov	x20, x0
	mov	x0, x22
	b	LBB18_65
LBB18_52:
Ltmp425:
	b	LBB18_63
LBB18_53:
Ltmp420:
	b	LBB18_63
LBB18_54:
Ltmp415:
	b	LBB18_63
LBB18_55:
Ltmp402:
LBB18_56:
	mov	x20, x0
LBB18_57:
	mov	x0, x21
	b	LBB18_65
LBB18_58:
Ltmp385:
	mov	x20, x0
LBB18_59:
	mov	x0, x26
	bl	_objc_release
	b	LBB18_64
LBB18_60:
Ltmp395:
	b	LBB18_63
LBB18_61:
Ltmp373:
	mov	x20, x0
	mov	x19, x23
	b	LBB18_69
LBB18_62:
Ltmp380:
LBB18_63:
	mov	x20, x0
LBB18_64:
	mov	x0, x25
LBB18_65:
	bl	_objc_release
	b	LBB18_69
LBB18_66:
Ltmp433:
	b	LBB18_68
LBB18_67:
Ltmp370:
LBB18_68:
	mov	x20, x0
LBB18_69:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh454, Lloh455
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpAdrp	Lloh448, Lloh450
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpLdr	Lloh466, Lloh467
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpLdr	Lloh470, Lloh471
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh482, Lloh483
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpAdd	Lloh488, Lloh489
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpLdr	Lloh516, Lloh517
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp366-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp366
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp366-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp367-Ltmp366                ;   Call between Ltmp366 and Ltmp367
	.uleb128 Ltmp370-Lfunc_begin12          ;     jumps to Ltmp370
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp367-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp368-Ltmp367                ;   Call between Ltmp367 and Ltmp368
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp368-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp369-Ltmp368                ;   Call between Ltmp368 and Ltmp369
	.uleb128 Ltmp370-Lfunc_begin12          ;     jumps to Ltmp370
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp369-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp371-Ltmp369                ;   Call between Ltmp369 and Ltmp371
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp371-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp372-Ltmp371                ;   Call between Ltmp371 and Ltmp372
	.uleb128 Ltmp373-Lfunc_begin12          ;     jumps to Ltmp373
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp374-Ltmp372                ;   Call between Ltmp372 and Ltmp374
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp375-Ltmp374                ;   Call between Ltmp374 and Ltmp375
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp376-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp379-Ltmp376                ;   Call between Ltmp376 and Ltmp379
	.uleb128 Ltmp380-Lfunc_begin12          ;     jumps to Ltmp380
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp382-Ltmp381                ;   Call between Ltmp381 and Ltmp382
	.uleb128 Ltmp385-Lfunc_begin12          ;     jumps to Ltmp385
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Ltmp389-Ltmp382                ;   Call between Ltmp382 and Ltmp389
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin12          ; >> Call Site 12 <<
	.uleb128 Ltmp392-Ltmp389                ;   Call between Ltmp389 and Ltmp392
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp393-Lfunc_begin12          ; >> Call Site 13 <<
	.uleb128 Ltmp394-Ltmp393                ;   Call between Ltmp393 and Ltmp394
	.uleb128 Ltmp395-Lfunc_begin12          ;     jumps to Ltmp395
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp394-Lfunc_begin12          ; >> Call Site 14 <<
	.uleb128 Ltmp411-Ltmp394                ;   Call between Ltmp394 and Ltmp411
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin12          ; >> Call Site 15 <<
	.uleb128 Ltmp412-Ltmp411                ;   Call between Ltmp411 and Ltmp412
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin12          ; >> Call Site 16 <<
	.uleb128 Ltmp414-Ltmp413                ;   Call between Ltmp413 and Ltmp414
	.uleb128 Ltmp415-Lfunc_begin12          ;     jumps to Ltmp415
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp414-Lfunc_begin12          ; >> Call Site 17 <<
	.uleb128 Ltmp416-Ltmp414                ;   Call between Ltmp414 and Ltmp416
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp416-Lfunc_begin12          ; >> Call Site 18 <<
	.uleb128 Ltmp417-Ltmp416                ;   Call between Ltmp416 and Ltmp417
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp418-Lfunc_begin12          ; >> Call Site 19 <<
	.uleb128 Ltmp419-Ltmp418                ;   Call between Ltmp418 and Ltmp419
	.uleb128 Ltmp420-Lfunc_begin12          ;     jumps to Ltmp420
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin12          ; >> Call Site 20 <<
	.uleb128 Ltmp421-Ltmp419                ;   Call between Ltmp419 and Ltmp421
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp421-Lfunc_begin12          ; >> Call Site 21 <<
	.uleb128 Ltmp422-Ltmp421                ;   Call between Ltmp421 and Ltmp422
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp423-Lfunc_begin12          ; >> Call Site 22 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp424-Lfunc_begin12          ; >> Call Site 23 <<
	.uleb128 Ltmp426-Ltmp424                ;   Call between Ltmp424 and Ltmp426
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp426-Lfunc_begin12          ; >> Call Site 24 <<
	.uleb128 Ltmp427-Ltmp426                ;   Call between Ltmp426 and Ltmp427
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp428-Lfunc_begin12          ; >> Call Site 25 <<
	.uleb128 Ltmp429-Ltmp428                ;   Call between Ltmp428 and Ltmp429
	.uleb128 Ltmp430-Lfunc_begin12          ;     jumps to Ltmp430
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp429-Lfunc_begin12          ; >> Call Site 26 <<
	.uleb128 Ltmp431-Ltmp429                ;   Call between Ltmp429 and Ltmp431
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp431-Lfunc_begin12          ; >> Call Site 27 <<
	.uleb128 Ltmp432-Ltmp431                ;   Call between Ltmp431 and Ltmp432
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp434-Lfunc_begin12          ; >> Call Site 28 <<
	.uleb128 Ltmp435-Ltmp434                ;   Call between Ltmp434 and Ltmp435
	.uleb128 Ltmp436-Lfunc_begin12          ;     jumps to Ltmp436
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp396-Lfunc_begin12          ; >> Call Site 29 <<
	.uleb128 Ltmp397-Ltmp396                ;   Call between Ltmp396 and Ltmp397
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp398-Lfunc_begin12          ; >> Call Site 30 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp402-Lfunc_begin12          ;     jumps to Ltmp402
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp399-Lfunc_begin12          ; >> Call Site 31 <<
	.uleb128 Ltmp383-Ltmp399                ;   Call between Ltmp399 and Ltmp383
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp383-Lfunc_begin12          ; >> Call Site 32 <<
	.uleb128 Ltmp384-Ltmp383                ;   Call between Ltmp383 and Ltmp384
	.uleb128 Ltmp385-Lfunc_begin12          ;     jumps to Ltmp385
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp386-Lfunc_begin12          ; >> Call Site 33 <<
	.uleb128 Ltmp387-Ltmp386                ;   Call between Ltmp386 and Ltmp387
	.uleb128 Ltmp388-Lfunc_begin12          ;     jumps to Ltmp388
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp387-Lfunc_begin12          ; >> Call Site 34 <<
	.uleb128 Ltmp400-Ltmp387                ;   Call between Ltmp387 and Ltmp400
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin12          ; >> Call Site 35 <<
	.uleb128 Ltmp401-Ltmp400                ;   Call between Ltmp400 and Ltmp401
	.uleb128 Ltmp402-Lfunc_begin12          ;     jumps to Ltmp402
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin12          ; >> Call Site 36 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin12          ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin12          ; >> Call Site 37 <<
	.uleb128 Ltmp406-Ltmp404                ;   Call between Ltmp404 and Ltmp406
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp406-Lfunc_begin12          ; >> Call Site 38 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp433-Lfunc_begin12          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp408-Lfunc_begin12          ; >> Call Site 39 <<
	.uleb128 Ltmp409-Ltmp408                ;   Call between Ltmp408 and Ltmp409
	.uleb128 Ltmp410-Lfunc_begin12          ;     jumps to Ltmp410
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp409-Lfunc_begin12          ; >> Call Site 40 <<
	.uleb128 Lfunc_end12-Ltmp409            ;   Call between Ltmp409 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView
__ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView: ; @"_ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView"
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception13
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
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh519:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp437:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp438:
; %bb.1:
	mov	x25, x0
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp439:
Lloh522:
	adrp	x2, l__unnamed_cfstring_.250@PAGE
Lloh523:
	add	x2, x2, l__unnamed_cfstring_.250@PAGEOFF
	bl	_objc_msgSend
Ltmp440:
; %bb.2:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	cbz	w26, LBB19_8
; %bb.3:
Ltmp445:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp446:
; %bb.4:
	mov	x24, x0
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
Ltmp448:
Lloh526:
	adrp	x2, l__unnamed_cfstring_.250@PAGE
Lloh527:
	add	x2, x2, l__unnamed_cfstring_.250@PAGEOFF
Lloh528:
	adrp	x3, l__unnamed_cfstring_.255@PAGE
Lloh529:
	add	x3, x3, l__unnamed_cfstring_.255@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp449:
; %bb.5:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.258@PAGE
Lloh531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.258@PAGEOFF]
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp451:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp452:
; %bb.6:
	mov	x24, x0
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.260@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.260@PAGEOFF]
Ltmp454:
	mov	w2, #1                          ; =0x1
	mov	x3, x22
	bl	_objc_msgSend
Ltmp455:
; %bb.7:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	b	LBB19_9
LBB19_8:
Lloh536:
	adrp	x8, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh537:
	ldr	x8, [x8, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
Ltmp442:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
Ltmp443:
LBB19_9:
	mov	x0, x21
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
	tbz	x16, #62, Ltmp619
	brk	#0xc471
Ltmp619:
	b	_objc_release
LBB19_10:
Ltmp456:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	b	LBB19_12
LBB19_11:
Ltmp453:
	mov	x23, x0
LBB19_12:
	mov	x0, x22
	b	LBB19_16
LBB19_13:
Ltmp450:
	mov	x23, x0
	mov	x0, x24
	b	LBB19_16
LBB19_14:
Ltmp447:
	b	LBB19_18
LBB19_15:
Ltmp441:
	mov	x23, x0
	mov	x0, x25
LBB19_16:
	bl	_objc_release
	b	LBB19_19
LBB19_17:
Ltmp444:
LBB19_18:
	mov	x23, x0
LBB19_19:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpAdrp	Lloh530, Lloh532
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh536, Lloh537
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp437-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp437
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp438-Ltmp437                ;   Call between Ltmp437 and Ltmp438
	.uleb128 Ltmp444-Lfunc_begin13          ;     jumps to Ltmp444
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp441-Lfunc_begin13          ;     jumps to Ltmp441
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp440-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp445-Ltmp440                ;   Call between Ltmp440 and Ltmp445
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp445-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp446-Ltmp445                ;   Call between Ltmp445 and Ltmp446
	.uleb128 Ltmp447-Lfunc_begin13          ;     jumps to Ltmp447
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp448-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp449-Ltmp448                ;   Call between Ltmp448 and Ltmp449
	.uleb128 Ltmp450-Lfunc_begin13          ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp449-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp451-Ltmp449                ;   Call between Ltmp449 and Ltmp451
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp452-Ltmp451                ;   Call between Ltmp451 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin13          ;     jumps to Ltmp453
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp456-Lfunc_begin13          ;     jumps to Ltmp456
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp455-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp442-Ltmp455                ;   Call between Ltmp455 and Ltmp442
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp442-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Ltmp443-Ltmp442                ;   Call between Ltmp442 and Ltmp443
	.uleb128 Ltmp444-Lfunc_begin13          ;     jumps to Ltmp444
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin13          ; >> Call Site 12 <<
	.uleb128 Lfunc_end13-Ltmp443            ;   Call between Ltmp443 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object
__ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object: ; @"_ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object"
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception14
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh538:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh539:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp457:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp458:
; %bb.1:
	mov	x22, x0
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp459:
Lloh544:
	adrp	x2, l__unnamed_cfstring_.263@PAGE
Lloh545:
	add	x2, x2, l__unnamed_cfstring_.263@PAGEOFF
	bl	_objc_msgSend
Ltmp460:
; %bb.2:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Lloh546:
	adrp	x8, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGE
Lloh547:
	ldr	x24, [x8, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGEOFF]
	cbz	w23, LBB20_6
; %bb.3:
Lloh548:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.264@PAGE
Lloh549:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.264@PAGEOFF]
Ltmp464:
	bl	_objc_opt_new
Ltmp465:
; %bb.4:
Ltmp467:
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blraaz	x24
Ltmp468:
; %bb.5:
	mov	x0, x22
	bl	_objc_release
	b	LBB20_7
LBB20_6:
Ltmp462:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x24
Ltmp463:
LBB20_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp620
	brk	#0xc471
Ltmp620:
	b	_objc_release
LBB20_8:
Ltmp469:
	b	LBB20_10
LBB20_9:
Ltmp461:
LBB20_10:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB20_12
LBB20_11:
Ltmp466:
	mov	x20, x0
LBB20_12:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdrp	Lloh538, Lloh540
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdd	Lloh544, Lloh545
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpLdr	Lloh548, Lloh549
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp457-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp457
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp458-Ltmp457                ;   Call between Ltmp457 and Ltmp458
	.uleb128 Ltmp466-Lfunc_begin14          ;     jumps to Ltmp466
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp459-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.uleb128 Ltmp461-Lfunc_begin14          ;     jumps to Ltmp461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp464-Ltmp460                ;   Call between Ltmp460 and Ltmp464
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp464-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp465-Ltmp464                ;   Call between Ltmp464 and Ltmp465
	.uleb128 Ltmp466-Lfunc_begin14          ;     jumps to Ltmp466
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp467-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp468-Ltmp467                ;   Call between Ltmp467 and Ltmp468
	.uleb128 Ltmp469-Lfunc_begin14          ;     jumps to Ltmp469
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp468-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp462-Ltmp468                ;   Call between Ltmp468 and Ltmp462
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp462-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp463-Ltmp462                ;   Call between Ltmp462 and Ltmp463
	.uleb128 Ltmp466-Lfunc_begin14          ;     jumps to Ltmp466
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp463-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Lfunc_end14-Ltmp463            ;   Call between Ltmp463 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView
__ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView: ; @"_ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView"
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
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
	mov	x19, x1
	mov	x20, x0
Lloh550:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh551:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh552:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	_objc_retain
	mov	x2, x0
Lloh553:
	adrp	x8, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGE
Lloh554:
	ldr	x8, [x8, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGEOFF]
Ltmp470:
	mov	x0, x20
	mov	x1, x19
	str	x2, [sp, #32]                   ; 8-byte Folded Spill
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp471:
; %bb.1:
Ltmp473:
Lloh555:
	adrp	x0, l_.str@PAGE
Lloh556:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp474:
; %bb.2:
Ltmp475:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp476:
; %bb.3:
	tbz	w0, #0, LBB21_12
; %bb.4:
Lloh557:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh558:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp478:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp479:
; %bb.5:
	mov	x21, x0
Lloh559:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.265@PAGE
Lloh560:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.265@PAGEOFF]
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp481:
Lloh563:
	adrp	x2, ___block_literal_global@PAGE
Lloh564:
	add	x2, x2, ___block_literal_global@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp482:
; %bb.6:
	mov	x20, x0
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp484:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp485:
; %bb.7:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh568:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp487:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp488:
; %bb.8:
	cbz	x0, LBB21_13
; %bb.9:
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Ltmp490:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	str	x19, [sp, #16]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp491:
; %bb.10:
	mov	x20, x0
	cbz	x0, LBB21_14
; %bb.11:
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	b	LBB21_15
LBB21_12:
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	b	LBB21_53
LBB21_13:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	b	LBB21_51
LBB21_14:
Lloh571:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGE
Lloh572:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.212@PAGEOFF]
Ltmp493:
	bl	_objc_opt_new
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp494:
LBB21_15:
	mov	x0, x20
	bl	_objc_release
Lloh573:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGE
Lloh574:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.275@PAGEOFF]
Ltmp496:
	bl	_objc_opt_new
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp497:
; %bb.16:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_retain
Lloh575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh576:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp499:
	add	x2, sp, #128
	sub	x3, x29, #224
	stp	x1, x0, [sp, #40]               ; 16-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp500:
; %bb.17:
	mov	x26, x0
	cbz	x0, LBB21_33
; %bb.18:
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
LBB21_19:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_20 Depth 2
	mov	x22, #0                         ; =0x0
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh578:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Lloh579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh580:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
LBB21_20:                               ;   Parent Loop BB21_19 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB21_22
; %bb.21:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp502:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp503:
LBB21_22:                               ;   in Loop: Header=BB21_20 Depth=2
	ldr	x8, [sp, #136]
	ldr	x21, [x8, x22, lsl #3]
Ltmp504:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
Ltmp505:
; %bb.23:                               ;   in Loop: Header=BB21_20 Depth=2
	tbz	w0, #0, LBB21_30
; %bb.24:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp506:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp507:
; %bb.25:                               ;   in Loop: Header=BB21_20 Depth=2
	cmp	x0, #0
	cset	w19, eq
Ltmp508:
	bl	_objc_release
Ltmp509:
; %bb.26:                               ;   in Loop: Header=BB21_20 Depth=2
	tbnz	w19, #0, LBB21_30
; %bb.27:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp510:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp511:
; %bb.28:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp513:
	mov	x19, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, x19
	bl	_objc_msgSend
Ltmp514:
; %bb.29:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp518:
	mov	x0, x19
	bl	_objc_release
Ltmp519:
LBB21_30:                               ;   in Loop: Header=BB21_20 Depth=2
	add	x22, x22, #1
	subs	x26, x26, #1
	b.ne	LBB21_20
; %bb.31:                               ;   in Loop: Header=BB21_19 Depth=1
Ltmp520:
	add	x2, sp, #128
	sub	x3, x29, #224
	ldp	x1, x0, [sp, #40]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp521:
; %bb.32:                               ;   in Loop: Header=BB21_19 Depth=1
	mov	x26, x0
	cbnz	x0, LBB21_19
LBB21_33:
Ltmp523:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp524:
; %bb.34:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp525:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x24, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp526:
; %bb.35:
	mov	x27, x0
	cbz	x0, LBB21_48
; %bb.36:
	ldr	x8, [sp, #80]
	ldr	x23, [x8]
LBB21_37:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_38 Depth 2
	mov	x26, #0                         ; =0x0
Lloh581:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh582:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Lloh583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh584:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh586:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
LBB21_38:                               ;   Parent Loop BB21_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB21_40
; %bb.39:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp528:
	mov	x0, x24
	bl	_objc_enumerationMutation
Ltmp529:
LBB21_40:                               ;   in Loop: Header=BB21_38 Depth=2
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x26, lsl #3]
Ltmp530:
	mov	x0, x20
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.41:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp532:
	mov	x19, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp533:
; %bb.42:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp537:
	mov	x25, x0
	mov	x0, x19
	bl	_objc_release
Ltmp538:
; %bb.43:                               ;   in Loop: Header=BB21_38 Depth=2
	tbnz	w25, #0, LBB21_45
; %bb.44:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp539:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp540:
LBB21_45:                               ;   in Loop: Header=BB21_38 Depth=2
	add	x26, x26, #1
	subs	x27, x27, #1
	b.ne	LBB21_38
; %bb.46:                               ;   in Loop: Header=BB21_37 Depth=1
Ltmp542:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x24
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp543:
; %bb.47:                               ;   in Loop: Header=BB21_37 Depth=1
	mov	x27, x0
	cbnz	x0, LBB21_37
LBB21_48:
Ltmp557:
	mov	x0, x24
	bl	_objc_release
Ltmp558:
; %bb.49:
Ltmp559:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp560:
; %bb.50:
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
LBB21_51:
Ltmp561:
	mov	x0, x19
	bl	_objc_release
Ltmp562:
; %bb.52:
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
LBB21_53:
Ltmp563:
	mov	x0, x19
	bl	_objc_release
Ltmp564:
; %bb.54:
Ltmp565:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp566:
; %bb.55:
	ldur	x8, [x29, #-96]
Lloh587:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh588:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh589:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_57
; %bb.56:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp621
	brk	#0xc471
Ltmp621:
	b	_objc_autoreleaseReturnValue
LBB21_57:
	bl	___stack_chk_fail
LBB21_58:
Ltmp495:
	b	LBB21_64
LBB21_59:
Ltmp527:
	b	LBB21_77
LBB21_60:
Ltmp501:
	b	LBB21_80
LBB21_61:
Ltmp498:
	mov	x25, x0
	b	LBB21_84
LBB21_62:
Ltmp492:
	b	LBB21_64
LBB21_63:
Ltmp489:
	str	x19, [sp, #16]                  ; 8-byte Folded Spill
LBB21_64:
	mov	x25, x0
	b	LBB21_85
LBB21_65:
Ltmp486:
	mov	x25, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB21_67
LBB21_66:
Ltmp483:
	mov	x25, x0
LBB21_67:
	mov	x0, x21
	bl	_objc_release
	b	LBB21_86
LBB21_68:
Ltmp480:
	b	LBB21_71
LBB21_69:
Ltmp472:
	mov	x25, x0
	b	LBB21_87
LBB21_70:
Ltmp477:
LBB21_71:
	mov	x25, x0
	b	LBB21_86
LBB21_72:
Ltmp544:
	b	LBB21_77
LBB21_73:
Ltmp522:
	b	LBB21_80
LBB21_74:
Ltmp515:
	mov	x25, x0
Ltmp516:
	mov	x0, x19
	bl	_objc_release
Ltmp517:
	b	LBB21_81
LBB21_75:
Ltmp534:
	mov	x25, x0
Ltmp535:
	mov	x0, x19
	bl	_objc_release
Ltmp536:
	b	LBB21_78
LBB21_76:
Ltmp541:
LBB21_77:
	mov	x25, x0
LBB21_78:
	mov	x0, x24
	b	LBB21_82
LBB21_79:
Ltmp512:
LBB21_80:
	mov	x25, x0
LBB21_81:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
LBB21_82:
Ltmp545:
	bl	_objc_release
Ltmp546:
; %bb.83:
Ltmp547:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp548:
LBB21_84:
Ltmp549:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp550:
LBB21_85:
Ltmp551:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp552:
LBB21_86:
Ltmp553:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp554:
LBB21_87:
Ltmp555:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp556:
	b	LBB21_89
LBB21_88:
Ltmp567:
	mov	x25, x0
LBB21_89:
	mov	x0, x25
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpLdrGotLdr	Lloh550, Lloh551, Lloh552
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpLdr	Lloh557, Lloh558
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpAdrp	Lloh559, Lloh561
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpLdr	Lloh571, Lloh572
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdrp	Lloh577, Lloh579
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh583, Lloh585
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpAdrp	Lloh581, Lloh583
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpLdrGotLdr	Lloh587, Lloh588, Lloh589
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp470-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp470
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp470-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp471-Ltmp470                ;   Call between Ltmp470 and Ltmp471
	.uleb128 Ltmp472-Lfunc_begin15          ;     jumps to Ltmp472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp473-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp476-Ltmp473                ;   Call between Ltmp473 and Ltmp476
	.uleb128 Ltmp477-Lfunc_begin15          ;     jumps to Ltmp477
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp478-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp479-Ltmp478                ;   Call between Ltmp478 and Ltmp479
	.uleb128 Ltmp480-Lfunc_begin15          ;     jumps to Ltmp480
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp481-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp482-Ltmp481                ;   Call between Ltmp481 and Ltmp482
	.uleb128 Ltmp483-Lfunc_begin15          ;     jumps to Ltmp483
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp484-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp485-Ltmp484                ;   Call between Ltmp484 and Ltmp485
	.uleb128 Ltmp486-Lfunc_begin15          ;     jumps to Ltmp486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp485-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp487-Ltmp485                ;   Call between Ltmp485 and Ltmp487
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp487-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp488-Ltmp487                ;   Call between Ltmp487 and Ltmp488
	.uleb128 Ltmp489-Lfunc_begin15          ;     jumps to Ltmp489
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp490-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp491-Ltmp490                ;   Call between Ltmp490 and Ltmp491
	.uleb128 Ltmp492-Lfunc_begin15          ;     jumps to Ltmp492
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Ltmp493-Ltmp491                ;   Call between Ltmp491 and Ltmp493
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp493-Lfunc_begin15          ; >> Call Site 11 <<
	.uleb128 Ltmp494-Ltmp493                ;   Call between Ltmp493 and Ltmp494
	.uleb128 Ltmp495-Lfunc_begin15          ;     jumps to Ltmp495
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin15          ; >> Call Site 12 <<
	.uleb128 Ltmp496-Ltmp494                ;   Call between Ltmp494 and Ltmp496
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin15          ; >> Call Site 13 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.uleb128 Ltmp498-Lfunc_begin15          ;     jumps to Ltmp498
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin15          ; >> Call Site 14 <<
	.uleb128 Ltmp499-Ltmp497                ;   Call between Ltmp497 and Ltmp499
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin15          ; >> Call Site 15 <<
	.uleb128 Ltmp500-Ltmp499                ;   Call between Ltmp499 and Ltmp500
	.uleb128 Ltmp501-Lfunc_begin15          ;     jumps to Ltmp501
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin15          ; >> Call Site 16 <<
	.uleb128 Ltmp507-Ltmp502                ;   Call between Ltmp502 and Ltmp507
	.uleb128 Ltmp512-Lfunc_begin15          ;     jumps to Ltmp512
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin15          ; >> Call Site 17 <<
	.uleb128 Ltmp509-Ltmp508                ;   Call between Ltmp508 and Ltmp509
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp510-Lfunc_begin15          ; >> Call Site 18 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp512-Lfunc_begin15          ;     jumps to Ltmp512
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp513-Lfunc_begin15          ; >> Call Site 19 <<
	.uleb128 Ltmp514-Ltmp513                ;   Call between Ltmp513 and Ltmp514
	.uleb128 Ltmp515-Lfunc_begin15          ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp518-Lfunc_begin15          ; >> Call Site 20 <<
	.uleb128 Ltmp519-Ltmp518                ;   Call between Ltmp518 and Ltmp519
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin15          ; >> Call Site 21 <<
	.uleb128 Ltmp521-Ltmp520                ;   Call between Ltmp520 and Ltmp521
	.uleb128 Ltmp522-Lfunc_begin15          ;     jumps to Ltmp522
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin15          ; >> Call Site 22 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin15          ; >> Call Site 23 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp525-Lfunc_begin15          ; >> Call Site 24 <<
	.uleb128 Ltmp526-Ltmp525                ;   Call between Ltmp525 and Ltmp526
	.uleb128 Ltmp527-Lfunc_begin15          ;     jumps to Ltmp527
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp528-Lfunc_begin15          ; >> Call Site 25 <<
	.uleb128 Ltmp531-Ltmp528                ;   Call between Ltmp528 and Ltmp531
	.uleb128 Ltmp541-Lfunc_begin15          ;     jumps to Ltmp541
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp532-Lfunc_begin15          ; >> Call Site 26 <<
	.uleb128 Ltmp533-Ltmp532                ;   Call between Ltmp532 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin15          ;     jumps to Ltmp534
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp537-Lfunc_begin15          ; >> Call Site 27 <<
	.uleb128 Ltmp538-Ltmp537                ;   Call between Ltmp537 and Ltmp538
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp539-Lfunc_begin15          ; >> Call Site 28 <<
	.uleb128 Ltmp540-Ltmp539                ;   Call between Ltmp539 and Ltmp540
	.uleb128 Ltmp541-Lfunc_begin15          ;     jumps to Ltmp541
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp542-Lfunc_begin15          ; >> Call Site 29 <<
	.uleb128 Ltmp543-Ltmp542                ;   Call between Ltmp542 and Ltmp543
	.uleb128 Ltmp544-Lfunc_begin15          ;     jumps to Ltmp544
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp557-Lfunc_begin15          ; >> Call Site 30 <<
	.uleb128 Ltmp566-Ltmp557                ;   Call between Ltmp557 and Ltmp566
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp566-Lfunc_begin15          ; >> Call Site 31 <<
	.uleb128 Ltmp516-Ltmp566                ;   Call between Ltmp566 and Ltmp516
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin15          ; >> Call Site 32 <<
	.uleb128 Ltmp556-Ltmp516                ;   Call between Ltmp516 and Ltmp556
	.uleb128 Ltmp567-Lfunc_begin15          ;     jumps to Ltmp567
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp556-Lfunc_begin15          ; >> Call Site 33 <<
	.uleb128 Lfunc_end15-Ltmp556            ;   Call between Ltmp556 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView
__ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView: ; @"_ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView"
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception16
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
Ltmp568:
	mov	x0, x19
	bl	__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Ltmp569:
; %bb.1:
	tbz	w0, #0, LBB22_3
; %bb.2:
	mov	w21, #0                         ; =0x0
	b	LBB22_5
LBB22_3:
Lloh590:
	adrp	x8, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh591:
	ldr	x8, [x8, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF]
Ltmp570:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
Ltmp571:
; %bb.4:
	mov	x21, x0
LBB22_5:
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
LBB22_6:
Ltmp572:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh590, Lloh591
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp568-Lfunc_begin16          ;   Call between Lfunc_begin16 and Ltmp568
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp568-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp571-Ltmp568                ;   Call between Ltmp568 and Ltmp571
	.uleb128 Ltmp572-Lfunc_begin16          ;     jumps to Ltmp572
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp571-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Lfunc_end16-Ltmp571            ;   Call between Ltmp571 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView
__ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView: ; @"_ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView"
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception17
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
Ltmp573:
	mov	x0, x19
	bl	__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Ltmp574:
; %bb.1:
	tbnz	w0, #0, LBB23_3
; %bb.2:
Lloh592:
	adrp	x8, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh593:
	ldr	x8, [x8, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
Ltmp575:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
Ltmp576:
LBB23_3:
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
	tbz	x16, #62, Ltmp622
	brk	#0xc471
Ltmp622:
	b	_objc_release
LBB23_4:
Ltmp577:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh592, Lloh593
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Lfunc_begin17-Lfunc_begin17    ; >> Call Site 1 <<
	.uleb128 Ltmp573-Lfunc_begin17          ;   Call between Lfunc_begin17 and Ltmp573
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp573-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp576-Ltmp573                ;   Call between Ltmp573 and Ltmp576
	.uleb128 Ltmp577-Lfunc_begin17          ;     jumps to Ltmp577
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp576-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Lfunc_end17-Ltmp576            ;   Call between Ltmp576 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke
____ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke: ; @"___ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke"
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception18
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
	mov	x0, x1
	bl	_objc_retain
	mov	x19, x0
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh595:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp578:
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp579:
; %bb.1:
	tbz	w0, #0, LBB24_5
; %bb.2:
Ltmp580:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.3:
	mov	x20, x0
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp583:
Lloh598:
	adrp	x2, l__unnamed_cfstring_.250@PAGE
Lloh599:
	add	x2, x2, l__unnamed_cfstring_.250@PAGEOFF
	bl	_objc_msgSend
Ltmp584:
; %bb.4:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB24_6
LBB24_5:
	mov	w21, #0                         ; =0x0
LBB24_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB24_7:
Ltmp585:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB24_9
LBB24_8:
Ltmp582:
	mov	x21, x0
LBB24_9:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpLdr	Lloh596, Lloh597
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp578-Lfunc_begin18          ;   Call between Lfunc_begin18 and Ltmp578
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp578-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp581-Ltmp578                ;   Call between Ltmp578 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin18          ;     jumps to Ltmp582
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp584-Ltmp583                ;   Call between Ltmp583 and Ltmp584
	.uleb128 Ltmp585-Lfunc_begin18          ;     jumps to Ltmp585
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp584-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Lfunc_end18-Ltmp584            ;   Call between Ltmp584 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
lCPI25_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem: ; @_ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception19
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
	bl	_objc_retain
	mov	x19, x0
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh601:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp586:
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp587:
; %bb.1:
	tbz	w0, #0, LBB25_4
; %bb.2:
Ltmp588:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp589:
; %bb.3:
	mov	x20, x0
	b	LBB25_5
LBB25_4:
	mov	x20, #0                         ; =0x0
LBB25_5:
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh603:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp591:
Lloh604:
	adrp	x2, l__unnamed_cfstring_.250@PAGE
Lloh605:
	add	x2, x2, l__unnamed_cfstring_.250@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Ltmp592:
; %bb.6:
	mov	x21, x0
	tbz	w0, #0, LBB25_11
; %bb.7:
Lloh606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh607:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
Ltmp594:
Lloh608:
	adrp	x2, l__unnamed_cfstring_.250@PAGE
Lloh609:
	add	x2, x2, l__unnamed_cfstring_.250@PAGEOFF
Lloh610:
	adrp	x3, l__unnamed_cfstring_.255@PAGE
Lloh611:
	add	x3, x3, l__unnamed_cfstring_.255@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp595:
; %bb.8:
Ltmp597:
	mov	x22, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp598:
; %bb.9:
	mov	x23, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh612:
	adrp	x9, lCPI25_0@PAGE
Lloh613:
	ldr	d0, [x9, lCPI25_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke@PAGE
	add	x16, x16, ____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh614:
	adrp	x8, "___block_descriptor_40_ea8_32s_e5_v8?0l"@PAGE
Lloh615:
	add	x8, x8, "___block_descriptor_40_ea8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	mov	x0, x22
	bl	_objc_retain
	mov	x24, x0
	str	x0, [sp, #40]
Ltmp600:
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp601:
; %bb.10:
	mov	x25, x0
	mov	x0, x23
	mov	x1, x25
	bl	_dispatch_async
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB25_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB25_12:
Ltmp602:
	mov	x21, x0
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	b	LBB25_14
LBB25_13:
Ltmp599:
	mov	x21, x0
LBB25_14:
	mov	x0, x22
	bl	_objc_release
	b	LBB25_18
LBB25_15:
Ltmp596:
	b	LBB25_17
LBB25_16:
Ltmp593:
LBB25_17:
	mov	x21, x0
LBB25_18:
	mov	x0, x20
	bl	_objc_release
	b	LBB25_20
LBB25_19:
Ltmp590:
	mov	x21, x0
LBB25_20:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpAdd	Lloh610, Lloh611
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpLdr	Lloh612, Lloh613
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp586-Lfunc_begin19          ;   Call between Lfunc_begin19 and Ltmp586
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp586-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp589-Ltmp586                ;   Call between Ltmp586 and Ltmp589
	.uleb128 Ltmp590-Lfunc_begin19          ;     jumps to Ltmp590
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.uleb128 Ltmp593-Lfunc_begin19          ;     jumps to Ltmp593
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp594-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp595-Ltmp594                ;   Call between Ltmp594 and Ltmp595
	.uleb128 Ltmp596-Lfunc_begin19          ;     jumps to Ltmp596
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp597-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp598-Ltmp597                ;   Call between Ltmp597 and Ltmp598
	.uleb128 Ltmp599-Lfunc_begin19          ;     jumps to Ltmp599
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp600-Ltmp598                ;   Call between Ltmp598 and Ltmp600
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp600-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp601-Ltmp600                ;   Call between Ltmp600 and Ltmp601
	.uleb128 Ltmp602-Lfunc_begin19          ;     jumps to Ltmp602
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp601-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Lfunc_end19-Ltmp601            ;   Call between Ltmp601 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke
____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke: ; @___ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception20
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
Lloh616:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.258@PAGE
Lloh617:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.258@PAGEOFF]
Lloh618:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh619:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x3, [x20, #32]
Lloh620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.260@PAGE
Lloh621:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.260@PAGEOFF]
Ltmp603:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp604:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp623
	brk	#0xc471
Ltmp623:
	b	_objc_release
LBB26_2:
Ltmp605:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpAdrp	Lloh616, Lloh618
	.loh AdrpLdr	Lloh616, Lloh617
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Lfunc_begin20-Lfunc_begin20    ; >> Call Site 1 <<
	.uleb128 Ltmp603-Lfunc_begin20          ;   Call between Lfunc_begin20 and Ltmp603
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp604-Ltmp603                ;   Call between Ltmp603 and Ltmp604
	.uleb128 Ltmp605-Lfunc_begin20          ;     jumps to Ltmp605
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Lfunc_end20-Ltmp604            ;   Call between Ltmp604 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_ea8_32s ; -- Begin function __copy_helper_block_ea8_32s
	.globl	___copy_helper_block_ea8_32s
	.weak_def_can_be_hidden	___copy_helper_block_ea8_32s
	.p2align	2
___copy_helper_block_ea8_32s:           ; @__copy_helper_block_ea8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_ea8_32s ; -- Begin function __destroy_helper_block_ea8_32s
	.globl	___destroy_helper_block_ea8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_ea8_32s
	.p2align	2
___destroy_helper_block_ea8_32s:        ; @__destroy_helper_block_ea8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"installsEveryHook"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

.zerofill __DATA,__bss,__ZL14ariScaleHooked,1,0 ; @_ZL14ariScaleHooked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"wantsIconScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"iconContentScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__ZL49_logos_orig$IconScale$SBIconView$iconContentScale,8,3 ; @"_ZL49_logos_orig$IconScale$SBIconView$iconContentScale"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"_updateIconImageViewAnimated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

.zerofill __DATA,__bss,__ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$,8,3 ; @"_ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"setIconContentScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

.zerofill __DATA,__bss,__ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$,8,3 ; @"_ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$"
.zerofill __DATA,__bss,__ZL15ariShadowHooked,1,0 ; @_ZL15ariShadowHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"dropShadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"setEditing:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

.zerofill __DATA,__bss,__ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$,8,3 ; @"_ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

.zerofill __DATA,__bss,__ZL44_logos_orig$DropShadow$SBIconView$setBounds$,8,3 ; @"_ZL44_logos_orig$DropShadow$SBIconView$setBounds$"
.zerofill __DATA,__bss,__ZL15ariLabelsHooked,1,0 ; @_ZL15ariLabelsHooked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"usesNativeLabels"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setAllowsLabelArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

.zerofill __DATA,__bss,__ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$,8,3 ; @"_ZL53_logos_orig$IconLabels$SBIconView$setAllowsLabelArea$"
.zerofill __DATA,__bss,__ZL14ariMovesHooked,1,0 ; @_ZL14ariMovesHooked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"didMoveToSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

.zerofill __DATA,__bss,__ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview,8,3 ; @"_ZL51_logos_orig$IconMoves$SBIconView$didMoveToSuperview"
.zerofill __DATA,__bss,__ZL14ariBadgeHooked,1,0 ; @_ZL14ariBadgeHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.25:                              ; @.str.25
	.asciz	"hideBadges"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.26
l__unnamed_cfstring_.26:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.25
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.27:                              ; @.str.27
	.asciz	"SBIconBadgeView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"alpha"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

.zerofill __DATA,__bss,__ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha,8,3 ; @"_ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

.zerofill __DATA,__bss,__ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$,8,3 ; @"_ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$"
.zerofill __DATA,__bss,__ZL13ariDotsHooked,1,0 ; @_ZL13ariDotsHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"hidePageDots"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"SBIconListPageControl"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

.zerofill __DATA,__bss,__ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$,8,3 ; @"_ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"isEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"[Atria]: Loading hooks from %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.43:                              ; @.str.43
	.asciz	"src/Hooks/IconView.xm"

l_.str.44:                              ; @.str.44
	.asciz	"T"

l_.str.45:                              ; @.str.45
	.asciz	"@\"SBIconListView\""

l_.str.46:                              ; @.str.46
	.asciz	"&"

l_.str.47:                              ; @.str.47
	.space	1

l_.str.48:                              ; @.str.48
	.asciz	"N"

l_.str.49:                              ; @.str.49
	.asciz	"_atriaLastIconListView"

l_.str.50:                              ; @.str.50
	.asciz	"%s@:"

l_.str.51:                              ; @.str.51
	.asciz	"@"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"_atriaLastIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"v@:%s"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"set_atriaLastIconListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"_atriaUpdateIconContentScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"_atriaGenerateDropShadow:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"_atriaSetupDropShadow:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"_atriaGenerateItemWithTitle:type:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"applicationShortcutItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

.zerofill __DATA,__bss,__ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems,8,3 ; @"_ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"activateShortcut:withBundleIdentifier:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

.zerofill __DATA,__bss,__ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"SBFolderIconImageView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setBackgroundView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

.zerofill __DATA,__bss,__ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$,8,3 ; @"_ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"registerOptionalHooks:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"SBHIconViewApplicationShortcutsContextMenuProvider"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.77:               ; @OBJC_METH_VAR_NAME_.77
	.asciz	"effectiveApplicationShortcutItemsForIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.78
_OBJC_SELECTOR_REFERENCES_.78:
	.quad	l_OBJC_METH_VAR_NAME_.77

.zerofill __DATA,__bss,__ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$,8,3 ; @"_ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"shouldActivateApplicationShortcutItem:atIndex:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

.zerofill __DATA,__bss,__ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$,8,3 ; @"_ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
.zerofill __DATA,__bss,__ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"isFolderIcon"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"location"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"SBIconLocationRoot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__cstring,cstring_literals
l_.str.91:                              ; @.str.91
	.asciz	"hs_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.92
l__unnamed_cfstring_.92:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.91
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"SBIconLocationDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"SBIconLocationFloatingDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"dock_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"isShyLabelsInstalled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"hideLabels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"SBIconLocationAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"SBIconLocationAppLibraryCategoryPod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"hideLabelsAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"SBIconLocationFolder"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"hideLabelsFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"SBIconListView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"allowsLabelArea"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"SBIconController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"iconManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"isEditing"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"sublayerTransform"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__cstring,cstring_literals
l_.str.143:                             ; @.str.143
	.asciz	"Floating"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.144
l__unnamed_cfstring_.144:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.143
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.146:                             ; @.str.146
	.asciz	"scaleInsideFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.147
l__unnamed_cfstring_.147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.146
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"setSublayerTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"icon"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__cstring,cstring_literals
l_.str.152:                             ; @.str.152
	.asciz	"SBWidgetIcon"

l_.str.154:                             ; @.str.154
	.asciz	"hs_widgetIconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.155
l__unnamed_cfstring_.155:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.154
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"shadowRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.160"
_OBJC_CLASSLIST_REFERENCES_$_.160:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"iconImageCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"bezierPathWithRoundedRect:cornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"setShadowPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"application"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"SBBookmarkIcon"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"setShadowOpacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.176:              ; @OBJC_METH_VAR_NAME_.176
	.asciz	"setShadowRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.177
_OBJC_SELECTOR_REFERENCES_.177:
	.quad	l_OBJC_METH_VAR_NAME_.176

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.178"
_OBJC_CLASSLIST_REFERENCES_$_.178:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"blackColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"setShadowColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.185:              ; @OBJC_METH_VAR_NAME_.185
	.asciz	"setDrawsAsynchronously:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.186
_OBJC_SELECTOR_REFERENCES_.186:
	.quad	l_OBJC_METH_VAR_NAME_.185

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"SBSApplicationShortcutItem"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"setLocalizedTitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"setType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.192"
_OBJC_CLASSLIST_REFERENCES_$_.192:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__cstring,cstring_literals
l_.str.194:                             ; @.str.194
	.asciz	"gear"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.195
l__unnamed_cfstring_.195:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.194
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"labelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.199
_OBJC_SELECTOR_REFERENCES_.199:
	.quad	l_OBJC_METH_VAR_NAME_.198

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"imageWithTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__TEXT,__cstring,cstring_literals
l_.str.202:                             ; @.str.202
	.asciz	"SBSApplicationShortcutCustomImageIcon"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.203:              ; @OBJC_METH_VAR_NAME_.203
	.asciz	"initWithImagePNGData:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.204
_OBJC_SELECTOR_REFERENCES_.204:
	.quad	l_OBJC_METH_VAR_NAME_.203

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"setIcon:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"hide3DTouchActions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.212"
_OBJC_CLASSLIST_REFERENCES_$_.212:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.214:                             ; @.str.214
	.asciz	"Edit Layout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.215
l__unnamed_cfstring_.215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.214
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.217:                             ; @.str.217
	.asciz	"me.lau.atria.edit.hs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.218
l__unnamed_cfstring_.218:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.217
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"Edit Page Dots"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"me.lau.atria.edit.pagedot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"Edit Page Labels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"me.lau.atria.edit.label"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"showBackground"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"Edit Background Blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"me.lau.atria.edit.blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.243:                             ; @.str.243
	.asciz	"Edit Dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.244
l__unnamed_cfstring_.244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.243
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.246:                             ; @.str.246
	.asciz	"me.lau.atria.edit.dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.247
l__unnamed_cfstring_.247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.246
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.249:                             ; @.str.249
	.asciz	"me.lau.atria.edit."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.250
l__unnamed_cfstring_.250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.249
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.252
_OBJC_SELECTOR_REFERENCES_.252:
	.quad	l_OBJC_METH_VAR_NAME_.251

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.255
l__unnamed_cfstring_.255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.254
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"stringByReplacingOccurrencesOfString:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.258"
_OBJC_CLASSLIST_REFERENCES_$_.258:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	"toggleEditView:withTargetLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.260
_OBJC_SELECTOR_REFERENCES_.260:
	.quad	l_OBJC_METH_VAR_NAME_.259

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"hideFolderIconBG"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.263
l__unnamed_cfstring_.263:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.262
	.quad	16                              ; 0x10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.264"
_OBJC_CLASSLIST_REFERENCES_$_.264:
	.quad	_OBJC_CLASS_$_UIView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.265"
_OBJC_CLASSLIST_REFERENCES_$_.265:
	.quad	_OBJC_CLASS_$_NSPredicate

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"B24@?0@8@\"NSDictionary\"16"

	.private_extern	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l" ; @"__block_descriptor_32_e25_B24\01?0\018\01\22NSDictionary\2216l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"
	.p2align	3, 0x0
"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.266
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.268
_OBJC_SELECTOR_REFERENCES_.268:
	.quad	l_OBJC_METH_VAR_NAME_.267

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.269:              ; @OBJC_METH_VAR_NAME_.269
	.asciz	"predicateWithBlock:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.270
_OBJC_SELECTOR_REFERENCES_.270:
	.quad	l_OBJC_METH_VAR_NAME_.269

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"filteredArrayUsingPredicate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.272
_OBJC_SELECTOR_REFERENCES_.272:
	.quad	l_OBJC_METH_VAR_NAME_.271

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.274
_OBJC_SELECTOR_REFERENCES_.274:
	.quad	l_OBJC_METH_VAR_NAME_.273

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.275"
_OBJC_CLASSLIST_REFERENCES_$_.275:
	.quad	_OBJC_CLASS_$_NSMutableSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

	.section	__TEXT,__cstring,cstring_literals
l_.str.280:                             ; @.str.280
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_40_ea8_32s_e5_v8?0l" ; @"__block_descriptor_40_ea8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_ea8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_ea8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_ea8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_ea8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_ea8_32s@AUTH(ia,0,addr)
	.quad	l_.str.280
	.quad	256                             ; 0x100

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_54a21c86iPPcS0_
	.no_dead_strip	__ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector
	.no_dead_strip	__ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
