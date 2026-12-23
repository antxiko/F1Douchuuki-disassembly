; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 40: sector 0, el arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS bpb: Salto, "MSX IPL1" y la descripcion del disquete: 1.440 sectores,
;   9 por pista, dos caras
;   0xc000..0xc01e  (30 bytes)

; ----------------------------------------------------------------------
; ===== SECTOR DE ARRANQUE =====
; ----------------------------------------------------------------------
DATA_bpb:
	defb 0ebh,0feh,090h,04dh,053h,058h,020h,049h,050h,04ch,031h,000h,002h,002h,001h,000h	; c000  ...MSX IPL1.....
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc036  (24 bytes)
; ======================================================================


arranque:		; Entra dos veces: la primera sin acarreo y la segunda con el BDOS listo. Prepara la llamada y la RAM
	ret nc			;c01e   ; codigo de `jp`
	ld a,0c3h		;c01f
	ld hl,0f37dh		;c021
	ld (0dc00h),a		;c024   ; 0xDC00 `jp F37D`
	ld (0dc01h),hl		;c027
	ld hl,0dc00h		;c02a   ; 0xDC00 `jp F37D`
	ld (0da00h),a		;c02d   ; 0xDA00 `jp DC00`, la llamada al BDOS
	ld (0da01h),hl		;c030
	ld sp,hl			;c033
	jr $+18		;c034

; ----------------------------------------------------------------------
; DATOS parche1: Lo que se salta el `jr` de C034: ponia RAM en 4000 y 8000,
;   como hacen los Disk NG. Aqui lo hace el segundo arranque
;   0xc036..0xc046  (16 bytes)
DATA_parche1:
	defb 040h,0cdh,072h,0c0h,0cdh,024h,000h,021h,000h,080h,0cdh,072h,0c0h,0cdh,024h,000h	; c036  @.r..$.!...r..$.

; ======================================================================
; CODIGO 0xc046..0xc05f  (25 bytes)
; ======================================================================


arranque_C046:
	ld de,0c200h		;c046
	ld c,01ah		;c049
	call 0da00h		;c04b   ; BDOS
	ld de,0059eh		;c04e
	ld hl,00100h		;c051
	ld c,02fh		;c054
	call 0da00h		;c056   ; BDOS
	or a			;c059
	jr nz,$+13		;c05a
	jp 0c200h		;c05c

; ----------------------------------------------------------------------
; DATOS parche2: Otro trozo sin uso: ponia la BIOS en la pagina 0 y saltaba a
;   4000
;   0xc05f..0xc067  (8 bytes)
DATA_parche2:
	defb 026h,000h,0cdh,024h,000h,0c3h,000h,040h	; c05f  &..$...@

; ======================================================================
; CODIGO 0xc067..0xc096  (47 bytes)
; ======================================================================


arranque_C067:
	ld de,0c096h		;c067
	ld c,009h		;c06a
	call 0f37dh		;c06c   ; BDOS
	di			;c06f
arranque_C070:
	jr arranque_C070		;c070   ; arranque_C070
ranura_ram:		; Busca una ranura con RAM escribiendo en ella. Nadie la llama
	ld a,000h		;c072
	ld e,057h		;c074
	ld d,090h		;c076
ranura_ram_C078:
	push hl			;c078
	push de			;c079
	push af			;c07a
	call 00014h		;c07b   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	pop af			;c07e
	pop de			;c07f
	pop hl			;c080
	push hl			;c081
	push de			;c082
	push af			;c083
	call 0000ch		;c084   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	cp 057h		;c087
	jr z,ranura_ram_C092		;c089   ; ranura_ram_C092
	pop af			;c08b
	pop de			;c08c
	pop hl			;c08d
	inc a			;c08e
	dec d			;c08f
	jr nz,ranura_ram_C078		;c090   ; ranura_ram_C078
ranura_ram_C092:
	pop af			;c092
	pop de			;c093
	pop hl			;c094
	ret			;c095

; ----------------------------------------------------------------------
; DATOS t_boot_error: "Boot Error!! Please Reset." y el fin de linea; no lleva
;   `$`, asi que la funcion 9 sigue escribiendo lo que haya detras
;   0xc096..0xc0b3  (29 bytes)
DATA_t_boot_error:
	defb 042h,06fh,06fh,074h,020h,045h,072h,072h,06fh,072h,021h,021h,020h,050h,06ch,065h	; c096  Boot Error!! Ple
	defb 061h,073h,065h,020h,052h,065h,073h,065h,074h,00dh,00ah,02ah,07eh	; c0a6  ase Reset..*~

; ----------------------------------------------------------------------
; DATOS resto_msdos: Codigo de 8086 que se quedo en el sector: es del programa
;   con el que se preparo el disquete en un PC-98
;   0xc0b3..0xc200  (333 bytes)
DATA_resto_msdos:
	defb 004h,0c7h,007h,003h,000h,0e9h,007h,000h,08bh,05eh,004h,0c7h,007h,000h,000h,08bh	; c0b3  .........^......
	defb 05eh,00ah,08bh,076h,0f4h,0b1h,005h,0d3h,0e6h,080h,088h,000h,001h,080h,0e9h,044h	; c0c3  ^..v...........D
	defb 000h,08bh,05eh,00ah,08bh,076h,0f4h,0b1h,005h,0d3h,0e6h,080h,0a0h,000h,001h,070h	; c0d3  ..^..v.........p
	defb 0ffh,036h,09ch,065h,0b8h,032h,000h,0f7h,06eh,0eeh,003h,046h,008h,005h,02ch,000h	; c0e3  .6.e.2..n..F..,.
	defb 050h,0e8h,084h,02fh,083h,0c4h,004h,0b8h,019h,065h,050h,0b8h,032h,000h,0f7h,06eh	; c0f3  P../.....eP.2..n
	defb 0eeh,003h,046h,008h,005h,031h,000h,050h,0e8h,06dh,02fh,083h,0c4h,004h,08bh,05eh	; c103  ..F..1.P.m/....^
	defb 004h,0c7h,007h,000h,000h,0e9h,044h,000h,08bh,05eh,00ah,08bh,076h,0f4h,0b1h,005h	; c113  ......D..^..v...
	defb 0d3h,0e6h,080h,0a0h,000h,001h,070h,0ffh,036h,09ch,065h,0b8h,032h,000h,0f7h,06eh	; c123  ......p.6.e.2..n
	defb 0eeh,003h,046h,008h,005h,02ch,000h,050h,0e8h,03dh,02fh,083h,0c4h,004h,0b8h,01ch	; c133  ..F..,.P.=/.....
	defb 065h,050h,0b8h,032h,000h,0f7h,06eh,0eeh,003h,046h,008h,005h,031h,000h,050h,0e8h	; c143  eP.2..n..F..1.P.
	defb 026h,02fh,083h,0c4h,004h,08bh,05eh,004h,0c7h,007h,000h,000h,0ffh,076h,016h,0ffh	; c153  &/....^......v..
	defb 076h,00ah,0e8h,0c5h,02bh,083h,0c4h,004h,0ffh,046h,0eeh,0e9h,0d0h,0fdh,0e9h,0adh	; c163  v...+....F......
	defb 000h,0b8h,01fh,065h,050h,0b8h,032h,000h,08bh,05eh,00ch,0f7h,02fh,003h,046h,008h	; c173  ...eP.2..^../.F.
	defb 005h,031h,000h,050h,0e8h,0bch,02eh,083h,0c4h,004h,03dh,000h,000h,074h,003h,0e9h	; c183  .1.P......=..t..
	defb 00ah,000h,08bh,05eh,004h,0c7h,007h,000h,000h,0e9h,01ah,000h,083h,07eh,0f6h,001h	; c193  ...^.........~..
	defb 074h,003h,0e9h,00ah,000h,08bh,05eh,004h,0c7h,007h,003h,000h,0e9h,007h,000h,08bh	; c1a3  t.....^.........
	defb 05eh,004h,0c7h,007h,000h,000h,0e9h,065h,000h,08bh,05eh,004h,0c7h,007h,001h,000h	; c1b3  ^......e..^.....
	defb 0e9h,05bh,000h,08bh,05eh,004h,0c7h,007h,006h,000h,0e9h,051h,000h,0e9h,04eh,000h	; c1c3  .[..^......Q..N.
	defb 0e9h,04bh,000h,03dh,00ah,000h,075h,003h,0e9h,0cdh,0fch,07eh,003h,0e9h,01bh,000h	; c1d3  .K.=..u....~....
	defb 03dh,001h,000h,075h,003h,0e9h,02eh,0fch,03dh,002h,000h,075h,003h,0e9h,0d0h,0fbh	; c1e3  =..u....=..u....
	defb 03dh,008h,000h,075h,003h,0e9h,0c1h,0ffh,0e9h,0d2h,0ffh,03dh,00bh	; c1f3  =..u.......=.
