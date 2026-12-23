; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 00: el programa: titulo, menus y viaje
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x405b  (91 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE =====
; ----------------------------------------------------------------------
inicio:		; Reparte lo que ha venido detras (las tablas a D680 y el residente a C000), presenta y va al titulo
	ld hl,09800h		;4000
	ld de,0d680h		;4003   ; 0xD680 tablas del sonido
	ld bc,00360h		;4006   ; 0x360 bytes
	ldir		;4009   ; copia
	ld hl,08000h		;400b
	ld de,0c000h		;400e   ; 0xC000 el residente
	ld bc,00c00h		;4011   ; 3 KB
	ldir		;4014   ; copia
	call 0c018h		;4016   ; "namco PRESENTS", mientras se carga el resto
	ld hl,04246h		;4019   ; paleta 0
	call aparece2		;401c   ; aparece2: Igual, encendiendo la pantalla sin sprites
	call 0c015h		;401f   ; b02 r_busca_fm: Busca el MSX-MUSIC
	ld a,(00006h)		;4022   ; 0x0006 puerto de lectura del VDP
	ld (0c72eh),a		;4025   ; 0xC72E puerto de lectura del VDP
	ld a,(00007h)		;4028   ; 0x0007 puerto de escritura del VDP
	ld (0c72fh),a		;402b   ; 0xC72F puerto de escritura
inicio_402E:
	ld a,003h		;402e   ; modulo 3: musica
	call 0c009h		;4030   ; b02 r_lee_a000: Lee el modulo A en 0xA000
	jr c,inicio_402E		;4033   ; si falla, otra vez
	call sube_letras		;4035   ; sube_letras: Las 256 letras, de un bit a cuatro bits por punto, a la pagina 1
	ld bc,inicio		;4038
inicio_403B:
	ex (sp),hl			;403b   ; tiempo
	ex (sp),hl			;403c   ; lo que va pegado a la llamada
inicio_espera:		; Una pausa
	dec bc			;403d
	ld a,c			;403e   ; ¿BC = 0?
	or b			;403f
	jr nz,inicio_403B		;4040   ; inicio_403B
	call desaparece2		;4042   ; desaparece2: A negro
inicio_espera_4045:
	ld a,0ffh		;4045   ; aun no se ha repetido ninguna demostracion
	ld (0cc20h),a		;4047   ; 0xCC20 circuito de la ultima demostracion
	ld a,003h		;404a   ; el modulo de sonido que hay
	ld (0cc1bh),a		;404c   ; 0xCC1B modulo de sonido que hay
	call pon_vdp		;404f   ; pon_vdp: Los registros de la lista
	call 0a003h		;4052   ; b03 s_empieza: Borra las variables y se pone en H.TIMI
	call borra_paginas		;4055   ; borra_paginas: Borra las cuatro
a_titulo:		; Al titulo
	jp partida		;4058   ; partida: Titulo y, segun el modo, las pantallas que tocan

; ----------------------------------------------------------------------
; DATOS hueco_405b: Ceros
;   0x405b..0x4080  (37 bytes)
DATA_hueco_405b:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 405b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 406b  ................
	defb 000h,000h,000h,000h,000h	; 407b

; ======================================================================
; CODIGO 0x4080..0x40d2  (82 bytes)
; ======================================================================


vuelve_de_carrera:		; Aqui acaba la carrera (b48:D486): vuelve a leer el residente y el sonido, y empieza de nuevo
	ld a,(00006h)		;4080   ; 0x0006 puerto de lectura del VDP
	ld (0c72eh),a		;4083   ; 0xC72E puerto de lectura del VDP
	ld a,(00007h)		;4086   ; 0x0007 puerto de escritura del VDP
	ld (0c72fh),a		;4089   ; 0xC72F puerto de escritura
vuelve_de_carrera_408C:
	ld a,002h		;408c
	call 0c006h		;408e   ; b02 r_lee_8000: Lee el modulo A en 0x8000
	jr c,vuelve_de_carrera_408C		;4091   ; vuelve_de_carrera_408C
vuelve_de_carrera_4093:
	ld a,003h		;4093
	call 0c009h		;4095   ; b02 r_lee_a000: Lee el modulo A en 0xA000
	jr c,vuelve_de_carrera_4093		;4098   ; vuelve_de_carrera_4093
	call sube_letras		;409a   ; sube_letras: Las 256 letras, de un bit a cuatro bits por punto, a la pagina 1
	jr $-88		;409d
calla:		; Calla la musica
	di			;409f
	ld a,0ffh		;40a0
	call 0a000h		;40a2   ; b03 s_toca: Musica A en el proximo cuadro
	ei			;40a5
	ret			;40a6
pide_modulo:		; El modulo de sonido de la musica A (0x80 a 0x85), si no es el que ya esta
	sub 080h		;40a7
	ld h,000h		;40a9   ; HL = A
	ld l,a			;40ab
	ld de,040d2h		;40ac
	add hl,de			;40af
	ld a,(hl)			;40b0
	ld b,a			;40b1
	ld a,(0cc1bh)		;40b2   ; 0xCC1B modulo de sonido que hay
	cp b			;40b5
	jr z,pide_modulo_40C4		;40b6   ; pide_modulo_40C4
	ld a,b			;40b8
	ld (0cc1bh),a		;40b9   ; 0xCC1B modulo de sonido que hay
pide_modulo_40BC:
	push bc			;40bc
	ld a,b			;40bd
	call 0c009h		;40be   ; b02 r_lee_a000: Lee el modulo A en 0xA000
	pop bc			;40c1
	jr c,pide_modulo_40BC		;40c2   ; pide_modulo_40BC
pide_modulo_40C4:
	ret			;40c4
suena:		; La musica A: su numero dentro del modulo
	sub 080h		;40c5
	ld h,000h		;40c7   ; HL = A
	ld l,a			;40c9
	ld de,040d8h		;40ca
	add hl,de			;40cd
	ld a,(hl)			;40ce
	jp 0a000h		;40cf   ; b03 s_toca: Musica A en el proximo cuadro

; ----------------------------------------------------------------------
; DATOS musica_modulo: De 0x80 a 0x85: titulo, preparacion, nombre, circuito,
;   equipo y rival
;   0x40d2..0x40d8  (6 bytes)
DATA_musica_modulo:
	defb 003h,003h,004h,004h,005h,006h	; 40d2

; ----------------------------------------------------------------------
; DATOS musica_numero: Y cual de las del modulo
;   0x40d8..0x40de  (6 bytes)
DATA_musica_numero:
	defb 080h,081h,080h,081h,080h,080h	; 40d8

; ======================================================================
; CODIGO 0x40de..0x40f9  (27 bytes)
; ======================================================================


pon_vdp:		; Los registros de la lista
	ld hl,040f9h		;40de
pon_vdp_uno:		; Uno, hasta 0xFF
	ld a,(hl)			;40e1
	inc hl			;40e2
	cp 0ffh		;40e3   ; ¿el final?
	jr z,pon_vdp_uno_40F3		;40e5   ; pon_vdp_uno_40F3
	push af			;40e7
	ld a,(hl)			;40e8
	inc hl			;40e9
	out (099h),a		;40ea   ; al VDP
	pop af			;40ec
	or 080h		;40ed
	out (099h),a		;40ef   ; al VDP
	jr pon_vdp_uno		;40f1   ; pon_vdp_uno: Uno, hasta 0xFF
pon_vdp_uno_40F3:
	ld a,005h		;40f3
	ld (0fcafh),a		;40f5   ; 0xFCAF SCRMOD
	ret			;40f8

; ----------------------------------------------------------------------
; DATOS lista_vdp: Valor y registro: SCREEN 5, 192 lineas, sprites en la
;   pagina 1
;   0x40f9..0x410c  (19 bytes)
DATA_lista_vdp:
	defb 000h,006h	; 40f9
	defb 001h,022h	; 40fb
	defb 008h,088h	; 40fd
	defb 009h,000h	; 40ff
	defb 007h,000h	; 4101
	defb 002h,01fh	; 4103
	defb 005h,0efh	; 4105
	defb 00bh,001h	; 4107
	defb 006h,01fh	; 4109
	defb 0ffh	; 410b

; ======================================================================
; CODIGO 0x410c..0x4226  (282 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== FUNDIDOS DE LA PALETA =====
; ----------------------------------------------------------------------
paletas_fundido:		; Siete copias de la paleta, cada una un punto mas oscura, desde CC23
	ld de,0cc23h		;410c   ; 0xCC23 fundido: la paleta
	ld bc,00020h		;410f
	ldir		;4112   ; copia
	ld hl,0cc23h		;4114   ; 0xCC23 fundido: la paleta
	ld de,0cc43h		;4117   ; 0xCC43 fundido: siete pasos
	ld b,007h		;411a   ; siete
paletas_otra:		; Una
	push bc			;411c
	ld b,020h		;411d   ; 32
paletas_color:		; Un byte
	ld a,(hl)			;411f
	call baja_byte		;4120   ; baja_byte: Baja uno el rojo y uno el azul, si no son 0
	ld (de),a			;4123
	inc hl			;4124
	inc de			;4125
	djnz paletas_color		;4126   ; paletas_color: Un byte
	pop bc			;4128
	djnz paletas_otra		;4129   ; paletas_otra: Una
	ret			;412b
baja_byte:		; Baja uno el rojo y uno el azul, si no son 0
	push bc			;412c
	push af			;412d
	and 0f0h		;412e   ; los cuatro bits de arriba
	cp 010h		;4130
	jr c,baja_azul		;4132   ; baja_azul: El azul
	sub 010h		;4134
baja_azul:		; El azul
	ld b,a			;4136
	pop af			;4137
	and 00fh		;4138   ; 0 a 15
	or a			;413a
	jr z,baja_azul_413E		;413b   ; baja_azul_413E
	dec a			;413d
baja_azul_413E:
	or b			;413e
	pop bc			;413f
	ret			;4140
aparece:		; La paleta de HL, de negro a sus colores: menus con sprites
	push af			;4141   ; guarda los registros
	push bc			;4142
	push de			;4143
	push hl			;4144
	ld (0cc21h),hl		;4145   ; 0xCC21 paleta del fundido
	call paletas_fundido		;4148   ; paletas_fundido: Siete copias de la paleta, cada una un punto mas oscura, desde CC23
	ld hl,0cd03h		;414b   ; la paleta
	call pon_paleta		;414e   ; pon_paleta: Los 16 colores de HL al puerto 9A
	call pantalla_si		;4151   ; pantalla_si: Enciende la pantalla
	call aparece_pasos		;4154   ; aparece_pasos: Los siete pasos, del ultimo al primero
	jp sale4		;4157   ; sale4: Recupera los cuatro registros y vuelve
aparece2:		; Igual, encendiendo la pantalla sin sprites
	push af			;415a   ; guarda los registros
	push bc			;415b
	push de			;415c
	push hl			;415d
	ld (0cc21h),hl		;415e   ; 0xCC21 paleta del fundido
	call paletas_fundido		;4161   ; paletas_fundido: Siete copias de la paleta, cada una un punto mas oscura, desde CC23
	ld hl,0cd03h		;4164   ; la paleta
	call pon_paleta		;4167   ; pon_paleta: Los 16 colores de HL al puerto 9A
	call pantalla_si2		;416a   ; pantalla_si2: Lo mismo
	call aparece_pasos		;416d   ; aparece_pasos: Los siete pasos, del ultimo al primero
	jp sale4		;4170   ; sale4: Recupera los cuatro registros y vuelve
aparece_pasos:		; Los siete pasos, del ultimo al primero
	ld hl,0cce3h		;4173
	ld b,007h		;4176   ; siete
aparece_pasos_4178:
	push bc			;4178
	ld de,00c00h		;4179
aparece_pasos_417C:
	dec de			;417c
	ld a,e			;417d   ; ¿DE = 0?
	or d			;417e
	jr nz,aparece_pasos_417C		;417f   ; aparece_pasos_417C
	push hl			;4181
	call pon_paleta		;4182   ; pon_paleta: Los 16 colores de HL al puerto 9A
	pop hl			;4185
	ld de,00020h		;4186
	or a			;4189   ; sin acarreo
	sbc hl,de		;418a
	pop bc			;418c
	djnz aparece_pasos_4178		;418d   ; aparece_pasos_4178
	ret			;418f
desaparece:		; A negro, y apaga la pantalla
	push af			;4190   ; guarda los registros
	push bc			;4191
	push de			;4192
	push hl			;4193
	call desaparece_pasos		;4194   ; desaparece_pasos: Los ocho pasos
	call pantalla_no		;4197   ; pantalla_no: Apaga la pantalla
	jp sale4		;419a   ; sale4: Recupera los cuatro registros y vuelve
desaparece2:		; A negro; apaga los sprites
	push af			;419d   ; guarda los registros
	push bc			;419e
	push de			;419f
	push hl			;41a0
	call desaparece_pasos		;41a1   ; desaparece_pasos: Los ocho pasos
	call pantalla_no2		;41a4   ; pantalla_no2: Lo mismo
	jp sale4		;41a7   ; sale4: Recupera los cuatro registros y vuelve
desaparece_pasos:		; Los ocho pasos
	ld hl,(0cc21h)		;41aa   ; 0xCC21 paleta del fundido
	call paletas_fundido		;41ad   ; paletas_fundido: Siete copias de la paleta, cada una un punto mas oscura, desde CC23
	ld hl,0cc23h		;41b0   ; 0xCC23 fundido: la paleta
	ld b,008h		;41b3   ; ocho
desaparece_pasos_41B5:
	push bc			;41b5
	ld de,00c00h		;41b6
desaparece_pasos_41B9:
	dec de			;41b9
	ld a,e			;41ba   ; ¿DE = 0?
	or d			;41bb
	jr nz,desaparece_pasos_41B9		;41bc   ; desaparece_pasos_41B9
	push hl			;41be
	call pon_paleta		;41bf   ; pon_paleta: Los 16 colores de HL al puerto 9A
	pop hl			;41c2
	ld de,00020h		;41c3
	add hl,de			;41c6
	pop bc			;41c7
	djnz desaparece_pasos_41B5		;41c8   ; desaparece_pasos_41B5
	ret			;41ca
pantalla_si:		; Enciende la pantalla
	halt			;41cb   ; espera un cuadro
	di			;41cc
	ld a,062h		;41cd
	out (099h),a		;41cf
	ld a,081h		;41d1   ; R#1
	out (099h),a		;41d3
	ei			;41d5
	ret			;41d6
pantalla_si2:		; Lo mismo
	halt			;41d7   ; espera un cuadro
	di			;41d8
	ld a,062h		;41d9
	out (099h),a		;41db
	ld a,081h		;41dd   ; R#1
	out (099h),a		;41df
	ei			;41e1
	ret			;41e2
sprites_si:		; Enciende los sprites
	halt			;41e3   ; espera un cuadro
	di			;41e4
	ld a,088h		;41e5
	out (099h),a		;41e7
	ld a,088h		;41e9   ; R#8
	out (099h),a		;41eb
	ei			;41ed
	ret			;41ee
pantalla_no:		; Apaga la pantalla
	halt			;41ef   ; espera un cuadro
	di			;41f0
	ld a,022h		;41f1
	out (099h),a		;41f3
	ld a,081h		;41f5   ; R#1
	out (099h),a		;41f7
	ei			;41f9
	ret			;41fa
pantalla_no2:		; Lo mismo
	halt			;41fb   ; espera un cuadro
	di			;41fc
	ld a,022h		;41fd
	out (099h),a		;41ff
	ld a,081h		;4201   ; R#1
	out (099h),a		;4203
	ei			;4205
	ret			;4206
sprites_no:		; Apaga los sprites
	di			;4207
	ld a,08ah		;4208
	out (099h),a		;420a
	ld a,088h		;420c   ; R#8
	out (099h),a		;420e
	ei			;4210
	ret			;4211
pon_paleta:		; Los 16 colores de HL al puerto 9A
	di			;4212
	ld bc,(00006h)		;4213   ; 0x0006 puerto de lectura del VDP
	inc c			;4217
	xor a			;4218
	out (c),a		;4219   ; al VDP
	ld a,090h		;421b   ; R#16
	out (c),a		;421d
	inc c			;421f
	ld b,020h		;4220   ; 32
	otir		;4222
	ei			;4224
	ret			;4225

; ----------------------------------------------------------------------
; DATOS pal_titulo: La del titulo
;   0x4226..0x4246  (32 bytes)
DATA_pal_titulo:
	defb 000h,000h	; 4226
	defb 000h,000h	; 4228
	defb 007h,000h	; 422a
	defb 070h,000h	; 422c
	defb 013h,000h	; 422e
	defb 027h,003h	; 4230
	defb 051h,001h	; 4232
	defb 070h,007h	; 4234
	defb 077h,007h	; 4236
	defb 072h,002h	; 4238
	defb 061h,006h	; 423a
	defb 075h,007h	; 423c
	defb 011h,004h	; 423e
	defb 066h,002h	; 4240
	defb 033h,003h	; 4242
	defb 077h,007h	; 4244

; ----------------------------------------------------------------------
; DATOS pal_menus: La de los menus
;   0x4246..0x4266  (32 bytes)
DATA_pal_menus:
	defb 000h,000h	; 4246
	defb 000h,000h	; 4248
	defb 011h,006h	; 424a
	defb 055h,007h	; 424c
	defb 017h,001h	; 424e
	defb 027h,003h	; 4250
	defb 051h,001h	; 4252
	defb 057h,007h	; 4254
	defb 072h,002h	; 4256
	defb 077h,005h	; 4258
	defb 061h,006h	; 425a
	defb 075h,007h	; 425c
	defb 011h,004h	; 425e
	defb 066h,002h	; 4260
	defb 033h,003h	; 4262
	defb 077h,007h	; 4264

; ----------------------------------------------------------------------
; DATOS pal_mapa: La del mapa de Japon
;   0x4266..0x4286  (32 bytes)
DATA_pal_mapa:
	defb 000h,000h	; 4266
	defb 000h,000h	; 4268
	defb 011h,006h	; 426a
	defb 055h,007h	; 426c
	defb 026h,002h	; 426e
	defb 027h,003h	; 4270
	defb 051h,001h	; 4272
	defb 057h,007h	; 4274
	defb 073h,003h	; 4276
	defb 077h,005h	; 4278
	defb 061h,006h	; 427a
	defb 075h,007h	; 427c
	defb 011h,004h	; 427e
	defb 066h,002h	; 4280
	defb 033h,003h	; 4282
	defb 044h,005h	; 4284

; ======================================================================
; CODIGO 0x4286..0x446c  (486 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VDP =====
; ----------------------------------------------------------------------
borra_paginas:		; Borra las cuatro: la primera a mano y las otras copiandola
	xor a			;4286
	ld (0cc19h),a		;4287   ; 0xCC19 coches ya en la VRAM
	di			;428a
	ld hl,00000h		;428b   ; VRAM 0x0000
	xor a			;428e
	call vram_escribe		;428f   ; vram_escribe: Prepara la escritura en A
	ld bc,08000h		;4292
borra_paginas_4295:
	xor a			;4295
	out (098h),a		;4296   ; a la VRAM
	dec bc			;4298
	ld a,c			;4299   ; ¿BC = 0?
	or b			;429a
	jr nz,borra_paginas_4295		;429b   ; borra_paginas_4295
	ei			;429d
	ld hl,00000h		;429e
	ld (0c763h),hl		;42a1   ; 0xC763 copia: origen
	ld hl,00100h		;42a4
	ld (0c76bh),hl		;42a7   ; 0xC76B copia: tamano
	ld hl,00200h		;42aa
	ld (0c765h),hl		;42ad   ; 0xC765 copia: destino
	call copia_vdp		;42b0   ; copia_vdp: Copia un rectangulo de la VRAM
	ld hl,00300h		;42b3
	ld (0c765h),hl		;42b6   ; 0xC765 copia: destino
	call copia_vdp		;42b9   ; copia_vdp: Copia un rectangulo de la VRAM
	ld hl,00140h		;42bc
	ld (0c765h),hl		;42bf   ; 0xC765 copia: destino
	ld hl,000c0h		;42c2
	ld (0c76bh),hl		;42c5   ; 0xC76B copia: tamano
copia_vdp:		; Copia un rectangulo de la VRAM: origen en C763, destino en C765 y tamano en C76B (HMMM)
	di			;42c8
	call espera_vdp		;42c9   ; espera_vdp: Espera a que el VDP acabe
	ld c,099h		;42cc   ; registros del VDP
	ld a,022h		;42ce
	out (c),a		;42d0   ; al VDP
	ld a,091h		;42d2   ; R#17: registros seguidos
	out (c),a		;42d4
	ld c,09bh		;42d6   ; registros seguidos
	ld hl,(0c763h)		;42d8   ; 0xC763 copia: origen
	out (c),l		;42db   ; al VDP
	out (c),h		;42dd   ; al VDP
	xor a			;42df
	out (c),a		;42e0   ; al VDP
	out (c),a		;42e2   ; al VDP
	ld hl,(0c765h)		;42e4   ; 0xC765 copia: destino
	out (c),l		;42e7   ; al VDP
	out (c),h		;42e9   ; al VDP
	out (c),a		;42eb   ; al VDP
	out (c),a		;42ed   ; al VDP
	ld hl,(0c76bh)		;42ef   ; 0xC76B copia: tamano
	out (c),l		;42f2   ; al VDP
	out (c),h		;42f4   ; al VDP
	out (c),a		;42f6   ; al VDP
	out (c),a		;42f8   ; al VDP
	ld a,0e0h		;42fa
	out (c),a		;42fc   ; al VDP
	ld c,099h		;42fe   ; registros del VDP
copia_vdp_4300:
	ld a,002h		;4300
copia_vdp_espera:		; Espera a que acabe
	call estado		;4302   ; estado: Lee el registro de estado A
	bit 0,a		;4305
	jr nz,copia_vdp_4300		;4307   ; copia_vdp_4300
	xor a			;4309
	call estado		;430a   ; estado: Lee el registro de estado A
	ei			;430d
	ret			;430e
manda_vdp:		; Manda un dibujo de la RAM al VDP (HMMC). Nadie la llama
	di			;430f
	call espera_vdp		;4310   ; espera_vdp: Espera a que el VDP acabe
	push bc			;4313
	push de			;4314
	push hl			;4315
	push ix		;4316
	push de			;4318
	ld c,099h		;4319   ; registros del VDP
	ld a,024h		;431b   ; R#36: primer registro de la orden
	out (c),a		;431d   ; al VDP
	ld a,091h		;431f   ; R#17: seguidos
	out (c),a		;4321
	ld c,09bh		;4323   ; registros seguidos
	push hl			;4325
	push ix		;4326   ; HL, la ficha
	pop hl			;4328
	out (c),l		;4329   ; R#36: X de destino
	out (c),h		;432b   ; R#37: su bit alto
	push iy		;432d
	pop hl			;432f
	ld de,(0c78dh)		;4330   ; 0xC78D desplazamiento de Y
	add hl,de			;4334
	out (c),l		;4335   ; R#38: Y de destino
	out (c),h		;4337   ; R#39: la pagina de destino
	pop hl			;4339
	xor a			;433a
	out (c),h		;433b   ; R#40: ancho
	out (c),a		;433d   ; R#41: su bit alto
	out (c),l		;433f   ; R#42: alto
	out (c),a		;4341   ; R#43: su bit alto
	pop ix		;4343
	ld a,(ix+000h)		;4345
	out (c),a		;4348   ; R#44: el color o el primer dato
	xor a			;434a
	out (c),a		;434b   ; R#45: hacia la derecha y abajo
	ld a,0f0h		;434d
	out (c),a		;434f   ; R#46: la orden
	ld c,099h		;4351   ; registros del VDP
manda_vdp_byte:		; Un byte cuando lo pida
	ld a,002h		;4353
	call estado		;4355   ; estado: Lee el registro de estado A
	bit 0,a		;4358
	jr z,manda_vdp_fin		;435a   ; manda_vdp_fin: Ya
	bit 7,a		;435c
	jr z,manda_vdp_byte		;435e   ; manda_vdp_byte: Un byte cuando lo pida
	inc ix		;4360
	ld a,(ix+000h)		;4362
	out (c),a		;4365   ; al VDP
	ld a,0ach		;4367
	out (c),a		;4369   ; al VDP
	jr manda_vdp_byte		;436b   ; manda_vdp_byte: Un byte cuando lo pida
manda_vdp_fin:		; Ya
	xor a			;436d
	call estado		;436e   ; estado: Lee el registro de estado A
	pop ix		;4371
	pop hl			;4373
	pop de			;4374
	pop bc			;4375
	ei			;4376
	ret			;4377
estado:		; Lee el registro de estado A
	push bc			;4378
	ld c,099h		;4379   ; registros del VDP
	out (c),a		;437b   ; al VDP
	ld a,08fh		;437d   ; R#15: que estado
	out (c),a		;437f
	in a,(c)		;4381   ; estado del VDP
	pop bc			;4383
	ret			;4384
espera_vdp:		; Espera a que el VDP acabe
	ld a,002h		;4385
	call estado		;4387   ; estado: Lee el registro de estado A
	and 001h		;438a   ; par o impar
	jr nz,espera_vdp		;438c   ; espera_vdp: Espera a que el VDP acabe
	xor a			;438e
	call estado		;438f   ; estado: Lee el registro de estado A
	ret			;4392
vram_escribe:		; Prepara la escritura en A:HL (17 bits)
	push af			;4393
	push bc			;4394
	ld b,000h		;4395
	rrca			;4397
	rl b		;4398
	push hl			;439a
	rlc h		;439b
	rl b		;439d
	rlc h		;439f
	rl b		;43a1
	call puerto_lee		;43a3   ; puerto_lee: Puerto de lectura en C
	inc c			;43a6
	out (c),b		;43a7   ; al VDP
	ld a,08eh		;43a9   ; R#14
	out (c),a		;43ab
	pop hl			;43ad
	ld a,l			;43ae
	out (c),a		;43af   ; al VDP
	ld a,h			;43b1
	and 03fh		;43b2
	or 040h		;43b4
	out (c),a		;43b6   ; al VDP
	pop bc			;43b8
	pop af			;43b9
	ret			;43ba
vram_lee:		; Prepara la lectura en A:HL
	push af			;43bb
	push bc			;43bc
	ld b,000h		;43bd
	rrca			;43bf
	rl b		;43c0
	push hl			;43c2
	rlc h		;43c3
	rl b		;43c5
	rlc h		;43c7
	rl b		;43c9
	call puerto_lee		;43cb   ; puerto_lee: Puerto de lectura en C
	inc c			;43ce
	out (c),b		;43cf   ; al VDP
	ld a,08eh		;43d1   ; R#14
	out (c),a		;43d3
	pop hl			;43d5
	ld a,l			;43d6
	out (c),a		;43d7   ; al VDP
	ld a,h			;43d9
	and 03fh		;43da
	out (c),a		;43dc   ; al VDP
	pop bc			;43de
	pop af			;43df
	ret			;43e0
pagina:		; Ensena la pagina que va pegada a la llamada
	ex (sp),hl			;43e1   ; lo que va pegado a la llamada
	push af			;43e2
	ld a,(hl)			;43e3
	inc hl			;43e4
	rrca			;43e5   ; entre 8
	rrca			;43e6
	rrca			;43e7
	or 01fh		;43e8
	di			;43ea
	out (099h),a		;43eb
	ld a,082h		;43ed   ; R#2
	out (099h),a		;43ef
	ei			;43f1
	pop af			;43f2
	ex (sp),hl			;43f3   ; lo que va pegado a la llamada
	ret			;43f4
vram_in:		; Lee un byte de la VRAM
	push bc			;43f5
	ld bc,(0c72eh)		;43f6   ; 0xC72E puerto de lectura del VDP
	in a,(c)		;43fa   ; estado del VDP
	pop bc			;43fc
	ret			;43fd
vram_out:		; Escribe un byte
	push bc			;43fe
	ld bc,(0c72fh)		;43ff   ; 0xC72F puerto de escritura
	out (c),a		;4403   ; al VDP
	pop bc			;4405
	ret			;4406
puerto_escribe:		; Puerto de escritura en C. Nadie la llama
	push af			;4407
	ld a,(0c72fh)		;4408   ; 0xC72F puerto de escritura
	ld c,a			;440b
	pop af			;440c
	ret			;440d
puerto_lee:		; Puerto de lectura en C
	push af			;440e
	ld a,(0c72eh)		;440f   ; 0xC72E puerto de lectura del VDP
	ld c,a			;4412
	pop af			;4413
	ret			;4414

; ----------------------------------------------------------------------
; ===== TEXTOS =====
; ----------------------------------------------------------------------
sitio:		; Pone el cursor en el sitio que va pegado a la llamada: columna y fila
	ex (sp),hl			;4415   ; lo que va pegado a la llamada
	push de			;4416
	ld e,(hl)			;4417
	inc hl			;4418
	ld d,(hl)			;4419
	inc hl			;441a
	ld (0c730h),de		;441b   ; 0xC730 cursor: columna
	pop de			;441f
	ex (sp),hl			;4420   ; lo que va pegado a la llamada
	ret			;4421
sitio_da:		; El cursor, en DE
	ld de,(0c730h)		;4422   ; 0xC730 cursor: columna
	ret			;4426
sitio_de:		; El cursor, de DE
	ld (0c730h),de		;4427   ; 0xC730 cursor: columna
	ret			;442b
tinta:		; Colores del texto, pegados a la llamada: tinta y papel
	ex (sp),hl			;442c   ; lo que va pegado a la llamada
	push af			;442d
	ld a,(hl)			;442e
	inc hl			;442f
	ld (0c732h),a		;4430   ; 0xC732 tinta
	ld a,(hl)			;4433
	inc hl			;4434
	ld (0c733h),a		;4435   ; 0xC733 papel
	pop af			;4438
	ex (sp),hl			;4439   ; lo que va pegado a la llamada
	ret			;443a
por32:		; HL x 32
	add hl,hl			;443b   ; x2
	add hl,hl			;443c   ; x4
por32_443D:
	add hl,hl			;443d   ; x8
por32_443E:
	add hl,hl			;443e   ; x16
	add hl,hl			;443f   ; x2
	ret			;4440
numero2:		; El byte de HL en decimal, dos cifras, en C759
	push af			;4441   ; guarda los registros
	push bc			;4442
	push de			;4443
	push hl			;4444
	ld a,002h		;4445
	ld d,000h		;4447
	ld e,(hl)			;4449
	ld bc,00000h		;444a
	ld hl,0c759h		;444d   ; 0xC759 numero en letras
	call decimal		;4450   ; decimal: CB
	jr sale4		;4453   ; sale4: Recupera los cuatro registros y vuelve
numero3:		; Tres cifras
	push af			;4455   ; guarda los registros
	push bc			;4456
	push de			;4457
	push hl			;4458
	ld a,003h		;4459
	ld d,000h		;445b
	ld e,(hl)			;445d
	ld bc,00000h		;445e
	ld hl,0c759h		;4461   ; 0xC759 numero en letras
	call decimal		;4464   ; decimal: CB
sale4:		; Recupera los cuatro registros y vuelve
	pop hl			;4467
	pop de			;4468
	pop bc			;4469
	pop af			;446a
	ret			;446b

; ----------------------------------------------------------------------
; DATOS potencias: 1, 10, 100, 1.000, 10.000 y 100.000, a cuatro bytes
;   0x446c..0x4484  (24 bytes)
DATA_potencias:
	defb 001h,000h,000h,000h	; 446c
	defb 00ah,000h,000h,000h	; 4470
	defb 064h,000h,000h,000h	; 4474
	defb 0e8h,003h,000h,000h	; 4478
	defb 010h,027h,000h,000h	; 447c
	defb 0a0h,086h,001h,000h	; 4480

; ======================================================================
; CODIGO 0x4484..0x45a9  (293 bytes)
; ======================================================================


decimal:		; CB:DE en decimal, restando potencias
	ld (0c726h),a		;4484   ; 0xC726 cifras
	ld (0c727h),hl		;4487   ; 0xC727 donde se escriben
	ld (0c729h),de		;448a   ; 0xC729 numero (bajo)
	ld (0c72bh),bc		;448e   ; 0xC72B numero (alto)
	ld a,00ah		;4492
decimal_cifra:		; Una cifra
	push af			;4494
	ld hl,04468h		;4495
	add a,a			;4498   ; x2
	add a,a			;4499   ; x4
	ld d,000h		;449a   ; DE = A
	ld e,a			;449c
	add hl,de			;449d
	xor a			;449e
decimal_resta:		; Resta hasta pasarse
	call resta32		;449f   ; resta32: Resta de 32 bits
	jr c,decimal_pon		;44a2   ; decimal_pon: La escribe si cabe
	add a,001h		;44a4
	ld (0c729h),de		;44a6   ; 0xC729 numero (bajo)
	ld (0c72bh),bc		;44aa   ; 0xC72B numero (alto)
	jr decimal_resta		;44ae   ; decimal_resta: Resta hasta pasarse
decimal_pon:		; La escribe si cabe
	ld b,a			;44b0
	pop af			;44b1
	ld c,a			;44b2
	ld a,(0c726h)		;44b3   ; 0xC726 cifras
	cp c			;44b6
	jr c,decimal_sigue		;44b7   ; decimal_sigue: La siguiente
	sub c			;44b9
	ld e,a			;44ba   ; DE = A
	ld d,000h		;44bb
	ld hl,(0c727h)		;44bd   ; 0xC727 donde se escriben
	add hl,de			;44c0
	ld a,030h		;44c1
	or b			;44c3
	ld (hl),a			;44c4
decimal_sigue:		; La siguiente
	ld a,c			;44c5
	dec a			;44c6
	jr nz,decimal_cifra		;44c7   ; decimal_cifra: Una cifra
	ret			;44c9
resta32:		; Resta de 32 bits
	push hl			;44ca
	ld e,(hl)			;44cb
	inc hl			;44cc
	ld d,(hl)			;44cd
	inc hl			;44ce
	ld c,(hl)			;44cf
	inc hl			;44d0
	ld b,(hl)			;44d1
	ld hl,(0c729h)		;44d2   ; 0xC729 numero (bajo)
	or a			;44d5   ; sin acarreo
	sbc hl,de		;44d6
	ex de,hl			;44d8   ; cambia DE y HL
	ld hl,(0c72bh)		;44d9   ; 0xC72B numero (alto)
	sbc hl,bc		;44dc
	ld b,h			;44de
	ld c,l			;44df
	pop hl			;44e0
	ret			;44e1
texto_n:		; B letras de HL, sin los ceros de delante; los dakuten van encima de la letra anterior
	push af			;44e2
	push bc			;44e3
	push de			;44e4
	ld c,000h		;44e5
texto_n_44E7:
	ld a,(hl)			;44e7
	inc hl			;44e8
	cp 030h		;44e9   ; ¿un cero?
	jr z,texto_n_44EF		;44eb   ; texto_n_44EF
	ld c,001h		;44ed
texto_n_44EF:
	cp 030h		;44ef   ; ¿un cero?
	jr nz,texto_n_44F9		;44f1   ; texto_n_44F9
	inc c			;44f3
	dec c			;44f4
	jr nz,texto_n_44F9		;44f5   ; texto_n_44F9
	ld a,020h		;44f7
texto_n_44F9:
	cp 0deh		;44f9   ; dakuten
	jr nz,texto_n_4502		;44fb   ; texto_n_4502
	call letra		;44fd   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr texto_n_452E		;4500   ; texto_n_452E
texto_n_4502:
	cp 0dfh		;4502   ; circulito
	jr nz,texto_n_450B		;4504   ; texto_n_450B
	call letra		;4506   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr texto_n_452E		;4509   ; texto_n_452E
texto_n_450B:
	call letra		;450b   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld a,(hl)			;450e
	cp 0dfh		;450f   ; circulito
	jr nz,texto_n_4515		;4511   ; texto_n_4515
	ld a,0deh		;4513
texto_n_4515:
	cp 0deh		;4515   ; dakuten
	jr z,texto_n_452E		;4517   ; texto_n_452E
	ld de,(0c730h)		;4519   ; 0xC730 cursor: columna
	push de			;451d
	dec d			;451e
	dec e			;451f
	ld (0c730h),de		;4520   ; 0xC730 cursor: columna
	ld a,020h		;4524   ; letra 0x20
	call letra		;4526   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	pop de			;4529
	ld (0c730h),de		;452a   ; 0xC730 cursor: columna
texto_n_452E:
	djnz texto_n_44E7		;452e   ; texto_n_44E7
	pop de			;4530
	pop bc			;4531
	pop af			;4532
	ret			;4533
texto_n0:		; Igual, con los ceros
	push af			;4534
	push bc			;4535
	push de			;4536
texto_n0_4537:
	ld a,(hl)			;4537
	inc hl			;4538
	cp 0deh		;4539   ; dakuten
	jr nz,texto_n0_4542		;453b   ; texto_n0_4542
	call letra		;453d   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr texto_n0_456E		;4540   ; texto_n0_456E
texto_n0_4542:
	cp 0dfh		;4542   ; circulito
	jr nz,texto_n0_454B		;4544   ; texto_n0_454B
	call letra		;4546   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr texto_n0_456E		;4549   ; texto_n0_456E
texto_n0_454B:
	call letra		;454b   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld a,(hl)			;454e
	cp 0dfh		;454f   ; circulito
	jr nz,texto_n0_4555		;4551   ; texto_n0_4555
	ld a,0deh		;4553
texto_n0_4555:
	cp 0deh		;4555   ; dakuten
	jr z,texto_n0_456E		;4557   ; texto_n0_456E
	ld de,(0c730h)		;4559   ; 0xC730 cursor: columna
	push de			;455d
	dec d			;455e
	dec e			;455f
	ld (0c730h),de		;4560   ; 0xC730 cursor: columna
	ld a,020h		;4564   ; letra 0x20
	call letra		;4566   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	pop de			;4569
	ld (0c730h),de		;456a   ; 0xC730 cursor: columna
texto_n0_456E:
	djnz texto_n0_4537		;456e   ; texto_n0_4537
	pop de			;4570
	pop bc			;4571
	pop af			;4572
	ret			;4573
espacio:		; Un espacio
	push af			;4574
	ld a,020h		;4575   ; letra 0x20
	call letra		;4577   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	pop af			;457a
	ret			;457b
texto:		; El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes
	ex (sp),hl			;457c   ; lo que va pegado a la llamada
	push af			;457d
texto_457E:
	ld a,(hl)			;457e
	inc hl			;457f
	or a			;4580
	jr nz,texto_byte		;4581   ; texto_byte: Letra u orden
	pop af			;4583
	ex (sp),hl			;4584   ; lo que va pegado a la llamada
	ret			;4585
texto_byte:		; Letra u orden
	cp 010h		;4586
	jr nc,texto_letra		;4588   ; texto_letra: Una letra
	call texto_orden		;458a   ; texto_orden: Salta a la de la tabla
	jr texto_457E		;458d   ; texto_457E
texto_letra:		; Una letra
	call letra		;458f   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr texto_457E		;4592   ; texto_457E
texto_orden:		; Salta a la de la tabla
	push hl			;4594
	push af			;4595
	push bc			;4596
	push de			;4597
	ld h,000h		;4598   ; HL = A
	ld l,a			;459a
	add hl,hl			;459b   ; x2
	ld de,045a9h		;459c
	add hl,de			;459f   ; a la tabla
	ld a,(hl)			;45a0   ; el puntero
	inc hl			;45a1
	ld h,(hl)			;45a2
	ld l,a			;45a3
	pop de			;45a4
	pop bc			;45a5
	pop af			;45a6
	ex (sp),hl			;45a7   ; lo que va pegado a la llamada
	ret			;45a8

; ----------------------------------------------------------------------
; DATOS p_ordenes: Ordenes: 0 nada, 1 sitio, 2 colores, 3 katakana, 4 hiragana
;   y 5 como sale la letra
;   0x45a9..0x45b5  (12 bytes)
DATA_p_ordenes:
	defw 045bfh,045b5h,045c0h,045cdh,045d4h,045dch	; 45a9

; ----------------------------------------------------------------------
; DATOS texto_ordenes: Las seis, en codigo: se llega con el `ex (sp),hl` de
;   45A7
;   0x45b5..0x45e4  (47 bytes)
DATA_texto_ordenes:
	defb 0d5h,05eh,023h,056h,023h,0edh,053h,030h,0c7h,0d1h,0c9h,0f5h,07eh,023h,032h,032h	; 45b5  .^#V#.S0....~#22
	defb 0c7h,07eh,023h,032h,033h,0c7h,0f1h,0c9h,0f5h,0afh,032h,054h,0c7h,0f1h,0c9h,0f5h	; 45c5  .~#23.....2T....
	defb 03eh,001h,032h,054h,0c7h,0f1h,0c9h,0f5h,07eh,023h,032h,057h,0c7h,0f1h,0c9h	; 45d5  >.2T....~#2W...

; ======================================================================
; CODIGO 0x45e4..0x4709  (293 bytes)
; ======================================================================


letra:		; Pinta la letra A en el cursor y avanza. Los dakuten retroceden una casilla y suben una fila
	push af			;45e4   ; guarda los registros
	push bc			;45e5
	push de			;45e6
	push hl			;45e7
	ld hl,0c754h		;45e8   ; 0xC754 1: katakana a hiragana
	inc (hl)			;45eb
	dec (hl)			;45ec
	call nz,a_hiragana		;45ed   ; a_hiragana: De katakana a hiragana, si C754 lo pide
	cp 0deh		;45f0   ; dakuten
letra_handaku:		; El circulito
	jr nz,letra_handaku2		;45f2   ; letra_handaku2: Igual con 0xDF
	ld de,(0c730h)		;45f4   ; 0xC730 cursor: columna
	dec e			;45f8
	push de			;45f9
	dec d			;45fa
	ld (0c730h),de		;45fb   ; 0xC730 cursor: columna
	call letra_pinta		;45ff   ; letra_pinta: La lee de la pagina 1, le pone los colores y la escribe a cuatro bits
	pop de			;4602
	ld (0c730h),de		;4603   ; 0xC730 cursor: columna
	jr letra_avanza_4625		;4607   ; letra_avanza_4625
letra_handaku2:		; Igual con 0xDF
	cp 0dfh		;4609   ; circulito
	jr nz,letra_avanza		;460b   ; letra_avanza: A la columna siguiente, y a la fila siguiente al llegar a 32
	ld de,(0c730h)		;460d   ; 0xC730 cursor: columna
	dec e			;4611
	push de			;4612
	dec d			;4613
	ld (0c730h),de		;4614   ; 0xC730 cursor: columna
	call letra_pinta		;4618   ; letra_pinta: La lee de la pagina 1, le pone los colores y la escribe a cuatro bits
	pop de			;461b
	ld (0c730h),de		;461c   ; 0xC730 cursor: columna
	jr letra_avanza_4625		;4620   ; letra_avanza_4625
letra_avanza:		; A la columna siguiente, y a la fila siguiente al llegar a 32
	call letra_pinta		;4622   ; letra_pinta: La lee de la pagina 1, le pone los colores y la escribe a cuatro bits
letra_avanza_4625:
	ld a,(0c730h)		;4625   ; 0xC730 cursor: columna
	inc a			;4628
	cp 020h		;4629   ; ¿un espacio?
	jr nz,letra_avanza_4632		;462b   ; letra_avanza_4632
	ld hl,0c731h		;462d   ; 0xC731 cursor: fila
	inc (hl)			;4630
	xor a			;4631
letra_avanza_4632:
	ld (0c730h),a		;4632   ; 0xC730 cursor: columna
	jp sale4		;4635   ; sale4: Recupera los cuatro registros y vuelve
letra_pinta:		; La lee de la pagina 1, le pone los colores y la escribe a cuatro bits por punto
	ld h,000h		;4638   ; HL = A
	ld l,a			;463a
	call por32		;463b   ; por32: HL x 32
	set 7,h		;463e
	di			;4640
	xor a			;4641
	call vram_lee		;4642   ; vram_lee: Prepara la lectura en A
	ld hl,0c734h		;4645   ; 0xC734 letra, 32 bytes
	ld b,020h		;4648   ; 32
letra_pinta_464A:
	call vram_in		;464a   ; vram_in: Lee un byte de la VRAM
	ld (hl),a			;464d
	inc hl			;464e
	djnz letra_pinta_464A		;464f   ; letra_pinta_464A
	ei			;4651
	call colorea		;4652   ; colorea: Cambia los 0 y los F de los 32 bytes por los dos colores
	ld hl,(0c730h)		;4655   ; 0xC730 cursor: columna
	call por32_443E		;4658   ; por32_443E
	ld a,(0c757h)		;465b   ; 0xC757 pagina donde se escribe
	ld c,000h		;465e
	cp 002h		;4660
	jr c,letra_pag		;4662   ; letra_pag: En que pagina, segun C757
	ld c,001h		;4664
letra_pag:		; En que pagina, segun C757
	bit 0,a		;4666
	jr z,letra_pag_466E		;4668   ; letra_pag_466E
	ld de,08000h		;466a
	add hl,de			;466d
letra_pag_466E:
	ld de,0c734h		;466e   ; 0xC734 letra, 32 bytes
	ld b,008h		;4671   ; ocho
letra_linea:		; Una linea de ocho
	push bc			;4673
	di			;4674
	ld a,c			;4675
	call vram_escribe		;4676   ; vram_escribe: Prepara la escritura en A
	ld b,004h		;4679
letra_linea_467B:
	ld a,(de)			;467b
	inc de			;467c
	call vram_out		;467d   ; vram_out: Escribe un byte
	djnz letra_linea_467B		;4680   ; letra_linea_467B
	ei			;4682
	ld bc,00080h		;4683
	add hl,bc			;4686
	pop bc			;4687
	djnz letra_linea		;4688   ; letra_linea: Una linea de ocho
	ret			;468a
a_hiragana:		; De katakana a hiragana, si C754 lo pide: baja 0x20 o sube 0x20
	cp 0a6h		;468b
	jr c,a_hiragana_4695		;468d   ; a_hiragana_4695
	cp 0b0h		;468f
	jr nc,a_hiragana_4695		;4691   ; a_hiragana_4695
	jr baja32		;4693   ; baja32: 0x20 menos
a_hiragana_4695:
	cp 0b1h		;4695
	jr c,a_hiragana_469F		;4697   ; a_hiragana_469F
	cp 0c0h		;4699   ; ¿192?
	jr nc,a_hiragana_469F		;469b   ; a_hiragana_469F
	jr baja32		;469d   ; baja32: 0x20 menos
a_hiragana_469F:
	cp 0c0h		;469f   ; ¿192?
	jr c,a_hiragana_46A9		;46a1   ; a_hiragana_46A9
	cp 0deh		;46a3   ; dakuten
	jr nc,a_hiragana_46A9		;46a5   ; a_hiragana_46A9
	jr sube32		;46a7   ; sube32: 0x20 mas
a_hiragana_46A9:
	ret			;46a9
baja32:		; 0x20 menos
	sub 020h		;46aa
	ret			;46ac
sube32:		; 0x20 mas
	add a,020h		;46ad
	ret			;46af
colorea:		; Cambia los 0 y los F de los 32 bytes por los dos colores
	ld de,(0c732h)		;46b0   ; 0xC732 tinta
	ld hl,000ffh		;46b4
	or a			;46b7   ; sin acarreo
	sbc hl,de		;46b8
	ret z			;46ba
	ld hl,0c734h		;46bb   ; 0xC734 letra, 32 bytes
	ld b,020h		;46be   ; 32
colorea_byte:		; Uno
	push de			;46c0
	ld a,(hl)			;46c1
	push af			;46c2
	xor 0ffh		;46c3
	and d			;46c5
	ld d,a			;46c6
	pop af			;46c7
	and e			;46c8
	or d			;46c9
	ld (hl),a			;46ca
	inc hl			;46cb
	pop de			;46cc
	djnz colorea_byte		;46cd   ; colorea_byte: Uno
	ret			;46cf
sube_letras:		; Las 256 letras, de un bit a cuatro bits por punto, a la pagina 1
	di			;46d0
	ld hl,08000h		;46d1   ; VRAM 0x8000
	xor a			;46d4
	call vram_escribe		;46d5   ; vram_escribe: Prepara la escritura en A
	ld hl,09000h		;46d8
	ld bc,00800h		;46db
sube_letras_46DE:
	ld a,(hl)			;46de
	inc hl			;46df
	call expande		;46e0   ; expande: Un byte a cuatro
	dec bc			;46e3
	ld a,c			;46e4   ; ¿BC = 0?
	or b			;46e5
	jr nz,sube_letras_46DE		;46e6   ; sube_letras_46DE
	ei			;46e8
	ret			;46e9
expande:		; Un byte a cuatro
	push bc			;46ea
	push de			;46eb
	push hl			;46ec
	ld b,004h		;46ed
expande_46EF:
	ld l,000h		;46ef
	rlca			;46f1
	rl l		;46f2
	rlca			;46f4
	rl l		;46f5
	push af			;46f7
	ld h,000h		;46f8
	ld de,04709h		;46fa
	add hl,de			;46fd
	ld a,(hl)			;46fe
	call vram_out		;46ff   ; vram_out: Escribe un byte
	pop af			;4702
	djnz expande_46EF		;4703   ; expande_46EF
	pop hl			;4705
	pop de			;4706
	pop bc			;4707
	ret			;4708

; ----------------------------------------------------------------------
; DATOS t_expande: De dos bits a un byte
;   0x4709..0x470d  (4 bytes)
DATA_t_expande:
	defb 000h,00fh,0f0h,0ffh	; 4709

; ======================================================================
; CODIGO 0x470d..0x4a59  (844 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MANDOS =====
; ----------------------------------------------------------------------
mando_j1:		; Jugador 1: teclado o mando 1
	push bc			;470d
	call 0c021h		;470e   ; b02 r_teclas1: Jugador 1 por el teclado
	ld b,a			;4711
	call 0c027h		;4712   ; b02 r_mando1: Jugador 1 por el mando 1
	or b			;4715
	pop bc			;4716
	ret			;4717
mando_j2:		; Jugador 2: teclado o mando 2
	push bc			;4718
	call 0c024h		;4719   ; b02 r_teclas2: Jugador 2 por el teclado
	ld b,a			;471c
	call 0c02ah		;471d   ; b02 r_mando2: Jugador 2 por el mando 2
	or b			;4720
	pop bc			;4721
	ret			;4722
mando_todos:		; Cualquiera de los dos. Nadie la llama
	call mando_j1		;4723   ; mando_j1: Jugador 1
	ld b,a			;4726
	call mando_j2		;4727   ; mando_j2: Jugador 2
	or b			;472a
	ret			;472b
sube_cursor:		; El dibujo del cursor, ocho lineas, y su color
	push af			;472c
	push bc			;472d
	push hl			;472e
	di			;472f
	push hl			;4730
	xor a			;4731
	ld hl,0f800h		;4732   ; VRAM 0xF800
	call vram_escribe		;4735   ; vram_escribe: Prepara la escritura en A
	pop hl			;4738
	ld b,008h		;4739   ; ocho
sube_cursor_473B:
	ld a,(hl)			;473b
	inc hl			;473c
	call vram_out		;473d   ; vram_out: Escribe un byte
	djnz sube_cursor_473B		;4740   ; sube_cursor_473B
	ld b,068h		;4742
sube_cursor_4744:
	xor a			;4744
	call vram_out		;4745   ; vram_out: Escribe un byte
	djnz sube_cursor_4744		;4748   ; sube_cursor_4744
	xor a			;474a
	ld hl,0f400h		;474b   ; VRAM 0xF400
	call vram_escribe		;474e   ; vram_escribe: Prepara la escritura en A
	ld b,070h		;4751
sube_cursor_4753:
	ld a,00fh		;4753
	call vram_out		;4755   ; vram_out: Escribe un byte
	djnz sube_cursor_4753		;4758   ; sube_cursor_4753
	ei			;475a
	pop hl			;475b
	pop bc			;475c
	pop af			;475d
	ret			;475e
pon_cursor:		; El cursor en DE; con L en 0 o en 0x80 cambia de dibujo, y asi parpadea
	push af			;475f
	push bc			;4760
	push hl			;4761
	ld a,l			;4762
	or a			;4763
	jr nz,pon_cursor_476A		;4764   ; pon_cursor_476A
	ld b,000h		;4766
	jr pon_cursor_4774		;4768   ; pon_cursor_4774
pon_cursor_476A:
	cp 080h		;476a
	jr nz,pon_cursor_4772		;476c   ; pon_cursor_4772
	ld b,004h		;476e
	jr pon_cursor_4774		;4770   ; pon_cursor_4774
pon_cursor_4772:
	jr pon_cursor_4777		;4772   ; pon_cursor_4777
pon_cursor_4774:
	call cursor_sprite		;4774   ; cursor_sprite: Escribe el sprite
pon_cursor_4777:
	pop hl			;4777
	pop bc			;4778
	pop af			;4779
	ret			;477a
cursor_sprite:		; Escribe el sprite
	di			;477b
	xor a			;477c
	ld hl,0f600h		;477d   ; VRAM 0xF600
	call vram_escribe		;4780   ; vram_escribe: Prepara la escritura en A
	ld a,d			;4783
	add a,a			;4784   ; x2
	add a,a			;4785   ; x4
	add a,a			;4786   ; x8
	dec a			;4787
	call vram_out		;4788   ; vram_out: Escribe un byte
	ld a,e			;478b
	add a,a			;478c   ; x2
	add a,a			;478d   ; x4
	add a,a			;478e   ; x8
	call vram_out		;478f   ; vram_out: Escribe un byte
	ld a,b			;4792
	call vram_out		;4793   ; vram_out: Escribe un byte
	call vram_out		;4796   ; vram_out: Escribe un byte
	ld a,0d8h		;4799
	call vram_out		;479b   ; vram_out: Escribe un byte
	ei			;479e
	ret			;479f
elige_modo:		; Elige una de A lineas con el cursor. Si nadie toca nada en 65.536 vueltas, vuelve con acarreo: demostracion
	push bc			;47a0
	push de			;47a1
	push hl			;47a2
	ld hl,00000h		;47a3
	ld (0cc1eh),hl		;47a6   ; 0xCC1E cuenta para la demostracion
	ld hl,05780h		;47a9
	call sube_cursor		;47ac   ; sube_cursor: El dibujo del cursor, ocho lineas, y su color
	ld c,a			;47af
	ld de,(0c730h)		;47b0   ; 0xC730 cursor: columna
	ld hl,00000h		;47b4
elige_modo_47B7:
	call pon_cursor		;47b7   ; pon_cursor: El cursor en DE
	inc l			;47ba
elige_mira:		; Mira los mandos
	call mando_j1		;47bb   ; mando_j1: Jugador 1
	push af			;47be
	push hl			;47bf
	or a			;47c0
	jr nz,elige_algo		;47c1   ; elige_algo: Han tocado algo
	ld hl,(0cc1eh)		;47c3   ; 0xCC1E cuenta para la demostracion
	dec hl			;47c6
	ld (0cc1eh),hl		;47c7   ; 0xCC1E cuenta para la demostracion
	ld a,l			;47ca   ; ¿HL = 0?
	or h			;47cb
	jr nz,elige_mira_47D3		;47cc   ; elige_mira_47D3
	pop hl			;47ce
	pop af			;47cf
	scf			;47d0   ; acarreo
	jr elige_ya_47FD		;47d1   ; elige_ya_47FD
elige_mira_47D3:
	jr elige_algo_47DB		;47d3   ; elige_algo_47DB
elige_algo:		; Han tocado algo
	ld hl,00000h		;47d5
	ld (0cc1eh),hl		;47d8   ; 0xCC1E cuenta para la demostracion
elige_algo_47DB:
	pop hl			;47db
	pop af			;47dc
elige_que:		; Boton, arriba o abajo
	bit 4,a		;47dd   ; ¿boton?
	jr nz,elige_ya		;47df   ; elige_ya: Boton
	bit 1,a		;47e1   ; ¿arriba?
	jr nz,elige_sube		;47e3   ; elige_sube: Arriba
	bit 3,a		;47e5   ; ¿abajo?
	jr nz,elige_que_47EB		;47e7   ; elige_que_47EB
	jr elige_modo_47B7		;47e9   ; elige_modo_47B7
elige_que_47EB:
	ld a,h			;47eb
	inc a			;47ec
	cp c			;47ed
	jr nc,elige_que_47F2		;47ee   ; elige_que_47F2
	inc d			;47f0
	inc h			;47f1
elige_que_47F2:
	jr elige_modo_47B7		;47f2   ; elige_modo_47B7
elige_sube:		; Arriba
	ld a,h			;47f4
	or a			;47f5
	jr z,elige_sube_47FA		;47f6   ; elige_sube_47FA
	dec d			;47f8
	dec h			;47f9
elige_sube_47FA:
	jr elige_modo_47B7		;47fa   ; elige_modo_47B7
elige_ya:		; Boton: la linea, en A
	or a			;47fc
elige_ya_47FD:
	ld a,h			;47fd
	pop hl			;47fe
	pop de			;47ff
	pop bc			;4800
	ret			;4801

; ----------------------------------------------------------------------
; ===== INTERRUPCIONES DE LOS MENUS =====
; ----------------------------------------------------------------------
corte_circuitos:		; Pantalla en tres tramos para la lista de circuitos: el del medio corre
	push af			;4802
	push hl			;4803
	di			;4804
	ld hl,0c760h		;4805   ; 0xC760 pagina de cada tramo
	ld (hl),01fh		;4808
	inc hl			;480a
	ld (hl),05fh		;480b
	inc hl			;480d
	ld (hl),03fh		;480e
	ld a,01fh		;4810
	out (099h),a		;4812
	ld a,093h		;4814   ; R#19: linea de la interrupcion
	out (099h),a		;4816
	ld a,016h		;4818
	out (099h),a		;481a
	ld a,080h		;481c   ; R#0
	out (099h),a		;481e
	ld a,022h		;4820
	out (099h),a		;4822
	ld a,081h		;4824   ; R#1
	out (099h),a		;4826
	ld hl,(0fd9ah)		;4828   ; 0xFD9A H.KEYI
	ld (0cc12h),hl		;482b   ; 0xCC12 H.KEYI guardado
	ld hl,(0fd9ch)		;482e   ; 0xFD9C H.KEYI, 2
	ld (0cc14h),hl		;4831   ; 0xCC14 H.KEYI guardado, 2
	ld hl,0c3f1h		;4834
	ld (0fd9ah),hl		;4837   ; 0xFD9A H.KEYI
	ld hl,int_circuitos		;483a
	ld (0fd9ch),hl		;483d   ; 0xFD9C H.KEYI, 2
	xor a			;4840
	ld (0c755h),a		;4841   ; 0xC755 lista: desplazamiento
	ld (0c756h),a		;4844   ; 0xC756 tramo de pantalla
	ei			;4847
	call espera_tramo		;4848   ; espera_tramo: Espera a la interrupcion de linea
	pop hl			;484b
	pop af			;484c
	ret			;484d
corte_nombre:		; Pantalla en dos tramos para el nombre
	push af			;484e
	push hl			;484f
	di			;4850
	ld hl,0c760h		;4851   ; 0xC760 pagina de cada tramo
	ld (hl),01fh		;4854
	inc hl			;4856
	ld (hl),01fh		;4857
	inc hl			;4859
	ld a,045h		;485a
	out (099h),a		;485c
	ld a,093h		;485e   ; R#19: linea de la interrupcion
	out (099h),a		;4860
	ld a,016h		;4862
	out (099h),a		;4864
	ld a,080h		;4866   ; R#0
	out (099h),a		;4868
	ld hl,(0fd9ah)		;486a   ; 0xFD9A H.KEYI
	ld (0cc12h),hl		;486d   ; 0xCC12 H.KEYI guardado
	ld hl,(0fd9ch)		;4870   ; 0xFD9C H.KEYI, 2
	ld (0cc14h),hl		;4873   ; 0xCC14 H.KEYI guardado, 2
	ld hl,0c3f1h		;4876
	ld (0fd9ah),hl		;4879   ; 0xFD9A H.KEYI
	ld hl,int_nombre		;487c
	ld (0fd9ch),hl		;487f   ; 0xFD9C H.KEYI, 2
	ld a,001h		;4882
	ld (0c756h),a		;4884   ; 0xC756 tramo de pantalla
	ei			;4887
	call espera_tramo		;4888   ; espera_tramo: Espera a la interrupcion de linea
	pop hl			;488b
	pop af			;488c
	ret			;488d
corte_no:		; Vuelve a dejar la interrupcion como estaba
	di			;488e
	ld a,006h		;488f
	out (099h),a		;4891
	ld a,080h		;4893   ; R#0
	out (099h),a		;4895
	xor a			;4897
	out (099h),a		;4898
	ld a,097h		;489a   ; R#23: desplazamiento
	out (099h),a		;489c
	ld hl,(0cc12h)		;489e   ; 0xCC12 H.KEYI guardado
	ld (0fd9ah),hl		;48a1   ; 0xFD9A H.KEYI
	ld hl,(0cc14h)		;48a4   ; 0xCC14 H.KEYI guardado, 2
	ld (0fd9ch),hl		;48a7   ; 0xFD9C H.KEYI, 2
	ei			;48aa
	ret			;48ab
int_circuitos:		; H.KEYI: si es la del cuadro, sigue la BIOS; si es la de linea, el tramo que toque
	di			;48ac
	ld c,099h		;48ad   ; registros del VDP
	in a,(c)		;48af   ; estado del VDP
	and 080h		;48b1   ; el bit 7
	jr z,int_circuitos2		;48b3   ; int_circuitos2: La de linea
	call 0fd9fh		;48b5   ; H.TIMI: la musica
	jp int_sale		;48b8   ; int_sale: Recupera todos los registros
int_circuitos2:		; La de linea
	ld a,001h		;48bb
	out (c),a		;48bd   ; al VDP
	ld a,08fh		;48bf   ; R#15: que estado
	out (c),a		;48c1
	in a,(c)		;48c3   ; estado del VDP
	ld b,000h		;48c5
	out (c),b		;48c7   ; al VDP
	ld b,08fh		;48c9
	out (c),b		;48cb   ; al VDP
	and 001h		;48cd   ; par o impar
	jr z,int_sale		;48cf   ; int_sale: Recupera todos los registros
	ld hl,(0c756h)		;48d1   ; 0xC756 tramo de pantalla
	ld h,000h		;48d4
	ld de,0c760h		;48d6   ; 0xC760 pagina de cada tramo
	add hl,de			;48d9
	ld a,(hl)			;48da
	out (c),a		;48db   ; al VDP
	ld a,082h		;48dd   ; R#2: pagina
	out (c),a		;48df
	ld a,(0c756h)		;48e1   ; 0xC756 tramo de pantalla
	or a			;48e4
	jr nz,int_tramo1		;48e5   ; int_tramo1: El del medio
	ld a,(0c755h)		;48e7   ; 0xC755 lista: desplazamiento
	sub 020h		;48ea
	out (c),a		;48ec   ; al VDP
	ld b,097h		;48ee   ; R#23
	out (c),b		;48f0
	add a,09fh		;48f2
	out (c),a		;48f4   ; al VDP
	ld a,093h		;48f6   ; R#19: linea de la interrupcion
	out (c),a		;48f8
	ld a,088h		;48fa
	out (c),a		;48fc   ; al VDP
	ld a,088h		;48fe
	out (c),a		;4900   ; al VDP
	jr int_sigue		;4902   ; int_sigue: El tramo siguiente
int_tramo1:		; El del medio: con el desplazamiento de C75F
	cp 001h		;4904
	jr nz,int_tramo2		;4906   ; int_tramo2: El de abajo
	ld a,(0c75fh)		;4908   ; 0xC75F ficha que se ensena
	out (c),a		;490b   ; al VDP
	ld b,097h		;490d   ; R#23
	out (c),b		;490f
	ld b,08ah		;4911
	out (c),b		;4913   ; al VDP
	ld b,088h		;4915
	out (c),b		;4917   ; al VDP
	add a,0bfh		;4919
	out (c),a		;491b   ; al VDP
	ld a,093h		;491d   ; R#19: linea de la interrupcion
	out (c),a		;491f
	jr int_sigue		;4921   ; int_sigue: El tramo siguiente
int_tramo2:		; El de abajo
	ld a,040h		;4923
	out (c),a		;4925   ; al VDP
	ld a,097h		;4927
	out (c),a		;4929   ; al VDP
	ld a,05fh		;492b
	out (c),a		;492d   ; al VDP
	ld a,093h		;492f   ; R#19: linea de la interrupcion
	out (c),a		;4931
int_sigue:		; El tramo siguiente
	ld hl,0c756h		;4933   ; 0xC756 tramo de pantalla
	ld a,(hl)			;4936
	inc a			;4937
	cp 003h		;4938
	jr nz,int_sigue_493D		;493a   ; int_sigue_493D
	xor a			;493c
int_sigue_493D:
	ld (hl),a			;493d
	xor a			;493e
	ld (0c758h),a		;493f   ; 0xC758 1: esperando al tramo
int_sale:		; Recupera todos los registros
	ei			;4942
	pop ix		;4943
	pop iy		;4945
	pop af			;4947
	pop bc			;4948
	pop de			;4949
	pop hl			;494a
	ex af,af'			;494b   ; guarda A
	exx			;494c   ; cambia de registros
	pop af			;494d
	pop bc			;494e
	pop de			;494f
	pop hl			;4950
	ret			;4951
int_nombre:		; Lo mismo, con dos tramos
	di			;4952
	ld c,099h		;4953   ; registros del VDP
	in a,(c)		;4955   ; estado del VDP
	and 080h		;4957   ; el bit 7
	jr z,int_nombre_4961		;4959   ; int_nombre_4961
	ei			;495b
	call 0fd9fh		;495c   ; H.TIMI: la musica
	jr int_sale		;495f   ; int_sale: Recupera todos los registros
int_nombre_4961:
	ld a,001h		;4961
	out (c),a		;4963   ; al VDP
	ld a,08fh		;4965   ; R#15: que estado
	out (c),a		;4967
	in a,(c)		;4969   ; estado del VDP
	ld b,000h		;496b
	out (c),b		;496d   ; al VDP
	ld b,08fh		;496f
	out (c),b		;4971   ; al VDP
	and 001h		;4973   ; par o impar
	jr z,int_nombre4		;4975   ; int_nombre4: Sale
	ld hl,(0c756h)		;4977   ; 0xC756 tramo de pantalla
	ld h,000h		;497a
	ld de,0c760h		;497c   ; 0xC760 pagina de cada tramo
	add hl,de			;497f
	ld a,(hl)			;4980
	out (c),a		;4981   ; al VDP
	ld a,082h		;4983   ; R#2: pagina
	out (c),a		;4985
	ld a,(0c756h)		;4987   ; 0xC756 tramo de pantalla
	or a			;498a
	jr nz,int_nombre2		;498b   ; int_nombre2: El de abajo
	ld a,045h		;498d
	out (c),a		;498f   ; al VDP
	ld a,093h		;4991   ; R#19: linea de la interrupcion
	out (c),a		;4993
	jr int_nombre3		;4995   ; int_nombre3: El otro
int_nombre2:		; El de abajo
	ld a,0bfh		;4997
	out (c),a		;4999   ; al VDP
	ld a,093h		;499b   ; R#19: linea de la interrupcion
	out (c),a		;499d
int_nombre3:		; El otro
	ld hl,0c756h		;499f   ; 0xC756 tramo de pantalla
	ld a,(hl)			;49a2
	xor 001h		;49a3
	ld (hl),a			;49a5
	xor a			;49a6
	ld (0c758h),a		;49a7   ; 0xC758 1: esperando al tramo
int_nombre4:		; Sale
	jr int_sale		;49aa   ; int_sale: Recupera todos los registros

; ----------------------------------------------------------------------
; ===== DEL TITULO A LA CARRERA =====
; ----------------------------------------------------------------------
partida:		; Titulo y, segun el modo, las pantallas que tocan: 0 TESTING, 1 GP, 2 GP a dos, 3 demostracion
	call titulo		;49ac   ; titulo: Logotipo, los tres modos y los rotulos
	or a			;49af   ; 0: TESTING
	jr z,partida_prueba		;49b0   ; partida_prueba: TESTING
	cp 003h		;49b2   ; 3: demostracion
	jr z,partida_demo		;49b4   ; partida_demo: Demostracion
	srl a		;49b6
	ld (0c770h),a		;49b8   ; 0xC770 0 uno, 1 dos
	cp 001h		;49bb
	jr nz,partida_uno		;49bd   ; partida_uno: Uno solo
	ld a,001h		;49bf
	ld hl,0c70ch		;49c1   ; 0xC70C J1: nombre, 12 letras
	call nombre		;49c4   ; nombre: Pide el nombre del jugador A y lo deja en HL
	ld a,002h		;49c7
	ld hl,0c718h		;49c9   ; 0xC718 J2: nombre
	call nombre		;49cc   ; nombre: Pide el nombre del jugador A y lo deja en HL
	ld a,001h		;49cf
	call elige_equipo		;49d1   ; elige_equipo: Elige equipo
	ld (0c724h),a		;49d4   ; 0xC724 J1: piloto
	ld a,002h		;49d7
	call elige_equipo		;49d9   ; elige_equipo: Elige equipo
	ld hl,0c724h		;49dc   ; 0xC724 J1: piloto
	cp (hl)			;49df
	jr nz,partida_dos		;49e0   ; partida_dos: Dos jugadores
	xor 001h		;49e2
partida_dos:		; Dos jugadores: si eligen el mismo coche, el segundo lleva el otro piloto
	ld (0c725h),a		;49e4   ; 0xC725 J2 o marcado: piloto
	ld a,001h		;49e7
	jr partida_ajuste		;49e9   ; partida_ajuste: Los diez puntos
partida_uno:		; Uno solo: nombre, equipo y rival
	xor a			;49eb
	ld hl,0c70ch		;49ec   ; 0xC70C J1: nombre, 12 letras
	call nombre		;49ef   ; nombre: Pide el nombre del jugador A y lo deja en HL
	xor a			;49f2
	call elige_equipo		;49f3   ; elige_equipo: Elige equipo
	ld (0c724h),a		;49f6   ; 0xC724 J1: piloto
	call elige_rival		;49f9   ; elige_rival: Elige a quien vigilar
	ld (0c725h),a		;49fc   ; 0xC725 J2 o marcado: piloto
	xor a			;49ff
	jr partida_ajuste		;4a00   ; partida_ajuste: Los diez puntos
partida_demo:		; Demostracion
	call calla		;4a02   ; calla: Calla la musica
	call desaparece		;4a05   ; desaparece: A negro, y apaga la pantalla
demo_circuito:		; Un circuito al azar que no sea el de antes
	call azar		;4a08   ; azar: El registro R
	and 00fh		;4a0b   ; 0 a 15
	ld hl,0cc20h		;4a0d   ; 0xCC20 circuito de la ultima demostracion
	cp (hl)			;4a10
	jr z,demo_circuito		;4a11   ; demo_circuito: Un circuito al azar que no sea el de antes
	ld (hl),a			;4a13
	ld (0c700h),a		;4a14   ; 0xC700 circuito
	push af			;4a17
	call mapa		;4a18   ; el mapa
	pop af			;4a1b
	jr a_la_carrera		;4a1c   ; a_la_carrera: Calla y carga la carrera encima de C000
partida_prueba:		; TESTING: circuito, mapa y equipo
	call elige_circuito		;4a1e   ; elige_circuito: La lista de los 16, a dos paginas de alto, que corre con la interrupci
	and 00fh		;4a21   ; 0 a 15
	ld (0c700h),a		;4a23   ; 0xC700 circuito
	push af			;4a26
	call mapa		;4a27   ; mapa: El mapa con la ruta del circuito A, que parpadea un rato
	pop af			;4a2a
	xor a			;4a2b
	call elige_equipo		;4a2c   ; elige_equipo: Elige equipo
	ld (0c724h),a		;4a2f   ; 0xC724 J1: piloto
	xor a			;4a32
partida_ajuste:		; Los diez puntos
	call ajuste		;4a33   ; ajuste: Reparte diez puntos entre SPEED, direccion, neumaticos y nitro. Con A
a_la_carrera:		; Calla y carga la carrera encima de C000
	call desaparece		;4a36   ; desaparece: A negro, y apaga la pantalla
	call 0a006h		;4a39   ; b03 s_fuera: Quita el `jp` de H.TIMI
a_la_carrera2:		; El modulo 8, a 8000, y salta
	ld a,008h		;4a3c
	call 0c006h		;4a3e   ; b02 r_lee_8000: Lee el modulo A en 0x8000
	jr c,a_la_carrera2		;4a41   ; a_la_carrera2: El modulo 8, a 8000, y salta
	jp 08000h		;4a43   ; b08 carrera: Guarda H.KEYI, borra de C800 a D4FF, sube los dibujos y prepara los oc

; ----------------------------------------------------------------------
; ===== AJUSTE DEL COCHE =====
; ----------------------------------------------------------------------
ajuste:		; Reparte diez puntos entre SPEED, direccion, neumaticos y nitro. Con A distinto de 0, tambien el jugador 2
	ld (0cc17h),a		;4a46   ; 0xCC17 1: dos jugadores
	call borra_paginas		;4a49   ; borra_paginas: Borra las cuatro
	ld hl,04246h		;4a4c   ; la paleta
	call pon_paleta		;4a4f   ; pon_paleta: Los 16 colores de HL al puerto 9A
	xor a			;4a52
	ld (0c757h),a		;4a53   ; 0xC757 pagina donde se escribe
	call texto		;4a56   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_ajuste: "SETTING" y los marcos de "2 PLAYER" y "1 PLAYER"
;   0x4a59..0x4a8a  (49 bytes)
DATA_t_ajuste:
	defb 002h,0ffh,000h,001h,00ch,002h,053h,045h,054h,054h,049h,04eh,047h,001h,000h,004h	; 4a59  ......SETTING...
	defb 019h,01dh,01dh,020h,032h,020h,050h,04ch,041h,059h,045h,052h,020h,01dh,01dh,01ah	; 4a69  ... 2 PLAYER ...
	defb 019h,01dh,01dh,020h,031h,020h,050h,04ch,041h,059h,045h,052h,020h,01dh,01dh,01ah	; 4a79  ... 1 PLAYER ...
	defb 000h	; 4a89

; ======================================================================
; CODIGO 0x4a8a..0x4acf  (69 bytes)
; ======================================================================


	ld de,00500h		;4a8a
	ld b,012h		;4a8d
ajuste_marco:		; Los lados del marco
	ld e,000h		;4a8f
	ld (0c730h),de		;4a91   ; 0xC730 cursor: columna
	ld a,01eh		;4a95   ; letra 0x1E
	call letra		;4a97   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld e,00fh		;4a9a
	ld (0c730h),de		;4a9c   ; 0xC730 cursor: columna
	ld a,01eh		;4aa0   ; letra 0x1E
	call letra		;4aa2   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld e,010h		;4aa5
	ld (0c730h),de		;4aa7   ; 0xC730 cursor: columna
	ld a,01eh		;4aab   ; letra 0x1E
	call letra		;4aad   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld e,01fh		;4ab0
	ld (0c730h),de		;4ab2   ; 0xC730 cursor: columna
	ld a,01eh		;4ab6   ; letra 0x1E
	call letra		;4ab8   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	inc d			;4abb
	djnz ajuste_marco		;4abc   ; ajuste_marco: Los lados del marco
	ld a,01bh		;4abe   ; letra 0x1B
	call letra		;4ac0   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld b,00eh		;4ac3
ajuste_marco2:		; La raya de abajo
	ld a,01dh		;4ac5   ; letra 0x1D
	call letra		;4ac7   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz ajuste_marco2		;4aca   ; ajuste_marco2: La raya de abajo
	call texto		;4acc   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_ajuste2: Esquinas
;   0x4acf..0x4ad2  (3 bytes)
DATA_t_ajuste2:
	defb 01ch,01bh,000h	; 4acf

; ======================================================================
; CODIGO 0x4ad2..0x4b37  (101 bytes)
; ======================================================================


	ld b,00eh		;4ad2
ajuste_marco3:		; La otra raya
	ld a,01dh		;4ad4   ; letra 0x1D
	call letra		;4ad6   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz ajuste_marco3		;4ad9   ; ajuste_marco3: La otra raya
	ld a,01ch		;4adb   ; letra 0x1C
	call letra		;4add   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld hl,0c701h		;4ae0   ; 0xC701 J1: puntos sin repartir
	ld (hl),00ah		;4ae3   ; diez puntos
	inc hl			;4ae5
	ld b,004h		;4ae6
ajuste_cero:		; y nada repartido
	ld (hl),000h		;4ae8
	inc hl			;4aea
	djnz ajuste_cero		;4aeb   ; ajuste_cero: y nada repartido
	xor a			;4aed
	ld (0c771h),a		;4aee   ; 0xC771 cursor: fila (o J1)
	dec a			;4af1
	ld (0c772h),a		;4af2   ; 0xC772 cursor: columna (o J2)
	ld a,010h		;4af5
	call ajuste_rotulos		;4af7   ; ajuste_rotulos: Las seis lineas del marco que empieza en la columna A
	ld a,010h		;4afa
	ld hl,0c701h		;4afc   ; 0xC701 J1: puntos sin repartir
	call ajuste_bolas		;4aff   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
	ld a,(0cc17h)		;4b02   ; 0xCC17 1: dos jugadores
	or a			;4b05
	jr z,ajuste_listo		;4b06   ; ajuste_listo: Cursor y musica
	ld hl,0c706h		;4b08   ; 0xC706 J2: puntos sin repartir
	ld (hl),00ah		;4b0b
	inc hl			;4b0d
	ld b,004h		;4b0e
ajuste_cero2:		; Los del segundo
	ld (hl),000h		;4b10
	inc hl			;4b12
	djnz ajuste_cero2		;4b13   ; ajuste_cero2: Los del segundo
	xor a			;4b15
	ld (0c772h),a		;4b16   ; 0xC772 cursor: columna (o J2)
	xor a			;4b19
	call ajuste_rotulos		;4b1a   ; ajuste_rotulos: Las seis lineas del marco que empieza en la columna A
	xor a			;4b1d
	ld hl,0c706h		;4b1e   ; 0xC706 J2: puntos sin repartir
	call ajuste_bolas		;4b21   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
ajuste_listo:		; Cursor y musica
	ld hl,05780h		;4b24
	call sube_cursor		;4b27   ; sube_cursor: El dibujo del cursor, ocho lineas, y su color
	ld a,081h		;4b2a   ; musica 0x81
	call pide_modulo		;4b2c   ; pide_modulo: El modulo de sonido de la musica A
	ld a,081h		;4b2f   ; musica 0x81
	call suena		;4b31   ; suena: La musica A
	call pagina		;4b34   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag4B37: Pagina 0
;   0x4b37..0x4b38  (1 bytes)
DATA_t_pag4B37:
	defb 000h	; 4b37

; ======================================================================
; CODIGO 0x4b38..0x4ce7  (431 bytes)
; ======================================================================


	ld hl,04246h		;4b38   ; la paleta
	call aparece		;4b3b   ; aparece: La paleta de HL, de negro a sus colores
	call sprites_si		;4b3e   ; sprites_si: Enciende los sprites
	ld hl,0cc1ah		;4b41   ; 0xCC1A quien ha acabado
	ld (hl),000h		;4b44
	ld a,(0cc17h)		;4b46   ; 0xCC17 1: dos jugadores
	or a			;4b49
	jr nz,ajuste_empieza		;4b4a   ; ajuste_empieza: Bucle
	set 1,(hl)		;4b4c
ajuste_empieza:		; Bucle
	xor a			;4b4e
	ld (0c773h),a		;4b4f   ; 0xC773 parpadeo, o rayas del nombre
ajuste_bucle:		; Un cuadro: cada jugador lo suyo hasta que los dos esten en EXIT
	halt			;4b52   ; espera un cuadro
	ld a,(0cc1ah)		;4b53   ; 0xCC1A quien ha acabado
	bit 0,a		;4b56   ; ¿izquierda?
	jr nz,ajuste_j2		;4b58   ; ajuste_j2: Jugador 2
	call mando_j1		;4b5a   ; mando_j1: Jugador 1
	ld (0c787h),a		;4b5d   ; 0xC787 mando del J1
	call ajuste_mando1		;4b60   ; ajuste_mando1: Lo que hace el jugador 1
ajuste_j2:		; Jugador 2
	ld a,(0cc17h)		;4b63   ; 0xCC17 1: dos jugadores
	or a			;4b66
	jr z,ajuste_mira		;4b67   ; ajuste_mira: ¿Han acabado los dos?
	ld a,(0cc1ah)		;4b69   ; 0xCC1A quien ha acabado
	bit 1,a		;4b6c   ; ¿arriba?
	jr nz,ajuste_mira		;4b6e   ; ajuste_mira: ¿Han acabado los dos?
	call mando_j2		;4b70   ; mando_j2: Jugador 2
	ld (0c788h),a		;4b73   ; 0xC788 mando del J2
	call ajuste_mando2		;4b76   ; ajuste_mando2: Lo del jugador 2
ajuste_mira:		; ¿Han acabado los dos?
	call ajuste_cursores		;4b79   ; ajuste_cursores: Los dos cursores, con parpadeo cada ocho cuadros
	ld a,(0cc1ah)		;4b7c   ; 0xCC1A quien ha acabado
	cp 003h		;4b7f
	jr nz,ajuste_otra		;4b81   ; ajuste_otra: No
	call calla		;4b83   ; si: calla
	jp desaparece		;4b86   ; desaparece: A negro, y apaga la pantalla
ajuste_otra:		; No
	jr ajuste_bucle		;4b89   ; ajuste_bucle: Un cuadro
ajuste_mando1:		; Lo que hace el jugador 1
	ld a,(0c787h)		;4b8b   ; 0xC787 mando del J1
	bit 4,a		;4b8e   ; ¿boton?
	jr z,ajuste_otros1		;4b90   ; ajuste_otros1: Boton 2, arriba o abajo
	ld hl,0c771h		;4b92   ; 0xC771 cursor: fila (o J1)
	ld a,(hl)			;4b95
	cp 004h		;4b96
	jr nz,ajuste_mas1b		;4b98   ; ajuste_mas1b: Un punto mas
	ld (hl),0feh		;4b9a
	ld hl,0cc1ah		;4b9c   ; 0xCC1A quien ha acabado
	set 0,(hl)		;4b9f
	ret			;4ba1
ajuste_mas1b:		; Un punto mas
	jr ajuste_mas1		;4ba2   ; ajuste_mas1: Mete un punto en la linea del cursor, si queda alguno y no hay ya cinc
ajuste_otros1:		; Boton 2, arriba o abajo
	bit 5,a		;4ba4   ; ¿boton 2?
	jr nz,ajuste_menos1		;4ba6   ; ajuste_menos1: Saca un punto
	bit 1,a		;4ba8   ; ¿arriba?
	jp nz,ajuste_sube1		;4baa   ; ajuste_sube1: Cursor arriba
	bit 3,a		;4bad   ; ¿abajo?
	jp nz,ajuste_baja1		;4baf   ; ajuste_baja1: Cursor abajo
	ret			;4bb2
ajuste_mando2:		; Lo del jugador 2
	ld a,(0c788h)		;4bb3   ; 0xC788 mando del J2
	bit 4,a		;4bb6   ; ¿boton?
	jr z,ajuste_otros2		;4bb8   ; ajuste_otros2: Boton 2, arriba o abajo
	ld hl,0c772h		;4bba   ; 0xC772 cursor: columna (o J2)
	ld a,(hl)			;4bbd
	cp 004h		;4bbe
	jr nz,ajuste_mas2b		;4bc0   ; ajuste_mas2b: Un punto mas
	ld (hl),0ffh		;4bc2
	ld hl,0cc1ah		;4bc4   ; 0xCC1A quien ha acabado
	set 1,(hl)		;4bc7
	ret			;4bc9
ajuste_mas2b:		; Un punto mas
	jr ajuste_mas2		;4bca   ; ajuste_mas2: El jugador 2 mete
ajuste_otros2:		; Boton 2, arriba o abajo
	bit 5,a		;4bcc   ; ¿boton 2?
	jr nz,ajuste_menos2		;4bce   ; ajuste_menos2: El jugador 2 saca
	bit 1,a		;4bd0   ; ¿arriba?
	jp nz,ajuste_sube2		;4bd2   ; ajuste_sube2: Cursor 2 arriba
	bit 3,a		;4bd5   ; ¿abajo?
	jp nz,ajuste_baja2		;4bd7   ; ajuste_baja2: Cursor 2 abajo
	ret			;4bda
ajuste_mas1:		; Mete un punto en la linea del cursor, si queda alguno y no hay ya cinco
	ld hl,(0c771h)		;4bdb   ; 0xC771 cursor: fila (o J1)
	ld h,000h		;4bde
	ld de,0c702h		;4be0   ; 0xC702 J1: SPEED
	add hl,de			;4be3
	ld a,(hl)			;4be4
	cp 005h		;4be5
	jr nc,ajuste_mas1_no		;4be7   ; ajuste_mas1_no: Nada
	ld a,(0c701h)		;4be9   ; 0xC701 J1: puntos sin repartir
	or a			;4bec
	jr z,ajuste_mas1_no		;4bed   ; ajuste_mas1_no: Nada
	inc (hl)			;4bef
	ld hl,0c701h		;4bf0   ; 0xC701 J1: puntos sin repartir
	dec (hl)			;4bf3
	ld a,010h		;4bf4
	call ajuste_bolas		;4bf6   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
ajuste_mas1_no:		; Nada
	ret			;4bf9
ajuste_menos1:		; Saca un punto
	ld a,(0c771h)		;4bfa   ; 0xC771 cursor: fila (o J1)
	cp 004h		;4bfd
	ret z			;4bff
	ld h,000h		;4c00   ; HL = A
	ld l,a			;4c02
	ld de,0c702h		;4c03   ; 0xC702 J1: SPEED
	add hl,de			;4c06
	ld a,(hl)			;4c07
	or a			;4c08
	jr z,ajuste_menos1_no		;4c09   ; ajuste_menos1_no: Nada
	ld a,(0c701h)		;4c0b   ; 0xC701 J1: puntos sin repartir
	cp 00ah		;4c0e
	jr nc,ajuste_menos1_no		;4c10   ; ajuste_menos1_no: Nada
	dec (hl)			;4c12
	ld hl,0c701h		;4c13   ; 0xC701 J1: puntos sin repartir
	inc (hl)			;4c16
	ld a,010h		;4c17
	call ajuste_bolas		;4c19   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
ajuste_menos1_no:		; Nada
	ret			;4c1c
ajuste_mas2:		; El jugador 2 mete
	ld hl,(0c772h)		;4c1d   ; 0xC772 cursor: columna (o J2)
	ld h,000h		;4c20
	ld de,0c707h		;4c22   ; 0xC707 J2: SPEED
	add hl,de			;4c25
	ld a,(hl)			;4c26
	cp 005h		;4c27
	jr nc,ajuste_mas2_no		;4c29   ; ajuste_mas2_no: Nada
	ld a,(0c706h)		;4c2b   ; 0xC706 J2: puntos sin repartir
	or a			;4c2e
	jr z,ajuste_mas2_no		;4c2f   ; ajuste_mas2_no: Nada
	inc (hl)			;4c31
	ld hl,0c706h		;4c32   ; 0xC706 J2: puntos sin repartir
	dec (hl)			;4c35
	xor a			;4c36
	call ajuste_bolas		;4c37   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
ajuste_mas2_no:		; Nada
	ret			;4c3a
ajuste_menos2:		; El jugador 2 saca
	ld a,(0c772h)		;4c3b   ; 0xC772 cursor: columna (o J2)
	cp 004h		;4c3e
	ret z			;4c40
	ld h,000h		;4c41   ; HL = A
	ld l,a			;4c43
	ld de,0c707h		;4c44   ; 0xC707 J2: SPEED
	add hl,de			;4c47
	ld a,(hl)			;4c48
	or a			;4c49
	jr z,ajuste_menos2_no		;4c4a   ; ajuste_menos2_no: Nada
	ld a,(0c706h)		;4c4c   ; 0xC706 J2: puntos sin repartir
	cp 00ah		;4c4f
	jr nc,ajuste_menos2_no		;4c51   ; ajuste_menos2_no: Nada
	dec (hl)			;4c53
	ld hl,0c706h		;4c54   ; 0xC706 J2: puntos sin repartir
	inc (hl)			;4c57
	xor a			;4c58
	call ajuste_bolas		;4c59   ; ajuste_bolas: Las bolas llenas y vacias de las cinco lineas
ajuste_menos2_no:		; Nada
	ret			;4c5c
ajuste_sube1:		; Cursor arriba
	ld hl,0c771h		;4c5d   ; 0xC771 cursor: fila (o J1)
	ld a,(hl)			;4c60
	or a			;4c61
	jr z,ajuste_sube1_no		;4c62   ; ajuste_sube1_no: Ya esta
	dec (hl)			;4c64
ajuste_sube1_no:		; Ya esta
	ret			;4c65
ajuste_baja1:		; Cursor abajo
	ld hl,0c771h		;4c66   ; 0xC771 cursor: fila (o J1)
	ld a,(hl)			;4c69
	cp 004h		;4c6a
	jr nc,ajuste_baja1_no		;4c6c   ; ajuste_baja1_no: Ya esta
	inc (hl)			;4c6e
ajuste_baja1_no:		; Ya esta
	ret			;4c6f
ajuste_sube2:		; Cursor 2 arriba
	ld hl,0c772h		;4c70   ; 0xC772 cursor: columna (o J2)
	ld a,(hl)			;4c73
	or a			;4c74
	jr z,ajuste_sube2_no		;4c75   ; ajuste_sube2_no: Ya esta
	dec (hl)			;4c77
ajuste_sube2_no:		; Ya esta
	ret			;4c78
ajuste_baja2:		; Cursor 2 abajo
	ld hl,0c772h		;4c79   ; 0xC772 cursor: columna (o J2)
	ld a,(hl)			;4c7c
	cp 004h		;4c7d
	jr nc,ajuste_baja2_no		;4c7f   ; ajuste_baja2_no: Ya esta
	inc (hl)			;4c81
ajuste_baja2_no:		; Ya esta
	ret			;4c82
ajuste_cursores:		; Los dos cursores, con parpadeo cada ocho cuadros
	ld de,00000h		;4c83
	ld hl,0c773h		;4c86   ; 0xC773 parpadeo, o rayas del nombre
	inc (hl)			;4c89
	bit 3,(hl)		;4c8a
	jr z,ajuste_cursores2		;4c8c   ; ajuste_cursores2: El del 1
	ld de,00404h		;4c8e
ajuste_cursores2:		; El del 1
	di			;4c91
	ld hl,0f600h		;4c92   ; VRAM 0xF600
	xor a			;4c95
	call vram_escribe		;4c96   ; vram_escribe: Prepara la escritura en A
	ld hl,0c771h		;4c99   ; 0xC771 cursor: fila (o J1)
	ld a,(hl)			;4c9c
	inc hl			;4c9d
	cp 0feh		;4c9e
	jr nz,ajuste_cursor1_y		;4ca0   ; ajuste_cursor1_y: Su linea
	ld d,004h		;4ca2
	xor a			;4ca4
	jr ajuste_cursor1_x		;4ca5   ; ajuste_cursor1_x: Su sitio
ajuste_cursor1_y:		; Su linea
	add a,a			;4ca7   ; x2
	add a,00eh		;4ca8
	add a,a			;4caa   ; x2
	add a,a			;4cab   ; x4
	add a,a			;4cac   ; x8
ajuste_cursor1_x:		; Su sitio
	call vram_out		;4cad   ; vram_out: Escribe un byte
	ld a,088h		;4cb0
	call vram_out		;4cb2   ; vram_out: Escribe un byte
	ld a,d			;4cb5
	call vram_out		;4cb6   ; vram_out: Escribe un byte
	call vram_out		;4cb9   ; vram_out: Escribe un byte
	ld a,(hl)			;4cbc
	cp 0ffh		;4cbd   ; ¿el final?
	jr nz,ajuste_cursor2_y		;4cbf   ; ajuste_cursor2_y: La del 2
	ld a,0d8h		;4cc1
	jr ajuste_cursor2_x		;4cc3   ; ajuste_cursor2_x: Su sitio
ajuste_cursor2_y:		; La del 2
	add a,a			;4cc5   ; x2
	add a,00eh		;4cc6
	add a,a			;4cc8   ; x2
	add a,a			;4cc9   ; x4
	add a,a			;4cca   ; x8
ajuste_cursor2_x:		; Su sitio
	call vram_out		;4ccb   ; vram_out: Escribe un byte
	ld a,008h		;4cce
	call vram_out		;4cd0   ; vram_out: Escribe un byte
	ld a,e			;4cd3
	call vram_out		;4cd4   ; vram_out: Escribe un byte
	call vram_out		;4cd7   ; vram_out: Escribe un byte
	ld a,0d8h		;4cda
	call vram_out		;4cdc   ; vram_out: Escribe un byte
	ei			;4cdf
	ret			;4ce0
ajuste_rotulos:		; Las seis lineas del marco que empieza en la columna A
	add a,003h		;4ce1
	ld e,a			;4ce3
	call tinta		;4ce4   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS t_col4CE7: Blanco
;   0x4ce7..0x4ce9  (2 bytes)
DATA_t_col4CE7:
	defb 0ffh,000h	; 4ce7

; ======================================================================
; CODIGO 0x4ce9..0x4cf2  (9 bytes)
; ======================================================================


	ld d,00bh		;4ce9
	ld (0c730h),de		;4ceb   ; 0xC730 cursor: columna
	call texto		;4cef   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_point: "POINT"
;   0x4cf2..0x4cf8  (6 bytes)
DATA_t_point:
	defb 050h,04fh,049h,04eh,054h,000h	; 4cf2

; ======================================================================
; CODIGO 0x4cf8..0x4d01  (9 bytes)
; ======================================================================


	ld d,00eh		;4cf8
	ld (0c730h),de		;4cfa   ; 0xC730 cursor: columna
	call texto		;4cfe   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_speed: "SPEED"
;   0x4d01..0x4d07  (6 bytes)
DATA_t_speed:
	defb 053h,050h,045h,045h,044h,000h	; 4d01

; ======================================================================
; CODIGO 0x4d07..0x4d10  (9 bytes)
; ======================================================================


	inc d			;4d07
	inc d			;4d08
	ld (0c730h),de		;4d09   ; 0xC730 cursor: columna
	call texto		;4d0d   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_steer: Direccion
;   0x4d10..0x4d19  (9 bytes)
DATA_t_steer:
	defb 003h,0bdh,0c3h,0b1h,0d8h,0ddh,0b8h,0deh,000h	; 4d10  .........

; ======================================================================
; CODIGO 0x4d19..0x4d22  (9 bytes)
; ======================================================================


	inc d			;4d19
	inc d			;4d1a
	ld (0c730h),de		;4d1b   ; 0xC730 cursor: columna
	call texto		;4d1f   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_tire: Neumaticos
;   0x4d22..0x4d26  (4 bytes)
DATA_t_tire:
	defb 0c0h,0b2h,0d4h,000h	; 4d22

; ======================================================================
; CODIGO 0x4d26..0x4d2f  (9 bytes)
; ======================================================================


	inc d			;4d26
	inc d			;4d27
	ld (0c730h),de		;4d28   ; 0xC730 cursor: columna
	call texto		;4d2c   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_nitro: Nitro
;   0x4d2f..0x4d33  (4 bytes)
DATA_t_nitro:
	defb 0c6h,0c4h,0dbh,000h	; 4d2f

; ======================================================================
; CODIGO 0x4d33..0x4d3c  (9 bytes)
; ======================================================================


	inc d			;4d33
	inc d			;4d34
	ld (0c730h),de		;4d35   ; 0xC730 cursor: columna
	call texto		;4d39   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_exit: "EXIT"
;   0x4d3c..0x4d41  (5 bytes)
DATA_t_exit:
	defb 045h,058h,049h,054h,000h	; 4d3c

; ======================================================================
; CODIGO 0x4d41..0x4d45  (4 bytes)
; ======================================================================


ajuste_rotulos_fin:		; Vuelve
	ret			;4d41
ajuste_bolas:		; Las bolas llenas y vacias de las cinco lineas
	call tinta		;4d42   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS t_col4D45: Rojo
;   0x4d45..0x4d47  (2 bytes)
DATA_t_col4D45:
	defb 088h,000h	; 4d45

; ======================================================================
; CODIGO 0x4d47..0x4dd1  (138 bytes)
; ======================================================================


	add a,005h		;4d47
	ld e,a			;4d49
	ld d,00ch		;4d4a
	ld (0c730h),de		;4d4c   ; 0xC730 cursor: columna
	ld a,(hl)			;4d50
	inc hl			;4d51
	call bolas10		;4d52   ; bolas10: De diez
	ld d,00eh		;4d55
	ld a,e			;4d57
	add a,005h		;4d58
	ld e,a			;4d5a
	ld (0c730h),de		;4d5b   ; 0xC730 cursor: columna
	ld a,(hl)			;4d5f
	inc hl			;4d60
	call bolas5		;4d61   ; bolas5: De cinco
	ld d,010h		;4d64   ; registros 10 a 18: tono
	ld (0c730h),de		;4d66   ; 0xC730 cursor: columna
	ld a,(hl)			;4d6a
	inc hl			;4d6b
	call bolas5		;4d6c   ; bolas5: De cinco
	ld d,012h		;4d6f
	ld (0c730h),de		;4d71   ; 0xC730 cursor: columna
	ld a,(hl)			;4d75
	inc hl			;4d76
	call bolas5		;4d77   ; bolas5: De cinco
	ld d,014h		;4d7a
	ld (0c730h),de		;4d7c   ; 0xC730 cursor: columna
	ld a,(hl)			;4d80
	inc hl			;4d81
	call bolas5		;4d82   ; bolas5: De cinco
	ret			;4d85
bolas10:		; De diez
	push af			;4d86
	or a			;4d87
	jr z,bolas10_resto		;4d88   ; bolas10_resto: Lo que falta
	ld b,a			;4d8a
bolas10_llena:		; Llenas
	ld a,085h		;4d8b   ; letra 0x85
	call letra		;4d8d   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz bolas10_llena		;4d90   ; bolas10_llena: Llenas
bolas10_resto:		; Lo que falta
	pop af			;4d92
	neg		;4d93   ; cambia el signo
	add a,00ah		;4d95
	or a			;4d97
	jr z,bolas10_fin		;4d98   ; bolas10_fin: Vuelve
	ld b,a			;4d9a
bolas10_vacia:		; Vacias
	ld a,084h		;4d9b   ; letra 0x84
	call letra		;4d9d   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz bolas10_vacia		;4da0   ; bolas10_vacia: Vacias
bolas10_fin:		; Vuelve
	ret			;4da2
bolas5:		; De cinco
	push af			;4da3
	or a			;4da4
	jr z,bolas5_resto		;4da5   ; bolas5_resto: Lo que falta
	ld b,a			;4da7
bolas5_llena:		; Llenas
	ld a,085h		;4da8   ; letra 0x85
	call letra		;4daa   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz bolas5_llena		;4dad   ; bolas5_llena: Llenas
bolas5_resto:		; Lo que falta
	pop af			;4daf
	neg		;4db0   ; cambia el signo
	add a,005h		;4db2
	or a			;4db4
	jr z,bolas5_fin		;4db5   ; bolas5_fin: Vuelve
	ld b,a			;4db7
bolas5_vacia:		; Vacias
	ld a,084h		;4db8   ; letra 0x84
	call letra		;4dba   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	djnz bolas5_vacia		;4dbd   ; bolas5_vacia: Vacias
bolas5_fin:		; Vuelve
	ret			;4dbf

; ----------------------------------------------------------------------
; ===== MAPA DE JAPON =====
; ----------------------------------------------------------------------
ficha_circuito:		; El rotulo del circuito A: numero, nombre, salida, llegada y areas de servicio
	ld (0c700h),a		;4dc0   ; 0xC700 circuito
	ld hl,04246h		;4dc3   ; la paleta
	call pon_paleta		;4dc6   ; pon_paleta: Los 16 colores de HL al puerto 9A
	ld a,002h		;4dc9
	ld (0c757h),a		;4dcb   ; 0xC757 pagina donde se escribe
	call texto		;4dce   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_course: "COURSE"
;   0x4dd1..0x4de0  (15 bytes)
DATA_t_course:
	defb 002h,0ffh,000h,001h,014h,00ah,043h,04fh,055h,052h,053h,045h,020h,004h,000h	; 4dd1  ......COURSE ..

; ======================================================================
; CODIGO 0x4de0..0x4e03  (35 bytes)
; ======================================================================


	ld hl,0c700h		;4de0   ; 0xC700 circuito
	push hl			;4de3
	inc (hl)			;4de4
	call numero2		;4de5   ; numero2: El byte de HL en decimal, dos cifras, en C759
	ld hl,0c759h		;4de8   ; 0xC759 numero en letras
	ld b,002h		;4deb
	call texto_n		;4ded   ; texto_n: B letras de HL, sin los ceros de delante
	pop hl			;4df0
	dec (hl)			;4df1
	ld hl,(0c700h)		;4df2   ; 0xC700 circuito
	ld h,000h		;4df5
	add hl,hl			;4df7   ; x2
	ld de,0c041h		;4df8
	add hl,de			;4dfb   ; a la tabla
	ld a,(hl)			;4dfc   ; el puntero
	inc hl			;4dfd
	ld h,(hl)			;4dfe
	ld l,a			;4dff
	call sitio		;4e00   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_nombre: Sitio del nombre
;   0x4e03..0x4e05  (2 bytes)
DATA_s_nombre:
	defb 014h,00ch	; 4e03

; ======================================================================
; CODIGO 0x4e05..0x4e0d  (8 bytes)
; ======================================================================


	call nombre_corto		;4e05   ; nombre_corto: Un nombre hasta la barra
	push af			;4e08
	push hl			;4e09
	call texto		;4e0a   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_gpdata: "GP DATA: FROM"
;   0x4e0d..0x4e23  (22 bytes)
DATA_t_gpdata:
	defb 001h,01ch,00ch,047h,050h,001h,008h,010h,044h,041h,054h,041h,03ah,001h,009h,012h	; 4e0d  ...GP...DATA:...
	defb 046h,052h,04fh,04dh,020h,000h	; 4e1d

; ======================================================================
; CODIGO 0x4e23..0x4e2e  (11 bytes)
; ======================================================================


	pop hl			;4e23
	pop af			;4e24
	ld b,a			;4e25
	call nombre_corto		;4e26   ; nombre_corto: Un nombre hasta la barra
	dec b			;4e29
	dec b			;4e2a
	call sitio		;4e2b   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_pit: Sitio de la primera
;   0x4e2e..0x4e30  (2 bytes)
DATA_s_pit:
	defb 00eh,014h	; 4e2e

; ======================================================================
; CODIGO 0x4e30..0x4e40  (16 bytes)
; ======================================================================


	ld a,b			;4e30
	cp 004h		;4e31
	jr c,ficha_pocas		;4e33   ; ficha_pocas: Con tres o menos, en una columna
	call ficha_muchas		;4e35   ; ficha_muchas: Con cuatro o mas, en dos filas
	jr ficha_to		;4e38   ; ficha_to: La llegada
ficha_pocas:		; Con tres o menos, en una columna
	call ficha_fila		;4e3a   ; ficha_fila: En una sola
ficha_to:		; La llegada
	call texto		;4e3d   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_to: "TO"
;   0x4e40..0x4e47  (7 bytes)
DATA_t_to:
	defb 001h,015h,012h,054h,04fh,020h,000h	; 4e40

; ======================================================================
; CODIGO 0x4e47..0x4e4d  (6 bytes)
; ======================================================================


	call nombre_corto		;4e47   ; nombre_corto: Un nombre hasta la barra
	call texto		;4e4a   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_pit: "PIT", en katakana
;   0x4e4d..0x4e56  (9 bytes)
DATA_t_pit:
	defb 001h,009h,014h,003h,0cbh,0dfh,0afh,0c4h,000h	; 4e4d  .........

; ======================================================================
; CODIGO 0x4e56..0x4eab  (85 bytes)
; ======================================================================


	ret			;4e56
ficha_muchas:		; Con cuatro o mas, en dos filas
	ld de,(0c730h)		;4e57   ; 0xC730 cursor: columna
	ld c,003h		;4e5b
ficha_fila1:		; Tres en la primera
	call nombre_corto		;4e5d   ; nombre_corto: Un nombre hasta la barra
	call espacio		;4e60   ; espacio: Un espacio
	dec c			;4e63
	jr nz,ficha_fila1		;4e64   ; ficha_fila1: Tres en la primera
	inc d			;4e66
	inc d			;4e67
	ld (0c730h),de		;4e68   ; 0xC730 cursor: columna
	dec b			;4e6c
	dec b			;4e6d
	dec b			;4e6e
ficha_fila2:		; Y el resto
	call nombre_corto		;4e6f   ; nombre_corto: Un nombre hasta la barra
	call espacio		;4e72   ; espacio: Un espacio
	djnz ficha_fila2		;4e75   ; ficha_fila2: Y el resto
	ret			;4e77
ficha_fila:		; En una sola
	call nombre_corto		;4e78   ; nombre_corto: Un nombre hasta la barra
	call espacio		;4e7b   ; espacio: Un espacio
	djnz ficha_fila		;4e7e   ; ficha_fila: En una sola
	ret			;4e80
nombre_corto:		; Un nombre hasta la barra
	ld a,(hl)			;4e81
	inc hl			;4e82
	cp 030h		;4e83   ; ¿un cero?
	ret c			;4e85
	call letra		;4e86   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr nombre_corto		;4e89   ; nombre_corto: Un nombre hasta la barra
mapa:		; El mapa con la ruta del circuito A, que parpadea un rato
	push af			;4e8b
	call borra_paginas		;4e8c   ; borra_paginas: Borra las cuatro
	di			;4e8f
	ld hl,00400h		;4e90   ; VRAM 0x0400
	ld a,001h		;4e93
	call vram_escribe		;4e95   ; vram_escribe: Prepara la escritura en A
	ld hl,06e2ah		;4e98   ; el dibujo
	call descomprime		;4e9b   ; descomprime: Un dibujo a la VRAM. Dos bytes iguales llevan detras cuantas veces va
	ei			;4e9e
	pop af			;4e9f
	push af			;4ea0
	call ficha_circuito		;4ea1   ; ficha_circuito: El rotulo del circuito A
	pop af			;4ea4
	call mapa_ruta		;4ea5   ; mapa_ruta: Los sprites de la ruta, de la lista del circuito
	call pagina		;4ea8   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag4EAB: Pagina 2
;   0x4eab..0x4eac  (1 bytes)
DATA_t_pag4EAB:
	defb 002h	; 4eab

; ======================================================================
; CODIGO 0x4eac..0x4f8e  (226 bytes)
; ======================================================================


	call sprites_si		;4eac   ; sprites_si: Enciende los sprites
	ld hl,04266h		;4eaf   ; la paleta
	call aparece		;4eb2   ; aparece: La paleta de HL, de negro a sus colores
	ld b,010h		;4eb5
mapa_parpadeo:		; Dieciseis veces
	push bc			;4eb7
	ld e,007h		;4eb8
	ld b,005h		;4eba
mapa_color:		; El color 14, del 7 al 3
	di			;4ebc
	ld a,00eh		;4ebd
	out (099h),a		;4ebf
	ld a,090h		;4ec1   ; R#16: el color
	out (099h),a		;4ec3
	ld a,062h		;4ec5
	out (09ah),a		;4ec7   ; a la paleta
	ld a,e			;4ec9
	out (09ah),a		;4eca   ; a la paleta
	ei			;4ecc
	ld a,e			;4ecd
	dec a			;4ece
	ld e,a			;4ecf
	ld hl,02000h		;4ed0
mapa_espera:		; Tiempo
	dec hl			;4ed3
	ld a,l			;4ed4   ; ¿HL = 0?
	or h			;4ed5
	jr nz,mapa_espera		;4ed6   ; mapa_espera: Tiempo
	djnz mapa_color		;4ed8   ; mapa_color: El color 14, del 7 al 3
	pop bc			;4eda
	djnz mapa_parpadeo		;4edb   ; mapa_parpadeo: Dieciseis veces
	call sprites_no		;4edd   ; sprites_no: Apaga los sprites
	jp desaparece		;4ee0   ; desaparece: A negro, y apaga la pantalla
mapa_ruta:		; Los sprites de la ruta, de la lista del circuito
	ld h,000h		;4ee3   ; HL = A
	ld l,a			;4ee5
	add hl,hl			;4ee6   ; x2
	ld de,05d91h		;4ee7
	add hl,de			;4eea   ; a la tabla
	ld a,(hl)			;4eeb   ; el puntero
	inc hl			;4eec
	ld h,(hl)			;4eed
	ld l,a			;4eee
	di			;4eef
	push hl			;4ef0
	ld hl,0f600h		;4ef1   ; VRAM 0xF600
	xor a			;4ef4
	call vram_escribe		;4ef5   ; vram_escribe: Prepara la escritura en A
	pop hl			;4ef8
mapa_ruta_uno:		; Uno: Y, X y dibujo
	ld a,(hl)			;4ef9
	inc hl			;4efa
	or a			;4efb
	jr z,mapa_ruta_fin		;4efc   ; mapa_ruta_fin: Todos con el color 14, y sus dibujos
	add a,008h		;4efe
	dec a			;4f00
	call vram_out		;4f01   ; vram_out: Escribe un byte
	ld a,(hl)			;4f04
	inc hl			;4f05
	add a,008h		;4f06
	call vram_out		;4f08   ; vram_out: Escribe un byte
	ld a,(hl)			;4f0b
	inc hl			;4f0c
	call vram_out		;4f0d   ; vram_out: Escribe un byte
	call vram_out		;4f10   ; vram_out: Escribe un byte
	jr mapa_ruta_uno		;4f13   ; mapa_ruta_uno: Uno
mapa_ruta_fin:		; Todos con el color 14, y sus dibujos
	ld a,0d8h		;4f15
	call vram_out		;4f17   ; vram_out: Escribe un byte
	ld hl,0f400h		;4f1a   ; VRAM 0xF400
	xor a			;4f1d
	call vram_escribe		;4f1e   ; vram_escribe: Prepara la escritura en A
	ld bc,00040h		;4f21
mapa_ruta_color:		; El color
	ld a,00eh		;4f24
	call vram_out		;4f26   ; vram_out: Escribe un byte
	dec bc			;4f29
	ld a,c			;4f2a   ; ¿BC = 0?
	or b			;4f2b
	jr nz,mapa_ruta_color		;4f2c   ; mapa_ruta_color: El color
	ld hl,0f800h		;4f2e   ; VRAM 0xF800
	xor a			;4f31
	call vram_escribe		;4f32   ; vram_escribe: Prepara la escritura en A
	ld hl,0692ah		;4f35
	ld bc,00500h		;4f38
mapa_ruta_dibujo:		; 40 sprites de 16 x 16
	ld a,(hl)			;4f3b
	inc hl			;4f3c
	call vram_out		;4f3d   ; vram_out: Escribe un byte
	dec bc			;4f40
	ld a,c			;4f41   ; ¿BC = 0?
	or b			;4f42
	jr nz,mapa_ruta_dibujo		;4f43   ; mapa_ruta_dibujo: 40 sprites de 16 x 16
	ei			;4f45
	ret			;4f46
byte_rle:		; Un byte del dibujo; acarreo si se ha acabado
	ld a,c			;4f47   ; ¿BC = 0?
	or b			;4f48
	jr nz,byte_rle2		;4f49   ; byte_rle2: Lo hay
	scf			;4f4b   ; acarreo
	ret			;4f4c
byte_rle2:		; Lo hay
	ld a,(hl)			;4f4d
	inc hl			;4f4e
	dec bc			;4f4f
	or a			;4f50
	ret			;4f51
descomprime:		; Un dibujo a la VRAM. Dos bytes iguales llevan detras cuantas veces va
	ld c,(hl)			;4f52
	inc hl			;4f53
	ld b,(hl)			;4f54
	inc hl			;4f55
descomprime_uno:		; Empieza otro
	call byte_rle		;4f56   ; byte_rle: Un byte del dibujo
	ret c			;4f59
	ld d,a			;4f5a
descomprime_par:		; ¿Igual que el anterior?
	call byte_rle		;4f5b   ; byte_rle: Un byte del dibujo
	ret c			;4f5e
	cp d			;4f5f
	jr nz,descomprime_suelto		;4f60   ; descomprime_suelto: Uno suelto
	ld e,a			;4f62
	call byte_rle		;4f63   ; byte_rle: Un byte del dibujo
	push bc			;4f66
	ld b,a			;4f67
	ld a,e			;4f68
descomprime_repite:		; Lo repite
	call vram_out		;4f69   ; vram_out: Escribe un byte
	djnz descomprime_repite		;4f6c   ; descomprime_repite: Lo repite
	pop bc			;4f6e
	jr descomprime_uno		;4f6f   ; descomprime_uno: Empieza otro
descomprime_suelto:		; Uno suelto
	ld e,a			;4f71
	ld a,d			;4f72
	call vram_out		;4f73   ; vram_out: Escribe un byte
	ld d,e			;4f76
	jr descomprime_par		;4f77   ; descomprime_par: ¿Igual que el anterior?

; ----------------------------------------------------------------------
; ===== TITULO =====
; ----------------------------------------------------------------------
titulo:		; Logotipo, los tres modos y los rotulos; devuelve el modo en C70B y en A
	call pantalla_no		;4f79   ; pantalla_no: Apaga la pantalla
	di			;4f7c
	ld hl,00900h		;4f7d   ; VRAM 0x0900
	xor a			;4f80
	call vram_escribe		;4f81   ; vram_escribe: Prepara la escritura en A
	ld hl,05e36h		;4f84   ; el dibujo
	call descomprime		;4f87   ; descomprime: Un dibujo a la VRAM. Dos bytes iguales llevan detras cuantas veces va
	ei			;4f8a
	call texto		;4f8b   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_titulo: Lo que se lee en el titulo
;   0x4f8e..0x5012  (132 bytes)
DATA_t_titulo:
	defb 005h,000h,002h,0ffh,000h,001h,009h,00ch,003h,0d3h,0b0h,0c4h,0deh,004h,0a6h,020h	; 4f8e  ...............
	defb 0b4h,0d7h,0ddh,0c3h,0deh,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,001h,008h,00eh,031h,050h	; 4f9e  ..............1P
	defb 020h,046h,02dh,031h,020h,020h,054h,045h,053h,054h,049h,04eh,047h,001h,008h,00fh	; 4fae   F-1  TESTING...
	defb 031h,050h,020h,046h,02dh,031h,020h,020h,047h,050h,001h,008h,010h,032h,050h,020h	; 4fbe  1P F-1  GP...2P
	defb 046h,02dh,031h,020h,020h,047h,050h,028h,056h,053h,029h,002h,099h,000h,001h,00ch	; 4fce  F-1  GP(VS).....
	defb 012h,010h,011h,012h,013h,014h,015h,016h,017h,018h,002h,0ffh,000h,001h,00ah,014h	; 4fde  ................
	defb 040h,020h,031h,039h,039h,030h,020h,04eh,041h,04dh,043h,04fh,001h,007h,016h,041h	; 4fee  @ 1990 NAMCO...A
	defb 04ch,04ch,020h,052h,049h,047h,048h,054h,053h,020h,052h,045h,053h,045h,052h,056h	; 4ffe  LL RIGHTS RESERV
	defb 045h,044h,02eh,000h	; 500e

; ======================================================================
; CODIGO 0x5012..0x501f  (13 bytes)
; ======================================================================


	ld a,080h		;5012   ; musica 0x80
	call pide_modulo		;5014   ; pide_modulo: El modulo de sonido de la musica A
	ld a,080h		;5017   ; musica 0x80
	call suena		;5019   ; suena: La musica A
	call pagina		;501c   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag501F: Pagina 0
;   0x501f..0x5020  (1 bytes)
DATA_t_pag501F:
	defb 000h	; 501f

; ======================================================================
; CODIGO 0x5020..0x502e  (14 bytes)
; ======================================================================


	ld hl,04226h		;5020   ; la paleta
	call aparece		;5023   ; aparece: La paleta de HL, de negro a sus colores
	ld a,0ffh		;5026
	call 0c01eh		;5028   ; b02 r_mandos_inicio: Que botones vuelven a contar aunque sigan apretados
	call sitio		;502b   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_modos: Donde va el cursor
;   0x502e..0x5030  (2 bytes)
DATA_s_modos:
	defb 006h,00eh	; 502e

; ======================================================================
; CODIGO 0x5030..0x5059  (41 bytes)
; ======================================================================


	ld a,003h		;5030
	call elige_modo		;5032   ; elige_modo: Elige una de A lineas con el cursor. Si nadie toca nada en 65.536 vuel
	jr nc,titulo_modo		;5035   ; titulo_modo: Ha elegido
	ld a,003h		;5037
	ld (0c70bh),a		;5039   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	ret			;503c
titulo_modo:		; Ha elegido
	ld (0c70bh),a		;503d   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	push af			;5040
	call calla		;5041   ; calla: Calla la musica
	call desaparece		;5044   ; desaparece: A negro, y apaga la pantalla
	pop af			;5047
	ret			;5048

; ----------------------------------------------------------------------
; ===== NOMBRE =====
; ----------------------------------------------------------------------
nombre:		; Pide el nombre del jugador A y lo deja en HL: 12 bytes, seis letras con sus dakuten
	ld (0c76dh),a		;5049   ; 0xC76D que jugador escribe
	ld (0c76eh),hl		;504c   ; 0xC76E donde se guarda
	call borra_paginas		;504f   ; borra_paginas: Borra las cuatro
	xor a			;5052
	ld (0c757h),a		;5053   ; 0xC757 pagina donde se escribe
	call texto		;5056   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_nombre: "F-1 gran premio. Escriba su nombre"
;   0x5059..0x507d  (36 bytes)
DATA_t_nombre:
	defb 002h,0ffh,000h,001h,00bh,003h,046h,02dh,031h,020h,003h,0b8h,0deh,0d7h,0ddh,0cch	; 5059  ......F-1 ......
	defb 0dfh,0d8h,001h,00ah,005h,004h,0c5h,0cfh,0b4h,0a6h,0b2h,0dah,0c3h,0b8h,0c0h,0deh	; 5069  ................
	defb 0bbh,0b2h,0a1h,000h	; 5079

; ======================================================================
; CODIGO 0x507d..0x5087  (10 bytes)
; ======================================================================


	ld a,(0c76dh)		;507d   ; 0xC76D que jugador escribe
	cp 001h		;5080
	jr nz,$+12		;5082
	call texto		;5084   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_primero: "(El primero)"
;   0x5087..0x508e  (7 bytes)
DATA_t_primero:
	defb 028h,0cbh,0c4h,0d8h,0d2h,029h,000h	; 5087

; ======================================================================
; CODIGO 0x508e..0x5095  (7 bytes)
; ======================================================================


nombre_508E:
	cp 002h		;508e
	jr nz,$+12		;5090
	call texto		;5092   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_segundo: "(El segundo)"
;   0x5095..0x509c  (7 bytes)
DATA_t_segundo:
	defb 028h,0cch,0c0h,0d8h,0d2h,029h,000h	; 5095

; ======================================================================
; CODIGO 0x509c..0x50bb  (31 bytes)
; ======================================================================


nombre_509C:
	ld a,001h		;509c
	ld (0c754h),a		;509e   ; 0xC754 1: katakana a hiragana
	call letrero_kana		;50a1   ; letrero_kana: Pinta las seis filas de diez
	ld a,002h		;50a4
	ld (0c757h),a		;50a6   ; 0xC757 pagina donde se escribe
	xor a			;50a9
	ld (0c754h),a		;50aa   ; 0xC754 1: katakana a hiragana
	call letrero_kana		;50ad   ; letrero_kana: Pinta las seis filas de diez
	ld a,003h		;50b0
	ld (0c757h),a		;50b2   ; 0xC757 pagina donde se escribe
	call letrero_abc		;50b5   ; letrero_abc: El de letras y numeros, seis filas de ocho
	call pagina		;50b8   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag50BB: Pagina 0
;   0x50bb..0x50bc  (1 bytes)
DATA_t_pag50BB:
	defb 000h	; 50bb

; ======================================================================
; CODIGO 0x50bc..0x52a2  (486 bytes)
; ======================================================================


nombre_prepara:		; Cursor, casillas del nombre y musica
	ld hl,05788h		;50bc
	call sube_cursor		;50bf   ; sube_cursor: El dibujo del cursor, ocho lineas, y su color
	ld hl,05593h		;50c2
	ld de,0c771h		;50c5   ; 0xC771 cursor: fila (o J1)
	ld bc,00015h		;50c8
	ldir		;50cb   ; copia
	ld hl,(0c76eh)		;50cd   ; 0xC76E donde se guarda
	ld d,h			;50d0
	ld e,l			;50d1
	inc de			;50d2
	ld bc,0000bh		;50d3
	ld (hl),020h		;50d6
	ldir		;50d8   ; copia
	ld a,082h		;50da   ; musica 0x82
	call pide_modulo		;50dc   ; pide_modulo: El modulo de sonido de la musica A
	call corte_nombre		;50df   ; corte_nombre: Pantalla en dos tramos para el nombre
	call sprites_si		;50e2   ; sprites_si: Enciende los sprites
	ld hl,04246h		;50e5   ; la paleta
	call aparece		;50e8   ; aparece: La paleta de HL, de negro a sus colores
	ld a,082h		;50eb   ; musica 0x82
	call suena		;50ed   ; suena: La musica A
	xor a			;50f0
	ld (0c789h),a		;50f1   ; 0xC789 letras puestas
	ld (0c78ah),a		;50f4   ; 0xC78A casillas ocupadas
	ld a,01fh		;50f7
	ld (0c761h),a		;50f9   ; 0xC761 pagina del segundo tramo
	ld a,0ffh		;50fc
	ld (0c07bh),a		;50fe   ; 0xC07B botones que repiten
	ld a,02fh		;5101
	ld (0c78bh),a		;5103   ; 0xC78B que marca admite
nombre_bucle:		; Un cuadro
	ld a,(0c76dh)		;5106   ; 0xC76D que jugador escribe
	cp 002h		;5109
	jr nz,nombre_j1		;510b   ; nombre_j1: El jugador 1
	call mando_j2		;510d   ; mando_j2: Jugador 2
	jr nombre_mira		;5110   ; nombre_mira: ESC cambia de letrero
nombre_j1:		; El jugador 1
	call mando_j1		;5112   ; mando_j1: Jugador 1
nombre_mira:		; ESC cambia de letrero; `#` es "fin"
	ld (0c787h),a		;5115   ; 0xC787 mando del J1
	bit 6,a		;5118   ; ¿ESC?
	call nz,cambia_letrero		;511a   ; cambia_letrero: Hiragana, katakana, letras y vuelta
	call nombre_tecla		;511d   ; nombre_tecla: Que se ha apretado
	cp 023h		;5120   ; ¿la marca `#`?
	jr nz,nombre_pinta		;5122   ; nombre_pinta: Los cursores
	call calla		;5124   ; fin
	call desaparece		;5127   ; desaparece: A negro, y apaga la pantalla
	jp corte_no		;512a   ; corte_no: Vuelve a dejar la interrupcion como estaba
nombre_pinta:		; Los cursores
	call nombre_sprites		;512d   ; nombre_sprites: El cursor y las seis rayas
	jr nombre_bucle		;5130   ; nombre_bucle: Un cuadro
nombre_tecla:		; Que se ha apretado
	ld a,(0c787h)		;5132   ; 0xC787 mando del J1
	or a			;5135
	ret z			;5136   ; nada que hacer
	ld a,(0c761h)		;5137   ; 0xC761 pagina del segundo tramo
	cp 07fh		;513a
	jp z,nombre_tecla_abc		;513c   ; nombre_tecla_abc: Las teclas en el letrero de letras y numeros
	ld a,(0c787h)		;513f   ; 0xC787 mando del J1
	bit 0,a		;5142   ; ¿izquierda?
	jp nz,cursor_izq		;5144   ; cursor_izq: Izquierda
	bit 1,a		;5147   ; ¿arriba?
	jp nz,cursor_arr		;5149   ; cursor_arr: Arriba
	bit 2,a		;514c   ; ¿derecha?
	jp nz,cursor_der		;514e   ; cursor_der: Derecha
	bit 3,a		;5151   ; ¿abajo?
	jp nz,cursor_aba		;5153   ; cursor_aba: Abajo
	bit 4,a		;5156   ; ¿boton?
	jr nz,nombre_pon		;5158   ; nombre_pon: Mete la letra. El dakuten solo si la anterior lo admite, y el circulit
	bit 5,a		;515a   ; ¿boton 2?
	jr nz,nombre_borra		;515c   ; nombre_borra: Quita la ultima
	ret			;515e
nombre_pon:		; Mete la letra. El dakuten solo si la anterior lo admite, y el circulito solo tras la fila de la H
	call letra_cursor		;515f   ; letra_cursor: La letra que hay debajo del cursor en los letreros de hiragana y katak
	cp 023h		;5162   ; ¿la marca `#`?
	ret z			;5164
	cp 0dfh		;5165   ; circulito
	jr nz,nombre_pon2		;5167   ; nombre_pon2: El circulito
	ld a,(0c78bh)		;5169   ; 0xC78B que marca admite
	cp 05ch		;516c
	ret nz			;516e
	ld a,0dfh		;516f
	jp mete_marca		;5171   ; mete_marca: Anade un dakuten
nombre_pon2:		; El circulito
	cp 0deh		;5174   ; dakuten
	jr nz,nombre_pon3		;5176   ; nombre_pon3: Una letra
	ld a,(0c78bh)		;5178   ; 0xC78B que marca admite
	cp 02fh		;517b   ; ¿la barra?
	ret z			;517d
	ld a,0deh		;517e
	jp mete_marca		;5180   ; mete_marca: Anade un dakuten
nombre_pon3:		; Una letra: apunta que marca admite
	push af			;5183
	inc hl			;5184
	ld a,(hl)			;5185
	ld (0c78bh),a		;5186   ; 0xC78B que marca admite
	pop af			;5189
	call mete_letra		;518a   ; mete_letra: La anade si no hay ya seis
	jp nombre_repinta		;518d   ; nombre_repinta: Escribe las doce
nombre_borra:		; Quita la ultima
	ld a,(0c789h)		;5190   ; 0xC789 letras puestas
	or a			;5193
	ret z			;5194   ; nada que hacer
	ld hl,(0c76eh)		;5195   ; 0xC76E donde se guarda
	ld d,000h		;5198   ; DE = A
	ld e,a			;519a
	add hl,de			;519b
	dec a			;519c
	ld (0c789h),a		;519d   ; 0xC789 letras puestas
	dec hl			;51a0
	ld a,(hl)			;51a1
	ld (hl),020h		;51a2
	cp 0dfh		;51a4   ; circulito
	jr nz,nombre_borra2		;51a6   ; nombre_borra2: Si era una marca, no retrocede la casilla
	ld a,0deh		;51a8
nombre_borra2:		; Si era una marca, no retrocede la casilla
	cp 0deh		;51aa   ; dakuten
	jr z,nombre_borra5		;51ac   ; nombre_borra5: Si no queda ninguna, nada
	push hl			;51ae
	ld hl,0c78ah		;51af   ; 0xC78A casillas ocupadas
	dec (hl)			;51b2
	ld a,(hl)			;51b3
	cp 005h		;51b4
	jr nz,nombre_borra3		;51b6   ; nombre_borra3: La raya de debajo
	ld a,001h		;51b8
	ld (0c785h),a		;51ba
	jr nombre_borra4		;51bd   ; nombre_borra4: Lo que admite la que queda
nombre_borra3:		; La raya de debajo
	ld b,a			;51bf
	add a,a			;51c0   ; x2
	add a,b			;51c1
	ld h,000h		;51c2   ; HL = A
	ld l,a			;51c4
	ld de,0c779h		;51c5
	add hl,de			;51c8
	ld (hl),000h		;51c9
	dec hl			;51cb
	dec hl			;51cc
	dec hl			;51cd
	ld (hl),001h		;51ce
nombre_borra4:		; Lo que admite la que queda
	pop hl			;51d0
nombre_borra5:		; Si no queda ninguna, nada
	ld a,(0c789h)		;51d1   ; 0xC789 letras puestas
	or a			;51d4
	jr nz,nombre_borra6		;51d5   ; nombre_borra6: La busca
	ld a,02fh		;51d7
	ld (0c78bh),a		;51d9   ; 0xC78B que marca admite
	jr nombre_borra7		;51dc   ; nombre_borra7: Repinta
nombre_borra6:		; La busca
	dec hl			;51de
	ld a,(hl)			;51df
	call que_admite		;51e0   ; que_admite: Que marca admite la letra A
	ld (0c78bh),a		;51e3   ; 0xC78B que marca admite
nombre_borra7:		; Repinta
	jp nombre_repinta		;51e6   ; nombre_repinta: Escribe las doce
que_admite:		; Que marca admite la letra A
	ld b,a			;51e9
	ld hl,05473h		;51ea
que_admite2:		; La busca en la tabla
	ld a,(hl)			;51ed
	inc hl			;51ee
	cp b			;51ef
	jr nz,que_admite3		;51f0   ; que_admite3: La siguiente
	ld a,(hl)			;51f2
	ret			;51f3
que_admite3:		; La siguiente
	inc hl			;51f4
	cp 02ch		;51f5
	jr nz,que_admite2		;51f7   ; que_admite2: La busca en la tabla
	ld a,02fh		;51f9
	ret			;51fb
letra_cursor:		; La letra que hay debajo del cursor en los letreros de hiragana y katakana
	ld de,054ebh		;51fc
	ld a,(0c761h)		;51ff   ; 0xC761 pagina del segundo tramo
	cp 05fh		;5202
	jr nz,letra_cursor2		;5204   ; letra_cursor2: Fila por diez, mas columna, a dos bytes
	ld de,05473h		;5206
letra_cursor2:		; Fila por diez, mas columna, a dos bytes
	ld hl,(0c771h)		;5209   ; 0xC771 cursor: fila (o J1)
	ld h,000h		;520c
	add hl,hl			;520e   ; x2
	ld b,h			;520f
	ld c,l			;5210
	add hl,hl			;5211   ; x2
	add hl,hl			;5212   ; x2
	add hl,bc			;5213
	ld bc,(0c772h)		;5214   ; 0xC772 cursor: columna (o J2)
	ld b,000h		;5218
	add hl,bc			;521a
	add hl,hl			;521b   ; x2
	add hl,de			;521c
	ld a,(hl)			;521d
	ret			;521e
letra_cursor_abc:		; La del letrero de letras y numeros
	ld de,05563h		;521f
	ld hl,(0c771h)		;5222   ; 0xC771 cursor: fila (o J1)
	ld h,000h		;5225
	add hl,hl			;5227   ; x2
	add hl,hl			;5228   ; x4
	add hl,hl			;5229   ; x8
	ld bc,(0c772h)		;522a   ; 0xC772 cursor: columna (o J2)
	ld b,000h		;522e
	add hl,bc			;5230
	add hl,de			;5231
	ld a,(hl)			;5232
	ret			;5233
mete_letra:		; La anade si no hay ya seis
	ld b,a			;5234
	ld a,(0c78ah)		;5235   ; 0xC78A casillas ocupadas
	cp 006h		;5238   ; ¿seis?
	ret z			;523a
	ld a,(0c789h)		;523b   ; 0xC789 letras puestas
	cp 00ch		;523e
	ret z			;5240
	ld hl,(0c76eh)		;5241   ; 0xC76E donde se guarda
	ld d,000h		;5244   ; DE = A
	ld e,a			;5246
	add hl,de			;5247
	ld (hl),b			;5248
	inc a			;5249
	ld (0c789h),a		;524a   ; 0xC789 letras puestas
	ld hl,0c78ah		;524d   ; 0xC78A casillas ocupadas
	inc (hl)			;5250
	ld a,(hl)			;5251
	cp 006h		;5252   ; ¿seis?
	jr nz,mete_letra4		;5254   ; mete_letra4: Mueve la raya de debajo
	ld a,005h		;5256
	ld (0c771h),a		;5258   ; 0xC771 cursor: fila (o J1)
	ld a,(0c761h)		;525b   ; 0xC761 pagina del segundo tramo
	cp 07fh		;525e
	jr nz,mete_letra2		;5260   ; mete_letra2: Seis
	ld a,006h		;5262
	jr mete_letra3		;5264   ; mete_letra3: La columna
mete_letra2:		; Seis: el cursor se va al fin
	ld a,008h		;5266
mete_letra3:		; La columna
	ld (0c772h),a		;5268   ; 0xC772 cursor: columna (o J2)
	ret			;526b
mete_letra4:		; Mueve la raya de debajo
	ld b,a			;526c
	add a,a			;526d   ; x2
	add a,b			;526e
	ld h,000h		;526f   ; HL = A
	ld l,a			;5271
	ld de,0c773h		;5272   ; 0xC773 parpadeo, o rayas del nombre
	add hl,de			;5275
	ld (hl),000h		;5276
	inc hl			;5278
	inc hl			;5279
	inc hl			;527a
	ld (hl),001h		;527b
	ret			;527d
mete_marca:		; Anade un dakuten
	ld b,a			;527e
	ld a,(0c789h)		;527f   ; 0xC789 letras puestas
	cp 00ch		;5282
	ret z			;5284
	ld hl,(0c76eh)		;5285   ; 0xC76E donde se guarda
	ld d,000h		;5288   ; DE = A
	ld e,a			;528a
	ld d,000h		;528b
	add hl,de			;528d
	ld (hl),b			;528e
	inc a			;528f
	ld (0c789h),a		;5290   ; 0xC789 letras puestas
	ld a,02fh		;5293
	ld (0c78bh),a		;5295   ; 0xC78B que marca admite
nombre_repinta:		; Escribe las doce
	xor a			;5298
	ld (0c757h),a		;5299   ; 0xC757 pagina donde se escribe
	ld (0c754h),a		;529c   ; 0xC754 1: katakana a hiragana
	call sitio		;529f   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_nombre2: Donde
;   0x52a2..0x52a4  (2 bytes)
DATA_s_nombre2:
	defb 00dh,008h	; 52a2

; ======================================================================
; CODIGO 0x52a4..0x540e  (362 bytes)
; ======================================================================


	ld hl,(0c76eh)		;52a4   ; 0xC76E donde se guarda
	ld b,00ch		;52a7   ; doce
	jp texto_n0		;52a9   ; texto_n0: Igual, con los ceros
nombre_tecla_abc:		; Las teclas en el letrero de letras y numeros
	ld a,(0c787h)		;52ac   ; 0xC787 mando del J1
	bit 0,a		;52af   ; ¿izquierda?
	jr nz,abc_izq		;52b1   ; abc_izq: Lo mismo en el letrero de letras
	bit 1,a		;52b3   ; ¿arriba?
	jr nz,abc_arr		;52b5   ; abc_arr: Arriba
	bit 2,a		;52b7   ; ¿derecha?
	jr nz,abc_der		;52b9   ; abc_der: Derecha
	bit 3,a		;52bb   ; ¿abajo?
	jp nz,abc_aba		;52bd   ; abc_aba: Abajo
	bit 4,a		;52c0   ; ¿boton?
	jr nz,nombre_abc_pon		;52c2   ; nombre_abc_pon: Mete
	bit 5,a		;52c4   ; ¿boton 2?
	jp nz,nombre_borra		;52c6   ; nombre_borra: Quita la ultima
	ret			;52c9
nombre_abc_pon:		; Mete
	call letra_cursor_abc		;52ca   ; letra_cursor_abc: La del letrero de letras y numeros
	cp 023h		;52cd   ; ¿la marca `#`?
	ret z			;52cf
	call mete_letra		;52d0   ; mete_letra: La anade si no hay ya seis
	jr $-59		;52d3
cursor_izq:		; Izquierda
	ld a,(0c772h)		;52d5   ; 0xC772 cursor: columna (o J2)
	cp 001h		;52d8
	jr c,cursor_izq2		;52da   ; cursor_izq2: Ya
	dec a			;52dc
	ld (0c772h),a		;52dd   ; 0xC772 cursor: columna (o J2)
cursor_izq2:		; Ya
	jr cursor_fin		;52e0   ; cursor_fin: El fin ocupa dos
cursor_der:		; Derecha
	ld a,(0c772h)		;52e2   ; 0xC772 cursor: columna (o J2)
	cp 009h		;52e5
	jr nc,cursor_der2		;52e7   ; cursor_der2: Ya
	inc a			;52e9
	ld (0c772h),a		;52ea   ; 0xC772 cursor: columna (o J2)
cursor_der2:		; Ya
	jr cursor_fin		;52ed   ; cursor_fin: El fin ocupa dos
cursor_arr:		; Arriba
	ld a,(0c771h)		;52ef   ; 0xC771 cursor: fila (o J1)
	cp 001h		;52f2
	jr c,cursor_arr2		;52f4   ; cursor_arr2: Ya
	dec a			;52f6
	ld (0c771h),a		;52f7   ; 0xC771 cursor: fila (o J1)
cursor_arr2:		; Ya
	jr cursor_fin		;52fa   ; cursor_fin: El fin ocupa dos
cursor_aba:		; Abajo
	ld a,(0c771h)		;52fc   ; 0xC771 cursor: fila (o J1)
	cp 005h		;52ff
	jr nc,cursor_fin		;5301   ; cursor_fin: El fin ocupa dos
	inc a			;5303
	ld (0c771h),a		;5304   ; 0xC771 cursor: fila (o J1)
cursor_fin:		; El fin ocupa dos: no deja quedarse en la segunda
	ld a,(0c771h)		;5307   ; 0xC771 cursor: fila (o J1)
	cp 005h		;530a
	jr nz,cursor_fin2		;530c   ; cursor_fin2: Vuelve
	ld a,(0c772h)		;530e   ; 0xC772 cursor: columna (o J2)
	cp 009h		;5311
	jr nz,cursor_fin2		;5313   ; cursor_fin2: Vuelve
	dec a			;5315
	ld (0c772h),a		;5316   ; 0xC772 cursor: columna (o J2)
cursor_fin2:		; Vuelve
	ret			;5319
abc_izq:		; Lo mismo en el letrero de letras
	ld a,(0c772h)		;531a   ; 0xC772 cursor: columna (o J2)
	cp 001h		;531d
	jr c,abc_izq2		;531f   ; abc_izq2: Ya
	dec a			;5321
	ld (0c772h),a		;5322   ; 0xC772 cursor: columna (o J2)
abc_izq2:		; Ya
	jr abc_fin		;5325   ; abc_fin: El fin, desde la columna 4
abc_der:		; Derecha
	ld a,(0c772h)		;5327   ; 0xC772 cursor: columna (o J2)
	cp 007h		;532a
	jr nc,abc_der2		;532c   ; abc_der2: Ya
	inc a			;532e
	ld (0c772h),a		;532f   ; 0xC772 cursor: columna (o J2)
abc_der2:		; Ya
	jr abc_fin		;5332   ; abc_fin: El fin, desde la columna 4
abc_arr:		; Arriba
	ld a,(0c771h)		;5334   ; 0xC771 cursor: fila (o J1)
	cp 001h		;5337
	jr c,abc_arr2		;5339   ; abc_arr2: Ya
	dec a			;533b
	ld (0c771h),a		;533c   ; 0xC771 cursor: fila (o J1)
abc_arr2:		; Ya
	jr abc_fin		;533f   ; abc_fin: El fin, desde la columna 4
abc_aba:		; Abajo
	ld a,(0c771h)		;5341   ; 0xC771 cursor: fila (o J1)
	cp 005h		;5344
	jr nc,abc_fin		;5346   ; abc_fin: El fin, desde la columna 4
	inc a			;5348
	ld (0c771h),a		;5349   ; 0xC771 cursor: fila (o J1)
abc_fin:		; El fin, desde la columna 4
	ld a,(0c771h)		;534c   ; 0xC771 cursor: fila (o J1)
	cp 005h		;534f
	jr nz,abc_fin3		;5351   ; abc_fin3: Vuelve
	ld a,(0c772h)		;5353   ; 0xC772 cursor: columna (o J2)
	cp 007h		;5356
	jr nz,abc_fin2		;5358   ; abc_fin2: Cuatro
	dec a			;535a
	ld (0c772h),a		;535b   ; 0xC772 cursor: columna (o J2)
	ret			;535e
abc_fin2:		; Cuatro
	cp 004h		;535f
	jr nc,abc_fin3		;5361   ; abc_fin3: Vuelve
	ld a,004h		;5363
	ld (0c772h),a		;5365   ; 0xC772 cursor: columna (o J2)
abc_fin3:		; Vuelve
	ret			;5368
cambia_letrero:		; Hiragana, katakana, letras y vuelta: cambia la pagina que se ve
	ld hl,0c771h		;5369   ; 0xC771 cursor: fila (o J1)
	xor a			;536c
	ld (hl),a			;536d
	inc hl			;536e
	ld (hl),a			;536f
	ld a,(0c761h)		;5370   ; 0xC761 pagina del segundo tramo
	cp 01fh		;5373
	jr nz,cambia_letrero2		;5375   ; cambia_letrero2: De katakana a letras
	ld a,05fh		;5377
	ld (0c761h),a		;5379   ; 0xC761 pagina del segundo tramo
	ret			;537c
cambia_letrero2:		; De katakana a letras
	cp 05fh		;537d
	jr nz,cambia_letrero3		;537f   ; cambia_letrero3: A hiragana
	ld a,07fh		;5381
	ld (0c761h),a		;5383   ; 0xC761 pagina del segundo tramo
	ret			;5386
cambia_letrero3:		; A hiragana
	ld a,01fh		;5387
	ld (0c761h),a		;5389   ; 0xC761 pagina del segundo tramo
	ret			;538c
nombre_sprites:		; El cursor y las seis rayas
	ld hl,0c786h		;538d   ; 0xC786 parpadeo del nombre
	dec (hl)			;5390
	di			;5391
	ld hl,0f600h		;5392   ; VRAM 0xF600
	xor a			;5395
	call vram_escribe		;5396   ; vram_escribe: Prepara la escritura en A
	ex (sp),hl			;5399   ; lo que va pegado a la llamada
	ex (sp),hl			;539a   ; lo que va pegado a la llamada
	ld hl,0c771h		;539b   ; 0xC771 cursor: fila (o J1)
	ld a,(hl)			;539e
	inc hl			;539f
	add a,006h		;53a0
	add a,a			;53a2   ; x2
	add a,a			;53a3   ; x4
	add a,a			;53a4   ; x8
	add a,a			;53a5   ; x2
	call vram_out		;53a6   ; vram_out: Escribe un byte
	ld a,(0c761h)		;53a9   ; 0xC761 pagina del segundo tramo
	cp 07fh		;53ac
	jr nz,nombre_sprites2		;53ae   ; nombre_sprites2: Las columnas van de 16 en 16
	ld a,(hl)			;53b0
	inc hl			;53b1
	add a,004h		;53b2
	add a,a			;53b4   ; x2
	add a,a			;53b5   ; x4
	add a,a			;53b6   ; x8
	add a,a			;53b7   ; x2
	call vram_out		;53b8   ; vram_out: Escribe un byte
	jr nombre_sprites3		;53bb   ; nombre_sprites3: El parpadeo
nombre_sprites2:		; Las columnas van de 16 en 16
	ld a,(hl)			;53bd
	inc hl			;53be
	add a,003h		;53bf
	add a,a			;53c1   ; x2
	add a,a			;53c2   ; x4
	add a,a			;53c3   ; x8
	add a,a			;53c4   ; x2
	call vram_out		;53c5   ; vram_out: Escribe un byte
nombre_sprites3:		; El parpadeo
	inc hl			;53c8
	ld a,(0c786h)		;53c9   ; 0xC786 parpadeo del nombre
	or a			;53cc
	jp m,nombre_sprites4		;53cd   ; nombre_sprites4: Encendido
	ld a,004h		;53d0
	jr nombre_sprites5		;53d2   ; nombre_sprites5: Escribe
nombre_sprites4:		; Encendido
	xor a			;53d4
nombre_sprites5:		; Escribe
	call vram_out		;53d5   ; vram_out: Escribe un byte
	call vram_out		;53d8   ; vram_out: Escribe un byte
	ld b,006h		;53db
nombre_raya:		; Una raya; la de la letra que toca parpadea
	ld a,(hl)			;53dd
	inc hl			;53de
	call vram_out		;53df   ; vram_out: Escribe un byte
	ld a,(hl)			;53e2
	inc hl			;53e3
	call vram_out		;53e4   ; vram_out: Escribe un byte
	ld a,(hl)			;53e7
	inc hl			;53e8
	ld c,000h		;53e9
	cp 001h		;53eb
	jr nz,nombre_raya2		;53ed   ; nombre_raya2: Escribe
	ld a,(0c786h)		;53ef   ; 0xC786 parpadeo del nombre
	or a			;53f2
	jp m,nombre_raya2		;53f3   ; nombre_raya2: Escribe
	ld c,004h		;53f6
nombre_raya2:		; Escribe
	ld a,c			;53f8
	call vram_out		;53f9   ; vram_out: Escribe un byte
	call vram_out		;53fc   ; vram_out: Escribe un byte
	djnz nombre_raya		;53ff   ; nombre_raya: Una raya
	ld a,0d8h		;5401
	call vram_out		;5403   ; vram_out: Escribe un byte
	ei			;5406
	ret			;5407
letrero_kana:		; Pinta las seis filas de diez
	ld hl,05473h		;5408
	call sitio		;540b   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_kana: Donde
;   0x540e..0x5410  (2 bytes)
DATA_s_kana:
	defb 006h,00bh	; 540e

; ======================================================================
; CODIGO 0x5410..0x5421  (17 bytes)
; ======================================================================


	call sitio_da		;5410   ; sitio_da: El cursor, en DE
	ld c,006h		;5413
letrero_fila:		; Una fila
	ld b,00ah		;5415
letrero_letra:		; Una letra
	ld a,(hl)			;5417
	inc hl			;5418
	inc hl			;5419
	cp 023h		;541a   ; ¿la marca `#`?
	jr nz,$+10		;541c
	call texto		;541e   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_owari: "Fin"
;   0x5421..0x5425  (4 bytes)
DATA_t_owari:
	defb 0b5h,0dch,0d8h,000h	; 5421

; ======================================================================
; CODIGO 0x5425..0x5441  (28 bytes)
; ======================================================================


	ret			;5425
letrero_pinta:		; La pinta y deja un hueco
	call letra		;5426   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	inc e			;5429
	inc e			;542a
	call sitio_de		;542b   ; sitio_de: El cursor, de DE
	djnz $-23		;542e   ; y otro
	inc d			;5430
	inc d			;5431
	ld e,006h		;5432
	call sitio_de		;5434   ; sitio_de: El cursor, de DE
	dec c			;5437
	jr nz,$-35		;5438
	ret			;543a
letrero_abc:		; El de letras y numeros, seis filas de ocho
	ld hl,05563h		;543b
	call sitio		;543e   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_abc: Donde
;   0x5441..0x5443  (2 bytes)
DATA_s_abc:
	defb 008h,00bh	; 5441

; ======================================================================
; CODIGO 0x5443..0x5459  (22 bytes)
; ======================================================================


	call sitio_da		;5443   ; sitio_da: El cursor, en DE
	ld c,006h		;5446
letrero_abc_fila:		; Una fila
	ld b,008h		;5448   ; ocho
letrero_abc_letra:		; Una letra; `*` es un hueco
	ld a,(hl)			;544a
	inc hl			;544b
	cp 02ah		;544c
	jr nz,letrero_abc2		;544e   ; letrero_abc2: `#`, el fin
	ld a,020h		;5450
letrero_abc2:		; `#`, el fin
	cp 023h		;5452   ; ¿la marca `#`?
	jr nz,$+10		;5454
	call texto		;5456   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_end: "END"
;   0x5459..0x545d  (4 bytes)
DATA_t_end:
	defb 045h,04eh,044h,000h	; 5459

; ======================================================================
; CODIGO 0x545d..0x5473  (22 bytes)
; ======================================================================


	ret			;545d
letrero_abc_pinta:		; La pinta
	call letra		;545e   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	inc e			;5461
	inc e			;5462
	call sitio_de		;5463   ; sitio_de: El cursor, de DE
	djnz $-28		;5466   ; y otro
	inc d			;5468
	inc d			;5469
	ld e,008h		;546a
	call sitio_de		;546c   ; sitio_de: El cursor, de DE
	dec c			;546f
	jr nz,$-40		;5470
	ret			;5472

; ----------------------------------------------------------------------
; DATOS letrero_hira: Letrero de hiragana: letra y que marca admite (`^`
;   dakuten, `\` las dos, `/` ninguna, `#` fin)
;   0x5473..0x54eb  (120 bytes)
DATA_letrero_hira:
	defb 0b1h,02fh,0b2h,02fh,0b3h,05eh,0b4h,02fh,0b5h,02fh,0cah,05ch,0cbh,05ch,0cch,05ch,0cdh,05ch,0ceh,05ch	; 5473  ././.^././.\.\.\.\.\
	defb 0b6h,05eh,0b7h,05eh,0b8h,05eh,0b9h,05eh,0bah,05eh,0cfh,02fh,0d0h,02fh,0d1h,02fh,0d2h,02fh,0d3h,02fh	; 5487  .^.^.^.^.^./././././
	defb 0bbh,05eh,0bch,05eh,0bdh,05eh,0beh,05eh,0bfh,05eh,0d4h,02fh,0deh,02fh,0d5h,02fh,0dfh,02fh,0d6h,02fh	; 549b  .^.^.^.^.^./././././
	defb 0c0h,05eh,0c1h,05eh,0c2h,05eh,0c3h,05eh,0c4h,05eh,0d7h,02fh,0d8h,02fh,0d9h,02fh,0dah,02fh,0dbh,02fh	; 54af  .^.^.^.^.^./././././
	defb 0c5h,02fh,0c6h,02fh,0c7h,02fh,0c8h,02fh,0c9h,02fh,0dch,02fh,0a6h,02fh,0ddh,02fh,0afh,02fh,020h,02fh	; 54c3  ./././././././././ /
	defb 0a7h,02fh,0a8h,02fh,0a9h,02fh,0aah,02fh,0abh,02fh,0ach,02fh,0adh,02fh,0aeh,02fh,023h,02fh,02ah,02fh	; 54d7  ././././././././#/*/

; ----------------------------------------------------------------------
; DATOS letrero_kata: Letrero de katakana
;   0x54eb..0x5563  (120 bytes)
DATA_letrero_kata:
	defb 091h,02fh,092h,02fh,093h,02fh,094h,02fh,095h,02fh,0eah,05ch,0ebh,05ch,0ech,05ch,0edh,05ch,0eeh,05ch	; 54eb  ./././././.\.\.\.\.\
	defb 096h,05eh,097h,05eh,098h,05eh,099h,05eh,09ah,05eh,0efh,02fh,0f0h,02fh,0f1h,02fh,0f2h,02fh,0f3h,02fh	; 54ff  .^.^.^.^.^./././././
	defb 09bh,05eh,09ch,05eh,09dh,05eh,09eh,05eh,09fh,05eh,0f4h,02fh,0deh,02fh,0f5h,02fh,0dfh,02fh,0f6h,02fh	; 5513  .^.^.^.^.^./././././
	defb 0e0h,05eh,0e1h,05eh,0e2h,05eh,0e3h,05eh,0e4h,05eh,0f7h,02fh,0f8h,02fh,0f9h,02fh,0fah,02fh,0fbh,02fh	; 5527  .^.^.^.^.^./././././
	defb 0e5h,02fh,0e6h,02fh,0e7h,02fh,0e8h,02fh,0e9h,02fh,0fch,02fh,086h,02fh,0fdh,02fh,08fh,02fh,020h,02fh	; 553b  ./././././././././ /
	defb 087h,02fh,088h,02fh,089h,02fh,08ah,02fh,08bh,02fh,08ch,02fh,08dh,02fh,08eh,02fh,023h,02fh,02ch,02fh	; 554f  ././././././././#/,/

; ----------------------------------------------------------------------
; DATOS letrero_letras: Letras, numeros y signos; `*` es un hueco
;   0x5563..0x5593  (48 bytes)
DATA_letrero_letras:
	defb 031h,032h,033h,034h,035h,036h,037h,038h	; 5563  12345678
	defb 039h,030h,041h,042h,043h,044h,045h,046h	; 556b  90ABCDEF
	defb 047h,048h,049h,04ah,04bh,04ch,04dh,04eh	; 5573  GHIJKLMN
	defb 04fh,050h,051h,052h,053h,054h,055h,056h	; 557b  OPQRSTUV
	defb 057h,058h,059h,05ah,021h,03fh,02eh,020h	; 5583  WXYZ!?.
	defb 02ah,02ah,02ah,02ah,02bh,02dh,023h,02ah	; 558b  ****+-#*

; ----------------------------------------------------------------------
; DATOS nombre_rayas: El estado inicial: cursor en la primera y las seis rayas
;   (Y, X y si parpadea)
;   0x5593..0x55ab  (24 bytes)
DATA_nombre_rayas:
	defb 000h,000h	; 5593
	defb 001h	; 5595
	defb 048h,068h,001h	; 5596
	defb 048h,070h,000h	; 5599
	defb 048h,078h,000h	; 559c
	defb 048h,080h,000h	; 559f
	defb 048h,088h,000h	; 55a2
	defb 048h,090h,000h	; 55a5
	defb 048h,098h,000h	; 55a8

; ======================================================================
; CODIGO 0x55ab..0x55b1  (6 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ELEGIR CIRCUITO =====
; ----------------------------------------------------------------------
elige_circuito:		; La lista de los 16, a dos paginas de alto, que corre con la interrupcion de linea; A, el circuito
	call borra_paginas		;55ab   ; borra_paginas: Borra las cuatro
	call texto		;55ae   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_elige: "Elija circuito (16 en total)" y las tres columnas
;   0x55b1..0x55f3  (66 bytes)
DATA_t_elige:
	defb 005h,001h,002h,0ffh,000h,001h,002h,009h,003h,0bah,0b0h,0bdh,004h,0a6h,020h,0b4h	; 55b1  .............. .
	defb 0d7h,0ddh,0c3h,0deh,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,020h,028h,0beh,0deh,0ddh,020h	; 55c1  .......... (...
	defb 031h,036h,003h,0bah,0b0h,0bdh,029h,001h,006h,00bh,0bah,0b0h,0bdh,004h,0d2h,0b2h	; 55d1  16....).........
	defb 001h,010h,00bh,003h,0bdh,0c0h,0b0h,0c4h,001h,018h,00bh,0bah,0deh,0b0h,0d9h,005h	; 55e1  ................
	defb 000h,000h	; 55f1

; ======================================================================
; CODIGO 0x55f3..0x560b  (24 bytes)
; ======================================================================


	ld a,001h		;55f3
	ld (0c754h),a		;55f5   ; 0xC754 1: katakana a hiragana
	ld a,001h		;55f8
	ld (0c75eh),a		;55fa   ; 0xC75E circuito que se escribe
	ld de,00103h		;55fd
	ld b,010h		;5600
lista_circuito:		; Una linea: numero, nombre, salida y llegada
	push bc			;5602
	push de			;5603
	push de			;5604
	call sitio_de		;5605   ; sitio_de: El cursor, de DE
	call tinta		;5608   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_560B: Colores
;   0x560b..0x560d  (2 bytes)
DATA_c_560B:
	defb 0bbh,000h	; 560b

; ======================================================================
; CODIGO 0x560d..0x5621  (20 bytes)
; ======================================================================


	ld hl,0c75eh		;560d   ; 0xC75E circuito que se escribe
	call numero2		;5610   ; numero2: El byte de HL en decimal, dos cifras, en C759
	ld hl,0c759h		;5613   ; 0xC759 numero en letras
	ld b,002h		;5616
	call texto_n		;5618   ; texto_n: B letras de HL, sin los ceros de delante
	call espacio		;561b   ; espacio: Un espacio
	call tinta		;561e   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5621: Colores
;   0x5621..0x5623  (2 bytes)
DATA_c_5621:
	defb 033h,000h	; 5621

; ======================================================================
; CODIGO 0x5623..0x5641  (30 bytes)
; ======================================================================


	ld a,(0c75eh)		;5623   ; 0xC75E circuito que se escribe
	dec a			;5626
	ld h,000h		;5627   ; HL = A
	ld l,a			;5629
	add hl,hl			;562a   ; x2
	ld de,0c041h		;562b
	add hl,de			;562e   ; a la tabla
	ld a,(hl)			;562f   ; el puntero
	inc hl			;5630
	ld h,(hl)			;5631
	ld l,a			;5632
lista_nombre:		; El nombre
	ld a,(hl)			;5633
	inc hl			;5634
	cp 020h		;5635   ; ¿un espacio?
	jr c,lista_salida		;5637   ; lista_salida: La salida
	call letra		;5639   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr lista_nombre		;563c   ; lista_nombre: El nombre
lista_salida:		; La salida
	call tinta		;563e   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5641: Colores
;   0x5641..0x5643  (2 bytes)
DATA_c_5641:
	defb 0ffh,000h	; 5641

; ======================================================================
; CODIGO 0x5643..0x564d  (10 bytes)
; ======================================================================


	ld b,a			;5643
	pop de			;5644
	ld e,00fh		;5645
	call sitio_de		;5647   ; sitio_de: El cursor, de DE
	call tinta		;564a   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_564D: Colores
;   0x564d..0x564f  (2 bytes)
DATA_c_564D:
	defb 077h,000h	; 564d

; ======================================================================
; CODIGO 0x564f..0x56cc  (125 bytes)
; ======================================================================


	ld a,028h		;564f   ; letra 0x28
	call letra		;5651   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
lista_salida2:		; Hasta la barra
	ld a,(hl)			;5654
	inc hl			;5655
	cp 02fh		;5656   ; ¿la barra?
	jr z,lista_llegada		;5658   ; lista_llegada: Se salta las de en medio
	call letra		;565a   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr lista_salida2		;565d   ; lista_salida2: Hasta la barra
lista_llegada:		; Se salta las de en medio
	dec b			;565f
	dec b			;5660
lista_llegada2:		; Hasta la ultima
	ld a,(hl)			;5661
	inc hl			;5662
	cp 02fh		;5663   ; ¿la barra?
	jr nz,lista_llegada2		;5665   ; lista_llegada2: Hasta la ultima
	djnz lista_llegada2		;5667   ; lista_llegada2: Hasta la ultima
	ld e,016h		;5669
	call sitio_de		;566b   ; sitio_de: El cursor, de DE
	ld a,02dh		;566e   ; letra 0x2D
	call letra		;5670   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	ld a,020h		;5673   ; letra 0x20
	call letra		;5675   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
lista_llegada3:		; La escribe
	ld a,(hl)			;5678
	inc hl			;5679
	or a			;567a
	jr z,lista_sigue		;567b   ; lista_sigue: El siguiente
	call letra		;567d   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jr lista_llegada3		;5680   ; lista_llegada3: La escribe
lista_sigue:		; El siguiente
	ld e,01dh		;5682
	call sitio_de		;5684   ; sitio_de: El cursor, de DE
	ld a,029h		;5687   ; letra 0x29
	call letra		;5689   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	pop de			;568c
	inc d			;568d
	inc d			;568e
	ld hl,0c75eh		;568f   ; 0xC75E circuito que se escribe
	inc (hl)			;5692
	pop bc			;5693
	dec b			;5694
	jp nz,lista_circuito		;5695   ; lista_circuito: Una linea
	xor a			;5698
	ld (0c75eh),a		;5699   ; 0xC75E circuito que se escribe
	ld a,002h		;569c
	ld (0c757h),a		;569e   ; 0xC757 pagina donde se escribe
	call lista_fichas		;56a1   ; lista_fichas: Pinta ocho fichas con las areas de servicio
	ld a,003h		;56a4
	ld (0c757h),a		;56a6   ; 0xC757 pagina donde se escribe
	call lista_fichas		;56a9   ; lista_fichas: Pinta ocho fichas con las areas de servicio
	ld a,083h		;56ac   ; musica 0x83
	call pide_modulo		;56ae   ; pide_modulo: El modulo de sonido de la musica A
	call corte_circuitos		;56b1   ; corte_circuitos: Pantalla en tres tramos para la lista de circuitos
	ld a,060h		;56b4
	ld (0c75fh),a		;56b6   ; 0xC75F ficha que se ensena
	ld a,05fh		;56b9
	ld (0c761h),a		;56bb   ; 0xC761 pagina del segundo tramo
	ld a,083h		;56be   ; musica 0x83
	call suena		;56c0   ; suena: La musica A
	ld hl,04246h		;56c3   ; la paleta
	call aparece		;56c6   ; aparece: La paleta de HL, de negro a sus colores
	call sitio		;56c9   ; sitio: Pone el cursor en el sitio que va pegado a la llamada

; ----------------------------------------------------------------------
; DATOS s_lista: Donde va el cursor
;   0x56cc..0x56ce  (2 bytes)
DATA_s_lista:
	defb 002h,001h	; 56cc

; ======================================================================
; CODIGO 0x56ce..0x5780  (178 bytes)
; ======================================================================


	ld hl,05780h		;56ce
	call sube_cursor		;56d1   ; sube_cursor: El dibujo del cursor, ocho lineas, y su color
	ld bc,00010h		;56d4
	ld de,(0c730h)		;56d7   ; 0xC730 cursor: columna
	ld hl,00000h		;56db
lista_bucle:		; Arriba, abajo o boton
	call pon_cursor		;56de   ; pon_cursor: El cursor en DE
	inc l			;56e1
	call mando_j1		;56e2   ; mando_j1: Jugador 1
	bit 4,a		;56e5   ; ¿boton?
	jr nz,lista_ya		;56e7   ; lista_ya: Boton
	bit 1,a		;56e9   ; ¿arriba?
	jr nz,lista_sube		;56eb   ; lista_sube: Arriba
	bit 3,a		;56ed   ; ¿abajo?
	jr nz,lista_baja		;56ef   ; lista_baja: Abajo
	jr lista_bucle		;56f1   ; lista_bucle: Arriba, abajo o boton
lista_baja:		; Abajo: si pasa de la octava, corre la lista
	ld a,h			;56f3
	inc a			;56f4
	cp c			;56f5
	jr z,lista_baja4		;56f6   ; lista_baja4: Otra vuelta
	inc d			;56f8
	inc d			;56f9
	inc h			;56fa
	ld l,000h		;56fb
	call pon_cursor		;56fd   ; pon_cursor: El cursor en DE
	ld a,b			;5700
	cp 007h		;5701
	jr nz,lista_baja2		;5703   ; lista_baja2: Sin correr
	call corre_abajo		;5705   ; corre_abajo: Corre 16 puntos
	jr lista_baja3		;5708   ; lista_baja3: El corte
lista_baja2:		; Sin correr
	inc b			;570a
lista_baja3:		; El corte
	call lista_ficha		;570b   ; lista_ficha: La ficha del circuito en el tramo de abajo
lista_baja4:		; Otra vuelta
	jr lista_bucle		;570e   ; lista_bucle: Arriba, abajo o boton
lista_sube:		; Arriba
	ld a,h			;5710
	or a			;5711
	jr z,lista_sube4		;5712   ; lista_sube4: Otra vuelta
	dec d			;5714
	dec d			;5715
	dec h			;5716
	ld l,000h		;5717
	call pon_cursor		;5719   ; pon_cursor: El cursor en DE
	ld a,b			;571c
	or a			;571d
	jr nz,lista_sube2		;571e   ; lista_sube2: Sin correr
	call corre_arriba		;5720   ; corre_arriba: Corre 16 puntos hacia el otro lado
	jr lista_sube3		;5723   ; lista_sube3: El corte
lista_sube2:		; Sin correr
	dec b			;5725
lista_sube3:		; El corte
	call lista_ficha		;5726   ; lista_ficha: La ficha del circuito en el tramo de abajo
lista_sube4:		; Otra vuelta
	jr lista_bucle		;5729   ; lista_bucle: Arriba, abajo o boton
lista_ya:		; Boton: el circuito, en A
	push hl			;572b
	call calla		;572c   ; calla: Calla la musica
	call desaparece		;572f   ; desaparece: A negro, y apaga la pantalla
	call corte_no		;5732   ; corte_no: Vuelve a dejar la interrupcion como estaba
	pop hl			;5735
	ld a,h			;5736
	ret			;5737
corre_abajo:		; Corre 16 puntos
	push bc			;5738
	push hl			;5739
	ld hl,0c755h		;573a   ; 0xC755 lista: desplazamiento
	ld b,010h		;573d
corre_abajo2:		; Uno por cuadro
	inc (hl)			;573f
	call espera_tramo		;5740   ; espera_tramo: Espera a la interrupcion de linea
	djnz corre_abajo2		;5743   ; corre_abajo2: Uno por cuadro
	pop hl			;5745
	pop bc			;5746
	ret			;5747
corre_arriba:		; Corre 16 puntos hacia el otro lado
	push bc			;5748
	push hl			;5749
	ld hl,0c755h		;574a   ; 0xC755 lista: desplazamiento
	ld b,010h		;574d
corre_arriba2:		; Uno por cuadro
	dec (hl)			;574f
	call espera_tramo		;5750   ; espera_tramo: Espera a la interrupcion de linea
	djnz corre_arriba2		;5753   ; corre_arriba2: Uno por cuadro
	pop hl			;5755
	pop bc			;5756
	ret			;5757
espera_tramo:		; Espera a la interrupcion de linea
	push af			;5758
	ld a,001h		;5759
	ld (0c758h),a		;575b   ; 0xC758 1: esperando al tramo
espera_tramo2:		; Aun no
	ld a,(0c758h)		;575e   ; 0xC758 1: esperando al tramo
	or a			;5761
	jr nz,espera_tramo2		;5762   ; espera_tramo2: Aun no
	pop af			;5764
	ret			;5765
lista_ficha:		; La ficha del circuito en el tramo de abajo: pagina y desplazamiento
	ld a,h			;5766
	and 008h		;5767
	jr z,lista_ficha2		;5769   ; lista_ficha2: Los ocho primeros, en la otra pagina
	ld a,07fh		;576b
	jr lista_ficha3		;576d   ; lista_ficha3: Ocho fichas por pagina, 32 lineas cada una
lista_ficha2:		; Los ocho primeros, en la otra pagina
	ld a,05fh		;576f
lista_ficha3:		; Ocho fichas por pagina, 32 lineas cada una
	ld (0c761h),a		;5771   ; 0xC761 pagina del segundo tramo
	ld a,h			;5774
	add a,003h		;5775
	and 007h		;5777   ; 0 a 7
	rrca			;5779   ; entre 8
	rrca			;577a
	rrca			;577b
	ld (0c75fh),a		;577c   ; 0xC75F ficha que se ensena
	ret			;577f

; ----------------------------------------------------------------------
; DATOS cursor_flecha: El cursor: una flecha
;   0x5780..0x5788  (8 bytes)
DATA_cursor_flecha:
	defb 0c0h,0f0h,0fch,0ffh,0ffh,0fch,0f0h,0c0h	; 5780  ........

; ----------------------------------------------------------------------
; DATOS cursor_raya: El cursor del nombre: una raya
;   0x5788..0x5790  (8 bytes)
DATA_cursor_raya:
	defb 000h,000h,0feh,0feh,000h,000h,000h,000h	; 5788  ........

; ======================================================================
; CODIGO 0x5790..0x579c  (12 bytes)
; ======================================================================


lista_fichas:		; Pinta ocho fichas con las areas de servicio
	ld de,00102h		;5790
	ld b,008h		;5793   ; ocho
lista_fichas2:		; Una
	call sitio_de		;5795   ; sitio_de: El cursor, de DE
	push bc			;5798
	call tinta		;5799   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_579C: Colores
;   0x579c..0x579e  (2 bytes)
DATA_c_579C:
	defb 099h,000h	; 579c

; ======================================================================
; CODIGO 0x579e..0x57a1  (3 bytes)
; ======================================================================


	call texto		;579e   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_pit2: "PIT:"
;   0x57a1..0x57aa  (9 bytes)
DATA_t_pit2:
	defb 003h,0cbh,0dfh,0afh,0c4h,03ah,020h,004h,000h	; 57a1  .....: ..

; ======================================================================
; CODIGO 0x57aa..0x5811  (103 bytes)
; ======================================================================


	ld hl,(0c75eh)		;57aa   ; 0xC75E circuito que se escribe
	ld h,000h		;57ad
	add hl,hl			;57af   ; x2
	ld de,0c041h		;57b0
	add hl,de			;57b3   ; a la tabla
	ld a,(hl)			;57b4   ; el puntero
	inc hl			;57b5
	ld h,(hl)			;57b6
	ld l,a			;57b7
lista_fichas3:		; Se salta el nombre
	ld a,(hl)			;57b8
	inc hl			;57b9
	cp 020h		;57ba   ; ¿un espacio?
	jr nc,lista_fichas3		;57bc   ; lista_fichas3: Se salta el nombre
	ld c,a			;57be
	call poblacion_fin		;57bf   ; poblacion_fin: La ultima, sin mas
	ld a,c			;57c2
	cp 004h		;57c3
	jr c,lista_fichas7		;57c5   ; lista_fichas7: Tres o menos
	ld b,002h		;57c7
lista_fichas4:		; Las de la primera fila
	call poblacion		;57c9   ; poblacion: Una poblacion y un guion
	djnz lista_fichas4		;57cc   ; lista_fichas4: Las de la primera fila
	call sitio_da		;57ce   ; sitio_da: El cursor, en DE
	ld e,007h		;57d1
	inc d			;57d3
	inc d			;57d4
	call sitio_de		;57d5   ; sitio_de: El cursor, de DE
	ld a,c			;57d8
	sub 004h		;57d9
	or a			;57db
	jr z,lista_fichas6		;57dc   ; lista_fichas6: La ultima
	ld b,a			;57de
lista_fichas5:		; Las de la segunda
	call poblacion		;57df   ; poblacion: Una poblacion y un guion
	djnz lista_fichas5		;57e2   ; lista_fichas5: Las de la segunda
lista_fichas6:		; La ultima
	call poblacion_fin		;57e4   ; poblacion_fin: La ultima, sin mas
	jr lista_fichas8		;57e7   ; lista_fichas8: La siguiente
lista_fichas7:		; Tres o menos
	call poblacion		;57e9   ; poblacion: Una poblacion y un guion
	call poblacion_fin		;57ec   ; poblacion_fin: La ultima, sin mas
	call sitio_da		;57ef   ; sitio_da: El cursor, en DE
	inc d			;57f2
	inc d			;57f3
	call sitio_de		;57f4   ; sitio_de: El cursor, de DE
lista_fichas8:		; La siguiente
	ld hl,0c75eh		;57f7   ; 0xC75E circuito que se escribe
	inc (hl)			;57fa
	call sitio_da		;57fb   ; sitio_da: El cursor, en DE
	inc d			;57fe
	inc d			;57ff
	ld e,002h		;5800
	pop bc			;5802
	djnz $-110		;5803   ; y otro
	ret			;5805
poblacion:		; Una poblacion y un guion
	ld a,(hl)			;5806
	inc hl			;5807
	cp 02fh		;5808   ; ¿la barra?
	jr nz,$+11		;580a
	ld a,02dh		;580c
	call tinta		;580e   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5811: Colores
;   0x5811..0x5813  (2 bytes)
DATA_c_5811:
	defb 0eeh,000h	; 5811

; ======================================================================
; CODIGO 0x5813..0x5818  (5 bytes)
; ======================================================================


	jr $+7		;5813
poblacion2:		; Letra
	call tinta		;5815   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5818: Colores
;   0x5818..0x581a  (2 bytes)
DATA_c_5818:
	defb 099h,000h	; 5818

; ======================================================================
; CODIGO 0x581a..0x5827  (13 bytes)
; ======================================================================


poblacion3:		; Hasta el guion
	or a			;581a
	ret z			;581b   ; nada que hacer
	call letra		;581c   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	cp 02dh		;581f
	jr nz,$-27		;5821
	ret			;5823
poblacion_fin:		; La ultima, sin mas
	call tinta		;5824   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5827: Colores
;   0x5827..0x5829  (2 bytes)
DATA_c_5827:
	defb 077h,000h	; 5827

; ======================================================================
; CODIGO 0x5829..0x5834  (11 bytes)
; ======================================================================


poblacion_fin_5829:
	ld a,(hl)			;5829
	inc hl			;582a
	cp 02fh		;582b   ; ¿la barra?
	jr nz,$+9		;582d
	ld a,02dh		;582f
	call tinta		;5831   ; tinta: Colores del texto, pegados a la llamada

; ----------------------------------------------------------------------
; DATOS c_5834: Colores
;   0x5834..0x5836  (2 bytes)
DATA_c_5834:
	defb 0eeh,000h	; 5834

; ======================================================================
; CODIGO 0x5836..0x5840  (10 bytes)
; ======================================================================


poblacion_fin2:		; Hasta la barra
	or a			;5836
	ret z			;5837   ; nada que hacer
	call letra		;5838   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	cp 02dh		;583b
	jr nz,$-20		;583d
	ret			;583f

; ----------------------------------------------------------------------
; DATOS resto_5840: Los numeros 0 a 0x23, en seis columnas; nadie los lee
;   0x5840..0x5864  (36 bytes)
DATA_resto_5840:
	defb 000h,001h,006h,007h,00ch,00dh,012h,013h,018h,019h,01eh,01fh	; 5840  ............
	defb 002h,003h,008h,009h,00eh,00fh,014h,015h,01ah,01bh,020h,021h	; 584c  .......... !
	defb 004h,005h,00ah,00bh,010h,011h,016h,017h,01ch,01dh,022h,023h	; 5858  .........."#

; ----------------------------------------------------------------------
; DATOS pal_coches: Doce paletas, una por coche
;   0x5864..0x59e4  (384 bytes)
DATA_pal_coches:
	defb 000h,000h,005h,000h,060h,006h,060h,000h,071h,001h,033h,003h,070h,006h,070h,000h,031h,002h,022h,002h,055h,005h,041h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 5864  ....`.`.q.3.p.p.1.".U.A.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,003h,036h,005h,070h,006h,014h,001h,002h,000h,033h,003h,055h,005h,071h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 5884  ....`.u...6.p.....3.U.q.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,004h,050h,004h,070h,006h,004h,000h,043h,002h,033h,003h,022h,002h,026h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 58a4  ....`.u...P.p...C.3.".&.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,003h,036h,005h,015h,001h,014h,001h,031h,002h,033h,003h,055h,005h,051h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 58c4  ....`.u...6.....1.3.U.Q.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,003h,036h,005h,060h,006h,024h,002h,031h,002h,033h,003h,055h,005h,060h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 58e4  ....`.u...6.`.$.1.3.U.`.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,005h,072h,006h,071h,005h,005h,001h,031h,002h,055h,005h,033h,003h,071h,004h,066h,006h,066h,006h,077h,007h,077h,007h	; 5904  ....`.u...r.q...1.U.3.q.f.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,032h,005h,021h,004h,036h,005h,070h,000h,014h,003h,031h,002h,033h,003h,055h,005h,055h,007h,066h,006h,066h,006h,077h,007h,077h,007h	; 5924  ....`.2.!.6.p...1.3.U.U.f.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,070h,000h,000h,003h,017h,001h,070h,005h,060h,004h,001h,004h,022h,002h,003h,000h,040h,000h,044h,004h,000h,004h,072h,002h,077h,007h	; 5944  ....`.p.....p.`..."...@.D...r.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,005h,050h,000h,070h,000h,005h,001h,031h,002h,055h,005h,033h,003h,072h,002h,066h,006h,066h,006h,077h,007h,077h,007h	; 5964  ....`.u...P.p...1.U.3.r.f.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,003h,036h,005h,070h,006h,024h,002h,031h,002h,022h,002h,055h,005h,051h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 5984  ....`.u...6.p.$.1.".U.Q.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,070h,000h,011h,004h,037h,005h,050h,000h,024h,002h,031h,002h,033h,003h,055h,005h,055h,007h,044h,004h,066h,006h,077h,007h,077h,007h	; 59a4  ....`.p...7.P.$.1.3.U.U.D.f.w.w.
	defb 000h,000h,005h,000h,060h,006h,075h,002h,011h,003h,011h,004h,060h,006h,013h,001h,024h,002h,033h,003h,055h,005h,060h,000h,044h,004h,066h,006h,077h,007h,077h,007h	; 59c4  ....`.u.....`...$.3.U.`.D.f.w.w.

; ======================================================================
; CODIGO 0x59e4..0x5a28  (68 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ELEGIR EQUIPO Y RIVAL =====
; ----------------------------------------------------------------------
sube_coches:		; La primera vez, los doce coches a la VRAM (modulo 0x10)
	ld hl,0cc19h		;59e4   ; 0xCC19 coches ya en la VRAM
	ld a,(hl)			;59e7
	or a			;59e8
	ret nz			;59e9
	ld a,001h		;59ea
	ld (hl),a			;59ec
sube_coches2:		; Lee el modulo
	ld a,010h		;59ed
	call 0c006h		;59ef   ; b02 r_lee_8000: Lee el modulo A en 0x8000
	jr c,sube_coches2		;59f2   ; sube_coches2: Lee el modulo
	di			;59f4
	ld hl,00100h		;59f5   ; VRAM 0x0100
	ld a,001h		;59f8
	call vram_escribe		;59fa   ; vram_escribe: Prepara la escritura en A
	ld hl,08000h		;59fd   ; el dibujo
	call descomprime		;5a00   ; descomprime: Un dibujo a la VRAM. Dos bytes iguales llevan detras cuantas veces va
	ld hl,08100h		;5a03   ; VRAM 0x8100
	ld a,001h		;5a06
	call vram_escribe		;5a08   ; vram_escribe: Prepara la escritura en A
	ld hl,09000h		;5a0b   ; el dibujo
	call descomprime		;5a0e   ; descomprime: Un dibujo a la VRAM. Dos bytes iguales llevan detras cuantas veces va
	ei			;5a11
	ret			;5a12
elige_equipo:		; Elige equipo; A, el piloto: el del coche o el otro, segun el registro R
	ld (0cc18h),a		;5a13   ; 0xCC18 quien elige
	ld a,(0cc19h)		;5a16   ; 0xCC19 coches ya en la VRAM
	or a			;5a19
	call z,borra_paginas		;5a1a   ; borra_paginas: Borra las cuatro
	call sube_coches		;5a1d   ; sube_coches: La primera vez, los doce coches a la VRAM
	ld a,001h		;5a20
	ld (0c791h),a		;5a22   ; 0xC791 sin uso
	call texto		;5a25   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_equipo: "Elija su equipo"
;   0x5a28..0x5a4b  (35 bytes)
DATA_t_equipo:
	defb 005h,000h,002h,0ffh,000h,001h,002h,004h,004h,0bch,0aeh,0bfh,0deh,0b8h,0bdh,0d9h	; 5a28  ................
	defb 003h,0c1h,0b0h,0d1h,004h,0a6h,020h,0b4h,0d7h,0ddh,0c3h,0deh,0b8h,0c0h,0deh,0bbh	; 5a38  ...... .........
	defb 0b2h,0a1h,000h	; 5a48

; ======================================================================
; CODIGO 0x5a4b..0x5a55  (10 bytes)
; ======================================================================


	ld a,(0cc18h)		;5a4b   ; 0xCC18 quien elige
	cp 001h		;5a4e
	jr nz,$+14		;5a50
	call texto		;5a52   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_eq1: "(El primero)"
;   0x5a55..0x5a5c  (7 bytes)
DATA_t_eq1:
	defb 028h,0cbh,0c4h,0d8h,0d2h,029h,000h	; 5a55

; ======================================================================
; CODIGO 0x5a5c..0x5a65  (9 bytes)
; ======================================================================


	jr $+16		;5a5c
equipo_2:		; El segundo
	cp 002h		;5a5e
	jr nz,$+12		;5a60
	call texto		;5a62   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_eq2: "(El segundo)"
;   0x5a65..0x5a6c  (7 bytes)
DATA_t_eq2:
	defb 028h,0cch,0c0h,0d8h,0d2h,029h,000h	; 5a65

; ======================================================================
; CODIGO 0x5a6c..0x5a6f  (3 bytes)
; ======================================================================


equipo_pinta:		; Los rotulos
	call texto		;5a6c   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_eq3: Pagina
;   0x5a6f..0x5a72  (3 bytes)
DATA_t_eq3:
	defb 005h,000h,000h	; 5a6f

; ======================================================================
; CODIGO 0x5a72..0x5a7c  (10 bytes)
; ======================================================================


	xor a			;5a72
	ld (0cc16h),a		;5a73   ; 0xCC16 1: ensena el piloto
	call rotulos_coche		;5a76   ; rotulos_coche: Los rotulos de la izquierda
	call pagina		;5a79   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag5A7C: Pagina 0
;   0x5a7c..0x5a7d  (1 bytes)
DATA_t_pag5A7C:
	defb 000h	; 5a7c

; ======================================================================
; CODIGO 0x5a7d..0x5afd  (128 bytes)
; ======================================================================


equipo_empieza:		; Musica 0x84 y el primer coche
	ld a,084h		;5a7d   ; musica 0x84
	call pide_modulo		;5a7f   ; pide_modulo: El modulo de sonido de la musica A
	xor a			;5a82
	ld (0c78ch),a		;5a83   ; 0xC78C coche que se ensena
	call pinta_coche		;5a86   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	ld a,084h		;5a89   ; musica 0x84
	call suena		;5a8b   ; suena: La musica A
equipo_bucle:		; Arriba, abajo o boton
	ld a,(0cc18h)		;5a8e   ; 0xCC18 quien elige
	cp 002h		;5a91
	jr nz,equipo_j1		;5a93   ; equipo_j1: El jugador 1
	call mando_j2		;5a95   ; mando_j2: Jugador 2
	jr equipo_mira		;5a98   ; equipo_mira: Que ha apretado
equipo_j1:		; El jugador 1
	call mando_j1		;5a9a   ; mando_j1: Jugador 1
equipo_mira:		; Que ha apretado
	bit 1,a		;5a9d   ; ¿arriba?
	jr nz,equipo_antes		;5a9f   ; equipo_antes: El de antes
	bit 3,a		;5aa1   ; ¿abajo?
	jr nz,equipo_despues		;5aa3   ; equipo_despues: El siguiente
	bit 4,a		;5aa5   ; ¿boton?
	jr nz,equipo_ya		;5aa7   ; equipo_ya: Boton
	jr equipo_bucle		;5aa9   ; equipo_bucle: Arriba, abajo o boton
equipo_ya:		; Boton: cara o cruz para el piloto
	call desaparece		;5aab   ; desaparece: A negro, y apaga la pantalla
	ld a,0ffh		;5aae
	call 0a000h		;5ab0   ; b03 s_toca: Musica A en el proximo cuadro
	call azar		;5ab3   ; azar: El registro R
	and 001h		;5ab6   ; par o impar
	ld hl,0c78ch		;5ab8   ; 0xC78C coche que se ensena
	add a,(hl)			;5abb
	ret			;5abc
azar:		; El registro R
	ld a,r		;5abd   ; azar
	ret			;5abf
equipo_antes:		; El de antes
	call desaparece		;5ac0   ; desaparece: A negro, y apaga la pantalla
	ld a,(0c78ch)		;5ac3   ; 0xC78C coche que se ensena
	dec a			;5ac6
	dec a			;5ac7
	cp 0feh		;5ac8
	jr nz,equipo_antes2		;5aca   ; equipo_antes2: Lo pinta
	ld a,016h		;5acc
equipo_antes2:		; Lo pinta
	ld (0c78ch),a		;5ace   ; 0xC78C coche que se ensena
	call pinta_coche		;5ad1   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	jr equipo_bucle		;5ad4   ; equipo_bucle: Arriba, abajo o boton
equipo_despues:		; El siguiente
	call desaparece		;5ad6   ; desaparece: A negro, y apaga la pantalla
	ld a,(0c78ch)		;5ad9   ; 0xC78C coche que se ensena
	inc a			;5adc
	inc a			;5add
	cp 018h		;5ade
	jr c,equipo_despues2		;5ae0   ; equipo_despues2: Lo pinta
	xor a			;5ae2
equipo_despues2:		; Lo pinta
	ld (0c78ch),a		;5ae3   ; 0xC78C coche que se ensena
	call pinta_coche		;5ae6   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	jr equipo_bucle		;5ae9   ; equipo_bucle: Arriba, abajo o boton
elige_rival:		; Elige a quien vigilar: el coche del panel de abajo, entre los otros 23
	ld a,(0cc19h)		;5aeb   ; 0xCC19 coches ya en la VRAM
	or a			;5aee
	call z,borra_paginas		;5aef   ; borra_paginas: Borra las cuatro
	call sube_coches		;5af2   ; sube_coches: La primera vez, los doce coches a la VRAM
	ld a,001h		;5af5
	ld (0c791h),a		;5af7   ; 0xC791 sin uso
	call texto		;5afa   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_rival: "Elija el coche que quiere marcar (23 en total)"
;   0x5afd..0x5b4b  (78 bytes)
DATA_t_rival:
	defb 005h,000h,002h,0ffh,000h,001h,002h,003h,020h,020h,020h,020h,020h,020h,020h,020h	; 5afd  ........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5b0d
	defb 020h,020h,020h,020h,020h,001h,002h,004h,003h,0cfh,0b0h,0b8h,004h,0bdh,0d9h,0b8h	; 5b1d       ...........
	defb 0d9h,0cfh,0a6h,020h,0b4h,0d7h,0ddh,0c3h,0deh,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,020h	; 5b2d  ... ...........
	defb 028h,0beh,0deh,0ddh,020h,032h,033h,0c0h,0deh,0b2h,029h,005h,000h,000h	; 5b3d  (... 23...)...

; ======================================================================
; CODIGO 0x5b4b..0x5b56  (11 bytes)
; ======================================================================


	ld a,001h		;5b4b
	ld (0cc16h),a		;5b4d   ; 0xCC16 1: ensena el piloto
	call rotulos_coche		;5b50   ; rotulos_coche: Los rotulos de la izquierda
	call pagina		;5b53   ; pagina: Ensena la pagina que va pegada a la llamada

; ----------------------------------------------------------------------
; DATOS t_pag5B56: Pagina 0
;   0x5b56..0x5b57  (1 bytes)
DATA_t_pag5B56:
	defb 000h	; 5b56

; ======================================================================
; CODIGO 0x5b57..0x5c1d  (198 bytes)
; ======================================================================


rival_empieza:		; Musica 0x85
	ld a,085h		;5b57   ; musica 0x85
	call pide_modulo		;5b59   ; pide_modulo: El modulo de sonido de la musica A
	xor a			;5b5c
	ld (0c78ch),a		;5b5d   ; 0xC78C coche que se ensena
	ld a,(0c724h)		;5b60   ; 0xC724 J1: piloto
	or a			;5b63
	jr nz,rival_empieza2		;5b64   ; rival_empieza2: El primero que no sea el suyo
	inc a			;5b66
	ld (0c78ch),a		;5b67   ; 0xC78C coche que se ensena
rival_empieza2:		; El primero que no sea el suyo
	call pinta_coche		;5b6a   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	ld a,085h		;5b6d   ; musica 0x85
	call suena		;5b6f   ; suena: La musica A
rival_bucle:		; Arriba, abajo o boton
	call mando_j1		;5b72   ; mando_j1: Jugador 1
	bit 1,a		;5b75   ; ¿arriba?
	jr nz,rival_antes		;5b77   ; rival_antes: El de antes
	bit 3,a		;5b79   ; ¿abajo?
	jr nz,rival_despues		;5b7b   ; rival_despues: El siguiente
	bit 4,a		;5b7d   ; ¿boton?
	jr nz,rival_ya		;5b7f   ; rival_ya: Boton
	jr rival_bucle		;5b81   ; rival_bucle: Arriba, abajo o boton
rival_ya:		; Boton
	call desaparece		;5b83   ; desaparece: A negro, y apaga la pantalla
	call corte_no		;5b86   ; corte_no: Vuelve a dejar la interrupcion como estaba
	ld a,0ffh		;5b89
	call 0a000h		;5b8b   ; b03 s_toca: Musica A en el proximo cuadro
	ld a,(0c78ch)		;5b8e   ; 0xC78C coche que se ensena
	ret			;5b91
rival_antes:		; El de antes
	call desaparece		;5b92   ; desaparece: A negro, y apaga la pantalla
	ld a,(0c78ch)		;5b95   ; 0xC78C coche que se ensena
	dec a			;5b98
	cp 0ffh		;5b99   ; ¿el final?
	jr nz,rival_antes2		;5b9b   ; rival_antes2: Se salta el propio
	ld a,017h		;5b9d
rival_antes2:		; Se salta el propio
	ld hl,0c724h		;5b9f   ; 0xC724 J1: piloto
	cp (hl)			;5ba2
	jr nz,rival_antes3		;5ba3   ; rival_antes3: Da la vuelta
	dec a			;5ba5
rival_antes3:		; Da la vuelta
	cp 0ffh		;5ba6   ; ¿el final?
	jr nz,rival_antes4		;5ba8   ; rival_antes4: Lo pinta
	ld a,017h		;5baa
rival_antes4:		; Lo pinta
	ld (0c78ch),a		;5bac   ; 0xC78C coche que se ensena
	call pinta_coche		;5baf   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	jr rival_bucle		;5bb2   ; rival_bucle: Arriba, abajo o boton
rival_despues:		; El siguiente
	call desaparece		;5bb4   ; desaparece: A negro, y apaga la pantalla
	ld a,(0c78ch)		;5bb7   ; 0xC78C coche que se ensena
	inc a			;5bba
	cp 018h		;5bbb
	jr nz,rival_despues2		;5bbd   ; rival_despues2: Se salta el propio
	xor a			;5bbf
rival_despues2:		; Se salta el propio
	ld hl,0c724h		;5bc0   ; 0xC724 J1: piloto
	cp (hl)			;5bc3
	jr nz,rival_despues3		;5bc4   ; rival_despues3: Da la vuelta
	inc a			;5bc6
rival_despues3:		; Da la vuelta
	cp 018h		;5bc7
	jr nz,rival_despues4		;5bc9   ; rival_despues4: Lo pinta
	xor a			;5bcb
rival_despues4:		; Lo pinta
	ld (0c78ch),a		;5bcc   ; 0xC78C coche que se ensena
	call pinta_coche		;5bcf   ; pinta_coche: El dibujo del coche, su nombre y sus cuatro barras
	jr rival_bucle		;5bd2   ; rival_bucle: Arriba, abajo o boton
pinta_coche:		; El dibujo del coche, su nombre y sus cuatro barras
	ld a,(0c78ch)		;5bd4   ; 0xC78C coche que se ensena
	srl a		;5bd7
	ld de,00200h		;5bd9
	cp 006h		;5bdc   ; ¿seis?
	jr c,pinta_coche2		;5bde   ; pinta_coche2: Seis en cada pagina, a 24 lineas
	ld de,00300h		;5be0
	sub 006h		;5be3
pinta_coche2:		; Seis en cada pagina, a 24 lineas
	ld h,000h		;5be5   ; HL = A
	ld l,a			;5be7
	call por32_443D		;5be8   ; por32_443D
	ld b,h			;5beb
	ld c,l			;5bec
	add hl,hl			;5bed   ; x2
	add hl,bc			;5bee
	add hl,de			;5bef
	ld (0c763h),hl		;5bf0   ; 0xC763 copia: origen
	ld hl,00038h		;5bf3
	ld (0c765h),hl		;5bf6   ; 0xC765 copia: destino
	ld hl,00018h		;5bf9
	ld (0c76bh),hl		;5bfc   ; 0xC76B copia: tamano
	call copia_vdp		;5bff   ; copia_vdp: Copia un rectangulo de la VRAM
	ld a,(0c78ch)		;5c02   ; 0xC78C coche que se ensena
	srl a		;5c05
	ld h,000h		;5c07   ; HL = A
	ld l,a			;5c09
	add hl,hl			;5c0a   ; x2
	ld bc,0c061h		;5c0b
	add hl,bc			;5c0e
	ld a,(hl)			;5c0f   ; HL, de la tabla
	inc hl			;5c10
	ld h,(hl)			;5c11
	ld l,a			;5c12
	ld de,00b0ch		;5c13
	ld (0c730h),de		;5c16   ; 0xC730 cursor: columna
	call texto		;5c1a   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_borra: Quince espacios
;   0x5c1d..0x5c2d  (16 bytes)
DATA_t_borra:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 5c1d                 .

; ======================================================================
; CODIGO 0x5c2d..0x5c30  (3 bytes)
; ======================================================================


	call texto		;5c2d   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_col5C30: Blanco
;   0x5c30..0x5c37  (7 bytes)
DATA_t_col5C30:
	defb 005h,000h,002h,0ffh,000h,003h,000h	; 5c30

; ======================================================================
; CODIGO 0x5c37..0x5cad  (118 bytes)
; ======================================================================


	ld e,00ch		;5c37
	ld (0c730h),de		;5c39   ; 0xC730 cursor: columna
	ld b,00fh		;5c3d
	call texto_n		;5c3f   ; texto_n: B letras de HL, sin los ceros de delante
	inc d			;5c42
	inc d			;5c43
	ld (0c730h),de		;5c44   ; 0xC730 cursor: columna
	ld a,(hl)			;5c48
	call barra		;5c49   ; barra: Una barra de 40 puntos
	inc hl			;5c4c
	inc d			;5c4d
	inc d			;5c4e
	ld (0c730h),de		;5c4f   ; 0xC730 cursor: columna
	ld a,(hl)			;5c53
	call barra		;5c54   ; barra: Una barra de 40 puntos
	inc hl			;5c57
	inc d			;5c58
	inc d			;5c59
	ld (0c730h),de		;5c5a   ; 0xC730 cursor: columna
	ld a,(hl)			;5c5e
	call barra		;5c5f   ; barra: Una barra de 40 puntos
	inc hl			;5c62
	inc d			;5c63
	inc d			;5c64
	ld (0c730h),de		;5c65   ; 0xC730 cursor: columna
	ld a,(hl)			;5c69
	call barra		;5c6a   ; barra: Una barra de 40 puntos
	inc hl			;5c6d
	inc d			;5c6e
	inc d			;5c6f
	ld e,00fh		;5c70
	ld (0c730h),de		;5c72   ; 0xC730 cursor: columna
	ld a,(0cc16h)		;5c76   ; 0xCC16 1: ensena el piloto
	or a			;5c79
	jr z,pinta_coche_pal		;5c7a   ; pinta_coche_pal: La paleta del coche, con fundido
	ld hl,(0c78ch)		;5c7c   ; 0xC78C coche que se ensena
	ld h,000h		;5c7f
	add hl,hl			;5c81   ; x2
	ld b,h			;5c82
	ld c,l			;5c83
	add hl,hl			;5c84   ; x2
	add hl,bc			;5c85
	ld bc,(0c079h)		;5c86   ; 0xC079 los pilotos
	add hl,bc			;5c8a
	ld b,006h		;5c8b
	call texto_n		;5c8d   ; texto_n: B letras de HL, sin los ceros de delante
pinta_coche_pal:		; La paleta del coche, con fundido
	ld a,(0c78ch)		;5c90   ; 0xC78C coche que se ensena
	srl a		;5c93
	ld h,000h		;5c95   ; HL = A
	ld l,a			;5c97
	call por32		;5c98   ; por32: HL x 32
	ld de,05864h		;5c9b
	add hl,de			;5c9e
	call aparece		;5c9f   ; aparece: La paleta de HL, de negro a sus colores
	ret			;5ca2
rotulos_coche:		; Los rotulos de la izquierda
	ld de,00b06h		;5ca3
	ld (0c730h),de		;5ca6   ; 0xC730 cursor: columna
	call texto		;5caa   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_team: "TEAM"
;   0x5cad..0x5cb2  (5 bytes)
DATA_t_team:
	defb 054h,045h,041h,04dh,000h	; 5cad

; ======================================================================
; CODIGO 0x5cb2..0x5cbb  (9 bytes)
; ======================================================================


	inc d			;5cb2
	inc d			;5cb3
	ld (0c730h),de		;5cb4   ; 0xC730 cursor: columna
	call texto		;5cb8   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_speed2: "SPEED"
;   0x5cbb..0x5cc1  (6 bytes)
DATA_t_speed2:
	defb 053h,050h,045h,045h,044h,000h	; 5cbb

; ======================================================================
; CODIGO 0x5cc1..0x5cca  (9 bytes)
; ======================================================================


	inc d			;5cc1
	inc d			;5cc2
	ld (0c730h),de		;5cc3   ; 0xC730 cursor: columna
	call texto		;5cc7   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_gasc: "GAS.C"
;   0x5cca..0x5cd0  (6 bytes)
DATA_t_gasc:
	defb 047h,041h,053h,02eh,043h,000h	; 5cca

; ======================================================================
; CODIGO 0x5cd0..0x5cd9  (9 bytes)
; ======================================================================


	inc d			;5cd0
	inc d			;5cd1
	ld (0c730h),de		;5cd2   ; 0xC730 cursor: columna
	call texto		;5cd6   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_pitt: "PIT.T"
;   0x5cd9..0x5cdf  (6 bytes)
DATA_t_pitt:
	defb 050h,049h,054h,02eh,054h,000h	; 5cd9

; ======================================================================
; CODIGO 0x5cdf..0x5ce8  (9 bytes)
; ======================================================================


	inc d			;5cdf
	inc d			;5ce0
	ld (0c730h),de		;5ce1   ; 0xC730 cursor: columna
	call texto		;5ce5   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_bd: "B.D"
;   0x5ce8..0x5cec  (4 bytes)
DATA_t_bd:
	defb 042h,02eh,044h,000h	; 5ce8

; ======================================================================
; CODIGO 0x5cec..0x5cfb  (15 bytes)
; ======================================================================


	inc d			;5cec
	inc d			;5ced
	ld (0c730h),de		;5cee   ; 0xC730 cursor: columna
	ld a,(0cc16h)		;5cf2   ; 0xCC16 1: ensena el piloto
	or a			;5cf5
	jr z,$+17		;5cf6
	call texto		;5cf8   ; texto: El texto pegado a la llamada, hasta un 0. Los bytes 1 a 5 son ordenes

; ----------------------------------------------------------------------
; DATOS t_driver: "Piloto"
;   0x5cfb..0x5d07  (12 bytes)
DATA_t_driver:
	defb 003h,0c4h,0deh,0d7h,0b2h,0cah,0deh,0b0h,004h,0d2h,0b2h,000h	; 5cfb  ............

; ======================================================================
; CODIGO 0x5d07..0x5d91  (138 bytes)
; ======================================================================


rotulos_coche_fin:		; Vuelve
	ret			;5d07
barra:		; Una barra de 40 puntos: el valor partido por cuatro, y el numero entre parentesis
	push af			;5d08   ; guarda los registros
	push bc			;5d09
	push de			;5d0a
	push hl			;5d0b
	push hl			;5d0c
	ld hl,0c792h		;5d0d   ; 0xC792 barra
	ld b,02ah		;5d10
barra_arriba:		; El borde de arriba
	ld (hl),0ffh		;5d12
	inc hl			;5d14
	djnz barra_arriba		;5d15   ; barra_arriba: El borde de arriba
	ld b,006h		;5d17
barra_linea:		; Una linea vacia
	push bc			;5d19
	ld (hl),0ffh		;5d1a
	inc hl			;5d1c
	ld b,028h		;5d1d
barra_vacia:		; Los puntos
	ld (hl),011h		;5d1f
	inc hl			;5d21
	djnz barra_vacia		;5d22   ; barra_vacia: Los puntos
	ld (hl),0ffh		;5d24
	inc hl			;5d26
	pop bc			;5d27
	djnz barra_linea		;5d28   ; barra_linea: Una linea vacia
	ld b,02ah		;5d2a
barra_abajo:		; El borde de abajo
	ld (hl),0ffh		;5d2c
	inc hl			;5d2e
	djnz barra_abajo		;5d2f   ; barra_abajo: El borde de abajo
	srl a		;5d31
	srl a		;5d33
	or a			;5d35
	jr z,barra_sube		;5d36   ; barra_sube: La escribe en la pantalla
	ld hl,0c7bdh		;5d38
	ld c,006h		;5d3b
barra_llena:		; La parte llena
	push hl			;5d3d
	ld b,a			;5d3e
barra_llena2:		; Los puntos
	ld (hl),022h		;5d3f
	inc hl			;5d41
	djnz barra_llena2		;5d42   ; barra_llena2: Los puntos
	pop hl			;5d44
	ld de,0002ah		;5d45
	add hl,de			;5d48
	dec c			;5d49
	jr nz,barra_llena		;5d4a   ; barra_llena: La parte llena
barra_sube:		; La escribe en la pantalla
	ld hl,(0c730h)		;5d4c   ; 0xC730 cursor: columna
	call por32_443E		;5d4f   ; por32_443E
	ld de,0c792h		;5d52   ; 0xC792 barra
	ld c,008h		;5d55
barra_sube2:		; Una linea
	push bc			;5d57
	push hl			;5d58
	di			;5d59
	xor a			;5d5a
	call vram_escribe		;5d5b   ; vram_escribe: Prepara la escritura en A
	ld b,02ah		;5d5e
barra_sube3:		; 42 puntos dobles
	ld a,(de)			;5d60
	inc de			;5d61
	out (098h),a		;5d62   ; a la VRAM
	djnz barra_sube3		;5d64   ; barra_sube3: 42 puntos dobles
	ei			;5d66
	pop hl			;5d67
	ld bc,00080h		;5d68
	add hl,bc			;5d6b
	pop bc			;5d6c
	dec c			;5d6d
	jr nz,barra_sube2		;5d6e   ; barra_sube2: Una linea
	ld a,(0c730h)		;5d70   ; 0xC730 cursor: columna
	add a,00bh		;5d73
	ld (0c730h),a		;5d75   ; 0xC730 cursor: columna
	ld a,028h		;5d78   ; letra 0x28
	call letra		;5d7a   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	pop hl			;5d7d
	call numero3		;5d7e   ; numero3: Tres cifras
	ld hl,0c759h		;5d81   ; 0xC759 numero en letras
	ld b,003h		;5d84
	call texto_n		;5d86   ; texto_n: B letras de HL, sin los ceros de delante
	ld a,029h		;5d89   ; letra 0x29
	call letra		;5d8b   ; letra: Pinta la letra A en el cursor y avanza. Los dakuten retroceden una cas
	jp sale4		;5d8e   ; sale4: Recupera los cuatro registros y vuelve

; ----------------------------------------------------------------------
; DATOS p_rutas: Los sprites de la ruta de cada circuito en el mapa
;   0x5d91..0x5db1  (32 bytes)
DATA_p_rutas:
	defw 05db1h,05dbeh,05dc5h,05dcch,05dd6h,05de0h,05de7h,05deeh	; 5d91
	defw 05df8h,05dffh,05e06h,05e0dh,05e14h,05e1bh,05e22h,05e29h	; 5da1

; ----------------------------------------------------------------------
; DATOS rutas: Y, X y dibujo de cada sprite, hasta un 0
;   0x5db1..0x5e36  (133 bytes)
DATA_rutas:
	defb 070h,010h,000h	; 5db1
	defb 080h,010h,004h	; 5db4
	defb 090h,008h,008h	; 5db7
	defb 098h,0f8h,00ch	; 5dba
	defb 000h,060h,018h	; 5dbd
	defb 010h,070h,018h	; 5dc0
	defb 014h,000h,060h	; 5dc3
	defb 018h,018h,070h	; 5dc6
	defb 018h,01ch,000h	; 5dc9
	defb 058h,018h,020h	; 5dcc
	defb 050h,028h,024h	; 5dcf
	defb 050h,038h,028h	; 5dd2
	defb 000h,058h,018h	; 5dd5
	defb 02ch,058h,028h	; 5dd8
	defb 030h,058h,038h	; 5ddb
	defb 034h,000h,060h	; 5dde
	defb 028h,038h,060h	; 5de1
	defb 038h,03ch,000h	; 5de4
	defb 058h,038h,044h	; 5de7
	defb 058h,048h,048h	; 5dea
	defb 000h,050h,048h	; 5ded
	defb 04ch,040h,050h	; 5df0
	defb 050h,040h,060h	; 5df3
	defb 054h,000h,050h	; 5df6
	defb 050h,058h,050h	; 5df9
	defb 060h,05ch,000h	; 5dfc
	defb 050h,050h,060h	; 5dff
	defb 050h,060h,064h	; 5e02
	defb 000h,040h,060h	; 5e05
	defb 068h,050h,060h	; 5e08
	defb 06ch,000h,048h	; 5e0b
	defb 068h,070h,038h	; 5e0e
	defb 068h,074h,000h	; 5e11
	defb 038h,070h,078h	; 5e14
	defb 048h,070h,07ch	; 5e17
	defb 000h,038h,060h	; 5e1a
	defb 080h,028h,068h	; 5e1d
	defb 084h,000h,030h	; 5e20
	defb 070h,088h,020h	; 5e23
	defb 070h,08ch,000h	; 5e26
	defb 018h,068h,090h	; 5e29
	defb 010h,078h,094h	; 5e2c
	defb 010h,088h,098h	; 5e2f
	defb 010h,098h,09ch	; 5e32
	defb 000h	; 5e35

; ----------------------------------------------------------------------
; DATOS logotipo: El logotipo del titulo, comprimido: a la VRAM 0900
;   0x5e36..0x692a  (2804 bytes)
DATA_logotipo:
	defb 0f2h,00ah,000h,000h,01ah,022h,022h,011h,000h,000h,005h,002h,022h,022h,002h,023h	; 5e36  .....""....."".#
	defb 034h,04fh,0ffh,044h,0ffh,044h,044h,003h,0ffh,0f4h,000h,000h,002h,077h,077h,004h	; 5e46  4O.D.DD......ww.
	defb 000h,000h,002h,077h,077h,003h,070h,000h,000h,009h,007h,077h,077h,004h,000h,000h	; 5e56  ...ww.p....ww...
	defb 008h,077h,077h,008h,007h,077h,077h,007h,070h,000h,000h,029h,02fh,0ffh,0ffh,00fh	; 5e66  .ww..ww.p..)/...
	defb 0f2h,000h,000h,005h,02fh,0ffh,0ffh,002h,0f3h,034h,04fh,0ffh,044h,044h,002h,0ffh	; 5e76  ..../....4O.DD..
	defb 0f4h,044h,0ffh,0f0h,000h,000h,002h,073h,033h,033h,002h,037h,000h,007h,033h,033h	; 5e86  .D.....s33.7..33
	defb 003h,070h,000h,000h,009h,007h,033h,033h,003h,037h,000h,000h,008h,073h,033h,033h	; 5e96  .p....33.7...s33
	defb 006h,070h,073h,033h,033h,007h,070h,000h,000h,028h,002h,0f3h,033h,033h,00eh,03fh	; 5ea6  .ps33.p..(..33.?
	defb 020h,000h,000h,004h,002h,0f3h,033h,033h,003h,034h,044h,0ffh,0f4h,044h,0ffh,0f4h	; 5eb6   .....33.4D..D..
	defb 044h,044h,002h,007h,077h,077h,002h,073h,022h,022h,002h,037h,077h,073h,022h,022h	; 5ec6  DD..ww.s"".7ws""
	defb 002h,023h,077h,077h,002h,000h,000h,008h,073h,022h,022h,002h,023h,070h,000h,000h	; 5ed6  .#ww....s"".#p..
	defb 007h,007h,032h,022h,022h,005h,037h,007h,032h,022h,022h,006h,037h,000h,000h,029h	; 5ee6  ..2"".7.2"".7..)
	defb 002h,0f3h,077h,077h,00eh,03fh,020h,000h,000h,004h,02fh,037h,077h,077h,002h,03fh	; 5ef6  ..ww.? .../7ww.?
	defb 033h,0ffh,044h,04fh,0ffh,044h,0ffh,04fh,0f0h,073h,033h,033h,003h,022h,022h,002h	; 5f06  3.DO.D.O.s33."".
	defb 033h,033h,002h,032h,022h,022h,002h,033h,033h,002h,070h,000h,000h,007h,007h,032h	; 5f16  33.2"".33.p....2
	defb 022h,022h,002h,037h,000h,000h,008h,007h,033h,033h,006h,037h,007h,032h,022h,022h	; 5f26  "".7....33.7.2""
	defb 005h,023h,070h,000h,000h,029h,02fh,037h,077h,077h,00dh,073h,0f2h,000h,000h,004h	; 5f36  .#p..)/7ww.s....
	defb 002h,0f3h,077h,077h,002h,073h,0f2h,033h,0ffh,044h,04fh,0ffh,044h,044h,002h,0ffh	; 5f46  ..ww.s.3.DO.DD..
	defb 007h,032h,022h,022h,00bh,023h,070h,000h,000h,007h,073h,022h,022h,003h,037h,000h	; 5f56  .2"".#p...s"".7.
	defb 000h,008h,077h,077h,007h,070h,073h,022h,022h,006h,023h,070h,000h,000h,029h,02fh	; 5f66  ..ww.ps"".#p..)/
	defb 037h,077h,077h,00dh,073h,0f2h,000h,000h,003h,002h,02fh,037h,077h,077h,002h,073h	; 5f76  7ww.s...../7ww.s
	defb 0f2h,033h,04fh,0f4h,044h,0ffh,0f4h,044h,0ffh,007h,032h,022h,022h,00bh,037h,000h	; 5f86  .3O.D..D..2"".7.
	defb 077h,077h,007h,073h,022h,022h,002h,023h,077h,077h,006h,000h,000h,00bh,073h,022h	; 5f96  ww.s"".#ww....s"
	defb 022h,006h,037h,000h,000h,029h,002h,0f3h,077h,077h,00eh,03fh,020h,000h,000h,002h	; 5fa6  ".7..)..ww.? ...
	defb 002h,02fh,0f3h,077h,077h,003h,03fh,020h,003h,034h,04fh,0ffh,044h,04fh,0ffh,040h	; 5fb6  ./.ww.? .4O.DO.@
	defb 073h,022h,022h,00ch,037h,000h,073h,033h,033h,006h,032h,022h,022h,002h,033h,033h	; 5fc6  s"".7.s33.2"".33
	defb 006h,037h,007h,077h,077h,009h,007h,033h,033h,005h,022h,022h,002h,037h,000h,000h	; 5fd6  .7.ww..33."".7..
	defb 029h,002h,0f3h,077h,077h,00eh,03fh,020h,000h,002h,02fh,0f3h,037h,077h,077h,003h	; 5fe6  )..ww.? ../.7ww.
	defb 03fh,020h,003h,034h,04fh,0ffh,044h,04fh,0ffh,040h,073h,033h,033h,005h,022h,022h	; 5ff6  ? .4O.DO.@s33.""
	defb 002h,023h,033h,033h,004h,070h,007h,032h,022h,022h,00eh,023h,070h,073h,033h,033h	; 6006  .#33.p.2"".#ps33
	defb 008h,070h,077h,077h,005h,032h,022h,023h,070h,000h,000h,029h,02fh,033h,037h,077h	; 6016  .pww.2"#p..)/37w
	defb 077h,005h,033h,033h,004h,037h,077h,077h,002h,073h,0f2h,002h,022h,02fh,0f3h,037h	; 6026  w.33.7ww.s.."/.7
	defb 077h,077h,003h,073h,0f2h,000h,003h,03fh,0f4h,044h,0ffh,044h,0ffh,007h,077h,077h	; 6036  ww.s...?.D.D..ww
	defb 005h,032h,022h,022h,002h,037h,077h,077h,004h,000h,007h,032h,022h,022h,00eh,023h	; 6046  .2"".7ww...2"".#
	defb 070h,073h,022h,022h,007h,023h,070h,000h,000h,004h,007h,032h,022h,037h,000h,000h	; 6056  ps"".#p....2"7..
	defb 02ah,02fh,0ffh,0f3h,077h,077h,004h,033h,0ffh,0ffh,004h,0f3h,077h,077h,002h,03fh	; 6066  */..ww.3....ww.?
	defb 020h,02fh,0ffh,0f3h,037h,077h,077h,004h,03fh,020h,000h,000h,002h,033h,0ffh,044h	; 6076   /..7ww.? ...3.D
	defb 04fh,0ffh,044h,000h,077h,077h,004h,073h,022h,022h,002h,023h,077h,077h,004h,070h	; 6086  O.D.ww.s"".#ww.p
	defb 000h,073h,022h,022h,00fh,037h,007h,032h,022h,022h,007h,037h,000h,000h,005h,073h	; 6096  .s"".7.2"".7...s
	defb 022h,022h,002h,037h,000h,000h,029h,002h,022h,022h,002h,0f3h,077h,077h,003h,073h	; 60a6  "".7..).""..ww.s
	defb 0ffh,022h,022h,003h,02fh,0f3h,077h,077h,002h,03fh,020h,02fh,033h,037h,077h,077h	; 60b6  .""./.ww.? /37ww
	defb 005h,03fh,020h,000h,000h,002h,033h,0ffh,044h,04fh,0ffh,044h,007h,033h,033h,004h	; 60c6  .? ...3.DO.D.33.
	defb 032h,022h,022h,002h,033h,033h,005h,070h,000h,073h,022h,022h,00fh,037h,007h,032h	; 60d6  2"".33.p.s"".7.2
	defb 022h,022h,007h,037h,000h,000h,005h,073h,022h,023h,070h,000h,000h,02bh,002h,0f3h	; 60e6  "".7...s"#p..+..
	defb 077h,077h,003h,03fh,022h,000h,000h,003h,002h,0f3h,077h,073h,0f2h,002h,0f3h,077h	; 60f6  ww.?".....ws...w
	defb 077h,006h,073h,0f2h,000h,000h,003h,033h,044h,000h,004h,044h,044h,002h,007h,032h	; 6106  w.s....3D..DD..2
	defb 022h,022h,00ah,037h,000h,007h,032h,022h,022h,002h,033h,033h,003h,032h,022h,022h	; 6116  "".7..2"".33.2""
	defb 003h,033h,033h,003h,032h,022h,023h,070h,073h,033h,033h,008h,070h,000h,000h,004h	; 6126  .33.2"#ps33.p...
	defb 007h,032h,022h,023h,070h,000h,000h,02bh,02fh,037h,077h,077h,003h,03fh,020h,000h	; 6136  .2"#p..+/7ww.? .
	defb 000h,003h,02fh,037h,077h,073h,0f2h,002h,0f3h,077h,077h,006h,073h,0f2h,000h,000h	; 6146  ../7ws...ww.s...
	defb 003h,003h,030h,000h,000h,004h,073h,022h,022h,00ah,023h,070h,000h,073h,022h,022h	; 6156  ..0...s"".#p.s""
	defb 002h,023h,077h,077h,002h,073h,022h,022h,003h,023h,077h,077h,002h,073h,022h,022h	; 6166  .#ww.s"".#ww.s""
	defb 002h,037h,007h,077h,077h,009h,000h,000h,005h,073h,022h,022h,002h,037h,000h,000h	; 6176  .7.ww....s"".7..
	defb 02ch,02fh,037h,077h,077h,002h,073h,0f2h,000h,000h,004h,02fh,033h,033h,002h,03fh	; 6186  ,/7ww.s..../33.?
	defb 020h,02fh,033h,033h,003h,037h,077h,077h,003h,03fh,020h,000h,000h,003h,003h,030h	; 6196   /33.7ww.? ....0
	defb 000h,000h,004h,073h,022h,022h,002h,023h,033h,033h,004h,022h,022h,003h,023h,070h	; 61a6  ...s"".#33."".#p
	defb 000h,073h,022h,022h,002h,037h,000h,000h,002h,073h,022h,022h,003h,037h,000h,000h	; 61b6  .s"".7...s"".7..
	defb 002h,073h,022h,022h,002h,037h,000h,000h,00ah,007h,077h,077h,004h,073h,022h,023h	; 61c6  .s"".7....ww.s"#
	defb 070h,000h,000h,02bh,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,003h,002h,0ffh	; 61d6  p..+..ww.? .....
	defb 0ffh,004h,020h,02fh,0ffh,0ffh,003h,037h,077h,077h,002h,073h,0f2h,000h,000h,009h	; 61e6  .. /...7ww.s....
	defb 007h,032h,022h,022h,002h,037h,077h,077h,003h,073h,022h,022h,003h,037h,000h,007h	; 61f6  .2"".7ww.s"".7..
	defb 032h,022h,022h,002h,037h,000h,007h,032h,022h,022h,003h,037h,000h,007h,032h,022h	; 6206  2"".7..2"".7..2"
	defb 023h,070h,000h,007h,077h,077h,006h,070h,000h,073h,033h,033h,004h,032h,022h,023h	; 6216  #p..ww.p.s33.2"#
	defb 070h,000h,000h,02bh,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,003h,002h,022h	; 6226  p..+..ww.? ...."
	defb 022h,004h,002h,022h,022h,003h,0ffh,037h,077h,077h,002h,073h,0f2h,000h,000h,002h	; 6236  "..""..7ww.s....
	defb 007h,077h,077h,006h,007h,032h,022h,022h,002h,033h,033h,004h,032h,022h,022h,003h	; 6246  .ww..2"".33.2"".
	defb 037h,000h,007h,032h,022h,023h,070h,000h,073h,022h,022h,003h,023h,070h,000h,073h	; 6256  7..2"#p.s"".#p.s
	defb 022h,022h,002h,023h,070h,000h,073h,033h,033h,005h,037h,000h,007h,032h,022h,022h	; 6266  "".#p.s33.7..2""
	defb 006h,037h,000h,000h,02ch,02fh,037h,077h,077h,002h,073h,0f2h,000h,000h,00ch,002h	; 6276  .7..,/7ww.s.....
	defb 0f3h,077h,077h,003h,03fh,020h,000h,000h,002h,073h,033h,033h,005h,070h,073h,022h	; 6286  .ww.? ...s33.ps"
	defb 022h,00ah,023h,070h,000h,073h,022h,022h,002h,023h,070h,000h,073h,022h,022h,003h	; 6296  ".#p.s"".#p.s"".
	defb 023h,070h,000h,073h,022h,022h,002h,037h,000h,000h,002h,073h,022h,022h,005h,037h	; 62a6  #p.s"".7...s"".7
	defb 000h,007h,032h,022h,022h,006h,037h,000h,000h,02bh,002h,0f3h,077h,077h,003h,073h	; 62b6  ..2"".7..+..ww.s
	defb 0f2h,022h,022h,003h,000h,000h,009h,02fh,0f3h,077h,077h,003h,03fh,020h,000h,000h	; 62c6  .""..../.ww.? ..
	defb 002h,073h,022h,022h,004h,037h,007h,032h,022h,022h,00ah,037h,000h,007h,032h,022h	; 62d6  .s"".7.2"".7..2"
	defb 022h,002h,037h,000h,007h,032h,022h,022h,003h,037h,000h,007h,032h,022h,023h,070h	; 62e6  ".7..2"".7..2"#p
	defb 000h,007h,033h,033h,006h,070h,000h,073h,022h,022h,006h,023h,070h,000h,000h,02bh	; 62f6  ..33.p.s"".#p..+
	defb 002h,0f3h,077h,077h,003h,03fh,0ffh,0ffh,003h,0f2h,000h,000h,009h,02fh,037h,077h	; 6306  ..ww.?......./7w
	defb 077h,002h,073h,0f2h,000h,000h,002h,007h,032h,022h,022h,004h,037h,007h,032h,022h	; 6316  w.s.....2"".7.2"
	defb 022h,00ah,037h,000h,007h,032h,022h,023h,070h,000h,073h,022h,022h,003h,023h,070h	; 6326  ".7..2"#p.s"".#p
	defb 000h,073h,022h,022h,002h,023h,070h,000h,077h,077h,007h,000h,007h,032h,022h,022h	; 6336  .s"".#p.ww...2""
	defb 006h,037h,000h,000h,02ch,02fh,037h,077h,077h,003h,033h,033h,003h,03fh,020h,000h	; 6346  .7..,/7ww.33.? .
	defb 000h,008h,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,002h,073h,022h,022h,004h	; 6356  ....ww.? ...s"".
	defb 023h,070h,073h,022h,022h,002h,023h,033h,033h,004h,022h,022h,003h,023h,070h,000h	; 6366  #ps"".#33."".#p.
	defb 073h,022h,022h,002h,023h,070h,000h,073h,022h,022h,003h,023h,070h,000h,073h,022h	; 6376  s"".#p.s"".#p.s"
	defb 022h,002h,037h,000h,000h,00ah,007h,032h,022h,022h,006h,037h,000h,000h,02ch,02fh	; 6386  ".7....2"".7..,/
	defb 037h,077h,077h,006h,03fh,020h,000h,000h,008h,002h,0f3h,077h,077h,003h,03fh,020h	; 6396  7ww.? .....ww.?
	defb 000h,000h,002h,073h,022h,022h,004h,023h,070h,073h,022h,022h,002h,037h,077h,077h	; 63a6  ...s"".#ps"".7ww
	defb 003h,073h,022h,022h,003h,023h,070h,000h,073h,022h,022h,002h,037h,077h,077h,002h	; 63b6  .s"".#p.s"".7ww.
	defb 032h,022h,022h,003h,037h,077h,077h,002h,032h,022h,022h,002h,037h,000h,007h,077h	; 63c6  2"".7ww.2"".7..w
	defb 077h,006h,070h,000h,073h,022h,022h,002h,033h,033h,005h,070h,000h,000h,02bh,002h	; 63d6  w.p.s"".33.p..+.
	defb 0f3h,077h,077h,006h,073h,0f2h,000h,000h,009h,02fh,037h,077h,077h,002h,073h,0f2h	; 63e6  .ww.s..../7ww.s.
	defb 000h,000h,002h,007h,033h,033h,002h,032h,022h,022h,002h,037h,007h,032h,022h,022h	; 63f6  ....33.2"".7.2""
	defb 002h,033h,033h,004h,032h,022h,022h,003h,037h,000h,007h,032h,022h,023h,033h,033h	; 6406  .33.2"".7..2"#33
	defb 003h,022h,022h,003h,023h,033h,033h,003h,022h,022h,002h,023h,070h,000h,007h,033h	; 6416  ."".#33."".#p..3
	defb 033h,006h,070h,000h,073h,022h,022h,002h,037h,077h,077h,004h,070h,000h,000h,02bh	; 6426  3.p.s"".7ww.p..+
	defb 02fh,037h,077h,077h,006h,073h,0f2h,000h,000h,009h,02fh,037h,077h,077h,002h,073h	; 6436  /7ww.s..../7ww.s
	defb 0f2h,000h,000h,002h,007h,077h,077h,002h,032h,022h,023h,070h,073h,022h,022h,00ah	; 6446  .....ww.2"#ps"".
	defb 023h,070h,000h,073h,022h,022h,00fh,037h,000h,000h,002h,073h,022h,022h,005h,037h	; 6456  #p.s"".7...s"".7
	defb 000h,007h,032h,022h,023h,077h,000h,000h,030h,02fh,037h,077h,077h,003h,073h,033h	; 6466  ..2"#w..0/7ww.s3
	defb 033h,002h,03fh,020h,000h,000h,008h,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h	; 6476  3.? .....ww.? ..
	defb 004h,073h,022h,022h,002h,023h,070h,073h,022h,022h,00ah,023h,070h,000h,073h,022h	; 6486  .s"".#ps"".#p.s"
	defb 022h,00fh,037h,000h,007h,033h,033h,006h,070h,000h,073h,022h,022h,002h,037h,070h	; 6496  ".7..33.p.s"".7p
	defb 000h,000h,02fh,002h,0f3h,077h,077h,004h,03fh,0ffh,0ffh,003h,020h,000h,000h,008h	; 64a6  ../..ww.?... ...
	defb 02fh,037h,077h,077h,002h,073h,0f2h,000h,000h,004h,007h,032h,022h,022h,002h,037h	; 64b6  /7ww.s.....2"".7
	defb 007h,032h,022h,022h,00ah,037h,000h,007h,032h,022h,022h,00eh,023h,070h,000h,007h	; 64c6  .2"".7..2"".#p..
	defb 077h,077h,006h,070h,000h,073h,022h,022h,002h,037h,000h,000h,030h,002h,0f3h,077h	; 64d6  ww.p.s"".7..0..w
	defb 077h,003h,073h,0f2h,022h,022h,003h,000h,000h,009h,02fh,037h,077h,077h,002h,073h	; 64e6  w.s.""..../7ww.s
	defb 0f2h,000h,000h,004h,007h,032h,022h,022h,002h,037h,007h,032h,022h,022h,002h,033h	; 64f6  .....2"".7.2"".3
	defb 033h,004h,032h,022h,022h,003h,037h,000h,007h,032h,022h,022h,00eh,023h,070h,000h	; 6506  3.2"".7..2"".#p.
	defb 000h,009h,007h,032h,022h,023h,077h,000h,000h,030h,02fh,037h,077h,077h,003h,03fh	; 6516  ...2"#w..0/7ww.?
	defb 020h,000h,000h,00bh,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,004h,073h,022h	; 6526   .....ww.? ...s"
	defb 022h,002h,023h,070h,073h,022h,022h,002h,023h,077h,077h,004h,032h,022h,022h,002h	; 6536  ".#ps"".#ww.2"".
	defb 023h,070h,000h,073h,022h,022h,00fh,037h,000h,000h,002h,077h,077h,007h,000h,007h	; 6546  #p.s"".7...ww...
	defb 032h,022h,023h,077h,077h,005h,000h,000h,02bh,002h,0f3h,077h,077h,003h,073h,0f2h	; 6556  2"#ww...+..ww.s.
	defb 000h,000h,00ch,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,004h,073h,022h,022h	; 6566  .....ww.? ...s""
	defb 002h,037h,007h,032h,022h,022h,002h,023h,033h,033h,004h,022h,022h,003h,037h,000h	; 6576  .7.2"".#33."".7.
	defb 007h,032h,022h,022h,002h,033h,033h,004h,022h,022h,002h,023h,033h,033h,003h,022h	; 6586  .2"".33."".#33."
	defb 022h,002h,023h,070h,000h,007h,033h,033h,006h,070h,000h,073h,022h,022h,002h,037h	; 6596  ".#p..33.p.s"".7
	defb 077h,033h,033h,003h,037h,000h,000h,02bh,002h,0f3h,077h,077h,003h,073h,0f2h,000h	; 65a6  w33.7..+..ww.s..
	defb 000h,00ch,02fh,037h,077h,077h,002h,073h,0f2h,000h,000h,004h,007h,032h,022h,022h	; 65b6  ../7ww.s.....2""
	defb 002h,037h,007h,032h,022h,022h,00ah,037h,000h,007h,033h,033h,003h,077h,077h,003h	; 65c6  .7.2"".7..33.ww.
	defb 032h,022h,022h,002h,037h,077h,077h,002h,073h,033h,033h,003h,070h,000h,073h,022h	; 65d6  2"".7ww.s33.p.s"
	defb 022h,005h,037h,000h,007h,032h,022h,023h,077h,073h,022h,022h,002h,023h,070h,000h	; 65e6  ".7..2"#ws"".#p.
	defb 000h,02bh,02fh,037h,077h,077h,003h,03fh,020h,000h,000h,00bh,002h,0f3h,077h,077h	; 65f6  .+/7ww.? .....ww
	defb 003h,03fh,020h,000h,000h,004h,073h,022h,022h,002h,023h,070h,073h,022h,022h,00ah	; 6606  .? ...s"".#ps"".
	defb 023h,070h,000h,077h,077h,004h,000h,000h,002h,007h,032h,022h,023h,070h,000h,000h	; 6616  #p.ww.....2"#p..
	defb 002h,077h,077h,004h,000h,000h,002h,073h,022h,022h,005h,037h,000h,007h,032h,022h	; 6626  .ww....s"".7..2"
	defb 023h,077h,032h,022h,022h,002h,037h,000h,000h,02ch,02fh,037h,077h,077h,003h,03fh	; 6636  #w2"".7..,/7ww.?
	defb 020h,000h,000h,00bh,002h,0f3h,077h,077h,003h,03fh,020h,000h,000h,004h,073h,022h	; 6646   .....ww.? ...s"
	defb 022h,002h,037h,007h,032h,022h,022h,00ah,023h,070h,000h,000h,007h,073h,022h,022h	; 6656  ".7.2"".#p...s""
	defb 002h,023h,070h,000h,000h,007h,007h,032h,022h,022h,004h,023h,070h,000h,073h,022h	; 6666  .#p....2"".#p.s"
	defb 022h,002h,037h,077h,032h,022h,022h,002h,037h,000h,000h,02bh,002h,0f3h,077h,077h	; 6676  ".7w2"".7..+..ww
	defb 003h,073h,0f2h,000h,000h,00ch,02fh,037h,077h,077h,002h,073h,0f2h,000h,000h,004h	; 6686  .s..../7ww.s....
	defb 007h,032h,022h,022h,002h,037h,007h,033h,033h,00bh,037h,000h,000h,008h,073h,022h	; 6696  .2"".7.33.7...s"
	defb 022h,002h,037h,000h,000h,008h,007h,032h,022h,033h,033h,002h,022h,023h,070h,000h	; 66a6  ".7....2"33."#p.
	defb 073h,022h,022h,002h,037h,073h,022h,022h,002h,023h,070h,000h,000h,02bh,02fh,037h	; 66b6  s"".7s"".#p..+/7
	defb 077h,077h,003h,03fh,020h,000h,000h,00bh,002h,0ffh,037h,077h,077h,002h,073h,0f2h	; 66c6  ww.? .....7ww.s.
	defb 000h,000h,003h,007h,073h,022h,022h,002h,023h,070h,077h,077h,00dh,000h,000h,007h	; 66d6  ....s"".#pww....
	defb 007h,032h,022h,022h,002h,037h,000h,000h,008h,073h,022h,023h,077h,032h,022h,037h	; 66e6  .2"".7...s"#w2"7
	defb 000h,007h,032h,022h,023h,077h,073h,022h,022h,002h,023h,070h,000h,000h,02bh,02fh	; 66f6  ..2"#ws"".#p..+/
	defb 037h,077h,077h,003h,03fh,020h,000h,000h,00bh,002h,0f3h,077h,077h,003h,03fh,020h	; 6706  7ww.? .....ww.?
	defb 000h,000h,002h,007h,073h,032h,022h,022h,002h,023h,077h,000h,000h,014h,073h,022h	; 6716  ....s2"".#w...s"
	defb 022h,002h,023h,070h,000h,000h,007h,007h,032h,022h,023h,077h,032h,023h,070h,000h	; 6726  ".#p....2"#w2#p.
	defb 073h,022h,022h,002h,037h,077h,032h,022h,022h,002h,037h,000h,000h,02bh,022h,0f3h	; 6736  s"".7w2"".7..+".
	defb 077h,077h,003h,073h,0f2h,000h,000h,00bh,002h,02fh,037h,077h,077h,003h,03fh,020h	; 6746  ww.s...../7ww.?
	defb 000h,000h,002h,007h,032h,022h,022h,004h,037h,077h,077h,00eh,070h,000h,000h,005h	; 6756  ....2"".7ww.p...
	defb 073h,022h,022h,002h,037h,000h,000h,008h,007h,032h,022h,037h,073h,022h,023h,070h	; 6766  s"".7....2"7s"#p
	defb 000h,073h,022h,022h,002h,033h,033h,002h,022h,022h,002h,023h,070h,000h,000h,028h	; 6776  .s"".33."".#p..(
	defb 002h,022h,022h,002h,0ffh,037h,077h,077h,003h,073h,0f2h,022h,020h,000h,000h,006h	; 6786  .""..7ww.s." ...
	defb 002h,022h,022h,002h,02fh,0f3h,077h,077h,004h,03fh,0f2h,022h,020h,077h,032h,022h	; 6796  .""./.ww.?." w2"
	defb 022h,004h,023h,033h,033h,00dh,037h,000h,000h,005h,007h,032h,022h,022h,002h,037h	; 67a6  ".#33.7....2"".7
	defb 000h,000h,008h,073h,022h,022h,002h,037h,073h,022h,037h,000h,007h,032h,022h,022h	; 67b6  ...s"".7s"7..2""
	defb 006h,023h,070h,000h,000h,028h,002h,0ffh,0ffh,002h,033h,077h,077h,004h,073h,0ffh	; 67c6  .#p..(....3ww.s.
	defb 0ffh,002h,020h,000h,000h,006h,002h,0ffh,0ffh,002h,0f3h,037h,077h,077h,004h,073h	; 67d6  .. ........7ww.s
	defb 0ffh,0ffh,002h,020h,073h,022h,022h,012h,023h,070h,000h,000h,005h,007h,032h,022h	; 67e6  ... s"".#p....2"
	defb 023h,070h,000h,000h,008h,073h,022h,023h,033h,032h,022h,037h,000h,007h,032h,022h	; 67f6  #p...s"#32"7..2"
	defb 022h,006h,037h,000h,000h,029h,02fh,033h,033h,002h,077h,077h,006h,033h,0f2h,000h	; 6806  ".7..)/33.ww.3..
	defb 000h,007h,02fh,0f3h,033h,037h,077h,077h,006h,033h,032h,000h,073h,022h,023h,032h	; 6816  ../.37ww.32.s"#2
	defb 022h,022h,00fh,023h,070h,000h,000h,005h,073h,022h,022h,002h,023h,070h,000h,000h	; 6826  "".#p...s"".#p..
	defb 007h,007h,032h,022h,022h,004h,023h,070h,000h,073h,022h,022h,007h,037h,000h,000h	; 6836  ..2"".#p.s"".7..
	defb 028h,002h,0f3h,077h,077h,008h,073h,0f2h,000h,000h,007h,02fh,037h,077h,077h,008h	; 6846  (..ww.s..../7ww.
	defb 073h,0f2h,000h,073h,023h,037h,073h,022h,022h,00fh,037h,000h,000h,005h,007h,032h	; 6856  s..s#7s"".7....2
	defb 022h,022h,002h,037h,000h,000h,008h,073h,022h,022h,005h,037h,000h,007h,032h,022h	; 6866  "".7...s"".7..2"
	defb 022h,006h,023h,070h,000h,000h,028h,002h,0f3h,077h,077h,008h,03fh,020h,000h,000h	; 6876  ".#p..(..ww.? ..
	defb 006h,002h,0ffh,037h,077h,077h,008h,03fh,020h,007h,032h,037h,070h,073h,022h,022h	; 6886  ...7ww.? .27ps""
	defb 00fh,037h,000h,000h,005h,007h,032h,022h,023h,070h,000h,000h,008h,073h,022h,022h	; 6896  .7....2"#p...s""
	defb 005h,037h,000h,007h,032h,022h,022h,005h,023h,037h,000h,000h,029h,02fh,033h,033h	; 68a6  .7..2"".#7..)/33
	defb 009h,03fh,020h,000h,000h,006h,002h,0f3h,033h,033h,009h,03fh,020h,007h,033h,070h	; 68b6  .? .....33.? .3p
	defb 000h,077h,033h,033h,00fh,070h,000h,000h,005h,073h,033h,033h,003h,070h,000h,000h	; 68c6  .w33.p...s33.p..
	defb 007h,007h,033h,033h,006h,070h,000h,007h,073h,033h,033h,005h,037h,070h,000h,000h	; 68d6  ..33.p..s33.7p..
	defb 029h,02fh,0ffh,0ffh,009h,0f2h,000h,000h,007h,02fh,0ffh,0ffh,00ah,0f2h,000h,007h	; 68e6  )/......./......
	defb 037h,000h,000h,002h,077h,077h,010h,070h,000h,000h,004h,007h,077h,077h,004h,000h	; 68f6  7...ww.p....ww..
	defb 000h,008h,007h,077h,077h,006h,070h,000h,000h,002h,077h,077h,006h,070h,000h,000h	; 6906  ...ww.p...ww.p..
	defb 02ah,022h,022h,00bh,000h,000h,007h,022h,022h,00ch,000h,007h,070h,000h,000h,07eh	; 6916  *""....""...p..~
	defb 007h,000h,000h,052h	; 6926

; ----------------------------------------------------------------------
; DATOS ruta_sprites: 40 sprites de 16 x 16 con los trozos de las rutas
;   0x692a..0x6e2a  (1280 bytes)
DATA_ruta_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,040h,020h,020h,0c0h,000h	; 692a  ...........................@  ..
	defb 004h,008h,008h,008h,008h,010h,010h,010h,020h,020h,020h,040h,040h,040h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 694a  ........   @@@..................
	defb 000h,001h,002h,004h,008h,008h,030h,040h,040h,080h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 696a  ......0@@.......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 698a  ................................
	defb 000h,000h,00ch,004h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,040h,020h,010h,010h,010h,010h,020h,040h	; 69aa  .......................@@ .... @
	defb 000h,000h,001h,001h,021h,05ah,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69ca  ....!Z..........@...............
	defb 000h,000h,008h,030h,0c0h,080h,040h,020h,020h,020h,010h,008h,008h,010h,020h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69ea  ...0..@   .... @................
	defb 020h,020h,020h,020h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a0a       @..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,008h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a2a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,004h,018h,020h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a4a  .......... .....................
	defb 000h,000h,000h,000h,000h,000h,0c0h,030h,00ch,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,020h,000h,000h,000h	; 6a6a  .......0...................@ ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0f8h,000h,000h,000h,000h,000h,000h,000h	; 6a8a  ................................
	defb 000h,000h,000h,000h,000h,000h,03fh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aaa  ......?.........................
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aca  ..................... ..........
	defb 000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aea  ................................
	defb 000h,0e0h,09eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b0a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,040h,040h,080h,000h,000h,000h,000h,000h,000h	; 6b2a  .....................  @@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,023h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b4a  .....................#..........
	defb 000h,000h,000h,000h,001h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b6a  ................................
	defb 000h,000h,001h,002h,002h,002h,001h,000h,000h,000h,003h,004h,008h,030h,000h,000h,040h,080h,000h,000h,000h,000h,000h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 6b8a  .............0..@...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,0f8h,000h,000h,000h	; 6baa  ...............0................
	defb 000h,000h,000h,000h,000h,002h,004h,008h,010h,020h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bca  ......... ......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,006h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,006h,018h,020h,0c0h,000h,000h,000h,000h,000h,000h	; 6bea  ........................ .......
	defb 000h,000h,000h,000h,000h,0f0h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c0a  .......................8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c1h,03eh,000h	; 6c2a  ..............................>.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,01eh,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,0e0h,000h,000h,000h,000h,000h,000h,000h	; 6c4a  ...........`....................
	defb 000h,000h,000h,000h,001h,002h,004h,008h,010h,008h,004h,004h,002h,002h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c6a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,040h,040h,020h,010h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c8a  ..................@@ ...........
	defb 000h,000h,000h,000h,000h,000h,001h,001h,002h,002h,004h,004h,004h,004h,004h,000h,010h,020h,020h,040h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6caa  .................  @@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,008h,008h,010h,010h,010h,010h,010h	; 6cca  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,002h,002h,001h,001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cea  ................................
	defb 001h,001h,001h,002h,004h,004h,004h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d0a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,002h,004h,008h,008h,010h,020h,0c0h,000h,000h,000h,000h	; 6d2a  .......................... .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,010h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,040h,080h	; 6d4a  ....................          @.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,040h,020h,010h,010h,010h,010h,010h,010h,020h,020h,040h,040h,040h,080h,080h,000h	; 6d6a  ................@ ......  @@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,004h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 6d8a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,040h,040h,020h,018h,004h,002h,000h,000h,000h,000h,000h,000h,000h	; 6daa  ..................?@@ ..........
	defb 000h,000h,000h,000h,000h,003h,004h,004h,002h,004h,038h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,060h,010h,00ch,003h,000h,000h,000h,000h,000h,000h	; 6dca  ..........8...........`.........
	defb 000h,000h,000h,000h,000h,000h,001h,002h,004h,018h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dea  ................................
	defb 000h,000h,000h,002h,01ch,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e0a  ................................

; ----------------------------------------------------------------------
; DATOS mapa_japon: El mapa, comprimido: a la pagina 2
;   0x6e2a..0x8000  (4566 bytes)
DATA_mapa_japon:
	defb 0c6h,008h,000h,000h,0c3h,0c0h,0c0h,002h,000h,000h,07eh,0cch,0c0h,000h,000h,07bh	; 6e2a  ..........~....{
	defb 0c0h,000h,000h,002h,0cch,0cch,002h,0c0h,000h,000h,011h,00ch,0c0h,000h,000h,067h	; 6e3a  ...............g
	defb 0c0h,000h,000h,002h,0cch,0cch,003h,000h,000h,011h,0cch,0cch,002h,0c0h,000h,000h	; 6e4a  ................
	defb 069h,0cch,0cch,003h,0c0h,000h,000h,010h,0cch,0c0h,000h,000h,06ah,00ch,0cch,0cch	; 6e5a  i...........j...
	defb 003h,000h,000h,00fh,00ch,0cch,0c0h,000h,000h,06ah,00ch,0cch,0cch,003h,0c0h,000h	; 6e6a  .........j......
	defb 000h,00eh,0cch,0c0h,000h,000h,06bh,00ch,0cch,0cch,003h,0c0h,000h,000h,00dh,00ch	; 6e7a  ......k.........
	defb 0cch,0c0h,000h,000h,06bh,00ch,0cch,0cch,004h,0c0h,000h,000h,00dh,0cch,000h,000h	; 6e8a  ....k...........
	defb 06ch,00ch,0cch,0cch,005h,000h,000h,00bh,0c0h,000h,0c0h,000h,000h,06ch,0cch,0cch	; 6e9a  l............l..
	defb 007h,0c0h,000h,000h,005h,00ch,0c0h,000h,00ch,0c0h,000h,000h,06eh,0cch,0cch,008h	; 6eaa  ............n...
	defb 0c0h,000h,000h,004h,00ch,0c0h,000h,00ch,0c0h,000h,000h,06eh,0cch,0cch,009h,0c0h	; 6eba  ...........n....
	defb 0c0h,002h,000h,000h,002h,0c0h,000h,00ch,0c0h,000h,000h,06fh,0cch,0cch,00ah,0c0h	; 6eca  ...........o....
	defb 000h,00ch,0c0h,000h,00ch,0c0h,000h,000h,06eh,00ch,0cch,0cch,00dh,0c0h,000h,00ch	; 6eda  ........n.......
	defb 000h,000h,06fh,0cch,0cch,00bh,0c0h,0cch,0cch,002h,0c0h,000h,00ch,000h,000h,06fh	; 6eea  ..o............o
	defb 0cch,0cch,00fh,000h,000h,071h,0cch,0cch,00fh,000h,000h,06ch,00ch,0c0h,000h,000h	; 6efa  .....q.....l....
	defb 003h,0cch,0cch,00fh,0c0h,00ch,080h,000h,000h,069h,00ch,0cch,0cch,002h,0c0h,000h	; 6f0a  .........i......
	defb 0cch,0cch,00fh,0c8h,088h,000h,000h,06bh,0cch,0cch,005h,088h,08ch,0cch,0cch,00bh	; 6f1a  .......k........
	defb 088h,08ch,0c0h,000h,000h,06bh,00ch,0cch,0cch,003h,0c8h,0cch,0c8h,08ch,0cch,0cch	; 6f2a  .....k..........
	defb 005h,0c8h,088h,088h,004h,0cch,0c0h,000h,000h,06bh,00ch,0cch,0cch,004h,0c8h,0cch	; 6f3a  .........k......
	defb 0cch,002h,0c8h,0cch,0cch,005h,08ch,0c0h,000h,00ch,0cch,0c0h,000h,000h,06ch,00ch	; 6f4a  ..............l.
	defb 0cch,0cch,005h,08ch,0cch,0cch,002h,088h,0cch,0cch,003h,0c8h,0c0h,000h,000h,06fh	; 6f5a  ...............o
	defb 00ch,0cch,0cch,005h,0c0h,0c8h,0cch,0cch,004h,088h,0cch,0c8h,08ch,000h,000h,070h	; 6f6a  ...............p
	defb 00ch,0cch,088h,088h,003h,0cch,088h,08ch,0cch,0cch,005h,088h,08ch,0c0h,000h,000h	; 6f7a  ................
	defb 070h,00ch,0c8h,0c0h,000h,00ch,088h,000h,000h,004h,0cch,0cch,005h,000h,000h,071h	; 6f8a  p..............q
	defb 00ch,0c8h,0c0h,000h,000h,007h,00ch,0cch,0cch,004h,000h,000h,070h,0c0h,000h,0cch	; 6f9a  ............p...
	defb 08ch,000h,000h,008h,00ch,0cch,0cch,003h,000h,000h,072h,0cch,0c8h,08ch,0c0h,000h	; 6faa  ..........r.....
	defb 000h,007h,00ch,0cch,0cch,002h,000h,000h,073h,0cch,0c8h,0cch,000h,000h,009h,0c0h	; 6fba  ........s.......
	defb 000h,000h,072h,00ch,0cch,0cch,002h,08ch,0c0h,000h,000h,07bh,00ch,0cch,0cch,004h	; 6fca  ..r........{....
	defb 000h,000h,07bh,0cch,0cch,002h,0c0h,000h,000h,07ah,00ch,000h,000h,002h,00ch,0cch	; 6fda  ..{......z......
	defb 000h,00ch,0c0h,000h,0c0h,000h,000h,079h,00ch,0c0h,000h,00ch,0cch,000h,000h,07dh	; 6fea  .......y.......}
	defb 00ch,00ch,002h,0cch,0cch,002h,000h,000h,07bh,00ch,0cch,00ch,0c0h,00ch,000h,000h	; 6ffa  ........{.......
	defb 07bh,00ch,0cch,0c0h,000h,00ch,000h,000h,07bh,00ch,0cch,0cch,002h,0c0h,00ch,000h	; 700a  {.......{.......
	defb 000h,07bh,00ch,0cch,0cch,004h,000h,000h,07ah,0c0h,0cch,088h,0cch,0cch,003h,000h	; 701a  .{......z.......
	defb 000h,07ah,0cch,0c8h,0c8h,002h,0cch,0cch,003h,0c0h,000h,000h,079h,0cch,08ch,0c8h	; 702a  .z..........y...
	defb 0cch,0cch,004h,000h,000h,079h,00ch,08ch,0cch,08ch,0cch,0cch,003h,0c0h,000h,000h	; 703a  .....y..........
	defb 078h,00ch,08ch,0cch,0c8h,0cch,0cch,003h,0c0h,000h,000h,078h,0cch,08ch,0cch,0cch	; 704a  x..........x....
	defb 002h,08ch,0cch,0cch,003h,000h,000h,078h,0cch,08ch,0cch,0cch,002h,0c8h,0cch,0cch	; 705a  .......x........
	defb 003h,000h,000h,077h,0cch,0cch,002h,08ch,0cch,0cch,003h,08ch,0cch,0cch,002h,0c0h	; 706a  ...w............
	defb 000h,000h,077h,00ch,08ch,0cch,0cch,003h,0c8h,0cch,0cch,002h,0c0h,000h,000h,077h	; 707a  ..w............w
	defb 00ch,08ch,0cch,0cch,003h,0c8h,0cch,0cch,002h,0c0h,000h,000h,077h,00ch,08ch,0cch	; 708a  ............w...
	defb 0cch,003h,0c8h,0cch,0cch,002h,0c0h,000h,000h,077h,00ch,08ch,0cch,0cch,003h,0c8h	; 709a  .........w......
	defb 0cch,0cch,002h,0c0h,000h,000h,077h,0c8h,0cch,0cch,004h,0c8h,0cch,0cch,002h,0c0h	; 70aa  ......w.........
	defb 000h,000h,074h,00ch,000h,00ch,08ch,0cch,0cch,004h,0c8h,0cch,0cch,002h,0c0h,000h	; 70ba  ..t.............
	defb 000h,076h,00ch,08ch,0cch,0cch,004h,08ch,0cch,0cch,002h,000h,000h,077h,00ch,08ch	; 70ca  .v...........w..
	defb 0cch,0cch,004h,08ch,0cch,000h,000h,078h,00ch,08ch,0cch,0cch,003h,0c8h,0cch,0cch	; 70da  .......x........
	defb 002h,000h,000h,078h,0c8h,0cch,0cch,004h,0c8h,0cch,0cch,002h,000h,000h,077h,00ch	; 70ea  ...x..........w.
	defb 08ch,0cch,0cch,004h,0c8h,0cch,0cch,002h,000h,000h,077h,00ch,08ch,0cch,0cch,004h	; 70fa  ..........w.....
	defb 08ch,0cch,0c0h,000h,000h,077h,0c8h,0cch,0cch,005h,08ch,0cch,0c0h,000h,000h,072h	; 710a  .....w.........r
	defb 00ch,000h,000h,003h,00ch,08ch,0cch,0cch,004h,088h,0cch,000h,000h,074h,0c0h,000h	; 711a  .............t..
	defb 000h,003h,00ch,08ch,0cch,0cch,003h,0c8h,0c8h,002h,0c0h,000h,000h,073h,00ch,0cch	; 712a  .............s..
	defb 000h,000h,003h,0c8h,0cch,0cch,004h,08ch,08ch,002h,0c0h,000h,000h,073h,00ch,0cch	; 713a  .............s..
	defb 000h,000h,002h,00ch,08ch,0cch,0cch,004h,08ch,08ch,002h,000h,000h,074h,00ch,0c0h	; 714a  .............t..
	defb 000h,00ch,088h,0cch,0cch,004h,0c8h,0cch,0c8h,0c0h,000h,000h,076h,0c8h,0cch,0cch	; 715a  ............v...
	defb 005h,0c8h,0cch,0c8h,0c0h,000h,000h,075h,00ch,08ch,0cch,0cch,005h,0c8h,0cch,0c8h	; 716a  .......u........
	defb 0c0h,000h,000h,06eh,00ch,0c0h,000h,000h,005h,0c8h,0cch,0cch,006h,0c8h,0cch,0c8h	; 717a  ...n............
	defb 0c0h,000h,000h,06ch,00ch,0cch,0cch,002h,0c0h,000h,000h,004h,00ch,08ch,0cch,0cch	; 718a  ...l............
	defb 006h,0c8h,0cch,0c8h,0c0h,000h,000h,06ch,00ch,0cch,000h,000h,006h,0c8h,0cch,0cch	; 719a  .......l........
	defb 007h,0c8h,0cch,0c8h,0c0h,000h,000h,06ch,00ch,0cch,0c0h,000h,000h,003h,0cch,0cch	; 71aa  .......l........
	defb 002h,08ch,08ch,002h,0cch,0cch,006h,08ch,0cch,0c8h,0c0h,000h,000h,06ch,00ch,0cch	; 71ba  .............l..
	defb 0c0h,000h,000h,002h,00ch,088h,088h,002h,0cch,0c8h,0cch,0cch,006h,08ch,0cch,0c8h	; 71ca  ................
	defb 0c0h,000h,000h,06dh,0cch,0cch,004h,0c8h,0cch,0cch,003h,0c8h,0cch,0cch,005h,0c8h	; 71da  ...m............
	defb 0cch,0cch,002h,08ch,000h,000h,06eh,0cch,0cch,002h,088h,088h,002h,08ch,0cch,0cch	; 71ea  ......n.........
	defb 004h,08ch,0cch,0cch,004h,0c8h,0cch,0c8h,0c0h,000h,000h,06dh,00ch,0c8h,088h,0cch	; 71fa  ...........m....
	defb 0cch,007h,08ch,0cch,0cch,004h,08ch,0cch,0c8h,0c0h,000h,000h,05eh,00ch,000h,000h	; 720a  ............^...
	defb 00eh,0cch,08ch,0cch,0cch,008h,0c8h,0cch,0cch,003h,0c8h,0cch,0cch,002h,0c8h,0c0h	; 721a  ................
	defb 000h,000h,05eh,00ch,0c0h,000h,000h,00ch,00ch,088h,0cch,0cch,009h,0c8h,0cch,0cch	; 722a  ..^.............
	defb 003h,0c8h,0cch,0cch,002h,08ch,000h,000h,06ch,00ch,0c8h,0cch,0cch,00bh,08ch,0cch	; 723a  ........l.......
	defb 0cch,002h,08ch,0cch,0cch,002h,08ch,000h,000h,05eh,00ch,000h,000h,00ch,00ch,0cch	; 724a  .........^......
	defb 08ch,0cch,0cch,00bh,08ch,0cch,0cch,002h,08ch,0cch,0cch,002h,0c0h,000h,000h,06bh	; 725a  ...............k
	defb 00ch,0c8h,0cch,0cch,00ch,0c8h,0cch,0c8h,0cch,0cch,003h,0c0h,000h,000h,067h,00ch	; 726a  ..............g.
	defb 000h,000h,003h,0cch,08ch,0cch,0cch,00ch,0c8h,0cch,0c8h,0cch,0cch,002h,000h,0c0h	; 727a  ................
	defb 000h,000h,05eh,00ch,0cch,000h,000h,004h,00ch,0cch,0c0h,0cch,0c0h,000h,000h,002h	; 728a  ..^.............
	defb 00ch,08ch,0cch,0cch,00dh,08ch,0c8h,0cch,0cch,002h,0c0h,0c0h,002h,000h,000h,05dh	; 729a  ...............]
	defb 0cch,00ch,000h,00ch,0c0h,000h,0cch,0cch,005h,0c0h,000h,0c0h,0cch,08ch,0cch,0cch	; 72aa  ................
	defb 007h,0c8h,088h,088h,002h,0cch,0cch,003h,0c8h,0c8h,002h,0cch,0cch,004h,0c0h,000h	; 72ba  ................
	defb 000h,05bh,00ch,088h,088h,005h,0cch,0cch,007h,0c0h,0cch,0cch,002h,0c8h,0cch,0cch	; 72ca  .[..............
	defb 006h,0c8h,08ch,0cch,0cch,002h,088h,088h,003h,0cch,088h,0cch,0cch,004h,0c0h,000h	; 72da  ................
	defb 000h,05ah,00ch,088h,0cch,0cch,005h,088h,0cch,0cch,009h,00ch,08ch,0cch,0cch,004h	; 72ea  .Z..............
	defb 0c8h,08ch,0cch,0cch,006h,088h,08ch,0c0h,0cch,0cch,002h,0c0h,000h,000h,05bh,0c8h	; 72fa  ..............[.
	defb 0cch,0cch,007h,088h,0cch,0cch,007h,0c0h,00ch,08ch,0cch,0cch,004h,08ch,0cch,0cch	; 730a  ................
	defb 006h,088h,08ch,0cch,000h,00ch,0cch,000h,000h,04eh,00ch,0c0h,000h,000h,00ah,00ch	; 731a  .........N......
	defb 0c8h,08ch,0cch,0cch,008h,08ch,0cch,0cch,006h,000h,00ch,08ch,0cch,0cch,002h,0c8h	; 732a  ................
	defb 088h,0cch,0cch,006h,0c8h,0cch,0cch,002h,0c0h,00ch,0cch,0c0h,000h,000h,04eh,00ch	; 733a  ..............N.
	defb 0c0h,000h,000h,00ah,00ch,08ch,0cch,0cch,009h,0c8h,08ch,0cch,0cch,005h,000h,088h	; 734a  ................
	defb 0cch,0cch,002h,0c8h,08ch,0cch,0cch,005h,0c8h,088h,08ch,0c0h,00ch,0c0h,0cch,0cch	; 735a  ................
	defb 002h,0c0h,000h,000h,04eh,0cch,000h,000h,009h,00ch,00ch,002h,088h,0cch,0cch,00bh	; 736a  ....N...........
	defb 0c8h,0cch,0cch,004h,0c0h,0c8h,0cch,088h,088h,002h,08ch,0cch,0cch,005h,0c8h,08ch	; 737a  ................
	defb 0cch,0cch,002h,000h,000h,002h,0c0h,0cch,0cch,002h,0c0h,000h,000h,056h,0cch,000h	; 738a  .............V..
	defb 00ch,088h,0cch,0cch,00ch,088h,088h,003h,0cch,0cch,003h,08ch,0c8h,0cch,000h,008h	; 739a  ................
	defb 088h,0cch,0cch,004h,08ch,0c0h,00ch,0c0h,000h,000h,003h,0cch,0cch,002h,0c0h,000h	; 73aa  ................
	defb 000h,04eh,0c0h,000h,000h,007h,0cch,0cch,002h,0c8h,0cch,0cch,006h,0c8h,088h,088h	; 73ba  .N..............
	defb 006h,000h,0cch,0cch,002h,088h,088h,004h,08ch,0cch,00ch,0cch,0cch,002h,088h,0cch	; 73ca  ................
	defb 0cch,002h,0c8h,0cch,000h,00ch,0cch,000h,000h,002h,00ch,0c0h,000h,000h,04fh,00ch	; 73da  ..............O.
	defb 0c0h,000h,000h,006h,00ch,0cch,0cch,002h,08ch,0cch,0cch,002h,088h,088h,004h,08ch	; 73ea  ................
	defb 0cch,0cch,004h,0c0h,000h,000h,002h,00ch,0cch,0cch,006h,0c0h,00ch,00ch,002h,0cch	; 73fa  ................
	defb 0cch,002h,088h,088h,002h,08ch,0c0h,000h,00ch,0c0h,000h,000h,003h,0c0h,000h,000h	; 740a  ................
	defb 057h,00ch,088h,088h,002h,0c8h,088h,088h,002h,0c0h,000h,00ch,0cch,0c0h,0c0h,002h	; 741a  W...............
	defb 000h,000h,008h,00ch,0cch,0cch,004h,0c0h,000h,000h,002h,00ch,0c0h,0cch,0cch,003h	; 742a  ................
	defb 000h,000h,002h,00ch,0c0h,000h,0c0h,000h,000h,059h,088h,088h,003h,08ch,0cch,0cch	; 743a  .........Y......
	defb 002h,0c0h,00ch,0c0h,0c0h,002h,000h,000h,003h,00ch,0cch,000h,000h,002h,00ch,000h	; 744a  ................
	defb 00ch,0cch,0cch,006h,000h,00ch,0cch,0c0h,00ch,000h,00ch,000h,000h,059h,00ch,000h	; 745a  .............Y..
	defb 000h,003h,0cch,0c8h,000h,00ch,0c0h,0c0h,002h,00ch,0cch,0c0h,000h,000h,002h,0c0h	; 746a  ................
	defb 000h,000h,002h,00ch,088h,08ch,0cch,0cch,002h,00ch,00ch,002h,0cch,0cch,008h,000h	; 747a  ................
	defb 000h,05fh,00ch,000h,000h,003h,0cch,088h,00ch,000h,000h,002h,0c0h,00ch,0cch,000h	; 748a  ._..............
	defb 0c0h,00ch,0c0h,000h,000h,002h,00ch,08ch,0c8h,088h,08ch,000h,000h,002h,0cch,0cch	; 749a  ................
	defb 006h,0c0h,0cch,000h,000h,061h,00ch,0cch,088h,0c8h,0cch,0c0h,00ch,0c0h,000h,000h	; 74aa  .....a..........
	defb 004h,0cch,0cch,004h,088h,0cch,0cch,004h,000h,00ch,0cch,0cch,005h,000h,000h,00dh	; 74ba  ................
	defb 0c0h,000h,000h,055h,00ch,00ch,002h,088h,0cch,0cch,002h,08ch,0c0h,00ch,0c0h,000h	; 74ca  ...U............
	defb 0c0h,000h,0cch,088h,088h,004h,0cch,0cch,005h,000h,00ch,0cch,0cch,005h,000h,000h	; 74da  ................
	defb 00eh,00ch,000h,000h,053h,0cch,00ch,0cch,08ch,0cch,0cch,002h,0c8h,0cch,0cch,002h	; 74ea  ....S...........
	defb 0c0h,000h,000h,003h,0cch,0cch,00ah,000h,000h,002h,0cch,0cch,004h,0c0h,000h,000h	; 74fa  ................
	defb 061h,0c0h,0cch,0cch,003h,0c8h,0cch,0cch,003h,08ch,0cch,0c0h,000h,000h,002h,00ch	; 750a  a...............
	defb 0cch,0cch,009h,000h,000h,003h,00ch,0cch,0cch,003h,000h,000h,060h,00ch,000h,000h	; 751a  ............`...
	defb 002h,0cch,0cch,002h,0c0h,00ch,08ch,0cch,0cch,002h,0c8h,0c0h,000h,000h,002h,0c0h	; 752a  ................
	defb 00ch,0cch,0cch,004h,0c0h,000h,00ch,0cch,0c0h,000h,000h,003h,00ch,0cch,0cch,002h	; 753a  ................
	defb 0c0h,000h,000h,060h,00ch,000h,000h,003h,00ch,0c0h,00ch,08ch,0cch,0cch,002h,0c8h	; 754a  ...`............
	defb 0cch,0c0h,0c0h,002h,000h,00ch,0cch,0cch,004h,0c0h,000h,00ch,0cch,000h,000h,005h	; 755a  ................
	defb 00ch,0cch,000h,000h,05fh,00ch,0c0h,000h,000h,003h,0cch,00ch,0c0h,00ch,08ch,0cch	; 756a  ...._...........
	defb 0cch,003h,08ch,0cch,0c0h,000h,00ch,0cch,0cch,003h,0c0h,000h,000h,06ah,00ch,0c0h	; 757a  .............j..
	defb 000h,000h,003h,0cch,0cch,003h,00ch,0c8h,0cch,0cch,003h,0c8h,0cch,0c0h,000h,00ch	; 758a  ................
	defb 0cch,0cch,003h,000h,000h,070h,0c0h,000h,000h,003h,0cch,08ch,0cch,0cch,002h,0c8h	; 759a  .....p..........
	defb 0cch,0c0h,000h,00ch,0cch,0cch,002h,000h,000h,072h,00ch,0c0h,000h,00ch,08ch,0cch	; 75aa  .........r......
	defb 0cch,002h,0c8h,0cch,0c0h,000h,000h,002h,00ch,0cch,000h,000h,072h,0cch,0c0h,0c0h	; 75ba  ............r...
	defb 002h,0c8h,0cch,0cch,003h,0c8h,0cch,000h,000h,003h,00ch,000h,000h,073h,0cch,0c0h	; 75ca  .............s..
	defb 00ch,08ch,0cch,0cch,003h,08ch,000h,000h,003h,00ch,000h,000h,074h,0c0h,00ch,0c8h	; 75da  ............t...
	defb 0cch,0cch,003h,0c8h,0c0h,000h,000h,079h,00ch,0cch,08ch,0cch,0cch,002h,0c8h,0c0h	; 75ea  .......y........
	defb 000h,000h,078h,00ch,0cch,0cch,002h,08ch,0cch,0cch,002h,08ch,000h,000h,078h,0c0h	; 75fa  ..x...........x.
	defb 000h,0cch,0cch,002h,08ch,0cch,0c8h,0c0h,000h,000h,079h,00ch,0cch,0cch,002h,08ch	; 760a  ..........y.....
	defb 0cch,0c8h,0c0h,000h,000h,07ah,00ch,0cch,08ch,0cch,0c8h,0c0h,000h,000h,07ah,0cch	; 761a  .....z........z.
	defb 0c8h,0c8h,002h,08ch,08ch,002h,0c0h,000h,000h,079h,0cch,0cch,002h,08ch,0cch,0c8h	; 762a  .........y......
	defb 0cch,000h,000h,07ah,00ch,0cch,080h,0cch,0c0h,0c0h,002h,000h,000h,07bh,00ch,080h	; 763a  ...z.........{..
	defb 0cch,0c0h,000h,000h,07dh,08ch,0c0h,000h,000h,07eh,080h,000h,000h,07fh,008h,000h	; 764a  ....}....~......
	defb 000h,080h,080h,000h,000h,07fh,08ch,000h,000h,07ch,00ch,088h,088h,002h,0c0h,000h	; 765a  .........|......
	defb 000h,07ch,008h,0c0h,00ch,000h,000h,07dh,008h,000h,000h,07fh,080h,000h,000h,07fh	; 766a  .|.....}........
	defb 080h,000h,000h,07fh,080h,000h,000h,07fh,080h,000h,000h,07eh,008h,000h,000h,07fh	; 767a  ...........~....
	defb 008h,000h,000h,07fh,008h,000h,000h,07fh,080h,000h,000h,07fh,080h,000h,000h,07fh	; 768a  ................
	defb 080h,000h,000h,07eh,008h,000h,000h,07fh,008h,000h,000h,07fh,008h,000h,000h,07fh	; 769a  ...~............
	defb 080h,000h,000h,07fh,080h,000h,000h,07fh,080h,000h,000h,07eh,008h,0c0h,000h,000h	; 76aa  ...........~....
	defb 07eh,08ch,000h,000h,07eh,008h,000h,000h,07fh,080h,000h,000h,07fh,080h,000h,000h	; 76ba  ~...~...........
	defb 07eh,088h,000h,000h,07eh,008h,000h,000h,07fh,008h,000h,000h,07eh,008h,080h,000h	; 76ca  ~...~.......~...
	defb 000h,07eh,08ch,0c0h,000h,000h,07dh,0c8h,0c0h,000h,000h,07dh,00ch,08ch,000h,000h	; 76da  .~....}....}....
	defb 07fh,0c0h,000h,000h,0ffh,000h,000h,0fah,000h,000h,000h,000h,000h,000h,000h,000h	; 76ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 76fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 770a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 771a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 772a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 773a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 774a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 775a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 776a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 777a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 778a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 779a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 780a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 781a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 782a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 783a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 784a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 785a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 786a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 787a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 788a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 789a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 790a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 791a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 792a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 793a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 794a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 795a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 796a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 797a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 798a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 799a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ada  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7afa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7baa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7caa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7daa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7efa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7faa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fea  ................
	defb 000h,000h,000h,000h,000h,000h	; 7ffa
