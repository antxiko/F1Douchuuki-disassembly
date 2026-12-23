; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 07: el sonido, juego 5
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa28d  (653 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MOTOR NUEVO =====
; --- copia de b03:A000 ---
; ----------------------------------------------------------------------
n_toca:		; Musica o efecto A
	jp n_toca2		;a000   ; n_toca2: Apunta la musica y la atiende en el acto
n_empieza:		; A H.TIMI
	jp empieza_7		;a003   ; empieza_7: H.TIMI a A1A2
n_fuera:		; Quita el `jp`
	jp fuera_7		;a006   ; fuera_7: H.TIMI a `ret`
n_cuadro:		; Lo de cada cuadro
	jp n_cuadro2		;a009   ; n_cuadro2: Un cuadro notas y otro envolventes
n_motor:		; El ruido del motor; aqui el tope es 200 km/h y no 300
	jp motor_7		;a00c   ; motor_7: El periodo del PSG es 1200 menos cuatro veces la velocidad
n_motor_no:		; Calla un motor
	jp motor_no_7		;a00f   ; motor_no_7: Volumen a 0
motor_7:		; El periodo del PSG es 1200 menos cuatro veces la velocidad: canal A, el jugador 1, y canal B, el otro
	di			;a012
	push af			;a013
	push hl			;a014
	call de_bcd_7		;a015   ; de_bcd_7: HL, de BCD a binario
	ld de,00003h		;a018
	add hl,de			;a01b
	add hl,hl			;a01c   ; x2
	add hl,hl			;a01d   ; x2
	ex de,hl			;a01e   ; cambia DE y HL
	ld hl,00000h		;a01f
	or a			;a022   ; sin acarreo
	sbc hl,de		;a023
	ld de,00320h		;a025
	or a			;a028   ; sin acarreo
	sbc hl,de		;a029
	or a			;a02b
	jr nz,motor_b_7		;a02c   ; motor_b_7: El canal B
	ld a,008h		;a02e
	out (0a0h),a		;a030   ; registro del PSG
	ld a,00fh		;a032
	out (0a1h),a		;a034   ; su valor
	ld a,007h		;a036
	out (0a0h),a		;a038   ; registro del PSG
	ld a,0b8h		;a03a
	out (0a1h),a		;a03c   ; su valor
	xor a			;a03e
	out (0a0h),a		;a03f   ; registro del PSG
	ld a,l			;a041
	out (0a1h),a		;a042   ; su valor
	ld a,001h		;a044
	out (0a0h),a		;a046   ; registro del PSG
	ld a,h			;a048
	out (0a1h),a		;a049   ; su valor
	jr motor_fin_7		;a04b   ; motor_fin_7: Vuelve
motor_b_7:		; El canal B
	ld a,009h		;a04d
	out (0a0h),a		;a04f   ; registro del PSG
	ld a,00fh		;a051
	out (0a1h),a		;a053   ; su valor
	ld a,007h		;a055
	out (0a0h),a		;a057   ; registro del PSG
	ld a,0b8h		;a059
	out (0a1h),a		;a05b   ; su valor
	ld a,002h		;a05d
	out (0a0h),a		;a05f   ; registro del PSG
	ld a,l			;a061
	out (0a1h),a		;a062   ; su valor
	ld a,003h		;a064
	out (0a0h),a		;a066   ; registro del PSG
	ld a,h			;a068
	out (0a1h),a		;a069   ; su valor
motor_fin_7:		; Vuelve
	pop hl			;a06b
	pop af			;a06c
	ei			;a06d
	ret			;a06e
motor_no_7:		; Volumen a 0
	di			;a06f
	push af			;a070
	or a			;a071
	jr nz,motor_no_b_7		;a072   ; motor_no_b_7: El del canal B
	ld a,008h		;a074
	out (0a0h),a		;a076   ; registro del PSG
	xor a			;a078
	out (0a1h),a		;a079   ; a 0
	jr motor_no_fin_7		;a07b   ; motor_no_fin_7: Vuelve
motor_no_b_7:		; El del canal B
	ld a,009h		;a07d
	out (0a0h),a		;a07f   ; registro del PSG
	xor a			;a081
	out (0a1h),a		;a082   ; a 0
motor_no_fin_7:		; Vuelve
	pop af			;a084
	ei			;a085
	ret			;a086
de_bcd_7:		; HL, de BCD a binario
	push af			;a087
	push de			;a088
	ld de,00000h		;a089
	ld a,h			;a08c
	cp 001h		;a08d
	jr nz,de_bcd2_7		;a08f   ; de_bcd2_7: Doscientos
	ld de,00064h		;a091
de_bcd2_7:		; Doscientos
	cp 002h		;a094
	jr nz,de_bcd3_7		;a096   ; de_bcd3_7: Trescientos
	ld de,000c8h		;a098
de_bcd3_7:		; Trescientos
	cp 003h		;a09b
	jr nz,de_bcd4_7		;a09d   ; de_bcd4_7: Cuatrocientos
	ld de,0012ch		;a09f
de_bcd4_7:		; Cuatrocientos
	cp 004h		;a0a2
	jr nz,de_bcd_dos_7		;a0a4   ; de_bcd_dos_7: Las dos cifras de abajo
	ld de,00190h		;a0a6
de_bcd_dos_7:		; Las dos cifras de abajo
	ld a,l			;a0a9
	call bcd_byte_7		;a0aa   ; bcd_byte_7: A, de BCD a binario
	ld h,000h		;a0ad   ; HL = A
	ld l,a			;a0af
	add hl,de			;a0b0
	pop de			;a0b1
	pop af			;a0b2
	ret			;a0b3
bcd_byte_7:		; A, de BCD a binario
	push bc			;a0b4
	push af			;a0b5
	srl a		;a0b6   ; la cifra alta
	srl a		;a0b8
	srl a		;a0ba
	srl a		;a0bc
	call por10_7		;a0be   ; por10_7: A por diez
	ld b,a			;a0c1
	pop af			;a0c2
	and 00fh		;a0c3   ; 0 a 15
	add a,b			;a0c5
	pop bc			;a0c6
	ret			;a0c7
por10_7:		; A por diez
	add a,a			;a0c8   ; x2
	ld b,a			;a0c9
	add a,a			;a0ca   ; x2
	add a,a			;a0cb   ; x4
	add a,b			;a0cc
	ret			;a0cd
fm_pon_7:		; Registro D + canal, valor E; guarda copia
	push af			;a0ce
	push bc			;a0cf
	push hl			;a0d0
	call fuera_7_A13F		;a0d1   ; fuera_7_A13F
	add a,d			;a0d4
	ld b,000h		;a0d5   ; BC = A
	ld c,a			;a0d7
	ld hl,0d668h		;a0d8   ; 0xD668 copia del MSX-MUSIC
	add hl,bc			;a0db
	ld (hl),e			;a0dc
	out (07ch),a		;a0dd   ; registro del MSX-MUSIC
	ld a,e			;a0df
	out (07dh),a		;a0e0   ; su valor
	pop hl			;a0e2
	pop bc			;a0e3
	pop af			;a0e4
	ret			;a0e5
fm_copia_7:		; Lee la copia
	push bc			;a0e6
	push hl			;a0e7
	call fuera_7_A13F		;a0e8   ; fuera_7_A13F
	add a,d			;a0eb
	ld b,000h		;a0ec   ; BC = A
	ld c,a			;a0ee
	ld hl,0d668h		;a0ef   ; 0xD668 copia del MSX-MUSIC
	add hl,bc			;a0f2
	ld a,(hl)			;a0f3
	pop hl			;a0f4
	pop bc			;a0f5
	ret			;a0f6
fm_escribe_7:		; Registro A, valor E
	push af			;a0f7
	out (07ch),a		;a0f8   ; registro del MSX-MUSIC
	ld a,e			;a0fa
	out (07dh),a		;a0fb   ; su valor
	pop af			;a0fd
	ret			;a0fe
n_toca2:		; Apunta la musica y la atiende en el acto
	push af			;a0ff
	ld (0d50fh),a		;a100   ; 0xD50F lo pedido
	xor a			;a103
	ld (0d670h),a		;a104   ; 0xD670 turno
	pop af			;a107
	jp n_cuadro2		;a108   ; n_cuadro2: Un cuadro notas y otro envolventes
empieza_7:		; H.TIMI a A1A2
	di			;a10b
	call n_borra		;a10c   ; n_borra: Diez voces, y no siete
	ld hl,n_cuadro2		;a10f
	ld (0fda0h),hl		;a112   ; 0xFDA0 a donde salta H.TIMI
	ld a,0c3h		;a115
	ld (0fd9fh),a		;a117   ; 0xFD9F H.TIMI
	ei			;a11a
	ret			;a11b
n_borra:		; Diez voces, y no siete
	ld hl,0d500h		;a11c   ; 0xD500 musica: por donde va
	ld d,h			;a11f
	ld e,l			;a120
	inc de			;a121
	ld bc,00170h		;a122
	ld (hl),000h		;a125
	ldir		;a127   ; copia
	ld hl,0d59dh		;a129   ; 0xD59D callada
	ld d,h			;a12c
	ld e,l			;a12d
	inc de			;a12e
	ld bc,00009h		;a12f
	ld (hl),001h		;a132
	ldir		;a134   ; copia
	ret			;a136
fuera_7:		; H.TIMI a `ret`
	di			;a137
	ld a,0c9h		;a138
	ld (0fd9fh),a		;a13a   ; 0xFD9F H.TIMI
	ei			;a13d
	ret			;a13e
fuera_7_A13F:
	ld hl,0d539h		;a13f   ; 0xD539 canal del chip
lee_voz_7:		; El byte de la voz D508 en la lista HL
	push hl			;a142
	push de			;a143
	ld de,(0d50eh)		;a144   ; 0xD50E voz
	ld d,000h		;a148
	add hl,de			;a14a
	ld a,(hl)			;a14b
	pop de			;a14c
	pop hl			;a14d
	ret			;a14e
lee_voz2_7:		; La palabra
	push hl			;a14f
	push de			;a150
	push hl			;a151
	ld hl,(0d50eh)		;a152   ; 0xD50E voz
	ld h,000h		;a155
	add hl,hl			;a157   ; x2
	ex de,hl			;a158   ; cambia DE y HL
	pop hl			;a159
	add hl,de			;a15a
	ld c,(hl)			;a15b
	inc hl			;a15c
	ld b,(hl)			;a15d
	pop de			;a15e
	pop hl			;a15f
	ret			;a160
pon_voz_7:		; Guarda el byte
	push hl			;a161
	push de			;a162
	ld de,(0d50eh)		;a163   ; 0xD50E voz
	ld d,000h		;a167
	add hl,de			;a169
	ld (hl),a			;a16a
	pop de			;a16b
	pop hl			;a16c
	ret			;a16d
pon_voz2_7:		; Guarda la palabra
	push hl			;a16e
	push de			;a16f
	push hl			;a170
	pop de			;a171
	ld hl,(0d50eh)		;a172   ; 0xD50E voz
	ld h,000h		;a175
	add hl,hl			;a177   ; x2
	add hl,de			;a178
	ld (hl),c			;a179
	inc hl			;a17a
	ld (hl),b			;a17b
	pop de			;a17c
	pop hl			;a17d
	ret			;a17e
sube_voz_7:		; Le suma uno
	call lee_voz_7		;a17f   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a182
	jr pon_voz_7		;a183   ; pon_voz_7: Guarda el byte
baja_voz_7:		; Le quita uno
	call lee_voz_7		;a185   ; lee_voz_7: El byte de la voz D508 en la lista HL
	dec a			;a188
	jr pon_voz_7		;a189   ; pon_voz_7: Guarda el byte
n_cuadro2:		; Un cuadro notas y otro envolventes
	ld hl,0d50fh		;a18b   ; 0xD50F lo pedido
	ld a,(hl)			;a18e
	ld (hl),000h		;a18f
cuadro_s2_7:		; ¿Callar?
	cp 0ffh		;a191   ; ¿el final?
	jr z,n_calla		;a193   ; n_calla: Las dos partituras
	or a			;a195
	call nz,n_efecto		;a196   ; n_efecto: Efectos
	ld a,(0d66eh)		;a199   ; 0xD66E suena musica
	or a			;a19c
	jr nz,n_cuadro3		;a19d   ; n_cuadro3: El turno
	ld a,(0d66fh)		;a19f   ; 0xD66F se repite
	or a			;a1a2
	jr z,n_cuadro3		;a1a3   ; n_cuadro3: El turno
	ld hl,(0d504h)		;a1a5   ; 0xD504 principio
	ld (0d500h),hl		;a1a8   ; 0xD500 musica: por donde va
	ld hl,0d66dh		;a1ab   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,(hl)			;a1ae
	or 002h		;a1af
	ld (hl),a			;a1b1
	ld hl,00000h		;a1b2
	ld (0d506h),hl		;a1b5   ; 0xD506 musica: tiempo
	ld a,001h		;a1b8
	ld (0d66eh),a		;a1ba   ; 0xD66E suena musica
	call n_voces		;a1bd   ; n_voces: Las siete
n_cuadro3:		; El turno
	ld a,(0d670h)		;a1c0   ; 0xD670 turno
	or a			;a1c3
	jr nz,n_cuadro4		;a1c4   ; n_cuadro4: Envolventes
	call n_dos		;a1c6   ; n_dos: Dos partituras a la vez
	jr n_cuadro5		;a1c9   ; n_cuadro5: Cambia de turno
n_cuadro4:		; Envolventes
	call envolventes_7		;a1cb   ; envolventes_7: Solo sin MSX-MUSIC
n_cuadro5:		; Cambia de turno
	ld a,(0d670h)		;a1ce   ; 0xD670 turno
	xor 001h		;a1d1
	ld (0d670h),a		;a1d3   ; 0xD670 turno
n_cuadro6:		; Vuelve
	ret			;a1d6
n_calla:		; Las dos partituras
	xor a			;a1d7
	ld (0d66dh),a		;a1d8   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,000h		;a1db
	ld (0d66ch),a		;a1dd   ; 0xD66C 1: efecto
	call n_fin		;a1e0   ; n_fin: Se ha acabado
	ld a,001h		;a1e3
	ld (0d66ch),a		;a1e5   ; 0xD66C 1: efecto
	call n_fin		;a1e8   ; n_fin: Se ha acabado
	xor a			;a1eb
	ld (0d66fh),a		;a1ec   ; 0xD66F se repite
	jr n_cuadro6		;a1ef   ; n_cuadro6: Vuelve
n_efecto:		; Efectos: los numeros positivos, en las voces 7 a 9
	or a			;a1f1
	jp m,n_musica		;a1f2   ; n_musica: Musicas
	dec a			;a1f5
	ld h,000h		;a1f6   ; HL = A
	ld l,a			;a1f8
	add hl,hl			;a1f9   ; x2
	ld de,0a952h		;a1fa
	add hl,de			;a1fd
	ld e,(hl)			;a1fe
	inc hl			;a1ff
	ld d,(hl)			;a200
	ld (0d502h),de		;a201   ; 0xD502 efecto: por donde va
	ld hl,0d66dh		;a205   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,(hl)			;a208
	or 001h		;a209
	ld (hl),a			;a20b
	ld hl,00001h		;a20c
	ld (0d508h),hl		;a20f   ; 0xD508 efecto: tiempo
	ld hl,00032h		;a212
	ld (0d50ch),hl		;a215   ; 0xD50C efecto: tempo
	ld a,007h		;a218
	ld (0d50eh),a		;a21a   ; 0xD50E voz
n_efecto2:		; Una voz
	call n_limpia		;a21d   ; n_limpia: Sin envolvente
	ld hl,0d50eh		;a220   ; 0xD50E voz
	inc (hl)			;a223
	ld a,(hl)			;a224
	cp 00ah		;a225
	jr nz,n_efecto2		;a227   ; n_efecto2: Una voz
	ret			;a229
n_musica:		; Musicas
	and 07fh		;a22a
	ld h,000h		;a22c   ; HL = A
	ld l,a			;a22e
	add hl,hl			;a22f   ; x2
	ld de,0aa00h		;a230
	add hl,de			;a233
	ld e,(hl)			;a234
	inc hl			;a235
	ld d,(hl)			;a236
	ld (0d500h),de		;a237   ; 0xD500 musica: por donde va
	ld (0d504h),de		;a23b   ; 0xD504 principio
	ld hl,0d66dh		;a23f   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,(hl)			;a242
	or 002h		;a243
	ld (hl),a			;a245
	ld hl,00000h		;a246
	ld (0d506h),hl		;a249   ; 0xD506 musica: tiempo
	ld hl,00032h		;a24c
	ld (0d50ah),hl		;a24f   ; 0xD50A musica: tempo
	ld a,(0c040h)		;a252   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a255
	call nz,n_ritmo		;a256   ; n_ritmo: Los tambores
	xor a			;a259
	ld (0d66fh),a		;a25a   ; 0xD66F se repite
	inc a			;a25d
	ld (0d66eh),a		;a25e   ; 0xD66E suena musica
n_voces:		; Las siete
	xor a			;a261
	ld (0d50eh),a		;a262   ; 0xD50E voz
n_voz:		; Una
	call n_limpia		;a265   ; n_limpia: Sin envolvente
	ld hl,0d50eh		;a268   ; 0xD50E voz
	inc (hl)			;a26b
	ld a,(hl)			;a26c
	cp 007h		;a26d
	ret z			;a26f
	jr n_voz		;a270   ; n_voz: Una
n_limpia:		; Sin envolvente
	call n_sin_ins		;a272   ; n_sin_ins: Ninguno
	xor a			;a275
	ld hl,0d525h		;a276   ; 0xD525 transporte
	jp pon_voz_7		;a279   ; pon_voz_7: Guarda el byte
n_ritmo:		; Los tambores
	ld hl,0a28dh		;a27c
n_ritmo2:		; Un registro
	ld a,(hl)			;a27f
	inc hl			;a280
	cp 0ffh		;a281   ; ¿el final?
	ret z			;a283
	ld e,(hl)			;a284
	inc hl			;a285
	push hl			;a286
	call fm_escribe_7		;a287   ; fm_escribe_7: Registro A, valor E
	pop hl			;a28a
	jr n_ritmo2		;a28b   ; n_ritmo2: Un registro

; ----------------------------------------------------------------------
; DATOS n_l_ritmo: Registro y valor
;   0xa28d..0xa2a2  (21 bytes)
DATA_n_l_ritmo:
	defb 00eh,020h	; a28d
	defb 016h,020h	; a28f
	defb 017h,050h	; a291
	defb 018h,0c0h	; a293
	defb 026h,005h	; a295
	defb 027h,005h	; a297
	defb 028h,005h	; a299
	defb 036h,000h	; a29b
	defb 037h,000h	; a29d
	defb 038h,000h	; a29f
	defb 0ffh	; a2a1

; ======================================================================
; CODIGO 0xa2a2..0xa35d  (187 bytes)
; ======================================================================


n_dos:		; Dos partituras a la vez: efectos y musica
	ld a,(0d66dh)		;a2a2   ; 0xD66D que suena: 1 efecto, 2 musica
	srl a		;a2a5
	push af			;a2a7
	jr nc,n_dos2		;a2a8   ; n_dos2: La musica
	ld a,001h		;a2aa
	ld (0d66ch),a		;a2ac   ; 0xD66C 1: efecto
	call n_efecto_paso		;a2af   ; n_efecto_paso: Los efectos, con su propio tempo
n_dos2:		; La musica
	pop af			;a2b2
	srl a		;a2b3
	ret nc			;a2b5
	ld hl,(0d506h)		;a2b6   ; 0xD506 musica: tiempo
	ld de,(0d50ah)		;a2b9   ; 0xD50A musica: tempo
	or a			;a2bd   ; sin acarreo
	sbc hl,de		;a2be
	ld (0d506h),hl		;a2c0   ; 0xD506 musica: tiempo
	ret nc			;a2c3
	push hl			;a2c4
	ld a,000h		;a2c5
	ld (0d66ch),a		;a2c7   ; 0xD66C 1: efecto
	ld ix,(0d500h)		;a2ca   ; 0xD500 musica: por donde va
	call n_paso		;a2ce   ; n_paso: Un paso de la partitura
	ld (0d500h),ix		;a2d1   ; 0xD500 musica: por donde va
	pop hl			;a2d5
	add hl,de			;a2d6
	ld (0d506h),hl		;a2d7   ; 0xD506 musica: tiempo
	ret			;a2da
n_efecto_paso:		; Los efectos, con su propio tempo
	ld hl,(0d508h)		;a2db   ; 0xD508 efecto: tiempo
	ld de,(0d50ch)		;a2de   ; 0xD50C efecto: tempo
	or a			;a2e2   ; sin acarreo
	sbc hl,de		;a2e3
	ld (0d508h),hl		;a2e5   ; 0xD508 efecto: tiempo
	ret nc			;a2e8
	push hl			;a2e9
	ld a,001h		;a2ea
	ld (0d66ch),a		;a2ec   ; 0xD66C 1: efecto
	ld ix,(0d502h)		;a2ef   ; 0xD502 efecto: por donde va
	call n_paso		;a2f3   ; n_paso: Un paso de la partitura
	ld (0d502h),ix		;a2f6   ; 0xD502 efecto: por donde va
	pop hl			;a2fa
	add hl,de			;a2fb
	ld (0d508h),hl		;a2fc   ; 0xD508 efecto: tiempo
	ret			;a2ff
n_paso:		; Un paso de la partitura
	ld a,(ix+000h)		;a300   ; +0x00 el byte de la partitura
	inc ix		;a303
	cp 0feh		;a305
	jp z,n_fin		;a307   ; n_fin: Se ha acabado
	ld b,a			;a30a
	and 0c0h		;a30b
	cp 0c0h		;a30d   ; ¿192?
	jr z,n_orden		;a30f   ; n_orden: Una orden
	ld a,b			;a311
	and 01fh		;a312   ; 0 a 31
	ld hl,0d66ch		;a314   ; 0xD66C 1: efecto
	dec (hl)			;a317
	jr nz,n_nota		;a318   ; n_nota: La voz
	add a,007h		;a31a
n_nota:		; La voz; siete mas si es de un efecto
	inc (hl)			;a31c
	ld (0d50eh),a		;a31d   ; 0xD50E voz
	ld a,(ix+000h)		;a320   ; +0x00 el byte de la partitura
	inc ix		;a323
	cp 03fh		;a325
	jp z,suelta_7		;a327   ; suelta_7: 0x3F
	add a,018h		;a32a
	ld b,a			;a32c
	ld hl,0d525h		;a32d   ; 0xD525 transporte
	call lee_voz_7		;a330   ; lee_voz_7: El byte de la voz D508 en la lista HL
	add a,b			;a333
	call calla_voz_psg_7_A53B		;a334   ; calla_voz_psg_7_A53B
	jr n_paso		;a337   ; n_paso: Un paso de la partitura
n_orden:		; Una orden
	ld a,b			;a339
	and 03fh		;a33a
	jr z,$+56		;a33c
	cp 031h		;a33e
	jr z,$+69		;a340
	cp 032h		;a342
	jr z,$+92		;a344
	cp 03bh		;a346
	jr z,$+37		;a348
	sub 033h		;a34a
	ld h,000h		;a34c   ; HL = A
	ld l,a			;a34e
	add hl,hl			;a34f   ; x2
	ld de,0a35dh		;a350
	add hl,de			;a353   ; a la tabla
	ld a,(hl)			;a354   ; el puntero
	inc hl			;a355
	ld h,(hl)			;a356
	ld l,a			;a357
	call n_valor		;a358   ; n_valor: Voz y valor
	jr n_paso		;a35b   ; n_paso: Un paso de la partitura

; ----------------------------------------------------------------------
; DATOS n_p_ordenes: Donde guarda su valor cada orden
;   0xa35d..0xa36d  (16 bytes)
DATA_n_p_ordenes:
	defw 0d51bh,0d525h,0d52fh,0d539h,0d543h,0d54dh,0d557h,0d561h	; a35d

; ======================================================================
; CODIGO 0xa36d..0xa3f8  (139 bytes)
; ======================================================================


n_bucle:		; Al acabar, vuelve a empezar
	ld a,001h		;a36d
	ld (0d66fh),a		;a36f   ; 0xD66F se repite
	jr $-114		;a372
n_espera:		; Lo que dura el paso
	ld a,(ix+000h)		;a374   ; +0x00 el byte de la partitura
	inc ix		;a377
	ld d,a			;a379
	ld e,000h		;a37a
	srl d		;a37c   ; DE entre 64
	rr e		;a37e
	srl d		;a380
	rr e		;a382
	ret			;a384
n_tempo:		; El tempo de la que toque
	ld hl,0d50ah		;a385   ; 0xD50A musica: tempo
	ld a,(0d66ch)		;a388   ; 0xD66C 1: efecto
	or a			;a38b
	jr z,n_tempo2		;a38c   ; n_tempo2: Lo guarda
	inc hl			;a38e
	inc hl			;a38f
n_tempo2:		; Lo guarda
	ld a,(ix+000h)		;a390   ; +0x00 el byte de la partitura
	inc ix		;a393
	ld (hl),a			;a395
	inc hl			;a396
	ld a,(ix+000h)		;a397   ; +0x00 el byte de la partitura
	inc ix		;a39a
	ld (hl),a			;a39c
	jp n_paso		;a39d   ; n_paso: Un paso de la partitura
n_instrumento:		; El instrumento de una voz
	ld hl,0d511h		;a3a0   ; 0xD511 instrumento
	call n_valor		;a3a3   ; n_valor: Voz y valor
	ld a,(0d66ch)		;a3a6   ; 0xD66C 1: efecto
	or a			;a3a9
	jr z,n_instrumento2		;a3aa   ; n_instrumento2: Con MSX-MUSIC no hace falta mas
	jr nz,n_ins		;a3ac   ; n_ins: Las ordenes del instrumento, de D918
n_instrumento2:		; Con MSX-MUSIC no hace falta mas
	ld a,(0c040h)		;a3ae   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a3b1
	jr z,n_ins		;a3b2   ; n_ins: Las ordenes del instrumento, de D918
	jp n_paso		;a3b4   ; n_paso: Un paso de la partitura
n_valor:		; Voz y valor
	ld a,(ix+000h)		;a3b7   ; +0x00 el byte de la partitura
	inc ix		;a3ba
	ld b,a			;a3bc
	ld a,(0d66ch)		;a3bd   ; 0xD66C 1: efecto
	or a			;a3c0
	jr z,n_valor2		;a3c1   ; n_valor2: Lo guarda
	ld a,007h		;a3c3
	add a,b			;a3c5
	ld b,a			;a3c6
n_valor2:		; Lo guarda
	ld a,b			;a3c7
	ld (0d50eh),a		;a3c8   ; 0xD50E voz
	ld a,(ix+000h)		;a3cb   ; +0x00 el byte de la partitura
	inc ix		;a3ce
	jp pon_voz_7		;a3d0   ; pon_voz_7: Guarda el byte
n_ins:		; Las ordenes del instrumento, de D918: alli hay codigo de 8086
	call n_sin_ins		;a3d3   ; n_sin_ins: Ninguno
	ld hl,0d511h		;a3d6   ; 0xD511 instrumento
	call lee_voz_7		;a3d9   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld h,000h		;a3dc   ; HL = A
	ld l,a			;a3de
	add hl,hl			;a3df   ; x2
	ld de,0d918h		;a3e0   ; 0xD918 instrumentos: no estan
	add hl,de			;a3e3
	ld e,(hl)			;a3e4
	inc hl			;a3e5
	ld d,(hl)			;a3e6
n_ins_orden:		; Salta a la que toque
	ld a,(de)			;a3e7
	inc de			;a3e8
	push de			;a3e9
	ld h,000h		;a3ea   ; HL = A
	ld l,a			;a3ec
	add hl,hl			;a3ed   ; x2
	ld de,0a3f8h		;a3ee
	add hl,de			;a3f1   ; a la tabla
	ld a,(hl)			;a3f2   ; el puntero
	inc hl			;a3f3
	ld h,(hl)			;a3f4
	ld l,a			;a3f5
	pop de			;a3f6
	jp (hl)			;a3f7

; ----------------------------------------------------------------------
; DATOS n_p_ins: Cinco: fin, envolvente, vibrato, deslizar y tremolo
;   0xa3f8..0xa402  (10 bytes)
DATA_n_p_ins:
	defw 0a300h,0a402h,0a44eh,0a470h,0a48ah	; a3f8

; ======================================================================
; CODIGO 0xa402..0xa952  (1360 bytes)
; ======================================================================


n_envolvente:		; 1: envolvente, de D93A
	xor a			;a402
	ld hl,0d5a7h		;a403   ; 0xD5A7 envolvente: fase
	call pon_voz_7		;a406   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a409
	inc de			;a40a
	ld h,000h		;a40b   ; HL = A
	ld l,a			;a40d
	push hl			;a40e
	pop bc			;a40f
	add hl,hl			;a410   ; x2
	add hl,bc			;a411
	ld bc,0d93ah		;a412   ; 0xD93A envolventes: no estan
	add hl,bc			;a415
	ld b,(hl)			;a416
	inc hl			;a417
	push hl			;a418
	ld hl,0d51bh		;a419   ; 0xD51B volumen
	call lee_voz_7		;a41c   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d575h		;a41f   ; 0xD575 envolvente: tope
	call pon_voz_7		;a422   ; pon_voz_7: Guarda el byte
	ld h,000h		;a425
	ld l,b			;a427
	call n_tremolo_sube2_A94D		;a428   ; n_tremolo_sube2_A94D
	ld d,000h		;a42b   ; DE = A
	ld e,a			;a42d
	add hl,de			;a42e
	ld de,0d818h		;a42f   ; 0xD818 volumenes: no estan
	add hl,de			;a432
	ld a,(hl)			;a433
	ld hl,0d56bh		;a434   ; 0xD56B envolvente: volumen inicial
	call pon_voz_7		;a437   ; pon_voz_7: Guarda el byte
	pop hl			;a43a
	ld a,(hl)			;a43b
	inc hl			;a43c
	push hl			;a43d
	ld hl,0d57fh		;a43e   ; 0xD57F envolvente: subida
	call pon_voz_7		;a441   ; pon_voz_7: Guarda el byte
	pop hl			;a444
	ld a,(hl)			;a445
	ld hl,0d589h		;a446   ; 0xD589 envolvente: bajada
	call pon_voz_7		;a449   ; pon_voz_7: Guarda el byte
	jr $-101		;a44c
n_vibrato:		; 2: vibrato
	xor a			;a44e
	ld hl,0d5e3h		;a44f   ; 0xD5E3 vibrato: fase
	call pon_voz_7		;a452   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a455
	inc de			;a456
	ld hl,0d5b1h		;a457   ; 0xD5B1 vibrato: retraso
	call pon_voz_7		;a45a   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a45d
	inc de			;a45e
	ld hl,0d5bbh		;a45f   ; 0xD5BB vibrato: velocidad
	call pon_voz_7		;a462   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a465
	inc de			;a466
	ld hl,0d5c5h		;a467   ; 0xD5C5 vibrato: ancho
	call pon_voz_7		;a46a   ; pon_voz_7: Guarda el byte
	jp n_ins_orden		;a46d   ; n_ins_orden: Salta a la que toque
n_desliza:		; 3: deslizar. b03 no la tiene
	xor a			;a470
	ld hl,0d61fh		;a471   ; 0xD61F deslizar: fase
	call pon_voz_7		;a474   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a477
	inc de			;a478
	ld hl,0d601h		;a479   ; 0xD601 deslizar: velocidad
	call pon_voz_7		;a47c   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a47f
	inc de			;a480
	ld hl,0d615h		;a481   ; 0xD615 deslizar: paso
	call pon_voz_7		;a484   ; pon_voz_7: Guarda el byte
	jp n_ins_orden		;a487   ; n_ins_orden: Salta a la que toque
n_tremolo:		; 4: tremolo. Tampoco
	xor a			;a48a
	ld hl,0d65bh		;a48b   ; 0xD65B tremolo: fase
	call pon_voz_7		;a48e   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a491
	inc de			;a492
	ld hl,0d629h		;a493   ; 0xD629 tremolo: retraso
	call pon_voz_7		;a496   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a499
	inc de			;a49a
	ld hl,0d633h		;a49b   ; 0xD633 tremolo: velocidad
	call pon_voz_7		;a49e   ; pon_voz_7: Guarda el byte
	ld a,(de)			;a4a1
	inc de			;a4a2
	ld hl,0d63dh		;a4a3   ; 0xD63D tremolo: ancho
	call pon_voz_7		;a4a6   ; pon_voz_7: Guarda el byte
	jp n_ins_orden		;a4a9   ; n_ins_orden: Salta a la que toque
n_sin_ins:		; Ninguno
	ld a,0ffh		;a4ac
	ld hl,0d5a7h		;a4ae   ; 0xD5A7 envolvente: fase
	call pon_voz_7		;a4b1   ; pon_voz_7: Guarda el byte
	ld hl,0d5e3h		;a4b4   ; 0xD5E3 vibrato: fase
	call pon_voz_7		;a4b7   ; pon_voz_7: Guarda el byte
	ld hl,0d61fh		;a4ba   ; 0xD61F deslizar: fase
	call pon_voz_7		;a4bd   ; pon_voz_7: Guarda el byte
	ld hl,0d65bh		;a4c0   ; 0xD65B tremolo: fase
	jp pon_voz_7		;a4c3   ; pon_voz_7: Guarda el byte
n_fin:		; Se ha acabado
	ld a,(0d66ch)		;a4c6   ; 0xD66C 1: efecto
	cp 001h		;a4c9
	jr nz,n_fin3		;a4cb   ; n_fin3: La musica
	ld hl,0d66dh		;a4cd   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,(hl)			;a4d0
	and 0feh		;a4d1
	ld (hl),a			;a4d3
	ld a,007h		;a4d4
	ld (0d50eh),a		;a4d6   ; 0xD50E voz
n_fin2:		; Una voz de los efectos
	call calla_voz_7		;a4d9   ; calla_voz_7: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d50eh		;a4dc   ; 0xD50E voz
	inc (hl)			;a4df
	ld a,(hl)			;a4e0
	cp 00ah		;a4e1
	jr nc,n_fin2		;a4e3   ; n_fin2: Una voz de los efectos
	ret			;a4e5
n_fin3:		; La musica
	ld hl,0d66dh		;a4e6   ; 0xD66D que suena: 1 efecto, 2 musica
	ld a,(hl)			;a4e9
	and 0fdh		;a4ea
	ld (hl),a			;a4ec
fin_musica_7:		; 0xFE: calla, y si hay bucle, desde el principio
	xor a			;a4ed
	ld (0d66eh),a		;a4ee   ; 0xD66E suena musica
	ld (0d50eh),a		;a4f1   ; 0xD50E voz
n_fin4:		; Una voz
	call calla_voz_7		;a4f4   ; calla_voz_7: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld hl,0d50eh		;a4f7   ; 0xD50E voz
	inc (hl)			;a4fa
	ld a,(hl)			;a4fb
	cp 007h		;a4fc
	jr nz,n_fin4		;a4fe   ; n_fin4: Una voz
fin_musica2_7:		; Vuelve
	ret			;a500
suelta_7:		; 0x3F: silencio
	call calla_voz_7		;a501   ; calla_voz_7: Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	jp n_paso		;a504   ; n_paso: Un paso de la partitura
calla_voz_7:		; Suelta la tecla en el MSX-MUSIC, o volumen 0 en el PSG
	ld a,001h		;a507
	ld hl,0d59dh		;a509   ; 0xD59D callada
	call pon_voz_7		;a50c   ; pon_voz_7: Guarda el byte
	ld a,(0d66ch)		;a50f   ; 0xD66C 1: efecto
	cp 001h		;a512
	jr z,calla_voz_psg_7		;a514   ; calla_voz_psg_7: En el PSG solo suenan las tres primeras
	ld a,(0c040h)		;a516   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a519
	jr z,calla_voz_psg_7		;a51a   ; calla_voz_psg_7: En el PSG solo suenan las tres primeras
	call fuera_7_A13F		;a51c   ; fuera_7_A13F
	cp 006h		;a51f   ; ¿seis?
	ret z			;a521
	ld d,020h		;a522   ; 20 a 28: octava y tecla
	call fm_copia_7		;a524   ; fm_copia_7: Lee la copia
	and 0efh		;a527
	ld e,a			;a529
	jp fm_pon_7		;a52a   ; fm_pon_7: Registro D + canal, valor E
calla_voz_psg_7:		; En el PSG solo suenan las tres primeras
	call fuera_7_A13F		;a52d   ; fuera_7_A13F
	cp 003h		;a530
	ret nc			;a532
	add a,008h		;a533
	out (0a0h),a		;a535   ; registro del PSG
	xor a			;a537
	out (0a1h),a		;a538   ; a 0
	ret			;a53a
calla_voz_psg_7_A53B:
	ld (0d510h),a		;a53b   ; 0xD510 nota
	xor a			;a53e
	ld hl,0d59dh		;a53f   ; 0xD59D callada
	call pon_voz_7		;a542   ; pon_voz_7: Guarda el byte
	ld a,(0d66ch)		;a545   ; 0xD66C 1: efecto
	or a			;a548
	jr nz,calla_voz_psg_7_A551		;a549   ; calla_voz_psg_7_A551
	ld a,(0c040h)		;a54b   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a54e
	jr nz,nota_fm_7		;a54f   ; nota_fm_7: Por el MSX-MUSIC
calla_voz_psg_7_A551:
	call fuera_7_A13F		;a551   ; fuera_7_A13F
	cp 003h		;a554
	ret nc			;a556
	call psg_escribe_7_A590		;a557   ; psg_escribe_7_A590
	ld hl,(0d510h)		;a55a   ; 0xD510 nota
	ld h,000h		;a55d
	add hl,hl			;a55f   ; x2
	ld de,0d758h		;a560   ; 0xD758 periodos del PSG
	add hl,de			;a563
	push hl			;a564
	call fuera_7_A13F		;a565   ; fuera_7_A13F
	add a,a			;a568   ; x2
	pop hl			;a569
	ld e,(hl)			;a56a
	inc hl			;a56b
	ld c,e			;a56c
	call psg_escribe_7		;a56d   ; psg_escribe_7: Registro A, valor E
	inc a			;a570
	ld e,(hl)			;a571
	ld b,e			;a572
	call psg_escribe_7		;a573   ; psg_escribe_7: Registro A, valor E
	ld hl,0d5edh		;a576   ; 0xD5ED periodo
	call pon_voz2_7		;a579   ; pon_voz2_7: Guarda la palabra
	ld hl,0d51bh		;a57c   ; 0xD51B volumen
	call lee_voz_7		;a57f   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld e,a			;a582
	call fuera_7_A13F		;a583   ; fuera_7_A13F
	add a,008h		;a586
psg_escribe_7:		; Registro A, valor E
	push af			;a588
	out (0a0h),a		;a589   ; registro del PSG
	ld a,e			;a58b
	out (0a1h),a		;a58c   ; su valor
	pop af			;a58e
	ret			;a58f
psg_escribe_7_A590:
	ld hl,0d5a7h		;a590   ; 0xD5A7 envolvente: fase
	call lee_voz_7		;a593   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a596
	jr z,psg_escribe_7_A59D		;a597   ; psg_escribe_7_A59D
	xor a			;a599
	call pon_voz_7		;a59a   ; pon_voz_7: Guarda el byte
psg_escribe_7_A59D:
	ld hl,0d5e3h		;a59d   ; 0xD5E3 vibrato: fase
	call lee_voz_7		;a5a0   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a5a3
	jr z,psg_escribe_7_A5AA		;a5a4   ; psg_escribe_7_A5AA
	xor a			;a5a6
	call pon_voz_7		;a5a7   ; pon_voz_7: Guarda el byte
psg_escribe_7_A5AA:
	ld hl,0d61fh		;a5aa   ; 0xD61F deslizar: fase
	call lee_voz_7		;a5ad   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a5b0
	jr z,psg_escribe_7_A5B7		;a5b1   ; psg_escribe_7_A5B7
	xor a			;a5b3
	call pon_voz_7		;a5b4   ; pon_voz_7: Guarda el byte
psg_escribe_7_A5B7:
	ld hl,0d65bh		;a5b7   ; 0xD65B tremolo: fase
	call lee_voz_7		;a5ba   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a5bd
	jr z,reinicia_fin_7		;a5be   ; reinicia_fin_7: Vuelve
	xor a			;a5c0
	call pon_voz_7		;a5c1   ; pon_voz_7: Guarda el byte
reinicia_fin_7:		; Vuelve
	ret			;a5c4
nota_fm_7:		; Por el MSX-MUSIC: octava y tono de las tablas de D680, tecla e instrumento
	call fuera_7_A13F		;a5c5   ; fuera_7_A13F
	cp 006h		;a5c8   ; ¿seis?
	jr z,nota_fm_7_A62A		;a5ca   ; nota_fm_7_A62A
	ld hl,(0d510h)		;a5cc   ; 0xD510 nota
	ld h,000h		;a5cf
	add hl,hl			;a5d1   ; x2
	ld de,0d680h		;a5d2   ; 0xD680 nota a octava y tono
	add hl,de			;a5d5
	ld b,(hl)			;a5d6
	inc hl			;a5d7
	ld l,(hl)			;a5d8
	ld h,000h		;a5d9
	add hl,hl			;a5db   ; x2
	ld de,0d740h		;a5dc   ; 0xD740 los doce tonos
	add hl,de			;a5df
	ld a,(hl)			;a5e0
	inc hl			;a5e1
	ld d,010h		;a5e2   ; registros 10 a 18: tono
	ld e,a			;a5e4
	call fm_pon_7		;a5e5   ; fm_pon_7: Registro D + canal, valor E
	ld a,(hl)			;a5e8
	sla b		;a5e9
	or b			;a5eb
	push af			;a5ec
	ld d,020h		;a5ed   ; 20 a 28: octava y tecla
	ld e,a			;a5ef
	call fm_pon_7		;a5f0   ; fm_pon_7: Registro D + canal, valor E
	pop af			;a5f3
	or 010h		;a5f4
	ld d,020h		;a5f6   ; 20 a 28: octava y tecla
	ld e,a			;a5f8
	call fm_pon_7		;a5f9   ; fm_pon_7: Registro D + canal, valor E
	ld hl,0d511h		;a5fc   ; 0xD511 instrumento
	call lee_voz_7		;a5ff   ; lee_voz_7: El byte de la voz D508 en la lista HL
	sla a		;a602   ; x2
	sla a		;a604   ; x4
	sla a		;a606   ; x8
	sla a		;a608   ; x16
	ld b,a			;a60a
	ld hl,0d51bh		;a60b   ; 0xD51B volumen
	call lee_voz_7		;a60e   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld c,a			;a611
	ld hl,0d561h		;a612   ; 0xD561 volumen que se suma
	call lee_voz_7		;a615   ; lee_voz_7: El byte de la voz D508 en la lista HL
	add a,c			;a618
	and 00fh		;a619   ; 0 a 15
	ld c,a			;a61b
	xor a			;a61c
	call pon_voz_7		;a61d   ; pon_voz_7: Guarda el byte
	ld a,00fh		;a620
	sub c			;a622
	or b			;a623
	ld d,030h		;a624   ; 30 a 38: instrumento y volumen
	ld e,a			;a626
	jp fm_pon_7		;a627   ; fm_pon_7: Registro D + canal, valor E
nota_fm_7_A62A:
	ld hl,0d51bh		;a62a   ; 0xD51B volumen
	call lee_voz_7		;a62d   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld c,a			;a630
	ld hl,0d561h		;a631   ; 0xD561 volumen que se suma
	call lee_voz_7		;a634   ; lee_voz_7: El byte de la voz D508 en la lista HL
	add a,c			;a637
	push af			;a638
	xor a			;a639
	call pon_voz_7		;a63a   ; pon_voz_7: Guarda el byte
	pop af			;a63d
	and 00fh		;a63e   ; 0 a 15
	neg		;a640   ; cambia el signo
	add a,00fh		;a642
	ld c,a			;a644
	sla a		;a645   ; x2
	sla a		;a647   ; x4
	sla a		;a649   ; x8
	sla a		;a64b   ; x16
	ld b,a			;a64d
	ld a,(0d510h)		;a64e   ; 0xD510 nota
	cp 02dh		;a651
	jr z,nota_fm_7_A66A		;a653   ; nota_fm_7_A66A
	cp 028h		;a655   ; ¿recto?
	jr z,nota_fm_7_A67C		;a657   ; nota_fm_7_A67C
	cp 021h		;a659
	jr z,nota_fm_7_A673		;a65b   ; nota_fm_7_A673
	cp 02fh		;a65d   ; ¿la barra?
	jr z,nota_fm_7_A685		;a65f   ; nota_fm_7_A685
	ld e,024h		;a661
	ld a,00eh		;a663
	call fm_escribe_7		;a665   ; fm_escribe_7: Registro A, valor E
	jr nota_fm_7_A68C		;a668   ; nota_fm_7_A68C
nota_fm_7_A66A:
	ld e,021h		;a66a
	ld a,00eh		;a66c
	call fm_escribe_7		;a66e   ; fm_escribe_7: Registro A, valor E
	jr nota_fm_7_A68C		;a671   ; nota_fm_7_A68C
nota_fm_7_A673:
	ld e,030h		;a673
	ld a,00eh		;a675
	call fm_escribe_7		;a677   ; fm_escribe_7: Registro A, valor E
	jr nota_fm_7_A68C		;a67a   ; nota_fm_7_A68C
nota_fm_7_A67C:
	ld e,028h		;a67c
	ld a,00eh		;a67e
	call fm_escribe_7		;a680   ; fm_escribe_7: Registro A, valor E
	jr nota_fm_7_A68C		;a683   ; nota_fm_7_A68C
nota_fm_7_A685:
	ld e,022h		;a685
	ld a,00eh		;a687
	call fm_escribe_7		;a689   ; fm_escribe_7: Registro A, valor E
nota_fm_7_A68C:
	ld e,020h		;a68c
	ld a,00eh		;a68e
	jp fm_escribe_7		;a690   ; fm_escribe_7: Registro A, valor E
envolventes_7:		; Solo sin MSX-MUSIC
	ld a,(0c040h)		;a693   ; 0xC040 0xFF: sin MSX-MUSIC
	inc a			;a696
	jr nz,envolventes_7_A6BD		;a697   ; envolventes_7_A6BD
	xor a			;a699
	ld (0d50eh),a		;a69a   ; 0xD50E voz
envolventes_7_A69D:
	ld hl,0d59dh		;a69d   ; 0xD59D callada
	call lee_voz_7		;a6a0   ; lee_voz_7: El byte de la voz D508 en la lista HL
	or a			;a6a3
	jr nz,envolventes_7_A6B2		;a6a4   ; envolventes_7_A6B2
	call envolventes_7_A6E1		;a6a6   ; envolventes_7_A6E1
	call volumen_pon_7_A76D		;a6a9   ; volumen_pon_7_A76D
	call n_deslizar		;a6ac   ; n_deslizar: Deslizar
	call n_tremolos		;a6af   ; n_tremolos: Tremolo
envolventes_7_A6B2:
	ld hl,0d50eh		;a6b2   ; 0xD50E voz
	inc (hl)			;a6b5
	ld a,(hl)			;a6b6
	cp 003h		;a6b7
	jr z,envolventes_7_A6BD		;a6b9   ; envolventes_7_A6BD
	jr envolventes_7_A69D		;a6bb   ; envolventes_7_A69D
envolventes_7_A6BD:
	ld a,007h		;a6bd
	ld (0d50eh),a		;a6bf   ; 0xD50E voz
envolventes_7_A6C2:
	ld hl,0d59dh		;a6c2   ; 0xD59D callada
	call lee_voz_7		;a6c5   ; lee_voz_7: El byte de la voz D508 en la lista HL
	or a			;a6c8
	jr nz,envolventes_7_A6D7		;a6c9   ; envolventes_7_A6D7
	call envolventes_7_A6E1		;a6cb   ; envolventes_7_A6E1
	call volumen_pon_7_A76D		;a6ce   ; volumen_pon_7_A76D
	call n_deslizar		;a6d1   ; n_deslizar: Deslizar
	call n_tremolos		;a6d4   ; n_tremolos: Tremolo
envolventes_7_A6D7:
	ld hl,0d50eh		;a6d7   ; 0xD50E voz
	inc (hl)			;a6da
	ld a,(hl)			;a6db
	cp 00ah		;a6dc
	jr nz,envolventes_7_A6C2		;a6de   ; envolventes_7_A6C2
	ret			;a6e0
envolventes_7_A6E1:
	ld hl,0d5a7h		;a6e1   ; 0xD5A7 envolvente: fase
	call lee_voz_7		;a6e4   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp 001h		;a6e7
	jr z,envolventes_7_A70B		;a6e9   ; envolventes_7_A70B
	cp 002h		;a6eb
	jr z,envolventes_7_A736		;a6ed   ; envolventes_7_A736
	ld hl,0d56bh		;a6ef   ; 0xD56B envolvente: volumen inicial
	call lee_voz_7		;a6f2   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d51bh		;a6f5   ; 0xD51B volumen
	call pon_voz_7		;a6f8   ; pon_voz_7: Guarda el byte
	call volumen_pon_7		;a6fb   ; volumen_pon_7: Lo escribe
	ld hl,0d5a7h		;a6fe   ; 0xD5A7 envolvente: fase
	call sube_voz_7		;a701   ; sube_voz_7: Le suma uno
	xor a			;a704
	ld hl,0d593h		;a705   ; 0xD593 envolvente: cuenta
	jp pon_voz_7		;a708   ; pon_voz_7: Guarda el byte
envolventes_7_A70B:
	ld hl,0d57fh		;a70b   ; 0xD57F envolvente: subida
	call lee_voz_7		;a70e   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld b,a			;a711
	ld hl,0d593h		;a712   ; 0xD593 envolvente: cuenta
	call sube_voz_7		;a715   ; sube_voz_7: Le suma uno
	cp b			;a718
	ret nz			;a719
	xor a			;a71a
	call pon_voz_7		;a71b   ; pon_voz_7: Guarda el byte
	ld hl,0d51bh		;a71e   ; 0xD51B volumen
	call sube_voz_7		;a721   ; sube_voz_7: Le suma uno
	ld e,a			;a724
	call volumen_pon_7		;a725   ; volumen_pon_7: Lo escribe
	ld hl,0d575h		;a728   ; 0xD575 envolvente: tope
	call lee_voz_7		;a72b   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp e			;a72e
	ret nz			;a72f
	ld hl,0d5a7h		;a730   ; 0xD5A7 envolvente: fase
	call sube_voz_7		;a733   ; sube_voz_7: Le suma uno
envolventes_7_A736:
	ld hl,0d589h		;a736   ; 0xD589 envolvente: bajada
	call lee_voz_7		;a739   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld b,a			;a73c
	ld hl,0d593h		;a73d   ; 0xD593 envolvente: cuenta
	call lee_voz_7		;a740   ; lee_voz_7: El byte de la voz D508 en la lista HL
	inc a			;a743
	call pon_voz_7		;a744   ; pon_voz_7: Guarda el byte
	cp b			;a747
	ret nz			;a748
	xor a			;a749
	call pon_voz_7		;a74a   ; pon_voz_7: Guarda el byte
	ld hl,0d51bh		;a74d   ; 0xD51B volumen
	call lee_voz_7		;a750   ; lee_voz_7: El byte de la voz D508 en la lista HL
	or a			;a753
	ret z			;a754   ; nada que hacer
	dec a			;a755
	call pon_voz_7		;a756   ; pon_voz_7: Guarda el byte
volumen_pon_7:		; Lo escribe
	push af			;a759
	push de			;a75a
	push hl			;a75b
	and 00fh		;a75c   ; 0 a 15
	ld e,a			;a75e
	call fuera_7_A13F		;a75f   ; fuera_7_A13F
	add a,008h		;a762
	out (0a0h),a		;a764   ; registro del PSG
	ld a,e			;a766
	out (0a1h),a		;a767   ; su valor
	pop hl			;a769
	pop de			;a76a
	pop af			;a76b
	ret			;a76c
volumen_pon_7_A76D:
	ld hl,0d5e3h		;a76d   ; 0xD5E3 vibrato: fase
	call lee_voz_7		;a770   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp 001h		;a773
	jr z,volumen_pon_7_A791		;a775   ; volumen_pon_7_A791
	cp 002h		;a777
	jr z,volumen_pon_7_A7B2		;a779   ; volumen_pon_7_A7B2
	cp 003h		;a77b
	jr z,volumen_pon_7_A7EF		;a77d   ; volumen_pon_7_A7EF
	ld hl,0d5b1h		;a77f   ; 0xD5B1 vibrato: retraso
	call lee_voz_7		;a782   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d5d9h		;a785   ; 0xD5D9 vibrato: cuenta
	call pon_voz_7		;a788   ; pon_voz_7: Guarda el byte
	ld hl,0d5e3h		;a78b   ; 0xD5E3 vibrato: fase
	jp sube_voz_7		;a78e   ; sube_voz_7: Le suma uno
volumen_pon_7_A791:
	ld hl,0d5d9h		;a791   ; 0xD5D9 vibrato: cuenta
	call baja_voz_7		;a794   ; baja_voz_7: Le quita uno
	or a			;a797
	ret nz			;a798
	ld hl,0d5e3h		;a799   ; 0xD5E3 vibrato: fase
	call sube_voz_7		;a79c   ; sube_voz_7: Le suma uno
	ld hl,0d5bbh		;a79f   ; 0xD5BB vibrato: velocidad
	call lee_voz_7		;a7a2   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d5d9h		;a7a5   ; 0xD5D9 vibrato: cuenta
	call pon_voz_7		;a7a8   ; pon_voz_7: Guarda el byte
	xor a			;a7ab
	ld hl,0d5cfh		;a7ac   ; 0xD5CF vibrato: paso
	jp pon_voz_7		;a7af   ; pon_voz_7: Guarda el byte
volumen_pon_7_A7B2:
	ld hl,0d5d9h		;a7b2   ; 0xD5D9 vibrato: cuenta
	call baja_voz_7		;a7b5   ; baja_voz_7: Le quita uno
	or a			;a7b8
	ret nz			;a7b9
	ld hl,0d5bbh		;a7ba   ; 0xD5BB vibrato: velocidad
	call lee_voz_7		;a7bd   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d5d9h		;a7c0   ; 0xD5D9 vibrato: cuenta
	call pon_voz_7		;a7c3   ; pon_voz_7: Guarda el byte
	ld hl,0d5edh		;a7c6   ; 0xD5ED periodo
	call lee_voz2_7		;a7c9   ; lee_voz2_7: La palabra
	inc bc			;a7cc
	call pon_voz2_7		;a7cd   ; pon_voz2_7: Guarda la palabra
	call n_deslizar2_A873		;a7d0   ; n_deslizar2_A873
	ld hl,0d5cfh		;a7d3   ; 0xD5CF vibrato: paso
	call sube_voz_7		;a7d6   ; sube_voz_7: Le suma uno
	ld b,a			;a7d9
	ld hl,0d5c5h		;a7da   ; 0xD5C5 vibrato: ancho
	call lee_voz_7		;a7dd   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp b			;a7e0
	ret nz			;a7e1
	xor a			;a7e2
	ld hl,0d5cfh		;a7e3   ; 0xD5CF vibrato: paso
	call pon_voz_7		;a7e6   ; pon_voz_7: Guarda el byte
	ld hl,0d5e3h		;a7e9   ; 0xD5E3 vibrato: fase
	jp sube_voz_7		;a7ec   ; sube_voz_7: Le suma uno
volumen_pon_7_A7EF:
	ld hl,0d5d9h		;a7ef   ; 0xD5D9 vibrato: cuenta
	call baja_voz_7		;a7f2   ; baja_voz_7: Le quita uno
	or a			;a7f5
	ret nz			;a7f6
	ld hl,0d5bbh		;a7f7   ; 0xD5BB vibrato: velocidad
	call lee_voz_7		;a7fa   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d5d9h		;a7fd   ; 0xD5D9 vibrato: cuenta
	call pon_voz_7		;a800   ; pon_voz_7: Guarda el byte
	ld hl,0d5edh		;a803   ; 0xD5ED periodo
	call lee_voz2_7		;a806   ; lee_voz2_7: La palabra
	dec bc			;a809
	call pon_voz2_7		;a80a   ; pon_voz2_7: Guarda la palabra
	call n_deslizar2_A873		;a80d   ; n_deslizar2_A873
	ld hl,0d5cfh		;a810   ; 0xD5CF vibrato: paso
	call sube_voz_7		;a813   ; sube_voz_7: Le suma uno
	ld b,a			;a816
	ld hl,0d5c5h		;a817   ; 0xD5C5 vibrato: ancho
	call lee_voz_7		;a81a   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp b			;a81d
	ret nz			;a81e
	xor a			;a81f
	ld hl,0d5cfh		;a820   ; 0xD5CF vibrato: paso
	call pon_voz_7		;a823   ; pon_voz_7: Guarda el byte
	ld hl,0d5e3h		;a826   ; 0xD5E3 vibrato: fase
	jp baja_voz_7		;a829   ; baja_voz_7: Le quita uno
n_deslizar:		; Deslizar: baja el periodo cada tantos cuadros
	ld hl,0d61fh		;a82c   ; 0xD61F deslizar: fase
periodo_pon_7:		; Escribe el periodo
	call lee_voz_7		;a82f   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp 001h		;a832
	jr z,n_deslizar2		;a834   ; n_deslizar2: Resta
	ld hl,0d601h		;a836   ; 0xD601 deslizar: velocidad
	call lee_voz_7		;a839   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d60bh		;a83c   ; 0xD60B deslizar: cuenta
	call pon_voz_7		;a83f   ; pon_voz_7: Guarda el byte
	ld hl,0d61fh		;a842   ; 0xD61F deslizar: fase
	jp sube_voz_7		;a845   ; sube_voz_7: Le suma uno
n_deslizar2:		; Resta
	ld hl,0d60bh		;a848   ; 0xD60B deslizar: cuenta
	call baja_voz_7		;a84b   ; baja_voz_7: Le quita uno
	or a			;a84e
	ret nz			;a84f
	ld hl,0d601h		;a850   ; 0xD601 deslizar: velocidad
	call lee_voz_7		;a853   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d60bh		;a856   ; 0xD60B deslizar: cuenta
	call pon_voz_7		;a859   ; pon_voz_7: Guarda el byte
	ld hl,0d615h		;a85c   ; 0xD615 deslizar: paso
	call lee_voz_7		;a85f   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d5edh		;a862   ; 0xD5ED periodo
	call lee_voz2_7		;a865   ; lee_voz2_7: La palabra
	neg		;a868   ; cambia el signo
	add a,c			;a86a
	ld c,a			;a86b
	ld a,b			;a86c
	adc a,000h		;a86d
	ld b,a			;a86f
	call pon_voz2_7		;a870   ; pon_voz2_7: Guarda la palabra
n_deslizar2_A873:
	call fuera_7_A13F		;a873   ; fuera_7_A13F
	add a,a			;a876   ; x2
	ld e,c			;a877
	push af			;a878
	out (0a0h),a		;a879   ; registro del PSG
	ld a,e			;a87b
	out (0a1h),a		;a87c   ; su valor
	pop af			;a87e
	inc a			;a87f
	ld e,b			;a880
	out (0a0h),a		;a881   ; registro del PSG
	ld a,e			;a883
	out (0a1h),a		;a884   ; su valor
	ret			;a886
n_tremolos:		; Tremolo: baja y sube el volumen
	ld hl,0d65bh		;a887   ; 0xD65B tremolo: fase
	call lee_voz_7		;a88a   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp 001h		;a88d
	jr z,n_tremolo_espera		;a88f   ; n_tremolo_espera: El retraso
	cp 002h		;a891
	jr z,n_tremolo_baja		;a893   ; n_tremolo_baja: Bajando
	cp 003h		;a895
	jr z,n_tremolo_sube		;a897   ; n_tremolo_sube: Subiendo
	ld hl,0d629h		;a899   ; 0xD629 tremolo: retraso
	call lee_voz_7		;a89c   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d651h		;a89f   ; 0xD651 tremolo: cuenta
	call pon_voz_7		;a8a2   ; pon_voz_7: Guarda el byte
	ld hl,0d65bh		;a8a5   ; 0xD65B tremolo: fase
	jp sube_voz_7		;a8a8   ; sube_voz_7: Le suma uno
n_tremolo_espera:		; El retraso
	ld hl,0d651h		;a8ab   ; 0xD651 tremolo: cuenta
	call baja_voz_7		;a8ae   ; baja_voz_7: Le quita uno
	or a			;a8b1
	ret nz			;a8b2
	ld hl,0d65bh		;a8b3   ; 0xD65B tremolo: fase
	call sube_voz_7		;a8b6   ; sube_voz_7: Le suma uno
	ld hl,0d633h		;a8b9   ; 0xD633 tremolo: velocidad
	call lee_voz_7		;a8bc   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d651h		;a8bf   ; 0xD651 tremolo: cuenta
	call pon_voz_7		;a8c2   ; pon_voz_7: Guarda el byte
	xor a			;a8c5
	ld hl,0d647h		;a8c6   ; 0xD647 tremolo: paso
	jp pon_voz_7		;a8c9   ; pon_voz_7: Guarda el byte
n_tremolo_baja:		; Bajando
	ld hl,0d651h		;a8cc   ; 0xD651 tremolo: cuenta
	call baja_voz_7		;a8cf   ; baja_voz_7: Le quita uno
	or a			;a8d2
	ret nz			;a8d3
	ld hl,0d633h		;a8d4   ; 0xD633 tremolo: velocidad
	call lee_voz_7		;a8d7   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d651h		;a8da   ; 0xD651 tremolo: cuenta
	call pon_voz_7		;a8dd   ; pon_voz_7: Guarda el byte
	ld hl,0d51bh		;a8e0   ; 0xD51B volumen
	call lee_voz_7		;a8e3   ; lee_voz_7: El byte de la voz D508 en la lista HL
	or a			;a8e6
	jr z,n_tremolo_baja2		;a8e7   ; n_tremolo_baja2: Cuenta
	dec a			;a8e9
	call pon_voz_7		;a8ea   ; pon_voz_7: Guarda el byte
	call volumen_pon_7		;a8ed   ; volumen_pon_7: Lo escribe
n_tremolo_baja2:		; Cuenta
	ld hl,0d647h		;a8f0   ; 0xD647 tremolo: paso
	call sube_voz_7		;a8f3   ; sube_voz_7: Le suma uno
	ld b,a			;a8f6
	ld hl,0d63dh		;a8f7   ; 0xD63D tremolo: ancho
	call lee_voz_7		;a8fa   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp b			;a8fd
	ret nz			;a8fe
	xor a			;a8ff
	ld hl,0d647h		;a900   ; 0xD647 tremolo: paso
	call pon_voz_7		;a903   ; pon_voz_7: Guarda el byte
	ld hl,0d65bh		;a906   ; 0xD65B tremolo: fase
	jp sube_voz_7		;a909   ; sube_voz_7: Le suma uno
n_tremolo_sube:		; Subiendo
	ld hl,0d651h		;a90c   ; 0xD651 tremolo: cuenta
	call baja_voz_7		;a90f   ; baja_voz_7: Le quita uno
	or a			;a912
	ret nz			;a913
	ld hl,0d633h		;a914   ; 0xD633 tremolo: velocidad
	call lee_voz_7		;a917   ; lee_voz_7: El byte de la voz D508 en la lista HL
	ld hl,0d651h		;a91a   ; 0xD651 tremolo: cuenta
	call pon_voz_7		;a91d   ; pon_voz_7: Guarda el byte
	ld hl,0d51bh		;a920   ; 0xD51B volumen
	call lee_voz_7		;a923   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp 00fh		;a926
	jr nc,n_tremolo_sube2		;a928   ; n_tremolo_sube2: Cuenta
	inc a			;a92a
	call pon_voz_7		;a92b   ; pon_voz_7: Guarda el byte
	call volumen_pon_7		;a92e   ; volumen_pon_7: Lo escribe
n_tremolo_sube2:		; Cuenta
	ld hl,0d647h		;a931   ; 0xD647 tremolo: paso
	call sube_voz_7		;a934   ; sube_voz_7: Le suma uno
	ld b,a			;a937
	ld hl,0d63dh		;a938   ; 0xD63D tremolo: ancho
	call lee_voz_7		;a93b   ; lee_voz_7: El byte de la voz D508 en la lista HL
	cp b			;a93e
	ret nz			;a93f
	xor a			;a940
	ld hl,0d647h		;a941   ; 0xD647 tremolo: paso
	call pon_voz_7		;a944   ; pon_voz_7: Guarda el byte
	ld hl,0d65bh		;a947   ; 0xD65B tremolo: fase
	jp baja_voz_7		;a94a   ; baja_voz_7: Le quita uno
n_tremolo_sube2_A94D:
	add hl,hl			;a94d   ; x2
	add hl,hl			;a94e   ; x4
	add hl,hl			;a94f   ; x8
	add hl,hl			;a950   ; x16
	ret			;a951

; ----------------------------------------------------------------------
; DATOS n_p_efectos: Seis efectos; del segundo al sexto son el mismo
;   0xa952..0xa95e  (12 bytes)
DATA_n_p_efectos:
	defw 0a95eh,0a96fh,0a96fh,0a96fh,0a96fh,0a96fh	; a952

; ----------------------------------------------------------------------
; DATOS n_efectos: Las dos partituras: una nota cada una
;   0xa95e..0xa980  (34 bytes)
DATA_n_efectos:
	defb 0f6h,000h,002h,0f3h,000h,00eh,0f2h,000h,010h,0f1h,0c8h,000h,080h,015h,0c0h,030h	; a95e  ...............0
	defb 0feh,0f6h,000h,002h,0f3h,000h,00eh,0f2h,000h,010h,0f1h,0c8h,000h,080h,021h,0c0h	; a96e  ..............!.
	defb 030h,0feh	; a97e

; ----------------------------------------------------------------------
; DATOS n_hueco: Ceros
;   0xa980..0xaa00  (128 bytes)
DATA_n_hueco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a990  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f0  ................

; ----------------------------------------------------------------------
; DATOS p_musicas_7: Donde empieza cada musica
;   0xaa00..0xaa02  (2 bytes)
DATA_p_musicas_7:
	defb 002h,0aah	; aa00

; ----------------------------------------------------------------------
; DATOS musica_7_0: La partitura: bits 7 y 6 a 1, orden; si no, voz y nota.
;   C0, espera; FE, fin
;   0xaa02..0xbbb8  (4534 bytes)
DATA_musica_7_0:
	defb 0fbh,0f6h,000h,000h,0f3h,000h,00eh,0f2h,000h,007h,0f1h,004h,001h,080h,024h,0f6h	; aa02  ..............$.
	defb 001h,001h,0f3h,001h,00eh,0f2h,001h,007h,081h,01ch,0f6h,002h,003h,0f3h,002h,00dh	; aa12  ................
	defb 0f2h,002h,00ch,0f4h,002h,00ch,082h,018h,0f6h,003h,002h,0f3h,003h,00dh,0f2h,003h	; aa22  ................
	defb 00fh,083h,00ch,0f6h,004h,006h,0f3h,004h,00fh,084h,015h,0f6h,005h,006h,0f3h,005h	; aa32  ................
	defb 00fh,0f6h,006h,006h,0f3h,006h,00fh,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; aa42  ................
	defb 01ch,082h,018h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h	; aa52  ................
	defb 017h,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00ch,084h	; aa62  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h,00ch,084h,015h,086h	; aa72  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h,01ah,082h,017h,083h,00ch,084h	; aa82  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,028h,083h,00ch,084h,015h,085h,010h,0c0h	; aa92  ........(.......
	defb 00ch,084h,015h,0c0h,00ch,080h,026h,081h,01ch,082h,018h,083h,00bh,084h,015h,0c0h	; aaa2  ......&.........
	defb 00ch,084h,015h,0c0h,00ch,082h,018h,085h,009h,086h,015h,0c0h,00ch,086h,015h,0c0h	; aab2  ................
	defb 00ch,081h,01ch,082h,018h,083h,00bh,086h,015h,0c0h,00ch,086h,015h,0c0h,00ch,081h	; aac2  ................
	defb 01ah,082h,017h,083h,00bh,084h,010h,086h,015h,0c0h,00ch,086h,015h,0c0h,00ch,083h	; aad2  ................
	defb 00bh,086h,015h,0c0h,00ch,086h,015h,0c0h,00ch,081h,01dh,082h,01ah,083h,00bh,085h	; aae2  ................
	defb 009h,086h,015h,0c0h,00ch,086h,015h,0c0h,00ch,080h,026h,081h,01ch,082h,018h,083h	; aaf2  ..........&.....
	defb 00bh,086h,015h,0c0h,00ch,086h,015h,0c0h,00ch,080h,028h,083h,00bh,084h,010h,086h	; ab02  ..........(.....
	defb 015h,0c0h,00ch,086h,015h,0c0h,00ch,080h,029h,081h,01ah,082h,017h,083h,009h,086h	; ab12  ........).......
	defb 015h,0c0h,00ch,086h,015h,0c0h,00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h	; ab22  ................
	defb 00ch,081h,01ah,082h,017h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; ab32  ................
	defb 028h,081h,018h,082h,015h,083h,009h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; ab42  (...............
	defb 00ch,080h,026h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h	; ab52  ..&.............
	defb 017h,083h,009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,028h,081h	; ab62  ..............(.
	defb 018h,082h,015h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h	; ab72  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h,01ah,082h,017h,083h	; ab82  ..........$.....
	defb 007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,084h,015h,086h,009h,0c0h,00ch,084h	; ab92  ................
	defb 015h,0c0h,00ch,080h,026h,081h,01ah,082h,017h,083h,007h,084h,015h,0c0h,00ch,084h	; aba2  ....&...........
	defb 015h,0c0h,00ch,081h,018h,082h,015h,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h	; abb2  ................
	defb 015h,0c0h,00ch,080h,023h,083h,008h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; abc2  ....#...........
	defb 01dh,082h,01ah,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h	; abd2  ..............$.
	defb 01ch,082h,018h,083h,008h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,008h,084h	; abe2  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,021h,081h,018h,082h,015h,083h	; abf2  ..........!.....
	defb 009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,084h,015h,086h,009h,0c0h,00ch,084h	; ac02  ................
	defb 015h,0c0h,00ch,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h	; ac12  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h,015h,0c0h,00ch,084h	; ac22  ................
	defb 015h,0c0h,00ch,083h,009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; ac32  ................
	defb 021h,081h,01ch,082h,018h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; ac42  !...............
	defb 024h,083h,009h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h	; ac52  $.............#.
	defb 01ah,082h,017h,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,084h,015h,086h	; ac62  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h	; ac72  ................
	defb 00ch,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h	; ac82  ................
	defb 017h,082h,013h,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00eh,084h	; ac92  ................
	defb 015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00eh,084h,015h,0c0h,00ch,084h	; aca2  ................
	defb 015h,0c0h,00ch,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; acb2  ................
	defb 01fh,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,029h,081h,018h,082h	; acc2  ............)...
	defb 015h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h	; acd2  ................
	defb 015h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,082h,013h,083h	; ace2  ................
	defb 007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,007h,084h,015h,0c0h	; acf2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,083h,007h,084h,015h,086h,009h,0c0h	; ad02  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,028h,081h,017h,082h,013h,083h,007h,084h,015h,0c0h	; ad12  ......(.........
	defb 00ch,084h,015h,0c0h,00ch,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; ad22  ................
	defb 00ch,080h,026h,081h,018h,082h,015h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h	; ad32  ..&.............
	defb 00ch,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h	; ad42  ................
	defb 015h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,082h,013h,083h	; ad52  ................
	defb 007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,083h,00bh,084h	; ad62  ............#...
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,083h,00bh,084h,015h,086h	; ad72  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h,00bh,084h,015h,0c0h	; ad82  ................
	defb 00ch,084h,015h,0c0h,00ch,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; ad92  ................
	defb 00ch,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,028h,081h,01ch,082h	; ada2  ............(...
	defb 018h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h	; adb2  ................
	defb 018h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h	; adc2  ................
	defb 00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00ch,084h,015h,0c0h	; add2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h,00ch,084h,015h,086h,009h,0c0h	; ade2  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,029h,081h,01ah,082h,017h,083h,00ch,084h,015h,0c0h	; adf2  ......).........
	defb 00ch,084h,015h,0c0h,00ch,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; ae02  ................
	defb 00ch,080h,02bh,081h,01ch,082h,018h,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h	; ae12  ..+.............
	defb 00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h	; ae22  ................
	defb 00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h,00bh,084h	; ae32  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,00bh,084h,015h,0c0h,00ch,084h	; ae42  ................
	defb 015h,0c0h,00ch,080h,02dh,081h,01dh,082h,01ah,083h,00bh,084h,015h,086h,009h,0c0h	; ae52  ....-...........
	defb 00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h,00bh,084h,015h,0c0h,008h,080h	; ae62  ................
	defb 02bh,0c0h,004h,084h,015h,0c0h,00ch,083h,00bh,084h,015h,085h,010h,0c0h,00ch,084h	; ae72  +...............
	defb 015h,0c0h,004h,080h,029h,0c0h,008h,081h,01ah,082h,017h,083h,009h,084h,015h,0c0h	; ae82  ....)...........
	defb 00ch,084h,015h,0c0h,00ch,080h,028h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h	; ae92  ......(.........
	defb 00ch,081h,01ah,082h,017h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; aea2  ................
	defb 018h,082h,015h,083h,009h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; aeb2  ................
	defb 024h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h	; aec2  $...............
	defb 009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,083h	; aed2  ................
	defb 009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h,015h,085h,010h,0c0h	; aee2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h,007h,084h,015h,0c0h,00ch,084h	; aef2  ................
	defb 015h,0c0h,00ch,080h,02bh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; af02  ....+...........
	defb 01ah,082h,017h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h	; af12  ................
	defb 015h,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,026h,083h	; af22  ..............&.
	defb 008h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,082h,01ah,084h,015h,086h	; af32  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h,008h,084h,015h,0c0h	; af42  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,023h,083h,008h,084h,015h,085h,010h,0c0h,00ch,084h	; af52  ......#.........
	defb 015h,0c0h,00ch,081h,01ch,082h,018h,083h,008h,084h,015h,0c0h,00ch,084h,015h,0c0h	; af62  ................
	defb 00ch,080h,024h,083h,009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,083h	; af72  ..$.............
	defb 009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h,015h,085h,010h,0c0h	; af82  ................
	defb 00ch,084h,015h,0c0h,00ch,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; af92  ................
	defb 024h,083h,009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,026h,081h	; afa2  $.............&.
	defb 01dh,082h,01ah,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,083h,009h,084h	; afb2  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,02dh,081h,01ch,082h,018h,083h	; afc2  ..........-.....
	defb 00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,084h,015h,086h,009h,0c0h,00ch,084h	; afd2  ................
	defb 015h,0c0h,00ch,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,028h,083h	; afe2  ..............(.
	defb 00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,083h	; aff2  ................
	defb 00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,026h,083h,00eh,084h,015h,086h	; b002  ..........&.....
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,083h,00eh,084h,015h,0c0h,00ch,084h	; b012  ........$.......
	defb 015h,0c0h,00ch,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h	; b022  ................
	defb 00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,029h,081h,01ch,082h,018h,083h	; b032  ..........).....
	defb 007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h	; b042  ................
	defb 007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h,007h,084h	; b052  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,083h,007h,084h,015h,0c0h,00ch,084h	; b062  ................
	defb 015h,0c0h,00ch,081h,01ch,082h,018h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h	; b072  ................
	defb 015h,0c0h,00ch,080h,028h,081h,01ah,082h,017h,083h,007h,084h,015h,0c0h,00ch,084h	; b082  ....(...........
	defb 015h,0c0h,00ch,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b092  ................
	defb 026h,081h,01ch,082h,018h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b0a2  &...............
	defb 026h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h	; b0b2  &...............
	defb 018h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,083h	; b0c2  ................
	defb 007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,021h,083h,00bh,084h	; b0d2  ............!...
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,018h,083h,00bh,084h,015h,086h	; b0e2  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,082h,013h,083h,00bh,084h,015h,0c0h	; b0f2  ................
	defb 00ch,084h,015h,0c0h,00ch,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b102  ................
	defb 00ch,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,021h,081h,018h,082h	; b112  ............!...
	defb 015h,083h,005h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,084h	; b122  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,03fh,084h,015h,085h,010h,0c0h	; b132  ..........?.....
	defb 00ch,084h,015h,0c0h,00ch,081h,018h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b142  ................
	defb 018h,083h,03fh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,084h	; b152  ..?.............
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h,018h,082h,015h,083h,005h,084h	; b162  ........$.......
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h,018h,082h,017h,083h	; b172  ..........#.....
	defb 007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,03fh,084h,015h,086h	; b182  ............?...
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,084h,015h,0c0h,00ch,084h,015h,0c0h	; b192  ................
	defb 00ch,081h,01ah,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h	; b1a2  ................
	defb 01ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,083h,03fh,084h,015h,086h	; b1b2  ............?...
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,084h,015h,0c0h,00ch,084h,015h,0c0h	; b1c2  ................
	defb 00ch,081h,01ah,082h,017h,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b1d2  ................
	defb 00ch,081h,01ah,082h,017h,083h,008h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b1e2  ................
	defb 023h,081h,01ah,082h,03fh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b1f2  #...?...........
	defb 01ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,084h,015h,085h,010h,0c0h	; b202  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b212  ................
	defb 023h,081h,01ah,083h,03fh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b222  #...?...........
	defb 01ah,084h,015h,0c0h,008h,080h,024h,0c0h,004h,084h,015h,0c0h,00ch,081h,01ah,082h	; b232  ......$.........
	defb 017h,083h,008h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,004h,080h,026h,0c0h	; b242  ..............&.
	defb 008h,081h,01ah,082h,018h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b252  ................
	defb 024h,081h,01ch,083h,009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b262  $...............
	defb 01ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,03fh,083h,03fh,084h	; b272  ............?.?.
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,082h,017h,083h,007h,084h	; b282  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h,01ch,084h,015h,086h,009h,0c0h	; b292  ........#.......
	defb 00ch,084h,015h,0c0h,00ch,081h,01ch,082h,03fh,084h,015h,0c0h,00ch,084h,015h,0c0h	; b2a2  ........?.......
	defb 00ch,081h,01ch,083h,03fh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b2b2  ....?...........
	defb 01ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h,018h,082h,015h,083h	; b2c2  ..........$.....
	defb 005h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,084h	; b2d2  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,015h,084h,015h,085h,010h,0c0h	; b2e2  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,021h,081h,018h,082h,011h,083h,002h,084h,015h,0c0h	; b2f2  ......!.........
	defb 00ch,084h,015h,0c0h,00ch,081h,018h,082h,011h,084h,015h,086h,009h,0c0h,00ch,084h	; b302  ................
	defb 015h,0c0h,00ch,080h,021h,081h,018h,082h,011h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b312  ....!...........
	defb 00ch,080h,023h,081h,018h,082h,015h,083h,005h,084h,015h,085h,010h,0c0h,00ch,084h	; b322  ..#.............
	defb 015h,0c0h,00ch,080h,024h,081h,018h,082h,015h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b332  ....$...........
	defb 00ch,081h,018h,082h,013h,083h,004h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h	; b342  ................
	defb 00ch,081h,018h,082h,013h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h	; b352  ................
	defb 013h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h,018h,082h	; b362  ................
	defb 010h,083h,000h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,082h,010h,084h	; b372  ................
	defb 015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h,018h,082h,010h,084h	; b382  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h,018h,082h,013h,083h,004h,084h	; b392  ........$.......
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,028h,081h,018h,082h,013h,084h	; b3a2  ..........(.....
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,029h,081h,01ah,082h,015h,083h,005h,084h	; b3b2  ........).......
	defb 015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,015h,084h,015h,0c0h	; b3c2  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,028h,081h,01ah,082h,015h,084h,015h,085h,010h,0c0h	; b3d2  ......(.........
	defb 00ch,084h,015h,0c0h,00ch,080h,026h,081h,01ah,082h,011h,083h,002h,084h,015h,0c0h	; b3e2  ......&.........
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,082h,011h,084h,015h,086h,009h,0c0h,00ch,084h	; b3f2  ................
	defb 015h,0c0h,00ch,080h,024h,081h,01ah,082h,011h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b402  ....$...........
	defb 00ch,081h,01ah,082h,015h,083h,005h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b412  ................
	defb 00ch,080h,026h,081h,01ah,082h,015h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b422  ..&.............
	defb 026h,081h,017h,082h,01ah,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h	; b432  &...............
	defb 00ch,081h,017h,082h,01ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,082h	; b442  ................
	defb 01ah,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,02bh,081h,01ah,082h	; b452  ............+...
	defb 017h,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,084h	; b462  ................
	defb 015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,082h,017h,084h,015h,0c0h	; b472  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,082h,013h,083h,00eh,084h,015h,085h,010h,0c0h	; b482  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,082h,013h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b492  ................
	defb 00ch,080h,028h,081h,01ch,082h,024h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,084h	; b4a2  ..(...$.........
	defb 015h,0c0h,00ch,081h,01dh,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b4b2  ................
	defb 01fh,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,083h	; b4c2  ................
	defb 00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,083h,00ch,084h,015h,086h	; b4d2  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01fh,083h,00ch,084h,015h,0c0h,00ch,084h	; b4e2  ................
	defb 015h,0c0h,00ch,080h,024h,081h,01ch,082h,021h,083h,00ch,084h,015h,085h,010h,0c0h	; b4f2  ....$...!.......
	defb 00ch,084h,015h,0c0h,00ch,080h,02bh,081h,01dh,082h,028h,083h,00ch,084h,015h,0c0h	; b502  ......+...(.....
	defb 00ch,084h,015h,0c0h,00ch,081h,01fh,083h,00bh,084h,015h,086h,009h,0c0h,00ch,084h	; b512  ................
	defb 015h,0c0h,00ch,081h,01ch,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b522  ................
	defb 01dh,083h,00bh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01fh,083h	; b532  ................
	defb 00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,029h,081h,01ch,082h,026h,083h	; b542  ..........)...&.
	defb 00bh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,083h,00bh,084h	; b552  ................
	defb 015h,0c0h,008h,080h,028h,082h,025h,0c0h,004h,084h,015h,0c0h,00ch,081h,01fh,083h	; b562  ....(.%.........
	defb 00bh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,004h,080h,026h,082h,023h,0c0h	; b572  ............&.#.
	defb 008h,081h,01ch,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,025h,081h	; b582  ..............%.
	defb 019h,082h,022h,083h,00ah,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b592  ..".............
	defb 01ah,083h,00ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,083h,00ah,084h	; b5a2  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,019h,083h,00ah,084h,015h,0c0h	; b5b2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,083h,00ah,084h,015h,086h,009h,0c0h,00ch,084h	; b5c2  ................
	defb 015h,0c0h,00ch,081h,01ch,083h,00ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b5d2  ................
	defb 019h,083h,00ah,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,083h	; b5e2  ................
	defb 00ah,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,025h,081h,01ch,082h,022h,083h	; b5f2  ..........%...".
	defb 009h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,083h,009h,084h	; b602  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01fh,083h,03fh,084h,015h,085h,010h,0c0h	; b612  ..........?.....
	defb 00ch,084h,015h,0c0h,00ch,080h,026h,081h,01ch,082h,023h,083h,00bh,084h,015h,0c0h	; b622  ......&...#.....
	defb 00ch,084h,015h,0c0h,00ch,081h,01dh,083h,03fh,084h,015h,086h,009h,0c0h,00ch,084h	; b632  ........?.......
	defb 015h,0c0h,00ch,080h,028h,081h,01fh,082h,025h,083h,00dh,084h,015h,0c0h,00ch,084h	; b642  ....(...%.......
	defb 015h,0c0h,00ch,081h,01ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b652  ................
	defb 01fh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,029h,081h,01ah,082h,026h,083h	; b662  ..........)...&.
	defb 00eh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,083h,00eh,084h	; b672  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,083h,00eh,084h,015h,085h,010h,0c0h	; b682  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h	; b692  ................
	defb 00ch,081h,01ch,083h,00eh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b6a2  ................
	defb 026h,081h,01dh,082h,023h,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b6b2  &...#...........
	defb 028h,081h,01ah,082h,024h,083h,00eh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b6c2  (...$...........
	defb 00ch,080h,029h,081h,01ch,082h,026h,083h,00eh,084h,015h,0c0h,00ch,084h,015h,0c0h	; b6d2  ..)...&.........
	defb 00ch,081h,01dh,083h,00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b6e2  ................
	defb 01ah,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,083h,00ch,084h	; b6f2  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01dh,083h,00ch,084h,015h,0c0h	; b702  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,026h,081h,01ah,082h,023h,083h,00ch,084h,015h,086h	; b712  ......&...#.....
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ch,083h,00ch,084h,015h,0c0h,00ch,084h	; b722  ................
	defb 015h,0c0h,00ch,081h,01dh,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b732  ................
	defb 00ch,081h,01ah,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h	; b742  ..............#.
	defb 017h,082h,01fh,083h,00bh,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b752  ................
	defb 018h,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,083h,00bh,084h	; b762  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,00bh,084h,015h,0c0h	; b772  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,018h,083h,00bh,084h,015h,086h,009h,0c0h,00ch,084h	; b782  ................
	defb 015h,0c0h,00ch,081h,01ah,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b792  ................
	defb 017h,083h,00bh,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,01fh,081h	; b7a2  ................
	defb 018h,082h,023h,083h,00bh,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,083h	; b7b2  ..#.............
	defb 007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,007h,084h	; b7c2  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,083h,007h,084h,015h,085h,010h,0c0h	; b7d2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,01ah,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b7e2  ................
	defb 00ch,081h,017h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b7f2  ................
	defb 018h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,01ah,083h,007h,084h	; b802  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,007h,084h,015h,0c0h	; b812  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,021h,081h,011h,082h,01dh,083h,005h,084h,015h,086h	; b822  ......!.........
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,013h,083h,005h,084h,015h,0c0h,00ch,084h	; b832  ................
	defb 015h,0c0h,00ch,081h,015h,083h,005h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b842  ................
	defb 00ch,081h,011h,083h,005h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,013h,083h	; b852  ................
	defb 005h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,021h,081h,015h,082h	; b862  ............!...
	defb 01dh,083h,005h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h,011h,082h	; b872  ............#...
	defb 01fh,083h,005h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h	; b882  ..............$.
	defb 013h,082h,021h,083h,005h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,023h,081h	; b892  ..!...........#.
	defb 013h,082h,01fh,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b8a2  ................
	defb 015h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,007h,084h	; b8b2  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,013h,083h,007h,084h,015h,0c0h	; b8c2  ................
	defb 00ch,084h,015h,0c0h,00ch,080h,01fh,081h,015h,082h,01ah,083h,007h,084h,015h,086h	; b8d2  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,007h,084h,015h,0c0h,00ch,084h	; b8e2  ................
	defb 015h,0c0h,00ch,081h,013h,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b8f2  ................
	defb 00ch,081h,017h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h,020h,081h	; b902  .............. .
	defb 014h,082h,01ch,083h,004h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; b912  ................
	defb 015h,083h,004h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,004h,084h	; b922  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,014h,083h,004h,084h,015h,0c0h	; b932  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,015h,083h,004h,084h,015h,086h,009h,0c0h,00ch,084h	; b942  ................
	defb 015h,0c0h,00ch,080h,020h,081h,017h,082h,01ch,083h,004h,084h,015h,0c0h,00ch,084h	; b952  .... ...........
	defb 015h,0c0h,00ch,080h,021h,081h,014h,082h,01ch,083h,004h,084h,015h,085h,010h,0c0h	; b962  ....!...........
	defb 00ch,084h,015h,0c0h,00ch,080h,023h,081h,017h,082h,01ch,083h,004h,084h,015h,0c0h	; b972  ......#.........
	defb 00ch,084h,015h,0c0h,00ch,080h,026h,081h,015h,082h,023h,083h,009h,084h,015h,086h	; b982  ......&...#.....
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,080h,024h,081h,017h,082h,021h,083h,009h,084h	; b992  ........$...!...
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,083h,009h,084h,015h,085h,010h,0c0h	; b9a2  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,015h,083h,009h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b9b2  ................
	defb 00ch,081h,01ch,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b9c2  ................
	defb 024h,081h,01ah,082h,021h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,080h	; b9d2  $...!...........
	defb 026h,081h,018h,082h,023h,083h,007h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; b9e2  &...#...........
	defb 00ch,080h,028h,081h,013h,082h,024h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h	; b9f2  ..(...$.........
	defb 00ch,081h,011h,083h,005h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; ba02  ................
	defb 013h,083h,005h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,015h,083h,005h,084h	; ba12  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,011h,083h,005h,084h,015h,0c0h	; ba22  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,013h,083h,005h,084h,015h,086h,009h,0c0h,00ch,084h	; ba32  ................
	defb 015h,0c0h,00ch,080h,029h,081h,015h,082h,026h,083h,005h,084h,015h,0c0h,00ch,084h	; ba42  ....)...&.......
	defb 015h,0c0h,00ch,081h,011h,083h,005h,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; ba52  ................
	defb 00ch,080h,026h,081h,015h,082h,023h,083h,005h,084h,015h,0c0h,00ch,084h,015h,0c0h	; ba62  ..&...#.........
	defb 00ch,081h,013h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; ba72  ................
	defb 015h,083h,007h,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,007h,084h	; ba82  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,013h,083h,007h,084h,015h,0c0h	; ba92  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,015h,083h,007h,084h,015h,086h,009h,0c0h,00ch,084h	; baa2  ................
	defb 015h,0c0h,00ch,080h,024h,081h,017h,082h,021h,083h,007h,084h,015h,0c0h,00ch,084h	; bab2  ....$...!.......
	defb 015h,0c0h,00ch,080h,023h,081h,013h,082h,01fh,083h,007h,084h,015h,085h,010h,0c0h	; bac2  ....#...........
	defb 00ch,084h,015h,0c0h,00ch,080h,024h,081h,01ah,082h,01fh,083h,007h,084h,015h,0c0h	; bad2  ......$.........
	defb 00ch,084h,015h,0c0h,00ch,081h,018h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,084h	; bae2  ................
	defb 015h,0c0h,00ch,081h,018h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; baf2  ................
	defb 018h,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,018h,083h	; bb02  ................
	defb 00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,00ch,084h,015h,086h	; bb12  ................
	defb 009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,00ch,084h,015h,0c0h,00ch,084h	; bb22  ................
	defb 015h,0c0h,00ch,081h,017h,083h,00ch,084h,015h,085h,010h,0c0h,00ch,084h,015h,0c0h	; bb32  ................
	defb 00ch,081h,017h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,015h,083h	; bb42  ................
	defb 00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h,015h,083h,00ch,084h	; bb52  ................
	defb 015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,015h,083h,00ch,084h,015h,085h,010h,0c0h	; bb62  ................
	defb 00ch,084h,015h,0c0h,00ch,081h,015h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h	; bb72  ................
	defb 00ch,081h,017h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,084h,015h,0c0h,00ch,081h	; bb82  ................
	defb 017h,083h,00ch,084h,015h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,00ch,084h	; bb92  ................
	defb 015h,085h,010h,0c0h,00ch,084h,015h,0c0h,00ch,081h,017h,083h,00ch,084h,015h,0c0h	; bba2  ................
	defb 00ch,084h,015h,0c0h,00ch,0feh	; bbb2

; ----------------------------------------------------------------------
; DATOS cola_7: Detras de la partitura: lo que hubiera en el sector. Nadie lo
;   lee
;   0xbbb8..0xc000  (1096 bytes)
DATA_cola_7:
	defb 00bh,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,021h,083h,00eh,084h	; bbb8  ............!...
	defb 015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh,083h,00ch,084h	; bbc8  ......!.........
	defb 015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h,00bh,084h,015h,085h	; bbd8  ................
	defb 010h,0c0h,00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01ah,083h,00eh,084h,015h,0c0h	; bbe8  ................
	defb 00ch,082h,01ah,084h,015h,0c0h,00ch,080h,018h,081h,01ch,082h,01fh,083h,00ch,084h	; bbf8  ................
	defb 015h,086h,009h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h,00bh,084h	; bc08  ................
	defb 015h,0c0h,00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01ch,083h,009h,084h,015h,085h	; bc18  ................
	defb 010h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01eh,083h,00ch,084h,015h,0c0h	; bc28  ................
	defb 00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01fh,083h,00bh,084h,015h,086h,009h,0c0h	; bc38  ................
	defb 00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h,009h,084h,015h,0c0h,00ch,082h	; bc48  ................
	defb 01eh,084h,015h,0c0h,00ch,082h,01ch,083h,00ch,084h,015h,085h,010h,0c0h,00ch,082h	; bc58  ................
	defb 01ch,084h,015h,0c0h,00ch,080h,01ch,081h,01fh,082h,01eh,083h,00bh,084h,015h,0c0h	; bc68  ................
	defb 00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01fh,083h,009h,084h,015h,086h,009h,0c0h	; bc78  ................
	defb 00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h,00ch,084h,015h,0c0h,00ch,082h	; bc88  ................
	defb 01eh,084h,015h,0c0h,00ch,082h,01ch,083h,00bh,084h,015h,085h,010h,0c0h,00ch,082h	; bc98  ................
	defb 01ch,084h,015h,0c0h,00ch,082h,01eh,083h,009h,084h,015h,0c0h,00ch,082h,01eh,084h	; bca8  ................
	defb 015h,0c0h,00ch,082h,01fh,083h,00ch,084h,015h,086h,009h,0c0h,00ch,082h,01fh,084h	; bcb8  ................
	defb 015h,0c0h,00ch,082h,01eh,083h,00bh,084h,015h,0c0h,00ch,082h,01eh,084h,015h,0c0h	; bcc8  ................
	defb 00ch,082h,01ch,083h,009h,084h,015h,085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h	; bcd8  ................
	defb 00ch,080h,01eh,081h,021h,082h,01eh,083h,00ch,084h,015h,0c0h,00ch,082h,01eh,084h	; bce8  ....!...........
	defb 015h,0c0h,00ch,082h,021h,083h,00eh,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h	; bcf8  ....!.........!.
	defb 015h,0c0h,00ch,082h,01fh,083h,00ch,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h	; bd08  ................
	defb 00ch,082h,01eh,083h,00bh,084h,015h,085h,010h,0c0h,00ch,082h,01eh,084h,015h,0c0h	; bd18  ................
	defb 00ch,082h,01ah,083h,00eh,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h	; bd28  ................
	defb 021h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h	; bd38  !.........!.....
	defb 01fh,083h,00bh,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h	; bd48  ................
	defb 00eh,084h,015h,085h,010h,0c0h,00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01ah,083h	; bd58  ................
	defb 00ch,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,021h,083h,00bh,084h	; bd68  ............!...
	defb 015h,086h,009h,0c0h,00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh,083h,00eh,084h	; bd78  ......!.........
	defb 015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01eh,083h,00ch,084h,015h,085h	; bd88  ................
	defb 010h,0c0h,00ch,082h,01eh,084h,015h,0c0h,00ch,082h,01ah,083h,00bh,084h,015h,0c0h	; bd98  ................
	defb 00ch,082h,01ah,084h,015h,0c0h,00ch,082h,021h,083h,00eh,084h,015h,086h,009h,0c0h	; bda8  ........!.......
	defb 00ch,082h,021h,084h,015h,0c0h,00ch,082h,01fh,083h,00ch,084h,015h,0c0h,00ch,082h	; bdb8  ..!.............
	defb 01fh,084h,015h,0c0h,00ch,082h,01eh,083h,00bh,084h,015h,085h,010h,0c0h,00ch,082h	; bdc8  ................
	defb 01eh,084h,015h,0c0h,00ch,082h,01ah,083h,00eh,084h,015h,0c0h,00ch,082h,01ah,084h	; bdd8  ................
	defb 015h,0c0h,00ch,0feh,015h,085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,080h	; bde8  ................
	defb 01ch,081h,016h,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,080h	; bdf8  ................
	defb 01dh,081h,015h,082h,018h,083h,00ch,084h,015h,086h,009h,0c0h,00ch,082h,018h,084h	; be08  ................
	defb 015h,0c0h,00ch,082h,01ah,083h,00ch,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h	; be18  ................
	defb 00ch,082h,01ch,083h,03fh,084h,015h,085h,010h,0c0h,00ch,082h,01ch,084h,015h,0c0h	; be28  ....?...........
	defb 00ch,082h,018h,083h,00ch,084h,015h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,082h	; be38  ................
	defb 01dh,083h,00ch,084h,015h,086h,009h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h	; be48  ................
	defb 01ch,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01ah,084h,015h,085h	; be58  ................
	defb 010h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,018h,084h,015h,0c0h,00ch,082h	; be68  ................
	defb 018h,084h,015h,0c0h,00ch,080h,01ch,081h,019h,082h,01ah,083h,00dh,084h,015h,086h	; be78  ................
	defb 009h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ch,083h,00dh,084h,015h,0c0h	; be88  ................
	defb 00ch,082h,01ch,084h,015h,0c0h,00ch,082h,01dh,083h,03fh,084h,015h,085h,010h,0c0h	; be98  ..........?.....
	defb 00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ah,083h,00dh,084h,015h,0c0h,00ch,082h	; bea8  ................
	defb 01ah,084h,015h,0c0h,00ch,082h,01fh,083h,00dh,084h,015h,086h,009h,0c0h,00ch,082h	; beb8  ................
	defb 01fh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h	; bec8  ................
	defb 00ch,080h,019h,081h,015h,082h,01ch,084h,015h,085h,010h,0c0h,00ch,082h,01ch,084h	; bed8  ................
	defb 015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,082h,01ah,084h,015h,0c0h,00ch,080h	; bee8  ................
	defb 021h,081h,01dh,082h,01ch,083h,009h,084h,015h,086h,009h,0c0h,00ch,082h,01ch,084h	; bef8  !...............
	defb 015h,0c0h,00ch,082h,01dh,083h,009h,084h,015h,0c0h,00ch,082h,01dh,084h,015h,0c0h	; bf08  ................
	defb 00ch,082h,01fh,083h,03fh,084h,015h,085h,010h,0c0h,00ch,082h,01fh,084h,015h,0c0h	; bf18  ....?...........
	defb 00ch,082h,01ch,083h,009h,084h,015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,080h	; bf28  ................
	defb 01fh,081h,01ch,082h,021h,083h,009h,084h,015h,086h,009h,0c0h,00ch,082h,021h,084h	; bf38  ....!.........!.
	defb 015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h,01fh,084h,015h,0c0h,00ch,082h	; bf48  ................
	defb 01dh,084h,015h,085h,010h,0c0h,00ch,082h,01dh,084h,015h,0c0h,00ch,082h,01ch,084h	; bf58  ................
	defb 015h,0c0h,00ch,082h,01ch,084h,015h,0c0h,00ch,0feh,000h,000h,000h,000h,000h,000h	; bf68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfa8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bff8  ........
