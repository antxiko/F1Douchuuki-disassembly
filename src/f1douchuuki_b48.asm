; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 48: lo comun de la carrera, copiado a D100
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d100


; ======================================================================
; CODIGO 0xd100..0xd397  (663 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ESTAMPAS =====
; ----------------------------------------------------------------------
estampa:		; Lee la estampa A (dos modulos, en 4000 y 6000), la pinta en SCREEN 5 y deja su programa en 7A00
	add a,a			;d100   ; x2
	add a,012h		;d101   ; la estampa n son los modulos 12 + 2n y 13 + 2n
	push af			;d103
	call 0826eh		;d104   ; b08 lee_en_4000: Lee el modulo A en 4000
	pop af			;d107
	inc a			;d108
	call 08277h		;d109   ; b08 lee_en_6000: Lee el modulo A en 6000
	call sprites_no_c		;d10c   ; sprites_no_c: Los apaga
	call apaga		;d10f   ; apaga: Apaga la pantalla
	call pon_screen5		;d112   ; pon_screen5: SCREEN 5, 192 lineas
	ld hl,04000h		;d115
	call pon_paleta_c		;d118   ; pon_paleta_c: Los 16 colores de HL
	ld de,04020h		;d11b
	ld hl,00000h		;d11e
	call vram_baja		;d121   ; vram_baja: Escritura en los 64 KB de abajo
estampa_byte:		; Descomprime: un byte repetido dos veces lleva detras cuantas mas
	ld a,(de)			;d124
	ld c,a			;d125
	out (098h),a		;d126   ; a la VRAM
	inc hl			;d128
	inc de			;d129
	ld a,(de)			;d12a
	cp c			;d12b
	call z,estampa_repite		;d12c   ; estampa_repite: Cuenta de 16 bits
	ld a,060h		;d12f
	cp h			;d131
	jr nz,estampa_byte		;d132   ; estampa_byte: Descomprime
	ei			;d134
	call enciende		;d135   ; enciende: La enciende
	ret			;d138
estampa_repite:		; Cuenta de 16 bits: cada 0 son 256 mas
	ld b,000h		;d139
	inc de			;d13b
estampa_cuenta:		; El byte de la cuenta
	ld a,(de)			;d13c
	inc de			;d13d
	or a			;d13e
	jr nz,estampa_cuenta2		;d13f   ; estampa_cuenta2: C, lo que falta
	inc b			;d141
	jp estampa_cuenta		;d142   ; estampa_cuenta: El byte de la cuenta
estampa_cuenta2:		; C, lo que falta
	ex af,af'			;d145   ; guarda A
	ld a,c			;d146
	ex af,af'			;d147   ; guarda A
	ld c,a			;d148
estampa_repite2:		; Una vez mas
	ex af,af'			;d149   ; guarda A
	out (098h),a		;d14a   ; a la VRAM
	inc hl			;d14c
	ex af,af'			;d14d   ; guarda A
	dec bc			;d14e
	ld a,b			;d14f   ; ¿BC = 0?
	or c			;d150
	ret z			;d151
	jp estampa_repite2		;d152   ; estampa_repite2: Una vez mas

; ----------------------------------------------------------------------
; ===== DOS PAGINAS =====
; ----------------------------------------------------------------------
cambia_pagina:		; La que se veia pasa a pintarse, y al reves
	di			;d155
	ld a,(0d00dh)		;d156   ; 0xD00D pagina que se ve
	xor 001h		;d159
	ld (0d00dh),a		;d15b   ; 0xD00D pagina que se ve
	ld a,(0d010h)		;d15e   ; 0xD010 0x40: que pagina se pinta
	xor 040h		;d161
	ld (0d010h),a		;d163   ; 0xD010 0x40: que pagina se pinta
	ei			;d166
	ret			;d167
ensena:		; Cambia de pagina en el proximo cuadro y espera a que pase
	call cambia_pagina		;d168   ; cambia_pagina: La que se veia pasa a pintarse, y al reves
	inc a			;d16b
	ld (0d00eh),a		;d16c   ; 0xD00E 1: esperando el cambio de pagina
ensena_espera:		; La interrupcion lo pone a 0
	ld a,(0d00eh)		;d16f   ; 0xD00E 1: esperando el cambio de pagina
	or a			;d172
	jr nz,ensena_espera		;d173   ; ensena_espera: La interrupcion lo pone a 0
	ld a,(0d00dh)		;d175   ; 0xD00D pagina que se ve
	call pon_pagina		;d178   ; pon_pagina: Las siete parejas de la pagina A
	ret			;d17b

; ----------------------------------------------------------------------
; ===== LA PISTA =====
; ----------------------------------------------------------------------
pinta_pista:		; La ventana: 23 filas de 12 casillas. DE, los tipos de fila; HL, donde; A, las casillas que va corrida
	ld b,017h		;d17c
	ld iy,06c99h		;d17e
	exx			;d182   ; cambia de registros
	add a,008h		;d183
	ld e,a			;d185
	exx			;d186   ; cambia de registros
pinta_fila:		; Una fila: su tipo dice de que piezas se compone, y su X donde empieza
	ld a,(de)			;d187
	ex af,af'			;d188   ; guarda A
	call vram_oculta		;d189   ; vram_oculta: Escritura en la pagina que no se ve
	ld a,b			;d18c
	exx			;d18d   ; cambia de registros
	dec a			;d18e
	ld hl,(0d015h)		;d18f   ; 0xD015 ventana: X de las filas
	add a,l			;d192
	ld l,a			;d193
	ld a,(hl)			;d194
	ex af,af'			;d195   ; guarda A
	ld l,a			;d196   ; HL = A
	ld h,000h		;d197
	add hl,hl			;d199   ; x2
	add hl,hl			;d19a   ; x4
	add hl,hl			;d19b   ; x8
	ld bc,06712h		;d19c
	add hl,bc			;d19f
	ex af,af'			;d1a0   ; guarda A
	sub e			;d1a1
	jr c,pinta_fila2		;d1a2   ; pinta_fila2: Lo que se sale por la izquierda
	xor a			;d1a4
pinta_fila2:		; Lo que se sale por la izquierda
	neg		;d1a5   ; cambia el signo
	push de			;d1a7
	ld d,a			;d1a8
	call piezas		;d1a9   ; piezas: Las piezas de una fila hasta llenar las 12 casillas
	pop de			;d1ac
	exx			;d1ad   ; cambia de registros
	inc de			;d1ae
	ld a,020h		;d1af
	add a,l			;d1b1   ; HL + A
	ld l,a			;d1b2
	jr nc,pinta_fila3		;d1b3   ; pinta_fila3: 32 casillas mas abajo
	inc h			;d1b5
pinta_fila3:		; 32 casillas mas abajo
	djnz pinta_fila		;d1b6   ; pinta_fila: Una fila
	ret			;d1b8
piezas:		; Las piezas de una fila hasta llenar las 12 casillas
	ld a,00ch		;d1b9
	ld (0d0a2h),a		;d1bb   ; 0xD0A2 casillas que faltan
piezas_otra:		; Una
	ld a,(hl)			;d1be
	push hl			;d1bf
	call pieza		;d1c0   ; pieza: Segun el valor
	pop hl			;d1c3
	inc hl			;d1c4
	ld a,(0d0a2h)		;d1c5   ; 0xD0A2 casillas que faltan
	or a			;d1c8
	jr nz,piezas_otra		;d1c9   ; piezas_otra: Una
	ret			;d1cb
pieza:		; Segun el valor: un color liso de 1 a 8 casillas, o una serie de casillas distintas
	ld e,00bh		;d1cc
	ld hl,0647ah		;d1ce
pieza_busca:		; Las once lisas
	cp (hl)			;d1d1
	jr c,lisa		;d1d2   ; lisa: Una pieza lisa
	inc hl			;d1d4
	dec e			;d1d5
	jr nz,pieza_busca		;d1d6   ; pieza_busca: Las once lisas
	ld e,007h		;d1d8
pieza_busca2:		; Las siete series
	cp (hl)			;d1da
	jr c,serie		;d1db   ; serie: Una serie
	inc hl			;d1dd
	dec e			;d1de
	jr nz,pieza_busca2		;d1df   ; pieza_busca2: Las siete series
	ret			;d1e1
serie:		; Una serie: su principio y cuantas casillas
	dec hl			;d1e2
	ld b,(hl)			;d1e3
	sub b			;d1e4
	ld b,a			;d1e5
	ld a,008h		;d1e6
	sub e			;d1e8
	ld e,a			;d1e9
	sub d			;d1ea
	jr z,serie_fuera		;d1eb   ; serie_fuera: Queda toda fuera, por la izquierda
	jr nc,serie_recorta		;d1ed   ; serie_recorta: Recorta lo que se sale
	neg		;d1ef   ; cambia el signo
serie_fuera:		; Queda toda fuera, por la izquierda
	ld d,a			;d1f1
	ret			;d1f2
serie_recorta:		; Recorta lo que se sale
	ld d,000h		;d1f3
	ld c,a			;d1f5
	ld a,e			;d1f6
	dec a			;d1f7
	add a,a			;d1f8   ; x2
	ld hl,0648ch		;d1f9
	add a,l			;d1fc   ; HL + A
	ld l,a			;d1fd
	jr nc,serie_busca		;d1fe   ; serie_busca: Donde estan sus casillas
	inc h			;d200
serie_busca:		; Donde estan sus casillas
	ld a,(hl)			;d201   ; HL, de la tabla
	inc hl			;d202
	ld h,(hl)			;d203
	ld l,a			;d204
	push de			;d205
	ld a,e			;d206
	sub c			;d207
	ld e,a			;d208
	add hl,de			;d209
	pop de			;d20a
	xor a			;d20b
serie_busca2:		; Por el ancho
	add a,b			;d20c
	dec e			;d20d
	jr nz,serie_busca2		;d20e   ; serie_busca2: Por el ancho
	add a,l			;d210   ; HL + A
	ld l,a			;d211
	jr nc,serie_cabe		;d212   ; serie_cabe: Recorta por la derecha
	inc h			;d214
serie_cabe:		; Recorta por la derecha
	ld a,(0d0a2h)		;d215   ; 0xD0A2 casillas que faltan
	ld b,c			;d218
	ld c,a			;d219
	sub b			;d21a
	jr nc,serie_cabe2		;d21b   ; serie_cabe2: Lo que falta por llenar
	xor a			;d21d
	ld b,c			;d21e
serie_cabe2:		; Lo que falta por llenar
	ld (0d0a2h),a		;d21f   ; 0xD0A2 casillas que faltan
serie_pinta:		; Una casilla. De 0xC0 en adelante es relativa al decorado
	ld a,(hl)			;d222
	cp 0c0h		;d223   ; ¿192?
	jr c,serie_pinta2		;d225   ; serie_pinta2: Con el desplazamiento que toque
	cpl			;d227   ; al reves
	ld (0d22dh),a		;d228   ; cambia el desplazamiento de D22B, dos lineas mas abajo
	ld a,(iy+000h)		;d22b
serie_pinta2:		; Con el desplazamiento que toque
	inc hl			;d22e
	add a,000h		;d22f
	out (098h),a		;d231   ; a la VRAM
	djnz serie_pinta		;d233   ; serie_pinta: Una casilla. De 0xC0 en adelante es relativa al decorado
	ei			;d235
	ret			;d236
lisa:		; Una pieza lisa
	and 007h		;d237   ; 0 a 7
	inc a			;d239
	sub d			;d23a
	jr z,lisa_fuera		;d23b   ; lisa_fuera: Fuera por la izquierda
	jr nc,lisa_recorta		;d23d   ; lisa_recorta: Recorta
	neg		;d23f   ; cambia el signo
lisa_fuera:		; Fuera por la izquierda
	ld d,a			;d241
	ret			;d242
lisa_recorta:		; Recorta
	ld d,000h		;d243
	ld b,a			;d245
	ld hl,06499h		;d246
	ld a,e			;d249
	add a,l			;d24a   ; HL + A
	ld l,a			;d24b
	jr nc,lisa_cabe		;d24c   ; lisa_cabe: Por la derecha
	inc h			;d24e
lisa_cabe:		; Por la derecha
	ld a,(0d0a2h)		;d24f   ; 0xD0A2 casillas que faltan
	ld c,a			;d252
	sub b			;d253
	jr nc,lisa_cabe2		;d254   ; lisa_cabe2: Lo que falta
	ld b,c			;d256
	xor a			;d257
lisa_cabe2:		; Lo que falta
	ld (0d0a2h),a		;d258   ; 0xD0A2 casillas que faltan
	ld a,(hl)			;d25b
	add a,000h		;d25c
lisa_pinta:		; La repite
	out (098h),a		;d25e   ; a la VRAM
	djnz lisa_pinta		;d260   ; lisa_pinta: La repite
	ret			;d262

; ----------------------------------------------------------------------
; ===== VRAM =====
; ----------------------------------------------------------------------
sube_alta:		; BC bytes de DE a la VRAM 1:HL
	call vram_alta		;d263   ; vram_alta: Escritura en los 64 KB de arriba
sube_sigue:		; Uno
	ld a,(de)			;d266
	inc de			;d267
	out (098h),a		;d268   ; a la VRAM
	dec c			;d26a
	jr nz,sube_sigue		;d26b   ; sube_sigue: Uno
	djnz sube_sigue		;d26d   ; sube_sigue: Uno
	ret			;d26f
vram_ventana:		; A la ventana del jugador que toque
	call tercio		;d270   ; tercio: Suma el tercio de la pantalla y el del jugador
	jr vram_oculta		;d273   ; vram_oculta: Escritura en la pagina que no se ve
vram_alta:		; Escritura en los 64 KB de arriba
	scf			;d275   ; acarreo
	ld a,h			;d276
	jr vram_pon		;d277   ; vram_pon: R#14, y los 14 bits de abajo
vram_oculta:		; Escritura en la pagina que no se ve
	ld a,(0d010h)		;d279   ; 0xD010 0x40: que pagina se pinta
	add a,h			;d27c
vram_pon:		; R#14, y los 14 bits de abajo
	rla			;d27d
	rla			;d27e
	rla			;d27f
	and 007h		;d280   ; 0 a 7
	di			;d282
	out (099h),a		;d283
	ld a,08eh		;d285   ; R#14
	out (099h),a		;d287
	ld a,l			;d289
	out (099h),a		;d28a   ; al VDP
	ld a,h			;d28c
	and 03fh		;d28d
	or 040h		;d28f
	out (099h),a		;d291   ; al VDP
	ret			;d293
vram_baja:		; Escritura en los 64 KB de abajo
	ld a,h			;d294
	rla			;d295
	rla			;d296
	rla			;d297
	and 007h		;d298   ; 0 a 7
	di			;d29a
	out (099h),a		;d29b
	ld a,08eh		;d29d   ; R#14
	out (099h),a		;d29f
	ld a,l			;d2a1
	out (099h),a		;d2a2   ; al VDP
	ld a,h			;d2a4
	and 03fh		;d2a5
	or 040h		;d2a7
	out (099h),a		;d2a9   ; al VDP
	ret			;d2ab
vram_lee_alta:		; Lectura de los 64 KB de arriba
	scf			;d2ac   ; acarreo
	ld a,h			;d2ad
	jr vram_lee_pon		;d2ae   ; vram_lee_pon: R#14 y la direccion, sin el bit de escritura
vram_lee_oculta:		; Lectura de la pagina que no se ve
	ld a,(0d010h)		;d2b0   ; 0xD010 0x40: que pagina se pinta
	add a,h			;d2b3
vram_lee_pon:		; R#14 y la direccion, sin el bit de escritura
	rla			;d2b4
	rla			;d2b5
	rla			;d2b6
	and 007h		;d2b7   ; 0 a 7
	di			;d2b9
	out (099h),a		;d2ba
	ld a,08eh		;d2bc   ; R#14
	out (099h),a		;d2be
	ld a,l			;d2c0
	out (099h),a		;d2c1   ; al VDP
	ld a,h			;d2c3
	and 03fh		;d2c4
	out (099h),a		;d2c6   ; al VDP
	ret			;d2c8
llena:		; B veces A en la pagina oculta
	ex af,af'			;d2c9   ; guarda A
	call vram_oculta		;d2ca   ; vram_oculta: Escritura en la pagina que no se ve
	ex af,af'			;d2cd   ; guarda A
llena_uno:		; Una
	out (098h),a		;d2ce   ; a la VRAM
	djnz llena_uno		;d2d0   ; llena_uno: Una
	ei			;d2d2
	ret			;d2d3
descomprime_c:		; Un dibujo comprimido a la pagina oculta; 0x59 0x59 0x59 lo acaba
	call vram_oculta		;d2d4   ; vram_oculta: Escritura en la pagina que no se ve
	ex de,hl			;d2d7   ; cambia DE y HL
descomprime_c2:		; Un byte
	ld a,(hl)			;d2d8
	inc hl			;d2d9
	cp 059h		;d2da
	jr z,descomprime_c6		;d2dc   ; descomprime_c6: ¿Es el final?
	out (098h),a		;d2de   ; a la VRAM
	cp (hl)			;d2e0
	jr nz,descomprime_c2		;d2e1   ; descomprime_c2: Un byte
	inc hl			;d2e3
descomprime_c3:		; Repetido: la cuenta
	ld b,(hl)			;d2e4
	inc hl			;d2e5
	inc b			;d2e6
	dec b			;d2e7
	jr nz,descomprime_c5		;d2e8   ; descomprime_c5: Las que falten
descomprime_c4:		; 256 mas
	out (098h),a		;d2ea   ; a la VRAM
	djnz descomprime_c4		;d2ec   ; descomprime_c4: 256 mas
	jr descomprime_c3		;d2ee   ; descomprime_c3: Repetido
descomprime_c5:		; Las que falten
	out (098h),a		;d2f0   ; a la VRAM
	djnz descomprime_c5		;d2f2   ; descomprime_c5: Las que falten
	jr descomprime_c2		;d2f4   ; descomprime_c2: Un byte
descomprime_c6:		; ¿Es el final?
	cp (hl)			;d2f6
	jr z,descomprime_c7		;d2f7   ; descomprime_c7: Lo es si hay otro
descomprime_c7:		; Lo es si hay otro
	inc hl			;d2f9
	cp (hl)			;d2fa
	ret z			;d2fb
sube_b:		; B bytes de DE a la pagina oculta
	call vram_oculta		;d2fc   ; vram_oculta: Escritura en la pagina que no se ve
sube_b2:		; Uno
	ld a,(de)			;d2ff
	inc de			;d300
	out (098h),a		;d301   ; a la VRAM
	djnz sube_b2		;d303   ; sube_b2: Uno
	ei			;d305
	ret			;d306
sube_bc:		; BC bytes
	call vram_oculta		;d307   ; vram_oculta: Escritura en la pagina que no se ve
sube_bc2:		; Uno
	ld a,(de)			;d30a
	inc de			;d30b
	out (098h),a		;d30c   ; a la VRAM
	dec bc			;d30e
	ld a,b			;d30f   ; ¿BC = 0?
	or c			;d310
	jr nz,sube_bc2		;d311   ; sube_bc2: Uno
	ei			;d313
	ret			;d314
tercio:		; Suma el tercio de la pantalla y el del jugador
	ld a,(0d081h)		;d315   ; 0xD081 tercio de la pantalla
	add a,h			;d318
	ld h,a			;d319
	ld a,(0d01ah)		;d31a   ; 0xD01A ventana: 0 la 1, 3 la 2
	add a,h			;d31d
	ld h,a			;d31e
	ret			;d31f
sube_tercios:		; Los mismos dibujos en los tres tercios
	ld a,(0d01ah)		;d320   ; 0xD01A ventana: 0 la 1, 3 la 2
	add a,h			;d323
	ld h,a			;d324
	ld c,b			;d325
	push de			;d326
	call sube_b		;d327   ; sube_b: B bytes de DE a la pagina oculta
	pop de			;d32a
	ld a,008h		;d32b
	add a,h			;d32d
	ld h,a			;d32e
	ld b,c			;d32f
	push de			;d330
	call sube_b		;d331   ; sube_b: B bytes de DE a la pagina oculta
	pop de			;d334
	ld a,008h		;d335
	add a,h			;d337
	ld h,a			;d338
	ld b,c			;d339
	call sube_b		;d33a   ; sube_b: B bytes de DE a la pagina oculta
	ret			;d33d
sube_tercio:		; En el tercio que se esta pintando
	call tercio		;d33e   ; tercio: Suma el tercio de la pantalla y el del jugador
	ld c,b			;d341
	call sube_b		;d342   ; sube_b: B bytes de DE a la pagina oculta
	ret			;d345
llena_tercios:		; El mismo byte en los tres
	push de			;d346
	ex af,af'			;d347   ; guarda A
	ld a,(0d01ah)		;d348   ; 0xD01A ventana: 0 la 1, 3 la 2
	add a,h			;d34b
	ld h,a			;d34c
	ex af,af'			;d34d   ; guarda A
	ld de,00800h		;d34e
	ld c,b			;d351
	call llena		;d352   ; llena: B veces A en la pagina oculta
	add hl,de			;d355
	ld b,c			;d356
	call llena		;d357   ; llena: B veces A en la pagina oculta
	add hl,de			;d35a
	ld b,c			;d35b
	call llena		;d35c   ; llena: B veces A en la pagina oculta
	pop de			;d35f
	ret			;d360

; ----------------------------------------------------------------------
; ===== REGISTROS =====
; ----------------------------------------------------------------------
apaga:		; Apaga la pantalla
	di			;d361
	ld hl,0f3e0h		;d362   ; 0xF3E0 copia de R#1
	ld a,(hl)			;d365
	and 0bfh		;d366
	ld (hl),a			;d368
	out (099h),a		;d369
	ld a,081h		;d36b   ; R#1
	out (099h),a		;d36d
	ei			;d36f
	ret			;d370
enciende:		; La enciende
	di			;d371
	ld hl,0f3e0h		;d372   ; 0xF3E0 copia de R#1
	ld a,(hl)			;d375
	or 040h		;d376
	ld (hl),a			;d378
	out (099h),a		;d379
	ld a,081h		;d37b   ; R#1
	out (099h),a		;d37d
	ei			;d37f
	ret			;d380
pon_pagina:		; Las siete parejas de la pagina A
	ld b,00eh		;d381
	ld c,099h		;d383   ; registros del VDP
	add a,a			;d385   ; x2
	ld hl,0d397h		;d386
	add a,l			;d389   ; HL + A
	ld l,a			;d38a
	jr nc,pon_pagina2		;d38b   ; pon_pagina2: De una vez
	inc h			;d38d
pon_pagina2:		; De una vez
	ld a,(hl)			;d38e   ; HL, de la tabla
	inc hl			;d38f
	ld h,(hl)			;d390
	ld l,a			;d391
	di			;d392
	otir		;d393
	ei			;d395
	ret			;d396

; ----------------------------------------------------------------------
; DATOS p_paginas: 0 y 2, la primera; 1 y 3, la segunda; 4, la de la parrilla
;   0xd397..0xd3a1  (10 bytes)
DATA_p_paginas:
	defw 0d3a1h,0d3afh,0d3a1h,0d3afh,0d3bdh	; d397

; ----------------------------------------------------------------------
; DATOS regs_pag0: R#4, R#3, R#10, R#6, R#2, R#5 y R#11
;   0xd3a1..0xd3af  (14 bytes)
DATA_regs_pag0:
	defb 003h,084h	; d3a1
	defb 0ffh,083h	; d3a3
	defb 000h,08ah	; d3a5
	defb 006h,082h	; d3a7
	defb 018h,086h	; d3a9
	defb 04fh,085h	; d3ab
	defb 001h,08bh	; d3ad

; ----------------------------------------------------------------------
; DATOS regs_pag1: Lo mismo, 0x4000 mas arriba
;   0xd3af..0xd3bd  (14 bytes)
DATA_regs_pag1:
	defb 00bh,084h	; d3af
	defb 0ffh,083h	; d3b1
	defb 001h,08ah	; d3b3
	defb 016h,082h	; d3b5
	defb 018h,086h	; d3b7
	defb 0cfh,085h	; d3b9
	defb 001h,08bh	; d3bb

; ----------------------------------------------------------------------
; DATOS regs_pag4: La de la parrilla y las letras
;   0xd3bd..0xd3cb  (14 bytes)
DATA_regs_pag4:
	defb 023h,084h	; d3bd
	defb 0ffh,083h	; d3bf
	defb 004h,08ah	; d3c1
	defb 046h,082h	; d3c3
	defb 027h,086h	; d3c5
	defb 03fh,085h	; d3c7
	defb 002h,08bh	; d3c9

; ----------------------------------------------------------------------
; DATOS resto_d3cb: Dos parejas sueltas; nadie las manda
;   0xd3cb..0xd3cf  (4 bytes)
DATA_resto_d3cb:
	defb 04fh,085h	; d3cb
	defb 001h,08bh	; d3cd

; ======================================================================
; CODIGO 0xd3cf..0xd4f6  (295 bytes)
; ======================================================================


pon_screen4:		; SCREEN 4
	ld a,(0fcafh)		;d3cf   ; 0xFCAF SCRMOD
	ld (0fcb0h),a		;d3d2   ; 0xFCB0 OLDSCR
	ld a,004h		;d3d5
	ld (0fcafh),a		;d3d7   ; 0xFCAF SCRMOD
	ld hl,0f3dfh		;d3da   ; 0xF3DF copia de R#0
	ld a,(hl)			;d3dd
	and 0f5h		;d3de
	or 004h		;d3e0
	ld (hl),a			;d3e2
	di			;d3e3
	out (099h),a		;d3e4
	ld a,080h		;d3e6   ; R#0
	out (099h),a		;d3e8
	ld hl,0f3e0h		;d3ea   ; 0xF3E0 copia de R#1
	ld a,(hl)			;d3ed
	and 0e7h		;d3ee
	ld (hl),a			;d3f0
	out (099h),a		;d3f1
	ld a,081h		;d3f3   ; R#1
	out (099h),a		;d3f5
	xor a			;d3f7
	call pon_pagina		;d3f8   ; pon_pagina: Las siete parejas de la pagina A
	ld hl,0f3e6h		;d3fb   ; 0xF3E6 copia de R#7
	xor a			;d3fe
	ld (hl),a			;d3ff
	out (099h),a		;d400
	ld a,087h		;d402   ; R#7
	out (099h),a		;d404
	ei			;d406
	ret			;d407
pon_screen5:		; SCREEN 5, 192 lineas
	ld hl,0f3dfh		;d408   ; 0xF3DF copia de R#0
	ld a,(hl)			;d40b
	and 0f7h		;d40c
	or 006h		;d40e
	ld (hl),a			;d410
	di			;d411
	out (099h),a		;d412
	ld a,080h		;d414   ; R#0
	out (099h),a		;d416
	ld hl,0f3e0h		;d418   ; 0xF3E0 copia de R#1
	ld a,(hl)			;d41b
	and 0e7h		;d41c
	ld (hl),a			;d41e
	out (099h),a		;d41f
	ld a,081h		;d421   ; R#1
	out (099h),a		;d423
	ld hl,0f3e1h		;d425   ; 0xF3E1 copia de R#2
	ld a,01fh		;d428
	ld (hl),a			;d42a
	out (099h),a		;d42b
	ld a,082h		;d42d   ; R#2
	out (099h),a		;d42f
	ld hl,0f3e6h		;d431   ; 0xF3E6 copia de R#7
	xor a			;d434
	ld (hl),a			;d435
	out (099h),a		;d436
	ld a,087h		;d438   ; R#7
	out (099h),a		;d43a
	ld hl,0ffe8h		;d43c   ; 0xFFE8 copia de R#9
	ld a,(hl)			;d43f
	and 07fh		;d440
	ld (hl),a			;d442
	out (099h),a		;d443
	ld a,089h		;d445   ; R#9
	out (099h),a		;d447
	ei			;d449
	ret			;d44a
sprites_estampa:		; Los dibujos de los sprites en C800, para las letras de encima de la estampa
	di			;d44b
	ld a,019h		;d44c
	out (099h),a		;d44e
	ld a,086h		;d450   ; R#6
	out (099h),a		;d452
	ei			;d454
	ret			;d455
sprites_16:		; Sprites de 16 x 16
	ld hl,0f3e0h		;d456   ; 0xF3E0 copia de R#1
	ld a,(hl)			;d459
	or 002h		;d45a
	ld (hl),a			;d45c
	di			;d45d
	out (099h),a		;d45e
	ld a,081h		;d460   ; R#1
	out (099h),a		;d462
	ei			;d464
	ret			;d465
sprites_si_c:		; Enciende los sprites
	ld hl,0ffe7h		;d466   ; 0xFFE7 copia de R#8
	ld a,(hl)			;d469
	and 0fdh		;d46a
	ld (hl),a			;d46c
	di			;d46d
	out (099h),a		;d46e
	ld a,088h		;d470   ; R#8
	out (099h),a		;d472
	ei			;d474
	ret			;d475
sprites_no_c:		; Los apaga
	ld hl,0ffe7h		;d476   ; 0xFFE7 copia de R#8
	ld a,(hl)			;d479
	or 002h		;d47a
	ld (hl),a			;d47c
	di			;d47d
	out (099h),a		;d47e
	ld a,088h		;d480   ; R#8
	out (099h),a		;d482
	ei			;d484
	ret			;d485
fin_carrera:		; Fin: H.KEYI como estaba, vuelve a leer los modulos 0, 1 y 2 y sigue en 4080
	ld hl,(0d04eh)		;d486   ; 0xD04E H.KEYI de antes
	ld (0fd9ah),hl		;d489   ; 0xFD9A H.KEYI
	ld hl,(0d050h)		;d48c   ; 0xD050 H.KEYI de antes, 2
	ld (0fd9ch),hl		;d48f   ; 0xFD9C H.KEYI, 2
	ld hl,04080h		;d492
	push hl			;d495
	xor a			;d496
	call 0c000h		;d497   ; b02 r_lee_4000: Lee el modulo A del disquete en 0x4000
	ld a,001h		;d49a
	call 0c003h		;d49c   ; b02 r_lee_6000: Lee el modulo A en 0x6000
	ld a,002h		;d49f
	jp 0c006h		;d4a1   ; b02 r_lee_8000: Lee el modulo A en 0x8000
limpia:		; Una pausa y calla
	call 08ec9h		;d4a4   ; b08 espera16: Dieciseis esperas
	xor a			;d4a7
	ld (0d00fh),a		;d4a8   ; 0xD00F 1: mas de 16 sprites
	ld a,0ffh		;d4ab
	call 0a000h		;d4ad   ; b03 s_toca: Musica A en el proximo cuadro
	halt			;d4b0   ; espera un cuadro
	ret			;d4b1
a_screen4:		; Apaga, SCREEN 4 y paleta de la carrera
	call apaga		;d4b2   ; apaga: Apaga la pantalla
	call pon_screen4		;d4b5   ; pon_screen4: SCREEN 4
	ld hl,0973bh		;d4b8
	call pon_paleta_c		;d4bb   ; pon_paleta_c: Los 16 colores de HL
	ret			;d4be
pon_paleta_c:		; Los 16 colores de HL
	di			;d4bf
	xor a			;d4c0
	out (099h),a		;d4c1
	ld a,090h		;d4c3   ; R#16: el color
	out (099h),a		;d4c5
	ld b,020h		;d4c7   ; 32
pon_paleta_c2:		; Un byte
	ld a,(hl)			;d4c9
	inc hl			;d4ca
	out (09ah),a		;d4cb   ; a la paleta
	djnz pon_paleta_c2		;d4cd   ; pon_paleta_c2: Un byte
	ei			;d4cf
	ret			;d4d0
borra_letras:		; La pantalla de la parrilla, a espacios
	ld hl,01800h		;d4d1
	call vram_alta		;d4d4   ; vram_alta: Escritura en los 64 KB de arriba
	ld bc,00300h		;d4d7
	ld a,020h		;d4da
llena_bc:		; BC veces A
	out (098h),a		;d4dc   ; a la VRAM
	dec c			;d4de
	jr nz,llena_bc		;d4df   ; llena_bc: BC veces A
	djnz llena_bc		;d4e1   ; llena_bc: BC veces A
	ret			;d4e3
a_hiragana_c:		; Cambia katakana e hiragana, menos la raya y los dakuten
	cp 07bh		;d4e4
	ret c			;d4e6
	cp 0b0h		;d4e7
	ret z			;d4e9
	cp 02dh		;d4ea
	ret z			;d4ec
	cp 0deh		;d4ed   ; dakuten
	ret z			;d4ef
	cp 0dfh		;d4f0   ; circulito
	ret z			;d4f2
	xor 020h		;d4f3   ; el 0x20 se cambia desde fuera (D4F4): con 0, la letra sale tal cual
	ret			;d4f5

; ----------------------------------------------------------------------
; DATOS resto_d4f6: FF
;   0xd4f6..0xd500  (10 bytes)
DATA_resto_d4f6:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4f6  ..........
