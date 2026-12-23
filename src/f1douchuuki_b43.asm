; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 43: sector 1438, el segundo arranque: carga el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c01f


; ======================================================================
; CODIGO 0xc01f..0xc0a1  (130 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CARGA DEL JUEGO =====
; ----------------------------------------------------------------------
ipl2_carga:		; Prepara la llamada al BDOS, pone RAM en 4000 y 8000 y lee 64 sectores desde el 16
	ld a,0c3h		;c01f
	ld hl,0f37dh		;c021
	ld (0dc00h),a		;c024   ; 0xDC00 `jp F37D`
	ld (0dc01h),hl		;c027
	ld hl,0dc00h		;c02a   ; 0xDC00 `jp F37D`
	ld (0da00h),a		;c02d   ; 0xDA00 `jp DC00`, la llamada al BDOS
	ld (0da01h),hl		;c030
	ld sp,hl			;c033
	ld h,000h		;c034
	call ipl2_ranura		;c036   ; ipl2_ranura: En que ranura esta la pagina de H
	ld h,040h		;c039
	push af			;c03b
	call 00024h		;c03c   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: cambia de ranura
	pop af			;c03f
	ld h,080h		;c040
	call 00024h		;c042   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: cambia de ranura
	ld de,04000h		;c045
	ld c,01ah		;c048
	call 0da00h		;c04a   ; BDOS
	ld de,00010h		;c04d
	ld hl,04000h		;c050
	ld c,02fh		;c053
	call 0da00h		;c055   ; BDOS
	or a			;c058
	jr nz,ipl2_error		;c059   ; ipl2_error: Escribe el mensaje y se para para siempre
	ld a,(0fcc1h)		;c05b   ; 0xFCC1 EXPTBL
	ld h,000h		;c05e
	call 00024h		;c060   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: cambia de ranura
	jp 04000h		;c063   ; b00 inicio: Reparte lo que ha venido detras
ipl2_error:		; Escribe el mensaje y se para para siempre
	ld de,0c0a1h		;c066
	ld c,009h		;c069
	call 0f37dh		;c06b   ; BDOS
	di			;c06e
ipl2_error_C06F:
	jr ipl2_error_C06F		;c06f   ; ipl2_error_C06F
ipl2_ranura:		; En que ranura esta la pagina de H: la primaria sale del puerto A8 y la secundaria de SLTTBL
	ld a,h			;c071
	rlca			;c072   ; los bits de arriba
	rlca			;c073
	and 003h		;c074   ; 0 a 3
	sub 004h		;c076
	neg		;c078   ; cambia el signo
	ld b,a			;c07a
	ld c,a			;c07b
	in a,(0a8h)		;c07c   ; ranuras
ipl2_gira:		; Gira hasta dejar la pagina en los dos bits de abajo
	rlca			;c07e   ; los bits de arriba
	rlca			;c07f
	djnz ipl2_gira		;c080   ; ipl2_gira: Gira hasta dejar la pagina en los dos bits de abajo
	and 003h		;c082   ; 0 a 3
	ld e,a			;c084   ; DE = A
	ld d,000h		;c085
	ld hl,0fcc1h		;c087   ; 0xFCC1 EXPTBL
	add hl,de			;c08a
	ld a,(hl)			;c08b
	and 080h		;c08c   ; el bit 7
	jr z,ipl2_gira2_C09F		;c08e   ; ipl2_gira2_C09F
	or e			;c090
	ld e,a			;c091
	inc hl			;c092
	inc hl			;c093
	inc hl			;c094
	inc hl			;c095
	ld b,c			;c096
	ld a,(hl)			;c097
	inc b			;c098
ipl2_gira_C099:
	rlca			;c099   ; los bits de arriba
ipl2_gira2:		; Lo mismo con la secundaria
	rlca			;c09a
	djnz ipl2_gira_C099		;c09b   ; ipl2_gira_C099
	and 00ch		;c09d
ipl2_gira2_C09F:
	or e			;c09f
	ret			;c0a0

; ----------------------------------------------------------------------
; DATOS t_boot_error2: "Boot Error!! Please Reset" y esta vez con su `$`
;   0xc0a1..0xc0bd  (28 bytes)
DATA_t_boot_error2:
	defb 042h,06fh,06fh,074h,020h,045h,072h,072h,06fh,072h,021h,021h,020h,050h,06ch,065h	; c0a1  Boot Error!! Ple
	defb 061h,073h,065h,020h,052h,065h,073h,065h,074h,00dh,00ah,024h	; c0b1  ase Reset..$

; ----------------------------------------------------------------------
; DATOS resto_ipl2: FF hasta el final de la pagina, y F4
;   0xc0bd..0xc200  (323 bytes)
DATA_resto_ipl2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0ed  ................
	defb 0ffh,0ffh,0ffh,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c0fd  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c10d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c11d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c12d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c13d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c14d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c15d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c16d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c17d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c18d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c19d  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1ad  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1bd  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1cd  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1dd  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1ed  ................
	defb 0f4h,0f4h,0f4h	; c1fd
