; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 02: residente: disco, mandos y textos de los circuitos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc039  (57 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TABLA DE ENTRADAS =====
; ----------------------------------------------------------------------
r_lee_4000:		; Lee el modulo A del disquete en 0x4000
	jp lee_4000		;c000   ; lee_4000: Destino 4000
r_lee_6000:		; Lee el modulo A en 0x6000
	jp lee_6000		;c003   ; lee_6000: Destino 6000
r_lee_8000:		; Lee el modulo A en 0x8000
	jp lee_8000		;c006   ; lee_8000: Destino 8000
r_lee_a000:		; Lee el modulo A en 0xA000
	jp lee_a000		;c009   ; lee_a000: Destino A000
r_fila:		; Fila A del teclado
	jp fila		;c00c   ; fila: Elige la fila en el puerto AA y la lee del A9
r_boton:		; Como GTTRIG: acarreo si el boton A esta suelto
	jp boton		;c00f   ; boton: 1 y 3, los del mando 1
r_mando:		; Como GTSTCK: direccion del mando A
	jp mando		;c012   ; mando: 0, los cursores
r_busca_fm:		; Busca el MSX-MUSIC
	jp busca_fm		;c015   ; busca_fm: Primero "APRL" y luego "PAC2", y si es uno interno le enciende los pue
r_presenta:		; Pantalla de "namco PRESENTS"
	jp presenta		;c018   ; presenta: SCREEN 2 a mano
r_presenta2:		; La misma, repetida
	jp presenta		;c01b   ; presenta: SCREEN 2 a mano
r_mandos_inicio:		; Que botones vuelven a contar aunque sigan apretados
	jp mandos_inicio		;c01e   ; mandos_inicio: Guarda la mascara y olvida lo que estaba apretado
r_teclas1:		; Jugador 1 por el teclado
	jp teclas1		;c021   ; teclas1: Cursores, espacio, SHIFT y ESC
r_teclas2:		; Jugador 2 por el teclado
	jp teclas2		;c024   ; teclas2: F, T, G y V por cursores, y X y Z por botones
r_mando1:		; Jugador 1 por el mando 1
	jp mando1		;c027   ; mando1: Direccion y dos botones del mando 1, en un byte
r_mando2:		; Jugador 2 por el mando 2
	jp mando2		;c02a   ; mando2: Lo mismo con el mando 2
r_carrera_4000:		; Como C000, para la carrera: antes devuelve la interrupcion a la BIOS
	jp carrera_4000		;c02d   ; carrera_4000: Destino 4000
r_carrera_6000:		; Como C003, para la carrera
	jp carrera_6000		;c030   ; carrera_6000: Destino 6000
r_carrera_8000:		; Como C006, para la carrera; nadie la llama
	jp carrera_8000		;c033   ; carrera_8000: Destino 8000
r_carrera_a000:		; Como C009, para la carrera; nadie la llama
	jp carrera_a000		;c036   ; carrera_a000: Destino A000

; ----------------------------------------------------------------------
; DATOS resto_c039: Siete bytes que nadie lee
;   0xc039..0xc040  (7 bytes)
DATA_resto_c039:
	defb 074h,008h,006h,08eh,0c0h,0b4h,049h	; c039

; ----------------------------------------------------------------------
; DATOS chip_fm: 0xFF: no hay MSX-MUSIC; si no, su ranura
;   0xc040..0xc041  (1 bytes)
DATA_chip_fm:
	defb 000h	; c040

; ----------------------------------------------------------------------
; DATOS p_circuitos: Los 16 circuitos
;   0xc041..0xc061  (32 bytes)
DATA_p_circuitos:
	defw 0c2e8h,0c314h,0c330h,0c35bh,0c379h,0c3a3h,0c3b6h,0c3cah	; c041
	defw 0c3f4h,0c41ah,0c445h,0c460h,0c489h,0c4a6h,0c4c0h,0c4ebh	; c051

; ----------------------------------------------------------------------
; DATOS p_coches: Los 12 coches
;   0xc061..0xc079  (24 bytes)
DATA_p_coches:
	defw 0c513h,0c528h,0c53dh,0c552h,0c567h,0c57ch	; c061
	defw 0c591h,0c5a6h,0c5bbh,0c5d0h,0c5e5h,0c5fah	; c06d

; ----------------------------------------------------------------------
; DATOS p_pilotos: Los 24 pilotos
;   0xc079..0xc07b  (2 bytes)
DATA_p_pilotos:
	defb 00fh,0c6h	; c079

; ----------------------------------------------------------------------
; DATOS mando_repite: Botones que cuentan mientras esten apretados
;   0xc07b..0xc07c  (1 bytes)
DATA_mando_repite:
	defb 000h	; c07b

; ======================================================================
; CODIGO 0xc07c..0xc133  (183 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DISQUETE =====
; ----------------------------------------------------------------------
sin_interrupcion:		; H.TIMI a `ret`, y H.KEYI como estaba: para leer el disquete
	di			;c07c
	push hl			;c07d
	ld hl,0c9c9h		;c07e
	ld (0fd9fh),hl		;c081   ; 0xFD9F H.TIMI
	ld hl,(0d04eh)		;c084   ; 0xD04E H.KEYI de antes
	ld (0fd9ah),hl		;c087   ; 0xFD9A H.KEYI
	ld hl,(0d050h)		;c08a   ; 0xD050 H.KEYI de antes, 2
	ld (0fd9ch),hl		;c08d   ; 0xFD9C H.KEYI, 2
	pop hl			;c090
	ei			;c091
	ret			;c092
carrera_4000:		; Destino 4000
	call sin_interrupcion		;c093   ; sin_interrupcion: H.TIMI a `ret`, y H.KEYI como estaba
	ld de,04000h		;c096
	jr lee_modulo		;c099   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
carrera_6000:		; Destino 6000
	call sin_interrupcion		;c09b   ; sin_interrupcion: H.TIMI a `ret`, y H.KEYI como estaba
	ld de,06000h		;c09e
	jr lee_modulo		;c0a1   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
carrera_8000:		; Destino 8000
	call sin_interrupcion		;c0a3   ; sin_interrupcion: H.TIMI a `ret`, y H.KEYI como estaba
	ld de,08000h		;c0a6
	jr lee_modulo		;c0a9   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
carrera_a000:		; Destino A000
	call sin_interrupcion		;c0ab   ; sin_interrupcion: H.TIMI a `ret`, y H.KEYI como estaba
	ld de,0a000h		;c0ae
	jr lee_modulo		;c0b1   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
lee_4000:		; Destino 4000
	ld de,04000h		;c0b3
	jr lee_modulo		;c0b6   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
lee_6000:		; Destino 6000
	ld de,06000h		;c0b8
	jr lee_modulo		;c0bb   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
lee_8000:		; Destino 8000
	ld de,08000h		;c0bd
	jr lee_modulo		;c0c0   ; lee_modulo: Espera un poco, calla el PSG y lee el modulo A en DE
lee_a000:		; Destino A000
	ld de,0a000h		;c0c2
lee_modulo:		; Espera un poco, calla el PSG y lee el modulo A en DE; acarreo si ha fallado, y quien llama lo repite
	push bc			;c0c5
	ld c,080h		;c0c6
lee_modulo_C0C8:
	ld b,000h		;c0c8
lee_modulo_C0CA:
	djnz lee_modulo_C0CA		;c0ca   ; una vuelta de 256
	dec c			;c0cc
	jr nz,lee_modulo_C0C8		;c0cd   ; lee_modulo_C0C8
	pop bc			;c0cf
lee_modulo2:		; Los tres volumenes a cero
	push af			;c0d0
	ld a,008h		;c0d1
	out (0a0h),a		;c0d3   ; registro del PSG
	xor a			;c0d5
	out (0a1h),a		;c0d6   ; a 0
	ld a,009h		;c0d8
	out (0a0h),a		;c0da   ; registro del PSG
	xor a			;c0dc
	out (0a1h),a		;c0dd   ; a 0
	ld a,00ah		;c0df
	out (0a0h),a		;c0e1   ; registro del PSG
	xor a			;c0e3
	out (0a1h),a		;c0e4   ; a 0
	pop af			;c0e6
	push af			;c0e7
	ld c,01ah		;c0e8
	call bdos		;c0ea   ; bdos: Llama al BDOS con la rutina de error cambiada por la suya
	pop af			;c0ed
	ld h,000h		;c0ee   ; HL = A
	ld l,a			;c0f0
	add hl,hl			;c0f1   ; el modulo por 16 sectores
	add hl,hl			;c0f2   ; x4
	add hl,hl			;c0f3   ; x8
	add hl,hl			;c0f4   ; x16
	ld de,00010h		;c0f5
	add hl,de			;c0f8
	ex de,hl			;c0f9   ; cambia DE y HL
	ld hl,01000h		;c0fa   ; H = 16 sectores, L = unidad A
	ld c,02fh		;c0fd
bdos:		; Llama al BDOS con la rutina de error cambiada por la suya
	push hl			;c0ff
	ld hl,(0f323h)		;c100   ; 0xF323 rutina de error del disco
	ld (0c137h),hl		;c103   ; 0xC137 rutina de error de antes
	ld hl,0c133h		;c106
	ld (0f323h),hl		;c109   ; 0xF323 rutina de error del disco
	ld hl,0c139h		;c10c   ; 0xC139 codigo del error
	ld (hl),000h		;c10f
	pop hl			;c111
	ld (0c135h),sp		;c112   ; 0xC135 pila guardada
	call 0da00h		;c116   ; BDOS
	jr bdos_bien		;c119   ; bdos_bien: Sin acarreo
bdos_error:		; Aqui vuelve el disco si falla: recupera la pila y pone el acarreo
	ld sp,(0c135h)		;c11b   ; 0xC135 pila guardada
	ld a,c			;c11f
	ld (0c139h),a		;c120   ; 0xC139 codigo del error
	scf			;c123   ; acarreo
	jr bdos_sale		;c124   ; bdos_sale: Devuelve la rutina de error de antes
bdos_bien:		; Sin acarreo
	or a			;c126
bdos_sale:		; Devuelve la rutina de error de antes
	push hl			;c127
	ld hl,(0c137h)		;c128   ; 0xC137 rutina de error de antes
	ld (0f323h),hl		;c12b   ; 0xF323 rutina de error del disco
	pop hl			;c12e
	ld a,(0c139h)		;c12f   ; 0xC139 codigo del error
	ret			;c132

; ----------------------------------------------------------------------
; DATOS p_bdos_error: Puntero a C11B, lo que se pone en F323
;   0xc133..0xc135  (2 bytes)
DATA_p_bdos_error:
	defb 01bh,0c1h	; c133

; ----------------------------------------------------------------------
; DATOS v_bdos: Pila guardada, rutina de error guardada y codigo del error
;   0xc135..0xc13a  (5 bytes)
DATA_v_bdos:
	defb 000h,000h,000h,000h,000h	; c135

; ======================================================================
; CODIGO 0xc13a..0xc1b4  (122 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TECLADO Y MANDOS =====
; ----------------------------------------------------------------------
fila:		; Elige la fila en el puerto AA y la lee del A9
	di			;c13a
	ld c,a			;c13b
	in a,(0aah)		;c13c
	and 0f0h		;c13e   ; los cuatro bits de arriba
	add a,c			;c140
	out (0aah),a		;c141
	in a,(0a9h)		;c143
	ei			;c145
	ret			;c146
boton:		; 1 y 3, los del mando 1; 2 y 4, los del mando 2; 0, el espacio
	dec a			;c147
	jp p,boton_mando		;c148   ; boton_mando: El bit 4 o el 5 del registro 14
	call fila8		;c14b   ; fila8: Fila 8 del teclado
	and 001h		;c14e   ; par o impar
	jr boton_mira_C163		;c150   ; boton_mira_C163
boton_mando:		; El bit 4 o el 5 del registro 14
	push af			;c152
	and 001h		;c153   ; par o impar
	call psg_mando		;c155   ; psg_mando: Elige el mando en el registro 15 y lee el 14
	pop bc			;c158
	dec b			;c159
	dec b			;c15a
	ld b,010h		;c15b
	jp m,boton_mira		;c15d   ; boton_mira: Acarreo si esta suelto
	ld b,020h		;c160   ; 32
boton_mira:		; Acarreo si esta suelto
	and b			;c162
boton_mira_C163:
	sub 001h		;c163
	sbc a,a			;c165
	ret			;c166
mando:		; 0, los cursores; 1 y 2, los mandos
	dec a			;c167
	jp p,mando_psg		;c168   ; mando_psg: Cuatro bits del registro 14
	call fila8		;c16b   ; fila8: Fila 8 del teclado
	rrca			;c16e   ; entre 8
	rrca			;c16f
	rrca			;c170
	rrca			;c171
	ld hl,0c1c4h		;c172
	jr mando_tabla		;c175   ; mando_tabla: De los cuatro bits a la direccion, 0 a 8
mando_psg:		; Cuatro bits del registro 14
	call psg_mando		;c177   ; psg_mando: Elige el mando en el registro 15 y lee el 14
	ld hl,0c1b4h		;c17a
mando_tabla:		; De los cuatro bits a la direccion, 0 a 8
	and 00fh		;c17d   ; 0 a 15
	ld e,a			;c17f   ; DE = A
	ld d,000h		;c180
	add hl,de			;c182
	ld a,(hl)			;c183
	ret			;c184
psg_mando:		; Elige el mando en el registro 15 y lee el 14
	di			;c185
	ld b,a			;c186
	ld a,00fh		;c187
	call psg_lee_a		;c189   ; psg_lee_a: Registro A
	dec b			;c18c
	jr z,psg_mando2		;c18d   ; psg_mando2: El 2
	and 0afh		;c18f
	or 003h		;c191
	jr psg_mando3		;c193   ; psg_mando3: Escribe el 15
psg_mando2:		; El 2
	and 0dfh		;c195
	or 04ch		;c197
psg_mando3:		; Escribe el 15
	out (0a1h),a		;c199
	call psg_lee		;c19b   ; psg_lee: Registro 14
	ei			;c19e
	ret			;c19f
fila8:		; Fila 8 del teclado: espacio y cursores
	di			;c1a0
	in a,(0aah)		;c1a1
	and 0f0h		;c1a3   ; los cuatro bits de arriba
	add a,008h		;c1a5
	out (0aah),a		;c1a7
	in a,(0a9h)		;c1a9
	ei			;c1ab
	ret			;c1ac
psg_lee:		; Registro 14
	ld a,00eh		;c1ad
psg_lee_a:		; Registro A
	out (0a0h),a		;c1af
	in a,(0a2h)		;c1b1
	ret			;c1b3

; ----------------------------------------------------------------------
; DATOS mando_dir: De los cuatro bits del mando a la direccion
;   0xc1b4..0xc1c4  (16 bytes)
DATA_mando_dir:
	defb 000h,005h,001h,000h,003h,004h,002h,003h,007h,006h,008h,007h,000h,005h,001h,000h	; c1b4  ................

; ----------------------------------------------------------------------
; DATOS fila8_dir: De los cuatro bits de los cursores a la direccion
;   0xc1c4..0xc1d4  (16 bytes)
DATA_fila8_dir:
	defb 000h,003h,005h,004h,001h,002h,000h,003h,007h,000h,006h,005h,008h,001h,007h,000h	; c1c4  ................

; ======================================================================
; CODIGO 0xc1d4..0xc2cd  (249 bytes)
; ======================================================================


mandos_inicio:		; Guarda la mascara y olvida lo que estaba apretado
	push af			;c1d4   ; guarda los registros
	push bc			;c1d5
	push de			;c1d6
	push hl			;c1d7
	ld (0c07bh),a		;c1d8   ; 0xC07B botones que repiten
	xor a			;c1db
	ld (0f3dbh),a		;c1dc   ; 0xF3DB CLIKSW
	ld hl,0c2e4h		;c1df
	ld b,004h		;c1e2
mandos_borra:		; Los cuatro mandos
	ld (hl),a			;c1e4
	inc hl			;c1e5
	djnz mandos_borra		;c1e6   ; mandos_borra: Los cuatro mandos
	pop hl			;c1e8
	pop de			;c1e9
	pop bc			;c1ea
	pop af			;c1eb
	ret			;c1ec
mando1:		; Direccion y dos botones del mando 1, en un byte
	push bc			;c1ed
	push de			;c1ee
	push hl			;c1ef
	ld a,001h		;c1f0
	call mando		;c1f2   ; mando: 0, los cursores
	call dir_bits		;c1f5   ; dir_bits: De la direccion 0 a 8 a un bit por sentido
	ld d,a			;c1f8
	ld a,001h		;c1f9
	call boton		;c1fb   ; boton: 1 y 3, los del mando 1
	inc a			;c1fe
	jr nz,mando1_b		;c1ff   ; mando1_b: Boton 1
	set 4,d		;c201
mando1_b:		; Boton 1
	ld a,003h		;c203
	call boton		;c205   ; boton: 1 y 3, los del mando 1
	inc a			;c208
	jr nz,mando1_c		;c209   ; mando1_c: Boton 2
	set 5,d		;c20b
mando1_c:		; Boton 2
	ld a,d			;c20d
	ld hl,0c2e4h		;c20e
	call recien		;c211   ; recien: Se queda con lo recien apretado, mas lo que la mascara deja repetir
	pop hl			;c214
	pop de			;c215
	pop bc			;c216
	ret			;c217
mando2:		; Lo mismo con el mando 2
	push bc			;c218
	push de			;c219
	push hl			;c21a
	ld a,002h		;c21b
	call mando		;c21d   ; mando: 0, los cursores
	call dir_bits		;c220   ; dir_bits: De la direccion 0 a 8 a un bit por sentido
	ld d,a			;c223
	ld a,002h		;c224
	call boton		;c226   ; boton: 1 y 3, los del mando 1
	inc a			;c229
	jr nz,mando2_b		;c22a   ; mando2_b: Boton 1
	set 4,d		;c22c
mando2_b:		; Boton 1
	ld a,004h		;c22e
	call boton		;c230   ; boton: 1 y 3, los del mando 1
	inc a			;c233
	jr nz,mando2_c		;c234   ; mando2_c: Boton 2
	set 5,d		;c236
mando2_c:		; Boton 2
	ld a,d			;c238
	ld hl,0c2e5h		;c239
	call recien		;c23c   ; recien: Se queda con lo recien apretado, mas lo que la mascara deja repetir
	pop hl			;c23f
	pop de			;c240
	pop bc			;c241
	ret			;c242
teclas1:		; Cursores, espacio, SHIFT y ESC
	push bc			;c243
	push de			;c244
	push hl			;c245
	ld a,000h		;c246
	call mando		;c248   ; mando: 0, los cursores
	call dir_bits		;c24b   ; dir_bits: De la direccion 0 a 8 a un bit por sentido
	ld d,a			;c24e
	ld a,008h		;c24f
	call fila		;c251   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 0,a		;c254
	jr nz,teclas1_b		;c256   ; teclas1_b: SHIFT
	set 4,d		;c258
teclas1_b:		; SHIFT
	ld a,006h		;c25a
	call fila		;c25c   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 0,a		;c25f
	jr nz,teclas1_c		;c261   ; teclas1_c: ESC
	set 5,d		;c263
teclas1_c:		; ESC
	ld a,007h		;c265
	call fila		;c267   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 2,a		;c26a
	jr nz,teclas1_d		;c26c   ; teclas1_d: A la mascara
	set 6,d		;c26e
teclas1_d:		; A la mascara
	ld a,d			;c270
	ld hl,0c2e6h		;c271
	call recien		;c274   ; recien: Se queda con lo recien apretado, mas lo que la mascara deja repetir
	pop hl			;c277
	pop de			;c278
	pop bc			;c279
	ret			;c27a
teclas2:		; F, T, G y V por cursores, y X y Z por botones
	push bc			;c27b
	push de			;c27c
	push hl			;c27d
	ld d,000h		;c27e
	ld a,003h		;c280
	call fila		;c282   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 3,a		;c285
	jr nz,teclas2_b		;c287   ; teclas2_b: G
	set 0,d		;c289
teclas2_b:		; G: derecha
	bit 4,a		;c28b
	jr nz,teclas2_c		;c28d   ; teclas2_c: La fila 5
	set 2,d		;c28f
teclas2_c:		; La fila 5
	ld a,005h		;c291
	call fila		;c293   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 1,a		;c296
	jr nz,teclas2_d		;c298   ; teclas2_d: V
	set 1,d		;c29a
teclas2_d:		; V: abajo
	bit 3,a		;c29c
	jr nz,teclas2_e		;c29e   ; teclas2_e: X
	set 3,d		;c2a0
teclas2_e:		; X
	bit 5,a		;c2a2
	jr nz,teclas2_f		;c2a4   ; teclas2_f: Z
	set 4,d		;c2a6
teclas2_f:		; Z
	bit 7,a		;c2a8
	jr nz,teclas2_g		;c2aa   ; teclas2_g: ESC, la misma tecla para los dos
	set 5,d		;c2ac
teclas2_g:		; ESC, la misma tecla para los dos
	ld a,007h		;c2ae
	call fila		;c2b0   ; fila: Elige la fila en el puerto AA y la lee del A9
	bit 2,a		;c2b3
	jr nz,teclas2_h		;c2b5   ; teclas2_h: A la mascara
	set 6,d		;c2b7
teclas2_h:		; A la mascara
	ld a,d			;c2b9
	ld hl,0c2e7h		;c2ba
	call recien		;c2bd   ; recien: Se queda con lo recien apretado, mas lo que la mascara deja repetir
	pop hl			;c2c0
	pop de			;c2c1
	pop bc			;c2c2
	ret			;c2c3
dir_bits:		; De la direccion 0 a 8 a un bit por sentido: 1 izquierda, 2 arriba, 4 derecha, 8 abajo
	ld h,000h		;c2c4   ; HL = A
	ld l,a			;c2c6
	ld de,0c2cdh		;c2c7
	add hl,de			;c2ca
	ld a,(hl)			;c2cb
	ret			;c2cc

; ----------------------------------------------------------------------
; DATOS t_dir_bits: Los nueve casos
;   0xc2cd..0xc2d6  (9 bytes)
DATA_t_dir_bits:
	defb 000h,002h,006h,004h,00ch,008h,009h,001h,003h	; c2cd  .........

; ======================================================================
; CODIGO 0xc2d6..0xc2e4  (14 bytes)
; ======================================================================


recien:		; Se queda con lo recien apretado, mas lo que la mascara deja repetir
	ld b,a			;c2d6
	xor (hl)			;c2d7
	and b			;c2d8
	ld (hl),b			;c2d9
	ld hl,0c07bh		;c2da   ; 0xC07B botones que repiten
	and (hl)			;c2dd
	ld c,a			;c2de
	ld a,(hl)			;c2df
	cpl			;c2e0   ; al reves
	and b			;c2e1
	or c			;c2e2
	ret			;c2e3

; ----------------------------------------------------------------------
; DATOS v_mandos: Lo ultimo leido de cada uno de los cuatro
;   0xc2e4..0xc2e8  (4 bytes)
DATA_v_mandos:
	defb 000h,000h,000h,000h	; c2e4

; ----------------------------------------------------------------------
; DATOS t_circuitos: Los 16: nombre, un byte con las poblaciones que recorre,
;   y las poblaciones separadas por `/`, hasta un 0. En katakana, pero se
;   pintan en hiragana
;   0xc2e8..0xc513  (555 bytes)

; ----------------------------------------------------------------------
; ===== CIRCUITOS, COCHES Y PILOTOS =====
; ----------------------------------------------------------------------
DATA_t_circuitos:
	defb 0b6h,0b2h,0bch,0deh,0aeh,0b3h,007h,0b5h,0b7h,0c5h,0dch,02fh,0d6h,0dbh,0ddh,02fh	; c2e8  .........../.../
	defb 0b1h,0cfh,0d0h,02fh,0d4h,0b8h,0bch,0cfh,02fh,0c0h,0c8h,0b6h,0deh,0bch,0cfh,02fh	; c2f8  .../..../....../
	defb 0b2h,0cch,0deh,0bdh,0b7h,02fh,0b6h,0bah,0deh,0bch,0cfh,000h,0c6h,0c1h,0c5h,0ddh	; c308  ...../..........
	defb 004h,0b6h,0bah,0deh,0bch,0cfh,02fh,0d0h,0d4h,0bbh,0deh,0b7h,02fh,0b5h,0b5h,0b2h	; c318  ....../...../...
	defb 0c0h,02fh,0b7h,0c0h,0b7h,0adh,0b3h,000h,0b7h,0adh,0b3h,0bch,0adh,0b3h,007h,0b6h	; c328  ./..............
	defb 0bah,0deh,0bch,0cfh,02fh,0d0h,0c5h,0cfh,0c0h,02fh,0d4h,0c2h,0bch,0dbh,02fh,0b8h	; c338  ..../..../..../.
	defb 0cfh,0d3h,0c4h,02fh,0b8h,0d9h,0d2h,02fh,0cch,0b8h,0b5h,0b6h,02fh,0b7h,0c0h,0b7h	; c348  .../.../..../...
	defb 0adh,0b3h,000h,0bbh,0ddh,0b2h,0ddh,005h,0b7h,0c0h,0b7h,0adh,0b3h,02fh,0cah,0b7h	; c358  ............./..
	defb 0deh,02fh,0b2h,0bdh,0deh,0d3h,02fh,0c4h,0afh,0c4h,0d8h,02fh,0b5h,0b5h,0bbh,0b6h	; c368  ./..../..../....
	defb 000h,0bbh,0ddh,0d6h,0b3h,007h,0b7h,0c0h,0b7h,0adh,0b3h,02fh,0d4h,0cfh,0b8h,0deh	; c378  .........../....
	defb 0c1h,02fh,0cbh,0dbh,0bch,0cfh,02fh,0cch,0b8h,0d4h,0cfh,02fh,0b5h,0b6h,0d4h,0cfh	; c388  ./..../..../....
	defb 02fh,0cbh,0d2h,0bch,0deh,02fh,0b5h,0b5h,0bbh,0b6h,000h,0bch,0bah,0b8h,003h,0cfh	; c398  /..../..........
	defb 0c2h,0d4h,0cfh,02fh,0c0h,0b6h,0cfh,0c2h,02fh,0c4h,0b8h,0bch,0cfh,000h,0d2h,0b2h	; c3a8  .../..../.......
	defb 0bch,0ddh,003h,0b5h,0b5h,0bbh,0b6h,02fh,0b7h,0aeh,0b3h,0c4h,02fh,0c5h,0bah,0deh	; c3b8  ......./..../...
	defb 0d4h,000h,0ceh,0b8h,0d8h,0b8h,007h,0b7h,0aeh,0b3h,0c4h,02fh,0c2h,0d9h,0b6h,0deh	; c3c8  .........../....
	defb 02fh,0cch,0b8h,0b2h,02fh,0b6h,0c5h,0bbh,0deh,0dch,02fh,0c4h,0d4h,0cfh,02fh,0bch	; c3d8  /.../...../.../.
	defb 0deh,0aeh,0b3h,0b4h,0c2h,02fh,0c6h,0b2h,0b6h,0deh,0c0h,000h,0c1h,0adh,0b3h,0b5h	; c3e8  ...../..........
	defb 0b3h,006h,0c5h,0bah,0deh,0d4h,02fh,0c5h,0b6h,0c2h,0b6h,0deh,0dch,02fh,0bdh,0dch	; c3f8  ....../....../..
	defb 02fh,0bah,0b3h,0cch,02fh,0cah,0c1h,0b5h,0b3h,0bch,0deh,02fh,0c4h,0b3h,0b7h,0aeh	; c408  /.../....../....
	defb 0b3h,000h,0c4h,0b3h,0d2h,0b2h,007h,0c5h,0bah,0deh,0d4h,02fh,0c4h,0d6h,0b6h,0dch	; c418  .........../....
	defb 02fh,0bch,0bdh,0deh,0b5h,0b6h,02fh,0cch,0bch,0deh,02fh,0bah,0deh,0c3h,0ddh,0cah	; c428  /...../.../.....
	defb 0deh,02fh,0d6h,0bah,0cah,0cfh,02fh,0c4h,0b3h,0b7h,0aeh,0b3h,000h,0b6h,0ddh,0b4h	; c438  ./..../.........
	defb 0c2h,004h,0c4h,0b3h,0b7h,0aeh,0b3h,02fh,0c0h,0b6h,0bbh,0b7h,02fh,0d5h,0bbh,0deh	; c448  ......./..../...
	defb 0dch,02fh,0c6h,0b2h,0b6h,0deh,0c0h,000h,0b7h,0c0h,0b6h,0ddh,0c4h,0b3h,006h,0c4h	; c458  ./..............
	defb 0b3h,0b7h,0aeh,0b3h,02fh,0b3h,0c2h,0c9h,0d0h,0d4h,02fh,0bch,0d7h,0b6h,0dch,02fh	; c468  ..../...../..../
	defb 0bah,0b5h,0d8h,0d4h,0cfh,02fh,0cch,0b8h,0bch,0cfh,02fh,0beh,0ddh,0c0h,0deh,0b2h	; c478  ...../..../.....
	defb 000h,0bch,0deh,0aeh,0b3h,0cah,0deh,0ddh,005h,0d0h,0c4h,02fh,0cbh,0c0h,0c1h,02fh	; c488  .........../.../
	defb 0b2h,0dch,0b7h,02fh,0b6h,0bch,0cfh,02fh,0beh,0ddh,0c0h,0deh,0b2h,000h,0c5h,0c5h	; c498  .../.../........
	defb 0bah,0deh,0b3h,004h,0c6h,0b2h,0b6h,0deh,0c0h,02fh,0b1h,0b7h,0c0h,02fh,0cbh,0dbh	; c4a8  ........./.../..
	defb 0bbh,0b7h,02fh,0b1h,0b5h,0d3h,0d8h,000h,0c4h,0b3h,0ceh,0b8h,007h,0beh,0ddh,0c0h	; c4b8  ../.............
	defb 0deh,0b2h,02fh,0b2h,0c1h,0c9h,0beh,0b7h,02fh,0d0h,0bdh,0deh,0bbh,0dch,02fh,0cah	; c4c8  ../...../...../.
	defb 0c5h,0cfh,0b7h,02fh,0d3h,0d8h,0b5h,0b6h,02fh,0c4h,0dch,0c0h,0deh,02fh,0b1h,0b5h	; c4d8  .../..../..../..
	defb 0d3h,0d8h,000h,0ceh,0afh,0b6h,0b2h,007h,0cah,0bah,0c0h,0deh,0c3h,02fh,0c4h,0b3h	; c4e8  ............./..
	defb 0d4h,0bah,02fh,0bbh,0afh,0ceh,0dfh,0dbh,02fh,0cch,0d7h,0c9h,02fh,0b5h,0cbh,0deh	; c4f8  ../...../.../...
	defb 0cbh,0dbh,02fh,0b8h,0bch,0dbh,02fh,0c8h,0d1h,0dbh,000h	; c508  ../.../....

; ----------------------------------------------------------------------
; DATOS t_coches: Los 12: 15 letras, y SPEED, GAS.C, PIT.T y B.D. SPEED solo
;   se ensena; los otros tres los usa la carrera (b08:95D2)
;   0xc513..0xc60f  (252 bytes)
DATA_t_coches:
	defb 0cch,0dbh,0b0h,0d7h,0a5h,036h,034h,031h,059h,031h,032h,020h,020h,020h,020h,09eh,08ch,0a0h,090h,09ch,000h	; c513  .....641Y12    ......
	defb 0c1h,0d9h,0c1h,0d9h,0a5h,0dbh,0b0h,0c4h,0deh,031h,039h,031h,039h,020h,020h,091h,0a0h,096h,088h,09bh,014h	; c528  .........1919  ......
	defb 0bah,0dbh,0ddh,0a5h,0b3h,0b2h,0d8h,0b0h,04dh,046h,031h,030h,043h,020h,020h,096h,091h,086h,0a0h,099h,00ah	; c53d  ........MF10C  ......
	defb 0b1h,0d9h,0cah,0deh,0d1h,0a5h,0bch,0ach,0c4h,0deh,0b0h,042h,049h,054h,038h,091h,082h,096h,088h,095h,00ah	; c552  ...........BIT8......
	defb 0b1h,0ddh,0bdh,0deh,0a5h,0dbh,0b0h,0c4h,0deh,04eh,04fh,031h,031h,030h,042h,085h,084h,08eh,0a0h,08ch,005h	; c567  .........NO110B......
	defb 0b7h,0ach,0d7h,0d2h,0d9h,0a5h,0dbh,0b0h,0c0h,0d8h,0b0h,031h,031h,034h,020h,084h,08eh,08ch,088h,091h,00ah	; c57c  ...........114 ......
	defb 0b5h,0b2h,0c4h,0deh,0ddh,0a5h,0cfh,0d9h,0c1h,043h,047h,032h,035h,036h,020h,08dh,09ch,085h,098h,094h,005h	; c591  .........CG256 ......
	defb 0cdh,0deh,0ddh,0c4h,0b3h,0a5h,0dbh,0b0h,0c4h,0deh,031h,038h,031h,038h,020h,094h,098h,094h,098h,099h,005h	; c5a6  ..........1818 ......
	defb 0c0h,0deh,0d7h,0c0h,0deh,0d7h,0a5h,0dbh,0b0h,0c4h,0deh,031h,039h,039h,039h,086h,0a0h,07dh,088h,08ah,014h	; c5bb  ...........1999..}...
	defb 0d0h,0ddh,0c5h,0c3h,0deh,0a5h,0dbh,0b0h,0c4h,0deh,038h,039h,034h,020h,020h,086h,0a0h,082h,088h,08fh,00ah	; c5d0  ..........894  ......
	defb 0b6h,0ddh,0c0h,0deh,0a5h,0cfh,0b8h,0d7h,04eh,051h,032h,042h,020h,020h,020h,0a0h,098h,094h,098h,09dh,000h	; c5e5  ........NQ2B   ......
	defb 0d7h,0d1h,0b0h,0d9h,0a5h,0c0h,0deh,0ddh,0ceh,0deh,0b0h,0d9h,052h,043h,020h,08fh,08eh,07dh,090h,096h,005h	; c5fa  ............RC ..}...

; ----------------------------------------------------------------------
; DATOS t_pilotos: Los 24, a seis letras, dos por coche
;   0xc60f..0xc69f  (144 bytes)
DATA_t_pilotos:
	defb 0cch,0dfh,0dbh,0cah,0dfh,0ddh	; c60f
	defb 0cfh,0ddh,0bbh,0deh,0b2h,020h	; c615
	defb 0c5h,0b6h,0bbh,0c4h,020h,020h	; c61b
	defb 0b1h,0b2h,0c1h,020h,020h,020h	; c621
	defb 0cch,0deh,0b0h,0c1h,0ach,0ddh	; c627
	defb 0c1h,0b1h,0c9h,0b0h,0beh,0deh	; c62d
	defb 0bah,0b2h,0bah,0b8h,020h,020h	; c633
	defb 0cah,0c3h,0c5h,020h,020h,020h	; c639
	defb 0b1h,0d9h,0cah,0deh,0b2h,0c4h	; c63f
	defb 0bah,0b0h,0cbh,0b0h,020h,020h	; c645
	defb 0b3h,0a8h,0b0h,0cbh,0afh,0b8h	; c64b
	defb 0c4h,0ddh,0c8h,0d9h,020h,020h	; c651
	defb 0b6h,0afh,0cah,0dfh,020h,020h	; c657
	defb 0b8h,0deh,0d9h,0c0h,0d0h,0ddh	; c65d
	defb 0cdh,0dfh,0b9h,020h,020h,020h	; c663
	defb 0c5h,0ddh,0c6h,0ddh,020h,020h	; c669
	defb 0c1h,0aah,0d8h,0b0h,0bdh,0deh	; c66f
	defb 0cbh,0dfh,0b0h,0c0h,0b0h,020h	; c675
	defb 0cfh,0b2h,0c3h,0a8h,020h,020h	; c67b
	defb 0cah,0deh,0c6h,0d7h,020h,020h	; c681
	defb 0cbh,0c5h,020h,020h,020h,020h	; c687
	defb 0cdh,0deh,0d9h,0b7h,0deh,02dh	; c68d
	defb 0b1h,0b8h,0cbh,0deh,020h,020h	; c693
	defb 0cbh,0deh,0c6h,0b0h,0d9h,020h	; c699

; ======================================================================
; CODIGO 0xc69f..0xc6b2  (19 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MSX-MUSIC =====
; ----------------------------------------------------------------------
busca_fm:		; Primero "APRL" y luego "PAC2", y si es uno interno le enciende los puertos (7FF6, bit 0)
	ld hl,0c73ah		;c69f
	call busca_texto		;c6a2   ; busca_texto: Busca cuatro letras de HL en 4018 de todas las ranuras
	ld (0c040h),a		;c6a5   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;c6a8
	jr z,$+23		;c6a9
	ld hl,07ff6h		;c6ab
	dec a			;c6ae
	push af			;c6af
	push hl			;c6b0
	rst 30h			;c6b1   ; CALLF: detras, ranura y direccion

; ----------------------------------------------------------------------
; DATOS callf_rdslt: Para CALLF: ranura 0, RDSLT
;   0xc6b2..0xc6b5  (3 bytes)
DATA_callf_rdslt:
	defb 000h,00ch,000h	; c6b2

; ======================================================================
; CODIGO 0xc6b5..0xc6bb  (6 bytes)
; ======================================================================


	or 001h		;c6b5
	ld e,a			;c6b7
	pop hl			;c6b8
	pop af			;c6b9
	rst 30h			;c6ba   ; CALLF: detras, ranura y direccion

; ----------------------------------------------------------------------
; DATOS callf_wrslt: Para CALLF: ranura 0, WRSLT
;   0xc6bb..0xc6be  (3 bytes)
DATA_callf_wrslt:
	defb 000h,014h,000h	; c6bb

; ======================================================================
; CODIGO 0xc6be..0xc71c  (94 bytes)
; ======================================================================


	jr busca_fm_ya		;c6be   ; busca_fm_ya: Fin
busca_fm_ext:		; Segundo intento
	ld hl,0c732h		;c6c0   ; 0xC732 tinta
	call busca_texto		;c6c3   ; busca_texto: Busca cuatro letras de HL en 4018 de todas las ranuras
	ld (0c040h),a		;c6c6   ; 0xC040 0xFF: sin MSX-MUSIC
busca_fm_ya:		; Fin
	ret			;c6c9
busca_texto:		; Busca cuatro letras de HL en 4018 de todas las ranuras; devuelve la ranura, o 0xFF
	xor a			;c6ca
	ld (0c742h),a		;c6cb   ; 0xC742 ranura que se prueba
	ld de,0fcc1h		;c6ce   ; 0xFCC1 EXPTBL
busca_prim:		; Una ranura primaria
	ld a,(de)			;c6d1
	inc de			;c6d2
	and 080h		;c6d3   ; el bit 7
	jr nz,busca_exp		;c6d5   ; busca_exp: Expandida
	call compara_rom		;c6d7   ; compara_rom: Compara cuatro letras
	jr c,busca_otra		;c6da   ; busca_otra: La primaria siguiente, hasta la 3
busca_esta:		; La ha encontrado
	ld a,(0c742h)		;c6dc   ; 0xC742 ranura que se prueba
	or a			;c6df
	ret			;c6e0
busca_nada:		; Ninguna
	ld a,0ffh		;c6e1
	scf			;c6e3   ; acarreo
	ret			;c6e4
busca_exp:		; Expandida: sus cuatro
	ld a,(0c742h)		;c6e5   ; 0xC742 ranura que se prueba
	or 080h		;c6e8
	ld (0c742h),a		;c6ea   ; 0xC742 ranura que se prueba
	ld b,004h		;c6ed
busca_sec:		; Una secundaria
	call compara_rom		;c6ef   ; compara_rom: Compara cuatro letras
	jr nc,busca_esta		;c6f2   ; busca_esta: La ha encontrado
	ld a,(0c742h)		;c6f4   ; 0xC742 ranura que se prueba
	add a,004h		;c6f7
	ld (0c742h),a		;c6f9   ; 0xC742 ranura que se prueba
	djnz busca_sec		;c6fc   ; busca_sec: Una secundaria
busca_otra:		; La primaria siguiente, hasta la 3
	ld a,(0c742h)		;c6fe   ; 0xC742 ranura que se prueba
	and 003h		;c701   ; 0 a 3
	cp 003h		;c703
	jr z,busca_nada		;c705   ; busca_nada: Ninguna
	inc a			;c707
	ld (0c742h),a		;c708   ; 0xC742 ranura que se prueba
	jr busca_prim		;c70b   ; busca_prim: Una ranura primaria
compara_rom:		; Compara cuatro letras
	push bc			;c70d
	push de			;c70e
	push hl			;c70f
	ex de,hl			;c710   ; cambia DE y HL
	ld hl,04018h		;c711
	ld b,004h		;c714
compara_letra:		; Una, leida con RDSLT
	ld a,(0c742h)		;c716   ; 0xC742 ranura que se prueba
	push bc			;c719
	push de			;c71a
	rst 30h			;c71b   ; CALLF: detras, ranura y direccion

; ----------------------------------------------------------------------
; DATOS callf_rdslt2: Para CALLF: ranura 0, RDSLT
;   0xc71c..0xc71f  (3 bytes)
DATA_callf_rdslt2:
	defb 000h,00ch,000h	; c71c

; ======================================================================
; CODIGO 0xc71f..0xc732  (19 bytes)
; ======================================================================


	pop de			;c71f
	ld b,a			;c720
	ld a,(de)			;c721
	cp b			;c722
	pop bc			;c723
	jr nz,compara_no		;c724   ; compara_no: No es
	inc de			;c726
	inc hl			;c727
	djnz $-18		;c728   ; y otro
	or a			;c72a
	jr compara_fin		;c72b   ; compara_fin: Con acarreo si no es
compara_no:		; No es
	scf			;c72d   ; acarreo
compara_fin:		; Con acarreo si no es
	pop hl			;c72e
	pop de			;c72f
	pop bc			;c730
	ret			;c731

; ----------------------------------------------------------------------
; DATOS t_aprlopll: "APRLOPLL": solo mira las cuatro primeras
;   0xc732..0xc73a  (8 bytes)
DATA_t_aprlopll:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; c732  APRLOPLL

; ----------------------------------------------------------------------
; DATOS t_pac2opll: "PAC2OPLL", el FM-PAC
;   0xc73a..0xc742  (8 bytes)
DATA_t_pac2opll:
	defb 050h,041h,043h,032h,04fh,050h,04ch,04ch	; c73a  PAC2OPLL

; ----------------------------------------------------------------------
; DATOS v_ranura: La ranura que se prueba
;   0xc742..0xc743  (1 bytes)
DATA_v_ranura:
	defb 000h	; c742

; ======================================================================
; CODIGO 0xc743..0xc7b1  (110 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== NAMCO PRESENTS =====
; ----------------------------------------------------------------------
presenta:		; SCREEN 2 a mano: borra, pone el logotipo de Namco y "PRESENTS" y lo deja ahi mientras se carga lo demas
	call presenta_vdp		;c743   ; presenta_vdp: Los ocho primeros registros
	xor a			;c746
	ld hl,00000h		;c747
	ld bc,01800h		;c74a
	call 00056h		;c74d   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	xor a			;c750
	ld hl,02000h		;c751
	ld bc,01800h		;c754
	call 00056h		;c757   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld a,0ffh		;c75a
	ld hl,01800h		;c75c
	ld bc,00300h		;c75f
	call 00056h		;c762   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld hl,0c7c1h		;c765
	ld de,01940h		;c768
	ld bc,00040h		;c76b
	call 0005ch		;c76e   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld hl,0c7b9h		;c771
	ld de,019cch		;c774
	ld bc,00008h		;c777
	call 0005ch		;c77a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld hl,0c801h		;c77d
	ld bc,00120h		;c780
	ld de,00800h		;c783
	call 0005ch		;c786   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld a,080h		;c789
	ld hl,02800h		;c78b
	ld bc,000e0h		;c78e
	call 00056h		;c791   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld a,0f0h		;c794
	ld hl,028e0h		;c796
	ld bc,00040h		;c799
	call 00056h		;c79c   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ret			;c79f
presenta_vdp:		; Los ocho primeros registros
	ld hl,0c7b1h		;c7a0
	ld bc,00800h		;c7a3
presenta_vdp2:		; Uno
	push bc			;c7a6
	ld b,(hl)			;c7a7
	call 00047h		;c7a8   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;c7ab
	inc hl			;c7ac
	inc c			;c7ad
	djnz presenta_vdp2		;c7ae   ; presenta_vdp2: Uno
	ret			;c7b0

; ----------------------------------------------------------------------
; DATOS presenta_r: Registros 0 a 7
;   0xc7b1..0xc7b9  (8 bytes)
DATA_presenta_r:
	defb 002h,022h,006h,0ffh,003h,038h,007h,000h	; c7b1  ."...8..

; ----------------------------------------------------------------------
; DATOS presenta_t: "PRESENTS", en casillas
;   0xc7b9..0xc7c1  (8 bytes)
DATA_presenta_t:
	defb 01ch,01dh,01eh,01fh,020h,021h,022h,023h	; c7b9  .... !"#

; ----------------------------------------------------------------------
; DATOS presenta_n: El logotipo: dos filas de 32 casillas
;   0xc7c1..0xc801  (64 bytes)
DATA_presenta_n:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,001h,004h,005h,008h,009h,00ch,00dh,010h,011h,014h,015h,018h,019h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7c1  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,003h,006h,007h,00ah,00bh,00eh,00fh,012h,013h,016h,017h,01ah,01bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7e1  ................................

; ----------------------------------------------------------------------
; DATOS presenta_d: 36 casillas de 8 x 8
;   0xc801..0xc921  (288 bytes)
DATA_presenta_d:
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h	; c801  ........
	defb 0fch,0feh,0ffh,0ffh,00fh,00fh,00fh,00fh	; c809  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; c811  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; c819  ........
	defb 003h,003h,003h,003h,000h,000h,003h,007h	; c821  ........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh	; c829  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,007h,003h	; c831  ........
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh	; c839  ........
	defb 0f0h,0f8h,0fch,0fch,0fch,0fch,0fch,0fch	; c841  ........
	defb 03fh,03fh,03fh,03fh,03ch,03ch,03ch,03ch	; c849  ????<<<<
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; c851  ........
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; c859  <<<<<<<<
	defb 0ffh,0ffh,0ffh,0ffh,03ch,03ch,03ch,03ch	; c861  ....<<<<
	defb 0f0h,0f8h,0fch,0fch,03ch,03ch,03ch,03ch	; c869  ....<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; c871  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; c879  <<<<<<<<
	defb 00fh,01fh,03fh,03fh,03ch,03ch,03ch,03ch	; c881  ..??<<<<
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; c889  ........
	defb 03ch,03ch,03ch,03ch,03fh,03fh,01fh,00fh	; c891  <<<<??..
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; c899  ........
	defb 0c0h,0c1h,0c3h,0c3h,003h,003h,003h,003h	; c8a1  ........
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h	; c8a9  ........
	defb 003h,003h,003h,003h,0c3h,0c3h,0c1h,0c0h	; c8b1  ........
	defb 0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh	; c8b9  ........
	defb 0fch,0feh,0ffh,0ffh,00fh,00fh,00fh,00fh	; c8c1  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8c9  ........
	defb 00fh,00fh,00fh,00fh,0ffh,0ffh,0feh,0fch	; c8d1  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8d9  ........
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,000h	; c8e1  ........
	defb 0fch,0c6h,0c6h,0ceh,0f8h,0dch,0ceh,000h	; c8e9  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; c8f1  ........
	defb 078h,0cch,0c0h,07ch,006h,0c6h,07ch,000h	; c8f9  x..|..|.
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; c901  ........
	defb 0c6h,0e6h,0f6h,0feh,0deh,0ceh,0c6h,000h	; c909  ........
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; c911  ~.......
	defb 078h,0cch,0c0h,07ch,006h,0c6h,07ch,000h	; c919  x..|..|.

; ----------------------------------------------------------------------
; DATOS resto_residente: Codigo de 8086 con llamadas a MS-DOS (CD 21): restos
;   del sector
;   0xc921..0xcc00  (735 bytes)
DATA_resto_residente:
	defb 0e8h,006h,000h,0ebh,0f5h,0b0h,03dh,0ebh,002h,032h,0c0h,0b9h,000h,001h,0f2h,0aeh	; c921  ......=..2......
	defb 0c3h,01eh,056h,050h,0b8h,000h,063h,0cdh,021h,083h,03ch,000h,074h,00eh,058h,050h	; c931  ..VP..c.!.<.t.XP
	defb 03ah,004h,072h,008h,046h,03ah,004h,076h,007h,046h,0ebh,0edh,033h,0c0h,0ebh,003h	; c941  :.r.F:.v.F..3...
	defb 033h,0c0h,040h,058h,05eh,01fh,0c3h,02eh,03ah,006h,00bh,03eh,072h,009h,02eh,03ah	; c951  3.@X^...:..>r..:
	defb 006h,00ch,03eh,077h,002h,02ch,020h,02eh,0ffh,01eh,0d1h,04bh,0c3h,051h,053h,0e8h	; c961  ..>w., ....K.QS.
	defb 044h,000h,08bh,0d9h,083h,0ebh,002h,03bh,0fbh,072h,032h,050h,051h,053h,0e8h,08dh	; c971  D........r2PQS..
	defb 0efh,05bh,083h,0c3h,002h,081h,0fbh,000h,080h,072h,004h,0f9h,0ebh,00ah,090h,0b1h	; c981  .[.......r......
	defb 004h,0d3h,0ebh,043h,0b4h,04ah,0cdh,021h,09ch,006h,08eh,006h,0c3h,040h,0e8h,07dh	; c991  ...C.J.!.....@.}
	defb 0efh,007h,09dh,059h,058h,073h,006h,0bah,0b4h,036h,0e9h,09fh,003h,0aah,026h,0c7h	; c9a1  ...YXs...6....&.
	defb 005h,000h,000h,05bh,059h,0c3h,006h,050h,08ch,0c0h,048h,08eh,0c0h,026h,0a1h,003h	; c9b1  ...[Y..P..H..&..
	defb 000h,0b1h,004h,0d3h,0e0h,08bh,0c8h,058h,007h,0c3h,01eh,08eh,01eh,0c3h,040h,080h	; c9c1  .......X......@.
	defb 03eh,071h,00ch,000h,01fh,074h,0f2h,0bah,0a5h,03fh,0b4h,03bh,0cdh,021h,032h,0c0h	; c9d1  >q...t...?...!2.
	defb 0e8h,083h,006h,0c3h,0a1h,0dah,040h,00bh,006h,0e0h,040h,0bah,048h,038h,075h,033h	; c9e1  ......@...@.H8u3
	defb 0beh,081h,000h,0e8h,0bfh,000h,03ch,00dh,074h,00fh,046h,0ach,03ch,03ah,075h,010h	; c9f1  ......<.t.F.<:u.
	defb 056h,0e8h,0b1h,000h,05eh,03ch,00dh,075h,007h,0e8h,0f7h,0fbh,0e8h,099h,000h,0c3h	; ca01  V...^<.u........
	defb 0e8h,0ach,004h,0f6h,006h,0bbh,042h,002h,075h,006h,0b4h,03bh,0cdh,021h,073h,0efh	; ca11  ......B.u....!s.
	defb 0bah,0dfh,039h,0e8h,071h,01ch,0c3h,0e8h,012h,000h,072h,00ch,0b4h,039h,0cdh,021h	; ca21  ..9.q.....r..9.!
	defb 073h,0f4h,0bah,001h,03ah,0e8h,0ech,005h,0e8h,05ch,01ch,0c3h,0beh,081h,000h,0e8h	; ca31  s...:....\......
	defb 073h,000h,03ch,00dh,074h,01eh,08bh,0d6h,0ach,0e8h,071h,000h,074h,009h,03ch,00dh	; ca41  s.<.t.....q.t.<.
	defb 075h,0f6h,0c6h,044h,0ffh,000h,0c3h,0c6h,044h,0ffh,000h,056h,0e8h,056h,000h,05eh	; ca51  u..D....D..V.V.^
	defb 03ch,00dh,074h,0f2h,0bah,078h,03ch,033h,0c0h,0f9h,0c3h,0e8h,0ceh,0ffh,072h,00eh	; ca61  <.t..x<3......r.
	defb 075h,006h,0b4h,03ah,0cdh,021h,073h,0f2h,0bah,053h,03ah,0e8h,0a6h,005h,0e8h,016h	; ca71  u..:.!s..S:.....
	defb 01ch,0c3h,0bfh,0a5h,03fh,08ah,0c2h,004h,040h,03ch,040h,075h,006h,002h,006h,0d7h	; ca81  ....?...@<@u....
	defb 040h,0feh,0c0h,0aah,08ah,026h,0c8h,040h,0b0h,03ah,0abh,006h,01fh,08bh,0f7h,0b4h	; ca91  @....&.@.:......
	defb 047h,0cdh,021h,072h,0dch,00eh,01fh,0c3h,052h,0bah,0abh,03ch,01eh,00eh,01fh,0e8h	; caa1  G.!r....R..<....
	defb 0eeh,01bh,01fh,05ah,0c3h,0ach,0e8h,004h,000h,074h,0fah,04eh,0c3h,03ch,020h,074h	; cab1  ...Z.....t.N.< t
	defb 0fbh,03ch,03dh,074h,0f7h,03ch,02ch,074h,0f3h,03ch,03bh,074h,0efh,03ch,009h,074h	; cac1  .<=t.<,t.<.t.<.t
	defb 0ebh,03ch,00ah,0c3h,0b9h,008h,000h,0ach,03ch,020h,074h,001h,0aah,0e2h,0f8h,0ach	; cad1  .<......< t.....
	defb 03ch,020h,074h,013h,08ah,0e0h,0a0h,011h,03eh,0aah,086h,0c4h,0aah,0b1h,002h,0ach	; cae1  < t.....>.......
	defb 03ch,020h,074h,003h,0aah,0e2h,0f8h,032h,0c0h,0aah,0c3h,0a6h,075h,0fch,080h,07ch	; caf1  < t....2....u..|
	defb 0ffh,000h,074h,0f6h,0ebh,0f5h,050h,0b0h,00dh,051h,057h,08bh,0fah,0b9h,0ffh,0ffh	; cb01  ..t...P..QW.....
	defb 006h,01eh,007h,0f2h,0aeh,0c6h,045h,0ffh,000h,007h,089h,016h,09eh,042h,0bah,01fh	; cb11  ......E......B..
	defb 035h,0e8h,07ch,01bh,0c6h,045h,0ffh,00dh,072h,004h,05fh,059h,058h,0c3h,00eh,01fh	; cb21  5.|..E..r._YX...
	defb 08eh,006h,0c3h,040h,0bah,090h,036h,026h,080h,03eh,0d2h,00ch,000h,074h,006h,0e8h	; cb31  ...@..6&.>...t..
	defb 099h,009h,0bah,0b1h,03bh,0e9h,004h,002h,050h,0b4h,02fh,038h,026h,0c7h,040h,074h	; cb41  ........P./8&.@t
	defb 004h,03ch,02fh,074h,002h,03ch,05ch,058h,0c3h,08ah,016h,05ch,000h,0e8h,022h,0ffh	; cb51  .</t.<\X...\..".
	defb 0e8h,05ch,003h,0f6h,006h,0bbh,042h,002h,075h,016h,0b4h,03bh,0cdh,021h,072h,010h	; cb61  .\....B.u....!r.
	defb 0e8h,0f1h,004h,0b0h,03fh,0bfh,05dh,000h,0b9h,00bh,000h,0f3h,0aah,032h,0c0h,0c3h	; cb71  ....?.]......2..
	defb 08bh,036h,012h,042h,04eh,08ah,044h,0ffh,080h,03eh,06fh,044h,000h,075h,005h,0e8h	; cb81  .6.BN.D..>oD.u..
	defb 0b6h,0ffh,074h,05ah,08bh,0ceh,08bh,0f2h,052h,03bh,0f1h,074h,013h,0ach,0e8h,090h	; cb91  ..tZ....R..t....
	defb 0fdh,074h,003h,046h,0ebh,0f3h,0e8h,09fh,0ffh,075h,0eeh,08bh,0d6h,04ah,0ebh,0e9h	; cba1  .t.F.....u...J..
	defb 08bh,0f2h,05ah,03bh,0f2h,074h,043h,08bh,0ceh,08bh,0f2h,03bh,0f1h,074h,012h,0c6h	; cbb1  ..Z..tC......t..
	defb 006h,06fh,044h,000h,0ach,0e8h,069h,0fdh,074h,0f1h,046h,0feh,006h,06fh,044h,0ebh	; cbc1  .oD...i.t.F..oD.
	defb 0eah,050h,0a0h,011h,03eh,038h,044h,001h,058h,074h,013h,08ah,044h,0ffh,03ch,03ah	; cbd1  .P..>8D.Xt..D.<:
	defb 074h,018h,080h,03eh,06fh,044h,000h,075h,007h,0e8h,05ch,0ffh,075h,002h,0f9h,0c3h	; cbe1  t..>oD.u..\.u...
	defb 0c6h,004h,000h,0b4h,03bh,0cdh,021h,073h,017h,0c3h,08ah,004h,0e8h,049h,0ffh	; cbf1  ......!s.....I.
