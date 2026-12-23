; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 42: sector 1438, el segundo arranque: se copia a si mismo
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c200


; ======================================================================
; CODIGO 0xc200..0xc20e  (14 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== SEGUNDO ARRANQUE =====
; ----------------------------------------------------------------------
ipl2:		; Se copia a C01F, donde estaba el sector 0, y salta alli
	ld hl,0c21fh		;c200
	ld de,0c01fh		;c203
	ld bc,000e0h		;c206
	ldir		;c209   ; copia
	jp 0c01fh		;c20b

; ----------------------------------------------------------------------
; DATOS bpb2: Un trozo de la descripcion del disquete, copiado del sector 0.
;   No se usa
;   0xc20e..0xc21f  (17 bytes)
DATA_bpb2:
	defb 001h,000h,002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c20e  ...p............
	defb 0d0h	; c21e
