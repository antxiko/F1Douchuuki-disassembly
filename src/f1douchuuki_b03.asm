; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 03: el sonido, juego 1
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
; ===== TABLA DE ENTRADAS =====
; ----------------------------------------------------------------------
s_toca:		; Musica A en el proximo cuadro: de 0x80 en adelante, la de ese numero; 0xFF, calla; 1 y 2, los pitidos del semaforo
	jp toca		;a000   ; toca: Apunta la musica
s_empieza:		; Borra las variables y se pone en H.TIMI
	jp empieza		;a003   ; empieza: H.TIMI a A1A2
s_fuera:		; Quita el `jp` de H.TIMI
	jp fuera		;a006   ; fuera: H.TIMI a `ret`
s_cuadro:		; Lo de cada cuadro
	jp cuadro_s		;a009   ; cuadro_s: Lo que se haya pedido
s_motor:		; El ruido del motor: A, el canal; HL, la velocidad en BCD
	jp motor		;a00c   ; motor: El periodo del PSG es 1200 menos cuatro veces la velocidad
s_motor_no:		; Calla un motor
	jp motor_no		;a00f   ; motor_no: Volumen a 0
s_toca_fm:		; Toca la musica solo si hay MSX-MUSIC
	jp toca_fm		;a012   ; toca_fm: ¿Hay MSX-MUSIC?

; ----------------------------------------------------------------------
; ===== MOTORES DE LOS COCHES =====
; ----------------------------------------------------------------------
motor:		; El periodo del PSG es 1200 menos cuatro veces la velocidad: canal A, el jugador 1, y canal B, el otro
	di			;a015
	push af			;a016
	push hl			;a017
	call de_bcd		;a018   ; de_bcd: HL, de BCD a binario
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
	jr nz,motor_b		;a02f   ; motor_b: El canal B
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
	jr motor_fin		;a04e   ; motor_fin: Vuelve
motor_b:		; El canal B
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
motor_fin:		; Vuelve
	pop hl			;a06e
	pop af			;a06f
	ei			;a070
	ret			;a071
motor_no:		; Volumen a 0
	di			;a072
	push af			;a073
	or a			;a074
	jr nz,motor_no_b		;a075   ; motor_no_b: El del canal B
	ld a,008h		;a077
	out (0a0h),a		;a079   ; registro del PSG
	xor a			;a07b
	out (0a1h),a		;a07c   ; a 0
	jr motor_no_fin		;a07e   ; motor_no_fin: Vuelve
motor_no_b:		; El del canal B
	ld a,009h		;a080
	out (0a0h),a		;a082   ; registro del PSG
	xor a			;a084
	out (0a1h),a		;a085   ; a 0
motor_no_fin:		; Vuelve
	pop af			;a087
	ei			;a088
	ret			;a089
de_bcd:		; HL, de BCD a binario
	push af			;a08a
	push de			;a08b
	ld de,00000h		;a08c
	ld a,h			;a08f
	cp 001h		;a090
	jr nz,de_bcd2		;a092   ; de_bcd2: Doscientos
	ld de,00064h		;a094
de_bcd2:		; Doscientos
	cp 002h		;a097
	jr nz,de_bcd3		;a099   ; de_bcd3: Trescientos
	ld de,000c8h		;a09b
de_bcd3:		; Trescientos
	cp 003h		;a09e
	jr nz,de_bcd4		;a0a0   ; de_bcd4: Cuatrocientos
	ld de,0012ch		;a0a2
de_bcd4:		; Cuatrocientos
	cp 004h		;a0a5
	jr nz,de_bcd_dos		;a0a7   ; de_bcd_dos: Las dos cifras de abajo
	ld de,00190h		;a0a9
de_bcd_dos:		; Las dos cifras de abajo
	ld a,l			;a0ac
	call bcd_byte		;a0ad   ; bcd_byte: A, de BCD a binario
	ld h,000h		;a0b0   ; HL = A
	ld l,a			;a0b2
	add hl,de			;a0b3
	pop de			;a0b4
	pop af			;a0b5
	ret			;a0b6
bcd_byte:		; A, de BCD a binario
	push bc			;a0b7
	push af			;a0b8
	srl a		;a0b9   ; la cifra alta
	srl a		;a0bb
	srl a		;a0bd
	srl a		;a0bf
	call por10		;a0c1   ; por10: A por diez
	ld b,a			;a0c4
	pop af			;a0c5
	and 00fh		;a0c6   ; 0 a 15
	add a,b			;a0c8
	pop bc			;a0c9
	ret			;a0ca
por10:		; A por diez
	add a,a			;a0cb   ; x2
	ld b,a			;a0cc
	add a,a			;a0cd   ; x2
	add a,a			;a0ce   ; x4
	add a,b			;a0cf
	ret			;a0d0

; ----------------------------------------------------------------------
; ===== MSX-MUSIC =====
; ----------------------------------------------------------------------
fm_pon:		; Registro D + canal, valor E; guarda copia
	push af			;a0d1
	push bc			;a0d2
	push hl			;a0d3
	call canal_chip		;a0d4   ; canal_chip: A que canal del chip va esta voz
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
fm_copia:		; Lee la copia
	push bc			;a0e9
	push hl			;a0ea
	call canal_chip		;a0eb   ; canal_chip: A que canal del chip va esta voz
	add a,d			;a0ee
	ld b,000h		;a0ef   ; BC = A
	ld c,a			;a0f1
	ld hl,0d5d9h		;a0f2   ; 0xD5D9 copia del MSX-MUSIC
	add hl,bc			;a0f5
	ld a,(hl)			;a0f6
	pop hl			;a0f7
	pop bc			;a0f8
	ret			;a0f9
fm_escribe:		; Registro A, valor E
	push af			;a0fa
	out (07ch),a		;a0fb   ; registro del MSX-MUSIC
	ld a,e			;a0fd
	out (07dh),a		;a0fe   ; su valor
	pop af			;a100
	ret			;a101
toca_fm:		; ¿Hay MSX-MUSIC?
	push af			;a102
	ld a,(0c040h)		;a103   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a106
	jr nz,toca_fm2		;a107   ; toca_fm2: Lo hay
	pop af			;a109
	ret			;a10a
toca_fm2:		; Lo hay
	pop af			;a10b
toca:		; Apunta la musica
	push af			;a10c
	ld (0d509h),a		;a10d   ; 0xD509 lo pedido
	xor a			;a110
	ld (0d613h),a		;a111   ; 0xD613 turno: notas o envolventes
	pop af			;a114
	cp 0ffh		;a115   ; ¿el final?
	jp z,cuadro_s2		;a117   ; cuadro_s2: ¿Callar?
	ret			;a11a
empieza:		; H.TIMI a A1A2
	di			;a11b
	call borra_todo		;a11c   ; borra_todo: Variables a 0, y todos los canales callados
	ld hl,cuadro_s		;a11f
	ld (0fda0h),hl		;a122   ; 0xFDA0 a donde salta H.TIMI
	ld a,0c3h		;a125
	ld (0fd9fh),a		;a127   ; 0xFD9F H.TIMI
	ei			;a12a
	ret			;a12b
borra_todo:		; Variables a 0, y todos los canales callados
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
fuera:		; H.TIMI a `ret`
	di			;a14e
	ld a,0c9h		;a14f
	ld (0fd9fh),a		;a151   ; 0xFD9F H.TIMI
	ei			;a154
	ret			;a155

; ----------------------------------------------------------------------
; ===== UNA VARIABLE POR CANAL =====
; ----------------------------------------------------------------------
canal_chip:		; A que canal del chip va esta voz
	ld hl,0d527h		;a156   ; 0xD527 canal del chip
lee_voz:		; El byte de la voz D508 en la lista HL
	push hl			;a159
	push de			;a15a
	ld de,(0d508h)		;a15b   ; 0xD508 voz
	ld d,000h		;a15f
	add hl,de			;a161
	ld a,(hl)			;a162
	pop de			;a163
	pop hl			;a164
	ret			;a165
lee_voz2:		; La palabra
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
pon_voz:		; Guarda el byte
	push hl			;a178
	push de			;a179
	ld de,(0d508h)		;a17a   ; 0xD508 voz
	ld d,000h		;a17e
	add hl,de			;a180
	ld (hl),a			;a181
	pop de			;a182
	pop hl			;a183
	ret			;a184
pon_voz2:		; Guarda la palabra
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
sube_voz:		; Le suma uno
	call lee_voz		;a196   ; lee_voz: El byte de la voz D508 en la lista HL
	inc a			;a199
	jr pon_voz		;a19a   ; pon_voz: Guarda el byte
baja_voz:		; Le quita uno
	call lee_voz		;a19c   ; lee_voz: El byte de la voz D508 en la lista HL
	dec a			;a19f
	jr pon_voz		;a1a0   ; pon_voz: Guarda el byte

; ----------------------------------------------------------------------
; ===== CADA CUADRO =====
; ----------------------------------------------------------------------
cuadro_s:		; Lo que se haya pedido; luego, un cuadro notas y otro envolventes
	ld hl,0d509h		;a1a2   ; 0xD509 lo pedido
	ld a,(hl)			;a1a5
	ld (hl),000h		;a1a6
cuadro_s2:		; ¿Callar?
	cp 0ffh		;a1a8   ; ¿el final?
	jp z,calla_musica		;a1aa   ; calla_musica: Para la musica
	or a			;a1ad
	call nz,pide		;a1ae   ; pide: Que se ha pedido
	ld a,(0d611h)		;a1b1   ; 0xD611 suena musica
	or a			;a1b4
	jr z,cuadro_s5		;a1b5   ; cuadro_s5: El pitido
	ld a,(0d613h)		;a1b7   ; 0xD613 turno: notas o envolventes
	or a			;a1ba
	jr nz,cuadro_s3		;a1bb   ; cuadro_s3: Las envolventes del PSG
	call tiempo		;a1bd   ; tiempo: Resta el tempo
	jr cuadro_s4		;a1c0   ; cuadro_s4: Cambia de turno
cuadro_s3:		; Las envolventes del PSG
	call envolventes		;a1c2   ; envolventes: Solo sin MSX-MUSIC
cuadro_s4:		; Cambia de turno
	ld a,(0d613h)		;a1c5   ; 0xD613 turno: notas o envolventes
	xor 001h		;a1c8
	ld (0d613h),a		;a1ca   ; 0xD613 turno: notas o envolventes
cuadro_s5:		; El pitido
	ld a,(0d614h)		;a1cd   ; 0xD614 suena un pitido
	or a			;a1d0
	call nz,pitido		;a1d1   ; pitido: Tres bytes cada ocho cuadros
	ret			;a1d4
pitido:		; Tres bytes cada ocho cuadros: periodo y volumen
	ld hl,0d616h		;a1d5   ; 0xD616 pitido: cuadros
	dec (hl)			;a1d8
	jr nz,pitido_fin		;a1d9   ; pitido_fin: Vuelve
	ld (hl),008h		;a1db
	ld hl,(0d617h)		;a1dd   ; 0xD617 pitido: por donde va
	ld e,(hl)			;a1e0
	inc hl			;a1e1
	ld d,(hl)			;a1e2
	inc hl			;a1e3
	ld a,e			;a1e4   ; ¿DE = 0?
	or d			;a1e5
	jr nz,pitido2		;a1e6   ; pitido2: Lo escribe
	xor a			;a1e8
	ld (0d614h),a		;a1e9   ; 0xD614 suena un pitido
	ld a,(0d615h)		;a1ec   ; 0xD615 pitido: canal
	add a,008h		;a1ef
	out (0a0h),a		;a1f1   ; registro del PSG
	xor a			;a1f3
	out (0a1h),a		;a1f4   ; a 0
	ret			;a1f6
pitido2:		; Lo escribe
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
pitido_fin:		; Vuelve
	ret			;a217
pitido_rojo:		; 1: el del semaforo en rojo
	ld a,002h		;a218
	ld (0d615h),a		;a21a   ; 0xD615 pitido: canal
	dec a			;a21d
	ld (0d614h),a		;a21e   ; 0xD614 suena un pitido
	ld (0d616h),a		;a221   ; 0xD616 pitido: cuadros
	ld hl,0a23eh		;a224
	ld (0d617h),hl		;a227   ; 0xD617 pitido: por donde va
	ret			;a22a
pitido_verde:		; 2: el del verde
	ld a,002h		;a22b
	ld (0d615h),a		;a22d   ; 0xD615 pitido: canal
	dec a			;a230
	ld (0d614h),a		;a231   ; 0xD614 suena un pitido
	ld (0d616h),a		;a234   ; 0xD616 pitido: cuadros
	ld hl,0a255h		;a237
	ld (0d617h),hl		;a23a   ; 0xD617 pitido: por donde va
	ret			;a23d

; ----------------------------------------------------------------------
; DATOS l_pitido1: Periodo 0xFE y el volumen bajando
;   0xa23e..0xa255  (23 bytes)
DATA_l_pitido1:
	defb 0feh,000h,00fh	; a23e
	defb 0feh,000h,00eh	; a241
	defb 0feh,000h,00dh	; a244
	defb 0feh,000h,00ch	; a247
	defb 0feh,000h,00bh	; a24a
	defb 0feh,000h,00ah	; a24d
	defb 0feh,000h,009h	; a250
	defb 000h,000h	; a253

; ----------------------------------------------------------------------
; DATOS l_pitido2: Periodo 0x7F, una octava mas alto
;   0xa255..0xa26c  (23 bytes)
DATA_l_pitido2:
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


calla_musica:		; Para la musica
	xor a			;a26c
	ld (0d612h),a		;a26d   ; 0xD612 se repite
	ld (0d611h),a		;a270   ; 0xD611 suena musica
	ld (0d508h),a		;a273   ; 0xD508 voz
calla_musica2:		; Una voz
	call calla_voz		;a276   ; calla_voz: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d508h		;a279   ; 0xD508 voz
	inc (hl)			;a27c
	ld a,(hl)			;a27d
	cp 007h		;a27e
	jr nz,calla_musica2		;a280   ; calla_musica2: Una voz
	ret			;a282
pide:		; Que se ha pedido
	or a			;a283
	jp m,empieza_musica		;a284   ; empieza_musica: La direccion de la musica, y desde el principio
	cp 001h		;a287
	jr z,$-113		;a289
	cp 002h		;a28b
	jr z,$-98		;a28d
	ret			;a28f
empieza_musica:		; La direccion de la musica, y desde el principio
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
	call nz,pon_ritmo		;a2b5   ; pon_ritmo: Enciende los tambores del MSX-MUSIC
	xor a			;a2b8
	ld (0d612h),a		;a2b9   ; 0xD612 se repite
	inc a			;a2bc
	ld (0d611h),a		;a2bd   ; 0xD611 suena musica
empieza_voces:		; Las siete voces
	xor a			;a2c0
	ld (0d508h),a		;a2c1   ; 0xD508 voz
empieza_voz:		; Una
	call limpia_voz		;a2c4   ; limpia_voz: Sin envolvente ni transporte
	ld hl,0d508h		;a2c7   ; 0xD508 voz
	inc (hl)			;a2ca
	ld a,(hl)			;a2cb
	cp 007h		;a2cc
	jr nz,empieza_voz		;a2ce   ; empieza_voz: Una
	ret			;a2d0
limpia_voz:		; Sin envolvente ni transporte
	call sin_instrumento		;a2d1   ; sin_instrumento: Ninguno
	xor a			;a2d4
	ld hl,0d519h		;a2d5   ; 0xD519 transporte
	jp pon_voz		;a2d8   ; pon_voz: Guarda el byte
pon_ritmo:		; Enciende los tambores del MSX-MUSIC
	ld a,020h		;a2db
	ld (0d5d8h),a		;a2dd   ; 0xD5D8 tambores: registro 0E
	ld hl,0a2f1h		;a2e0
pon_ritmo2:		; Un registro
	ld a,(hl)			;a2e3
	inc hl			;a2e4
	cp 0ffh		;a2e5   ; ¿el final?
	ret z			;a2e7
	ld e,(hl)			;a2e8
	inc hl			;a2e9
	push hl			;a2ea
	call fm_escribe		;a2eb   ; fm_escribe: Registro A, valor E
	pop hl			;a2ee
	jr pon_ritmo2		;a2ef   ; pon_ritmo2: Un registro

; ----------------------------------------------------------------------
; DATOS l_ritmo: Registro y valor, hasta 0xFF
;   0xa2f1..0xa306  (21 bytes)
DATA_l_ritmo:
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



; ----------------------------------------------------------------------
; ===== PARTITURA =====
; ----------------------------------------------------------------------
tiempo:		; Resta el tempo; al pasar de 0 toca lee otro paso
	ld hl,(0d504h)		;a306   ; 0xD504 tiempo
	ld de,(0d506h)		;a309   ; 0xD506 tempo
	or a			;a30d   ; sin acarreo
	sbc hl,de		;a30e
	ld (0d504h),hl		;a310   ; 0xD504 tiempo
	ret nc			;a313
	push hl			;a314
	ld ix,(0d500h)		;a315   ; 0xD500 por donde va
	call paso		;a319   ; paso: Lee ordenes y notas hasta la espera
	ld (0d500h),ix		;a31c   ; 0xD500 por donde va
	pop hl			;a320
	add hl,de			;a321
	ld (0d504h),hl		;a322   ; 0xD504 tiempo
	ret			;a325
paso:		; Lee ordenes y notas hasta la espera (0xC0) o el final (0xFE). Los dos bits de arriba dicen que es
	ld a,(ix+000h)		;a326   ; +0x00 el byte de la partitura
	inc ix		;a329
	cp 0feh		;a32b
	jp z,fin_musica		;a32d   ; fin_musica: 0xFE
	ld b,a			;a330
	and 0c0h		;a331
	cp 0c0h		;a333   ; ¿192?
	jr z,orden_s		;a335   ; orden_s: Es una orden
	ld a,b			;a337
	and 01fh		;a338   ; 0 a 31
	ld (0d508h),a		;a33a   ; 0xD508 voz
	ld a,(ix+000h)		;a33d   ; +0x00 el byte de la partitura
	inc ix		;a340
	cp 03fh		;a342
	jp z,suelta		;a344   ; suelta: 0x3F
	add a,018h		;a347
	ld b,a			;a349
	ld hl,0d519h		;a34a   ; 0xD519 transporte
	call lee_voz		;a34d   ; lee_voz: El byte de la voz D508 en la lista HL
	add a,b			;a350
	call nota_s		;a351   ; nota_s: Toca la nota A
	jr paso		;a354   ; paso: Lee ordenes y notas hasta la espera
orden_s:		; Es una orden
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
	call pon_valor		;a375   ; pon_valor: Numero de voz y valor
	jr paso		;a378   ; paso: Lee ordenes y notas hasta la espera

; ----------------------------------------------------------------------
; DATOS p_ordenes_s: Donde guarda su valor cada orden de 33 en adelante
;   0xa37a..0xa38a  (16 bytes)
DATA_p_ordenes_s:
	defw 0d512h,0d519h,0d520h,0d527h,0d52eh,0d535h,0d53ch,0d543h	; a37a

; ======================================================================
; CODIGO 0xa38a..0xa84b  (1217 bytes)
; ======================================================================


bucle_si:		; Al acabar, vuelve a empezar
	ld a,001h		;a38a
	ld (0d612h),a		;a38c   ; 0xD612 se repite
	jr $-105		;a38f
espera_s:		; Lo que dura el paso
	ld a,(ix+000h)		;a391   ; +0x00 el byte de la partitura
	inc ix		;a394
	ld d,a			;a396
	ld e,000h		;a397
	srl d		;a399   ; DE entre 64
	rr e		;a39b
	srl d		;a39d
	rr e		;a39f
	ret			;a3a1
pon_tempo:		; El tempo
	ld hl,0d506h		;a3a2   ; 0xD506 tempo
	ld a,(ix+000h)		;a3a5   ; +0x00 el byte de la partitura
	inc ix		;a3a8
	ld (hl),a			;a3aa
	inc hl			;a3ab
	ld a,(ix+000h)		;a3ac   ; +0x00 el byte de la partitura
	inc ix		;a3af
	ld (hl),a			;a3b1
	jp paso		;a3b2   ; paso: Lee ordenes y notas hasta la espera
pon_instrumento:		; El instrumento de una voz
	ld hl,0d50bh		;a3b5   ; 0xD50B instrumento
	call pon_valor		;a3b8   ; pon_valor: Numero de voz y valor
	ld a,(0c040h)		;a3bb   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a3be
	jr z,instrumento		;a3bf   ; instrumento: Sin MSX-MUSIC
	jp paso		;a3c1   ; paso: Lee ordenes y notas hasta la espera
pon_valor:		; Numero de voz y valor
	ld a,(ix+000h)		;a3c4   ; +0x00 el byte de la partitura
	inc ix		;a3c7
	ld b,a			;a3c9
	ld a,b			;a3ca
	ld (0d508h),a		;a3cb   ; 0xD508 voz
	ld a,(ix+000h)		;a3ce   ; +0x00 el byte de la partitura
	inc ix		;a3d1
	jp pon_voz		;a3d3   ; pon_voz: Guarda el byte
instrumento:		; Sin MSX-MUSIC: las ordenes del instrumento, para el PSG
	call sin_instrumento		;a3d6   ; sin_instrumento: Ninguno
	ld hl,0d50bh		;a3d9   ; 0xD50B instrumento
	call lee_voz		;a3dc   ; lee_voz: El byte de la voz D508 en la lista HL
	ld h,000h		;a3df   ; HL = A
	ld l,a			;a3e1
	add hl,hl			;a3e2   ; x2
	ld de,0a94bh		;a3e3
	add hl,de			;a3e6
	ld e,(hl)			;a3e7
	inc hl			;a3e8
	ld d,(hl)			;a3e9
instrumento_orden:		; 1, la envolvente; 2, el vibrato
	ld a,(de)			;a3ea
	inc de			;a3eb
	cp 001h		;a3ec
	jr z,pon_envolvente		;a3ee   ; pon_envolvente: Tres bytes
	cp 002h		;a3f0
	jr z,pon_vibrato		;a3f2   ; pon_vibrato: Retraso, velocidad y ancho
	jp paso		;a3f4   ; paso: Lee ordenes y notas hasta la espera
pon_envolvente:		; Tres bytes: volumen, subida y bajada
	xor a			;a3f7
	ld hl,0d574h		;a3f8   ; 0xD574 envolvente: fase
	call pon_voz		;a3fb   ; pon_voz: Guarda el byte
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
	call lee_voz		;a411   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d551h		;a414   ; 0xD551 envolvente: tope
	call pon_voz		;a417   ; pon_voz: Guarda el byte
	ld h,000h		;a41a
	ld l,b			;a41c
	call por16		;a41d   ; por16: HL x 16
	ld d,000h		;a420   ; DE = A
	ld e,a			;a422
	add hl,de			;a423
	ld de,0a84bh		;a424
	add hl,de			;a427
	ld a,(hl)			;a428
	ld hl,0d54ah		;a429   ; 0xD54A envolvente: volumen inicial
	call pon_voz		;a42c   ; pon_voz: Guarda el byte
	pop hl			;a42f
	ld a,(hl)			;a430
	inc hl			;a431
	push hl			;a432
	ld hl,0d558h		;a433   ; 0xD558 envolvente: subida
	call pon_voz		;a436   ; pon_voz: Guarda el byte
	pop hl			;a439
	ld a,(hl)			;a43a
	ld hl,0d55fh		;a43b   ; 0xD55F envolvente: bajada
	call pon_voz		;a43e   ; pon_voz: Guarda el byte
	jr instrumento_orden		;a441   ; instrumento_orden: 1, la envolvente
pon_vibrato:		; Retraso, velocidad y ancho
	xor a			;a443
	ld hl,0d59eh		;a444   ; 0xD59E vibrato: fase
	call pon_voz		;a447   ; pon_voz: Guarda el byte
	ld a,(de)			;a44a
	inc de			;a44b
	ld hl,0d57bh		;a44c   ; 0xD57B vibrato: retraso
	call pon_voz		;a44f   ; pon_voz: Guarda el byte
	ld a,(de)			;a452
	inc de			;a453
	ld hl,0d582h		;a454   ; 0xD582 vibrato: velocidad
	call pon_voz		;a457   ; pon_voz: Guarda el byte
	ld a,(de)			;a45a
	inc de			;a45b
	ld hl,0d589h		;a45c   ; 0xD589 vibrato: ancho
	call pon_voz		;a45f   ; pon_voz: Guarda el byte
	jr instrumento_orden		;a462   ; instrumento_orden: 1, la envolvente
sin_instrumento:		; Ninguno
	ld a,0ffh		;a464
	ld hl,0d574h		;a466   ; 0xD574 envolvente: fase
	call pon_voz		;a469   ; pon_voz: Guarda el byte
	ld hl,0d59eh		;a46c   ; 0xD59E vibrato: fase
	call pon_voz		;a46f   ; pon_voz: Guarda el byte
	ret			;a472
fin_musica:		; 0xFE: calla, y si hay bucle, desde el principio
	xor a			;a473
	ld (0d611h),a		;a474   ; 0xD611 suena musica
	ld (0d508h),a		;a477   ; 0xD508 voz
fin_voz:		; Una voz
	call calla_voz		;a47a   ; calla_voz: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d508h		;a47d   ; 0xD508 voz
	inc (hl)			;a480
	ld a,(hl)			;a481
	cp 007h		;a482
	jr nz,fin_voz		;a484   ; fin_voz: Una voz
	ld a,(0d612h)		;a486   ; 0xD612 se repite
	or a			;a489
	jr z,fin_musica2		;a48a   ; fin_musica2: Vuelve
	ld hl,(0d502h)		;a48c   ; 0xD502 principio
	ld (0d500h),hl		;a48f   ; 0xD500 por donde va
	ld hl,00000h		;a492
	ld (0d504h),hl		;a495   ; 0xD504 tiempo
	ld a,001h		;a498
	ld (0d611h),a		;a49a   ; 0xD611 suena musica
	call empieza_voces		;a49d   ; empieza_voces: Las siete voces
	ld ix,(0d500h)		;a4a0   ; 0xD500 por donde va
	jp paso		;a4a4   ; paso: Lee ordenes y notas hasta la espera
fin_musica2:		; Vuelve
	ret			;a4a7
suelta:		; 0x3F: silencio
	call calla_voz		;a4a8   ; calla_voz: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	jp paso		;a4ab   ; paso: Lee ordenes y notas hasta la espera
calla_voz:		; Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld a,001h		;a4ae
	ld hl,0d56dh		;a4b0   ; 0xD56D callada
	call pon_voz		;a4b3   ; pon_voz: Guarda el byte
	ld a,(0c040h)		;a4b6   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a4b9
	jr z,calla_voz_psg		;a4ba   ; calla_voz_psg: En el PSG solo suenan las tres primeras
	call canal_chip		;a4bc   ; canal_chip: A que canal del chip va esta voz
	cp 006h		;a4bf   ; ¿seis?
	ret z			;a4c1
	ld d,020h		;a4c2   ; 20 a 28: octava y tecla
	call fm_copia		;a4c4   ; fm_copia: Lee la copia
	and 0efh		;a4c7
	ld e,a			;a4c9
	jp fm_pon		;a4ca   ; fm_pon: Registro D + canal, valor E
calla_voz_psg:		; En el PSG solo suenan las tres primeras
	call canal_chip		;a4cd   ; canal_chip: A que canal del chip va esta voz
	cp 003h		;a4d0
	ret nc			;a4d2
	add a,008h		;a4d3
	out (0a0h),a		;a4d5   ; registro del PSG
	xor a			;a4d7
	out (0a1h),a		;a4d8   ; a 0
	ret			;a4da
nota_s:		; Toca la nota A
	ld (0d50ah),a		;a4db   ; 0xD50A nota
	xor a			;a4de
	ld hl,0d56dh		;a4df   ; 0xD56D callada
	call pon_voz		;a4e2   ; pon_voz: Guarda el byte
	ld a,(0c040h)		;a4e5   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a4e8
	jr nz,nota_fm		;a4e9   ; nota_fm: Por el MSX-MUSIC
	call canal_chip		;a4eb   ; canal_chip: A que canal del chip va esta voz
	cp 003h		;a4ee
	ret nc			;a4f0
	call reinicia_env		;a4f1   ; reinicia_env: La envolvente, desde el principio
	ld a,007h		;a4f4
	ld e,0b8h		;a4f6
	call psg_escribe		;a4f8   ; psg_escribe: Registro A, valor E
	ld hl,(0d50ah)		;a4fb   ; 0xD50A nota
	ld h,000h		;a4fe
	add hl,hl			;a500   ; x2
	ld de,0d758h		;a501   ; 0xD758 periodos del PSG
	add hl,de			;a504
	push hl			;a505
	call canal_chip		;a506   ; canal_chip: A que canal del chip va esta voz
	add a,a			;a509   ; x2
	pop hl			;a50a
	ld e,(hl)			;a50b
	inc hl			;a50c
	ld c,e			;a50d
	call psg_escribe		;a50e   ; psg_escribe: Registro A, valor E
	inc a			;a511
	ld e,(hl)			;a512
	ld b,e			;a513
	call psg_escribe		;a514   ; psg_escribe: Registro A, valor E
	ld hl,0d5a5h		;a517   ; 0xD5A5 periodo
	call pon_voz2		;a51a   ; pon_voz2: Guarda la palabra
	ld hl,0d512h		;a51d   ; 0xD512 volumen
	call lee_voz		;a520   ; lee_voz: El byte de la voz D508 en la lista HL
	ld a,00fh		;a523
	ld e,a			;a525
	call canal_chip		;a526   ; canal_chip: A que canal del chip va esta voz
	add a,008h		;a529
psg_escribe:		; Registro A, valor E
	push af			;a52b
	out (0a0h),a		;a52c   ; registro del PSG
	ld a,e			;a52e
	out (0a1h),a		;a52f   ; su valor
	pop af			;a531
	ret			;a532
reinicia_env:		; La envolvente, desde el principio
	ld hl,0d574h		;a533   ; 0xD574 envolvente: fase
	call lee_voz		;a536   ; lee_voz: El byte de la voz D508 en la lista HL
	inc a			;a539
	jr z,reinicia_vib		;a53a   ; reinicia_vib: Y el vibrato
	xor a			;a53c
	call pon_voz		;a53d   ; pon_voz: Guarda el byte
reinicia_vib:		; Y el vibrato
	ld hl,0d59eh		;a540   ; 0xD59E vibrato: fase
	call lee_voz		;a543   ; lee_voz: El byte de la voz D508 en la lista HL
	inc a			;a546
	jr z,reinicia_fin		;a547   ; reinicia_fin: Vuelve
	xor a			;a549
	call pon_voz		;a54a   ; pon_voz: Guarda el byte
reinicia_fin:		; Vuelve
	ret			;a54d
nota_fm:		; Por el MSX-MUSIC: octava y tono de las tablas de D680, tecla e instrumento
	call canal_chip		;a54e   ; canal_chip: A que canal del chip va esta voz
	cp 006h		;a551   ; ¿seis?
	jr z,tambor_s		;a553   ; tambor_s: La voz 6 son los tambores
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
	call fm_pon		;a56e   ; fm_pon: Registro D + canal, valor E
	ld a,(hl)			;a571
	sla b		;a572
	or b			;a574
	push af			;a575
	ld d,020h		;a576   ; 20 a 28: octava y tecla
	ld e,a			;a578
	call fm_pon		;a579   ; fm_pon: Registro D + canal, valor E
	pop af			;a57c
	or 010h		;a57d
	ld d,020h		;a57f   ; 20 a 28: octava y tecla
	ld e,a			;a581
	call fm_pon		;a582   ; fm_pon: Registro D + canal, valor E
	ld hl,0d50bh		;a585   ; 0xD50B instrumento
	call lee_voz		;a588   ; lee_voz: El byte de la voz D508 en la lista HL
	sla a		;a58b   ; x2
	sla a		;a58d   ; x4
	sla a		;a58f   ; x8
	sla a		;a591   ; x16
	ld b,a			;a593
	ld hl,0d512h		;a594   ; 0xD512 volumen
	call lee_voz		;a597   ; lee_voz: El byte de la voz D508 en la lista HL
	ld c,a			;a59a
	ld hl,0d543h		;a59b   ; 0xD543 volumen que se suma
	call lee_voz		;a59e   ; lee_voz: El byte de la voz D508 en la lista HL
	add a,c			;a5a1
	and 00fh		;a5a2   ; 0 a 15
	ld c,a			;a5a4
	xor a			;a5a5
	call pon_voz		;a5a6   ; pon_voz: Guarda el byte
	ld a,00fh		;a5a9
	sub c			;a5ab
	or b			;a5ac
	ld d,030h		;a5ad   ; 30 a 38: instrumento y volumen
	ld e,a			;a5af
	jp fm_pon		;a5b0   ; fm_pon: Registro D + canal, valor E
tambor_s:		; La voz 6 son los tambores: cual, segun la nota
	ld hl,0d512h		;a5b3   ; 0xD512 volumen
	call lee_voz		;a5b6   ; lee_voz: El byte de la voz D508 en la lista HL
	ld c,a			;a5b9
	ld hl,0d543h		;a5ba   ; 0xD543 volumen que se suma
	call lee_voz		;a5bd   ; lee_voz: El byte de la voz D508 en la lista HL
	add a,c			;a5c0
	push af			;a5c1
	xor a			;a5c2
	call pon_voz		;a5c3   ; pon_voz: Guarda el byte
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
	jr z,tambor_plato		;a5dc   ; tambor_plato: Charles
	cp 028h		;a5de   ; ¿recto?
	jp z,tambor_caja		;a5e0   ; tambor_caja: Caja
	cp 021h		;a5e3
	jr z,tambor_bombo		;a5e5   ; tambor_bombo: Bombo
	cp 02fh		;a5e7   ; ¿la barra?
	jp z,tambor_plato2		;a5e9   ; tambor_plato2: Plato
	ld a,(0d5d8h)		;a5ec   ; 0xD5D8 tambores: registro 0E
	and 0fbh		;a5ef
	ld (0d5d8h),a		;a5f1   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a5f4
	ld a,00eh		;a5f5   ; registro 0x0E
	call fm_escribe		;a5f7   ; fm_escribe: Registro A, valor E
	ld hl,0d5d7h		;a5fa   ; 0xD5D7 volumen de tambor y plato
	ld a,(hl)			;a5fd
	and 00fh		;a5fe   ; 0 a 15
	or b			;a600
	ld (hl),a			;a601
	ld e,a			;a602
	ld a,038h		;a603   ; registro 0x38
	call fm_escribe		;a605   ; fm_escribe: Registro A, valor E
	ld a,(0d5d8h)		;a608   ; 0xD5D8 tambores: registro 0E
	or 004h		;a60b
	ld (0d5d8h),a		;a60d   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a610
	ld a,00eh		;a611   ; registro 0x0E
	call fm_escribe		;a613   ; fm_escribe: Registro A, valor E
	ret			;a616
tambor_plato:		; Charles: volumen, y suelta y aprieta su bit
	ld a,(0d5d8h)		;a617   ; 0xD5D8 tambores: registro 0E
	and 0feh		;a61a
	ld (0d5d8h),a		;a61c   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a61f
	ld a,00eh		;a620   ; registro 0x0E
	call fm_escribe		;a622   ; fm_escribe: Registro A, valor E
	ld hl,0d5d6h		;a625   ; 0xD5D6 volumen de caja y charles
	ld a,(hl)			;a628
	and 00fh		;a629   ; 0 a 15
	or b			;a62b
	ld (hl),a			;a62c
	ld e,a			;a62d
	ld a,037h		;a62e   ; registro 0x37
	call fm_escribe		;a630   ; fm_escribe: Registro A, valor E
	ld a,(0d5d8h)		;a633   ; 0xD5D8 tambores: registro 0E
	or 001h		;a636
	ld (0d5d8h),a		;a638   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a63b
	ld a,00eh		;a63c   ; registro 0x0E
	call fm_escribe		;a63e   ; fm_escribe: Registro A, valor E
	ret			;a641
tambor_bombo:		; Bombo
	ld a,(0d5d8h)		;a642   ; 0xD5D8 tambores: registro 0E
	and 0efh		;a645
	ld (0d5d8h),a		;a647   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a64a
	ld a,00eh		;a64b   ; registro 0x0E
	call fm_escribe		;a64d   ; fm_escribe: Registro A, valor E
	ld e,c			;a650
	ld a,036h		;a651   ; registro 0x36
	call fm_escribe		;a653   ; fm_escribe: Registro A, valor E
	ld a,(0d5d8h)		;a656   ; 0xD5D8 tambores: registro 0E
	or 010h		;a659
	ld (0d5d8h),a		;a65b   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a65e
	ld a,00eh		;a65f   ; registro 0x0E
	call fm_escribe		;a661   ; fm_escribe: Registro A, valor E
	ret			;a664
tambor_caja:		; Caja
	ld a,(0d5d8h)		;a665   ; 0xD5D8 tambores: registro 0E
	and 0f7h		;a668
	ld (0d5d8h),a		;a66a   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a66d
	ld a,00eh		;a66e   ; registro 0x0E
	call fm_escribe		;a670   ; fm_escribe: Registro A, valor E
	ld hl,0d5d6h		;a673   ; 0xD5D6 volumen de caja y charles
	ld a,(hl)			;a676
	and 0f0h		;a677   ; los cuatro bits de arriba
	or c			;a679
	ld (hl),a			;a67a
	ld e,a			;a67b
	ld a,037h		;a67c   ; registro 0x37
	call fm_escribe		;a67e   ; fm_escribe: Registro A, valor E
	ld a,(0d5d8h)		;a681   ; 0xD5D8 tambores: registro 0E
	or 008h		;a684
	ld (0d5d8h),a		;a686   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a689
	ld a,00eh		;a68a   ; registro 0x0E
	call fm_escribe		;a68c   ; fm_escribe: Registro A, valor E
	ret			;a68f
tambor_plato2:		; Plato
	ld a,(0d5d8h)		;a690   ; 0xD5D8 tambores: registro 0E
	and 0fdh		;a693
	ld (0d5d8h),a		;a695   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a698
	ld a,00eh		;a699   ; registro 0x0E
	call fm_escribe		;a69b   ; fm_escribe: Registro A, valor E
	ld hl,0d5d7h		;a69e   ; 0xD5D7 volumen de tambor y plato
	ld a,(hl)			;a6a1
	and 0f0h		;a6a2   ; los cuatro bits de arriba
	or c			;a6a4
	ld (hl),a			;a6a5
	ld e,a			;a6a6
	ld a,038h		;a6a7   ; registro 0x38
	call fm_escribe		;a6a9   ; fm_escribe: Registro A, valor E
	ld a,(0d5d8h)		;a6ac   ; 0xD5D8 tambores: registro 0E
	or 002h		;a6af
	ld (0d5d8h),a		;a6b1   ; 0xD5D8 tambores: registro 0E
	ld e,a			;a6b4
	ld a,00eh		;a6b5   ; registro 0x0E
	call fm_escribe		;a6b7   ; fm_escribe: Registro A, valor E
	ret			;a6ba

; ----------------------------------------------------------------------
; ===== ENVOLVENTES DEL PSG =====
; ----------------------------------------------------------------------
envolventes:		; Solo sin MSX-MUSIC
	ld a,(0c040h)		;a6bb   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a6be
	ret nz			;a6bf
	xor a			;a6c0
	ld (0d508h),a		;a6c1   ; 0xD508 voz
envolvente:		; Una voz que este sonando
	ld hl,0d56dh		;a6c4   ; 0xD56D callada
	call lee_voz		;a6c7   ; lee_voz: El byte de la voz D508 en la lista HL
	or a			;a6ca
	jr nz,envolvente_otra		;a6cb   ; envolvente_otra: La siguiente
	ld hl,0d527h		;a6cd   ; 0xD527 canal del chip
	call lee_voz		;a6d0   ; lee_voz: El byte de la voz D508 en la lista HL
	cp 003h		;a6d3
	jr nc,envolvente_otra		;a6d5   ; envolvente_otra: La siguiente
	call volumen_s		;a6d7   ; volumen_s: Volumen
	call vibrato_s		;a6da   ; vibrato_s: Vibrato
envolvente_otra:		; La siguiente
	ld hl,0d508h		;a6dd   ; 0xD508 voz
	inc (hl)			;a6e0
	ld a,(hl)			;a6e1
	cp 007h		;a6e2
	jr nz,envolvente		;a6e4   ; envolvente: Una voz que este sonando
	ret			;a6e6
volumen_s:		; Volumen: arranca, sube hasta el tope y baja hasta 0
	ld hl,0d574h		;a6e7   ; 0xD574 envolvente: fase
	call lee_voz		;a6ea   ; lee_voz: El byte de la voz D508 en la lista HL
	cp 001h		;a6ed
	jr z,volumen_sube		;a6ef   ; volumen_sube: Subiendo
	cp 002h		;a6f1
	jr z,volumen_baja		;a6f3   ; volumen_baja: Bajando
	ld hl,0d54ah		;a6f5   ; 0xD54A envolvente: volumen inicial
	call lee_voz		;a6f8   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d512h		;a6fb   ; 0xD512 volumen
	call pon_voz		;a6fe   ; pon_voz: Guarda el byte
	call volumen_pon		;a701   ; volumen_pon: Lo escribe
	ld hl,0d574h		;a704   ; 0xD574 envolvente: fase
	call sube_voz		;a707   ; sube_voz: Le suma uno
	xor a			;a70a
	ld hl,0d566h		;a70b   ; 0xD566 envolvente: cuenta
	jp pon_voz		;a70e   ; pon_voz: Guarda el byte
volumen_sube:		; Subiendo
	ld hl,0d558h		;a711   ; 0xD558 envolvente: subida
	call lee_voz		;a714   ; lee_voz: El byte de la voz D508 en la lista HL
	ld b,a			;a717
	ld hl,0d566h		;a718   ; 0xD566 envolvente: cuenta
	call sube_voz		;a71b   ; sube_voz: Le suma uno
	cp b			;a71e
	ret nz			;a71f
	xor a			;a720
	call pon_voz		;a721   ; pon_voz: Guarda el byte
	ld hl,0d512h		;a724   ; 0xD512 volumen
	call sube_voz		;a727   ; sube_voz: Le suma uno
	ld e,a			;a72a
	call volumen_pon		;a72b   ; volumen_pon: Lo escribe
	ld hl,0d551h		;a72e   ; 0xD551 envolvente: tope
	call lee_voz		;a731   ; lee_voz: El byte de la voz D508 en la lista HL
	cp e			;a734
	ret nz			;a735
	ld hl,0d574h		;a736   ; 0xD574 envolvente: fase
	call sube_voz		;a739   ; sube_voz: Le suma uno
volumen_baja:		; Bajando
	ld hl,0d55fh		;a73c   ; 0xD55F envolvente: bajada
	call lee_voz		;a73f   ; lee_voz: El byte de la voz D508 en la lista HL
	ld b,a			;a742
	ld hl,0d566h		;a743   ; 0xD566 envolvente: cuenta
	call lee_voz		;a746   ; lee_voz: El byte de la voz D508 en la lista HL
	inc a			;a749
	call pon_voz		;a74a   ; pon_voz: Guarda el byte
	cp b			;a74d
	ret nz			;a74e
	xor a			;a74f
	call pon_voz		;a750   ; pon_voz: Guarda el byte
	ld hl,0d512h		;a753   ; 0xD512 volumen
	call lee_voz		;a756   ; lee_voz: El byte de la voz D508 en la lista HL
	or a			;a759
	ret z			;a75a   ; nada que hacer
	dec a			;a75b
	call pon_voz		;a75c   ; pon_voz: Guarda el byte
volumen_pon:		; Lo escribe
	push af			;a75f
	push de			;a760
	push hl			;a761
	and 00fh		;a762   ; 0 a 15
	ld e,a			;a764
	call canal_chip		;a765   ; canal_chip: A que canal del chip va esta voz
	add a,008h		;a768
	out (0a0h),a		;a76a   ; registro del PSG
	ld a,e			;a76c
	out (0a1h),a		;a76d   ; su valor
	pop hl			;a76f
	pop de			;a770
	pop af			;a771
	ret			;a772
vibrato_s:		; Vibrato: espera, sube el periodo y lo baja
	ld hl,0d59eh		;a773   ; 0xD59E vibrato: fase
	call lee_voz		;a776   ; lee_voz: El byte de la voz D508 en la lista HL
	cp 001h		;a779
	jr z,vibrato_espera		;a77b   ; vibrato_espera: El retraso
	cp 002h		;a77d
	jr z,vibrato_mas		;a77f   ; vibrato_mas: Subiendo
	cp 003h		;a781
	jr z,vibrato_menos		;a783   ; vibrato_menos: Bajando
	ld hl,0d57bh		;a785   ; 0xD57B vibrato: retraso
	call lee_voz		;a788   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a78b   ; 0xD597 vibrato: cuenta
	call pon_voz		;a78e   ; pon_voz: Guarda el byte
	ld hl,0d59eh		;a791   ; 0xD59E vibrato: fase
	jp sube_voz		;a794   ; sube_voz: Le suma uno
vibrato_espera:		; El retraso
	ld hl,0d597h		;a797   ; 0xD597 vibrato: cuenta
	call baja_voz		;a79a   ; baja_voz: Le quita uno
	or a			;a79d
	ret nz			;a79e
	ld hl,0d59eh		;a79f   ; 0xD59E vibrato: fase
	call sube_voz		;a7a2   ; sube_voz: Le suma uno
	ld hl,0d582h		;a7a5   ; 0xD582 vibrato: velocidad
	call lee_voz		;a7a8   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a7ab   ; 0xD597 vibrato: cuenta
	call pon_voz		;a7ae   ; pon_voz: Guarda el byte
	xor a			;a7b1
	ld hl,0d590h		;a7b2   ; 0xD590 vibrato: paso
	jp pon_voz		;a7b5   ; pon_voz: Guarda el byte
vibrato_mas:		; Subiendo
	ld hl,0d597h		;a7b8   ; 0xD597 vibrato: cuenta
	call baja_voz		;a7bb   ; baja_voz: Le quita uno
	or a			;a7be
	ret nz			;a7bf
	ld hl,0d582h		;a7c0   ; 0xD582 vibrato: velocidad
	call lee_voz		;a7c3   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a7c6   ; 0xD597 vibrato: cuenta
	call pon_voz		;a7c9   ; pon_voz: Guarda el byte
	ld hl,0d5a5h		;a7cc   ; 0xD5A5 periodo
	call lee_voz2		;a7cf   ; lee_voz2: La palabra
	inc bc			;a7d2
	call pon_voz2		;a7d3   ; pon_voz2: Guarda la palabra
	call periodo_pon		;a7d6   ; periodo_pon: Escribe el periodo
	ld hl,0d590h		;a7d9   ; 0xD590 vibrato: paso
	call sube_voz		;a7dc   ; sube_voz: Le suma uno
	ld b,a			;a7df
	ld hl,0d589h		;a7e0   ; 0xD589 vibrato: ancho
	call lee_voz		;a7e3   ; lee_voz: El byte de la voz D508 en la lista HL
	cp b			;a7e6
	ret nz			;a7e7
	xor a			;a7e8
	ld hl,0d590h		;a7e9   ; 0xD590 vibrato: paso
	call pon_voz		;a7ec   ; pon_voz: Guarda el byte
	ld hl,0d59eh		;a7ef   ; 0xD59E vibrato: fase
	jp sube_voz		;a7f2   ; sube_voz: Le suma uno
vibrato_menos:		; Bajando
	ld hl,0d597h		;a7f5   ; 0xD597 vibrato: cuenta
	call baja_voz		;a7f8   ; baja_voz: Le quita uno
	or a			;a7fb
	ret nz			;a7fc
	ld hl,0d582h		;a7fd   ; 0xD582 vibrato: velocidad
	call lee_voz		;a800   ; lee_voz: El byte de la voz D508 en la lista HL
	ld hl,0d597h		;a803   ; 0xD597 vibrato: cuenta
	call pon_voz		;a806   ; pon_voz: Guarda el byte
	ld hl,0d5a5h		;a809   ; 0xD5A5 periodo
	call lee_voz2		;a80c   ; lee_voz2: La palabra
	dec bc			;a80f
	call pon_voz2		;a810   ; pon_voz2: Guarda la palabra
	call periodo_pon		;a813   ; periodo_pon: Escribe el periodo
	ld hl,0d590h		;a816   ; 0xD590 vibrato: paso
	call sube_voz		;a819   ; sube_voz: Le suma uno
	ld b,a			;a81c
	ld hl,0d589h		;a81d   ; 0xD589 vibrato: ancho
	call lee_voz		;a820   ; lee_voz: El byte de la voz D508 en la lista HL
	cp b			;a823
	ret nz			;a824
	xor a			;a825
	ld hl,0d590h		;a826   ; 0xD590 vibrato: paso
	call pon_voz		;a829   ; pon_voz: Guarda el byte
	ld hl,0d59eh		;a82c   ; 0xD59E vibrato: fase
	jp baja_voz		;a82f   ; baja_voz: Le quita uno
periodo_pon:		; Escribe el periodo
	call canal_chip		;a832   ; canal_chip: A que canal del chip va esta voz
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
por16:		; HL x 16
	add hl,hl			;a846   ; x2
	add hl,hl			;a847   ; x4
	add hl,hl			;a848   ; x8
	add hl,hl			;a849   ; x16
	ret			;a84a

; ----------------------------------------------------------------------
; DATOS volumenes_s: Volumen por volumen: 16 x 16
;   0xa84b..0xa94b  (256 bytes)

; ----------------------------------------------------------------------
; ===== TABLAS =====
; ----------------------------------------------------------------------
DATA_volumenes_s:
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
; DATOS p_instr: Los instrumentos del PSG: 16 punteros
;   0xa94b..0xa96b  (32 bytes)
DATA_p_instr:
	defw 0a971h,0a971h,0a971h,0a971h,0a971h,0a971h,0a971h,0a971h	; a94b
	defw 0a971h,0a971h,0a971h,0a971h,0a971h,0a978h,0a978h,0a978h	; a95b

; ----------------------------------------------------------------------
; DATOS envs: Dos envolventes: tope, subida y bajada
;   0xa96b..0xa971  (6 bytes)
DATA_envs:
	defb 00eh,004h,005h	; a96b
	defb 00dh,008h,002h	; a96e

; ----------------------------------------------------------------------
; DATOS instrs: Sus ordenes: 1, envolvente; 2, vibrato; 0, fin
;   0xa971..0xa982  (17 bytes)
DATA_instrs:
	defb 001h,000h,002h,008h,002h,002h,000h,001h,001h,000h,078h,0a1h,021h,0f2h,0d5h,0c3h	; a971  ..........x.!...
	defb 096h	; a981

; ----------------------------------------------------------------------
; DATOS resto_a982: Un trozo del motor ensamblado antes. Nadie lo lee
;   0xa982..0xaa00  (126 bytes)
DATA_resto_a982:
	defb 0a1h,021h,0ebh,0d5h,0cdh,09ch,0a1h,0b7h,0c0h,021h,0d6h,0d5h,0cdh,059h,0a1h,021h	; a982  .!.......!...Y.!
	defb 0ebh,0d5h,0cdh,078h,0a1h,021h,012h,0d5h,0cdh,059h,0a1h,0feh,00fh,030h,007h,03ch	; a992  ...x.!...Y...0.<
	defb 0cdh,078h,0a1h,0cdh,0d0h,0a7h,021h,0e4h,0d5h,0cdh,096h,0a1h,047h,021h,0ddh,0d5h	; a9a2  .x....!.....G!..
	defb 0cdh,059h,0a1h,0b8h,0c0h,0afh,021h,0e4h,0d5h,0cdh,078h,0a1h,021h,0f2h,0d5h,0c3h	; a9b2  .Y....!...x.!...
	defb 09ch,0a1h,029h,029h,029h,029h,0c9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh	; a9c2  ..))))..........
	defb 0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh,0a9h,0efh	; a9d2  ................
	defb 0a9h,0fah,0a9h,0fah,0a9h,0fah,0a9h,00eh,008h,004h,00eh,005h,006h,001h,000h,002h	; a9e2  ................
	defb 008h,002h,002h,004h,008h,002h,002h,000h,001h,001h,000h,000h,000h,000h	; a9f2  ..............

; ----------------------------------------------------------------------
; DATOS p_musicas: Donde empieza cada musica
;   0xaa00..0xaa04  (4 bytes)
DATA_p_musicas:
	defb 004h,0aah,03eh,0b0h	; aa00

; ----------------------------------------------------------------------
; DATOS musica_0: La partitura: bits 7 y 6 a 1, orden; si no, voz y nota. C0,
;   espera; FE, fin
;   0xaa04..0xb03e  (1594 bytes)
DATA_musica_0:
	defb 0fbh,0f6h,000h,000h,0f3h,000h,00fh,0f2h,000h,007h,0f1h,0f0h,000h,080h,03fh,0f6h	; aa04  ..............?.
	defb 001h,001h,0f3h,001h,00dh,0f2h,001h,009h,081h,021h,0f6h,002h,003h,0f3h,002h,00dh	; aa14  .........!......
	defb 0f2h,002h,009h,082h,01ch,0f6h,003h,002h,0f3h,003h,00fh,0f2h,003h,00fh,083h,009h	; aa24  ................
	defb 0f6h,004h,006h,0f3h,004h,00ch,084h,015h,0f6h,005h,006h,0f3h,005h,00eh,0f6h,006h	; aa34  ................
	defb 006h,0f3h,006h,00fh,086h,009h,0c0h,018h,083h,009h,084h,015h,086h,009h,0c0h,018h	; aa44  ................
	defb 080h,021h,083h,009h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h,021h,082h	; aa54  .!............!.
	defb 01ch,083h,009h,084h,015h,0c0h,018h,080h,01ch,081h,03fh,082h,03fh,083h,009h,084h	; aa64  ..........?.?...
	defb 015h,086h,009h,0c0h,018h,081h,021h,082h,01ch,083h,009h,084h,015h,086h,009h,0c0h	; aa74  ......!.........
	defb 018h,080h,021h,081h,03fh,082h,03fh,083h,009h,0fah,004h,002h,084h,015h,085h,010h	; aa84  ..!.?.?.........
	defb 0c0h,018h,081h,021h,082h,01ch,083h,009h,084h,015h,0c0h,018h,080h,023h,081h,020h	; aa94  ...!.........#.
	defb 082h,01ch,083h,008h,084h,015h,086h,009h,0c0h,018h,083h,008h,084h,015h,086h,009h	; aaa4  ................
	defb 0c0h,018h,083h,008h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h,020h,082h	; aab4  .............. .
	defb 01ch,083h,008h,084h,015h,0c0h,018h,080h,026h,081h,03fh,082h,03fh,083h,008h,084h	; aac4  ........&.?.?...
	defb 015h,086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,008h,084h,015h,086h,009h,0c0h	; aad4  ...... .........
	defb 00ch,086h,009h,0c0h,00ch,081h,03fh,082h,03fh,083h,008h,0fah,004h,002h,084h,015h	; aae4  ......?.?.......
	defb 085h,010h,0c0h,018h,081h,020h,082h,01ch,083h,008h,084h,015h,0c0h,018h,080h,025h	; aaf4  ..... .........%
	defb 081h,021h,082h,01ch,083h,007h,084h,015h,086h,009h,0c0h,018h,083h,007h,084h,015h	; ab04  .!..............
	defb 086h,009h,0c0h,018h,083h,007h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h	; ab14  ................
	defb 021h,082h,01ch,083h,007h,084h,015h,0c0h,018h,080h,028h,081h,03fh,082h,03fh,083h	; ab24  !.........(.?.?.
	defb 007h,084h,015h,086h,009h,0c0h,018h,081h,021h,082h,01ch,083h,007h,084h,015h,086h	; ab34  ........!.......
	defb 009h,0c0h,018h,081h,03fh,082h,03fh,083h,007h,0fah,004h,002h,084h,015h,085h,010h	; ab44  ....?.?.........
	defb 0c0h,018h,081h,021h,082h,01ch,083h,007h,084h,015h,0c0h,018h,080h,026h,081h,01eh	; ab54  ...!.........&..
	defb 082h,01ah,083h,006h,084h,015h,086h,009h,0c0h,018h,083h,006h,084h,015h,086h,009h	; ab64  ................
	defb 0c0h,018h,083h,006h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,080h,023h,081h	; ab74  ..............#.
	defb 01eh,082h,01ah,083h,006h,084h,015h,0c0h,018h,081h,03fh,082h,03fh,083h,006h,084h	; ab84  ..........?.?...
	defb 015h,086h,009h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h,015h,086h,009h,0c0h	; ab94  ................
	defb 00ch,086h,009h,0c0h,00ch,081h,03fh,082h,03fh,083h,006h,0fah,004h,002h,084h,015h	; aba4  ......?.?.......
	defb 085h,010h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h,015h,0c0h,018h,080h,03fh	; abb4  ...............?
	defb 081h,01fh,082h,01ah,083h,007h,084h,015h,086h,009h,0c0h,018h,083h,007h,084h,015h	; abc4  ................
	defb 086h,009h,0c0h,018h,080h,01fh,083h,007h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; abd4  ................
	defb 018h,081h,01fh,082h,01ah,083h,007h,084h,015h,0c0h,018h,080h,01ah,081h,03fh,082h	; abe4  ..............?.
	defb 03fh,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ah,083h,007h,084h	; abf4  ?...............
	defb 015h,086h,009h,0c0h,018h,080h,01fh,081h,03fh,082h,03fh,083h,007h,0fah,004h,002h	; ac04  ........?.?.....
	defb 084h,015h,085h,010h,0c0h,018h,081h,01fh,082h,01ah,083h,007h,084h,015h,0c0h,018h	; ac14  ................
	defb 080h,021h,081h,01eh,082h,01ah,083h,006h,084h,015h,086h,009h,0c0h,018h,083h,006h	; ac24  .!..............
	defb 084h,015h,086h,009h,0c0h,018h,083h,006h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; ac34  ................
	defb 018h,081h,01eh,082h,01ah,083h,006h,084h,015h,0c0h,018h,080h,026h,081h,03fh,082h	; ac44  ............&.?.
	defb 03fh,083h,006h,084h,015h,086h,009h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h	; ac54  ?...............
	defb 015h,086h,009h,0c0h,018h,080h,021h,081h,03fh,082h,03fh,083h,006h,0fah,004h,002h	; ac64  ......!.?.?.....
	defb 084h,015h,085h,010h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h,015h,0c0h,018h	; ac74  ................
	defb 080h,01fh,081h,01fh,082h,01ch,083h,005h,084h,015h,086h,009h,0c0h,018h,083h,005h	; ac84  ................
	defb 084h,015h,086h,009h,0c0h,018h,083h,005h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; ac94  ................
	defb 018h,081h,01fh,082h,01ch,083h,005h,084h,015h,0c0h,018h,081h,03fh,082h,03fh,083h	; aca4  ............?.?.
	defb 005h,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ch,083h,005h,084h,015h,086h	; acb4  ................
	defb 009h,0c0h,018h,080h,01fh,081h,03fh,082h,03fh,083h,005h,0fah,004h,002h,084h,015h	; acc4  ......?.?.......
	defb 085h,010h,0c0h,018h,080h,020h,081h,01fh,082h,01ch,083h,005h,084h,015h,0c0h,018h	; acd4  ..... ..........
	defb 081h,020h,082h,01ch,083h,008h,086h,009h,0c0h,018h,083h,008h,085h,010h,0c0h,018h	; ace4  . ..............
	defb 083h,008h,085h,010h,086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,008h,085h,010h	; acf4  ......... ......
	defb 0c0h,018h,081h,03fh,082h,03fh,083h,008h,085h,010h,086h,009h,0c0h,018h,081h,020h	; ad04  ...?.?.........
	defb 082h,01ch,083h,008h,085h,010h,0c0h,018h,081h,03fh,082h,03fh,083h,008h,085h,010h	; ad14  .........?.?....
	defb 086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,008h,085h,010h,0c0h,018h,080h,03fh	; ad24  ..... .........?
	defb 081h,021h,082h,01ch,083h,009h,084h,018h,086h,009h,0c0h,018h,083h,009h,084h,015h	; ad34  .!..............
	defb 086h,009h,0c0h,018h,080h,021h,083h,009h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; ad44  .....!..........
	defb 018h,081h,021h,082h,01ch,083h,009h,084h,015h,0c0h,018h,080h,01ch,081h,03fh,082h	; ad54  ..!...........?.
	defb 03fh,083h,009h,084h,015h,086h,009h,0c0h,018h,081h,021h,082h,01ch,083h,009h,084h	; ad64  ?.........!.....
	defb 015h,086h,009h,0c0h,018h,080h,021h,081h,03fh,082h,03fh,083h,009h,0fah,004h,002h	; ad74  ......!.?.?.....
	defb 084h,015h,085h,010h,0c0h,018h,081h,021h,082h,01ch,083h,009h,084h,015h,0c0h,018h	; ad84  .......!........
	defb 080h,023h,081h,020h,082h,01ch,083h,008h,084h,015h,086h,009h,0c0h,018h,083h,008h	; ad94  .#. ............
	defb 084h,015h,086h,009h,0c0h,018h,083h,008h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; ada4  ................
	defb 018h,081h,020h,082h,01ch,083h,008h,084h,015h,0c0h,018h,080h,026h,081h,03fh,082h	; adb4  .. .........&.?.
	defb 03fh,083h,008h,084h,015h,086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,008h,084h	; adc4  ?......... .....
	defb 015h,086h,009h,0c0h,00ch,086h,009h,0c0h,00ch,081h,03fh,082h,03fh,083h,008h,0fah	; add4  ..........?.?...
	defb 004h,002h,084h,015h,085h,010h,0c0h,018h,081h,020h,082h,01ch,083h,008h,084h,015h	; ade4  ......... ......
	defb 0c0h,018h,080h,025h,081h,021h,082h,01ah,083h,007h,084h,015h,086h,009h,0c0h,018h	; adf4  ...%.!..........
	defb 083h,007h,084h,015h,086h,009h,0c0h,018h,083h,007h,0fah,004h,002h,084h,015h,085h	; ae04  ................
	defb 010h,0c0h,018h,081h,021h,082h,01ah,083h,007h,084h,015h,0c0h,018h,080h,028h,081h	; ae14  ....!.........(.
	defb 03fh,082h,03fh,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,021h,082h,01ah,083h	; ae24  ?.?.........!...
	defb 007h,084h,015h,086h,009h,0c0h,018h,081h,03fh,082h,03fh,083h,007h,0fah,004h,002h	; ae34  ........?.?.....
	defb 084h,015h,085h,010h,0c0h,018h,081h,021h,082h,01ah,083h,007h,084h,015h,0c0h,018h	; ae44  .......!........
	defb 080h,026h,081h,01eh,082h,01ah,083h,006h,084h,015h,086h,009h,0c0h,018h,083h,006h	; ae54  .&..............
	defb 084h,015h,086h,009h,0c0h,018h,083h,006h,0fah,004h,002h,084h,015h,085h,010h,0c0h	; ae64  ................
	defb 018h,080h,023h,081h,01eh,082h,01ah,083h,006h,084h,015h,0c0h,018h,081h,03fh,082h	; ae74  ..#...........?.
	defb 03fh,083h,006h,084h,015h,086h,009h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h	; ae84  ?...............
	defb 015h,086h,009h,0c0h,00ch,086h,009h,0c0h,00ch,081h,03fh,082h,03fh,083h,006h,0fah	; ae94  ..........?.?...
	defb 004h,002h,084h,015h,085h,010h,0c0h,018h,081h,01eh,082h,01ah,083h,006h,084h,015h	; aea4  ................
	defb 0c0h,018h,080h,03fh,081h,01dh,082h,01ah,083h,005h,084h,015h,086h,009h,0c0h,018h	; aeb4  ...?............
	defb 083h,005h,084h,015h,086h,009h,0c0h,018h,080h,024h,083h,005h,0fah,004h,002h,084h	; aec4  .........$......
	defb 015h,085h,010h,0c0h,018h,081h,01dh,082h,01ah,083h,005h,084h,015h,0c0h,018h,080h	; aed4  ................
	defb 021h,081h,03fh,082h,03fh,083h,005h,084h,015h,086h,009h,0c0h,018h,081h,01dh,082h	; aee4  !.?.?...........
	defb 01ah,083h,005h,084h,015h,086h,009h,0c0h,018h,080h,024h,081h,03fh,082h,03fh,083h	; aef4  ..........$.?.?.
	defb 005h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,01ah,083h,005h	; af04  ................
	defb 084h,015h,0c0h,018h,080h,026h,081h,01fh,082h,01ah,083h,007h,084h,015h,086h,009h	; af14  .....&..........
	defb 0c0h,018h,083h,007h,084h,015h,086h,009h,0c0h,018h,083h,007h,0fah,004h,002h,084h	; af24  ................
	defb 015h,085h,010h,0c0h,018h,081h,01fh,082h,01ah,083h,007h,084h,015h,0c0h,018h,080h	; af34  ................
	defb 023h,081h,03fh,082h,03fh,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h	; af44  #.?.?...........
	defb 01ah,083h,007h,084h,015h,086h,009h,0c0h,018h,080h,01fh,081h,03fh,082h,03fh,083h	; af54  ............?.?.
	defb 007h,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h,01fh,082h,01ah,083h,007h	; af64  ................
	defb 084h,015h,0c0h,018h,080h,021h,081h,01dh,082h,01ah,083h,005h,084h,015h,086h,009h	; af74  .....!..........
	defb 0c0h,018h,083h,005h,084h,015h,086h,009h,0c0h,018h,083h,005h,0fah,004h,002h,084h	; af84  ................
	defb 015h,085h,010h,086h,009h,0c0h,018h,081h,01dh,082h,01ah,083h,005h,084h,015h,086h	; af94  ................
	defb 009h,0c0h,018h,081h,03fh,082h,03fh,083h,005h,084h,015h,086h,009h,0c0h,018h,081h	; afa4  ....?.?.........
	defb 01dh,082h,01ah,083h,005h,084h,015h,086h,009h,0c0h,018h,081h,03fh,082h,03fh,083h	; afb4  ............?.?.
	defb 005h,0fah,004h,002h,084h,015h,085h,010h,086h,009h,0c0h,018h,080h,023h,081h,01dh	; afc4  .............#..
	defb 082h,01ah,083h,005h,084h,015h,086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,004h	; afd4  ........... ....
	defb 084h,015h,086h,009h,0c0h,018h,083h,004h,084h,015h,0c0h,018h,083h,004h,0fah,004h	; afe4  ................
	defb 002h,084h,015h,085h,010h,086h,009h,0c0h,018h,081h,020h,082h,01ch,083h,004h,084h	; aff4  .......... .....
	defb 015h,086h,009h,0c0h,018h,081h,03fh,082h,03fh,083h,004h,084h,015h,086h,009h,0c0h	; b004  ......?.?.......
	defb 018h,081h,020h,082h,01ch,083h,004h,084h,015h,0c0h,018h,081h,03fh,082h,03fh,083h	; b014  .. .........?.?.
	defb 004h,085h,010h,086h,009h,0c0h,00ch,085h,010h,0c0h,00ch,081h,020h,082h,01ch,083h	; b024  ............ ...
	defb 004h,085h,010h,0c0h,00ch,085h,010h,0c0h,00ch,0feh	; b034  ..........

; ----------------------------------------------------------------------
; DATOS musica_1: La partitura: bits 7 y 6 a 1, orden; si no, voz y nota. C0,
;   espera; FE, fin
;   0xb03e..0xbb47  (2825 bytes)
DATA_musica_1:
	defb 0fbh,0f6h,000h,000h,0f3h,000h,00fh,0f2h,000h,009h,0f1h,004h,001h,080h,021h,0f6h	; b03e  ..............!.
	defb 001h,001h,0f3h,001h,00eh,0f2h,001h,00bh,081h,01dh,0f6h,002h,003h,0f3h,002h,00eh	; b04e  ................
	defb 0f2h,002h,00bh,082h,01ah,0f6h,003h,002h,0f3h,003h,00eh,0f2h,003h,00dh,083h,00eh	; b05e  ................
	defb 0f6h,004h,006h,0f3h,004h,00ch,084h,015h,0f6h,005h,006h,0f3h,005h,00eh,0f6h,006h	; b06e  ................
	defb 006h,0f3h,006h,00fh,086h,009h,0c0h,018h,083h,00eh,084h,015h,086h,009h,0c0h,018h	; b07e  ................
	defb 081h,01ch,082h,018h,083h,00eh,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,080h	; b08e  ................
	defb 026h,083h,00eh,084h,015h,0c0h,018h,081h,01ch,082h,018h,083h,00eh,084h,015h,086h	; b09e  &...............
	defb 009h,0c0h,018h,081h,01dh,082h,01ah,083h,00eh,084h,015h,086h,009h,0c0h,018h,080h	; b0ae  ................
	defb 024h,083h,00eh,0fah,004h,002h,084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,01ah	; b0be  $...............
	defb 083h,00eh,084h,015h,0c0h,018h,083h,00eh,084h,015h,086h,009h,0c0h,018h,080h,01fh	; b0ce  ................
	defb 081h,01dh,082h,01ah,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,018h	; b0de  ................
	defb 083h,00eh,084h,015h,085h,010h,0c0h,018h,083h,00eh,084h,015h,0c0h,018h,080h,022h	; b0ee  ..............."
	defb 081h,01ch,082h,018h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01dh,082h,01ah	; b0fe  ................
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,083h,00ch,084h,015h,085h,010h,0c0h,018h	; b10e  ................
	defb 080h,021h,081h,01fh,082h,01ch,083h,00ch,084h,015h,0c0h,018h,083h,00ah,084h,015h	; b11e  .!..............
	defb 086h,009h,0c0h,018h,083h,00ah,084h,015h,086h,009h,0c0h,018h,081h,01dh,082h,01ah	; b12e  ................
	defb 083h,00ah,084h,015h,085h,010h,0c0h,018h,083h,00ah,084h,015h,0c0h,018h,081h,01dh	; b13e  ................
	defb 082h,01ah,083h,00ah,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ch,083h,00ah	; b14e  ................
	defb 084h,015h,086h,009h,0c0h,018h,080h,01dh,083h,00ah,084h,015h,085h,010h,0c0h,018h	; b15e  ................
	defb 081h,01fh,082h,01ch,083h,00ah,084h,015h,0c0h,018h,083h,00ah,084h,015h,086h,009h	; b16e  ................
	defb 0c0h,018h,081h,01fh,082h,01ch,083h,00ah,084h,015h,086h,009h,0c0h,018h,081h,01dh	; b17e  ................
	defb 082h,01ah,083h,00ah,084h,015h,085h,010h,0c0h,018h,083h,00ah,084h,015h,0c0h,018h	; b18e  ................
	defb 081h,01dh,082h,01ah,083h,00ah,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ch	; b19e  ................
	defb 083h,00ah,084h,015h,086h,009h,0c0h,018h,080h,021h,083h,009h,084h,015h,085h,010h	; b1ae  .........!......
	defb 0c0h,018h,080h,01fh,081h,01dh,082h,01ah,083h,009h,084h,015h,0c0h,018h,080h,01fh	; b1be  ................
	defb 083h,007h,084h,015h,086h,009h,0c0h,018h,083h,007h,084h,015h,086h,009h,0c0h,018h	; b1ce  ................
	defb 081h,01ch,082h,018h,083h,007h,084h,015h,085h,010h,0c0h,018h,080h,01ch,083h,007h	; b1de  ................
	defb 084h,015h,0c0h,018h,081h,01ch,082h,018h,083h,007h,084h,015h,086h,009h,0c0h,018h	; b1ee  ................
	defb 081h,01dh,082h,01ah,083h,007h,084h,015h,086h,009h,0c0h,018h,080h,018h,083h,007h	; b1fe  ................
	defb 084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,01ah,083h,007h,084h,015h,0c0h,018h	; b20e  ................
	defb 083h,007h,084h,015h,086h,009h,0c0h,018h,080h,022h,081h,01dh,082h,01ah,083h,007h	; b21e  ........."......
	defb 084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,018h,083h,007h,084h,015h,085h,010h	; b22e  ................
	defb 0c0h,018h,083h,007h,084h,015h,0c0h,018h,080h,021h,081h,01ch,082h,018h,083h,007h	; b23e  .........!......
	defb 084h,015h,086h,009h,0c0h,018h,081h,01dh,082h,01ah,083h,007h,084h,015h,086h,009h	; b24e  ................
	defb 0c0h,018h,080h,01fh,083h,00ah,084h,015h,085h,010h,0c0h,018h,080h,021h,081h,03fh	; b25e  .............!.?
	defb 082h,03fh,083h,00ah,084h,015h,0c0h,018h,081h,01fh,082h,01ch,083h,009h,084h,015h	; b26e  .?..............
	defb 086h,009h,0c0h,018h,081h,021h,082h,01ch,083h,009h,084h,015h,086h,009h,0c0h,018h	; b27e  .....!..........
	defb 081h,022h,082h,03fh,083h,03fh,084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,01ch	; b28e  .".?.?..........
	defb 083h,009h,084h,015h,0c0h,018h,081h,01fh,082h,01ch,083h,009h,084h,015h,086h,009h	; b29e  ................
	defb 0c0h,018h,081h,021h,082h,03fh,083h,03fh,084h,015h,086h,009h,0c0h,018h,081h,01ch	; b2ae  ...!.?.?........
	defb 082h,01ch,083h,009h,084h,015h,085h,010h,0c0h,018h,080h,01ch,081h,01dh,082h,01ch	; b2be  ................
	defb 083h,009h,084h,015h,0c0h,018h,081h,01fh,082h,03fh,083h,03fh,084h,015h,086h,009h	; b2ce  .........?.?....
	defb 0c0h,018h,081h,01ch,082h,01ch,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01dh	; b2de  ................
	defb 082h,01ch,083h,03fh,084h,015h,085h,010h,0c0h,018h,081h,01fh,082h,03fh,083h,010h	; b2ee  ...?.........?..
	defb 084h,015h,0c0h,018h,081h,01fh,082h,022h,083h,03fh,084h,015h,086h,009h,0c0h,018h	; b2fe  .......".?......
	defb 081h,01dh,082h,021h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,01fh	; b30e  ...!............
	defb 083h,013h,084h,015h,085h,010h,0c0h,018h,081h,021h,082h,01ch,084h,015h,0c0h,018h	; b31e  .........!......
	defb 080h,021h,081h,01dh,082h,01ah,083h,00eh,084h,015h,086h,009h,0c0h,018h,083h,00eh	; b32e  .!..............
	defb 084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,018h,083h,00eh,084h,015h,085h,010h	; b33e  ................
	defb 0c0h,018h,080h,026h,083h,00eh,084h,015h,0c0h,018h,081h,01ch,082h,018h,083h,00eh	; b34e  ...&............
	defb 084h,015h,086h,009h,0c0h,018h,081h,01dh,082h,01ah,083h,00eh,084h,015h,086h,009h	; b35e  ................
	defb 0c0h,018h,080h,024h,083h,00eh,084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,01ah	; b36e  ...$............
	defb 083h,00eh,084h,015h,0c0h,018h,083h,00eh,084h,015h,086h,009h,0c0h,018h,080h,028h	; b37e  ...............(
	defb 081h,01dh,082h,01ah,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,018h	; b38e  ................
	defb 083h,00eh,084h,015h,085h,010h,0c0h,018h,083h,00eh,084h,015h,0c0h,018h,080h,026h	; b39e  ...............&
	defb 081h,01ch,082h,018h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01dh,082h,01ah	; b3ae  ................
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,080h,028h,083h,009h,084h,015h,085h,010h	; b3be  .........(......
	defb 0c0h,018h,081h,021h,082h,01dh,083h,009h,084h,015h,0c0h,018h,083h,00ch,084h,015h	; b3ce  ...!............
	defb 086h,009h,0c0h,018h,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ch	; b3de  ................
	defb 083h,00ch,084h,015h,085h,010h,0c0h,018h,083h,00ch,084h,015h,0c0h,018h,081h,01fh	; b3ee  ................
	defb 082h,01ch,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,021h,082h,01dh,083h,00ch	; b3fe  ...........!....
	defb 084h,015h,086h,009h,0c0h,018h,083h,00ch,084h,015h,085h,010h,0c0h,018h,080h,024h	; b40e  ...............$
	defb 081h,021h,082h,01dh,083h,00ch,084h,015h,0c0h,018h,083h,00ch,084h,015h,086h,009h	; b41e  .!..............
	defb 0c0h,018h,081h,021h,082h,01dh,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,01fh	; b42e  ...!............
	defb 082h,01ch,083h,00ch,084h,015h,085h,010h,0c0h,018h,083h,00ch,084h,015h,0c0h,018h	; b43e  ................
	defb 081h,01fh,082h,01ch,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,021h,082h,01dh	; b44e  .............!..
	defb 083h,00ch,084h,015h,086h,009h,0c0h,018h,080h,028h,083h,00ah,084h,015h,085h,010h	; b45e  .........(......
	defb 0c0h,018h,081h,01fh,082h,01ch,083h,00ah,084h,015h,0c0h,018h,080h,029h,083h,007h	; b46e  .............)..
	defb 084h,015h,086h,009h,0c0h,018h,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,01dh	; b47e  ................
	defb 082h,01ah,083h,007h,084h,015h,085h,010h,0c0h,018h,080h,028h,083h,007h,084h,015h	; b48e  ...........(....
	defb 0c0h,018h,081h,01dh,082h,01ah,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,01fh	; b49e  ................
	defb 082h,01ch,083h,007h,084h,015h,086h,009h,0c0h,018h,080h,026h,083h,007h,084h,015h	; b4ae  ...........&....
	defb 085h,010h,0c0h,018h,081h,01fh,082h,01ch,083h,007h,084h,015h,0c0h,018h,080h,02bh	; b4be  ...............+
	defb 083h,007h,084h,015h,086h,009h,0c0h,018h,081h,01fh,082h,01ch,083h,007h,084h,015h	; b4ce  ................
	defb 086h,009h,0c0h,018h,081h,01dh,082h,01ah,083h,007h,084h,015h,085h,010h,0c0h,018h	; b4de  ................
	defb 080h,029h,083h,007h,084h,015h,0c0h,018h,081h,01dh,082h,01ah,083h,007h,084h,015h	; b4ee  .)..............
	defb 086h,009h,0c0h,018h,081h,01fh,082h,01ch,083h,007h,084h,015h,086h,009h,0c0h,018h	; b4fe  ................
	defb 080h,028h,083h,00ah,084h,015h,085h,010h,0c0h,018h,081h,03fh,082h,03fh,083h,00ah	; b50e  .(.........?.?..
	defb 084h,015h,0c0h,018h,080h,026h,081h,022h,082h,01dh,083h,009h,084h,015h,086h,009h	; b51e  .....&."........
	defb 0c0h,018h,081h,021h,082h,01ch,083h,009h,084h,015h,086h,009h,0c0h,018h,081h,01fh	; b52e  ...!............
	defb 082h,01ah,083h,009h,084h,015h,085h,010h,0c0h,018h,081h,01dh,082h,019h,083h,009h	; b53e  ................
	defb 084h,015h,0c0h,018h,081h,01ch,082h,016h,083h,009h,084h,015h,086h,009h,0c0h,018h	; b54e  ................
	defb 081h,01ah,082h,015h,083h,009h,084h,015h,086h,009h,0c0h,018h,081h,019h,082h,013h	; b55e  ................
	defb 083h,009h,084h,015h,085h,010h,0c0h,018h,080h,025h,081h,016h,082h,010h,083h,009h	; b56e  .........%......
	defb 084h,015h,0c0h,018h,081h,015h,082h,01dh,083h,010h,084h,015h,086h,009h,0c0h,018h	; b57e  ................
	defb 081h,013h,082h,01ch,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,011h,082h,01ah	; b58e  ................
	defb 083h,00dh,084h,015h,085h,010h,0c0h,018h,081h,010h,082h,019h,083h,00ah,084h,015h	; b59e  ................
	defb 0c0h,018h,081h,00eh,082h,016h,083h,007h,084h,015h,086h,009h,0c0h,018h,081h,00dh	; b5ae  ................
	defb 082h,015h,083h,009h,084h,015h,086h,009h,0c0h,018h,081h,00ah,082h,013h,083h,00ah	; b5be  ................
	defb 084h,015h,085h,010h,0c0h,018h,081h,007h,082h,010h,083h,007h,084h,015h,0c0h,018h	; b5ce  ................
	defb 080h,026h,081h,021h,082h,011h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,015h	; b5de  .&.!............
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01fh,083h,00eh,084h,015h,085h,010h	; b5ee  ................
	defb 0c0h,018h,081h,015h,083h,00eh,084h,015h,0c0h,018h,081h,01dh,083h,010h,084h,015h	; b5fe  ................
	defb 086h,009h,0c0h,018h,081h,015h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ch	; b60e  ................
	defb 083h,010h,084h,015h,085h,010h,0c0h,018h,081h,015h,083h,010h,084h,015h,0c0h,018h	; b61e  ................
	defb 080h,029h,081h,01ah,082h,00eh,083h,011h,084h,015h,086h,009h,0c0h,018h,081h,015h	; b62e  .)..............
	defb 083h,011h,084h,015h,086h,009h,0c0h,018h,081h,01ch,083h,011h,084h,015h,085h,010h	; b63e  ................
	defb 0c0h,018h,081h,015h,083h,011h,084h,015h,0c0h,018h,080h,02dh,081h,01dh,083h,00eh	; b64e  ...........-....
	defb 084h,015h,086h,009h,0c0h,018h,081h,015h,083h,00eh,084h,015h,086h,009h,0c0h,018h	; b65e  ................
	defb 081h,021h,083h,00eh,084h,015h,085h,010h,0c0h,018h,081h,015h,083h,00eh,084h,015h	; b66e  .!..............
	defb 0c0h,018h,080h,02bh,081h,01fh,082h,010h,083h,00ch,084h,015h,086h,009h,0c0h,018h	; b67e  ...+............
	defb 081h,013h,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,01dh,083h,00ch,084h,015h	; b68e  ................
	defb 085h,010h,0c0h,018h,081h,013h,083h,00ch,084h,015h,0c0h,018h,081h,01ch,083h,00eh	; b69e  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,013h,083h,00eh,084h,015h,086h,009h,0c0h,018h	; b6ae  ................
	defb 081h,01ah,083h,00eh,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,013h,083h,00eh	; b6be  ...........(....
	defb 084h,015h,0c0h,018h,081h,018h,082h,013h,083h,010h,084h,015h,086h,009h,0c0h,018h	; b6ce  ................
	defb 081h,013h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ah,083h,010h,084h,015h	; b6de  ................
	defb 085h,010h,0c0h,018h,081h,013h,083h,010h,084h,015h,0c0h,018h,081h,01ch,083h,00ch	; b6ee  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,013h,083h,00ch,084h,015h,086h,009h,0c0h,018h	; b6fe  ................
	defb 080h,026h,081h,01fh,083h,00ch,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,013h	; b70e  .&...........(..
	defb 083h,00ch,084h,015h,0c0h,018h,080h,029h,081h,01dh,082h,015h,083h,00ah,084h,015h	; b71e  .......)........
	defb 086h,009h,0c0h,018h,081h,011h,083h,00ah,084h,015h,086h,009h,0c0h,018h,081h,01ch	; b72e  ................
	defb 083h,00ah,084h,015h,085h,010h,0c0h,018h,080h,028h,081h,011h,083h,00ah,084h,015h	; b73e  .........(......
	defb 0c0h,018h,081h,01ah,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,011h,083h,00ch	; b74e  ................
	defb 084h,015h,086h,009h,0c0h,018h,080h,026h,081h,018h,083h,00ch,084h,015h,085h,010h	; b75e  .......&........
	defb 0c0h,018h,081h,011h,083h,00ch,084h,015h,0c0h,018h,080h,02bh,081h,016h,082h,013h	; b76e  ...........+....
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,011h,083h,00eh,084h,015h,086h,009h	; b77e  ................
	defb 0c0h,018h,081h,018h,083h,00eh,084h,015h,085h,010h,0c0h,018h,080h,029h,081h,011h	; b78e  .............)..
	defb 083h,00eh,084h,015h,0c0h,018h,081h,01ah,083h,00ah,084h,015h,086h,009h,0c0h,018h	; b79e  ................
	defb 081h,011h,083h,00ah,084h,015h,086h,009h,0c0h,018h,080h,028h,081h,01dh,083h,00ah	; b7ae  ...........(....
	defb 084h,015h,085h,010h,0c0h,018h,081h,011h,083h,00ah,084h,015h,0c0h,018h,080h,026h	; b7be  ...............&
	defb 081h,015h,082h,011h,083h,009h,084h,015h,086h,009h,0c0h,018h,081h,01dh,083h,009h	; b7ce  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,019h,083h,009h,084h,015h,085h,010h,0c0h,018h	; b7de  ................
	defb 081h,016h,083h,009h,084h,015h,0c0h,018h,081h,015h,083h,00dh,084h,015h,086h,009h	; b7ee  ................
	defb 0c0h,018h,081h,01ah,083h,00dh,084h,015h,086h,009h,0c0h,018h,081h,019h,083h,00dh	; b7fe  ................
	defb 084h,015h,085h,010h,0c0h,018h,080h,025h,081h,016h,082h,010h,083h,00dh,084h,015h	; b80e  .......%........
	defb 0c0h,018h,081h,015h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01fh,083h,00eh	; b81e  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,01dh,083h,00eh,084h,015h,085h,010h,0c0h,018h	; b82e  ................
	defb 081h,01ch,083h,00eh,084h,015h,0c0h,018h,081h,01ah,083h,010h,084h,015h,086h,009h	; b83e  ................
	defb 0c0h,018h,081h,019h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,016h,083h,010h	; b84e  ................
	defb 084h,015h,085h,010h,0c0h,018h,081h,015h,083h,010h,084h,015h,0c0h,018h,080h,02dh	; b85e  ...............-
	defb 081h,021h,082h,011h,083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,015h,083h,00eh	; b86e  .!..............
	defb 084h,015h,086h,009h,0c0h,018h,081h,01fh,083h,00eh,084h,015h,085h,010h,0c0h,018h	; b87e  ................
	defb 081h,015h,083h,00eh,084h,015h,0c0h,018h,081h,01dh,083h,010h,084h,015h,086h,009h	; b88e  ................
	defb 0c0h,018h,080h,02dh,081h,015h,083h,010h,084h,015h,086h,009h,0c0h,018h,080h,02bh	; b89e  ...-...........+
	defb 081h,01ch,083h,010h,084h,015h,085h,010h,0c0h,018h,080h,029h,081h,015h,083h,010h	; b8ae  ...........)....
	defb 084h,015h,0c0h,018h,081h,01ah,082h,015h,083h,011h,084h,015h,086h,009h,0c0h,018h	; b8be  ................
	defb 081h,015h,083h,011h,084h,015h,086h,009h,0c0h,018h,081h,01ch,083h,011h,084h,015h	; b8ce  ................
	defb 085h,010h,0c0h,018h,081h,015h,083h,011h,084h,015h,0c0h,018h,080h,029h,081h,01dh	; b8de  .............)..
	defb 083h,015h,084h,015h,086h,009h,0c0h,018h,081h,015h,082h,015h,083h,015h,084h,015h	; b8ee  ................
	defb 086h,009h,0c0h,008h,080h,02bh,0c0h,010h,081h,021h,082h,013h,083h,015h,084h,015h	; b8fe  .....+...!......
	defb 085h,010h,0c0h,010h,080h,02dh,0c0h,008h,081h,015h,082h,011h,083h,015h,084h,015h	; b90e  .....-..........
	defb 0c0h,018h,080h,028h,081h,01fh,082h,00ch,083h,00ch,084h,015h,086h,009h,0c0h,018h	; b91e  ...(............
	defb 081h,013h,083h,00ch,084h,015h,086h,009h,0c0h,018h,081h,01dh,083h,00ch,084h,015h	; b92e  ................
	defb 085h,010h,0c0h,018h,081h,013h,083h,00ch,084h,015h,0c0h,018h,081h,01ch,083h,00eh	; b93e  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,013h,083h,00eh,084h,015h,086h,009h,0c0h,018h	; b94e  ................
	defb 081h,01ah,083h,00eh,084h,015h,085h,010h,0c0h,018h,080h,024h,081h,013h,083h,00eh	; b95e  ...........$....
	defb 084h,015h,0c0h,018h,081h,018h,082h,010h,083h,010h,084h,015h,086h,009h,0c0h,018h	; b96e  ................
	defb 081h,013h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ah,083h,010h,084h,015h	; b97e  ................
	defb 085h,010h,0c0h,018h,081h,013h,083h,010h,084h,015h,0c0h,018h,081h,01ch,082h,013h	; b98e  ................
	defb 083h,013h,084h,015h,086h,009h,0c0h,018h,081h,013h,083h,013h,084h,015h,086h,009h	; b99e  ................
	defb 0c0h,018h,080h,026h,081h,01fh,083h,013h,084h,015h,085h,010h,0c0h,018h,080h,028h	; b9ae  ...&...........(
	defb 081h,013h,083h,013h,084h,015h,0c0h,018h,080h,029h,081h,01dh,082h,00eh,083h,00ah	; b9be  .........)......
	defb 084h,015h,086h,009h,0c0h,018h,081h,011h,082h,00eh,083h,00ah,084h,015h,086h,009h	; b9ce  ................
	defb 0c0h,018h,081h,01ch,082h,010h,083h,00ah,084h,015h,085h,010h,0c0h,018h,080h,028h	; b9de  ...............(
	defb 081h,011h,082h,010h,083h,00ah,084h,015h,0c0h,018h,081h,01ah,082h,011h,083h,00ch	; b9ee  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,011h,082h,011h,083h,00ch,084h,015h,086h,009h	; b9fe  ................
	defb 0c0h,018h,080h,026h,081h,018h,082h,00eh,083h,00ch,084h,015h,085h,010h,0c0h,018h	; ba0e  ...&............
	defb 081h,011h,082h,00eh,083h,00ch,084h,015h,0c0h,018h,080h,02eh,081h,016h,082h,013h	; ba1e  ................
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,011h,082h,013h,083h,00eh,084h,015h	; ba2e  ................
	defb 086h,009h,0c0h,018h,081h,018h,082h,011h,083h,00eh,084h,015h,085h,010h,0c0h,018h	; ba3e  ................
	defb 080h,02dh,081h,011h,082h,011h,083h,00eh,084h,015h,0c0h,018h,081h,01ah,082h,010h	; ba4e  .-..............
	defb 083h,011h,084h,015h,086h,009h,0c0h,018h,081h,011h,082h,010h,083h,011h,084h,015h	; ba5e  ................
	defb 086h,009h,0c0h,018h,080h,02bh,081h,01dh,082h,00eh,083h,011h,084h,015h,085h,010h	; ba6e  .....+..........
	defb 0c0h,018h,081h,011h,082h,00eh,083h,011h,084h,015h,0c0h,018h,080h,02dh,081h,01ch	; ba7e  .............-..
	defb 082h,019h,083h,010h,084h,015h,086h,009h,0c0h,018h,081h,01ah,082h,016h,083h,010h	; ba8e  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,019h,082h,015h,083h,010h,084h,015h,085h,010h	; ba9e  ................
	defb 0c0h,018h,081h,01fh,082h,01ch,083h,010h,084h,015h,0c0h,018h,081h,01dh,082h,01ah	; baae  ................
	defb 083h,00eh,084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,019h,083h,00eh,084h,015h	; babe  ................
	defb 086h,009h,0c0h,018h,081h,01ch,082h,019h,083h,00eh,084h,015h,085h,010h,0c0h,018h	; bace  ................
	defb 080h,028h,081h,01ah,082h,016h,083h,00eh,084h,015h,0c0h,018h,081h,01ch,082h,015h	; bade  .(..............
	defb 083h,00dh,084h,015h,086h,009h,0c0h,018h,081h,01ah,082h,01ch,083h,00dh,084h,015h	; baee  ................
	defb 086h,009h,0c0h,018h,081h,019h,082h,01ah,083h,00dh,084h,015h,085h,010h,0c0h,018h	; bafe  ................
	defb 081h,01fh,082h,019h,083h,00dh,084h,015h,0c0h,018h,081h,01dh,082h,01fh,083h,010h	; bb0e  ................
	defb 084h,015h,086h,009h,0c0h,018h,081h,01ch,082h,01dh,083h,010h,084h,015h,086h,009h	; bb1e  ................
	defb 0c0h,018h,081h,01ch,082h,01ch,083h,010h,084h,015h,085h,010h,0c0h,018h,081h,01ah	; bb2e  ................
	defb 082h,019h,083h,010h,084h,015h,0c0h,018h,0feh	; bb3e  .........

; ----------------------------------------------------------------------
; DATOS cola: Detras de la partitura: lo que hubiera en el sector. Nadie lo
;   lee
;   0xbb47..0xc000  (1209 bytes)
DATA_cola:
	defb 000h,08bh,007h,08bh,0f0h,02eh,08eh,01eh,0c8h,001h,0bfh,000h,0abh,08ch,0c8h,08eh	; bb47  ................
	defb 0c0h,02eh,0ffh,016h,008h,003h,0beh,000h,0abh,08ch,0c8h,08eh,0d8h,08eh,0c0h,0e8h	; bb57  ................
	defb 0d8h,000h,083h,0c3h,006h,03bh,01eh,082h,0aah,076h,0d6h,0c3h,000h,000h,000h,000h	; bb67  .........v......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bbh,08ah,0a8h	; bb77  ................
	defb 02eh,0c6h,006h,005h,09fh,000h,03bh,01eh,082h,0aah,074h,071h,0a1h,082h,0aah,02dh	; bb87  ..........tq...-
	defb 006h,000h,0a3h,052h,0abh,03bh,01eh,052h,0abh,074h,021h,08bh,047h,002h,03bh,047h	; bb97  ...R...R.t!.G..G
	defb 004h,0b8h,020h,020h,074h,003h,0b8h,0a5h,086h,086h,0e0h,0beh,043h,0abh,089h,004h	; bba7  ..  t.......C...
	defb 0c6h,044h,002h,000h,0e8h,05ah,000h,083h,0c3h,006h,0ebh,0d9h,08bh,047h,002h,03bh	; bbb7  .D...Z.......G..
	defb 047h,004h,0b8h,0b9h,086h,074h,003h,0b8h,0c5h,086h,086h,0e0h,0beh,043h,0abh,089h	; bbc7  G....t.......C..
	defb 004h,0c6h,044h,002h,000h,0e8h,039h,000h,083h,0c3h,006h,08bh,007h,08bh,0f0h,02eh	; bbd7  ..D...9.........
	defb 08eh,01eh,0c8h,001h,0bfh,043h,0abh,08ch,0c8h,08eh,0c0h,02eh,0ffh,016h,008h,003h	; bbe7  .....C..........
	defb 0beh,043h,0abh,08ch,0c8h,08eh,0d8h,08eh,0c0h,0e8h,015h,000h,0c3h,08ch,0c8h,08eh	; bbf7  .C..............
	defb 0d8h,08eh,0c0h,0beh,043h,0abh,0c6h,004h,05ch,0c6h,044h,001h,000h,0e8h,001h,000h	; bc07  ....C...\.D.....
	defb 0c3h,050h,051h,006h,0fch,08ch,0c8h,08eh,0c0h,0bfh,005h,09fh,0b9h,04ch,000h,032h	; bc17  .PQ..........L.2
	defb 0c0h,0f2h,0aeh,075h,010h,0e3h,00eh,04fh,0ach,03ch,020h,072h,003h,0aah,0e2h,0f8h	; bc27  ...u...O.< r....
	defb 032h,0c0h,0aah,0ebh,001h,0f9h,007h,059h,058h,0c3h,050h,051h,006h,0fch,08ch,0c8h	; bc37  2......YX.PQ....
	defb 08eh,0c0h,0bfh,005h,09fh,0b9h,04ch,000h,032h,0c0h,0f2h,0aeh,075h,033h,0e3h,031h	; bc47  ......L.2...u3.1
	defb 04fh,081h,0ffh,006h,09fh,072h,00ch,075h,007h,026h,080h,07dh,0ffh,05ch,074h,003h	; bc57  O....r.u.&.}.\t.
	defb 0b0h,05ch,0aah,0ach,03ch,020h,072h,003h,0aah,0e2h,0f8h,0e3h,005h,032h,0c0h,0aah	; bc67  .\..< r......2..
	defb 0ebh,010h,0b9h,04ch,000h,0fdh,0b0h,05ch,04fh,0f2h,0aeh,047h,026h,0c6h,005h,000h	; bc77  ...L...\O..G&...
	defb 0fch,0f9h,007h,059h,058h,0c3h,050h,051h,006h,0fch,08ch,0c8h,08eh,0c0h,0bfh,006h	; bc87  ...YX.PQ........
	defb 09fh,0b9h,04bh,000h,032h,0c0h,0f2h,0aeh,075h,018h,0e3h,016h,0b8h,04bh,000h,02bh	; bc97  ..K.2...u....K.+
	defb 0c1h,074h,00fh,08bh,0c8h,0fdh,0b0h,05ch,04fh,0f2h,0aeh,047h,026h,0c6h,005h,000h	; bca7  .t.....\O..G&...
	defb 0fch,0f8h,0f9h,007h,059h,058h,0c3h,08ah,004h,046h,03bh,0f7h,076h,002h,0f8h,0c3h	; bcb7  ....YX...F..v...
	defb 02eh,0ffh,016h,00eh,003h,074h,0f0h,046h,03bh,0f7h,076h,0ebh,0f9h,0c3h,000h,0bbh	; bcc7  .....t.F..v.....
	defb 000h,000h,0e8h,0c9h,000h,0c3h,0bbh,001h,000h,0e8h,0c2h,000h,0c3h,0bbh,002h,000h	; bcd7  ................
	defb 0e8h,0bbh,000h,0c3h,0bbh,003h,000h,0e8h,0b4h,000h,0c3h,0bbh,004h,000h,0e8h,0adh	; bce7  ................
	defb 000h,0c3h,0bbh,005h,000h,0e8h,0a6h,000h,0c3h,0bbh,006h,000h,0e8h,09fh,000h,0c3h	; bcf7  ................
	defb 0bbh,007h,000h,0e8h,098h,000h,0c3h,033h,0c0h,0bbh,008h,000h,0e8h,08fh,000h,03ch	; bd07  .......3.......<
	defb 001h,074h,014h,03ch,002h,074h,01bh,03ch,003h,075h,00bh,0bbh,00eh,000h,0e8h,07dh	; bd17  .t.<.t.<.u.....}
	defb 000h,0b8h,001h,000h,0ebh,0e3h,0c3h,0bbh,00bh,000h,0e8h,071h,000h,0b8h,001h,000h	; bd27  ...........q....
	defb 0ebh,0d7h,0bbh,00ch,000h,0e8h,066h,000h,0b8h,001h,000h,0ebh,0cch,0bbh,00dh,000h	; bd37  ......f.........
	defb 0e8h,05bh,000h,0c3h,02eh,0c6h,006h,000h,07ch,000h,0bbh,00eh,000h,0e8h,04eh,000h	; bd47  .[......|.....N.
	defb 0c3h,0bbh,00fh,000h,0e8h,047h,000h,0c3h,0bbh,010h,000h,0e8h,040h,000h,0c3h,0bbh	; bd57  .....G......@...
	defb 011h,000h,0e8h,039h,000h,0c3h,070h,00fh,000h,01ah,000h,01dh,040h,020h,000h,021h	; bd67  ...9..p.....@ .!
	defb 000h,024h,0c0h,026h,000h,027h,080h,029h,0c0h,029h,0c0h,02dh,0c0h,02fh,0c0h,031h	; bd77  .$.&.'.).).-./.1
	defb 0c0h,033h,0c0h,035h,040h,036h,040h,039h,080h,039h,040h,03bh,000h,03ch,000h,03eh	; bd87  .3.5@6@9.9@..<.>
	defb 000h,03fh,000h,04bh,000h,051h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,050h,08ch	; bd97  .?.K.Q........P.
	defb 0c8h,08eh,0d8h,08eh,0c0h,058h,0ffh,036h,073h,0adh,0e8h,04dh,000h,073h,005h,08fh	; bda7  .....X.6s..M.s..
	defb 006h,073h,0adh,0c3h,050h,08ch,0c8h,08eh,0d8h,08eh,0c0h,058h,0ffh,016h,04fh,0aeh	; bdb7  .s..P......X..O.
	defb 08fh,006h,073h,0adh,050h,08ch,0c8h,08eh,0d8h,08eh,0c0h,058h,02eh,08bh,01eh,073h	; bdc7  ..s.P......X...s
	defb 0adh,0e8h,026h,000h,0f8h,0c3h,0e8h,021h,000h,072h,00ch,050h,08ch,0c8h,08eh,0d8h	; bdd7  ..&....!.r.P....
	defb 08eh,0c0h,058h,0ffh,026h,04fh,0aeh,0c3h,0e8h,00fh,000h,072h,00ch,050h,08ch,0c8h	; bde7  ..X.&O.....r.P..
	defb 08eh,0d8h,08eh,0c0h,058h,0ffh,016h,04fh,0aeh,0c3h,083h,0fbh,0ffh,074h,008h,083h	; bdf7  ....X..O.....t..
	defb 0fbh,012h,076h,003h,0f9h,0ebh,070h,02eh,089h,01eh,073h,0adh,050h,053h,051h,052h	; be07  ..v...p...s.PSQR
	defb 01eh,006h,056h,057h,08ch,0c8h,08eh,0d8h,08eh,0c0h,003h,0dbh,081h,0c3h,03fh,0adh	; be17  ..VW..........?.
	defb 08bh,017h,089h,016h,071h,0adh,08ch,0c8h,08eh,0c0h,08eh,0d8h,0b8h,001h,000h,02eh	; be27  ....q...........
	defb 0ffh,016h,0bah,002h,08bh,0d6h,0b8h,000h,03dh,0cdh,021h,072h,032h,08bh,0d8h,08bh	; be37  ........=.!r2...
	defb 016h,071h,0adh,033h,0c9h,0d1h,0e2h,0d1h,0d1h,0d1h,0e2h,0d1h,0d1h,0d1h,0e2h,0d1h	; be47  .q.3............
	defb 0d1h,0d1h,0e2h,0d1h,0d1h,0b8h,000h,042h,0cdh,021h,072h,00ah,0b4h,03fh,0b9h,000h	; be57  .......B.!r..?..
	defb 040h,0bah,000h,0c0h,0cdh,021h,09ch,0b4h,03eh,0cdh,021h,09dh,072h,001h,0f8h,05fh	; be67  @....!..>.!.r.._
	defb 05eh,007h,01fh,05ah,059h,05bh,058h,0c3h,000h,0c0h,000h,056h,051h,08bh,0f3h,02eh	; be77  ^..ZY[X....VQ...
	defb 0ffh,016h,0eah,002h,083h,0f9h,032h,089h,01eh,0c9h,0aeh,0c7h,006h,0ceh,0aeh,028h	; be87  ......2........(
	defb 000h,0bbh,0bbh,0aeh,059h,05eh,076h,012h,053h,0bbh,0a5h,0aeh,02eh,0ffh,016h,04ah	; be97  ....Y^v.S......J
	defb 002h,05bh,0c7h,006h,0ceh,0aeh,040h,000h,0ebh,00ah,053h,0bbh,0b0h,0aeh,02eh,0ffh	; bea7  .[....@...S.....
	defb 016h,04ah,002h,05bh,02eh,0ffh,016h,04ah,002h,02eh,0ffh,016h,084h,002h,02eh,0ffh	; beb7  .J.[...J........
	defb 016h,070h,002h,080h,0fch,080h,074h,0f6h,02eh,0ffh,016h,04ch,002h,0c3h,04fh,07fh	; bec7  .p....t....L..O.
	defb 000h,0a9h,000h,002h,002h,004h,001h,002h,000h,04fh,07fh,000h,0a9h,000h,002h,002h	; bed7  .........O......
	defb 0ech,000h,002h,000h,053h,018h,000h,010h,000h,068h,001h,0ffh,0ffh,058h,008h,018h	; bee7  ....S....h...X..
	defb 05ah,000h,0d9h,0aeh,053h,0ach,000h,028h,000h,0ffh,0ffh,0ffh,0ffh,05ah,000h,0d9h	; bef7  Z...S..(.....Z..
	defb 0aeh,000h,089h,0bdh,082h,0a9h,083h,04ch,081h,05bh,082h,0f0h,089h,09fh,082h,0b5h	; bf07  .......L.[......
	defb 082h,0c4h,082h,0adh,082h,0beh,082h,0b3h,082h,0a2h,081h,042h,000h,08ch,0c8h,08eh	; bf17  ...........B....
	defb 0d8h,0bbh,018h,0afh,02eh,0ffh,016h,04ah,002h,02eh,0ffh,016h,038h,002h,08ch,0c8h	; bf27  .......J....8...
	defb 08eh,0d8h,0bbh,01eh,0afh,02eh,0ffh,016h,04ah,002h,0bbh,0ffh,0ffh,0e8h,0bah,0feh	; bf37  ........J.......
	defb 0c3h,047h,050h,000h,038h,000h,000h,047h,000h,000h,000h,000h,000h,000h,000h,000h	; bf47  .GP.8..G........
	defb 090h,0b9h,000h,000h,0a0h,0b8h,000h,000h,000h,0ffh,0ffh,074h,0bah,0ffh,0ffh,094h	; bf57  ...........t....
	defb 0bbh,03dh,041h,080h,072h,00ah,03dh,055h,080h,073h,005h,02dh,041h,080h,0ebh,036h	; bf67  .=A.r.=U.s.-A..6
	defb 080h,0fch,03ah,072h,036h,075h,00dh,0a1h,0b4h,001h,02dh,001h,000h,073h,027h,0b8h	; bf77  ..:r6u....-..s'.
	defb 013h,000h,0ebh,022h,080h,0fch,03dh,077h,022h,075h,00dh,0a1h,0b4h,001h,040h,03dh	; bf87  ..."..=w"u....@=
	defb 014h,000h,072h,012h,033h,0c0h,0ebh,00eh,0a1h,0b4h,001h,005h,00ah,000h,03dh,014h	; bf97  ..r.3.........=.
	defb 000h,072h,003h,02dh,014h,000h,0a3h,0b4h,001h,0f8h,0c3h,0f9h,0c3h,0c7h,006h,030h	; bfa7  .r.-...........0
	defb 0afh,0ffh,0ffh,0c3h,0bbh,030h,0afh,02eh,0ffh,016h,05ch,002h,0c3h,0c7h,006h,034h	; bfb7  .....0....\....4
	defb 0afh,0ffh,0ffh,0c3h,0bbh,034h,0afh,02eh,0ffh,016h,05ch,002h,0c3h,051h,050h,08ah	; bfc7  .....4....\..QP.
	defb 0c8h,0feh,0c1h,0b8h,001h,000h,0d3h,0e0h,023h,006h,0b8h,001h,058h,059h,0f9h,075h	; bfd7  ........#...XY.u
	defb 001h,0f8h,0c3h,02eh,0ffh,016h,0aah,002h,0b9h,014h,000h,0fch,051h,0b8h,014h,000h	; bfe7  ............Q...
	defb 02bh,0c1h,08bh,0f8h,0d1h,0e0h,0d1h,0e0h,0d1h	; bff7  +........
