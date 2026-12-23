; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 04: el sonido, juego 2
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa23e  (574 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- copia de b03:A000 ---
; ----------------------------------------------------------------------
s_toca_4:		; Musica A en el proximo cuadro: de 0x80 en adelante, la de ese numero; 0xFF, calla; 1 y 2, los pitidos del semaforo
	jp toca_4		;a000   ; toca_4: Apunta la musica
s_empieza_4:		; Borra las variables y se pone en H.TIMI
	jp empieza_4		;a003   ; empieza_4: H.TIMI a A1A2
s_fuera_4:		; Quita el `jp` de H.TIMI
	jp fuera_4		;a006   ; fuera_4: H.TIMI a `ret`
s_cuadro_4:		; Lo de cada cuadro
	jp cuadro_s_4		;a009   ; cuadro_s_4: Lo que se haya pedido
s_motor_4:		; El ruido del motor: A, el canal; HL, la velocidad en BCD
	jp motor_4		;a00c   ; motor_4: El periodo del PSG es 1200 menos cuatro veces la velocidad
s_motor_no_4:		; Calla un motor
	jp motor_no_4		;a00f   ; motor_no_4: Volumen a 0
s_toca_fm_4:		; Toca la musica solo si hay MSX-MUSIC
	jp toca_fm_4		;a012   ; toca_fm_4: ¿Hay MSX-MUSIC?
motor_4:		; El periodo del PSG es 1200 menos cuatro veces la velocidad: canal A, el jugador 1, y canal B, el otro
	di			;a015
	push af			;a016
	push hl			;a017
	call de_bcd_4		;a018   ; de_bcd_4: HL, de BCD a binario
	ld de,00003h		;a01b
	add hl,de			;a01e
	add hl,hl			;a01f   ; x2
	add hl,hl			;a020   ; x2
	ex de,hl			;a021   ; cambia DE y HL
	ld hl,00000h		;a022
	or a			;a025   ; sin acarreo
	sbc hl,de		;a026
	ld de,004b0h		;a028
	or a			;a02b   ; sin acarreo
	sbc hl,de		;a02c
	or a			;a02e
	jr nz,motor_b_4		;a02f   ; motor_b_4: El canal B
	ld a,008h		;a031
	out (0a0h),a		;a033   ; registro del PSG
	ld a,00fh		;a035
	out (0a1h),a		;a037   ; su valor
	ld a,007h		;a039
	out (0a0h),a		;a03b   ; registro del PSG
	ld a,0b8h		;a03d
	out (0a1h),a		;a03f   ; su valor
	xor a			;a041
	out (0a0h),a		;a042   ; registro del PSG
	ld a,l			;a044
	out (0a1h),a		;a045   ; su valor
	ld a,001h		;a047
	out (0a0h),a		;a049   ; registro del PSG
	ld a,h			;a04b
	out (0a1h),a		;a04c   ; su valor
	jr motor_fin_4		;a04e   ; motor_fin_4: Vuelve
motor_b_4:		; El canal B
	ld a,009h		;a050
	out (0a0h),a		;a052   ; registro del PSG
	ld a,00fh		;a054
	out (0a1h),a		;a056   ; su valor
	ld a,007h		;a058
	out (0a0h),a		;a05a   ; registro del PSG
	ld a,0b8h		;a05c
	out (0a1h),a		;a05e   ; su valor
	ld a,002h		;a060
	out (0a0h),a		;a062   ; registro del PSG
	ld a,l			;a064
	out (0a1h),a		;a065   ; su valor
	ld a,003h		;a067
	out (0a0h),a		;a069   ; registro del PSG
	ld a,h			;a06b
	out (0a1h),a		;a06c   ; su valor
motor_fin_4:		; Vuelve
	pop hl			;a06e
	pop af			;a06f
	ei			;a070
	ret			;a071
motor_no_4:		; Volumen a 0
	di			;a072
	push af			;a073
	or a			;a074
	jr nz,motor_no_b_4		;a075   ; motor_no_b_4: El del canal B
	ld a,008h		;a077
	out (0a0h),a		;a079   ; registro del PSG
	xor a			;a07b
	out (0a1h),a		;a07c   ; a 0
	jr motor_no_fin_4		;a07e   ; motor_no_fin_4: Vuelve
motor_no_b_4:		; El del canal B
	ld a,009h		;a080
	out (0a0h),a		;a082   ; registro del PSG
	xor a			;a084
	out (0a1h),a		;a085   ; a 0
motor_no_fin_4:		; Vuelve
	pop af			;a087
	ei			;a088
	ret			;a089
de_bcd_4:		; HL, de BCD a binario
	push af			;a08a
	push de			;a08b
	ld de,00000h		;a08c
	ld a,h			;a08f
	cp 001h		;a090
	jr nz,de_bcd2_4		;a092   ; de_bcd2_4: Doscientos
	ld de,00064h		;a094
de_bcd2_4:		; Doscientos
	cp 002h		;a097
	jr nz,de_bcd3_4		;a099   ; de_bcd3_4: Trescientos
	ld de,000c8h		;a09b
de_bcd3_4:		; Trescientos
	cp 003h		;a09e
	jr nz,de_bcd4_4		;a0a0   ; de_bcd4_4: Cuatrocientos
	ld de,0012ch		;a0a2
de_bcd4_4:		; Cuatrocientos
	cp 004h		;a0a5
	jr nz,de_bcd_dos_4		;a0a7   ; de_bcd_dos_4: Las dos cifras de abajo
	ld de,00190h		;a0a9
de_bcd_dos_4:		; Las dos cifras de abajo
	ld a,l			;a0ac
	call bcd_byte_4		;a0ad   ; bcd_byte_4: A, de BCD a binario
	ld h,000h		;a0b0   ; HL = A
	ld l,a			;a0b2
	add hl,de			;a0b3
	pop de			;a0b4
	pop af			;a0b5
	ret			;a0b6
bcd_byte_4:		; A, de BCD a binario
	push bc			;a0b7
	push af			;a0b8
	srl a		;a0b9   ; la cifra alta
	srl a		;a0bb
	srl a		;a0bd
	srl a		;a0bf
	call por10_4		;a0c1   ; por10_4: A por diez
	ld b,a			;a0c4
	pop af			;a0c5
	and 00fh		;a0c6   ; 0 a 15
	add a,b			;a0c8
	pop bc			;a0c9
	ret			;a0ca
por10_4:		; A por diez
	add a,a			;a0cb   ; x2
	ld b,a			;a0cc
	add a,a			;a0cd   ; x2
	add a,a			;a0ce   ; x4
	add a,b			;a0cf
	ret			;a0d0
fm_pon_4:		; Registro D + canal, valor E; guarda copia
	push af			;a0d1
	push bc			;a0d2
	push hl			;a0d3
	call canal_chip_4		;a0d4   ; canal_chip_4: A que canal del chip va esta voz
	add a,d			;a0d7
	ld b,000h		;a0d8   ; BC = A
	ld c,a			;a0da
	ld hl,0d5d9h		;a0db   ; 0xD5D9 copia del MSX-MUSIC
	add hl,bc			;a0de
	ld (hl),e			;a0df
	out (07ch),a		;a0e0   ; registro del MSX-MUSIC
	ld a,e			;a0e2
	out (07dh),a		;a0e3   ; su valor
	pop hl			;a0e5
	pop bc			;a0e6
	pop af			;a0e7
	ret			;a0e8
fm_copia_4:		; Lee la copia
	push bc			;a0e9
	push hl			;a0ea
	call canal_chip_4		;a0eb   ; canal_chip_4: A que canal del chip va esta voz
	add a,d			;a0ee
	ld b,000h		;a0ef   ; BC = A
	ld c,a			;a0f1
	ld hl,0d5d9h		;a0f2   ; 0xD5D9 copia del MSX-MUSIC
	add hl,bc			;a0f5
	ld a,(hl)			;a0f6
	pop hl			;a0f7
	pop bc			;a0f8
	ret			;a0f9
fm_escribe_4:		; Registro A, valor E
	push af			;a0fa
	out (07ch),a		;a0fb   ; registro del MSX-MUSIC
	ld a,e			;a0fd
	out (07dh),a		;a0fe   ; su valor
	pop af			;a100
	ret			;a101
toca_fm_4:		; ¿Hay MSX-MUSIC?
	push af			;a102
	ld a,(0c040h)		;a103   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a106
	jr nz,toca_fm2_4		;a107   ; toca_fm2_4: Lo hay
	pop af			;a109
	ret			;a10a
toca_fm2_4:		; Lo hay
	pop af			;a10b
toca_4:		; Apunta la musica
	push af			;a10c
	ld (0d509h),a		;a10d   ; 0xD509 lo pedido
	xor a			;a110
	ld (0d613h),a		;a111   ; 0xD613 turno: notas o envolventes
	pop af			;a114
	cp 0ffh		;a115   ; ¿el final?
	jp z,cuadro_s2_4		;a117   ; cuadro_s2_4: ¿Callar?
	ret			;a11a
empieza_4:		; H.TIMI a A1A2
	di			;a11b
	call borra_todo_4		;a11c   ; borra_todo_4: Variables a 0, y todos los canales callados
	ld hl,cuadro_s_4		;a11f
	ld (0fda0h),hl		;a122   ; 0xFDA0 a donde salta H.TIMI
	ld a,0c3h		;a125
	ld (0fd9fh),a		;a127   ; 0xFD9F H.TIMI
	ei			;a12a
	ret			;a12b
borra_todo_4:		; Variables a 0, y todos los canales callados
	ld hl,0d500h		;a12c   ; 0xD500 por donde va
	ld d,h			;a12f
	ld e,l			;a130
	inc de			;a131
	ld bc,00118h		;a132
	ld (hl),000h		;a135
	ldir		;a137   ; copia
	ld hl,0d56dh		;a139   ; 0xD56D callada
	ld d,h			;a13c
	ld e,l			;a13d
	inc de			;a13e
	ld bc,00006h		;a13f   ; 0x0006 puerto de lectura del VDP
	ld (hl),001h		;a142
	ldir		;a144   ; copia
	xor a			;a146
	ld (0d611h),a		;a147   ; 0xD611 suena musica
	ld (0d614h),a		;a14a   ; 0xD614 suena un pitido
	ret			;a14d
fuera_4:		; H.TIMI a `ret`
	di			;a14e
	ld a,0c9h		;a14f
	ld (0fd9fh),a		;a151   ; 0xFD9F H.TIMI
	ei			;a154
	ret			;a155
canal_chip_4:		; A que canal del chip va esta voz
	ld hl,0d527h		;a156   ; 0xD527 canal del chip
lee_voz_4:		; El byte de la voz D508 en la lista HL
	push hl			;a159
	push de			;a15a
	ld de,(0d508h)		;a15b   ; 0xD508 voz
	ld d,000h		;a15f
	add hl,de			;a161
	ld a,(hl)			;a162
	pop de			;a163
	pop hl			;a164
	ret			;a165
lee_voz2_4:		; La palabra
	push hl			;a166
	push de			;a167
	push hl			;a168
	ld hl,(0d508h)		;a169   ; 0xD508 voz
	ld h,000h		;a16c
	add hl,hl			;a16e   ; x2
	ex de,hl			;a16f   ; cambia DE y HL
	pop hl			;a170
	add hl,de			;a171
	ld c,(hl)			;a172
	inc hl			;a173
	ld b,(hl)			;a174
	pop de			;a175
	pop hl			;a176
	ret			;a177
pon_voz_4:		; Guarda el byte
	push hl			;a178
	push de			;a179
	ld de,(0d508h)		;a17a   ; 0xD508 voz
	ld d,000h		;a17e
	add hl,de			;a180
	ld (hl),a			;a181
	pop de			;a182
	pop hl			;a183
	ret			;a184
pon_voz2_4:		; Guarda la palabra
	push hl			;a185
	push de			;a186
	push hl			;a187
	pop de			;a188
	ld hl,(0d508h)		;a189   ; 0xD508 voz
	ld h,000h		;a18c
	add hl,hl			;a18e   ; x2
	add hl,de			;a18f
	ld (hl),c			;a190
	inc hl			;a191
	ld (hl),b			;a192
	pop de			;a193
	pop hl			;a194
	ret			;a195
sube_voz_4:		; Le suma uno
	call lee_voz_4		;a196   ; lee_voz_4: El byte de la voz D508 en la lista HL
	inc a			;a199
	jr pon_voz_4		;a19a   ; pon_voz_4: Guarda el byte
baja_voz_4:		; Le quita uno
	call lee_voz_4		;a19c   ; lee_voz_4: El byte de la voz D508 en la lista HL
	dec a			;a19f
	jr pon_voz_4		;a1a0   ; pon_voz_4: Guarda el byte
cuadro_s_4:		; Lo que se haya pedido; luego, un cuadro notas y otro envolventes
	ld hl,0d509h		;a1a2   ; 0xD509 lo pedido
	ld a,(hl)			;a1a5
	ld (hl),000h		;a1a6
cuadro_s2_4:		; ¿Callar?
	cp 0ffh		;a1a8   ; ¿el final?
	jp z,calla_musica_4		;a1aa   ; calla_musica_4: Para la musica
	or a			;a1ad
	call nz,pide_4		;a1ae   ; pide_4: Que se ha pedido
	ld a,(0d611h)		;a1b1   ; 0xD611 suena musica
	or a			;a1b4
	jr z,cuadro_s5_4		;a1b5   ; cuadro_s5_4: El pitido
	ld a,(0d613h)		;a1b7   ; 0xD613 turno: notas o envolventes
	or a			;a1ba
	jr nz,cuadro_s3_4		;a1bb   ; cuadro_s3_4: Las envolventes del PSG
	call tiempo_4		;a1bd   ; tiempo_4: Resta el tempo
	jr cuadro_s4_4		;a1c0   ; cuadro_s4_4: Cambia de turno
cuadro_s3_4:		; Las envolventes del PSG
	call envolventes_4		;a1c2   ; envolventes_4: Solo sin MSX-MUSIC
cuadro_s4_4:		; Cambia de turno
	ld a,(0d613h)		;a1c5   ; 0xD613 turno: notas o envolventes
	xor 001h		;a1c8
	ld (0d613h),a		;a1ca   ; 0xD613 turno: notas o envolventes
cuadro_s5_4:		; El pitido
	ld a,(0d614h)		;a1cd   ; 0xD614 suena un pitido
	or a			;a1d0
	call nz,pitido_4		;a1d1   ; pitido_4: Tres bytes cada ocho cuadros
	ret			;a1d4
pitido_4:		; Tres bytes cada ocho cuadros: periodo y volumen
	ld hl,0d616h		;a1d5   ; 0xD616 pitido: cuadros
	dec (hl)			;a1d8
	jr nz,pitido_fin_4		;a1d9   ; pitido_fin_4: Vuelve
	ld (hl),008h		;a1db
	ld hl,(0d617h)		;a1dd   ; 0xD617 pitido: por donde va
	ld e,(hl)			;a1e0
	inc hl			;a1e1
	ld d,(hl)			;a1e2
	inc hl			;a1e3
	ld a,e			;a1e4   ; ¿DE = 0?
	or d			;a1e5
	jr nz,pitido2_4		;a1e6   ; pitido2_4: Lo escribe
	xor a			;a1e8
	ld (0d614h),a		;a1e9   ; 0xD614 suena un pitido
	ld a,(0d615h)		;a1ec   ; 0xD615 pitido: canal
	add a,008h		;a1ef
	out (0a0h),a		;a1f1   ; registro del PSG
	xor a			;a1f3
	out (0a1h),a		;a1f4   ; a 0
	ret			;a1f6
pitido2_4:		; Lo escribe
	ld a,(0d615h)		;a1f7   ; 0xD615 pitido: canal
	add a,a			;a1fa   ; x2
	ld b,a			;a1fb
	out (0a0h),a		;a1fc   ; registro del PSG
	ld a,e			;a1fe
	out (0a1h),a		;a1ff   ; su valor
	ld a,b			;a201
	inc a			;a202
	out (0a0h),a		;a203   ; registro del PSG
	ld a,d			;a205
	out (0a1h),a		;a206   ; su valor
	ld e,(hl)			;a208
	inc hl			;a209
	ld a,(0d615h)		;a20a   ; 0xD615 pitido: canal
	add a,008h		;a20d
	out (0a0h),a		;a20f   ; registro del PSG
	ld a,e			;a211
	out (0a1h),a		;a212   ; su valor
	ld (0d617h),hl		;a214   ; 0xD617 pitido: por donde va
pitido_fin_4:		; Vuelve
	ret			;a217
pitido_rojo_4:		; 1: el del semaforo en rojo
	ld a,002h		;a218
	ld (0d615h),a		;a21a   ; 0xD615 pitido: canal
	dec a			;a21d
	ld (0d614h),a		;a21e   ; 0xD614 suena un pitido
	ld (0d616h),a		;a221   ; 0xD616 pitido: cuadros
	ld hl,0a23eh		;a224
	ld (0d617h),hl		;a227   ; 0xD617 pitido: por donde va
	ret			;a22a
pitido_verde_4:		; 2: el del verde
	ld a,002h		;a22b
	ld (0d615h),a		;a22d   ; 0xD615 pitido: canal
	dec a			;a230
	ld (0d614h),a		;a231   ; 0xD614 suena un pitido
	ld (0d616h),a		;a234   ; 0xD616 pitido: cuadros
	ld hl,0a255h		;a237
	ld (0d617h),hl		;a23a   ; 0xD617 pitido: por donde va
	ret			;a23d

; ----------------------------------------------------------------------
; DATOS l_pitido1_4: Periodo 0xFE y el volumen bajando
;   0xa23e..0xa255  (23 bytes)
DATA_l_pitido1_4:
	defb 0feh,000h,00fh	; a23e
	defb 0feh,000h,00eh	; a241
	defb 0feh,000h,00dh	; a244
	defb 0feh,000h,00ch	; a247
	defb 0feh,000h,00bh	; a24a
	defb 0feh,000h,00ah	; a24d
	defb 0feh,000h,009h	; a250
	defb 000h,000h	; a253

; ----------------------------------------------------------------------
; DATOS l_pitido2_4: Periodo 0x7F, una octava mas alto
;   0xa255..0xa26c  (23 bytes)
DATA_l_pitido2_4:
	defb 07fh,000h,00fh	; a255
	defb 07fh,000h,00eh	; a258
	defb 07fh,000h,00dh	; a25b
	defb 07fh,000h,00ch	; a25e
	defb 07fh,000h,00bh	; a261
	defb 07fh,000h,00ah	; a264
	defb 07fh,000h,009h	; a267
	defb 000h,000h	; a26a

; ======================================================================
; CODIGO 0xa26c..0xa2f1  (133 bytes)
; ======================================================================


calla_musica_4:		; Para la musica
	xor a			;a26c
	ld (0d612h),a		;a26d   ; 0xD612 se repite
	ld (0d611h),a		;a270   ; 0xD611 suena musica
	ld (0d508h),a		;a273   ; 0xD508 voz
calla_musica2_4:		; Una voz
	call calla_voz_4		;a276   ; calla_voz_4: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d508h		;a279   ; 0xD508 voz
	inc (hl)			;a27c
	ld a,(hl)			;a27d
	cp 007h		;a27e
	jr nz,calla_musica2_4		;a280   ; calla_musica2_4: Una voz
	ret			;a282
pide_4:		; Que se ha pedido
	or a			;a283
	jp m,empieza_musica_4		;a284   ; empieza_musica_4: La direccion de la musica, y desde el principio
	cp 001h		;a287
	jr z,$-113		;a289
	cp 002h		;a28b
	jr z,$-98		;a28d
	ret			;a28f
empieza_musica_4:		; La direccion de la musica, y desde el principio
	and 07fh		;a290
	ld h,000h		;a292   ; HL = A
	ld l,a			;a294
	add hl,hl			;a295   ; x2
	ld de,0aa00h		;a296
	add hl,de			;a299
	ld e,(hl)			;a29a
	inc hl			;a29b
	ld d,(hl)			;a29c
	ld (0d500h),de		;a29d   ; 0xD500 por donde va
	ld (0d502h),de		;a2a1   ; 0xD502 principio
	ld hl,00000h		;a2a5
	ld (0d504h),hl		;a2a8   ; 0xD504 tiempo
	ld hl,00032h		;a2ab
	ld (0d506h),hl		;a2ae   ; 0xD506 tempo
	ld a,(0c040h)		;a2b1   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a2b4
	call nz,pon_ritmo_4		;a2b5   ; pon_ritmo_4: Enciende los tambores del MSX-MUSIC
	xor a			;a2b8
	ld (0d612h),a		;a2b9   ; 0xD612 se repite
	inc a			;a2bc
	ld (0d611h),a		;a2bd   ; 0xD611 suena musica
empieza_voces_4:		; Las siete voces
	xor a			;a2c0
	ld (0d508h),a		;a2c1   ; 0xD508 voz
empieza_voz_4:		; Una
	call limpia_voz_4		;a2c4   ; limpia_voz_4: Sin envolvente ni transporte
	ld hl,0d508h		;a2c7   ; 0xD508 voz
	inc (hl)			;a2ca
	ld a,(hl)			;a2cb
	cp 007h		;a2cc
	jr nz,empieza_voz_4		;a2ce   ; empieza_voz_4: Una
	ret			;a2d0
limpia_voz_4:		; Sin envolvente ni transporte
	call sin_instrumento_4		;a2d1   ; sin_instrumento_4: Ninguno
	xor a			;a2d4
	ld hl,0d519h		;a2d5   ; 0xD519 transporte
	jp pon_voz_4		;a2d8   ; pon_voz_4: Guarda el byte
pon_ritmo_4:		; Enciende los tambores del MSX-MUSIC
	ld a,020h		;a2db
	ld (0d5d8h),a		;a2dd   ; 0xD5D8 tambores: registro 0E
	ld hl,0a2f1h		;a2e0
pon_ritmo2_4:		; Un registro
	ld a,(hl)			;a2e3
	inc hl			;a2e4
	cp 0ffh		;a2e5   ; ¿el final?
	ret z			;a2e7
	ld e,(hl)			;a2e8
	inc hl			;a2e9
	push hl			;a2ea
	call fm_escribe_4		;a2eb   ; fm_escribe_4: Registro A, valor E
	pop hl			;a2ee
	jr pon_ritmo2_4		;a2ef   ; pon_ritmo2_4: Un registro

; ----------------------------------------------------------------------
; DATOS l_ritmo_4: Registro y valor, hasta 0xFF
;   0xa2f1..0xa306  (21 bytes)
DATA_l_ritmo_4:
	defb 00eh,020h	; a2f1
	defb 016h,020h	; a2f3
	defb 017h,050h	; a2f5
	defb 018h,0c0h	; a2f7
	defb 026h,005h	; a2f9
	defb 027h,005h	; a2fb
	defb 028h,001h	; a2fd
	defb 036h,000h	; a2ff
	defb 037h,000h	; a301
	defb 038h,000h	; a303
	defb 0ffh	; a305

; ======================================================================
; CODIGO 0xa306..0xa37a  (116 bytes)
; ======================================================================


tiempo_4:		; Resta el tempo; al pasar de 0 toca lee otro paso
	ld hl,(0d504h)		;a306   ; 0xD504 tiempo
	ld de,(0d506h)		;a309   ; 0xD506 tempo
	or a			;a30d   ; sin acarreo
	sbc hl,de		;a30e
	ld (0d504h),hl		;a310   ; 0xD504 tiempo
	ret nc			;a313
	push hl			;a314
	ld ix,(0d500h)		;a315   ; 0xD500 por donde va
	call paso_4		;a319   ; paso_4: Lee ordenes y notas hasta la espera
	ld (0d500h),ix		;a31c   ; 0xD500 por donde va
	pop hl			;a320
	add hl,de			;a321
	ld (0d504h),hl		;a322   ; 0xD504 tiempo
	ret			;a325
paso_4:		; Lee ordenes y notas hasta la espera (0xC0) o el final (0xFE). Los dos bits de arriba dicen que es
	ld a,(ix+000h)		;a326   ; +0x00 el byte de la partitura
	inc ix		;a329
	cp 0feh		;a32b
	jp z,fin_musica_4		;a32d   ; fin_musica_4: 0xFE
	ld b,a			;a330
	and 0c0h		;a331
	cp 0c0h		;a333   ; ¿192?
	jr z,orden_s_4		;a335   ; orden_s_4: Es una orden
	ld a,b			;a337
	and 01fh		;a338   ; 0 a 31
	ld (0d508h),a		;a33a   ; 0xD508 voz
	ld a,(ix+000h)		;a33d   ; +0x00 el byte de la partitura
	inc ix		;a340
	cp 03fh		;a342
	jp z,suelta_4		;a344   ; suelta_4: 0x3F
	add a,018h		;a347
	ld b,a			;a349
	ld hl,0d519h		;a34a   ; 0xD519 transporte
	call lee_voz_4		;a34d   ; lee_voz_4: El byte de la voz D508 en la lista HL
	add a,b			;a350
	call nota_s_4		;a351   ; nota_s_4: Toca la nota A
	jr paso_4		;a354   ; paso_4: Lee ordenes y notas hasta la espera
orden_s_4:		; Es una orden
	ld a,b			;a356
	and 03fh		;a357
	jr z,$+56		;a359
	cp 031h		;a35b
	jr z,$+69		;a35d
	cp 032h		;a35f
	jr z,$+84		;a361
	cp 03bh		;a363
	jr z,$+37		;a365
	sub 033h		;a367
	ld h,000h		;a369   ; HL = A
	ld l,a			;a36b
	add hl,hl			;a36c   ; x2
	ld de,0a37ah		;a36d
	add hl,de			;a370   ; a la tabla
	ld a,(hl)			;a371   ; el puntero
	inc hl			;a372
	ld h,(hl)			;a373
	ld l,a			;a374
	call pon_valor_4		;a375   ; pon_valor_4: Numero de voz y valor
	jr paso_4		;a378   ; paso_4: Lee ordenes y notas hasta la espera

; ----------------------------------------------------------------------
; DATOS p_ordenes_s_4: Donde guarda su valor cada orden de 33 en adelante
;   0xa37a..0xa38a  (16 bytes)
DATA_p_ordenes_s_4:
	defw 0d512h,0d519h,0d520h,0d527h,0d52eh,0d535h,0d53ch,0d543h	; a37a

; ======================================================================
; CODIGO 0xa38a..0xa84b  (1217 bytes)
; ======================================================================


bucle_si_4:		; Al acabar, vuelve a empezar
	ld a,001h		;a38a
	ld (0d612h),a		;a38c   ; 0xD612 se repite
	jr $-105		;a38f
espera_s_4:		; Lo que dura el paso
	ld a,(ix+000h)		;a391   ; +0x00 el byte de la partitura
	inc ix		;a394
	ld d,a			;a396
	ld e,000h		;a397
	srl d		;a399   ; DE entre 64
	rr e		;a39b
	srl d		;a39d
	rr e		;a39f
	ret			;a3a1
pon_tempo_4:		; El tempo
	ld hl,0d506h		;a3a2   ; 0xD506 tempo
	ld a,(ix+000h)		;a3a5   ; +0x00 el byte de la partitura
	inc ix		;a3a8
	ld (hl),a			;a3aa
	inc hl			;a3ab
	ld a,(ix+000h)		;a3ac   ; +0x00 el byte de la partitura
	inc ix		;a3af
	ld (hl),a			;a3b1
	jp paso_4		;a3b2   ; paso_4: Lee ordenes y notas hasta la espera
pon_instrumento_4:		; El instrumento de una voz
	ld hl,0d50bh		;a3b5   ; 0xD50B instrumento
	call pon_valor_4		;a3b8   ; pon_valor_4: Numero de voz y valor
	ld a,(0c040h)		;a3bb   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a3be
	jr z,instrumento_4		;a3bf   ; instrumento_4: Sin MSX-MUSIC
	jp paso_4		;a3c1   ; paso_4: Lee ordenes y notas hasta la espera
pon_valor_4:		; Numero de voz y valor
	ld a,(ix+000h)		;a3c4   ; +0x00 el byte de la partitura
	inc ix		;a3c7
	ld b,a			;a3c9
	ld a,b			;a3ca
	ld (0d508h),a		;a3cb   ; 0xD508 voz
	ld a,(ix+000h)		;a3ce   ; +0x00 el byte de la partitura
	inc ix		;a3d1
	jp pon_voz_4		;a3d3   ; pon_voz_4: Guarda el byte
instrumento_4:		; Sin MSX-MUSIC: las ordenes del instrumento, para el PSG
	call sin_instrumento_4		;a3d6   ; sin_instrumento_4: Ninguno
	ld hl,0d50bh		;a3d9   ; 0xD50B instrumento
	call lee_voz_4		;a3dc   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld h,000h		;a3df   ; HL = A
	ld l,a			;a3e1
	add hl,hl			;a3e2   ; x2
	ld de,0a94bh		;a3e3
	add hl,de			;a3e6
	ld e,(hl)			;a3e7
	inc hl			;a3e8
	ld d,(hl)			;a3e9
instrumento_orden_4:		; 1, la envolvente; 2, el vibrato
	ld a,(de)			;a3ea
	inc de			;a3eb
	cp 001h		;a3ec
	jr z,pon_envolvente_4		;a3ee   ; pon_envolvente_4: Tres bytes
	cp 002h		;a3f0
	jr z,pon_vibrato_4		;a3f2   ; pon_vibrato_4: Retraso, velocidad y ancho
	jp paso_4		;a3f4   ; paso_4: Lee ordenes y notas hasta la espera
pon_envolvente_4:		; Tres bytes: volumen, subida y bajada
	xor a			;a3f7
	ld hl,0d574h		;a3f8   ; 0xD574 envolvente: fase
	call pon_voz_4		;a3fb   ; pon_voz_4: Guarda el byte
	ld a,(de)			;a3fe
	inc de			;a3ff
	ld h,000h		;a400   ; HL = A
	ld l,a			;a402
	push hl			;a403
	pop bc			;a404
	add hl,hl			;a405   ; x2
	add hl,bc			;a406
	ld bc,0a96bh		;a407
	add hl,bc			;a40a
	ld b,(hl)			;a40b
	inc hl			;a40c
	push hl			;a40d
	ld hl,0d512h		;a40e   ; 0xD512 volumen
	call lee_voz_4		;a411   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d551h		;a414   ; 0xD551 envolvente: tope
	call pon_voz_4		;a417   ; pon_voz_4: Guarda el byte
	ld h,000h		;a41a
	ld l,b			;a41c
	call por16_4		;a41d   ; por16_4: HL x 16
	ld d,000h		;a420   ; DE = A
	ld e,a			;a422
	add hl,de			;a423
	ld de,0a84bh		;a424
	add hl,de			;a427
	ld a,(hl)			;a428
	ld hl,0d54ah		;a429   ; 0xD54A envolvente: volumen inicial
	call pon_voz_4		;a42c   ; pon_voz_4: Guarda el byte
	pop hl			;a42f
	ld a,(hl)			;a430
	inc hl			;a431
	push hl			;a432
	ld hl,0d558h		;a433   ; 0xD558 envolvente: subida
	call pon_voz_4		;a436   ; pon_voz_4: Guarda el byte
	pop hl			;a439
	ld a,(hl)			;a43a
	ld hl,0d55fh		;a43b   ; 0xD55F envolvente: bajada
	call pon_voz_4		;a43e   ; pon_voz_4: Guarda el byte
	jr instrumento_orden_4		;a441   ; instrumento_orden_4: 1, la envolvente
pon_vibrato_4:		; Retraso, velocidad y ancho
	xor a			;a443
	ld hl,0d59eh		;a444   ; 0xD59E vibrato: fase
	call pon_voz_4		;a447   ; pon_voz_4: Guarda el byte
	ld a,(de)			;a44a
	inc de			;a44b
	ld hl,0d57bh		;a44c   ; 0xD57B vibrato: retraso
	call pon_voz_4		;a44f   ; pon_voz_4: Guarda el byte
	ld a,(de)			;a452
	inc de			;a453
	ld hl,0d582h		;a454   ; 0xD582 vibrato: velocidad
	call pon_voz_4		;a457   ; pon_voz_4: Guarda el byte
	ld a,(de)			;a45a
	inc de			;a45b
	ld hl,0d589h		;a45c   ; 0xD589 vibrato: ancho
	call pon_voz_4		;a45f   ; pon_voz_4: Guarda el byte
	jr instrumento_orden_4		;a462   ; instrumento_orden_4: 1, la envolvente
sin_instrumento_4:		; Ninguno
	ld a,0ffh		;a464
	ld hl,0d574h		;a466   ; 0xD574 envolvente: fase
	call pon_voz_4		;a469   ; pon_voz_4: Guarda el byte
	ld hl,0d59eh		;a46c   ; 0xD59E vibrato: fase
	call pon_voz_4		;a46f   ; pon_voz_4: Guarda el byte
	ret			;a472
fin_musica_4:		; 0xFE: calla, y si hay bucle, desde el principio
	xor a			;a473
	ld (0d611h),a		;a474   ; 0xD611 suena musica
	ld (0d508h),a		;a477   ; 0xD508 voz
fin_voz_4:		; Una voz
	call calla_voz_4		;a47a   ; calla_voz_4: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d508h		;a47d   ; 0xD508 voz
	inc (hl)			;a480
	ld a,(hl)			;a481
	cp 007h		;a482
	jr nz,fin_voz_4		;a484   ; fin_voz_4: Una voz
	ld a,(0d612h)		;a486   ; 0xD612 se repite
	or a			;a489
	jr z,fin_musica2_4		;a48a   ; fin_musica2_4: Vuelve
	ld hl,(0d502h)		;a48c   ; 0xD502 principio
	ld (0d500h),hl		;a48f   ; 0xD500 por donde va
	ld hl,00000h		;a492
	ld (0d504h),hl		;a495   ; 0xD504 tiempo
	ld a,001h		;a498
	ld (0d611h),a		;a49a   ; 0xD611 suena musica
	call empieza_voces_4		;a49d   ; empieza_voces_4: Las siete voces
	ld ix,(0d500h)		;a4a0   ; 0xD500 por donde va
	jp paso_4		;a4a4   ; paso_4: Lee ordenes y notas hasta la espera
fin_musica2_4:		; Vuelve
	ret			;a4a7
suelta_4:		; 0x3F: silencio
	call calla_voz_4		;a4a8   ; calla_voz_4: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	jp paso_4		;a4ab   ; paso_4: Lee ordenes y notas hasta la espera
calla_voz_4:		; Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld a,001h		;a4ae
	ld hl,0d56dh		;a4b0   ; 0xD56D callada
	call pon_voz_4		;a4b3   ; pon_voz_4: Guarda el byte
	ld a,(0c040h)		;a4b6   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a4b9
	jr z,calla_voz_psg_4		;a4ba   ; calla_voz_psg_4: En el PSG solo suenan las tres primeras
	call canal_chip_4		;a4bc   ; canal_chip_4: A que canal del chip va esta voz
	cp 006h		;a4bf   ; ¿seis?
	ret z			;a4c1
	ld d,020h		;a4c2   ; 20 a 28: octava y tecla
	call fm_copia_4		;a4c4   ; fm_copia_4: Lee la copia
	and 0efh		;a4c7
	ld e,a			;a4c9
	jp fm_pon_4		;a4ca   ; fm_pon_4: Registro D + canal, valor E
calla_voz_psg_4:		; En el PSG solo suenan las tres primeras
	call canal_chip_4		;a4cd   ; canal_chip_4: A que canal del chip va esta voz
	cp 003h		;a4d0
	ret nc			;a4d2
	add a,008h		;a4d3
	out (0a0h),a		;a4d5   ; registro del PSG
	xor a			;a4d7
	out (0a1h),a		;a4d8   ; a 0
	ret			;a4da
nota_s_4:		; Toca la nota A
	ld (0d50ah),a		;a4db   ; 0xD50A nota
	xor a			;a4de
	ld hl,0d56dh		;a4df   ; 0xD56D callada
	call pon_voz_4		;a4e2   ; pon_voz_4: Guarda el byte
	ld a,(0c040h)		;a4e5   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a4e8
	jr nz,nota_fm_4		;a4e9   ; nota_fm_4: Por el MSX-MUSIC
	call canal_chip_4		;a4eb   ; canal_chip_4: A que canal del chip va esta voz
	cp 003h		;a4ee
	ret nc			;a4f0
	call reinicia_env_4		;a4f1   ; reinicia_env_4: La envolvente, desde el principio
	ld a,007h		;a4f4
	ld e,0b8h		;a4f6
	call psg_escribe_4		;a4f8   ; psg_escribe_4: Registro A, valor E
	ld hl,(0d50ah)		;a4fb   ; 0xD50A nota
	ld h,000h		;a4fe
	add hl,hl			;a500   ; x2
	ld de,0d758h		;a501   ; 0xD758 periodos del PSG
	add hl,de			;a504
	push hl			;a505
	call canal_chip_4		;a506   ; canal_chip_4: A que canal del chip va esta voz
	add a,a			;a509   ; x2
	pop hl			;a50a
	ld e,(hl)			;a50b
	inc hl			;a50c
	ld c,e			;a50d
	call psg_escribe_4		;a50e   ; psg_escribe_4: Registro A, valor E
	inc a			;a511
	ld e,(hl)			;a512
	ld b,e			;a513
	call psg_escribe_4		;a514   ; psg_escribe_4: Registro A, valor E
	ld hl,0d5a5h		;a517   ; 0xD5A5 periodo
	call pon_voz2_4		;a51a   ; pon_voz2_4: Guarda la palabra
	ld hl,0d512h		;a51d   ; 0xD512 volumen
	call lee_voz_4		;a520   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld a,00fh		;a523
	ld e,a			;a525
	call canal_chip_4		;a526   ; canal_chip_4: A que canal del chip va esta voz
	add a,008h		;a529
psg_escribe_4:		; Registro A, valor E
	push af			;a52b
	out (0a0h),a		;a52c   ; registro del PSG
	ld a,e			;a52e
	out (0a1h),a		;a52f   ; su valor
	pop af			;a531
	ret			;a532
reinicia_env_4:		; La envolvente, desde el principio
	ld hl,0d574h		;a533   ; 0xD574 envolvente: fase
	call lee_voz_4		;a536   ; lee_voz_4: El byte de la voz D508 en la lista HL
	inc a			;a539
	jr z,reinicia_vib_4		;a53a   ; reinicia_vib_4: Y el vibrato
	xor a			;a53c
	call pon_voz_4		;a53d   ; pon_voz_4: Guarda el byte
reinicia_vib_4:		; Y el vibrato
	ld hl,0d59eh		;a540   ; 0xD59E vibrato: fase
	call lee_voz_4		;a543   ; lee_voz_4: El byte de la voz D508 en la lista HL
	inc a			;a546
	jr z,reinicia_fin_4		;a547   ; reinicia_fin_4: Vuelve
	xor a			;a549
	call pon_voz_4		;a54a   ; pon_voz_4: Guarda el byte
reinicia_fin_4:		; Vuelve
	ret			;a54d
nota_fm_4:		; Por el MSX-MUSIC: octava y tono de las tablas de D680, tecla e instrumento
	call canal_chip_4		;a54e   ; canal_chip_4: A que canal del chip va esta voz
	cp 006h		;a551   ; ¿seis?
	jr z,tambor_s_4		;a553   ; tambor_s_4: La voz 6 son los tambores
	ld hl,(0d50ah)		;a555   ; 0xD50A nota
	ld h,000h		;a558
	add hl,hl			;a55a   ; x2
	ld de,0d680h		;a55b   ; 0xD680 nota a octava y tono
	add hl,de			;a55e
	ld b,(hl)			;a55f
	inc hl			;a560
	ld l,(hl)			;a561
	ld h,000h		;a562
	add hl,hl			;a564   ; x2
	ld de,0d740h		;a565   ; 0xD740 los doce tonos
	add hl,de			;a568
	ld a,(hl)			;a569
	inc hl			;a56a
	ld d,010h		;a56b   ; registros 10 a 18: tono
	ld e,a			;a56d
	call fm_pon_4		;a56e   ; fm_pon_4: Registro D + canal, valor E
	ld a,(hl)			;a571
	sla b		;a572
	or b			;a574
	push af			;a575
	ld d,020h		;a576   ; 20 a 28: octava y tecla
	ld e,a			;a578
	call fm_pon_4		;a579   ; fm_pon_4: Registro D + canal, valor E
	pop af			;a57c
	or 010h		;a57d
	ld d,020h		;a57f   ; 20 a 28: octava y tecla
	ld e,a			;a581
	call fm_pon_4		;a582   ; fm_pon_4: Registro D + canal, valor E
	ld hl,0d50bh		;a585   ; 0xD50B instrumento
	call lee_voz_4		;a588   ; lee_voz_4: El byte de la voz D508 en la lista HL
	sla a		;a58b   ; x2
	sla a		;a58d   ; x4
	sla a		;a58f   ; x8
	sla a		;a591   ; x16
	ld b,a			;a593
	ld hl,0d512h		;a594   ; 0xD512 volumen
	call lee_voz_4		;a597   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld c,a			;a59a
	ld hl,0d543h		;a59b   ; 0xD543 volumen que se suma
	call lee_voz_4		;a59e   ; lee_voz_4: El byte de la voz D508 en la lista HL
	add a,c			;a5a1
	and 00fh		;a5a2   ; 0 a 15
	ld c,a			;a5a4
	xor a			;a5a5
	call pon_voz_4		;a5a6   ; pon_voz_4: Guarda el byte
	ld a,00fh		;a5a9
	sub c			;a5ab
	or b			;a5ac
	ld d,030h		;a5ad   ; 30 a 38: instrumento y volumen
	ld e,a			;a5af
	jp fm_pon_4		;a5b0   ; fm_pon_4: Registro D + canal, valor E
tambor_s_4:		; La voz 6 son los tambores: cual, segun la nota
	ld hl,0d512h		;a5b3   ; 0xD512 volumen
	call lee_voz_4		;a5b6   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld c,a			;a5b9
	ld hl,0d543h		;a5ba   ; 0xD543 volumen que se suma
	call lee_voz_4		;a5bd   ; lee_voz_4: El byte de la voz D508 en la lista HL
	add a,c			;a5c0
	push af			;a5c1
	xor a			;a5c2
	call pon_voz_4		;a5c3   ; pon_voz_4: Guarda el byte
	pop af			;a5c6
	and 00fh		;a5c7   ; 0 a 15
	neg		;a5c9   ; cambia el signo
	add a,00fh		;a5cb
	ld c,a			;a5cd
	sla a		;a5ce   ; x2
	sla a		;a5d0   ; x4
	sla a		;a5d2   ; x8
	sla a		;a5d4   ; x16
	ld b,a			;a5d6
	ld a,(0d50ah)		;a5d7   ; 0xD50A nota
	cp 02dh		;a5da
	jr z,tambor_plato_4		;a5dc   ; tambor_plato_4: Charles
	cp 028h		;a5de   ; ¿recto?
	jp z,tambor_caja_4		;a5e0   ; tambor_caja_4: Caja
	cp 021h		;a5e3
	jr z,tambor_bombo_4		;a5e5   ; tambor_bombo_4: Bombo
	cp 02fh		;a5e7   ; ¿la barra?
	jp z,tambor_plato2_4		;a5e9   ; tambor_plato2_4: Plato
	ld a,(0d5d8h)		;a5ec   ; 0xD5D8 tambores: registro 0E
	and 0fbh		;a5ef
	ld (0d5d8h),a		;a5f1   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a5f4
	ld a,00eh		;a5f5
	call fm_escribe_4		;a5f7   ; fm_escribe_4: Registro A, valor E
	ld hl,0d5d7h		;a5fa   ; 0xD5D7 volumen de tambor y plato
	ld a,(hl)			;a5fd
	and 00fh		;a5fe   ; 0 a 15
	or b			;a600
	ld (hl),a			;a601
	ld e,a			;a602
	ld a,038h		;a603
	call fm_escribe_4		;a605   ; fm_escribe_4: Registro A, valor E
	ld a,(0d5d8h)		;a608   ; 0xD5D8 tambores: registro 0E
	or 004h		;a60b
	ld (0d5d8h),a		;a60d   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a610
	ld a,00eh		;a611
	call fm_escribe_4		;a613   ; fm_escribe_4: Registro A, valor E
	ret			;a616
tambor_plato_4:		; Charles: volumen, y suelta y aprieta su bit
	ld a,(0d5d8h)		;a617   ; 0xD5D8 tambores: registro 0E
	and 0feh		;a61a
	ld (0d5d8h),a		;a61c   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a61f
	ld a,00eh		;a620
	call fm_escribe_4		;a622   ; fm_escribe_4: Registro A, valor E
	ld hl,0d5d6h		;a625   ; 0xD5D6 volumen de caja y charles
	ld a,(hl)			;a628
	and 00fh		;a629   ; 0 a 15
	or b			;a62b
	ld (hl),a			;a62c
	ld e,a			;a62d
	ld a,037h		;a62e
	call fm_escribe_4		;a630   ; fm_escribe_4: Registro A, valor E
	ld a,(0d5d8h)		;a633   ; 0xD5D8 tambores: registro 0E
	or 001h		;a636
	ld (0d5d8h),a		;a638   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a63b
	ld a,00eh		;a63c
	call fm_escribe_4		;a63e   ; fm_escribe_4: Registro A, valor E
	ret			;a641
tambor_bombo_4:		; Bombo
	ld a,(0d5d8h)		;a642   ; 0xD5D8 tambores: registro 0E
	and 0efh		;a645
	ld (0d5d8h),a		;a647   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a64a
	ld a,00eh		;a64b
	call fm_escribe_4		;a64d   ; fm_escribe_4: Registro A, valor E
	ld e,c			;a650
	ld a,036h		;a651
	call fm_escribe_4		;a653   ; fm_escribe_4: Registro A, valor E
	ld a,(0d5d8h)		;a656   ; 0xD5D8 tambores: registro 0E
	or 010h		;a659
	ld (0d5d8h),a		;a65b   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a65e
	ld a,00eh		;a65f
	call fm_escribe_4		;a661   ; fm_escribe_4: Registro A, valor E
	ret			;a664
tambor_caja_4:		; Caja
	ld a,(0d5d8h)		;a665   ; 0xD5D8 tambores: registro 0E
	and 0f7h		;a668
	ld (0d5d8h),a		;a66a   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a66d
	ld a,00eh		;a66e
	call fm_escribe_4		;a670   ; fm_escribe_4: Registro A, valor E
	ld hl,0d5d6h		;a673   ; 0xD5D6 volumen de caja y charles
	ld a,(hl)			;a676
	and 0f0h		;a677   ; los cuatro bits de arriba
	or c			;a679
	ld (hl),a			;a67a
	ld e,a			;a67b
	ld a,037h		;a67c
	call fm_escribe_4		;a67e   ; fm_escribe_4: Registro A, valor E
	ld a,(0d5d8h)		;a681   ; 0xD5D8 tambores: registro 0E
	or 008h		;a684
	ld (0d5d8h),a		;a686   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a689
	ld a,00eh		;a68a
	call fm_escribe_4		;a68c   ; fm_escribe_4: Registro A, valor E
	ret			;a68f
tambor_plato2_4:		; Plato
	ld a,(0d5d8h)		;a690   ; 0xD5D8 tambores: registro 0E
	and 0fdh		;a693
	ld (0d5d8h),a		;a695   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a698
	ld a,00eh		;a699
	call fm_escribe_4		;a69b   ; fm_escribe_4: Registro A, valor E
	ld hl,0d5d7h		;a69e   ; 0xD5D7 volumen de tambor y plato
	ld a,(hl)			;a6a1
	and 0f0h		;a6a2   ; los cuatro bits de arriba
	or c			;a6a4
	ld (hl),a			;a6a5
	ld e,a			;a6a6
	ld a,038h		;a6a7
	call fm_escribe_4		;a6a9   ; fm_escribe_4: Registro A, valor E
	ld a,(0d5d8h)		;a6ac   ; 0xD5D8 tambores: registro 0E
	or 002h		;a6af
	ld (0d5d8h),a		;a6b1   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a6b4
	ld a,00eh		;a6b5
	call fm_escribe_4		;a6b7   ; fm_escribe_4: Registro A, valor E
	ret			;a6ba
envolventes_4:		; Solo sin MSX-MUSIC
	ld a,(0c040h)		;a6bb   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a6be
	ret nz			;a6bf
	xor a			;a6c0
	ld (0d508h),a		;a6c1   ; 0xD508 voz
envolvente_4:		; Una voz que este sonando
	ld hl,0d56dh		;a6c4   ; 0xD56D callada
	call lee_voz_4		;a6c7   ; lee_voz_4: El byte de la voz D508 en la lista HL
	or a			;a6ca
	jr nz,envolvente_otra_4		;a6cb   ; envolvente_otra_4: La siguiente
	ld hl,0d527h		;a6cd   ; 0xD527 canal del chip
	call lee_voz_4		;a6d0   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp 003h		;a6d3
	jr nc,envolvente_otra_4		;a6d5   ; envolvente_otra_4: La siguiente
	call volumen_s_4		;a6d7   ; volumen_s_4: Volumen
	call vibrato_s_4		;a6da   ; vibrato_s_4: Vibrato
envolvente_otra_4:		; La siguiente
	ld hl,0d508h		;a6dd   ; 0xD508 voz
	inc (hl)			;a6e0
	ld a,(hl)			;a6e1
	cp 007h		;a6e2
	jr nz,envolvente_4		;a6e4   ; envolvente_4: Una voz que este sonando
	ret			;a6e6
volumen_s_4:		; Volumen: arranca, sube hasta el tope y baja hasta 0
	ld hl,0d574h		;a6e7   ; 0xD574 envolvente: fase
	call lee_voz_4		;a6ea   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp 001h		;a6ed
	jr z,volumen_sube_4		;a6ef   ; volumen_sube_4: Subiendo
	cp 002h		;a6f1
	jr z,volumen_baja_4		;a6f3   ; volumen_baja_4: Bajando
	ld hl,0d54ah		;a6f5   ; 0xD54A envolvente: volumen inicial
	call lee_voz_4		;a6f8   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d512h		;a6fb   ; 0xD512 volumen
	call pon_voz_4		;a6fe   ; pon_voz_4: Guarda el byte
	call volumen_pon_4		;a701   ; volumen_pon_4: Lo escribe
	ld hl,0d574h		;a704   ; 0xD574 envolvente: fase
	call sube_voz_4		;a707   ; sube_voz_4: Le suma uno
	xor a			;a70a
	ld hl,0d566h		;a70b   ; 0xD566 envolvente: cuenta
	jp pon_voz_4		;a70e   ; pon_voz_4: Guarda el byte
volumen_sube_4:		; Subiendo
	ld hl,0d558h		;a711   ; 0xD558 envolvente: subida
	call lee_voz_4		;a714   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld b,a			;a717
	ld hl,0d566h		;a718   ; 0xD566 envolvente: cuenta
	call sube_voz_4		;a71b   ; sube_voz_4: Le suma uno
	cp b			;a71e
	ret nz			;a71f
	xor a			;a720
	call pon_voz_4		;a721   ; pon_voz_4: Guarda el byte
	ld hl,0d512h		;a724   ; 0xD512 volumen
	call sube_voz_4		;a727   ; sube_voz_4: Le suma uno
	ld e,a			;a72a
	call volumen_pon_4		;a72b   ; volumen_pon_4: Lo escribe
	ld hl,0d551h		;a72e   ; 0xD551 envolvente: tope
	call lee_voz_4		;a731   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp e			;a734
	ret nz			;a735
	ld hl,0d574h		;a736   ; 0xD574 envolvente: fase
	call sube_voz_4		;a739   ; sube_voz_4: Le suma uno
volumen_baja_4:		; Bajando
	ld hl,0d55fh		;a73c   ; 0xD55F envolvente: bajada
	call lee_voz_4		;a73f   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld b,a			;a742
	ld hl,0d566h		;a743   ; 0xD566 envolvente: cuenta
	call lee_voz_4		;a746   ; lee_voz_4: El byte de la voz D508 en la lista HL
	inc a			;a749
	call pon_voz_4		;a74a   ; pon_voz_4: Guarda el byte
	cp b			;a74d
	ret nz			;a74e
	xor a			;a74f
	call pon_voz_4		;a750   ; pon_voz_4: Guarda el byte
	ld hl,0d512h		;a753   ; 0xD512 volumen
	call lee_voz_4		;a756   ; lee_voz_4: El byte de la voz D508 en la lista HL
	or a			;a759
	ret z			;a75a   ; nada que hacer
	dec a			;a75b
	call pon_voz_4		;a75c   ; pon_voz_4: Guarda el byte
volumen_pon_4:		; Lo escribe
	push af			;a75f
	push de			;a760
	push hl			;a761
	and 00fh		;a762   ; 0 a 15
	ld e,a			;a764
	call canal_chip_4		;a765   ; canal_chip_4: A que canal del chip va esta voz
	add a,008h		;a768
	out (0a0h),a		;a76a   ; registro del PSG
	ld a,e			;a76c
	out (0a1h),a		;a76d   ; su valor
	pop hl			;a76f
	pop de			;a770
	pop af			;a771
	ret			;a772
vibrato_s_4:		; Vibrato: espera, sube el periodo y lo baja
	ld hl,0d59eh		;a773   ; 0xD59E vibrato: fase
	call lee_voz_4		;a776   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp 001h		;a779
	jr z,vibrato_espera_4		;a77b   ; vibrato_espera_4: El retraso
	cp 002h		;a77d
	jr z,vibrato_mas_4		;a77f   ; vibrato_mas_4: Subiendo
	cp 003h		;a781
	jr z,vibrato_menos_4		;a783   ; vibrato_menos_4: Bajando
	ld hl,0d57bh		;a785   ; 0xD57B vibrato: retraso
	call lee_voz_4		;a788   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a78b   ; 0xD597 vibrato: cuenta
	call pon_voz_4		;a78e   ; pon_voz_4: Guarda el byte
	ld hl,0d59eh		;a791   ; 0xD59E vibrato: fase
	jp sube_voz_4		;a794   ; sube_voz_4: Le suma uno
vibrato_espera_4:		; El retraso
	ld hl,0d597h		;a797   ; 0xD597 vibrato: cuenta
	call baja_voz_4		;a79a   ; baja_voz_4: Le quita uno
	or a			;a79d
	ret nz			;a79e
	ld hl,0d59eh		;a79f   ; 0xD59E vibrato: fase
	call sube_voz_4		;a7a2   ; sube_voz_4: Le suma uno
	ld hl,0d582h		;a7a5   ; 0xD582 vibrato: velocidad
	call lee_voz_4		;a7a8   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a7ab   ; 0xD597 vibrato: cuenta
	call pon_voz_4		;a7ae   ; pon_voz_4: Guarda el byte
	xor a			;a7b1
	ld hl,0d590h		;a7b2   ; 0xD590 vibrato: paso
	jp pon_voz_4		;a7b5   ; pon_voz_4: Guarda el byte
vibrato_mas_4:		; Subiendo
	ld hl,0d597h		;a7b8   ; 0xD597 vibrato: cuenta
	call baja_voz_4		;a7bb   ; baja_voz_4: Le quita uno
	or a			;a7be
	ret nz			;a7bf
	ld hl,0d582h		;a7c0   ; 0xD582 vibrato: velocidad
	call lee_voz_4		;a7c3   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a7c6   ; 0xD597 vibrato: cuenta
	call pon_voz_4		;a7c9   ; pon_voz_4: Guarda el byte
	ld hl,0d5a5h		;a7cc   ; 0xD5A5 periodo
	call lee_voz2_4		;a7cf   ; lee_voz2_4: La palabra
	inc bc			;a7d2
	call pon_voz2_4		;a7d3   ; pon_voz2_4: Guarda la palabra
	call periodo_pon_4		;a7d6   ; periodo_pon_4: Escribe el periodo
	ld hl,0d590h		;a7d9   ; 0xD590 vibrato: paso
	call sube_voz_4		;a7dc   ; sube_voz_4: Le suma uno
	ld b,a			;a7df
	ld hl,0d589h		;a7e0   ; 0xD589 vibrato: ancho
	call lee_voz_4		;a7e3   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp b			;a7e6
	ret nz			;a7e7
	xor a			;a7e8
	ld hl,0d590h		;a7e9   ; 0xD590 vibrato: paso
	call pon_voz_4		;a7ec   ; pon_voz_4: Guarda el byte
	ld hl,0d59eh		;a7ef   ; 0xD59E vibrato: fase
	jp sube_voz_4		;a7f2   ; sube_voz_4: Le suma uno
vibrato_menos_4:		; Bajando
	ld hl,0d597h		;a7f5   ; 0xD597 vibrato: cuenta
	call baja_voz_4		;a7f8   ; baja_voz_4: Le quita uno
	or a			;a7fb
	ret nz			;a7fc
	ld hl,0d582h		;a7fd   ; 0xD582 vibrato: velocidad
	call lee_voz_4		;a800   ; lee_voz_4: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a803   ; 0xD597 vibrato: cuenta
	call pon_voz_4		;a806   ; pon_voz_4: Guarda el byte
	ld hl,0d5a5h		;a809   ; 0xD5A5 periodo
	call lee_voz2_4		;a80c   ; lee_voz2_4: La palabra
	dec bc			;a80f
	call pon_voz2_4		;a810   ; pon_voz2_4: Guarda la palabra
	call periodo_pon_4		;a813   ; periodo_pon_4: Escribe el periodo
	ld hl,0d590h		;a816   ; 0xD590 vibrato: paso
	call sube_voz_4		;a819   ; sube_voz_4: Le suma uno
	ld b,a			;a81c
	ld hl,0d589h		;a81d   ; 0xD589 vibrato: ancho
	call lee_voz_4		;a820   ; lee_voz_4: El byte de la voz D508 en la lista HL
	cp b			;a823
	ret nz			;a824
	xor a			;a825
	ld hl,0d590h		;a826   ; 0xD590 vibrato: paso
	call pon_voz_4		;a829   ; pon_voz_4: Guarda el byte
	ld hl,0d59eh		;a82c   ; 0xD59E vibrato: fase
	jp baja_voz_4		;a82f   ; baja_voz_4: Le quita uno
periodo_pon_4:		; Escribe el periodo
	call canal_chip_4		;a832   ; canal_chip_4: A que canal del chip va esta voz
	add a,a			;a835   ; x2
	ld e,c			;a836
	push af			;a837
	out (0a0h),a		;a838   ; registro del PSG
	ld a,e			;a83a
	out (0a1h),a		;a83b   ; su valor
	pop af			;a83d
	inc a			;a83e
	ld e,b			;a83f
	out (0a0h),a		;a840   ; registro del PSG
	ld a,e			;a842
	out (0a1h),a		;a843   ; su valor
	ret			;a845
por16_4:		; HL x 16
	add hl,hl			;a846   ; x2
	add hl,hl			;a847   ; x4
	add hl,hl			;a848   ; x8
	add hl,hl			;a849   ; x16
	ret			;a84a

; ----------------------------------------------------------------------
; DATOS volumenes_s_4: Volumen por volumen: 16 x 16
;   0xa84b..0xa94b  (256 bytes)
DATA_volumenes_s_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a84b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; a85b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,002h	; a86b  ................
	defb 000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,003h	; a87b  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,004h	; a88b  ................
	defb 000h,000h,000h,001h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h	; a89b  ................
	defb 000h,000h,000h,001h,001h,002h,002h,002h,003h,003h,004h,004h,004h,005h,005h,006h	; a8ab  ................
	defb 000h,000h,000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h,006h,007h	; a8bb  ................
	defb 000h,000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h,006h,007h,008h	; a8cb  ................
	defb 000h,000h,001h,001h,002h,003h,003h,004h,004h,005h,006h,006h,007h,007h,008h,009h	; a8db  ................
	defb 000h,000h,001h,002h,002h,003h,004h,004h,005h,006h,006h,007h,008h,008h,009h,00ah	; a8eb  ................
	defb 000h,000h,001h,002h,002h,003h,004h,005h,005h,006h,007h,008h,008h,009h,00ah,00bh	; a8fb  ................
	defb 000h,000h,001h,002h,003h,004h,004h,005h,006h,007h,008h,008h,009h,00ah,00bh,00ch	; a90b  ................
	defb 000h,000h,001h,002h,003h,004h,005h,006h,006h,007h,008h,009h,00ah,00bh,00ch,00dh	; a91b  ................
	defb 000h,000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh	; a92b  ................
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; a93b  ................

; ----------------------------------------------------------------------
; DATOS p_instr_4: Los instrumentos del PSG: 16 punteros
;   0xa94b..0xa96b  (32 bytes)
DATA_p_instr_4:
	defw 0a971h,0a971h,0a971h,0a971h,0a971h,0a971h,0a971h,0a971h	; a94b
	defw 0a971h,0a971h,0a971h,0a971h,0a971h,0a978h,0a978h,0a978h	; a95b

; ----------------------------------------------------------------------
; DATOS envs_4: Dos envolventes: tope, subida y bajada
;   0xa96b..0xa971  (6 bytes)
DATA_envs_4:
	defb 00eh,004h,005h	; a96b
	defb 00dh,008h,002h	; a96e

; ----------------------------------------------------------------------
; DATOS instrs_4: Sus ordenes: 1, envolvente; 2, vibrato; 0, fin
;   0xa971..0xa982  (17 bytes)
DATA_instrs_4:
	defb 001h,000h,002h,008h,002h,002h,000h,001h,001h,000h,078h,0a1h,021h,0f2h,0d5h,0c3h	; a971  ..........x.!...
	defb 096h	; a981

; ----------------------------------------------------------------------
; DATOS resto_a982_4: Un trozo del motor ensamblado antes. Nadie lo lee
;   0xa982..0xaa00  (126 bytes)
DATA_resto_a982_4:
	defb 0a1h,021h,0ebh,0d5h,0cdh,09ch,0a1h,0b7h,0c0h,021h,0d6h,0d5h,0cdh,059h,0a1h,021h	; a982  .!.......!...Y.!
	defb 0ebh,0d5h,0cdh,078h,0a1h,021h,012h,0d5h,0cdh,059h,0a1h,0feh,00fh,030h,007h,03ch	; a992  ...x.!...Y...0.<
	defb 0cdh,078h,0a1h,0cdh,0d0h,0a7h,021h,0e4h,0d5h,0cdh,096h,0a1h,047h,021h,0ddh,0d5h	; a9a2  .x....!.....G!..
	defb 0cdh,059h,0a1h,0b8h,0c0h,0afh,021h,0e4h,0d5h,0cdh,078h,0a1h,021h,0f2h,0d5h,0c3h	; a9b2  .Y....!...x.!...
	defb 09ch,0a1h,029h,029h,029h,029h,0c9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh	; a9c2  ..))))..........
	defb 0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh	; a9d2  ................
	defb 0a9h,0fah,0a9h,0fah,0a9h,0fah,0a9h,00eh,008h,004h,00eh,005h,006h,001h,000h,002h	; a9e2  ................
	defb 008h,002h,002h,004h,008h,002h,002h,000h,001h,001h,000h,000h,000h,000h	; a9f2  ..............

; ----------------------------------------------------------------------
; DATOS p_musicas_4: Donde empieza cada musica
;   0xaa00..0xaa04  (4 bytes)
DATA_p_musicas_4:
	defb 004h,0aah,091h,0b3h	; aa00

; ----------------------------------------------------------------------
; DATOS musica_4_0: La partitura: bits 7 y 6 a 1, orden; si no, voz y nota.
;   C0, espera; FE, fin
;   0xaa04..0xb391  (2445 bytes)
DATA_musica_4_0:
	defb 0fbh,0f6h,000h,000h,0f3h,000h,00fh,0f2h,000h,007h,0f1h,004h,001h,080h,03fh,0f6h	; aa04  ..............?.
	defb 001h,001h,0f3h,001h,00eh,0f2h,001h,00ch,0f4h,001h,00ch,081h,017h,0f6h,002h,003h	; aa14  ................
	defb 0f3h,002h,00eh,0f2h,002h,007h,082h,03fh,0f6h,003h,002h,0f3h,003h,00fh,0f2h,003h	; aa24  .......?........
	defb 00fh,0f4h,003h,0f4h,083h,007h,0f6h,004h,006h,0f3h,004h,00ch,084h,015h,0f6h,005h	; aa34  ................
	defb 006h,0f3h,005h,00eh,0f6h,006h,006h,0f3h,006h,00fh,086h,009h,0c0h,00ch,081h,017h	; aa44  ................
	defb 0c0h,00ch,081h,019h,083h,007h,084h,015h,0c0h,00ch,081h,019h,0c0h,00ch,080h,023h	; aa54  ...............#
	defb 081h,01ah,082h,01fh,083h,007h,084h,015h,085h,010h,0c0h,00ch,081h,01ah,0c0h,00ch	; aa64  ................
	defb 081h,017h,083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,017h,0c0h,00ch,081h,019h	; aa74  ................
	defb 083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,019h,0c0h,00ch,080h,01fh,081h,01ah	; aa84  ................
	defb 082h,01ch,083h,007h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,017h,083h,007h	; aa94  ................
	defb 084h,015h,085h,010h,0c0h,00ch,081h,017h,0c0h,00ch,081h,019h,083h,007h,084h,015h	; aaa4  ................
	defb 0c0h,00ch,081h,019h,0c0h,00ch,080h,028h,081h,01ah,082h,025h,083h,007h,084h,015h	; aab4  .......(...%....
	defb 086h,009h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,017h,083h,007h,084h,015h,0c0h,00ch	; aac4  ................
	defb 081h,017h,0c0h,00ch,081h,019h,083h,007h,084h,015h,085h,010h,0c0h,00ch,081h,019h	; aad4  ................
	defb 0c0h,00ch,080h,026h,081h,01ah,082h,023h,083h,007h,084h,015h,086h,009h,0c0h,00ch	; aae4  ...&...#........
	defb 081h,01ah,0c0h,00ch,081h,017h,083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,017h	; aaf4  ................
	defb 0c0h,00ch,080h,025h,081h,019h,082h,021h,083h,007h,084h,015h,0c0h,00ch,081h,019h	; ab04  ...%...!........
	defb 0c0h,00ch,080h,023h,081h,01ah,082h,01fh,083h,007h,084h,015h,085h,010h,0c0h,00ch	; ab14  ...#............
	defb 081h,01ah,0c0h,00ch,080h,021h,081h,017h,082h,01eh,083h,006h,084h,015h,0c0h,00ch	; ab24  .....!..........
	defb 081h,017h,0c0h,00ch,081h,019h,084h,015h,086h,009h,0c0h,00ch,081h,019h,0c0h,00ch	; ab34  ................
	defb 081h,01ah,083h,006h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,01ch,083h,006h	; ab44  ................
	defb 084h,015h,085h,010h,0c0h,00ch,081h,01ch,0c0h,00ch,081h,019h,083h,006h,084h,015h	; ab54  ................
	defb 086h,009h,0c0h,00ch,081h,019h,0c0h,00ch,081h,01ah,083h,006h,084h,015h,086h,009h	; ab64  ................
	defb 0c0h,00ch,081h,01ah,0c0h,00ch,081h,01ch,083h,006h,084h,015h,0c0h,00ch,081h,01ch	; ab74  ................
	defb 0c0h,00ch,081h,019h,083h,006h,084h,015h,085h,010h,0c0h,00ch,081h,019h,0c0h,00ch	; ab84  ................
	defb 081h,01ah,083h,006h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,01ch,083h,006h	; ab94  ................
	defb 084h,015h,086h,009h,0c0h,00ch,081h,01ch,0c0h,00ch,081h,019h,083h,006h,084h,015h	; aba4  ................
	defb 0c0h,00ch,081h,019h,0c0h,00ch,081h,01ah,083h,006h,084h,015h,085h,010h,0c0h,00ch	; abb4  ................
	defb 081h,01ah,0c0h,00ch,081h,01ch,083h,006h,084h,015h,086h,009h,0c0h,00ch,081h,01ch	; abc4  ................
	defb 0c0h,00ch,081h,01eh,083h,006h,084h,015h,086h,009h,0c0h,00ch,081h,01eh,0c0h,00ch	; abd4  ................
	defb 081h,01ch,083h,006h,084h,015h,0c0h,00ch,081h,01ch,0c0h,00ch,081h,01ah,083h,006h	; abe4  ................
	defb 084h,015h,085h,010h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,019h,083h,007h,084h,015h	; abf4  ................
	defb 0c0h,00ch,081h,019h,0c0h,00ch,080h,03fh,081h,017h,082h,03fh,084h,015h,086h,009h	; ac04  .......?...?....
	defb 0c0h,00ch,081h,017h,0c0h,00ch,081h,019h,083h,007h,084h,015h,0c0h,00ch,081h,019h	; ac14  ................
	defb 0c0h,00ch,080h,023h,081h,01ah,082h,01fh,083h,007h,084h,015h,085h,010h,0c0h,00ch	; ac24  ...#............
	defb 081h,01ah,0c0h,00ch,081h,017h,083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,017h	; ac34  ................
	defb 0c0h,00ch,081h,019h,083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,019h,0c0h,00ch	; ac44  ................
	defb 080h,01fh,081h,01ah,082h,01ch,083h,007h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch	; ac54  ................
	defb 081h,017h,083h,007h,084h,015h,085h,010h,0c0h,00ch,081h,017h,0c0h,00ch,081h,019h	; ac64  ................
	defb 083h,007h,084h,015h,0c0h,00ch,081h,019h,0c0h,00ch,080h,028h,081h,01ah,082h,025h	; ac74  ...........(...%
	defb 083h,007h,084h,015h,086h,009h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,017h,083h,007h	; ac84  ................
	defb 084h,015h,0c0h,00ch,081h,017h,0c0h,00ch,081h,019h,083h,007h,084h,015h,085h,010h	; ac94  ................
	defb 0c0h,00ch,081h,019h,0c0h,00ch,080h,026h,081h,01ah,082h,023h,083h,007h,084h,015h	; aca4  .......&...#....
	defb 086h,009h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,017h,083h,007h,084h,015h,086h,009h	; acb4  ................
	defb 0c0h,00ch,081h,017h,0c0h,00ch,080h,026h,081h,019h,082h,023h,083h,007h,084h,015h	; acc4  .......&...#....
	defb 0c0h,00ch,081h,019h,0c0h,00ch,080h,028h,081h,01ah,082h,025h,083h,007h,084h,015h	; acd4  .......(...%....
	defb 085h,010h,0c0h,00ch,081h,01ah,0c0h,00ch,080h,02ah,081h,017h,082h,026h,083h,006h	; ace4  .........*...&..
	defb 084h,015h,0c0h,00ch,081h,017h,0c0h,00ch,081h,019h,084h,015h,086h,009h,0c0h,00ch	; acf4  ................
	defb 081h,019h,0c0h,00ch,081h,01ah,083h,006h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch	; ad04  ................
	defb 081h,01ch,083h,006h,084h,015h,085h,010h,0c0h,00ch,081h,01ch,0c0h,00ch,081h,019h	; ad14  ................
	defb 083h,006h,084h,015h,086h,009h,0c0h,00ch,081h,019h,0c0h,00ch,081h,01ah,083h,006h	; ad24  ................
	defb 084h,015h,086h,009h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,01ch,083h,006h,084h,015h	; ad34  ................
	defb 0c0h,00ch,081h,01ch,0c0h,00ch,081h,019h,083h,006h,084h,015h,085h,010h,0c0h,00ch	; ad44  ................
	defb 081h,019h,0c0h,00ch,081h,01ah,083h,006h,084h,015h,0c0h,00ch,081h,01ah,0c0h,00ch	; ad54  ................
	defb 081h,01ch,083h,006h,084h,015h,086h,009h,0c0h,00ch,081h,01ch,0c0h,00ch,081h,019h	; ad64  ................
	defb 083h,006h,084h,015h,0c0h,00ch,081h,019h,0c0h,00ch,081h,01ah,083h,006h,084h,015h	; ad74  ................
	defb 085h,010h,0c0h,00ch,081h,01ah,0c0h,00ch,081h,01ch,083h,006h,084h,015h,086h,009h	; ad84  ................
	defb 0c0h,00ch,081h,01ch,0c0h,00ch,080h,026h,081h,01ah,082h,023h,083h,004h,084h,015h	; ad94  .......&...#....
	defb 086h,009h,0c0h,00ch,081h,01ah,0c0h,00ch,080h,028h,081h,019h,082h,025h,083h,006h	; ada4  .........(...%..
	defb 084h,015h,0c0h,00ch,081h,019h,0c0h,00ch,080h,02ah,081h,017h,082h,026h,083h,007h	; adb4  .........*...&..
	defb 084h,015h,085h,010h,0c0h,00ch,081h,017h,0c0h,00ch,080h,026h,081h,015h,082h,023h	; adc4  ...........&...#
	defb 083h,009h,084h,015h,0c0h,00ch,081h,015h,0c0h,00ch,081h,017h,083h,00bh,084h,015h	; add4  ................
	defb 086h,009h,0c0h,018h,081h,017h,083h,00bh,084h,015h,0c0h,018h,081h,01eh,083h,00bh	; ade4  ................
	defb 084h,015h,085h,010h,0c0h,018h,081h,017h,083h,00bh,084h,015h,086h,009h,0c0h,018h	; adf4  ................
	defb 080h,026h,081h,017h,082h,023h,083h,00bh,084h,015h,086h,009h,0c0h,018h,080h,02ah	; ae04  .&...#.........*
	defb 081h,01eh,082h,026h,083h,00bh,084h,015h,0c0h,018h,080h,026h,081h,017h,082h,023h	; ae14  ...&.......&...#
	defb 083h,00bh,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,017h,082h,025h,083h,00dh	; ae24  .........(...%..
	defb 084h,015h,0c0h,018h,081h,015h,084h,015h,086h,009h,0c0h,018h,081h,015h,083h,00dh	; ae34  ................
	defb 084h,015h,0c0h,018h,081h,01ch,083h,00dh,084h,015h,085h,010h,0c0h,018h,081h,015h	; ae44  ................
	defb 083h,00dh,084h,015h,086h,009h,0c0h,018h,080h,025h,081h,015h,082h,021h,083h,00dh	; ae54  .........%...!..
	defb 084h,015h,086h,009h,0c0h,018h,080h,026h,081h,01ch,082h,023h,083h,00dh,084h,015h	; ae64  .......&...#....
	defb 0c0h,018h,080h,028h,081h,015h,082h,025h,083h,00dh,084h,015h,085h,010h,0c0h,018h	; ae74  ...(...%........
	defb 080h,025h,081h,015h,082h,021h,083h,00dh,084h,015h,0c0h,018h,081h,015h,083h,00dh	; ae84  .%...!..........
	defb 084h,015h,086h,009h,0c0h,018h,081h,015h,083h,00dh,084h,015h,0c0h,018h,081h,01ch	; ae94  ................
	defb 083h,00dh,084h,015h,085h,010h,0c0h,018h,081h,015h,083h,00dh,084h,015h,086h,009h	; aea4  ................
	defb 0c0h,018h,080h,025h,081h,015h,082h,021h,083h,00dh,084h,015h,086h,009h,0c0h,018h	; aeb4  ...%...!........
	defb 080h,028h,081h,01ch,082h,025h,083h,00dh,084h,015h,0c0h,018h,080h,025h,081h,015h	; aec4  .(...%.......%..
	defb 082h,021h,083h,00dh,084h,015h,085h,010h,0c0h,018h,080h,026h,081h,015h,082h,023h	; aed4  .!.........&...#
	defb 083h,00eh,084h,015h,0c0h,018h,081h,017h,084h,015h,086h,009h,0c0h,018h,081h,017h	; aee4  ................
	defb 083h,00eh,084h,015h,0c0h,018h,081h,01eh,083h,00eh,084h,015h,085h,010h,0c0h,018h	; aef4  ................
	defb 081h,017h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,017h,083h,00eh,084h,015h	; af04  ................
	defb 086h,009h,0c0h,00ch,086h,009h,0c0h,00ch,081h,01eh,083h,00eh,084h,015h,0c0h,018h	; af14  ................
	defb 081h,017h,083h,00eh,084h,015h,085h,010h,0c0h,018h,081h,017h,083h,00fh,084h,015h	; af24  ................
	defb 0c0h,018h,080h,023h,081h,017h,082h,01fh,083h,00fh,084h,015h,086h,009h,0c0h,018h	; af34  ...#............
	defb 081h,017h,083h,00fh,084h,015h,0c0h,018h,081h,019h,083h,00fh,084h,015h,085h,010h	; af44  ................
	defb 0c0h,018h,081h,017h,083h,00fh,084h,015h,086h,009h,0c0h,018h,081h,01ah,083h,00fh	; af54  ................
	defb 084h,015h,086h,009h,0c0h,018h,080h,02ah,081h,017h,082h,026h,083h,00fh,084h,015h	; af64  .......*...&....
	defb 0c0h,018h,081h,01ch,083h,00fh,084h,015h,085h,010h,0c0h,018h,080h,02bh,081h,017h	; af74  .............+..
	defb 082h,028h,083h,010h,084h,015h,0c0h,018h,081h,017h,084h,015h,086h,009h,0c0h,018h	; af84  .(..............
	defb 081h,017h,083h,010h,084h,015h,0c0h,018h,081h,019h,083h,010h,084h,015h,085h,010h	; af94  ................
	defb 0c0h,018h,080h,02ah,081h,017h,082h,026h,083h,010h,084h,015h,086h,009h,0c0h,018h	; afa4  ...*...&........
	defb 081h,01ah,083h,010h,084h,015h,086h,009h,0c0h,018h,080h,028h,081h,017h,082h,025h	; afb4  ...........(...%
	defb 083h,010h,084h,015h,0c0h,018h,080h,026h,081h,01fh,082h,023h,083h,010h,084h,015h	; afc4  .......&...#....
	defb 085h,010h,0c0h,018h,080h,026h,081h,017h,082h,023h,083h,011h,084h,015h,0c0h,018h	; afd4  .....&...#......
	defb 081h,017h,084h,015h,086h,009h,0c0h,018h,081h,017h,083h,011h,084h,015h,0c0h,018h	; afe4  ................
	defb 081h,019h,083h,011h,084h,015h,085h,010h,0c0h,018h,081h,017h,083h,011h,084h,015h	; aff4  ................
	defb 086h,009h,0c0h,018h,080h,026h,081h,01ah,082h,023h,083h,011h,084h,015h,086h,009h	; b004  .....&...#......
	defb 0c0h,018h,080h,025h,081h,017h,082h,021h,083h,011h,084h,015h,0c0h,018h,080h,026h	; b014  ...%...!.......&
	defb 081h,01ch,082h,023h,083h,011h,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,017h	; b024  ...#.........(..
	defb 082h,025h,083h,012h,084h,015h,0c0h,018h,081h,01fh,084h,015h,086h,009h,0c0h,018h	; b034  .%..............
	defb 081h,017h,084h,015h,0c0h,018h,081h,01eh,083h,012h,084h,015h,085h,010h,0c0h,018h	; b044  ................
	defb 081h,017h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ch,084h,015h,086h,009h	; b054  ................
	defb 0c0h,018h,081h,017h,084h,015h,0c0h,018h,081h,01ah,083h,010h,084h,015h,085h,010h	; b064  ................
	defb 0c0h,018h,081h,017h,083h,00eh,084h,015h,0c0h,018h,081h,019h,084h,015h,086h,009h	; b074  ................
	defb 0c0h,018h,081h,017h,084h,015h,0c0h,018h,081h,01ah,083h,00eh,084h,015h,085h,010h	; b084  ................
	defb 0c0h,018h,081h,017h,083h,00dh,084h,015h,086h,009h,0c0h,018h,081h,01ch,084h,015h	; b094  ................
	defb 086h,009h,0c0h,018h,081h,017h,084h,015h,0c0h,018h,081h,019h,084h,015h,085h,010h	; b0a4  ................
	defb 0c0h,018h,081h,017h,084h,015h,0c0h,018h,080h,03fh,081h,017h,082h,03fh,083h,00bh	; b0b4  .........?...?..
	defb 084h,015h,086h,009h,0c0h,018h,081h,017h,083h,00bh,084h,015h,0c0h,018h,080h,02ah	; b0c4  ...............*
	defb 081h,01ah,082h,026h,083h,00bh,084h,015h,085h,010h,0c0h,018h,081h,01ah,083h,00bh	; b0d4  ...&............
	defb 084h,015h,086h,009h,0c0h,018h,081h,019h,083h,00bh,084h,015h,086h,009h,0c0h,018h	; b0e4  ................
	defb 080h,028h,081h,019h,082h,025h,083h,00bh,084h,015h,0c0h,018h,081h,01ch,083h,00bh	; b0f4  .(...%..........
	defb 084h,015h,085h,010h,0c0h,018h,080h,026h,081h,01ch,082h,023h,083h,006h,084h,015h	; b104  .......&...#....
	defb 0c0h,018h,081h,017h,084h,015h,086h,009h,0c0h,018h,081h,017h,083h,006h,084h,015h	; b114  ................
	defb 0c0h,018h,081h,01ah,083h,006h,084h,015h,085h,010h,0c0h,018h,081h,01ah,083h,006h	; b124  ................
	defb 084h,015h,086h,009h,0c0h,018h,080h,026h,081h,019h,082h,023h,083h,006h,084h,015h	; b134  .......&...#....
	defb 086h,009h,0c0h,018h,080h,028h,081h,019h,082h,025h,083h,006h,084h,015h,0c0h,018h	; b144  .....(...%......
	defb 080h,02ah,081h,015h,082h,026h,083h,006h,084h,015h,085h,010h,0c0h,018h,080h,026h	; b154  .*...&.........&
	defb 081h,015h,082h,023h,083h,007h,084h,015h,0c0h,018h,080h,03fh,081h,017h,082h,03fh	; b164  ...#.......?...?
	defb 084h,015h,086h,009h,0c0h,018h,081h,017h,083h,007h,084h,015h,0c0h,018h,080h,02bh	; b174  ...............+
	defb 081h,01ah,082h,028h,083h,007h,084h,015h,085h,010h,0c0h,018h,081h,01ah,083h,007h	; b184  ...(............
	defb 084h,015h,086h,009h,0c0h,018h,081h,019h,083h,007h,084h,015h,086h,009h,0c0h,018h	; b194  ................
	defb 080h,02ah,081h,019h,082h,026h,083h,007h,084h,015h,0c0h,018h,081h,01ch,083h,007h	; b1a4  .*...&..........
	defb 084h,015h,085h,010h,0c0h,018h,080h,028h,081h,01ch,082h,025h,083h,009h,084h,015h	; b1b4  .......(...%....
	defb 0c0h,018h,080h,02ah,081h,017h,082h,026h,084h,015h,086h,009h,0c0h,018h,080h,028h	; b1c4  ...*...&.......(
	defb 081h,017h,082h,025h,083h,009h,084h,015h,0c0h,018h,080h,026h,081h,01ah,082h,023h	; b1d4  ...%.......&...#
	defb 083h,009h,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,01ah,082h,025h,083h,009h	; b1e4  .........(...%..
	defb 084h,015h,086h,009h,0c0h,018h,080h,026h,081h,019h,082h,023h,083h,009h,084h,015h	; b1f4  .......&...#....
	defb 086h,009h,0c0h,018h,080h,025h,081h,019h,082h,021h,083h,009h,084h,015h,0c0h,018h	; b204  .....%...!......
	defb 080h,03fh,081h,015h,082h,03fh,083h,009h,084h,015h,085h,010h,0c0h,018h,081h,015h	; b214  .?...?..........
	defb 083h,00bh,084h,015h,0c0h,018h,080h,03fh,081h,017h,082h,03fh,084h,015h,086h,009h	; b224  .......?...?....
	defb 0c0h,018h,081h,017h,083h,00bh,084h,015h,0c0h,018h,080h,02ah,081h,01ah,082h,026h	; b234  ...........*...&
	defb 083h,00bh,084h,015h,085h,010h,0c0h,018h,081h,01ah,083h,00bh,084h,015h,086h,009h	; b244  ................
	defb 0c0h,018h,081h,019h,083h,00bh,084h,015h,086h,009h,0c0h,018h,080h,028h,081h,019h	; b254  .............(..
	defb 082h,025h,083h,00bh,084h,015h,0c0h,018h,081h,01ch,083h,00bh,084h,015h,085h,010h	; b264  .%..............
	defb 0c0h,018h,080h,026h,081h,01ch,082h,023h,083h,006h,084h,015h,0c0h,018h,080h,02bh	; b274  ...&...#.......+
	defb 081h,017h,082h,026h,084h,015h,086h,009h,0c0h,018h,081h,017h,083h,006h,084h,015h	; b284  ...&............
	defb 0c0h,018h,081h,01ah,082h,026h,083h,006h,084h,015h,085h,010h,0c0h,018h,081h,01ah	; b294  .....&..........
	defb 083h,006h,084h,015h,086h,009h,0c0h,018h,080h,02bh,081h,019h,082h,026h,083h,006h	; b2a4  .........+...&..
	defb 084h,015h,086h,009h,0c0h,018h,080h,02ah,081h,019h,082h,026h,083h,006h,084h,015h	; b2b4  .......*...&....
	defb 0c0h,018h,081h,015h,083h,006h,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,015h	; b2c4  .............(..
	defb 082h,025h,083h,007h,084h,015h,0c0h,018h,080h,02ah,081h,017h,082h,026h,084h,015h	; b2d4  .%.......*...&..
	defb 086h,009h,0c0h,018h,081h,017h,083h,007h,084h,015h,0c0h,018h,081h,01ah,083h,007h	; b2e4  ................
	defb 084h,015h,085h,010h,0c0h,018h,081h,01ah,083h,007h,084h,015h,0c0h,018h,081h,019h	; b2f4  ................
	defb 083h,007h,084h,015h,086h,009h,0c0h,018h,081h,019h,083h,007h,084h,015h,086h,009h	; b304  ................
	defb 0c0h,018h,081h,01ch,083h,007h,084h,015h,085h,010h,0c0h,018h,081h,01ch,083h,009h	; b314  ................
	defb 084h,015h,0c0h,018h,080h,02dh,081h,01ah,082h,02ah,084h,015h,086h,009h,0c0h,018h	; b324  .....-...*......
	defb 081h,01ah,083h,009h,084h,015h,0c0h,008h,080h,02bh,082h,028h,0c0h,010h,081h,01eh	; b334  .........+.(....
	defb 083h,009h,084h,015h,085h,010h,0c0h,010h,080h,02ah,082h,026h,0c0h,008h,081h,01eh	; b344  .........*.&....
	defb 083h,009h,084h,015h,086h,009h,0c0h,018h,080h,02bh,081h,01ch,082h,028h,083h,009h	; b354  .........+...(..
	defb 084h,015h,086h,009h,0c0h,018h,081h,01ch,083h,009h,084h,015h,0c0h,008h,080h,02ah	; b364  ...............*
	defb 082h,026h,0c0h,010h,081h,01fh,083h,009h,084h,015h,085h,010h,0c0h,010h,080h,028h	; b374  .&.............(
	defb 082h,025h,0c0h,008h,081h,01fh,083h,009h,084h,015h,0c0h,018h,0feh	; b384  .%...........

; ----------------------------------------------------------------------
; DATOS musica_4_1: La partitura: bits 7 y 6 a 1, orden; si no, voz y nota.
;   C0, espera; FE, fin
;   0xb391..0xbf72  (3041 bytes)
DATA_musica_4_1:
	defb 0fbh,0f6h,000h,000h,0f3h,000h,00fh,0f2h,000h,007h,0f1h,0f0h,000h,080h,01dh,0f6h	; b391  ................
	defb 001h,001h,0f3h,001h,00eh,0f2h,001h,007h,081h,021h,0f6h,002h,003h,0f3h,002h,00eh	; b3a1  .........!......
	defb 0f2h,002h,00ch,0f4h,002h,00ch,082h,021h,0f6h,003h,002h,0f3h,003h,00fh,0f2h,003h	; b3b1  .......!........
	defb 00dh,0f4h,003h,0f4h,083h,01dh,0f6h,004h,006h,0f3h,004h,00ch,084h,015h,0f6h,005h	; b3c1  ................
	defb 006h,0f3h,005h,00eh,0f6h,006h,006h,0f3h,006h,00fh,086h,009h,0c0h,00ch,082h,021h	; b3d1  ...............!
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; b3e1  ................
	defb 082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch	; b3f1  .!.........!....
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch,082h,021h	; b401  ...............!
	defb 084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,083h,01ch	; b411  .......!........
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh,084h,015h	; b421  ...........!....
	defb 085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,080h,022h,081h,01dh,082h,01dh	; b431  .....!....."....
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,022h,083h,01dh,084h,015h	; b441  ..........."....
	defb 086h,009h,0c0h,00ch,082h,022h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; b451  ....."..........
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,022h,083h,018h,084h,015h,085h,010h,0c0h,00ch	; b461  ......."........
	defb 082h,022h,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,01dh,084h,015h,0c0h,00ch	; b471  .".....!........
	defb 082h,01dh,083h,01bh,084h,015h,0c0h,00ch,082h,022h,084h,015h,086h,009h,0c0h,00ch	; b481  ........."......
	defb 082h,022h,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,01dh,083h,01ch,084h,015h	; b491  .".....!........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,022h,083h,01dh,084h,015h,085h,010h	; b4a1  ........."......
	defb 0c0h,00ch,082h,022h,084h,015h,0c0h,00ch,080h,01fh,081h,01dh,082h,01dh,084h,015h	; b4b1  ..."............
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,021h,083h,01dh	; b4c1  .........!...!..
	defb 084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b4d1  .......!........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h	; b4e1  .........!......
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,080h,01dh,081h,018h,082h,01dh,084h,015h	; b4f1  ...!............
	defb 0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch,082h,021h,084h,015h,086h,009h	; b501  ...........!....
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,083h,01ch,084h,015h,0c0h,00ch	; b511  ...!............
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh,084h,015h,085h,010h,0c0h,00ch	; b521  .......!........
	defb 082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b531  .!..............
	defb 0c0h,00ch,080h,024h,081h,021h,082h,021h,083h,01dh,084h,015h,086h,009h,0c0h,00ch	; b541  ...$.!.!........
	defb 082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b551  .!..............
	defb 0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h	; b561  ...!.........!..
	defb 0c0h,00ch,080h,021h,081h,01dh,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh	; b571  ...!............
	defb 084h,015h,0c0h,00ch,082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h	; b581  .....!.......!..
	defb 0c0h,00ch,082h,01dh,083h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; b591  ................
	defb 082h,021h,083h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch	; b5a1  .!.........!....
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,01fh,081h,01bh	; b5b1  ................
	defb 082h,01fh,083h,01bh,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch	; b5c1  ................
	defb 082h,01bh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01fh,083h,016h	; b5d1  ................
	defb 084h,015h,085h,010h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh,084h,015h	; b5e1  ................
	defb 0c0h,00ch,082h,01bh,083h,019h,084h,015h,0c0h,00ch,082h,01fh,084h,015h,086h,009h	; b5f1  ................
	defb 0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh,083h,01ah,084h,015h,0c0h,00ch	; b601  ................
	defb 082h,01bh,084h,015h,0c0h,00ch,080h,021h,081h,01bh,082h,01fh,083h,01bh,084h,015h	; b611  .......!........
	defb 085h,010h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch	; b621  ................
	defb 082h,01bh,084h,015h,0c0h,00ch,080h,022h,081h,01bh,082h,01fh,083h,01bh,084h,015h	; b631  ......."........
	defb 086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch	; b641  ................
	defb 082h,01bh,084h,015h,0c0h,00ch,082h,01fh,083h,016h,084h,015h,085h,010h,0c0h,00ch	; b651  ................
	defb 082h,01fh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh,083h,019h	; b661  ................
	defb 084h,015h,0c0h,00ch,080h,022h,081h,01fh,082h,01fh,084h,015h,086h,009h,0c0h,00ch	; b671  ....."..........
	defb 082h,01fh,084h,015h,0c0h,00ch,082h,01bh,083h,01ah,084h,015h,0c0h,00ch,080h,021h	; b681  ...............!
	defb 081h,01dh,082h,01bh,084h,015h,0c0h,00ch,082h,01fh,083h,01bh,084h,015h,085h,010h	; b691  ................
	defb 0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,080h,01fh,081h,01bh,082h,01bh,084h,015h	; b6a1  ................
	defb 0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,080h,01dh,081h,018h,082h,021h,083h,01dh	; b6b1  .............!..
	defb 084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b6c1  .......!........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h	; b6d1  .........!......
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh	; b6e1  ...!............
	defb 083h,01bh,084h,015h,0c0h,00ch,082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h	; b6f1  .......!.......!
	defb 084h,015h,0c0h,00ch,082h,01dh,083h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b701  ................
	defb 0c0h,00ch,082h,021h,083h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h	; b711  ...!.........!..
	defb 0c0h,00ch,080h,018h,081h,015h,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b721  ................
	defb 0c0h,00ch,080h,018h,081h,015h,082h,021h,083h,01dh,084h,015h,086h,009h,0c0h,00ch	; b731  .......!........
	defb 082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b741  .!..............
	defb 0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h	; b751  ...!.........!..
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch	; b761  ................
	defb 082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh	; b771  .!.......!......
	defb 083h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh	; b781  .............!..
	defb 084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b791  .......!........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,01dh,081h,021h,082h,021h,083h,01dh	; b7a1  ...........!.!..
	defb 084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b7b1  .......!........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h	; b7c1  .........!......
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh	; b7d1  ...!............
	defb 083h,01bh,084h,015h,0c0h,00ch,082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h	; b7e1  .......!.......!
	defb 084h,015h,0c0h,00ch,082h,01dh,083h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b7f1  ................
	defb 0c0h,00ch,082h,021h,083h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h	; b801  ...!.........!..
	defb 0c0h,00ch,080h,022h,081h,01dh,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; b811  ..."............
	defb 0c0h,00ch,082h,022h,083h,01dh,084h,015h,086h,009h,0c0h,00ch,082h,022h,084h,015h	; b821  ..."........."..
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,022h	; b831  ..............."
	defb 083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,022h,084h,015h,0c0h,00ch,082h,01dh	; b841  ........."......
	defb 084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch,080h,022h,081h,01dh	; b851  ............."..
	defb 082h,022h,084h,015h,086h,009h,0c0h,00ch,082h,022h,084h,015h,0c0h,00ch,082h,01dh	; b861  ."......."......
	defb 083h,01ch,084h,015h,0c0h,00ch,080h,024h,081h,01dh,082h,01dh,084h,015h,0c0h,00ch	; b871  .......$........
	defb 082h,022h,083h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,022h,084h,015h,0c0h,00ch	; b881  ."........."....
	defb 080h,022h,081h,01dh,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; b891  ."..............
	defb 080h,021h,081h,01dh,082h,021h,083h,01dh,084h,015h,086h,009h,0c0h,00ch,082h,021h	; b8a1  .!...!.........!
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; b8b1  ................
	defb 082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch	; b8c1  .!.........!....
	defb 080h,01dh,081h,018h,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h	; b8d1  ................
	defb 0c0h,00ch,082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch	; b8e1  ...!.......!....
	defb 082h,01dh,083h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h	; b8f1  ...............!
	defb 083h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh	; b901  .........!......
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,024h,081h,021h,082h,021h	; b911  ...........$.!.!
	defb 083h,01dh,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh	; b921  .........!......
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,018h,084h,015h	; b931  ...........!....
	defb 085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,01dh	; b941  .....!.....!....
	defb 084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch,082h,021h,084h,015h	; b951  .............!..
	defb 086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,083h,01ch,084h,015h	; b961  .....!..........
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh,084h,015h,085h,010h	; b971  .........!......
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh	; b981  ...!............
	defb 084h,015h,0c0h,00ch,080h,01fh,081h,01bh,082h,01fh,083h,01bh,084h,015h,086h,009h	; b991  ................
	defb 0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh	; b9a1  ................
	defb 084h,015h,0c0h,00ch,082h,01fh,083h,016h,084h,015h,085h,010h,0c0h,00ch,082h,01fh	; b9b1  ................
	defb 084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh,083h,019h,084h,015h	; b9c1  ................
	defb 0c0h,00ch,082h,01fh,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch	; b9d1  ................
	defb 082h,01bh,083h,01ah,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,080h,021h	; b9e1  ...............!
	defb 081h,01dh,082h,01fh,083h,01bh,084h,015h,085h,010h,0c0h,00ch,082h,01fh,084h,015h	; b9f1  ................
	defb 0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,080h,022h	; ba01  ..............."
	defb 081h,01fh,082h,01fh,083h,01bh,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h	; ba11  ................
	defb 0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch,082h,01fh	; ba21  ................
	defb 083h,016h,084h,015h,085h,010h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh	; ba31  ................
	defb 084h,015h,0c0h,00ch,082h,01bh,083h,019h,084h,015h,0c0h,00ch,080h,022h,081h,01fh	; ba41  ............."..
	defb 082h,01fh,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01bh	; ba51  ................
	defb 083h,01ah,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,01bh,084h,015h,0c0h,00ch	; ba61  .......!........
	defb 082h,01fh,083h,01bh,084h,015h,085h,010h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch	; ba71  ................
	defb 080h,01fh,081h,01ch,082h,01bh,084h,015h,0c0h,00ch,082h,01bh,084h,015h,0c0h,00ch	; ba81  ................
	defb 080h,01dh,081h,018h,082h,021h,083h,01dh,084h,015h,086h,009h,0c0h,00ch,082h,021h	; ba91  .....!.........!
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; baa1  ................
	defb 082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch	; bab1  .!.........!....
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh,084h,015h,0c0h,00ch,082h,021h	; bac1  ...............!
	defb 084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,083h,01ch	; bad1  .......!........
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh,084h,015h	; bae1  ...........!....
	defb 085h,010h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch	; baf1  .....!..........
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,021h,083h,01dh,084h,015h,086h,009h,0c0h,00ch	; bb01  .......!........
	defb 082h,021h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; bb11  .!..............
	defb 0c0h,00ch,082h,021h,083h,018h,084h,015h,085h,010h,0c0h,00ch,082h,021h,084h,015h	; bb21  ...!.........!..
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,083h,01dh,084h,015h,0c0h,00ch	; bb31  ................
	defb 082h,021h,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh	; bb41  .!.......!......
	defb 083h,01ch,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01dh,083h,01bh	; bb51  ................
	defb 084h,015h,085h,010h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ch,083h,01ah	; bb61  ................
	defb 084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,080h,01ah,081h,016h,082h,01ah	; bb71  ................
	defb 083h,00ah,084h,015h,086h,009h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch	; bb81  ................
	defb 083h,00ah,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh,083h,03fh	; bb91  ...............?
	defb 084h,015h,085h,010h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ah,083h,00ah	; bba1  ................
	defb 084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,080h,01ah,081h,016h,082h,01fh	; bbb1  ................
	defb 083h,00ah,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01dh	; bbc1  ................
	defb 084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,01ch,081h,016h,082h,01ch	; bbd1  ................
	defb 084h,015h,085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; bbe1  ................
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,01dh,081h,015h,082h,018h,083h,00ch	; bbf1  ................
	defb 084h,015h,086h,009h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,082h,01ah,083h,00ch	; bc01  ................
	defb 084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch,083h,03fh,084h,015h	; bc11  .............?..
	defb 085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,018h,083h,00ch,084h,015h	; bc21  ................
	defb 0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,080h,018h,081h,015h,082h,01dh,083h,00ch	; bc31  ................
	defb 084h,015h,086h,009h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ch,084h,015h	; bc41  ................
	defb 0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01ah,084h,015h,085h,010h,0c0h,00ch	; bc51  ................
	defb 082h,01ah,084h,015h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,082h,018h,084h,015h	; bc61  ................
	defb 0c0h,00ch,080h,022h,081h,01fh,082h,016h,083h,00dh,084h,015h,086h,009h,0c0h,00ch	; bc71  ..."............
	defb 082h,016h,084h,015h,0c0h,00ch,082h,018h,083h,00dh,084h,015h,0c0h,008h,080h,021h	; bc81  ...............!
	defb 081h,01dh,0c0h,004h,082h,018h,084h,015h,0c0h,00ch,082h,01ah,083h,03fh,084h,015h	; bc91  .............?..
	defb 085h,010h,0c0h,00ch,082h,01ah,084h,015h,0c0h,004h,080h,01fh,081h,01ch,0c0h,008h	; bca1  ................
	defb 082h,016h,083h,00dh,084h,015h,0c0h,00ch,082h,016h,084h,015h,0c0h,00ch,080h,01ch	; bcb1  ................
	defb 081h,019h,082h,011h,083h,00dh,084h,015h,086h,009h,0c0h,00ch,082h,011h,084h,015h	; bcc1  ................
	defb 0c0h,00ch,082h,010h,084h,015h,0c0h,008h,080h,01dh,081h,01ah,0c0h,004h,082h,010h	; bcd1  ................
	defb 084h,015h,0c0h,00ch,082h,00eh,084h,015h,085h,010h,0c0h,00ch,082h,00eh,084h,015h	; bce1  ................
	defb 0c0h,004h,080h,01fh,081h,01ch,0c0h,008h,082h,00ch,084h,015h,0c0h,00ch,082h,00ch	; bcf1  ................
	defb 084h,015h,0c0h,00ch,080h,01dh,081h,01ah,082h,01ah,083h,00eh,084h,015h,086h,009h	; bd01  ................
	defb 0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch,083h,00eh,084h,015h,0c0h,00ch	; bd11  ................
	defb 082h,01ch,084h,015h,0c0h,00ch,082h,01dh,083h,03fh,084h,015h,085h,010h,0c0h,00ch	; bd21  .........?......
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,01ah,083h,00eh,084h,015h,0c0h,00ch,082h,01ah	; bd31  ................
	defb 084h,015h,0c0h,00ch,080h,01ch,081h,018h,082h,021h,083h,00eh,084h,015h,086h,009h	; bd41  .........!......
	defb 0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01fh	; bd51  ...!............
	defb 084h,015h,0c0h,00ch,080h,01ah,081h,016h,082h,01dh,083h,009h,084h,015h,085h,010h	; bd61  ................
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,01ch,081h,018h,082h,01ch,084h,015h	; bd71  ................
	defb 0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,080h,01dh,081h,016h,082h,01ah,083h,00ah	; bd81  ................
	defb 084h,015h,086h,009h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch,083h,00ah	; bd91  ................
	defb 084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh,083h,03fh,084h,015h	; bda1  .............?..
	defb 085h,010h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ah,083h,00ah,084h,015h	; bdb1  ................
	defb 0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01fh,083h,00ah,084h,015h,086h,009h	; bdc1  ................
	defb 0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,080h,01ah,081h,016h,082h,01dh,084h,015h	; bdd1  ................
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ch,084h,015h,085h,010h,0c0h,00ch	; bde1  ................
	defb 082h,01ch,084h,015h,0c0h,00ch,080h,01ch,081h,016h,082h,01dh,084h,015h,0c0h,00ch	; bdf1  ................
	defb 082h,01dh,084h,015h,0c0h,00ch,080h,01dh,081h,015h,082h,018h,083h,00ch,084h,015h	; be01  ................
	defb 086h,009h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,082h,01ah,083h,00ch,084h,015h	; be11  ................
	defb 0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch,083h,03fh,084h,015h,085h,010h	; be21  ...........?....
	defb 0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,018h,083h,00ch,084h,015h,0c0h,00ch	; be31  ................
	defb 082h,018h,084h,015h,0c0h,00ch,082h,01dh,083h,00ch,084h,015h,086h,009h,0c0h,00ch	; be41  ................
	defb 082h,01dh,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01ch,084h,015h	; be51  ................
	defb 0c0h,00ch,082h,01ah,084h,015h,085h,010h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch	; be61  ................
	defb 082h,018h,084h,015h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,080h,01ch,081h,019h	; be71  ................
	defb 082h,01ah,083h,00dh,084h,015h,086h,009h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch	; be81  ................
	defb 082h,01ch,083h,00dh,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh	; be91  ................
	defb 083h,03fh,084h,015h,085h,010h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ah	; bea1  .?..............
	defb 083h,00dh,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01fh,083h,00dh	; beb1  ................
	defb 084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01dh,084h,015h	; bec1  ................
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h,019h,081h,015h,082h,01ch,084h,015h	; bed1  ................
	defb 085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch	; bee1  ................
	defb 082h,01ah,084h,015h,0c0h,00ch,080h,021h,081h,01dh,082h,01ch,083h,009h,084h,015h	; bef1  .......!........
	defb 086h,009h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh,083h,009h,084h,015h	; bf01  ................
	defb 0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01fh,083h,03fh,084h,015h,085h,010h	; bf11  ...........?....
	defb 0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01ch,083h,009h,084h,015h,0c0h,00ch	; bf21  ................
	defb 082h,01ch,084h,015h,0c0h,00ch,080h,01fh,081h,01ch,082h,021h,083h,009h,084h,015h	; bf31  ...........!....
	defb 086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch	; bf41  .....!..........
	defb 082h,01fh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,085h,010h,0c0h,00ch,082h,01dh	; bf51  ................
	defb 084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch	; bf61  ................
	defb 0feh	; bf71

; ----------------------------------------------------------------------
; DATOS cola_4: Detras de la partitura: lo que hubiera en el sector. Nadie lo
;   lee
;   0xbf72..0xc000  (142 bytes)
DATA_cola_4:
	defb 02dh,041h,080h,0ebh,036h,080h,0fch,03ah,072h,036h,075h,00dh,0a1h,0b4h,001h,02dh	; bf72  -A..6..:r6u....-
	defb 001h,000h,073h,027h,0b8h,013h,000h,0ebh,022h,080h,0fch,03dh,077h,022h,075h,00dh	; bf82  ..s'...."..=w"u.
	defb 0a1h,0b4h,001h,040h,03dh,014h,000h,072h,012h,033h,0c0h,0ebh,00eh,0a1h,0b4h,001h	; bf92  ...@=..r.3......
	defb 005h,00ah,000h,03dh,014h,000h,072h,003h,02dh,014h,000h,0a3h,0b4h,001h,0f8h,0c3h	; bfa2  ...=..r.-.......
	defb 0f9h,0c3h,0c7h,006h,030h,0afh,0ffh,0ffh,0c3h,0bbh,030h,0afh,02eh,0ffh,016h,05ch	; bfb2  ....0.....0....\
	defb 002h,0c3h,0c7h,006h,034h,0afh,0ffh,0ffh,0c3h,0bbh,034h,0afh,02eh,0ffh,016h,05ch	; bfc2  ....4.....4....\
	defb 002h,0c3h,051h,050h,08ah,0c8h,0feh,0c1h,0b8h,001h,000h,0d3h,0e0h,023h,006h,0b8h	; bfd2  ..QP.........#..
	defb 001h,058h,059h,0f9h,075h,001h,0f8h,0c3h,02eh,0ffh,016h,0aah,002h,0b9h,014h,000h	; bfe2  .XY.u...........
	defb 0fch,051h,0b8h,014h,000h,02bh,0c1h,08bh,0f8h,0d1h,0e0h,0d1h,0e0h,0d1h	; bff2  .Q...+........
