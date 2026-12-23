; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 08: la carrera
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_81F7:	equ 0x081f7

; ======================================================================
; CODIGO 0x8000..0x812a  (298 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LA CARRERA =====
; ----------------------------------------------------------------------
carrera:		; Guarda H.KEYI, borra de C800 a D4FF, sube los dibujos y prepara los ocho coches
	ld hl,(0fd9ah)		;8000   ; 0xFD9A H.KEYI
	ld (0d04eh),hl		;8003   ; 0xD04E H.KEYI de antes
	ld hl,(0fd9ch)		;8006   ; 0xFD9C H.KEYI, 2
	ld (0d050h),hl		;8009   ; 0xD050 H.KEYI de antes, 2
	xor a			;800c
	ld hl,0c800h		;800d   ; 0xC800 J1: piloto, 0 a 23
	ld (hl),a			;8010
	ld de,0c801h		;8011
	ld bc,00cffh		;8014
	ldir		;8017   ; copia
	ld a,00fh		;8019   ; modulo 0F, a 4000
	call lee_en_4000		;801b   ; lee_en_4000: Lee el modulo A en 4000
	ld hl,05c00h		;801e
	ld de,0d100h		;8021
	ld bc,00400h		;8024
	ldir		;8027   ; copia
	ld hl,carrera		;8029
	ld de,04400h		;802c   ; de 0x4400
	ld bc,01c00h		;802f   ; 0x1C00 bytes
	call 0d263h		;8032   ; b48 sube_alta: BC bytes de DE a la VRAM 1
	ld a,000h		;8035   ; estampa 0: el coche rojo
	call pon_estampa		;8037   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	call 07e00h		;803a   ; su programa (b13:7E00): los nombres y los ocho que corren
	ld a,00ch		;803d   ; modulo 0C
	call lee_en_4000		;803f   ; lee_en_4000: Lee el modulo A en 4000
	ld a,00dh		;8042   ; modulo 0D
	call lee_en_6000		;8044   ; lee_en_6000: Lee el modulo A en 6000
	ld hl,04000h		;8047   ; VRAM 1:0x4000
	ld de,04000h		;804a   ; de 0x4000
	ld bc,04000h		;804d   ; 0x4000 bytes
	call 0d263h		;8050   ; b48 sube_alta: BC bytes de DE a la VRAM 1
	ld a,00bh		;8053   ; modulo 0B, que se queda
	call lee_en_6000		;8055   ; lee_en_6000: Lee el modulo A en 6000
	ld a,009h		;8058   ; modulo 09: letras y panel
	call lee_en_4000		;805a   ; lee_en_4000: Lee el modulo A en 4000
	ld hl,00000h		;805d   ; VRAM 1:0x0000
	ld de,05800h		;8060   ; de 0x5800
	ld bc,00800h		;8063   ; 0x0800 bytes
	call 0d263h		;8066   ; b48 sube_alta: BC bytes de DE a la VRAM 1
	ld hl,00800h		;8069   ; VRAM 1:0x0800
	ld de,05800h		;806c   ; de 0x5800
	ld bc,00800h		;806f   ; 0x0800 bytes
	call 0d263h		;8072   ; b48 sube_alta: BC bytes de DE a la VRAM 1
	ld hl,01000h		;8075   ; VRAM 1:0x1000
	ld de,05800h		;8078   ; de 0x5800
	ld bc,00800h		;807b   ; 0x0800 bytes
	call 0d263h		;807e   ; b48 sube_alta: BC bytes de DE a la VRAM 1
	ld hl,02000h		;8081
	call 0d275h		;8084   ; b48 vram_alta: Escritura en los 64 KB de arriba
	ld bc,01800h		;8087
	ld a,07fh		;808a
	call 0d4dch		;808c   ; b48 llena_bc: BC veces A
	call borra_paginas_c		;808f   ; borra_paginas_c: Paginas, posicion de las ventanas, y quienes son los dos de los panele
	ld hl,0c800h		;8092   ; 0xC800 J1: piloto, 0 a 23
	ld de,carrera		;8095
sube_formas:		; Los sprites de cada coche: 0xC0 bytes, uno por equipo
	ld a,(hl)			;8098
	push hl			;8099
	call formas_de		;809a   ; formas_de: Los sprites del equipo A, 0xC0 bytes
	ex de,hl			;809d   ; cambia DE y HL
	call 0d307h		;809e   ; b48 sube_bc: BC bytes
	ld de,000c0h		;80a1
	add hl,de			;80a4
	ex de,hl			;80a5   ; cambia DE y HL
	pop hl			;80a6
	inc h			;80a7   ; la ficha siguiente
	ld a,0d0h		;80a8   ; hasta la octava
	cp h			;80aa
	jr nz,sube_formas		;80ab   ; sube_formas: Los sprites de cada coche
	ld hl,04900h		;80ad
	ld bc,00200h		;80b0
	ex de,hl			;80b3   ; cambia DE y HL
	call 0d307h		;80b4   ; b48 sube_bc: BC bytes
	ld hl,0c800h		;80b7   ; 0xC800 J1: piloto, 0 a 23
	ld de,09c00h		;80ba
sube_colores:		; Y sus colores: 0x60 bytes
	ld a,(hl)			;80bd
	push hl			;80be
	call colores_de		;80bf   ; colores_de: Los colores, 0x60 bytes
	ldir		;80c2   ; copia
	pop hl			;80c4
	inc h			;80c5   ; la ficha siguiente
	ld a,0d0h		;80c6   ; hasta la octava
	cp h			;80c8
	jr nz,sube_colores		;80c9   ; sube_colores: Y sus colores
	ld hl,04f80h		;80cb
	ld bc,00100h		;80ce
	ldir		;80d1   ; copia
	ld a,00ah		;80d3   ; modulo 0A: colores y casillas de la pista
	call lee_en_4000		;80d5   ; lee_en_4000: Lee el modulo A en 4000
	call 0d456h		;80d8   ; b48 sprites_16: Sprites de 16 x 16
	ld de,0cf00h		;80db
	ld b,007h		;80de   ; siete
prepara_rivales:		; Los siete rivales
	call ficha_rival		;80e0   ; ficha_rival: La ficha de DE
	dec d			;80e3
	djnz prepara_rivales		;80e4   ; prepara_rivales: Los siete rivales
	ld ix,0c800h		;80e6   ; 0xC800 J1: piloto, 0 a 23
	ld a,(0c800h)		;80ea   ; 0xC800 J1: piloto, 0 a 23
	or 001h		;80ed
	call ficha_piloto		;80ef   ; ficha_piloto: Velocidad maxima, aceleraciones, cambio y curvas del piloto A, a la fi
	ld hl,0c702h		;80f2   ; el ajuste del jugador 1
	ld ix,0c800h		;80f5   ; 0xC800 J1: piloto, 0 a 23
	call pon_ajuste		;80f9   ; pon_ajuste: Los puntos
	xor a			;80fc
	call 0c01eh		;80fd   ; b02 r_mandos_inicio: Que botones vuelven a contar aunque sigan apretados
	ld a,(0c700h)		;8100   ; 0xC700 circuito
	ld (0d002h),a		;8103   ; 0xD002 carrera, 0 a 15
	ld a,(0c70bh)		;8106   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;8109
	jr z,carrera_modo		;810a   ; carrera_modo: Salta segun el modo
	cp 003h		;810c
	jr z,carrera_modo		;810e   ; carrera_modo: Salta segun el modo
	xor a			;8110
	ld (0d002h),a		;8111   ; 0xD002 carrera, 0 a 15
carrera_modo:		; Salta segun el modo; se vuelve por D486
	ld hl,0d486h		;8114
	push hl			;8117
	ld a,(0c70bh)		;8118   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	ld de,0812ah		;811b
	add a,a			;811e   ; x2
	add a,e			;811f   ; DE + A
	ld e,a			;8120
	jr nc,carrera_modo_8124		;8121   ; carrera_modo_8124
	inc d			;8123
carrera_modo_8124:
	ld a,(de)			;8124
	ld l,a			;8125
	inc de			;8126
	ld a,(de)			;8127
	ld h,a			;8128
	jp (hl)			;8129

; ----------------------------------------------------------------------
; DATOS p_modos: TESTING, GP, GP(VS) y demostracion
;   0x812a..0x8132  (8 bytes)
DATA_p_modos:
	defw 08132h,0818bh,08181h,0818bh	; 812a  -> modo_prueba gp_carrera modo_gp gp_carrera

; ======================================================================
; CODIGO 0x8132..0x8875  (1859 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TESTING =====
; ----------------------------------------------------------------------
modo_prueba:		; Una carrera suelta y su estampa: bandera si ha llegado, o Taro llorando si no
	call 0d361h		;8132   ; b48 apaga: Apaga la pantalla
	ld a,(0c724h)		;8135   ; 0xC724 J1: piloto
	ld e,a			;8138
	call puesto_de		;8139   ; puesto_de: En que puesto esta el piloto A
	ld a,(0d05ah)		;813c   ; 0xD05A la clasificacion: ocho pilotos
	ld (hl),a			;813f
	ld a,e			;8140
	ld (0d05ah),a		;8141   ; 0xD05A la clasificacion: ocho pilotos
	ld a,07dh		;8144
	ld (0c811h),a		;8146   ; 0xC811 J1: X en la pista
	ld a,(0c700h)		;8149   ; 0xC700 circuito
	ld (0c827h),a		;814c   ; 0xC827 J1: circuito
	call prepara_ocho		;814f   ; prepara_ocho: Las ocho fichas y los paneles de las dos paginas
	call corre		;8152   ; corre: Prepara la pista y los coches y corre hasta el final
	call prueba_final		;8155   ; prueba_final: ¿Ha llegado a la meta?
	ld a,006h		;8158   ; modulo de sonido 6
	call pon_sonido		;815a   ; pon_sonido: Lee el modulo de sonido A en A000 y lo arranca
	ld a,080h		;815d
	call 0a000h		;815f   ; b03 s_toca: Musica A en el proximo cuadro
	call espera_boton		;8162   ; espera_boton: Espera a que aprieten
	call 0d4a4h		;8165   ; b48 limpia: Una pausa y calla
	ret			;8168
prueba_final:		; ¿Ha llegado a la meta?
	call 0d4a4h		;8169   ; b48 limpia: Una pausa y calla
	ld a,(0c84dh)		;816c   ; 0xC84D J1: ha pasado la meta
	or a			;816f
	jr z,prueba_no		;8170   ; prueba_no: No
	ld a,002h		;8172   ; estampa 2
	call pon_estampa		;8174   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	call 07a00h		;8177   ; b17 prueba_e2: TESTING ha llegado a la meta
	ret			;817a
prueba_no:		; No: la estampa 3
	ld a,003h		;817b   ; estampa 3
	call pon_estampa		;817d   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	ret			;8180

; ----------------------------------------------------------------------
; ===== GRAN PREMIO =====
; ----------------------------------------------------------------------
modo_gp:		; Las 16 carreras. El jugador 2, o el rival, lleva su propio ajuste
	ld hl,0c707h		;8181   ; 0xC707 J2: SPEED
	ld ix,0c900h		;8184   ; 0xC900 J2: piloto, 0 a 23
	call pon_ajuste		;8188   ; pon_ajuste: Los puntos
gp_carrera:		; Una: parrilla, carrera, clasificacion, mejoras
	call 0d4a4h		;818b   ; b48 limpia: Una pausa y calla
	ld a,(0d002h)		;818e   ; 0xD002 carrera, 0 a 15
	call circuito_de		;8191   ; circuito_de: Que circuito es la carrera A
	ld b,008h		;8194   ; ocho
	ld hl,0c827h		;8196   ; 0xC827 J1: circuito
gp_circuito:		; El circuito, a los ocho coches
	ld (hl),a			;8199
	inc h			;819a
	djnz gp_circuito		;819b   ; gp_circuito: El circuito, a los ocho coches
	call 0d476h		;819d   ; b48 sprites_no_c: Los apaga
	call 0d4b2h		;81a0   ; b48 a_screen4: Apaga, SCREEN 4 y paleta de la carrera
	call 0d371h		;81a3   ; b48 enciende: La enciende
	call parrilla		;81a6   ; parrilla: Numero de carrera, circuito, salida y llegada, areas de servicio y los
	call espera_boton		;81a9   ; espera_boton: Espera a que aprieten
	call 0d361h		;81ac   ; b48 apaga: Apaga la pantalla
	call prepara_ocho		;81af   ; prepara_ocho: Las ocho fichas y los paneles de las dos paginas
	call corre		;81b2   ; corre: Prepara la pista y los coches y corre hasta el final
	ld a,(0c70bh)		;81b5   ; la demostracion acaba aqui
	cp 003h		;81b8
	ret z			;81ba
	call 0d4a4h		;81bb   ; b48 limpia: Una pausa y calla
	ld a,006h		;81be   ; estampa 6: la tabla de resultados
	call pon_estampa		;81c0   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	ld a,(0c848h)		;81c3   ; 0xC848 J1: 0, ha llegado
	or a			;81c6
	ld a,006h		;81c7
	jr nz,gp_resultados		;81c9   ; gp_resultados: Musica 6 si ha llegado a la meta, 5 si no
	ld a,005h		;81cb   ; modulo de sonido 5
gp_resultados:		; Musica 6 si ha llegado a la meta, 5 si no
	call pon_sonido		;81cd   ; pon_sonido: Lee el modulo de sonido A en A000 y lo arranca
	ld a,080h		;81d0
	call 0a000h		;81d2   ; b03 s_toca: Musica A en el proximo cuadro
	call 07a00h		;81d5   ; b1F resultado_e6: La tabla de la carrera
	call 0d4a4h		;81d8   ; b48 limpia: Una pausa y calla
	ld a,(0c70bh)		;81db   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	dec a			;81de
	ld c,008h		;81df
	jr nz,gp_estampa		;81e1   ; gp_estampa: ¿Era la ultima?
	ld a,(0c800h)		;81e3   ; ¿como va en el Mundial?
	call puesto_de		;81e6   ; puesto_de: En que puesto esta el piloto A
	or a			;81e9
	jr z,gp_lider		;81ea   ; gp_lider: Va primero
	cp 006h		;81ec   ; ¿seis?
	jr c,$+9		;81ee   ; salta al medio de la instruccion de 81F6: los bytes 0E 04 son `ld c,4`
	ld a,003h		;81f0   ; fuera de los seis primeros: Taro llorando
	jr gp_mejora		;81f2   ; gp_mejora: La estampa y su programa
gp_lider:		; Va primero: la estampa 5
	ld c,005h		;81f4
	ld hl,0040eh		;81f6   ; dentro lleva escondido un `ld c,4`, la estampa 4
gp_estampa:		; ¿Era la ultima?
	ld a,(0d002h)		;81f9   ; 0xD002 carrera, 0 a 15
	cp 00fh		;81fc
	jr z,gp_final		;81fe   ; gp_final: Tras la 16
	ld a,c			;8200
gp_mejora:		; La estampa y su programa: premios y avisos. Sin acarreo, fin de la partida
	call pon_estampa		;8201   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	call 07a00h		;8204   ; b19 entrada_e3: Se ha quedado fuera de los puntos del Mundial
	ret nc			;8207
	call 07a03h		;8208   ; b19 entrada2_e3: El aviso de la mitad del campeonato
	call calla_todo		;820b   ; calla_todo: Los dos motores y la musica
	ld a,00ah		;820e   ; modulo 0x0A
	call lee_en_4000		;8210   ; lee_en_4000: Lee el modulo A en 4000
	ld a,00bh		;8213   ; modulo 0x0B
	call lee_en_6000		;8215   ; lee_en_6000: Lee el modulo A en 6000
	ld a,080h		;8218
	call 0a000h		;821a   ; b03 s_toca: Musica A en el proximo cuadro
	ld a,(0d002h)		;821d   ; 0xD002 carrera, 0 a 15
	inc a			;8220
	ld (0d002h),a		;8221   ; 0xD002 carrera, 0 a 15
	jp gp_carrera		;8224   ; gp_carrera: Una
gp_final:		; Tras la 16: el podio (1) y la clasificacion final (7)
	call 0d4a4h		;8227   ; b48 limpia: Una pausa y calla
	ld a,001h		;822a   ; estampa 1
	call pon_estampa		;822c   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	ld a,007h		;822f   ; estampa 7
	call pon_estampa		;8231   ; pon_estampa: Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	call 07a00h		;8234   ; b21 final_e7: El final del Mundial
	call calla_todo		;8237   ; calla_todo: Los dos motores y la musica
	ret			;823a

; ----------------------------------------------------------------------
; ===== CAMBIOS DE PANTALLA Y MUSICA =====
; ----------------------------------------------------------------------
pon_estampa:		; Calla, pinta la estampa A y vuelve a la interrupcion de la carrera
	push af			;823b
	call interrupcion_no		;823c   ; interrupcion_no: La de la BIOS, para leer el disquete
	pop af			;823f
	call 0d100h		;8240   ; b48 estampa: Lee la estampa A
	call interrupcion_si		;8243   ; interrupcion_si: Pone H.KEYI en 8833 con un `pop af` delante, y arranca el sonido
	ret			;8246
pon_sonido:		; Lee el modulo de sonido A en A000 y lo arranca
	push af			;8247
	call calla_todo		;8248   ; calla_todo: Los dos motores y la musica
	pop af			;824b
pon_sonido2:		; Si falla, otra vez
	push af			;824c
	call 0c009h		;824d   ; b02 r_lee_a000: Lee el modulo A en 0xA000
	jr nc,pon_sonido3		;8250   ; pon_sonido3: Arranca
	pop af			;8252
	jr pon_sonido2		;8253   ; pon_sonido2: Si falla, otra vez
pon_sonido3:		; Arranca
	pop af			;8255
	call 0a003h		;8256   ; b03 s_empieza: Borra las variables y se pone en H.TIMI
	ret			;8259
calla_todo:		; Los dos motores y la musica
	xor a			;825a
	call 0a00fh		;825b   ; b03 s_motor_no: Calla un motor
	ld a,001h		;825e
	call 0a00fh		;8260   ; b03 s_motor_no: Calla un motor
	ld a,0ffh		;8263
	call 0a000h		;8265   ; b03 s_toca: Musica A en el proximo cuadro
	halt			;8268   ; espera un cuadro
	call 0a006h		;8269   ; b03 s_fuera: Quita el `jp` de H.TIMI
	ret			;826c
lee_4000_otra:		; Ha fallado: otra vez
	pop af			;826d
lee_en_4000:		; Lee el modulo A en 4000
	push af			;826e
	call 0c02dh		;826f   ; b02 r_carrera_4000: Como C000, para la carrera
	jr c,lee_4000_otra		;8272   ; lee_4000_otra: Ha fallado
	pop af			;8274
	ret			;8275
lee_6000_otra:		; Ha fallado: otra vez
	pop af			;8276
lee_en_6000:		; Lee el modulo A en 6000
	push af			;8277
	call 0c030h		;8278   ; b02 r_carrera_6000: Como C003, para la carrera
	jr c,lee_6000_otra		;827b   ; lee_6000_otra: Ha fallado
	pop af			;827d
	ret			;827e
interrupcion_si:		; Pone H.KEYI en 8833 con un `pop af` delante, y arranca el sonido
	di			;827f
	ld hl,0c3f1h		;8280
	ld (0fd9ah),hl		;8283   ; 0xFD9A H.KEYI
	ld hl,int_carrera		;8286
	ld (0fd9ch),hl		;8289   ; 0xFD9C H.KEYI, 2
	ei			;828c
	call 0a006h		;828d   ; b03 s_fuera: Quita el `jp` de H.TIMI
	call 0a003h		;8290   ; b03 s_empieza: Borra las variables y se pone en H.TIMI
	ret			;8293
interrupcion_no:		; La de la BIOS, para leer el disquete
	di			;8294
	ld hl,(0d04eh)		;8295   ; 0xD04E H.KEYI de antes
	ld (0fd9ah),hl		;8298   ; 0xFD9A H.KEYI
	ld hl,(0d050h)		;829b   ; 0xD050 H.KEYI de antes, 2
	ld (0fd9ch),hl		;829e   ; 0xFD9C H.KEYI, 2
	ei			;82a1
	call calla_todo		;82a2   ; calla_todo: Los dos motores y la musica
	ret			;82a5

; ----------------------------------------------------------------------
; ===== UNA CARRERA =====
; ----------------------------------------------------------------------
corre:		; Prepara la pista y los coches y corre hasta el final
	call interrupcion_si		;82a6   ; interrupcion_si: Pone H.KEYI en 8833 con un `pop af` delante, y arranca el sonido
	call 0d4b2h		;82a9   ; b48 a_screen4: Apaga, SCREEN 4 y paleta de la carrera
	ld a,(0c827h)		;82ac   ; 0xC827 J1: circuito
	ld hl,07790h		;82af
	add a,l			;82b2   ; HL + A
	ld l,a			;82b3
	jr nc,corre_musica		;82b4   ; corre_musica: Modulo de sonido 3 o 4, segun el circuito
	inc h			;82b6
corre_musica:		; Modulo de sonido 3 o 4, segun el circuito
	ld a,(hl)			;82b7
	or a			;82b8
	ld a,003h		;82b9
	jr z,corre_musica2		;82bb   ; corre_musica2: El 4
	inc a			;82bd
corre_musica2:		; El 4
	call pon_sonido		;82be   ; pon_sonido: Lee el modulo de sonido A en A000 y lo arranca
	ld a,080h		;82c1
	call 0a012h		;82c3   ; musica solo si hay MSX-MUSIC: sin el, el PSG es para los motores
	call borra_paginas_c		;82c6   ; borra_paginas_c: Paginas, posicion de las ventanas, y quienes son los dos de los panele
	ld ix,0c800h		;82c9   ; 0xC800 J1: piloto, 0 a 23
	ld b,008h		;82cd   ; ocho
corre_coches:		; Los ocho, a su sitio de la parrilla
	push bc			;82cf
	call a_parrilla		;82d0   ; a_parrilla: Lee el circuito y adelanta el coche segun su puesto
	ld a,(ix+002h)		;82d3   ; +0x02 puesto de salida
	call equis_parrilla		;82d6   ; equis_parrilla: Pares a un lado e impares al otro
	ld (ix+011h),a		;82d9   ; +0x11 X en la pista
	ld de,00100h		;82dc   ; la ficha siguiente
	add ix,de		;82df
	pop bc			;82e1
	djnz corre_coches		;82e2   ; corre_coches: Los ocho, a su sitio de la parrilla
	call 0d168h		;82e4   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	call 0d466h		;82e7   ; b48 sprites_si_c: Enciende los sprites
	ld b,03dh		;82ea
corre_presenta:		; 61 cuadros con los coches avanzando hasta la linea
	push bc			;82ec
	ld ix,0c800h		;82ed   ; 0xC800 J1: piloto, 0 a 23
	ld b,008h		;82f1   ; ocho
corre_presenta2:		; Uno
	push bc			;82f3
	push ix		;82f4   ; DE, la ficha
	pop de			;82f6
	ld e,029h		;82f7
	ld hl,00100h		;82f9
	call avanza		;82fc   ; avanza: Avanza el coche lo que le toca por su velocidad, en dos mitades para n
	ld de,00100h		;82ff   ; la ficha siguiente
	add ix,de		;8302
	pop bc			;8304
	djnz corre_presenta2		;8305   ; corre_presenta2: Uno
	call 06e44h		;8307   ; b0B ventana1: La del jugador 1, en la columna 20
	call 06e8fh		;830a   ; b0B ventana2: La del otro, en la columna 0
	call 07b0dh		;830d   ; b0B sprites: Prepara la lista de los que se ven en las dos ventanas y la sube
	call 0d168h		;8310   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	call 0d371h		;8313   ; semaforo
	pop bc			;8316
	djnz corre_presenta		;8317   ; corre_presenta: 61 cuadros con los coches avanzando hasta la linea
	call semaforo		;8319   ; semaforo: Rojo, rojo y verde, con su pitido
	call borra_paginas_c		;831c   ; borra_paginas_c: Paginas, posicion de las ventanas, y quienes son los dos de los panele
	ld ix,0cf00h		;831f
	ld b,008h		;8323   ; ocho
corre_coches2:		; Olvida lo de la presentacion
	call ficha_limpia		;8325   ; ficha_limpia: Parado, con el deposito lleno
	or a			;8328
	ld de,0ff00h		;8329
	add ix,de		;832c
	djnz corre_coches2		;832e   ; corre_coches2: Olvida lo de la presentacion
	xor a			;8330
	ld (0d029h),a		;8331   ; 0xD029 cuantos han llegado

; ----------------------------------------------------------------------
; ===== EL CUADRO DE LA CARRERA =====
; ----------------------------------------------------------------------
cuadro:		; Todo lo de un cuadro: jugador 1, jugador 2 o rival marcado, los demas, marcador y cambio de pagina
	ld ix,0c800h		;8334   ; 0xC800 J1: piloto, 0 a 23
	xor a			;8338
	ld (0d01ah),a		;8339   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld hl,(0c807h)		;833c   ; 0xC807 J1: velocidad (BCD, bajo)
	ld (0d000h),hl		;833f   ; 0xD000 velocidad del que toca
	ld hl,(0c832h)		;8342   ; 0xC832 J1: X de las filas (bajo)
	ld (0d015h),hl		;8345   ; 0xD015 ventana: X de las filas
	ld hl,(0c830h)		;8348   ; 0xC830 J1: filas a la vista (bajo)
	ld (0d01bh),hl		;834b   ; 0xD01B ventana: filas
	ld a,(0c811h)		;834e   ; 0xC811 J1: X en la pista
	ld (0d019h),a		;8351   ; 0xD019 ventana: X
	ld a,(0c84dh)		;8354   ; 0xC84D J1: ha pasado la meta
	or a			;8357
	jp nz,j1_fuera		;8358   ; j1_fuera: Ya ha pasado por la meta
	call 07842h		;835b   ; en que tramo esta
	ld de,00688h		;835e   ; VRAM 0x0688
	call rotulo_tramo		;8361   ; rotulo_tramo: La poblacion por la que se pasa
	ld hl,019f9h		;8364
	call 07865h		;8367   ; ¿se ha salido?
	jr z,j1_repostar		;836a   ; j1_repostar: ¿En el area de servicio?
	ld hl,00000h		;836c
	call nc,0782ch		;836f   ; b0B sale_despacio: Fuera de la pista
	ld (0c807h),hl		;8372   ; 0xC807 J1: velocidad (BCD, bajo)
j1_repostar:		; ¿En el area de servicio?
	call 078cdh		;8375   ; b0B mira_boxes: ¿Ha entrado en el area de servicio? Si va por la izquierda del todo, e
	jr z,j1_mando		;8378   ; j1_mando: Sin carroceria no se corre mas
	call boxes		;837a   ; boxes: Segun el paso
	ld a,(0c83dh)		;837d   ; 0xC83D J1: lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 007h		;8380
	jr c,j1_frena		;8382   ; j1_frena: Dentro no se va mas deprisa que al entrar
	cp 00ch		;8384
	jr nc,j1_frena		;8386   ; j1_frena: Dentro no se va mas deprisa que al entrar
	call boxes		;8388   ; boxes: Segun el paso
	ld a,(0c820h)		;838b   ; 0xC820 J1: gasolina
	ld hl,00798h		;838e   ; VRAM 0x0798
	call gasolina		;8391   ; gasolina: La barra
j1_frena:		; Dentro no se va mas deprisa que al entrar
	ld de,(0d000h)		;8394   ; 0xD000 velocidad del que toca
	ld hl,(0c807h)		;8398   ; 0xC807 J1: velocidad (BCD, bajo)
	or a			;839b   ; sin acarreo
	sbc hl,de		;839c
	jr c,j1_choques		;839e   ; j1_choques: Los puntos de la pantalla donde se mira si toca
	ld (0c807h),de		;83a0   ; 0xC807 J1: velocidad (BCD, bajo)
	jr j1_choques		;83a4   ; j1_choques: Los puntos de la pantalla donde se mira si toca
j1_mando:		; Sin carroceria no se corre mas
	ld a,(0c828h)		;83a6   ; 0xC828 J1: carroceria
	or a			;83a9
	jr nz,j1_mando2		;83aa   ; j1_mando2: Lee el mando
	inc a			;83ac
	ld (0c851h),a		;83ad   ; 0xC851 J1: fuera de carrera
	xor a			;83b0
	jr j1_mando3		;83b1   ; j1_mando3: Lo guarda
j1_mando2:		; Lee el mando
	call mando_carrera		;83b3   ; mando_carrera: El mando del jugador 1
j1_mando3:		; Lo guarda
	ld (0c843h),a		;83b6   ; 0xC843 J1: mando
j1_choques:		; Los puntos de la pantalla donde se mira si toca
	ld hl,01a19h		;83b9
	ld (0d01dh),hl		;83bc   ; 0xD01D casilla a su izquierda
	inc hl			;83bf
	ld (0d01fh),hl		;83c0   ; 0xD01F casilla a su derecha
	ld a,(0c846h)		;83c3   ; 0xC846 J1: trafico que toca
	ld (0d022h),a		;83c6   ; 0xD022 trafico que toca
	call 077a0h		;83c9   ; b0B roza: Mira en la VRAM que hay a los lados del coche
	ld a,(0c828h)		;83cc   ; 0xC828 J1: carroceria
	ld hl,007dbh		;83cf
	exx			;83d2   ; cambia de registros
	ld hl,00e18h		;83d3   ; la carroceria, en el panel
	call carroceria		;83d6   ; carroceria: La barra de la carroceria
	call desgaste1		;83d9   ; desgaste1: Las tres luces E, T y B del jugador 1
	ld hl,0c811h		;83dc   ; 0xC811 J1: X en la pista
	call volante		;83df   ; volante
	ld a,(0c843h)		;83e2   ; 0xC843 J1: mando
	bit 4,a		;83e5   ; ¿acelera?
	jr z,j1_no_acelera		;83e7   ; j1_no_acelera: Suelta
	ld hl,0c820h		;83e9   ; 0xC820 J1: gasolina
	call gasta		;83ec   ; gasta: Gasta gasolina segun la velocidad
	jr z,j1_sin_gas		;83ef   ; j1_sin_gas: Sin gasolina y parado
	ld a,(0c820h)		;83f1   ; 0xC820 J1: gasolina
	ld hl,00798h		;83f4   ; VRAM 0x0798
	call gasolina		;83f7   ; gasolina: La barra
	ld hl,0c807h		;83fa   ; 0xC807 J1: velocidad (BCD, bajo)
	call acelera		;83fd   ; acelera: Suma la aceleracion
	jr j1_nitro		;8400   ; j1_nitro: Freno, y nitro con arriba si queda
j1_sin_gas:		; Sin gasolina y parado: fuera
	ld hl,(0c807h)		;8402   ; 0xC807 J1: velocidad (BCD, bajo)
	ld a,h			;8405   ; ¿HL = 0?
	or l			;8406
	jr nz,j1_afloja		;8407   ; j1_afloja: Baja 1 km/h
	inc a			;8409
	ld (0c851h),a		;840a   ; 0xC851 J1: fuera de carrera
j1_no_acelera:		; Suelta
	ld hl,(0c807h)		;840d   ; 0xC807 J1: velocidad (BCD, bajo)
j1_afloja:		; Baja 1 km/h
	ld b,001h		;8410
	call resta_bcd		;8412   ; resta_bcd: HL menos B, en BCD y sin bajar de 0
	ld (0c807h),hl		;8415   ; 0xC807 J1: velocidad (BCD, bajo)
j1_nitro:		; Freno, y nitro con arriba si queda
	ld hl,(0c807h)		;8418   ; 0xC807 J1: velocidad (BCD, bajo)
	ld a,(0c843h)		;841b   ; 0xC843 J1: mando
	ld de,0c85dh		;841e   ; 0xC85D J1: frenos rotos
	call 07a53h		;8421   ; b0B freno: Con el freno apretado
	ld (0c807h),hl		;8424   ; 0xC807 J1: velocidad (BCD, bajo)
	ld a,(0c824h)		;8427   ; 0xC824 J1: nitro en marcha
	or a			;842a
	jr nz,j1_con_nitro		;842b   ; j1_con_nitro: Con el nitro puesto
	ld a,(0c843h)		;842d   ; 0xC843 J1: mando
	bit 1,a		;8430   ; arriba: nitro
	jr z,j1_motor		;8432   ; j1_motor: El tono del motor es la velocidad
	ld a,(0c823h)		;8434   ; 0xC823 J1: nitros
	or a			;8437
	jr z,j1_motor		;8438   ; j1_motor: El tono del motor es la velocidad
	dec a			;843a   ; uno menos
	ld (0c823h),a		;843b   ; 0xC823 J1: nitros
	call gasta_motor		;843e   ; y gasta motor
j1_con_nitro:		; Con el nitro puesto: su velocidad y el tono del motor
	ld hl,0c824h		;8441   ; 0xC824 J1: nitro en marcha
	call nitro_sigue		;8444   ; nitro_sigue: El nitro
	ld hl,(0c807h)		;8447   ; 0xC807 J1: velocidad (BCD, bajo)
	ex af,af'			;844a   ; guarda A
	xor a			;844b
	call 0a00ch		;844c   ; b03 s_motor: El ruido del motor
	ex af,af'			;844f   ; guarda A
	ld de,0188fh		;8450
	ld b,0e6h		;8453
	call velocimetro_a		;8455   ; velocimetro_a: Igual, sumando la del nitro
	jr j1_avanza		;8458   ; j1_avanza: Avanza y pinta su ventana
j1_motor:		; El tono del motor es la velocidad
	ld hl,(0c807h)		;845a   ; 0xC807 J1: velocidad (BCD, bajo)
	xor a			;845d
	call 0a00ch		;845e   ; b03 s_motor: El ruido del motor
	ld de,0188fh		;8461
	ld b,0e6h		;8464
	call velocimetro		;8466   ; velocimetro: La velocidad de HL, tres cifras
j1_avanza:		; Avanza y pinta su ventana
	ld de,0c829h		;8469   ; 0xC829 J1: posicion, fraccion
	call avanza		;846c   ; avanza: Avanza el coche lo que le toca por su velocidad, en dos mitades para n
	ld a,088h		;846f
	ld (0d027h),a		;8471   ; 0xD027 sprites: X base
	call 07e1fh		;8474   ; b0B charco: Busca en la ventana un tramo con un charco en medio, y mira si se pisa
	ld a,(0c83dh)		;8477   ; 0xC83D J1: lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 00dh		;847a   ; ¿fin de linea?
	jp nc,j1_pinta		;847c   ; j1_pinta: La ventana de la derecha
	cp 006h		;847f   ; ¿seis?
	jp c,j1_pinta		;8481   ; j1_pinta: La ventana de la derecha
	ld hl,01834h		;8484
	ld a,014h		;8487
	ld (0d0a3h),a		;8489   ; 0xD0A3 boxes: casilla
	call boxes_fondo		;848c   ; boxes_fondo: Mientras repara, tapa la ventana
	xor a			;848f
	ld de,00008h		;8490
	call boxes_rotulo		;8493   ; boxes_rotulo: Un rotulo de lado a lado
	ld a,001h		;8496
	ld de,00808h		;8498
	call boxes_rotulo		;849b   ; boxes_rotulo: Un rotulo de lado a lado
	ld c,0ffh		;849e
	call boxes_lista		;84a0   ; boxes_lista: Los seis trabajos, y una marca en el que se hace
	call espera_corta		;84a3   ; espera_corta: Cuatro
	jr j2		;84a6   ; j2: Lo que le falta al 1, y a por el de la otra ventana
j1_fuera:		; Ya ha pasado por la meta: el coche se va por arriba
	inc a			;84a8
	cp 04dh		;84a9
	jr nc,j1_fuera2		;84ab   ; j1_fuera2: Fuera de la pantalla
	ld (0c84dh),a		;84ad   ; 0xC84D J1: ha pasado la meta
	xor a			;84b0
	ld (ix+05ah),a		;84b1   ; +0x5A dibujo fijo
	call 076f1h		;84b4   ; b0B coche_recto: Rectas
	inc (ix+05ah)		;84b7   ; +0x5A dibujo fijo
	ld hl,00100h		;84ba
	ld de,0188fh		;84bd
	ld b,0e6h		;84c0
	call velocimetro		;84c2   ; velocimetro: La velocidad de HL, tres cifras
	ld a,(097a1h)		;84c5   ; 0x97A1 J1: su sprite
	sub 004h		;84c8
	jr nc,j1_fuera3		;84ca   ; j1_fuera3: Su Y
	ld a,002h		;84cc
	ld (ix+051h),a		;84ce   ; +0x51 fuera de carrera
	ld a,04dh		;84d1
	ld (0c84dh),a		;84d3   ; 0xC84D J1: ha pasado la meta
j1_fuera2:		; Fuera de la pantalla
	ld a,0c1h		;84d6
j1_fuera3:		; Su Y
	ld (097a1h),a		;84d8   ; 0x97A1 J1: su sprite
j1_pinta:		; La ventana de la derecha
	call 06e44h		;84db   ; b0B ventana1: La del jugador 1, en la columna 20
j2:		; Lo que le falta al 1, y a por el de la otra ventana: el jugador 2 o el coche marcado
	call falta		;84de   ; falta: Las filas que faltan hasta la poblacion siguiente
	ld hl,01818h		;84e1   ; VRAM 0x1818
	call 07a6dh		;84e4   ; b0B numero4: Cuatro cifras de DE en decimal
	ld ix,0c900h		;84e7   ; 0xC900 J2: piloto, 0 a 23
	ld a,003h		;84eb
	ld (0d01ah),a		;84ed   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld hl,(0c907h)		;84f0   ; 0xC907 J2: velocidad (BCD, bajo)
	ld (0d000h),hl		;84f3   ; 0xD000 velocidad del que toca
	ld hl,(0c932h)		;84f6   ; 0xC932 J2: X de las filas (bajo)
	ld (0d015h),hl		;84f9   ; 0xD015 ventana: X de las filas
	ld hl,(0c930h)		;84fc   ; 0xC930 J2: filas a la vista (bajo)
	ld (0d01bh),hl		;84ff   ; 0xD01B ventana: filas
	ld a,(0c911h)		;8502   ; 0xC911 J2: X en la pista
	ld (0d019h),a		;8505   ; 0xD019 ventana: X
	ld ix,0c900h		;8508   ; 0xC900 J2: piloto, 0 a 23
	ld hl,0c907h		;850c   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,(0c94dh)		;850f   ; 0xC94D J2: ha pasado la meta
	or a			;8512
	jp nz,j2_fuera		;8513   ; j2_fuera: Ha pasado por la meta
	ld a,(0c70bh)		;8516   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;8519
	jp z,j2_motor		;851a   ; j2_motor: El tono de su motor, por el otro canal
	call 07842h		;851d   ; b0B mira_fila: Que tipo de fila hay debajo del coche, y donde empieza
	ld de,00f88h		;8520   ; VRAM 0x0F88
	call rotulo_tramo		;8523   ; rotulo_tramo: La poblacion por la que se pasa
	ld hl,019e5h		;8526
	call 07865h		;8529   ; b0B mira_choque: Que hay justo delante
	jr z,j2_repostar		;852c   ; j2_repostar: ¿En el area de servicio?
	ld hl,00000h		;852e
	call nc,0782ch		;8531   ; b0B sale_despacio: Fuera de la pista
	ld (0c907h),hl		;8534   ; 0xC907 J2: velocidad (BCD, bajo)
j2_repostar:		; ¿En el area de servicio?
	call 078cdh		;8537   ; b0B mira_boxes: ¿Ha entrado en el area de servicio? Si va por la izquierda del todo, e
	jr z,j2_mando		;853a   ; j2_mando: Si no hay jugador 2, lo lleva el ordenador
	call boxes		;853c   ; boxes: Segun el paso
	ld a,(0c93dh)		;853f   ; 0xC93D J2: lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 007h		;8542
	jr c,j2_frena		;8544   ; j2_frena: No mas deprisa que al entrar
	cp 00ch		;8546
	jr nc,j2_frena		;8548   ; j2_frena: No mas deprisa que al entrar
	call boxes		;854a   ; boxes: Segun el paso
	ld a,(0c920h)		;854d   ; 0xC920 J2: gasolina
	ld hl,01698h		;8550   ; VRAM 0x1698
	call gasolina		;8553   ; gasolina: La barra
j2_frena:		; No mas deprisa que al entrar
	ld de,(0d000h)		;8556   ; 0xD000 velocidad del que toca
	ld hl,(0c907h)		;855a   ; 0xC907 J2: velocidad (BCD, bajo)
	or a			;855d   ; sin acarreo
	sbc hl,de		;855e
	jr c,j2_choques		;8560   ; j2_choques: Lo mismo que el 1
	ld (0c907h),de		;8562   ; 0xC907 J2: velocidad (BCD, bajo)
	jr j2_choques		;8566   ; j2_choques: Lo mismo que el 1
j2_mando:		; Si no hay jugador 2, lo lleva el ordenador
	ld hl,0c907h		;8568   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,(0c70bh)		;856b   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;856e
	jp nz,rival		;8570   ; rival: Uno
	ld a,(0c928h)		;8573   ; 0xC928 J2: carroceria
	or a			;8576
	jr nz,j2_mando2		;8577   ; j2_mando2: Lee su mando
	ld (0c943h),a		;8579   ; 0xC943 J2: mando
	inc a			;857c
	ld (0c951h),a		;857d   ; 0xC951 J2: fuera de carrera
	jr j2_choques		;8580   ; j2_choques: Lo mismo que el 1
j2_mando2:		; Lee su mando
	call mando_c2		;8582   ; mando_c2: Teclado o mando 2
	ld (0c943h),a		;8585   ; 0xC943 J2: mando
j2_choques:		; Lo mismo que el 1
	ld hl,01a05h		;8588
	ld (0d01dh),hl		;858b   ; 0xD01D casilla a su izquierda
	inc hl			;858e
	ld (0d01fh),hl		;858f   ; 0xD01F casilla a su derecha
	ld a,(0c946h)		;8592   ; 0xC946 J2: trafico que toca
	ld (0d022h),a		;8595   ; 0xD022 trafico que toca
	call 077a0h		;8598   ; b0B roza: Mira en la VRAM que hay a los lados del coche
	ld a,(0c928h)		;859b   ; 0xC928 J2: carroceria
	ld hl,016dbh		;859e
	exx			;85a1   ; cambia de registros
	ld hl,01718h		;85a2
	call carroceria		;85a5   ; carroceria: La barra de la carroceria
	call desgaste2		;85a8   ; desgaste2: Las del otro
	ld hl,0c911h		;85ab   ; 0xC911 J2: X en la pista
	call volante		;85ae   ; volante: Mueve el coche segun el mando
	ld a,(0c943h)		;85b1   ; 0xC943 J2: mando
	bit 4,a		;85b4   ; acelera
	jr z,j2_no_acelera		;85b6   ; j2_no_acelera: Suelta
	ld hl,0c920h		;85b8   ; 0xC920 J2: gasolina
	call gasta		;85bb   ; gasta: Gasta gasolina segun la velocidad
	jr z,j2_sin_gas		;85be   ; j2_sin_gas: Sin gasolina y parado
	ld a,(0c920h)		;85c0   ; 0xC920 J2: gasolina
	ld hl,01698h		;85c3   ; VRAM 0x1698
	call gasolina		;85c6   ; gasolina: La barra
	ld hl,0c907h		;85c9   ; 0xC907 J2: velocidad (BCD, bajo)
	call acelera		;85cc   ; acelera: Suma la aceleracion
	jr j2_nitro		;85cf   ; j2_nitro: Freno y nitro
j2_sin_gas:		; Sin gasolina y parado
	ld hl,(0c907h)		;85d1   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,h			;85d4   ; ¿HL = 0?
	or l			;85d5
	jr nz,j2_afloja		;85d6   ; j2_afloja: Baja 1 km/h
	inc a			;85d8
	ld (0c951h),a		;85d9   ; 0xC951 J2: fuera de carrera
j2_no_acelera:		; Suelta
	ld hl,(0c907h)		;85dc   ; 0xC907 J2: velocidad (BCD, bajo)
j2_afloja:		; Baja 1 km/h
	ld b,001h		;85df
	call resta_bcd		;85e1   ; resta_bcd: HL menos B, en BCD y sin bajar de 0
	ld (0c907h),hl		;85e4   ; 0xC907 J2: velocidad (BCD, bajo)
j2_nitro:		; Freno y nitro
	ld hl,(0c907h)		;85e7   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,(0c943h)		;85ea   ; 0xC943 J2: mando
	ld de,0c95dh		;85ed   ; 0xC95D J2: frenos rotos
	call 07a53h		;85f0   ; b0B freno: Con el freno apretado
	ld (0c907h),hl		;85f3   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,(0c924h)		;85f6   ; 0xC924 J2: nitro en marcha
	or a			;85f9
	jr nz,j2_con_nitro		;85fa   ; j2_con_nitro: Con nitro
	ld a,(0c943h)		;85fc   ; 0xC943 J2: mando
	bit 1,a		;85ff   ; arriba: nitro
	jr z,j2_motor		;8601   ; j2_motor: El tono de su motor, por el otro canal
	ld a,(0c923h)		;8603   ; 0xC923 J2: nitros
	or a			;8606
	jr z,j2_motor		;8607   ; j2_motor: El tono de su motor, por el otro canal
	dec a			;8609
	ld (0c923h),a		;860a   ; 0xC923 J2: nitros
	call gasta_motor		;860d   ; gasta_motor: El motor, si no esta ya mejorado del todo
j2_con_nitro:		; Con nitro
	ld hl,0c924h		;8610   ; 0xC924 J2: nitro en marcha
	call nitro_sigue		;8613   ; nitro_sigue: El nitro
	ld hl,(0c907h)		;8616   ; 0xC907 J2: velocidad (BCD, bajo)
	ex af,af'			;8619   ; guarda A
	ld a,(0c70bh)		;861a   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;861d
	jr z,j2_avanza		;861e   ; j2_avanza: Avanza y pinta
	ld a,001h		;8620
	call 0a00ch		;8622   ; b03 s_motor: El ruido del motor
	ex af,af'			;8625   ; guarda A
	ld de,01a0fh		;8626
	ld b,0c6h		;8629
	call velocimetro_a		;862b   ; velocimetro_a: Igual, sumando la del nitro
	jr j2_avanza		;862e   ; j2_avanza: Avanza y pinta
j2_motor:		; El tono de su motor, por el otro canal
	ld hl,(0c907h)		;8630   ; 0xC907 J2: velocidad (BCD, bajo)
	ld a,(0c70bh)		;8633   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;8636
	jr z,j2_avanza		;8637   ; j2_avanza: Avanza y pinta
	ld a,001h		;8639
	call 0a00ch		;863b   ; b03 s_motor: El ruido del motor
	ld de,01a0fh		;863e
	ld b,0c6h		;8641
	call velocimetro		;8643   ; velocimetro: La velocidad de HL, tres cifras
j2_avanza:		; Avanza y pinta
	ld de,0c929h		;8646   ; 0xC929 J2: posicion, fraccion
	call avanza		;8649   ; avanza: Avanza el coche lo que le toca por su velocidad, en dos mitades para n
	ld a,0e8h		;864c
	ld (0d027h),a		;864e   ; 0xD027 sprites: X base
	call 07e1fh		;8651   ; b0B charco: Busca en la ventana un tramo con un charco en medio, y mira si se pisa
	ld a,(0c93dh)		;8654   ; 0xC93D J2: lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	cp 00dh		;8657   ; ¿fin de linea?
	jp nc,j2_pinta		;8659   ; j2_pinta: La ventana de la izquierda
	cp 006h		;865c   ; ¿seis?
	jp c,j2_pinta		;865e   ; j2_pinta: La ventana de la izquierda
	ld hl,01820h		;8661
	call boxes_fondo		;8664   ; boxes_fondo: Mientras repara, tapa la ventana
	xor a			;8667
	ld (0d0a3h),a		;8668   ; 0xD0A3 boxes: casilla
	ld de,00308h		;866b
	call boxes_rotulo		;866e   ; boxes_rotulo: Un rotulo de lado a lado
	ld a,001h		;8671
	ld de,00b08h		;8673
	call boxes_rotulo		;8676   ; boxes_rotulo: Un rotulo de lado a lado
	ld c,05fh		;8679
	call boxes_lista		;867b   ; boxes_lista: Los seis trabajos, y una marca en el que se hace
	call espera_corta		;867e   ; espera_corta: Cuatro
	jr j2_falta		;8681   ; j2_falta: Lo que le falta
j2_fuera:		; Ha pasado por la meta
	inc a			;8683
	cp 04dh		;8684
	jr nc,j2_fuera2		;8686   ; j2_fuera2: Fuera
	ld (0c94dh),a		;8688   ; 0xC94D J2: ha pasado la meta
	xor a			;868b
	ld (ix+05ah),a		;868c   ; +0x5A dibujo fijo
	call 076f1h		;868f   ; b0B coche_recto: Rectas
	inc (ix+05ah)		;8692   ; +0x5A dibujo fijo
	ld hl,00100h		;8695
	ld de,01a0fh		;8698
	ld b,0c6h		;869b
	call velocimetro		;869d   ; velocimetro: La velocidad de HL, tres cifras
	ld a,(097a5h)		;86a0   ; 0x97A5 J2: su sprite
	sub 004h		;86a3
	jr nc,j2_fuera3		;86a5   ; j2_fuera3: Su Y
	ld a,002h		;86a7
	ld (ix+051h),a		;86a9   ; +0x51 fuera de carrera
	ld a,04dh		;86ac
	ld (0c94dh),a		;86ae   ; 0xC94D J2: ha pasado la meta
j2_fuera2:		; Fuera
	ld a,0c1h		;86b1
j2_fuera3:		; Su Y
	ld (097a5h),a		;86b3   ; 0x97A5 J2: su sprite
j2_pinta:		; La ventana de la izquierda
	call 06e8fh		;86b6   ; b0B ventana2: La del otro, en la columna 0
j2_falta:		; Lo que le falta
	call falta		;86b9   ; falta: Las filas que faltan hasta la poblacion siguiente
	ld hl,01804h		;86bc   ; VRAM 0x1804
	call 07a6dh		;86bf   ; b0B numero4: Cuatro cifras de DE en decimal
	ld ix,0ca00h		;86c2
	ld hl,0ca07h		;86c6

; ----------------------------------------------------------------------
; ===== LOS RIVALES =====
; ----------------------------------------------------------------------
rival:		; Uno: decide, acelera, avanza y se aparta
	push hl			;86c9
	ld l,04dh		;86ca
	ld a,(hl)			;86cc
	or a			;86cd
	jr z,rival_piensa		;86ce   ; rival_piensa: Que haria
	inc a			;86d0
	cp l			;86d1
	jp nc,rival_panel		;86d2   ; rival_panel: Si es el marcado, su panel y su ventana
	ld (hl),a			;86d5
	xor a			;86d6
	ld (ix+007h),a		;86d7   ; +0x07 velocidad (BCD, bajo)
	inc a			;86da
	ld (ix+008h),a		;86db   ; +0x08 velocidad (BCD, alto)
rival_piensa:		; Que haria (8E63)
	pop hl			;86de
	push hl			;86df
	call 07842h		;86e0   ; b0B mira_fila: Que tipo de fila hay debajo del coche, y donde empieza
	ld l,007h		;86e3
	call piensa		;86e5   ; piensa: Acelera si no ha llegado al tope de lo que falta por alcanzar
	ld (ix+043h),a		;86e8   ; +0x43 mando
	pop hl			;86eb
	push hl			;86ec
	push de			;86ed
	and 010h		;86ee
	jr nz,rival_acelera		;86f0   ; rival_acelera: Acelera con las mismas cuentas que el jugador
rival_afloja:		; No acelera
	ex de,hl			;86f2   ; cambia DE y HL
	ld b,001h		;86f3
	call frena_b		;86f5   ; frena_b: B km/h menos
	ex de,hl			;86f8   ; cambia DE y HL
	ld (hl),e			;86f9
	inc l			;86fa
	ld (hl),d			;86fb
	ex de,hl			;86fc   ; cambia DE y HL
	jr rival_frena		;86fd   ; rival_frena: Freno
rival_acelera:		; Acelera con las mismas cuentas que el jugador
	ld b,l			;86ff
	ld l,020h		;8700
	call gasta		;8702   ; gasta: Gasta gasolina segun la velocidad
	ld l,b			;8705
	jr z,rival_afloja		;8706   ; rival_afloja: No acelera
	ld l,007h		;8708
	call acelera		;870a   ; acelera: Suma la aceleracion
	ld d,h			;870d
	ld l,c			;870e
	ld h,b			;870f
rival_frena:		; Freno
	ld a,(ix+043h)		;8710   ; +0x43 mando
	and 020h		;8713
	call nz,frena		;8715   ; frena: 50 km/h menos
	ld e,029h		;8718
	call avanza		;871a   ; avanza: Avanza el coche lo que le toca por su velocidad, en dos mitades para n
	pop de			;871d
	call 076f1h		;871e   ; b0B coche_recto: Rectas
	ld a,(ix+043h)		;8721   ; +0x43 mando
	rra			;8724   ; de bit en bit
	jr c,rival_izq		;8725   ; rival_izq: A la izquierda
	rra			;8727   ; de bit en bit
	rra			;8728   ; a la derecha
	jr nc,rival_panel		;8729   ; rival_panel: Si es el marcado, su panel y su ventana
	ld a,(ix+011h)		;872b   ; +0x11 X en la pista
	add a,008h		;872e
	ld (ix+011h),a		;8730   ; +0x11 X en la pista
	ld a,(ix+00dh)		;8733   ; +0x0D angulo: 0x28, recto
	inc a			;8736
	cp 02ah		;8737
	jr nc,rival_der		;8739   ; rival_der: Tope del volante
	ld (ix+00dh),a		;873b   ; +0x0D angulo: 0x28, recto
	jr rival_panel		;873e   ; rival_panel: Si es el marcado, su panel y su ventana
rival_der:		; Tope del volante
	call 076e5h		;8740   ; b0B coche_der: Ruedas a la derecha
	call frena_5		;8743   ; frena_5: 5 menos
	jr rival_panel		;8746   ; rival_panel: Si es el marcado, su panel y su ventana
rival_izq:		; A la izquierda
	ld a,(ix+011h)		;8748   ; +0x11 X en la pista
	sub 008h		;874b
	ld (ix+011h),a		;874d   ; +0x11 X en la pista
	ld a,(ix+00dh)		;8750   ; +0x0D angulo: 0x28, recto
	dec a			;8753
	cp 027h		;8754
	jr c,rival_izq2		;8756   ; rival_izq2: Tope del volante
	ld (ix+00dh),a		;8758   ; +0x0D angulo: 0x28, recto
	jr rival_panel		;875b   ; rival_panel: Si es el marcado, su panel y su ventana
rival_izq2:		; Tope del volante
	call 076fdh		;875d   ; b0B coche_izq: A la izquierda
	call frena_5		;8760   ; frena_5: 5 menos
rival_panel:		; Si es el marcado, su panel y su ventana
	ld a,(0c70bh)		;8763   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;8766
	jr z,rival_sigue		;8768   ; rival_sigue: El siguiente
	push ix		;876a   ; HL, la ficha
	pop hl			;876c
	ld a,0c9h		;876d
	cp h			;876f
	jr nz,rival_sigue		;8770   ; rival_sigue: El siguiente
	ld de,00f88h		;8772   ; VRAM 0x0F88
	call rotulo_tramo		;8775   ; rotulo_tramo: La poblacion por la que se pasa
	ld a,(0c920h)		;8778   ; 0xC920 J2: gasolina
	ld hl,01698h		;877b   ; VRAM 0x1698
	call gasolina		;877e   ; gasolina: La barra
	ld a,(0c928h)		;8781   ; 0xC928 J2: carroceria
	ld hl,016dbh		;8784
	exx			;8787   ; cambia de registros
	ld hl,01718h		;8788
	call carroceria		;878b   ; carroceria: La barra de la carroceria
	call desgaste2		;878e   ; desgaste2: Las del otro
	ld hl,(0c907h)		;8791   ; 0xC907 J2: velocidad (BCD, bajo)
	ld de,01a0fh		;8794
	ld b,0c6h		;8797
	call velocimetro		;8799   ; velocimetro: La velocidad de HL, tres cifras
	call 06e8fh		;879c   ; b0B ventana2: La del otro, en la columna 0
	call falta		;879f   ; falta: Las filas que faltan hasta la poblacion siguiente
	ld hl,01804h		;87a2   ; VRAM 0x1804
	call 07a6dh		;87a5   ; b0B numero4: Cuatro cifras de DE en decimal
rival_sigue:		; El siguiente
	ld de,00100h		;87a8   ; la ficha siguiente
	add ix,de		;87ab
	pop hl			;87ad
	inc h			;87ae
	ld a,h			;87af
	cp 0d0h		;87b0
	jp nz,rival		;87b2   ; rival: Uno
	ld a,(0c823h)		;87b5   ; 0xC823 J1: nitros
	ld hl,00ed8h		;87b8
	call barra_panel		;87bb   ; el nitro que queda
	ld a,(0c923h)		;87be   ; 0xC923 J2: nitros
	ld hl,017d8h		;87c1
	call barra_panel		;87c4   ; barra_panel: Una barra de cuatro casillas
	ld a,(0c70bh)		;87c7   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;87ca
	jr z,cuadro_final		;87cb   ; cuadro_final: Quien acaba de llegar, sprites y cambio de pagina
	ld hl,01816h		;87cd
	ld bc,(0c82ah)		;87d0   ; 0xC82A J1: posicion (bajo)
	ld a,(0c84dh)		;87d4   ; 0xC84D J1: ha pasado la meta
	or a			;87d7
	call z,puesto		;87d8   ; puesto: En que puesto va
	ld hl,01802h		;87db
	ld bc,(0c92ah)		;87de   ; 0xC92A J2: posicion (bajo)
	ld a,(0c94dh)		;87e2   ; 0xC94D J2: ha pasado la meta
	or a			;87e5
	call z,puesto		;87e6   ; puesto: En que puesto va
cuadro_final:		; Quien acaba de llegar, sprites y cambio de pagina
	call llegadas		;87e9   ; llegadas: Los que acaban de llegar en este cuadro, puestos en orden
	call 07b0dh		;87ec   ; b0B sprites: Prepara la lista de los que se ven en las dos ventanas y la sube
	call 0d168h		;87ef   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	ld hl,(0d00ah)		;87f2   ; 0xD00A cuenta de cuadros
	inc hl			;87f5
	ld (0d00ah),hl		;87f6   ; 0xD00A cuenta de cuadros
	ld a,l			;87f9   ; ¿HL = 0?
	or h			;87fa
	jp z,0d4a4h		;87fb   ; si la cuenta se acaba, fuera
	add hl,hl			;87fe   ; x2
	add hl,hl			;87ff   ; x2
	ld (0d008h),hl		;8800   ; 0xD008 por donde va el trafico
	ld a,(0c70bh)		;8803   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 003h		;8806
	jr nz,cuadro_sigue		;8808   ; cuadro_sigue: Hasta que acabe quien juega
	ld de,00c00h		;880a
	or a			;880d   ; sin acarreo
	sbc hl,de		;880e
	jp nc,0d4a4h		;8810   ; b48 limpia: Una pausa y calla
	call mando_c1		;8813   ; mando_c1: Teclado o mando 1
	or a			;8816
	jp nz,0d4a4h		;8817   ; b48 limpia: Una pausa y calla
cuadro_sigue:		; Hasta que acabe quien juega
	ld hl,0c851h		;881a   ; 0xC851 J1: fuera de carrera
	ld a,(hl)			;881d
	or a			;881e
	jp z,cuadro		;881f   ; cuadro: Todo lo de un cuadro
	ld a,(0c70bh)		;8822   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;8825
	jp nz,0d4a4h		;8827   ; b48 limpia: Una pausa y calla
	inc h			;882a
	ld a,(hl)			;882b
	or a			;882c
	jp nz,0d4a4h		;882d   ; b48 limpia: Una pausa y calla
	jp cuadro		;8830   ; cuadro: Todo lo de un cuadro

; ----------------------------------------------------------------------
; ===== INTERRUPCION =====
; ----------------------------------------------------------------------
int_carrera:		; H.KEYI entera: la musica, y cambia de pagina. Cuando hay mas de 32 sprites, alterna las dos mitades cada cuadro
	in a,(099h)		;8833   ; estado del VDP
	ld b,a			;8835
	and 080h		;8836   ; el bit 7
	jr z,int_carrera_sale		;8838   ; int_carrera_sale: Recupera todos los registros y vuelve
	call 0fd9fh		;883a   ; H.TIMI: la musica
	xor a			;883d
	ld (0d00eh),a		;883e   ; 0xD00E 1: esperando el cambio de pagina
	ld b,004h		;8841
	ld c,099h		;8843   ; registros del VDP
	ld a,(0d00fh)		;8845   ; 0xD00F 1: mas de 16 sprites
	ld h,a			;8848
	or a			;8849
	jr z,int_pagina		;884a   ; int_pagina: Escribe R#2 y R#5
	ld a,(0d00ch)		;884c   ; 0xD00C 0 o 2: que mitad de los sprites
	ld h,a			;884f
	xor 002h		;8850
	ld (0d00ch),a		;8852   ; 0xD00C 0 o 2: que mitad de los sprites
int_pagina:		; Escribe R#2 y R#5
	ld a,(0d00dh)		;8855   ; 0xD00D pagina que se ve
	or h			;8858
	add a,a			;8859   ; x2
	add a,a			;885a   ; x4
	ld hl,08875h		;885b
	add a,l			;885e   ; HL + A
	ld l,a			;885f
	jr nc,int_pagina2		;8860   ; int_pagina2: De una vez
	inc h			;8862
int_pagina2:		; De una vez
	otir		;8863
int_carrera_sale:		; Recupera todos los registros y vuelve: la BIOS no hace nada mas
	pop ix		;8865
	pop iy		;8867
	pop af			;8869
	pop bc			;886a
	pop de			;886b
	pop hl			;886c
	ex af,af'			;886d   ; guarda A
	exx			;886e   ; cambia de registros
	pop af			;886f
	pop bc			;8870
	pop de			;8871
	pop hl			;8872
	ei			;8873
	ret			;8874

; ----------------------------------------------------------------------
; DATOS int_regs: R#5 y R#11 de cada caso
;   0x8875..0x8885  (16 bytes)
DATA_int_regs:
	defb 04fh,085h,001h,08bh	; 8875
	defb 0cfh,085h,001h,08bh	; 8879
	defb 05fh,085h,001h,08bh	; 887d
	defb 0dfh,085h,001h,08bh	; 8881

; ======================================================================
; CODIGO 0x8885..0x89fd  (376 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LEER EL CIRCUITO =====
; ----------------------------------------------------------------------
tramo_lee:		; El tramo siguiente del circuito: codigo y decorado, X, y cuantas veces
	ld a,(ix+052h)		;8885   ; +0x52 tramo
	ld (ix+055h),a		;8888   ; +0x55 tramo de antes
	ex de,hl			;888b   ; cambia DE y HL
	call 0d2ach		;888c   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ex de,hl			;888f   ; cambia DE y HL
	in a,(098h)		;8890   ; de la VRAM
	ld c,a			;8892
	and 03fh		;8893
	cp 007h		;8895
	jr nz,tramo_lee2		;8897   ; tramo_lee2: El tramo 0x17 es el limite entre poblaciones
	ex af,af'			;8899   ; guarda A
	ld a,c			;889a   ; los dos bits de arriba, el decorado
	rlca			;889b   ; los bits de arriba
	rlca			;889c
	and 003h		;889d   ; 0 a 3
	ld (ix+03bh),a		;889f   ; +0x3B paisaje
	ex af,af'			;88a2   ; guarda A
tramo_lee2:		; El tramo 0x17 es el limite entre poblaciones
	cp 017h		;88a3
	jr nz,tramo_lee3		;88a5   ; tramo_lee3: Sus filas
	inc (ix+03ch)		;88a7   ; +0x3C poblacion
tramo_lee3:		; Sus filas
	ld (ix+052h),a		;88aa   ; +0x52 tramo
	inc de			;88ad
	ld hl,06ce0h		;88ae
	add a,a			;88b1   ; x2
	add a,l			;88b2   ; HL + A
	ld l,a			;88b3
	jr nc,tramo_lee4		;88b4   ; tramo_lee4: Cuantas filas tiene
	inc h			;88b6
tramo_lee4:		; Cuantas filas tiene
	ld a,(hl)			;88b7   ; HL, de la tabla
	inc hl			;88b8
	ld h,(hl)			;88b9
	ld l,a			;88ba
	ld b,(hl)			;88bb
	ld c,b			;88bc
	inc hl			;88bd
	inc de			;88be
	in a,(098h)		;88bf   ; de la VRAM
	ex af,af'			;88c1   ; guarda A
	ld a,(ix+02ch)		;88c2   ; +0x2C tramo: repeticiones
	dec a			;88c5
	jr nz,tramo_lee5		;88c6   ; tramo_lee5: Vuelve
	inc de			;88c8
	in a,(098h)		;88c9   ; de la VRAM
	ld (ix+02dh),e		;88cb   ; +0x2D tramo: puntero (bajo)
	ld (ix+02eh),d		;88ce   ; +0x2E tramo: puntero (alto)
tramo_lee5:		; Vuelve
	ei			;88d1
	ld (ix+02ch),a		;88d2   ; +0x2C tramo: repeticiones
	ex af,af'			;88d5   ; guarda A
	ret			;88d6
llegadas:		; Los que acaban de llegar en este cuadro, puestos en orden
	ld a,(0d02ah)		;88d7   ; 0xD02A cuantos llegan en este cuadro
	or a			;88da
	ret z			;88db   ; nada que hacer
	call llegadas_borra		;88dc   ; llegadas_borra: Vacia la lista
	ld hl,0c826h		;88df   ; 0xC826 J1: 0, recien llegado
	call llegadas_busca		;88e2   ; llegadas_busca: Apunta piloto y posicion de los que tienen a 0 el byte que se mira
	call llegadas_ordena		;88e5   ; llegadas_ordena: Los ordena de mayor a menor, por parejas
	ld a,(0d029h)		;88e8   ; 0xD029 cuantos han llegado
	ld c,a			;88eb
	add a,b			;88ec
	ld (0d029h),a		;88ed   ; 0xD029 cuantos han llegado
	ld a,c			;88f0
	call llegadas_pon		;88f1   ; llegadas_pon: Y a la clasificacion, desde el puesto A
	xor a			;88f4
	ld (0d02ah),a		;88f5   ; 0xD02A cuantos llegan en este cuadro
	ret			;88f8
avanza:		; Avanza el coche lo que le toca por su velocidad, en dos mitades para no saltarse una fila
	push de			;88f9
	push hl			;88fa
	call avanza_mitad		;88fb   ; avanza_mitad: Velocidad por dos, mas la fraccion
	call nz,fila_nueva		;88fe   ; fila_nueva: Entra una fila mas por arriba
	ld (ix+02ah),l		;8901   ; +0x2A posicion (bajo)
	ld (ix+02bh),h		;8904   ; +0x2B posicion (alto)
	pop hl			;8907
	pop de			;8908
	call avanza_mitad		;8909   ; avanza_mitad: Velocidad por dos, mas la fraccion
	call nz,fila_nueva		;890c   ; fila_nueva: Entra una fila mas por arriba
	ld (ix+02ah),l		;890f   ; +0x2A posicion (bajo)
	ld (ix+02bh),h		;8912   ; +0x2B posicion (alto)
	ld a,l			;8915
	and 007h		;8916   ; 0 a 7
	ld (0d017h),a		;8918   ; 0xD017 ventana: puntos sueltos
	ld a,(ix+04dh)		;891b   ; +0x4D ha pasado la meta
	or a			;891e
	ret nz			;891f   ; ¿ha pasado el final?
	ld a,(0d002h)		;8920   ; 0xD002 carrera, 0 a 15
	call circuito_de		;8923   ; circuito_de: Que circuito es la carrera A
	inc a			;8926
	call distancias		;8927   ; distancias: HL, las del circuito A
	dec hl			;892a
	dec hl			;892b
	ld a,(hl)			;892c   ; HL, de la tabla
	inc hl			;892d
	ld h,(hl)			;892e
	ld l,a			;892f
	or a			;8930   ; sin acarreo
	sbc hl,de		;8931
	ret nc			;8933
	ld a,(ix+026h)		;8934   ; +0x26 0, recien llegado
	cp 026h		;8937
	ret z			;8939
	xor a			;893a
	ld (ix+026h),a		;893b   ; +0x26 0, recien llegado
	inc a			;893e
	ld (ix+04dh),a		;893f   ; ya ha llegado
	ld a,(0d02ah)		;8942   ; 0xD02A cuantos llegan en este cuadro
	inc a			;8945
	ld (0d02ah),a		;8946   ; 0xD02A cuantos llegan en este cuadro
	ret			;8949
avanza_mitad:		; Velocidad por dos, mas la fraccion
	ld a,(de)			;894a
	ld b,a			;894b
	ld a,l			;894c
	add a,a			;894d   ; x2
	daa			;894e   ; en BCD
	rl h		;894f
	add a,b			;8951
	daa			;8952   ; en BCD
	jr nc,avanza_volante		;8953   ; avanza_volante: Torcido se avanza menos
	inc h			;8955
avanza_volante:		; Torcido se avanza menos
	ld (de),a			;8956
	inc de			;8957
	ex de,hl			;8958   ; cambia DE y HL
	ld a,(ix+00dh)		;8959   ; +0x0D angulo: 0x28, recto
	sub 028h		;895c
	jr nc,avanza_volante2		;895e   ; avanza_volante2: Hasta dos puntos menos
	neg		;8960   ; cambia el signo
avanza_volante2:		; Hasta dos puntos menos
	rrca			;8962   ; entre 8
	rrca			;8963
	rrca			;8964
	rrca			;8965
	and 007h		;8966   ; 0 a 7
	ld c,a			;8968
	ld a,d			;8969
	sub c			;896a
	jr nc,avanza_suma		;896b   ; avanza_suma: A la posicion
	xor a			;896d
avanza_suma:		; A la posicion
	ld c,(hl)			;896e
	inc hl			;896f
	ld b,(hl)			;8970
	add a,c			;8971
	jr nc,avanza_fila		;8972   ; avanza_fila: ¿Ha cambiado de fila?
	inc b			;8974
avanza_fila:		; ¿Ha cambiado de fila?
	ld d,a			;8975
	xor c			;8976
	and 008h		;8977
	ld l,d			;8979
	ld h,b			;897a
	ret			;897b
fila_nueva:		; Entra una fila mas por arriba
	exx			;897c   ; cambia de registros
	call gasta_neumatico		;897d   ; gasta_neumatico: Lo de cada fila
	push ix		;8980   ; HL, la ficha
	pop hl			;8982
	ld a,(ix+02fh)		;8983   ; +0x2F filas que quedan del tramo
	or a			;8986
	jr z,fila_tramo		;8987   ; fila_tramo: Hace falta otro tramo
	dec (ix+02fh)		;8989   ; +0x2F filas que quedan del tramo
	jr z,fila_ultima		;898c   ; fila_ultima: Era la ultima del tramo
	dec (ix+030h)		;898e   ; +0x30 filas a la vista (bajo)
	inc (ix+032h)		;8991   ; +0x32 X de las filas (bajo)
	exx			;8994   ; cambia de registros
	ret			;8995
fila_ultima:		; Era la ultima del tramo: junta lo que queda
	ld bc,00016h		;8996
	ld l,(ix+030h)		;8999   ; +0x30 filas a la vista (bajo)
	add hl,bc			;899c
	ld d,h			;899d
	ld e,0d4h		;899e
	inc c			;89a0
	inc c			;89a1
	inc c			;89a2
	lddr		;89a3
	ld bc,0001ah		;89a5
	ld e,08ah		;89a8
	ld l,(ix+032h)		;89aa   ; +0x32 X de las filas (bajo)
	ldir		;89ad   ; copia
	ld l,0bdh		;89af
	ld (ix+030h),l		;89b1   ; +0x30 filas a la vista (bajo)
	ld l,08bh		;89b4
	ld (ix+032h),l		;89b6   ; +0x32 X de las filas (bajo)
	exx			;89b9   ; cambia de registros
	ret			;89ba
fila_tramo:		; Hace falta otro tramo
	ld e,(ix+02dh)		;89bb   ; +0x2D tramo: puntero (bajo)
	ld d,(ix+02eh)		;89be   ; +0x2E tramo: puntero (alto)
	call tramo_lee		;89c1   ; tramo_lee: El tramo siguiente del circuito
	push ix		;89c4   ; DE, la ficha
	pop de			;89c6
	ld e,0a3h		;89c7
fila_equis:		; Todas sus filas con la misma X
	ld (de),a			;89c9
	inc de			;89ca
	djnz fila_equis		;89cb   ; fila_equis: Todas sus filas con la misma X
	ld e,08ch		;89cd
	ld (ix+032h),e		;89cf   ; +0x32 X de las filas (bajo)
	ld e,0bch		;89d2
	ld a,e			;89d4
	sub c			;89d5
	ld e,a			;89d6
	ld a,c			;89d7
	dec a			;89d8
	ld (ix+02fh),a		;89d9   ; +0x2F filas que quedan del tramo
	ldir		;89dc   ; copia
	ld a,0bch		;89de
	ld (ix+030h),a		;89e0   ; +0x30 filas a la vista (bajo)
	exx			;89e3   ; cambia de registros
	ret			;89e4

; ----------------------------------------------------------------------
; ===== CALENDARIO Y DISTANCIAS =====
; ----------------------------------------------------------------------
circuito_de:		; Que circuito es la carrera A; en TESTING y en la demostracion, el elegido
	ex af,af'			;89e5   ; guarda A
	ld a,(0c70bh)		;89e6   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;89e9
	jr z,circuito_de3		;89ea   ; circuito_de3: Tal cual
	cp 003h		;89ec
	jr z,circuito_de3		;89ee   ; circuito_de3: Tal cual
	ex af,af'			;89f0   ; guarda A
	ld hl,089fdh		;89f1
	add a,l			;89f4   ; HL + A
	ld l,a			;89f5
	jr nc,circuito_de2		;89f6   ; circuito_de2: Por el calendario
	inc h			;89f8
circuito_de2:		; Por el calendario
	ld a,(hl)			;89f9
	ret			;89fa
circuito_de3:		; Tal cual
	ex af,af'			;89fb   ; guarda A
	ret			;89fc

; ----------------------------------------------------------------------
; DATOS calendario: Las 16 carreras del Mundial: Kan-etsu, Nanago, Shikoku...
;   0x89fd..0x8a0d  (16 bytes)
DATA_calendario:
	defb 00ah,00dh,005h,001h,00ch,008h,00bh,000h,00eh,002h,003h,006h,007h,004h,009h,00fh	; 89fd  ................

; ======================================================================
; CODIGO 0x8a0d..0x8a30  (35 bytes)
; ======================================================================


distancias_de:		; Las distancias de la carrera A
	call circuito_de		;8a0d   ; circuito_de: Que circuito es la carrera A
distancias:		; HL, las del circuito A; DE, la fila donde esta el coche
	add a,a			;8a10   ; x2
	ld hl,08a30h		;8a11
	add a,l			;8a14   ; HL + A
	ld l,a			;8a15
	jr nc,distancias2		;8a16   ; distancias2: La posicion partida por ocho
	inc h			;8a18
distancias2:		; La posicion partida por ocho
	ld a,(hl)			;8a19   ; HL, de la tabla
	inc hl			;8a1a
	ld h,(hl)			;8a1b
	ld l,a			;8a1c
	ld e,(ix+02ah)		;8a1d   ; +0x2A posicion (bajo)
	ld d,(ix+02bh)		;8a20   ; +0x2B posicion (alto)
	srl d		;8a23   ; DE entre 64
	rr e		;8a25
	srl d		;8a27
	rr e		;8a29
	srl d		;8a2b
	rr e		;8a2d
	ret			;8a2f

; ----------------------------------------------------------------------
; DATOS p_distancias: Una lista por circuito, y el final
;   0x8a30..0x8a52  (34 bytes)
DATA_p_distancias:
	defw 08a52h,08a5eh,08a64h,08a70h,08a78h,08a84h,08a88h,08a8ch	; 8a30
	defw 08a98h,08aa2h,08aaeh,08ab4h,08abeh,08ac6h,08acch,08ad8h	; 8a40
	defw 08ae4h	; 8a50  -> falta

; ----------------------------------------------------------------------
; DATOS l_distancias: A cuantas filas acaba cada parte: el limite de cada
;   poblacion y, la ultima, la meta
;   0x8a52..0x8ae4  (146 bytes)
DATA_l_distancias:
	defw 00478h,009bdh,012b7h,015d2h,0194ah,01ba1h	; 8a52
	defw 00616h,00dd1h,0126dh,004bah,006d2h,008c0h	; 8a5e
	defw 00b78h,00d12h,00e48h,00526h,00cc8h,013ffh	; 8a6a
	defw 01caah,0043ch,009e6h,00e5ch,011b1h,01503h	; 8a76
	defw 018a6h,00669h,00975h,00180h,0073ah,004f1h	; 8a82
	defw 006d8h,009c1h,00c2bh,010efh,01580h,002feh	; 8a8e
	defw 00599h,0082ah,00b2fh,00d04h,0023eh,00668h	; 8a9a
	defw 007d9h,0094ah,00be3h,00cbeh,00558h,0085ah	; 8aa6
	defw 00dd2h,004e0h,00759h,00913h,00afeh,00d78h	; 8ab2
	defw 001fah,00355h,00690h,0095dh,009bfh,00feah	; 8abe
	defw 0117bh,00367h,00480h,005c9h,00703h,00a95h	; 8aca
	defw 00d1eh,0062ch,00a6ch,00fbch,01434h,018b6h	; 8ad6
	defw 01c6bh	; 8ae2

; ======================================================================
; CODIGO 0x8ae4..0x9131  (1613 bytes)
; ======================================================================


falta:		; Las filas que faltan hasta la poblacion siguiente
	ld a,(0d002h)		;8ae4   ; 0xD002 carrera, 0 a 15
	call distancias_de		;8ae7   ; distancias_de: Las distancias de la carrera A
	ld a,(ix+03ch)		;8aea   ; +0x3C poblacion
	add a,a			;8aed   ; x2
	add a,l			;8aee   ; HL + A
	ld l,a			;8aef
	jr nc,falta2		;8af0   ; falta2: Si ya la ha pasado, 0
	inc h			;8af2
falta2:		; Si ya la ha pasado, 0
	ld a,(hl)			;8af3   ; HL, de la tabla
	inc hl			;8af4
	ld h,(hl)			;8af5
	ld l,a			;8af6
	or a			;8af7   ; sin acarreo
	sbc hl,de		;8af8
	ex de,hl			;8afa   ; cambia DE y HL
	ret nc			;8afb
	ld de,00000h		;8afc
	ret			;8aff

; ----------------------------------------------------------------------
; ===== CLASIFICACION =====
; ----------------------------------------------------------------------
llegadas_borra:		; Vacia la lista
	ld hl,0d069h		;8b00   ; 0xD069 lista para ordenar: piloto y valor
	xor a			;8b03
	ld (hl),a			;8b04
	ld e,l			;8b05
	ld d,h			;8b06
	ld bc,0001bh		;8b07
	inc de			;8b0a
	ldir		;8b0b   ; copia
	ret			;8b0d
llegadas_busca:		; Apunta piloto y posicion de los que tienen a 0 el byte que se mira
	ld de,0d069h		;8b0e   ; 0xD069 lista para ordenar: piloto y valor
	ld bc,000ffh		;8b11
llegadas_uno:		; Uno
	ld a,(hl)			;8b14
	or a			;8b15
	jr nz,llegadas_otro		;8b16   ; llegadas_otro: El siguiente
	ld a,l			;8b18
	ld l,048h		;8b19
	ld (hl),a			;8b1b
	ld l,026h		;8b1c
	ld (hl),a			;8b1e
	ld l,000h		;8b1f
	ldi		;8b21
	ld l,02ah		;8b23
	ldi		;8b25
	ldi		;8b27
	ld l,a			;8b29
	inc b			;8b2a
llegadas_otro:		; El siguiente
	inc h			;8b2b   ; la ficha siguiente
	ld a,0d0h		;8b2c   ; hasta la octava
	cp h			;8b2e
	jr nz,llegadas_uno		;8b2f   ; llegadas_uno: Uno
	ld a,b			;8b31
	or a			;8b32
	ret			;8b33
llegadas_ordena:		; Los ordena de mayor a menor, por parejas
	ld a,001h		;8b34
	ld ix,0d069h		;8b36   ; 0xD069 lista para ordenar: piloto y valor
	push bc			;8b3a
	dec b			;8b3b
	jr z,llegadas_ordena2		;8b3c   ; llegadas_ordena2: Hasta que no cambie nada
llegadas_pareja:		; Una pareja
	exx			;8b3e   ; cambia de registros
	ld l,(ix+001h)		;8b3f   ; +0x01 valor (bajo)
	ld h,(ix+002h)		;8b42   ; +0x02 valor (alto)
	ld e,(ix+004h)		;8b45   ; +0x04 el siguiente: valor (bajo)
	ld d,(ix+005h)		;8b48   ; +0x05 el siguiente: valor (alto)
	ld c,l			;8b4b
	ld b,h			;8b4c
	inc a			;8b4d
	or a			;8b4e   ; sin acarreo
	sbc hl,de		;8b4f
	jr nc,llegadas_pareja2		;8b51   ; llegadas_pareja2: La siguiente
	ld (ix+001h),e		;8b53   ; los cambia
	ld (ix+002h),d		;8b56   ; +0x02 valor (alto)
	ld (ix+004h),c		;8b59   ; +0x04 el siguiente: valor (bajo)
	ld (ix+005h),b		;8b5c   ; +0x05 el siguiente: valor (alto)
	ld e,(ix+000h)		;8b5f   ; +0x00 piloto
	ld d,(ix+003h)		;8b62   ; +0x03 el siguiente: piloto
	ld (ix+000h),d		;8b65   ; +0x00 piloto
	ld (ix+003h),e		;8b68   ; +0x03 el siguiente: piloto
	dec a			;8b6b
llegadas_pareja2:		; La siguiente
	ld de,00003h		;8b6c
	add ix,de		;8b6f
	exx			;8b71   ; cambia de registros
	djnz llegadas_pareja		;8b72   ; llegadas_pareja: Una pareja
llegadas_ordena2:		; Hasta que no cambie nada
	pop bc			;8b74
	cp b			;8b75
	jr c,llegadas_ordena		;8b76   ; llegadas_ordena: Los ordena de mayor a menor, por parejas
	ret			;8b78
llegadas_pon:		; Y a la clasificacion, desde el puesto A
	ld de,0d05ah		;8b79   ; 0xD05A la clasificacion: ocho pilotos
	add a,e			;8b7c
	ld e,a			;8b7d
	ld hl,0d069h		;8b7e   ; 0xD069 lista para ordenar: piloto y valor
llegadas_pon2:		; Uno
	ld a,(hl)			;8b81
	ld (de),a			;8b82
	inc de			;8b83
	ld a,003h		;8b84
	add a,l			;8b86
	ld l,a			;8b87
	djnz llegadas_pon2		;8b88   ; llegadas_pon2: Uno
	ret			;8b8a

; ----------------------------------------------------------------------
; ===== PARRILLA Y FICHAS =====
; ----------------------------------------------------------------------
a_parrilla:		; Lee el circuito y adelanta el coche segun su puesto
	ld a,(ix+027h)		;8b8b   ; +0x27 circuito
	call 07727h		;8b8e   ; b0B empieza_pista: Paleta, dibujo del recorrido y principio de la lista de tramos
	ld a,(ix+002h)		;8b91   ; +0x02 puesto de salida
	and 007h		;8b94   ; 0 a 7
	ld b,a			;8b96
	ld a,008h		;8b97
	sub b			;8b99
	ld b,a			;8b9a
	add a,a			;8b9b   ; x2
	add a,b			;8b9c
	add a,a			;8b9d   ; x2
	ld b,a			;8b9e
a_parrilla2:		; Un paso
	push bc			;8b9f
	push ix		;8ba0   ; DE, la ficha
	pop de			;8ba2
	ld e,029h		;8ba3
	ld hl,00100h		;8ba5
	call avanza		;8ba8   ; avanza: Avanza el coche lo que le toca por su velocidad, en dos mitades para n
	pop bc			;8bab
	djnz a_parrilla2		;8bac   ; a_parrilla2: Un paso
	ret			;8bae
equis_parrilla:		; Pares a un lado e impares al otro
	rrca			;8baf
	ld a,080h		;8bb0
	ret nc			;8bb2
	ld a,070h		;8bb3
	ret			;8bb5
borra_paginas_c:		; Paginas, posicion de las ventanas, y quienes son los dos de los paneles
	xor a			;8bb6
	di			;8bb7
	ld (0d00dh),a		;8bb8   ; 0xD00D pagina que se ve
	ld (0d00eh),a		;8bbb   ; 0xD00E 1: esperando el cambio de pagina
	ld (0d00fh),a		;8bbe   ; 0xD00F 1: mas de 16 sprites
	ld a,040h		;8bc1
	ld (0d010h),a		;8bc3   ; 0xD010 0x40: que pagina se pinta
	ld a,002h		;8bc6
	ld (0d00ch),a		;8bc8   ; 0xD00C 0 o 2: que mitad de los sprites
	ei			;8bcb
	ld a,076h		;8bcc
	ld (097a1h),a		;8bce   ; 0x97A1 J1: su sprite
	ld (097a5h),a		;8bd1   ; 0x97A5 J2: su sprite
	ld a,0c8h		;8bd4
	ld (097a2h),a		;8bd6   ; 0x97A2 J1: X del sprite
	ld a,028h		;8bd9
	ld (097a6h),a		;8bdb
	ld hl,00100h		;8bde
	ld (0d00ah),hl		;8be1   ; 0xD00A cuenta de cuadros
	ld hl,00600h		;8be4
	ld (0d008h),hl		;8be7   ; 0xD008 por donde va el trafico
	ld a,(0c724h)		;8bea   ; 0xC724 J1: piloto
	ld (0c800h),a		;8bed   ; 0xC800 J1: piloto, 0 a 23
	ld a,(0c725h)		;8bf0   ; 0xC725 J2 o marcado: piloto
	ld (0c900h),a		;8bf3   ; 0xC900 J2: piloto, 0 a 23
	ret			;8bf6
prepara_ficha:		; La ficha de un coche, a cero, con su puesto
	push ix		;8bf7
	ld a,(ix+000h)		;8bf9   ; +0x00 piloto, 0 a 23
	call puesto_de		;8bfc   ; puesto_de: En que puesto esta el piloto A
	and 007h		;8bff   ; 0 a 7
	di			;8c01
	ld (ix+002h),a		;8c02   ; +0x02 puesto de salida
	ld (ix+003h),a		;8c05   ; +0x03 puesto de salida, 2
	ei			;8c08
	pop hl			;8c09
	ld (ix+031h),h		;8c0a   ; +0x31 filas a la vista (alto)
	ld (ix+033h),h		;8c0d   ; +0x33 X de las filas (alto)
	ld (ix+026h),h		;8c10   ; +0x26 0, recien llegado
	ld l,034h		;8c13
	xor a			;8c15
	ld (ix+02ah),a		;8c16   ; +0x2A posicion (bajo)
	ld (ix+02bh),a		;8c19   ; +0x2B posicion (alto)
	ld (ix+02fh),a		;8c1c   ; +0x2F filas que quedan del tramo
	ld (hl),a			;8c1f
	ld e,l			;8c20
	ld d,h			;8c21
	inc de			;8c22
	ld bc,0002ah		;8c23
	ldir		;8c26   ; copia
	ld e,08ch		;8c28
	ld hl,096f3h		;8c2a
	ld bc,00048h		;8c2d
	ldir		;8c30   ; copia
	call 076f1h		;8c32   ; b0B coche_recto: Rectas
ficha_limpia:		; Parado, con el deposito lleno (44) y ocho nitros
	xor a			;8c35
	ld (ix+029h),a		;8c36   ; +0x29 posicion, fraccion
	ld (ix+024h),a		;8c39   ; +0x24 nitro en marcha
	ld (ix+007h),a		;8c3c   ; +0x07 velocidad (BCD, bajo)
	ld (ix+008h),a		;8c3f   ; +0x08 velocidad (BCD, alto)
	ld (ix+05ah),a		;8c42   ; +0x5A dibujo fijo
	ld (ix+05bh),a		;8c45   ; +0x5B ya ha tocado
	ld a,(ix+005h)		;8c48   ; +0x05 carroceria entera
	ld (ix+028h),a		;8c4b   ; +0x28 carroceria
	ld a,008h		;8c4e
	ld (ix+023h),a		;8c50   ; +0x23 nitros
	ld a,02ch		;8c53
	ld (ix+020h),a		;8c55   ; +0x20 gasolina
	ld a,028h		;8c58
	ld (ix+00dh),a		;8c5a   ; +0x0D angulo: 0x28, recto
	ret			;8c5d
pon_ajuste:		; Los puntos: SPEED suma 5 km/h cada uno y quita 15; direccion, pasos del volante; neumaticos, lo que tardan en gastarse; nitro, lo que dura
	ld a,(hl)			;8c5e
	ld c,a			;8c5f
	add a,a			;8c60   ; x2
	daa			;8c61   ; en BCD
	add a,a			;8c62   ; x2
	daa			;8c63   ; en BCD
	add a,c			;8c64
	daa			;8c65   ; en BCD
	add a,(ix+00ah)		;8c66   ; +0x0A maxima (BCD, bajo)
	daa			;8c69   ; en BCD
	jr nc,pon_ajuste2		;8c6a   ; pon_ajuste2: Menos 15
	inc (ix+00bh)		;8c6c   ; +0x0B maxima (BCD, alto)
pon_ajuste2:		; Menos 15
	sub 015h		;8c6f
	daa			;8c71   ; en BCD
	jr nc,pon_ajuste3		;8c72   ; pon_ajuste3: Los otros tres
	dec (ix+00bh)		;8c74   ; +0x0B maxima (BCD, alto)
pon_ajuste3:		; Los otros tres
	ld (ix+00ah),a		;8c77   ; +0x0A maxima (BCD, bajo)
	inc hl			;8c7a
	ld a,(hl)			;8c7b
	inc a			;8c7c
	ld (ix+00ch),a		;8c7d   ; +0x0C paso del volante
	inc hl			;8c80
	ld a,006h		;8c81
	sub (hl)			;8c83
	ld c,a			;8c84
	add a,a			;8c85   ; x2
	add a,c			;8c86
	dec a			;8c87
	ld (ix+010h),a		;8c88   ; +0x10 lo que se gastan los neumaticos
	inc hl			;8c8b
	ld a,(hl)			;8c8c
	add a,a			;8c8d   ; x2
	ld c,a			;8c8e
	add a,a			;8c8f   ; x2
	add a,a			;8c90   ; x4
	add a,c			;8c91
	add a,a			;8c92   ; x2
	add a,028h		;8c93
	ld (ix+00fh),a		;8c95   ; +0x0F lo que dura el nitro
	ret			;8c98
prepara_ocho:		; Las ocho fichas y los paneles de las dos paginas
	ld b,008h		;8c99   ; ocho
	ld ix,0c800h		;8c9b   ; 0xC800 J1: piloto, 0 a 23
prepara_ocho2:		; Una
	push bc			;8c9f
	call prepara_ficha		;8ca0   ; prepara_ficha: La ficha de un coche, a cero, con su puesto
	pop bc			;8ca3
	ld de,00100h		;8ca4   ; la ficha siguiente
	add ix,de		;8ca7
	djnz prepara_ocho2		;8ca9   ; prepara_ocho2: Una
	ld a,040h		;8cab
	ld (0d010h),a		;8cad   ; 0xD010 0x40: que pagina se pinta
	call paneles		;8cb0   ; paneles: Dibujos de la pista y los dos paneles, en una pagina
	xor a			;8cb3
	ld (0d010h),a		;8cb4   ; 0xD010 0x40: que pagina se pinta
	call paneles		;8cb7   ; paneles: Dibujos de la pista y los dos paneles, en una pagina
	ret			;8cba

; ----------------------------------------------------------------------
; ===== BARRAS DEL PANEL =====
; ----------------------------------------------------------------------
barra_panel:		; Una barra de cuatro casillas: el nitro
	add a,a			;8cbb   ; x2
	add a,a			;8cbc   ; x4
	ld d,004h		;8cbd
	ld e,a			;8cbf
	rrca			;8cc0   ; entre 8
	rrca			;8cc1
	rrca			;8cc2
	and 007h		;8cc3   ; 0 a 7
	jr z,barra_panel3		;8cc5   ; barra_panel3: Lo que sobra
	ld c,a			;8cc7
barra_panel2:		; Una llena
	ld a,0ffh		;8cc8
	ld b,003h		;8cca   ; 3 veces
	call 0d2c9h		;8ccc   ; b48 llena: B veces A en la pagina oculta
	dec d			;8ccf
	ret z			;8cd0
	ld a,008h		;8cd1
	add a,l			;8cd3
	ld l,a			;8cd4
	dec c			;8cd5
	jr nz,barra_panel2		;8cd6   ; barra_panel2: Una llena
barra_panel3:		; Lo que sobra
	ld a,e			;8cd8
	and 007h		;8cd9   ; 0 a 7
	ld b,a			;8cdb
	ld a,000h		;8cdc
	jr z,barra_panel5		;8cde   ; barra_panel5: La escribe
barra_panel4:		; Bit a bit
	scf			;8ce0   ; acarreo
	rra			;8ce1   ; de bit en bit
	djnz barra_panel4		;8ce2   ; barra_panel4: Bit a bit
barra_panel5:		; La escribe
	ld b,003h		;8ce4   ; 3 veces
	call 0d2c9h		;8ce6   ; b48 llena: B veces A en la pagina oculta
	ret			;8ce9

; ----------------------------------------------------------------------
; ===== VELOCIDAD =====
; ----------------------------------------------------------------------
nitro_sigue:		; El nitro: suma de 10 en 10 hasta 40 km/h mientras dura, y luego baja de uno en uno
	ld a,(hl)			;8cea
	inc a			;8ceb
	ld (hl),a			;8cec
	ld b,(ix+00fh)		;8ced   ; +0x0F lo que dura el nitro
	cp b			;8cf0
	inc hl			;8cf1
	jr c,nitro_sube		;8cf2   ; nitro_sube: Subiendo
	ld a,(hl)			;8cf4
	sub 001h		;8cf5
	daa			;8cf7   ; en BCD
	ld (hl),a			;8cf8
	or a			;8cf9
	ret nz			;8cfa
	dec hl			;8cfb
	ld (hl),a			;8cfc
	ret			;8cfd
nitro_sube:		; Subiendo
	ld a,(hl)			;8cfe
	cp 040h		;8cff
	jr c,nitro_sube2		;8d01   ; nitro_sube2: 10 mas, en BCD
	ret			;8d03
nitro_sube2:		; 10 mas, en BCD
	add a,010h		;8d04
	daa			;8d06   ; en BCD
	ld (hl),a			;8d07
	ret			;8d08
acelera:		; Suma la aceleracion: una por debajo de la velocidad del cambio (campo 60) y otra por encima
	ld c,(hl)			;8d09
	inc l			;8d0a
	ld b,(hl)			;8d0b
	inc l			;8d0c
	ld a,(hl)			;8d0d
	push hl			;8d0e
	ld l,060h		;8d0f
	ld e,(hl)			;8d11
	inc l			;8d12
	ld d,(hl)			;8d13
	ex de,hl			;8d14   ; cambia DE y HL
	or a			;8d15   ; sin acarreo
	sbc hl,bc		;8d16
	jr c,acelera2		;8d18   ; acelera2: La suma
	ex de,hl			;8d1a   ; cambia DE y HL
	inc l			;8d1b
	ld a,(hl)			;8d1c
acelera2:		; La suma
	pop hl			;8d1d
	add a,c			;8d1e
	daa			;8d1f   ; en BCD
	jr nc,acelera_tope		;8d20   ; acelera_tope: El tope depende del motor
	inc b			;8d22
acelera_tope:		; El tope depende del motor
	ld c,a			;8d23
	ld a,(ix+034h)		;8d24   ; +0x34 desgaste del motor
	cp 080h		;8d27
	jr c,acelera_tope2		;8d29   ; acelera_tope2: Sano
	ld de,00255h		;8d2b   ; con el motor gastado (0x80), no pasa de 255
	cp 0beh		;8d2e
	jr c,acelera_tope3		;8d30   ; acelera_tope3: Si llega al tope, a veces gasta motor
	ld de,00180h		;8d32   ; y con el motor casi roto (0xBE), de 180
	jr acelera_tope3		;8d35   ; acelera_tope3: Si llega al tope, a veces gasta motor
acelera_tope2:		; Sano: el del coche
	inc l			;8d37
	ld e,(hl)			;8d38
	inc l			;8d39
	ld d,(hl)			;8d3a
acelera_tope3:		; Si llega al tope, a veces gasta motor
	or a			;8d3b
	ex de,hl			;8d3c   ; cambia DE y HL
	push hl			;8d3d
	sbc hl,bc		;8d3e
	pop hl			;8d40
	jr nc,acelera_pon		;8d41   ; acelera_pon: La nueva velocidad
	ld b,h			;8d43
	ld c,l			;8d44
	call gasta_motor_azar		;8d45   ; gasta_motor_azar: Una de cada 16 veces
acelera_pon:		; La nueva velocidad
	ex de,hl			;8d48   ; cambia DE y HL
	ld l,008h		;8d49
	ld (hl),b			;8d4b
	dec l			;8d4c
	ld (hl),c			;8d4d
	ret			;8d4e

; ----------------------------------------------------------------------
; ===== VOLANTE =====
; ----------------------------------------------------------------------
volante:		; Mueve el coche segun el mando; con los neumaticos gastados, a veces se va solo (7AB1)
	call 07ab1h		;8d4f   ; b0B volante_loco: Lo que hace el volante
	ld b,(ix+00dh)		;8d52   ; +0x0D angulo: 0x28, recto
	rra			;8d55   ; de bit en bit
	jr c,volante_izq		;8d56   ; volante_izq: A la izquierda
	bit 1,a		;8d58
	jr z,volante_recto		;8d5a   ; volante_recto: Sin tocar
	call 076e5h		;8d5c   ; b0B coche_der: Ruedas a la derecha
	ld a,b			;8d5f
	ld b,04fh		;8d60
	cp b			;8d62
	jr nc,volante_der		;8d63   ; volante_der: A la derecha
	add a,002h		;8d65
	cp b			;8d67
	jr nc,volante_der		;8d68   ; volante_der: A la derecha
	ld b,028h		;8d6a
	cp b			;8d6c
	jr c,volante_der		;8d6d   ; volante_der: A la derecha
	ld b,a			;8d6f
volante_der:		; A la derecha
	ld a,(ix+00ch)		;8d70   ; +0x0C paso del volante
	add a,(hl)			;8d73
	jr c,volante_guarda		;8d74   ; volante_guarda: El angulo
	jr volante_pon		;8d76   ; volante_pon: Parado no se mueve de lado
volante_izq:		; A la izquierda
	bit 1,a		;8d78
	jr nz,volante_recto		;8d7a   ; volante_recto: Sin tocar
	call 076fdh		;8d7c   ; b0B coche_izq: A la izquierda
	ld a,b			;8d7f
	or a			;8d80
	jr z,volante_izq2		;8d81   ; volante_izq2: Resta
	ld b,000h		;8d83
	sub 002h		;8d85
	jr c,volante_izq2		;8d87   ; volante_izq2: Resta
	ld b,028h		;8d89
	cp b			;8d8b
	jr nc,volante_izq2		;8d8c   ; volante_izq2: Resta
	ld b,a			;8d8e
volante_izq2:		; Resta
	ld c,(ix+00ch)		;8d8f   ; +0x0C paso del volante
	ld a,(hl)			;8d92
	sub c			;8d93
	jr c,volante_guarda		;8d94   ; volante_guarda: El angulo
volante_pon:		; Parado no se mueve de lado
	ld de,(0d000h)		;8d96   ; 0xD000 velocidad del que toca
	ld c,a			;8d9a
	ld a,e			;8d9b   ; ¿DE = 0?
	or d			;8d9c
	jr nz,volante_pon3		;8d9d   ; volante_pon3: La X
	ld a,(ix+03dh)		;8d9f   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;8da2
	jr nz,volante_pon3		;8da3   ; volante_pon3: La X
	ld a,(ix+00dh)		;8da5   ; +0x0D angulo: 0x28, recto
	cp b			;8da8
	jr nz,volante_guarda		;8da9   ; volante_guarda: El angulo
	ld a,(hl)			;8dab
	cp c			;8dac
	jr nc,volante_pon2		;8dad   ; volante_pon2: Parado, de punto en punto
	inc (hl)			;8daf
	jr volante_guarda		;8db0   ; volante_guarda: El angulo
volante_pon2:		; Parado, de punto en punto
	dec (hl)			;8db2
	jr volante_guarda		;8db3   ; volante_guarda: El angulo
volante_pon3:		; La X
	ld (hl),c			;8db5
volante_guarda:		; El angulo
	ld a,b			;8db6
volante_guarda2:		; Lo guarda
	ld (ix+00dh),a		;8db7   ; +0x0D angulo: 0x28, recto
	ret			;8dba
volante_centro:		; Vuelve al centro
	add a,008h		;8dbb
	jr volante_guarda2		;8dbd   ; volante_guarda2: Lo guarda
volante_recto:		; Sin tocar
	call 076f1h		;8dbf   ; b0B coche_recto: Rectas
	ld a,b			;8dc2
	cp 028h		;8dc3   ; ¿recto?
	jr c,volante_centro		;8dc5   ; volante_centro: Vuelve al centro
	jr z,volante_guarda		;8dc7   ; volante_guarda: El angulo
	sub 008h		;8dc9
	jr volante_guarda2		;8dcb   ; volante_guarda2: Lo guarda

; ----------------------------------------------------------------------
; ===== SEMAFORO =====
; ----------------------------------------------------------------------
semaforo:		; Rojo, rojo y verde, con su pitido; entre medias, sprites y ventanas
	call 07b0dh		;8dcd   ; b0B sprites: Prepara la lista de los que se ven en las dos ventanas y la sube
	ld de,00688h		;8dd0   ; VRAM 0x0688
	call rotulo_tramo		;8dd3   ; rotulo_tramo: La poblacion por la que se pasa
	call 06e44h		;8dd6   ; b0B ventana1: La del jugador 1, en la columna 20
	ld de,00f88h		;8dd9   ; VRAM 0x0F88
	call rotulo_tramo		;8ddc   ; rotulo_tramo: La poblacion por la que se pasa
	call 06e8fh		;8ddf   ; b0B ventana2: La del otro, en la columna 0
	ld de,05b70h		;8de2   ; de 0x5B70
	ld hl,002f0h		;8de5   ; VRAM 0x02F0
	ld b,010h		;8de8   ; 16 bytes
	call 0d2fch		;8dea   ; b48 sube_b: B bytes de DE a la pagina oculta
	ld hl,022f0h		;8ded   ; VRAM 0x22F0
	ld b,010h		;8df0   ; 16 bytes
	call 0d2fch		;8df2   ; b48 sube_b: B bytes de DE a la pagina oculta
	ld hl,01806h		;8df5
	call semaforo_pon		;8df8   ; semaforo_pon: Las dos casillas
	ld hl,0181ah		;8dfb
	call semaforo_pon		;8dfe   ; semaforo_pon: Las dos casillas
	call 0d168h		;8e01   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	call espera16		;8e04   ; espera16: Dieciseis esperas
	call espera16		;8e07   ; espera16: Dieciseis esperas
	ld de,05b70h		;8e0a   ; de 0x5B70
	ld hl,002f0h		;8e0d   ; VRAM 0x02F0
	ld b,010h		;8e10   ; 16 bytes
	call 0d2fch		;8e12   ; b48 sube_b: B bytes de DE a la pagina oculta
	ld de,05b90h		;8e15   ; de 0x5B90
	ld hl,022f0h		;8e18   ; VRAM 0x22F0
	ld b,010h		;8e1b   ; 16 bytes
	call 0d2fch		;8e1d   ; b48 sube_b: B bytes de DE a la pagina oculta
	ld hl,01806h		;8e20
	call semaforo_pon		;8e23   ; semaforo_pon: Las dos casillas
	ld hl,0181ah		;8e26
	call semaforo_pon		;8e29   ; semaforo_pon: Las dos casillas
	call 06e44h		;8e2c   ; b0B ventana1: La del jugador 1, en la columna 20
	call 06e8fh		;8e2f   ; b0B ventana2: La del otro, en la columna 0
	ld a,001h		;8e32
	call 0a000h		;8e34   ; b03 s_toca: Musica A en el proximo cuadro
	call 0d168h		;8e37   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	call espera16		;8e3a   ; espera16: Dieciseis esperas
	call 06e44h		;8e3d   ; b0B ventana1: La del jugador 1, en la columna 20
	call 06e8fh		;8e40   ; b0B ventana2: La del otro, en la columna 0
	ld de,05ba0h		;8e43   ; de 0x5BA0
	ld hl,022f0h		;8e46   ; VRAM 0x22F0
	ld b,010h		;8e49   ; 16 bytes
	call 0d2fch		;8e4b   ; b48 sube_b: B bytes de DE a la pagina oculta
	ld a,002h		;8e4e
	call 0a000h		;8e50   ; b03 s_toca: Musica A en el proximo cuadro
	call 0d168h		;8e53   ; b48 ensena: Cambia de pagina en el proximo cuadro y espera a que pase
	ret			;8e56
semaforo_pon:		; Las dos casillas
	call 0d279h		;8e57   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld a,05eh		;8e5a
	out (098h),a		;8e5c   ; a la VRAM
	inc a			;8e5e
	out (098h),a		;8e5f   ; a la VRAM
	ei			;8e61
	ret			;8e62

; ----------------------------------------------------------------------
; ===== EL ORDENADOR =====
; ----------------------------------------------------------------------
piensa:		; Acelera si no ha llegado al tope de lo que falta por alcanzar; mira por donde va la pista
	ld e,(hl)			;8e63
	inc l			;8e64
	ld d,(hl)			;8e65
	inc l			;8e66
	ld c,(hl)			;8e67
	inc l			;8e68
	ld a,(hl)			;8e69
	inc l			;8e6a
	ld h,(hl)			;8e6b
	sub c			;8e6c
	daa			;8e6d   ; en BCD
	ld l,a			;8e6e
	jr nc,piensa2		;8e6f   ; piensa2: Acelera
	dec h			;8e71
piensa2:		; Acelera
	xor a			;8e72   ; sin acarreo
	sbc hl,de		;8e73
	jr c,piensa3		;8e75   ; piensa3: Hacia donde ir
	ld a,010h		;8e77
piensa3:		; Hacia donde ir (79C0); en las curvas cerradas, frena
	ex af,af'			;8e79   ; guarda A
	call 079c0h		;8e7a   ; b0B timon: B
	ld a,(ix+03fh)		;8e7d   ; +0x3F tipo de fila que pisa
	cp 026h		;8e80
	jr c,piensa_sin		;8e82   ; piensa_sin: Sin frenar
	cp 03ah		;8e84
	jr nc,piensa_sin		;8e86   ; piensa_sin: Sin frenar
	cp 02fh		;8e88   ; ¿la barra?
	jr c,piensa_freno		;8e8a   ; piensa_freno: Si va a mas de 200, frena
	cp 031h		;8e8c
	jr nc,piensa_freno		;8e8e   ; piensa_freno: Si va a mas de 200, frena
piensa_sin:		; Sin frenar
	ex af,af'			;8e90   ; guarda A
	or b			;8e91
	ret			;8e92
piensa_freno:		; Si va a mas de 200, frena
	ld a,(ix+008h)		;8e93   ; +0x08 velocidad (BCD, alto)
	srl a		;8e96
	or a			;8e98
	jr z,piensa_sin		;8e99   ; piensa_sin: Sin frenar
	ex af,af'			;8e9b   ; guarda A
	ld a,020h		;8e9c
	or b			;8e9e
	ret			;8e9f
frena:		; 50 km/h menos
	ld b,032h		;8ea0
frena_b:		; B km/h menos
	ld l,(ix+007h)		;8ea2   ; +0x07 velocidad (BCD, bajo)
	ld h,(ix+008h)		;8ea5   ; +0x08 velocidad (BCD, alto)
	call resta_bcd		;8ea8   ; resta_bcd: HL menos B, en BCD y sin bajar de 0
	ld (ix+007h),l		;8eab   ; +0x07 velocidad (BCD, bajo)
	ld (ix+008h),h		;8eae   ; +0x08 velocidad (BCD, alto)
	ret			;8eb1
frena_5:		; 5 menos
	ld b,005h		;8eb2
	jr frena_b		;8eb4   ; frena_b: B km/h menos
resta_bcd:		; HL menos B, en BCD y sin bajar de 0
	ld a,b			;8eb6
	or b			;8eb7
	daa			;8eb8   ; en BCD
	ld b,a			;8eb9
	ld a,l			;8eba
	sub b			;8ebb
	jr nc,resta_bcd2		;8ebc   ; resta_bcd2: Ajusta
	dec h			;8ebe
resta_bcd2:		; Ajusta
	daa			;8ebf   ; en BCD
	ld l,a			;8ec0
	ld a,h			;8ec1
	cp 0ffh		;8ec2   ; ¿el final?
	ret nz			;8ec4
	ld hl,00000h		;8ec5
	ret			;8ec8

; ----------------------------------------------------------------------
; ===== ESPERAS Y NUMEROS =====
; ----------------------------------------------------------------------
espera16:		; Dieciseis esperas
	push bc			;8ec9
	ld b,010h		;8eca
espera16_b:		; Una
	call espera		;8ecc   ; espera: Una vuelta de tiempo
	djnz espera16_b		;8ecf   ; espera16_b: Una
	pop bc			;8ed1
	ret			;8ed2
espera:		; Una vuelta de tiempo
	push bc			;8ed3
	ld c,01eh		;8ed4
espera_c:		; C veces 256
	ld b,000h		;8ed6
espera_c2:		; Tiempo
	ex (sp),hl			;8ed8   ; lo que va pegado a la llamada
	ex (sp),hl			;8ed9   ; lo que va pegado a la llamada
	djnz espera_c2		;8eda   ; espera_c2: Tiempo
	dec c			;8edc
	jr nz,espera_c2		;8edd   ; espera_c2: Tiempo
	pop bc			;8edf
	ret			;8ee0
espera_corta:		; Cuatro
	push bc			;8ee1
	ld c,004h		;8ee2
	jr espera_c		;8ee4   ; espera_c: C veces 256
velocimetro:		; La velocidad de HL, tres cifras
	xor a			;8ee6
velocimetro_a:		; Igual, sumando la del nitro
	daa			;8ee7   ; en BCD
	add a,l			;8ee8
	daa			;8ee9   ; en BCD
	jr nc,velocimetro2		;8eea   ; velocimetro2: Las tres casillas
	inc h			;8eec
velocimetro2:		; Las tres casillas
	ld l,a			;8eed
	ex de,hl			;8eee   ; cambia DE y HL
	ld a,b			;8eef
	add a,d			;8ef0
	ex af,af'			;8ef1   ; guarda A
	call 0d279h		;8ef2   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ex af,af'			;8ef5   ; guarda A
	out (098h),a		;8ef6   ; a la VRAM
	ld a,e			;8ef8
	rlca			;8ef9   ; los bits de arriba
	rlca			;8efa
	rlca			;8efb   ; los bits de arriba
	rlca			;8efc
	and 00fh		;8efd   ; 0 a 15
	add a,b			;8eff
	out (098h),a		;8f00   ; a la VRAM
	ld a,e			;8f02
	and 00fh		;8f03   ; 0 a 15
	add a,b			;8f05
	out (098h),a		;8f06   ; a la VRAM
	ei			;8f08
	ex de,hl			;8f09   ; cambia DE y HL
	or a			;8f0a
	ret			;8f0b

; ----------------------------------------------------------------------
; ===== GASOLINA =====
; ----------------------------------------------------------------------
gasolina_llena2:		; El deposito lleno en el panel de abajo
	ld hl,01698h		;8f0c
	ld a,02dh		;8f0f
	jr gasolina		;8f11   ; gasolina: La barra
gasolina_llena:		; Y en el de arriba
	ld hl,00798h		;8f13
	ld a,02dh		;8f16
gasolina:		; La barra: cuatro casillas, 32 puntos
	rrca			;8f18   ; entre 4
	rrca			;8f19
	and 01fh		;8f1a   ; 0 a 31
	call unos		;8f1c   ; unos: Tantos unos como diga A, repartidos en B, C, D y E
	ld a,b			;8f1f
	ld b,007h		;8f20   ; 7 veces
	call 0d2c9h		;8f22   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;8f25
	add a,l			;8f27
	ld l,a			;8f28
	ld a,c			;8f29
	ld b,007h		;8f2a   ; 7 veces
	call 0d2c9h		;8f2c   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;8f2f
	add a,l			;8f31
	ld l,a			;8f32
	ld a,d			;8f33
	ld b,007h		;8f34   ; 7 veces
	call 0d2c9h		;8f36   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;8f39
	add a,l			;8f3b
	ld l,a			;8f3c
	ld a,e			;8f3d
	ld b,007h		;8f3e   ; 7 veces
	call 0d2c9h		;8f40   ; b48 llena: B veces A en la pagina oculta
	ret			;8f43
gasta:		; Gasta gasolina segun la velocidad
	ld a,(ix+03dh)		;8f44   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;8f47
	ret nz			;8f48
	ld a,(hl)			;8f49
	or a			;8f4a
	ret z			;8f4b   ; nada que hacer
	inc hl			;8f4c
	ld b,(ix+008h)		;8f4d   ; +0x08 velocidad (BCD, alto)
	ld a,(hl)			;8f50
	sub b			;8f51
	jr c,gasta_uno		;8f52   ; gasta_uno: Un punto menos
	ld (hl),a			;8f54
	ret nz			;8f55
gasta_uno:		; Un punto menos
	inc hl			;8f56
	ld a,(hl)			;8f57
	dec hl			;8f58
	ld (hl),a			;8f59
	dec hl			;8f5a
	dec (hl)			;8f5b
	or a			;8f5c
	scf			;8f5d   ; acarreo
	ret			;8f5e
mando_carrera:		; El mando del jugador 1; en la demostracion, el ordenador
	ld hl,0c807h		;8f5f   ; 0xC807 J1: velocidad (BCD, bajo)
	ld a,(0c70bh)		;8f62   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 003h		;8f65
	jp z,piensa		;8f67   ; piensa: Acelera si no ha llegado al tope de lo que falta por alcanzar
mando_c1:		; Teclado o mando 1
	call 0c027h		;8f6a   ; b02 r_mando1: Jugador 1 por el mando 1
	ld b,a			;8f6d
	push bc			;8f6e
	call 0c021h		;8f6f   ; b02 r_teclas1: Jugador 1 por el teclado
	pop bc			;8f72
	or b			;8f73
	ret			;8f74
mando_c2:		; Teclado o mando 2
	call 0c02ah		;8f75   ; b02 r_mando2: Jugador 2 por el mando 2
	ld b,a			;8f78
	push bc			;8f79
	call 0c024h		;8f7a   ; b02 r_teclas2: Jugador 2 por el teclado
	pop bc			;8f7d
	or b			;8f7e
	ret			;8f7f

; ----------------------------------------------------------------------
; ===== PANELES =====
; ----------------------------------------------------------------------
paneles:		; Dibujos de la pista y los dos paneles, en una pagina
	ld de,05bb0h		;8f80
	ld hl,00600h		;8f83
	call 0d2d4h		;8f86   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld de,05cfch		;8f89
	ld hl,00e00h		;8f8c
	call 0d2d4h		;8f8f   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld de,05e2eh		;8f92
	ld hl,01600h		;8f95
	call 0d2d4h		;8f98   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld de,05f96h		;8f9b
	ld hl,02600h		;8f9e
	call 0d2d4h		;8fa1   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld de,06082h		;8fa4
	ld hl,02e00h		;8fa7
	call 0d2d4h		;8faa   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld de,061dch		;8fad
	ld hl,03600h		;8fb0
	call 0d2d4h		;8fb3   ; b48 descomprime_c: Un dibujo comprimido a la pagina oculta
	ld hl,01800h		;8fb6
	ld b,020h		;8fb9   ; 32 veces
	xor a			;8fbb
	call 0d2c9h		;8fbc   ; b48 llena: B veces A en la pagina oculta
	ld de,06309h		;8fbf
	ld hl,0180ch		;8fc2
	ld c,018h		;8fc5
paneles_fila:		; Las 24 filas de ocho casillas del centro
	ld b,008h		;8fc7   ; ocho
	call 0d279h		;8fc9   ; b48 vram_oculta: Escritura en la pagina que no se ve
paneles_casilla:		; En TESTING no hay segundo panel
	ld a,(0c70bh)		;8fcc   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;8fcf
	jr nz,paneles_casilla2		;8fd0   ; paneles_casilla2: Hay
	ld a,c			;8fd2
	cp 00dh		;8fd3   ; ¿fin de linea?
	jr nc,paneles_casilla2		;8fd5   ; paneles_casilla2: Hay
	cp 009h		;8fd7
	ld a,0e7h		;8fd9
	jr nc,paneles_casilla3		;8fdb   ; paneles_casilla3: La escribe
	ld a,0f8h		;8fdd
	jr paneles_casilla3		;8fdf   ; paneles_casilla3: La escribe
paneles_casilla2:		; Hay
	ld a,(de)			;8fe1
paneles_casilla3:		; La escribe
	inc de			;8fe2
	out (098h),a		;8fe3   ; a la VRAM
	djnz paneles_casilla		;8fe5   ; paneles_casilla: En TESTING no hay segundo panel
	ld a,020h		;8fe7
	add a,l			;8fe9   ; HL + A
	ld l,a			;8fea
	jr nc,paneles_fila2		;8feb   ; paneles_fila2: La siguiente
	inc h			;8fed
paneles_fila2:		; La siguiente
	dec c			;8fee
	jr nz,paneles_fila		;8fef   ; paneles_fila: Las 24 filas de ocho casillas del centro
	xor a			;8ff1
	ld (0d01ah),a		;8ff2   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld hl,09131h		;8ff5
	call rellena_colores		;8ff8   ; rellena_colores: Las series de colores del panel
	ld a,003h		;8ffb
	ld (0d01ah),a		;8ffd   ; 0xD01A ventana: 0 la 1, 3 la 2
	ld hl,09131h		;9000
	call rellena_colores		;9003   ; rellena_colores: Las series de colores del panel
	ld a,(0c828h)		;9006   ; 0xC828 J1: carroceria
	ld hl,007dbh		;9009
	exx			;900c   ; cambia de registros
	ld hl,00e18h		;900d
	call carroceria		;9010   ; carroceria: La barra de la carroceria
	ld a,(0c928h)		;9013   ; 0xC928 J2: carroceria
	ld hl,016dbh		;9016
	exx			;9019   ; cambia de registros
	ld hl,01718h		;901a
	call carroceria		;901d   ; carroceria: La barra de la carroceria
	ld a,(0c827h)		;9020   ; 0xC827 J1: circuito
	ld de,00688h		;9023
	call rotulo		;9026   ; rotulo: El nombre del circuito, letra a letra, con dibujos propios
	ld a,(0c927h)		;9029   ; 0xC927 J2: circuito
	ld de,00f88h		;902c
	call rotulo		;902f   ; rotulo: El nombre del circuito, letra a letra, con dibujos propios
	call 07b0dh		;9032   ; b0B sprites: Prepara la lista de los que se ven en las dos ventanas y la sube
	call gasolina_llena		;9035   ; gasolina_llena: Y en el de arriba
	ld hl,(0c807h)		;9038   ; 0xC807 J1: velocidad (BCD, bajo)
	ld de,0188fh		;903b
	ld b,0e6h		;903e
	call velocimetro		;9040   ; velocimetro: La velocidad de HL, tres cifras
	call desgaste1_b		;9043   ; desgaste1_b: Motor y neumaticos
	ld a,(0c823h)		;9046   ; 0xC823 J1: nitros
	ld hl,00ed8h		;9049
	call barra_panel		;904c   ; barra_panel: Una barra de cuatro casillas
	ld a,(0c70bh)		;904f   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	or a			;9052
	jr z,paneles_uno		;9053   ; paneles_uno: Sin el segundo
	call gasolina_llena2		;9055   ; gasolina_llena2: El deposito lleno en el panel de abajo
	ld (0c923h),a		;9058   ; 0xC923 J2: nitros
	ld hl,017d8h		;905b
	call barra_panel		;905e   ; barra_panel: Una barra de cuatro casillas
	ld hl,(0c907h)		;9061   ; 0xC907 J2: velocidad (BCD, bajo)
	ld de,01a0fh		;9064
	ld b,0c6h		;9067
	call velocimetro		;9069   ; velocimetro: La velocidad de HL, tres cifras
	ret			;906c
paneles_uno:		; Sin el segundo: casillas lisas
	ld hl,01600h		;906d
	call 0d279h		;9070   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld bc,00200h		;9073
	xor a			;9076
	call 0d4dch		;9077   ; b48 llena_bc: BC veces A
	ld hl,03600h		;907a
	call 0d279h		;907d   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld bc,00200h		;9080
	ld a,06ah		;9083
	call 0d4dch		;9085   ; b48 llena_bc: BC veces A
	ret			;9088

; ----------------------------------------------------------------------
; ===== NOMBRES =====
; ----------------------------------------------------------------------
nombre_de:		; El nombre del piloto C: el del jugador, si es el suyo
	ld a,(0c70bh)		;9089   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 002h		;908c
	jr nz,nombre_de1		;908e   ; nombre_de1: ¿El jugador 1?
	ld a,(0c900h)		;9090   ; 0xC900 J2: piloto, 0 a 23
	cp c			;9093
	ld de,0c718h		;9094   ; 0xC718 J2: nombre
	jr z,nombre_de2		;9097   ; nombre_de2: Doce letras
nombre_de1:		; ¿El jugador 1?
	ld a,(0c800h)		;9099   ; 0xC800 J1: piloto, 0 a 23
	cp c			;909c
	jr nz,nombre_de3		;909d   ; nombre_de3: De la lista
	ld de,0c70ch		;909f   ; 0xC70C J1: nombre, 12 letras
nombre_de2:		; Doce letras
	ld b,00ch		;90a2   ; doce
	call letras_b		;90a4   ; letras_b: B letras
	ret			;90a7
nombre_de3:		; De la lista
	ld a,c			;90a8
	call piloto		;90a9   ; piloto: El piloto A de los 24
	ret			;90ac
piloto:		; El piloto A de los 24
	ld de,(0c079h)		;90ad   ; 0xC079 los pilotos
	or a			;90b1
	jr z,piloto4		;90b2   ; piloto4: Lo escribe
	ld b,a			;90b4
piloto2:		; Seis letras cada uno
	ld a,006h		;90b5
	add a,e			;90b7   ; DE + A
	ld e,a			;90b8
	jr nc,piloto3		;90b9   ; piloto3: El siguiente
	inc d			;90bb
piloto3:		; El siguiente
	djnz piloto2		;90bc   ; piloto2: Seis letras cada uno
piloto4:		; Lo escribe
	ld b,006h		;90be
letras_b:		; B letras
	call letra_c		;90c0   ; letra_c: Una letra
	djnz letras_b		;90c3   ; letras_b: B letras
	ei			;90c5
	ret			;90c6
letra_c:		; Una letra; los dakuten, en la fila de arriba
	ld a,(de)			;90c7
	call 0d4e4h		;90c8   ; b48 a_hiragana_c: Cambia katakana e hiragana, menos la raya y los dakuten
	cp 0deh		;90cb   ; dakuten
	jr z,letra_c2		;90cd   ; letra_c2: Una fila mas arriba
	cp 0dfh		;90cf   ; circulito
	jr nz,letra_c4		;90d1   ; letra_c4: Una normal
letra_c2:		; Una fila mas arriba
	push hl			;90d3
	ex af,af'			;90d4   ; guarda A
	ld a,l			;90d5
	sub 021h		;90d6
	ld l,a			;90d8
	jr nc,letra_c3		;90d9   ; letra_c3: La escribe
	dec h			;90db
letra_c3:		; La escribe
	call 0d275h		;90dc   ; b48 vram_alta: Escritura en los 64 KB de arriba
	ex af,af'			;90df   ; guarda A
	pop hl			;90e0
	dec hl			;90e1
	cp a			;90e2
letra_c4:		; Una normal
	push af			;90e3
	call nz,0d275h		;90e4   ; b48 vram_alta: Escritura en los 64 KB de arriba
	pop af			;90e7
	out (098h),a		;90e8   ; a la VRAM
	inc hl			;90ea
	inc de			;90eb
	ret			;90ec

; ----------------------------------------------------------------------
; ===== LISTA DE BOXES =====
; ----------------------------------------------------------------------
serie_ff:		; Se salta A series acabadas en 0xFF
	or a			;90ed
	ret z			;90ee   ; nada que hacer
	ld b,a			;90ef
serie_ff2:		; Una
	ld a,(de)			;90f0
	inc de			;90f1
	inc a			;90f2
	jr nz,serie_ff2		;90f3   ; serie_ff2: Una
	djnz serie_ff2		;90f5   ; serie_ff2: Una
	ret			;90f7
boxes_texto:		; Escribe la serie A
	ld de,096c5h		;90f8
	call serie_ff		;90fb   ; serie_ff: Se salta A series acabadas en 0xFF
	ld a,(0d0a3h)		;90fe   ; 0xD0A3 boxes: casilla
	add a,l			;9101
	ld l,a			;9102
	call 0d279h		;9103   ; b48 vram_oculta: Escritura en la pagina que no se ve
boxes_texto2:		; Una casilla
	ld a,(de)			;9106
	inc a			;9107
	jr z,boxes_texto3		;9108   ; boxes_texto3: Fin
	add a,c			;910a
	out (098h),a		;910b   ; a la VRAM
	inc de			;910d
	jr boxes_texto2		;910e   ; boxes_texto2: Una casilla
boxes_texto3:		; Fin
	ei			;9110
	ret			;9111
rellena_colores:		; Las series de colores del panel: direccion, cuantas y color
	ld e,(hl)			;9112
	inc hl			;9113
	ld d,(hl)			;9114
	ld a,d			;9115
	inc a			;9116
	jr z,rellena_colores2		;9117   ; rellena_colores2: Y las casillas de la mediana
	inc hl			;9119
	ld b,(hl)			;911a
	inc hl			;911b
	ld a,(hl)			;911c
	inc hl			;911d
	ex de,hl			;911e   ; cambia DE y HL
	call 0d346h		;911f   ; b48 llena_tercios: El mismo byte en los tres
	ex de,hl			;9122   ; cambia DE y HL
	jr rellena_colores		;9123   ; rellena_colores: Las series de colores del panel
rellena_colores2:		; Y las casillas de la mediana
	ld hl,00058h		;9125
	ld de,047e8h		;9128
	ld b,008h		;912b   ; ocho
	call 0d320h		;912d   ; b48 sube_tercios: Los mismos dibujos en los tres tercios
	ret			;9130

; ----------------------------------------------------------------------
; DATOS l_colores: Direccion, cuantos bytes y que byte, hasta 0xFFFF
;   0x9131..0x916d  (60 bytes)
DATA_l_colores:
	defb 000h,000h,020h,000h	; 9131
	defb 000h,020h,080h,076h	; 9135
	defb 050h,000h,008h,03fh	; 9139
	defb 050h,020h,090h,026h	; 913d
	defb 058h,020h,008h,0a6h	; 9141
	defb 0a0h,020h,020h,0a6h	; 9145
	defb 0e0h,020h,008h,0a6h	; 9149
	defb 0e8h,020h,0a8h,026h	; 914d
	defb 0f0h,020h,010h,05fh	; 9151
	defb 000h,021h,090h,026h	; 9155
	defb 0ffh,0ffh,050h,000h	; 9159
	defb 008h,03fh,050h,020h	; 915d
	defb 090h,026h,058h,020h	; 9161
	defb 008h,0a6h,0a0h,020h	; 9165
	defb 020h,0a6h,0ffh,0ffh	; 9169

; ======================================================================
; CODIGO 0x916d..0x91cb  (94 bytes)
; ======================================================================


boxes_fondo:		; Mientras repara, tapa la ventana
	ld e,020h		;916d
	ld b,017h		;916f
boxes_fondo2:		; Una fila
	call 0d279h		;9171   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld d,00ch		;9174
	xor a			;9176
boxes_fondo3:		; Doce casillas
	out (098h),a		;9177   ; a la VRAM
	dec d			;9179
	jr nz,boxes_fondo3		;917a   ; boxes_fondo3: Doce casillas
	ei			;917c
	add hl,de			;917d
	djnz boxes_fondo2		;917e   ; boxes_fondo2: Una fila
	ret			;9180
boxes_lista:		; Los seis trabajos, y una marca en el que se hace
	ld hl,01882h		;9181
	xor a			;9184
	call boxes_texto		;9185   ; boxes_texto: Escribe la serie A
	ld b,006h		;9188
	ld hl,01962h		;918a
boxes_lista2:		; Uno
	push hl			;918d
	push bc			;918e
	ld a,b			;918f
	call boxes_texto		;9190   ; boxes_texto: Escribe la serie A
	pop bc			;9193
	ld a,(ix+03dh)		;9194   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	sub 006h		;9197
	cp b			;9199
	call z,boxes_marca		;919a   ; boxes_marca: La marca
	pop hl			;919d
	ld de,00020h		;919e
	or a			;91a1   ; sin acarreo
	sbc hl,de		;91a2
	djnz boxes_lista2		;91a4   ; boxes_lista2: Uno
	ret			;91a6
boxes_marca:		; La marca
	dec hl			;91a7
	call 0d279h		;91a8   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld a,010h		;91ab
	add a,c			;91ad
	out (098h),a		;91ae   ; a la VRAM
	ei			;91b0
	ret			;91b1
boxes_rotulo:		; Un rotulo de lado a lado
	push af			;91b2
	ld a,020h		;91b3
	add a,d			;91b5
	ld h,a			;91b6
	ld l,e			;91b7
	ld b,078h		;91b8   ; 120 veces
	ld a,076h		;91ba
	call 0d2c9h		;91bc   ; b48 llena: B veces A en la pagina oculta
	pop af			;91bf
	ld hl,091cbh		;91c0
	or a			;91c3
	jr z,$+42		;91c4
	ld hl,091dbh		;91c6
	jr $+37		;91c9

; ----------------------------------------------------------------------
; DATOS t_pass1: "PASITNFUELBODY>"
;   0x91cb..0x91db  (16 bytes)
DATA_t_pass1:
	defb 050h,041h,053h,049h,054h,04eh,046h,055h,045h,04ch,042h,04fh,044h,059h,03eh,000h	; 91cb  PASITNFUELBODY>.

; ----------------------------------------------------------------------
; DATOS t_pass2: "PASENGITRBKOHG>": las siglas del panel, en columnas
;   0x91db..0x91eb  (16 bytes)
DATA_t_pass2:
	defb 050h,041h,053h,045h,04eh,047h,049h,054h,052h,042h,04bh,04fh,048h,047h,03eh,000h	; 91db  PASENGITRBKOHG>.

; ======================================================================
; CODIGO 0x91eb..0x9233  (72 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ROTULO DE LA POBLACION =====
; ----------------------------------------------------------------------
rotulo:		; El nombre del circuito, letra a letra, con dibujos propios
	call texto_circuito		;91eb   ; texto_circuito: HL, el texto del circuito A
rotulo_letra:		; Una
	ld a,(hl)			;91ee
	cp 03eh		;91ef
	ret c			;91f1
	call rotulo_pinta		;91f2   ; rotulo_pinta: Una letra, a hiragana
	ld a,008h		;91f5
	add a,e			;91f7
	ld e,a			;91f8
	inc hl			;91f9
	jr rotulo_letra		;91fa   ; rotulo_letra: Una
texto_circuito:		; HL, el texto del circuito A
	ld hl,0c041h		;91fc
	add a,a			;91ff   ; x2
	add a,l			;9200   ; HL + A
	ld l,a			;9201
	jr nc,texto_circuito2		;9202   ; texto_circuito2: El puntero
	inc h			;9204
texto_circuito2:		; El puntero
	ld a,(hl)			;9205   ; HL, de la tabla
	inc hl			;9206
	ld h,(hl)			;9207
	ld l,a			;9208
	ret			;9209
rotulo_tramo:		; La poblacion por la que se pasa
	ld l,e			;920a
	ld h,d			;920b
	ld b,030h		;920c   ; 48 veces
	xor a			;920e
	call 0d2c9h		;920f   ; b48 llena: B veces A en la pagina oculta
	ld a,(ix+027h)		;9212   ; +0x27 circuito
	call texto_circuito		;9215   ; texto_circuito: HL, el texto del circuito A
	ld b,001h		;9218
	call salta_nombres		;921a   ; salta_nombres: Se salta B nombres
	dec hl			;921d
	ld c,(hl)			;921e
	dec c			;921f
	inc hl			;9220
	ld a,(ix+03ch)		;9221   ; +0x3C poblacion
	inc a			;9224
	cp c			;9225
	jr z,rotulo_meta		;9226   ; rotulo_meta: Al final, "GOAL"
	ld b,a			;9228
	call salta_nombres		;9229   ; salta_nombres: Se salta B nombres
	jr rotulo_letra		;922c   ; rotulo_letra: Una
rotulo_meta:		; Al final, "GOAL"
	ld hl,09233h		;922e
	jr rotulo_letra		;9231   ; rotulo_letra: Una

; ----------------------------------------------------------------------
; DATOS t_goal: "GOAL" y un 0
;   0x9233..0x9238  (5 bytes)
DATA_t_goal:
	defb 047h,04fh,041h,04ch,02fh	; 9233

; ======================================================================
; CODIGO 0x9238..0x9273  (59 bytes)
; ======================================================================


salta_nombres:		; Se salta B nombres
	ld a,040h		;9238
salta_nombres2:		; Letra a letra
	cp (hl)			;923a
	inc hl			;923b
	jr c,salta_nombres2		;923c   ; salta_nombres2: Letra a letra
	djnz salta_nombres2		;923e   ; salta_nombres2: Letra a letra
	ret			;9240
rotulo_pinta:		; Una letra, a hiragana
	call 0d4e4h		;9241   ; b48 a_hiragana_c: Cambia katakana e hiragana, menos la raya y los dakuten
	push hl			;9244
	cp 0dfh		;9245   ; circulito
	jr nz,rotulo_pinta2		;9247   ; rotulo_pinta2: El dakuten se pinta encima de la letra anterior
	ld hl,0927bh		;9249
	jr rotulo_pinta3		;924c   ; rotulo_pinta3: Sus ocho lineas
rotulo_pinta2:		; El dakuten se pinta encima de la letra anterior
	cp 0deh		;924e   ; dakuten
	jr z,rotulo_pinta4		;9250   ; rotulo_pinta4: Segun la letra que lleve debajo
	call letra_vram		;9252   ; letra_vram: Lee el dibujo de una letra de la VRAM
	ld hl,0d052h		;9255   ; 0xD052 una letra, 8 bytes
rotulo_pinta3:		; Sus ocho lineas
	call sube_letra		;9258   ; sube_letra: Lo escribe
	pop hl			;925b
	ret			;925c
rotulo_pinta4:		; Segun la letra que lleve debajo
	dec hl			;925d
	ld b,a			;925e
	ld a,(hl)			;925f
	cp 0bch		;9260
	ld a,b			;9262
	jr z,rotulo_pinta5		;9263   ; rotulo_pinta5: La `shi` lleva el suyo mas a la derecha
	ld hl,09273h		;9265
	jr rotulo_pinta3		;9268   ; rotulo_pinta3: Sus ocho lineas
rotulo_pinta5:		; La `shi` lleva el suyo mas a la derecha
	ld a,e			;926a
	sub 008h		;926b
	ld e,a			;926d
	ld hl,09283h		;926e
	jr rotulo_pinta3		;9271   ; rotulo_pinta3: Sus ocho lineas

; ----------------------------------------------------------------------
; DATOS dakutens: Tres dibujos de 8 x 8: dakuten, circulito y el de la `shi`
;   0x9273..0x928b  (24 bytes)
DATA_dakutens:
	defb 020h,090h,050h,040h,000h,000h,000h,000h	; 9273   .P@....
	defb 060h,090h,090h,060h,000h,000h,000h,000h	; 927b  `..`....
	defb 0c2h,0c9h,0c5h,0c4h,0c0h,062h,03ch,000h	; 9283  .....b<.

; ======================================================================
; CODIGO 0x928b..0x93e0  (341 bytes)
; ======================================================================


letra_vram:		; Lee el dibujo de una letra de la VRAM
	ld l,a			;928b   ; HL = A
	ld h,000h		;928c
	add hl,hl			;928e   ; x2
	add hl,hl			;928f   ; x4
	add hl,hl			;9290   ; x8
	ld b,008h		;9291   ; ocho
	call 0d2ach		;9293   ; b48 vram_lee_alta: Lectura de los 64 KB de arriba
	ld hl,0d052h		;9296   ; 0xD052 una letra, 8 bytes
letra_vram2:		; Una linea
	in a,(098h)		;9299   ; de la VRAM
	ld (hl),a			;929b
	inc hl			;929c
	djnz letra_vram2		;929d   ; letra_vram2: Una linea
	ret			;929f
sube_letra:		; Lo escribe
	ex de,hl			;92a0   ; cambia DE y HL
	call 0d279h		;92a1   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ex de,hl			;92a4   ; cambia DE y HL
	ld b,008h		;92a5   ; ocho
sube_letra2:		; Una linea
	ld a,(hl)			;92a7
	inc hl			;92a8
	out (098h),a		;92a9   ; a la VRAM
	djnz sube_letra2		;92ab   ; sube_letra2: Una linea
	ret			;92ad

; ----------------------------------------------------------------------
; ===== CARROCERIA Y DESGASTE =====
; ----------------------------------------------------------------------
carroceria:		; La barra de la carroceria: rayas, una por punto
	push hl			;92ae
	exx			;92af   ; cambia de registros
	call unos		;92b0   ; unos: Tantos unos como diga A, repartidos en B, C, D y E
	push bc			;92b3
	ld a,b			;92b4
	ld b,005h		;92b5   ; 5 veces
	call 0d2c9h		;92b7   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;92ba
	add a,l			;92bc
	ld l,a			;92bd
	ld a,c			;92be
	ld b,005h		;92bf   ; 5 veces
	call 0d2c9h		;92c1   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;92c4
	add a,l			;92c6
	ld l,a			;92c7
	ld a,d			;92c8
	ld b,005h		;92c9   ; 5 veces
	call 0d2c9h		;92cb   ; b48 llena: B veces A en la pagina oculta
	ld a,008h		;92ce
	add a,l			;92d0
	ld l,a			;92d1
	ld a,e			;92d2
	ld b,005h		;92d3   ; 5 veces
	call 0d2c9h		;92d5   ; b48 llena: B veces A en la pagina oculta
	pop bc			;92d8
	pop hl			;92d9
	ld a,b			;92da
	call carroceria_borde		;92db   ; carroceria_borde: El borde de cada casilla
	ld a,c			;92de
	call carroceria_borde		;92df   ; carroceria_borde: El borde de cada casilla
	ld a,d			;92e2
	call carroceria_borde		;92e3   ; carroceria_borde: El borde de cada casilla
	ld a,e			;92e6
carroceria_borde:		; El borde de cada casilla
	ex af,af'			;92e7   ; guarda A
	call 0d279h		;92e8   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ex af,af'			;92eb   ; guarda A
	out (098h),a		;92ec   ; a la VRAM
	nop			;92ee   ; tiempo
	out (098h),a		;92ef   ; a la VRAM
	ld a,008h		;92f1
	add a,l			;92f3
	ld l,a			;92f4
	ret			;92f5
unos:		; Tantos unos como diga A, repartidos en B, C, D y E
	ld bc,00000h		;92f6
	ld de,00000h		;92f9
	or a			;92fc
	ret z			;92fd   ; nada que hacer
unos2:		; Uno
	or a			;92fe
	rr b		;92ff
	rr c		;9301
	rr d		;9303
	rr e		;9305
	scf			;9307   ; acarreo
	rr b		;9308
	rr c		;930a
	rr d		;930c
	rr e		;930e
	scf			;9310   ; acarreo
	rr b		;9311
	rr c		;9313
	rr d		;9315
	rr e		;9317
	dec a			;9319
	jr nz,unos2		;931a   ; unos2: Uno
	ret			;931c
desgaste1:		; Las tres luces E, T y B del jugador 1: motor, neumaticos y frenos
	ld a,(0c836h)		;931d   ; 0xC836 J1: desgaste de los frenos
	ld de,02e75h		;9320   ; VRAM 0x2E75
	call luz		;9323   ; luz: Una
desgaste1_b:		; Motor y neumaticos
	ld a,(0c834h)		;9326   ; 0xC834 J1: desgaste del motor
	ld de,02e5dh		;9329   ; VRAM 0x2E5D
	call luz		;932c   ; luz: Una
	ld a,(0c835h)		;932f   ; 0xC835 J1: desgaste de los neumaticos
	ld de,02e65h		;9332   ; VRAM 0x2E65
	ld c,a			;9335
	call luz		;9336   ; luz: Una
	ld a,c			;9339
	ld de,02e6dh		;933a   ; VRAM 0x2E6D
	call luz		;933d   ; luz: Una
	call 07a98h		;9340   ; b0B pierde_control: Con los neumaticos muy gastados
	ret			;9343
desgaste2:		; Las del otro
	ld a,(0c936h)		;9344   ; 0xC936 J2: desgaste de los frenos
	ld de,03775h		;9347   ; VRAM 0x3775
	call luz		;934a   ; luz: Una
	ld a,(0c935h)		;934d   ; 0xC935 J2: desgaste de los neumaticos
	ld de,03765h		;9350   ; VRAM 0x3765
	ld c,a			;9353
	call luz		;9354   ; luz: Una
	ld a,c			;9357
	ld de,0376dh		;9358   ; VRAM 0x376D
	call luz		;935b   ; luz: Una
	call 07a98h		;935e   ; b0B pierde_control: Con los neumaticos muy gastados
	ld a,(0c934h)		;9361   ; 0xC934 J2: desgaste del motor
	ld de,0375dh		;9364   ; VRAM 0x375D
	call luz		;9367   ; luz: Una
	ret			;936a
luz:		; Una: verde, amarilla o roja segun los dos bits de arriba
	rlca			;936b   ; los bits de arriba
	rlca			;936c
	and 003h		;936d   ; 0 a 3
	ld hl,0979bh		;936f
	add a,l			;9372   ; HL + A
	ld l,a			;9373
	jr nc,luz2		;9374   ; luz2: La escribe
	inc h			;9376
luz2:		; La escribe
	ld a,(hl)			;9377
	ex de,hl			;9378   ; cambia DE y HL
	ld b,003h		;9379   ; 3 veces
	call 0d2c9h		;937b   ; b48 llena: B veces A en la pagina oculta
	ret			;937e
gasta_neumatico:		; Lo de cada fila
	ld a,(ix+010h)		;937f   ; +0x10 lo que se gastan los neumaticos
	jr gasta_neumatico3		;9382   ; gasta_neumatico3: Al llegar a 256, uno mas
gasta_derrape:		; Lo de derrapar: segun la velocidad
	ex af,af'			;9384   ; guarda A
	push hl			;9385
	ld hl,(0d000h)		;9386   ; 0xD000 velocidad del que toca
	rl l		;9389
	rl h		;938b
	rl l		;938d
	rl h		;938f
	ld a,h			;9391
	or a			;9392
	jr nz,gasta_derrape2		;9393   ; gasta_derrape2: Suma
	ex af,af'			;9395   ; guarda A
	pop hl			;9396
	ret			;9397
gasta_derrape2:		; Suma
	ex af,af'			;9398   ; guarda A
	add a,h			;9399
	jr nc,gasta_neumatico2		;939a   ; gasta_neumatico2: Lo que toque
	ld h,a			;939c
	call gasta_neumatico4		;939d   ; gasta_neumatico4: Hasta 0xC0
	ld a,h			;93a0
gasta_neumatico2:		; Lo que toque
	pop hl			;93a1
gasta_neumatico3:		; Al llegar a 256, uno mas
	add a,(ix+047h)		;93a2   ; +0x47 neumaticos: fraccion
	ld (ix+047h),a		;93a5   ; +0x47 neumaticos: fraccion
	ret nc			;93a8
gasta_neumatico4:		; Hasta 0xC0
	ld a,(ix+035h)		;93a9   ; +0x35 desgaste de los neumaticos
	inc a			;93ac
	cp 0c0h		;93ad   ; ¿192?
	ret z			;93af
	ld (ix+035h),a		;93b0   ; +0x35 desgaste de los neumaticos
	ret			;93b3
gasta_motor_azar:		; Una de cada 16 veces
	call azar63		;93b4   ; azar63: Azar de 0 a 63
	and 00fh		;93b7   ; 0 a 15
	ret nz			;93b9
gasta_motor:		; El motor, si no esta ya mejorado del todo
	ld a,(ix+063h)		;93ba   ; +0x63 motor que no se gasta
	or a			;93bd
	ret nz			;93be
	ld a,(ix+034h)		;93bf   ; +0x34 desgaste del motor
	inc a			;93c2
	cp 0c0h		;93c3   ; ¿192?
	ret nc			;93c5
	ld (ix+034h),a		;93c6   ; +0x34 desgaste del motor
	ret			;93c9
gasta_frenos:		; Tres de cada cuatro veces
	call azar63		;93ca   ; azar63: Azar de 0 a 63
	and 003h		;93cd   ; 0 a 3
	ret z			;93cf
	ld a,(ix+036h)		;93d0   ; +0x36 desgaste de los frenos
	inc a			;93d3
	cp 0c0h		;93d4   ; ¿192?
	jr nc,frenos_rotos		;93d6   ; frenos_rotos: Rotos
	ld (ix+036h),a		;93d8   ; +0x36 desgaste de los frenos
	ret			;93db
frenos_rotos:		; Rotos: a partir de aqui casi no frena
	ld (ix+05dh),a		;93dc   ; +0x5D frenos rotos
	ret			;93df

; ----------------------------------------------------------------------
; DATOS resto_93e0: Trece bytes que nadie lee
;   0x93e0..0x93ed  (13 bytes)
DATA_resto_93e0:
	defb 0cdh,05fh,08fh,0b7h,020h,0fah,0cdh,075h,08fh,0b7h,020h,0f4h,0c9h	; 93e0  ._.. ..u.. ..

; ======================================================================
; CODIGO 0x93ed..0x9611  (548 bytes)
; ======================================================================


puesto:		; En que puesto va: cuenta los que estan mas lejos
	call 0d279h		;93ed   ; b48 vram_oculta: Escritura en la pagina que no se ve
	ld hl,0c82ah		;93f0   ; 0xC82A J1: posicion (bajo)
	xor a			;93f3
	ex af,af'			;93f4   ; guarda A
	ld a,0d0h		;93f5
puesto2:		; Uno
	ex af,af'			;93f7   ; guarda A
	ld e,(hl)			;93f8
	inc l			;93f9
	ld d,(hl)			;93fa
	or a			;93fb
	ex de,hl			;93fc   ; cambia DE y HL
	sbc hl,bc		;93fd
	jr c,puesto3		;93ff   ; puesto3: El siguiente
	inc a			;9401
puesto3:		; El siguiente
	ex de,hl			;9402   ; cambia DE y HL
	dec l			;9403
	inc h			;9404
	ex af,af'			;9405   ; guarda A
	cp h			;9406
	jr nz,puesto2		;9407   ; puesto2: Uno
	ex af,af'			;9409   ; guarda A
	add a,0e6h		;940a   ; a cifra del panel
	out (098h),a		;940c   ; a la VRAM
	ei			;940e
	ret			;940f

; ----------------------------------------------------------------------
; ===== PANTALLA DE LA PARRILLA =====
; ----------------------------------------------------------------------
parrilla:		; Numero de carrera, circuito, salida y llegada, areas de servicio y los ocho de la parrilla
	ld a,004h		;9410
	call 0d381h		;9412   ; b48 pon_pagina: Las siete parejas de la pagina A
	call 0d4d1h		;9415   ; b48 borra_letras: La pantalla de la parrilla, a espacios
	ld a,020h		;9418
	ld (0d4f4h),a		;941a   ; 0xD4F4 0x20: hiragana; 0: tal cual
	ld a,(0d002h)		;941d   ; 0xD002 carrera, 0 a 15
	call circuito_de		;9420   ; circuito_de: Que circuito es la carrera A
	call texto_circuito_de		;9423   ; texto_circuito_de: DE, el texto del circuito
	ld hl,01863h		;9426
	call escribe		;9429   ; escribe: Hasta la barra, un 0 o un codigo
	push de			;942c
	ld a,012h		;942d   ; rotulo 18
	call rotulo_c		;942f   ; rotulo_c: El rotulo A de los de b0B
	pop de			;9432
	ld a,(de)			;9433
	push af			;9434
	inc de			;9435
	ld hl,018a3h		;9436
	ld a,020h		;9439
	ld (0d4f4h),a		;943b   ; 0xD4F4 0x20: hiragana; 0: tal cual
	call escribe		;943e   ; escribe: Hasta la barra, un 0 o un codigo
	push de			;9441
	ld a,013h		;9442   ; rotulo 19
	call rotulo_c		;9444   ; rotulo_c: El rotulo A de los de b0B
	pop de			;9447
	pop af			;9448
	push hl			;9449
	sub 002h		;944a
	ld b,a			;944c
	ld hl,01925h		;944d
parrilla_pits:		; Las de en medio
	inc de			;9450
	push hl			;9451
	push bc			;9452
	call escribe		;9453   ; escribe: Hasta la barra, un 0 o un codigo
	pop bc			;9456
	pop hl			;9457
	ld a,040h		;9458
	add a,l			;945a   ; HL + A
	ld l,a			;945b
	jr nc,parrilla_pits2		;945c   ; parrilla_pits2: La siguiente
	inc h			;945e
parrilla_pits2:		; La siguiente
	djnz parrilla_pits		;945f   ; parrilla_pits: Las de en medio
	inc de			;9461
	pop hl			;9462
	call escribe		;9463   ; escribe: Hasta la barra, un 0 o un codigo
	xor a			;9466
	ld (0d4f4h),a		;9467   ; 0xD4F4 0x20: hiragana; 0: tal cual
	ld hl,01830h		;946a
	ld a,010h		;946d   ; rotulo 16
	call rotulo_c		;946f   ; rotulo_c: El rotulo A de los de b0B
	ld hl,01823h		;9472
	ld a,011h		;9475   ; rotulo 17
	call rotulo_c		;9477   ; rotulo_c: El rotulo A de los de b0B
	ld a,(0d002h)		;947a   ; 0xD002 carrera, 0 a 15
	call rotulo_c		;947d   ; rotulo_c: El rotulo A de los de b0B
	ld hl,018e3h		;9480
	ld a,014h		;9483   ; rotulo 20
	call rotulo_c		;9485   ; rotulo_c: El rotulo A de los de b0B
	ld hl,01a52h		;9488
	ld b,008h		;948b   ; ocho
parrilla_numeros:		; Del 1 al 8
	ld a,b			;948d
	dec a			;948e
	push bc			;948f
	push hl			;9490
	call rotulo_c		;9491   ; rotulo_c: El rotulo A de los de b0B
	pop hl			;9494
	ld bc,00040h		;9495
	or a			;9498   ; sin acarreo
	sbc hl,bc		;9499
	pop bc			;949b
	djnz parrilla_numeros		;949c   ; parrilla_numeros: Del 1 al 8
	xor a			;949e
	ld bc,00840h		;949f
	ld hl,01894h		;94a2
parrilla_pilotos:		; Los ocho
	push af			;94a5
	push bc			;94a6
	call piloto_en		;94a7   ; piloto_en: Que piloto hay en el puesto A
	push hl			;94aa
	call nombre_de		;94ab   ; nombre_de: El nombre del piloto C
	pop hl			;94ae
	pop bc			;94af
	ld a,c			;94b0
	add a,l			;94b1   ; HL + A
	ld l,a			;94b2
	jr nc,parrilla_pilotos2		;94b3   ; parrilla_pilotos2: El siguiente
	inc h			;94b5
parrilla_pilotos2:		; El siguiente
	pop af			;94b6
	inc a			;94b7
	djnz parrilla_pilotos		;94b8   ; parrilla_pilotos: Los ocho
	ld a,020h		;94ba
	ld (0d4f4h),a		;94bc   ; 0xD4F4 0x20: hiragana; 0: tal cual
	call 0d371h		;94bf   ; b48 enciende: La enciende
	ret			;94c2
texto_circuito_de:		; DE, el texto del circuito
	ex de,hl			;94c3   ; cambia DE y HL
	call texto_circuito		;94c4   ; texto_circuito: HL, el texto del circuito A
	ex de,hl			;94c7   ; cambia DE y HL
	ret			;94c8
rotulo_c:		; El rotulo A de los de b0B:7F70
	ld de,07f70h		;94c9
	or a			;94cc
	jr z,escribe		;94cd   ; escribe: Hasta la barra, un 0 o un codigo
	ld b,a			;94cf
rotulo_c2:		; Los de antes
	ld a,(de)			;94d0
	inc de			;94d1
	cp 02fh		;94d2   ; ¿la barra?
	jr z,rotulo_c3		;94d4   ; rotulo_c3: Ya
	cp 00ah		;94d6
	jr nc,rotulo_c2		;94d8   ; rotulo_c2: Los de antes
rotulo_c3:		; Ya
	djnz rotulo_c2		;94da   ; rotulo_c2: Los de antes
escribe:		; Hasta la barra, un 0 o un codigo
	ld a,(de)			;94dc
	or a			;94dd
	ret z			;94de   ; nada que hacer
	cp 02fh		;94df   ; ¿la barra?
	ret z			;94e1
	cp 00ah		;94e2
	ret c			;94e4
	call letra_c		;94e5   ; letra_c: Una letra
	jr escribe		;94e8   ; escribe: Hasta la barra, un 0 o un codigo
azar_c:		; Azar por debajo de B, con el registro R. Nadie la llama desde aqui
	push bc			;94ea
	ld b,a			;94eb
	ld a,(0d023h)		;94ec   ; 0xD023 semilla del azar
	rrca			;94ef
	ld c,a			;94f0
	ld a,r		;94f1   ; azar
	dec a			;94f3
	xor c			;94f4
azar_c2:		; Parte por dos hasta que quepa
	cp b			;94f5
	jr c,azar_c3		;94f6   ; azar_c3: Y guarda
	rra			;94f8   ; de bit en bit
	jr azar_c2		;94f9   ; azar_c2: Parte por dos hasta que quepa
azar_c3:		; Y guarda
	ld (0d023h),a		;94fb   ; 0xD023 semilla del azar
	pop bc			;94fe
	ret			;94ff
puesto_de:		; En que puesto esta el piloto A
	ld c,000h		;9500
	ld hl,0d05ah		;9502   ; 0xD05A la clasificacion: ocho pilotos
puesto_de2:		; Lo busca
	cp (hl)			;9505
	jr z,puesto_de3		;9506   ; puesto_de3: En A
	inc hl			;9508
	inc c			;9509
	jr puesto_de2		;950a   ; puesto_de2: Lo busca
puesto_de3:		; En A
	ld a,c			;950c
	ret			;950d
piloto_en:		; Que piloto hay en el puesto A
	ld de,0d05ah		;950e   ; 0xD05A la clasificacion: ocho pilotos
	add a,e			;9511
	ld e,a			;9512
	ld a,(de)			;9513
	ld c,a			;9514
	ret			;9515
azar63:		; Azar de 0 a 63
	push bc			;9516
	ld a,(0d023h)		;9517   ; 0xD023 semilla del azar
	ld b,a			;951a
	rrca			;951b
	ld c,a			;951c
	ld a,r		;951d   ; azar
	dec a			;951f
	xor c			;9520
	and 03fh		;9521
	cp b			;9523
	jr nz,azar63_b		;9524   ; azar63_b: Lo guarda
	xor (hl)			;9526
azar63_b:		; Lo guarda
	ld (0d023h),a		;9527   ; 0xD023 semilla del azar
	pop bc			;952a
	ret			;952b
espera_boton:		; Espera a que aprieten; en la demostracion, un rato
	ld a,(0c70bh)		;952c   ; 0xC70B modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion
	cp 003h		;952f
	jp z,espera16		;9531   ; espera16: Dieciseis esperas
	call mando_carrera		;9534   ; mando_carrera: El mando del jugador 1
	or a			;9537
	jr z,espera_boton		;9538   ; espera_boton: Espera a que aprieten
	ret			;953a

; ----------------------------------------------------------------------
; ===== DATOS DE CADA COCHE =====
; ----------------------------------------------------------------------
formas_de:		; Los sprites del equipo A, 0xC0 bytes
	push de			;953b
	ld de,000c0h		;953c
	ld hl,00000h		;953f
	rrca			;9542
	and 07fh		;9543
	jr z,formas_de3		;9545   ; formas_de3: Desde 4000
	ld b,a			;9547
formas_de2:		; Uno mas
	add hl,de			;9548
	djnz formas_de2		;9549   ; formas_de2: Uno mas
formas_de3:		; Desde 4000
	ld de,04000h		;954b
	add hl,de			;954e
	ld bc,000c0h		;954f
	or a			;9552
	pop de			;9553
	ret			;9554
colores_de:		; Los colores, 0x60 bytes
	push de			;9555
	ld de,00060h		;9556
	ld hl,00000h		;9559
	rrca			;955c
	and 07fh		;955d
	jr z,colores_de3		;955f   ; colores_de3: Desde 4B00
	ld b,a			;9561
colores_de2:		; Uno mas
	add hl,de			;9562
	djnz colores_de2		;9563   ; colores_de2: Uno mas
colores_de3:		; Desde 4B00
	ld de,04b00h		;9565
	add hl,de			;9568
	ld bc,00060h		;9569
	pop de			;956c
	ret			;956d
ficha_rival:		; La ficha de DE
	push de			;956e
	pop ix		;956f
ficha_piloto:		; Velocidad maxima, aceleraciones, cambio y curvas del piloto A, a la ficha
	ld a,(ix+000h)		;9571   ; +0x00 piloto, 0 a 23
	ld (ix+012h),d		;9574   ; +0x12 su ficha
	ld hl,09611h		;9577
	add a,a			;957a   ; x2
	add a,l			;957b   ; HL + A
	ld l,a			;957c
	jr nc,ficha_piloto2		;957d   ; ficha_piloto2: La maxima
	inc h			;957f
ficha_piloto2:		; La maxima
	ld a,(hl)			;9580
	ld (ix+00ah),a		;9581   ; +0x0A maxima (BCD, bajo)
	inc hl			;9584
	ld a,(hl)			;9585
	ld (ix+00bh),a		;9586   ; +0x0B maxima (BCD, alto)
	ld hl,09659h		;9589
	add a,a			;958c   ; x2
	add a,l			;958d   ; HL + A
	ld l,a			;958e
	jr nc,ficha_piloto3		;958f   ; ficha_piloto3: La del cambio
	inc h			;9591
ficha_piloto3:		; La del cambio
	ld a,(hl)			;9592
	ld (ix+060h),a		;9593   ; +0x60 velocidad del cambio (bajo)
	inc hl			;9596
	ld a,(hl)			;9597
	ld (ix+061h),a		;9598   ; +0x61 velocidad del cambio (alto)
	ld a,(ix+000h)		;959b   ; +0x00 piloto, 0 a 23
	ld hl,09641h		;959e
	add a,l			;95a1   ; HL + A
	ld l,a			;95a2
	jr nc,ficha_piloto4		;95a3   ; ficha_piloto4: Aceleracion y sitio de la pista
	inc h			;95a5
ficha_piloto4:		; Aceleracion y sitio de la pista
	ld a,(hl)			;95a6
	and 00fh		;95a7   ; 0 a 15
	ld (ix+009h),a		;95a9   ; +0x09 aceleracion
	ld a,(hl)			;95ac
	and 0f0h		;95ad   ; los cuatro bits de arriba
	rrca			;95af   ; entre 4
	rrca			;95b0
	sub 014h		;95b1
	ld (ix+05fh),a		;95b3   ; +0x5F lado al que va
	ld a,(ix+000h)		;95b6   ; +0x00 piloto, 0 a 23
	ld hl,09689h		;95b9
	add a,l			;95bc   ; HL + A
	ld l,a			;95bd
	jr nc,ficha_piloto5		;95be   ; ficha_piloto5: La otra aceleracion
	inc h			;95c0
ficha_piloto5:		; La otra aceleracion
	ld a,(hl)			;95c1
	ld (ix+062h),a		;95c2   ; +0x62 aceleracion en corto
	ld a,(ix+000h)		;95c5   ; +0x00 piloto, 0 a 23
	and 0feh		;95c8
	ld hl,0c061h		;95ca
	add a,l			;95cd   ; HL + A
	ld l,a			;95ce
	jr nc,ficha_piloto6		;95cf   ; ficha_piloto6: Puntero a los cuatro numeros del equipo
	inc h			;95d1
ficha_piloto6:		; Puntero a los cuatro numeros del equipo
	ld a,(hl)			;95d2
	inc hl			;95d3
	ld h,(hl)			;95d4
	add a,010h		;95d5
	ld l,a			;95d7
	jr nc,ficha_piloto7		;95d8   ; ficha_piloto7: GAS.C, cuanto dura un punto de gasolina
	inc h			;95da
ficha_piloto7:		; GAS.C, cuanto dura un punto de gasolina; PIT.T, lo que tarda cada arreglo; B.D partido por ocho y menos ocho, la carroceria
	ld a,(hl)			;95db
	or a			;95dc
	ld (ix+021h),a		;95dd   ; +0x21 gasolina: cuenta
	ld (ix+022h),a		;95e0   ; +0x22 gasolina: consumo
	inc hl			;95e3
	ld a,(hl)			;95e4
	sub 07dh		;95e5
	rrca			;95e7   ; entre 4
	rrca			;95e8
	and 00fh		;95e9   ; 0 a 15
	ld c,a			;95eb
	ld a,010h		;95ec
	sub c			;95ee
	ld (ix+004h),a		;95ef   ; +0x04 lo que tarda en boxes
	inc hl			;95f2
	ld a,(hl)			;95f3
	rrca			;95f4   ; entre 8
	rrca			;95f5
	rrca			;95f6
	sub 008h		;95f7
	ld (ix+005h),a		;95f9   ; +0x05 carroceria entera
	ld a,005h		;95fc
	ld (ix+00ch),a		;95fe   ; +0x0C paso del volante
	ld a,(ix+000h)		;9601   ; +0x00 piloto, 0 a 23
	call puesto_de		;9604   ; puesto_de: En que puesto esta el piloto A
	ld (ix+002h),a		;9607   ; +0x02 puesto de salida
	call equis_parrilla		;960a   ; equis_parrilla: Pares a un lado e impares al otro
	ld (ix+011h),a		;960d   ; +0x11 X en la pista
	ret			;9610

; ----------------------------------------------------------------------
; DATOS maximas: La maxima de cada piloto, en BCD: de 290 a 319 km/h
;   0x9611..0x9641  (48 bytes)
DATA_maximas:
	defw 00318h,00315h,00305h,00307h,00310h,00309h,00305h,00301h,00293h,00290h,00292h,00290h	; 9611
	defw 00301h,00299h,00308h,00306h,00294h,00292h,00294h,00292h,00319h,00317h,00303h,00301h	; 9629

; ----------------------------------------------------------------------
; DATOS aceleraciones: Aceleracion por encima del cambio, y por que lado de la
;   pista le gusta ir
;   0x9641..0x9659  (24 bytes)
DATA_aceleraciones:
	defb 0a6h,0e7h,0a7h,0e9h,0a7h,067h,0a7h,066h,067h,066h,067h,067h	; 9641  .....g.fgfgg
	defb 0a7h,0a8h,0e9h,067h,0e7h,067h,067h,068h,0e9h,068h,0e9h,0a6h	; 964d  ...g.ggh.h..

; ----------------------------------------------------------------------
; DATOS cambios: A que velocidad deja de acelerar tanto
;   0x9659..0x9689  (48 bytes)
DATA_cambios:
	defw 00210h,00130h,00120h,00110h,00180h,00110h,00130h,00120h,00120h,00125h,00126h,00146h	; 9659
	defw 00142h,00132h,00188h,00176h,00112h,00129h,00122h,00129h,00110h,00110h,00123h,00129h	; 9671

; ----------------------------------------------------------------------
; DATOS aceleraciones2: Aceleracion por debajo
;   0x9689..0x96a1  (24 bytes)
DATA_aceleraciones2:
	defb 016h,015h,014h,018h,014h,014h,014h,012h,014h,012h,014h,014h	; 9689  ............
	defb 014h,014h,014h,012h,012h,011h,014h,014h,017h,015h,016h,014h	; 9695  ............

; ----------------------------------------------------------------------
; DATOS p_pistas: Donde empieza cada circuito en la VRAM alta (modulos 0C y
;   0D)
;   0x96a1..0x96c5  (36 bytes)
DATA_p_pistas:
	defw 04000h,042e8h,048dch,04caeh,05362h,0584bh,05a7ch,05cb9h	; 96a1
	defw 061f9h,0647eh,067a5h,06aa2h,06dd8h,070e4h,07495h,07876h	; 96b1
	defw 07c90h,07c90h	; 96c1

; ----------------------------------------------------------------------
; DATOS t_boxes: Los rotulos de los boxes, en casillas, hasta 0xFF
;   0x96c5..0x96f3  (46 bytes)
DATA_t_boxes:
	defb 001h,004h,005h,000h,004h,006h,0ffh,007h,008h,009h,00ah,0ffh,00bh,00ch,00dh,00eh	; 96c5  ................
	defb 0ffh,004h,005h,006h,007h,005h,004h,0ffh,008h,007h,009h,004h,0ffh,00ah,009h,004h	; 96d5  ................
	defb 002h,00bh,0ffh,005h,007h,008h,009h,00ch,0ffh,001h,002h,003h,003h,0ffh	; 96e5  ..............

; ----------------------------------------------------------------------
; DATOS fila_salida: Las 24 primeras filas de la pista, su X y el resto: lo
;   que hay antes de la linea
;   0x96f3..0x973b  (72 bytes)
DATA_fila_salida:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 96f3  ........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 970b  ........................
	defb 004h,005h,006h,007h,004h,005h,006h,007h,004h,005h,006h,007h,004h,005h,006h,007h,004h,005h,006h,007h,004h,005h,006h,007h	; 9723  ........................

; ----------------------------------------------------------------------
; DATOS pal_carrera: Tres paletas: normal, oscura y con nieve; b0B:7790 dice
;   cual lleva cada circuito
;   0x973b..0x979b  (96 bytes)
DATA_pal_carrera:
	defb 000h,000h,005h,006h,000h,005h,027h,002h,007h,000h,000h,003h,023h,002h,077h,007h,000h,007h,070h,005h,055h,005h,060h,006h,070h,000h,060h,000h,004h,000h,000h,000h	; 973b  ......'.....#.w...p.U.`.p.`.....
	defb 000h,000h,004h,005h,000h,004h,016h,001h,006h,000h,000h,002h,012h,001h,066h,006h,000h,007h,060h,004h,044h,004h,050h,005h,060h,000h,050h,000h,003h,000h,000h,000h	; 975b  ..............f...`.D.P.`.P.....
	defb 000h,000h,005h,006h,077h,007h,027h,002h,007h,000h,000h,003h,023h,002h,077h,007h,000h,007h,070h,005h,055h,005h,060h,006h,070h,000h,060h,000h,004h,000h,000h,000h	; 977b  ....w.'.....#.w...p.U.`.p.`.....

; ----------------------------------------------------------------------
; DATOS l_luces: Los colores de las luces
;   0x979b..0x97a1  (6 bytes)
DATA_l_luces:
	defb 050h,0b0h,0c0h,000h,080h,001h	; 979b

; ----------------------------------------------------------------------
; DATOS v_sprites: Los sprites de los dos jugadores y el sitio de los demas
;   0x97a1..0x9821  (128 bytes)
DATA_v_sprites:
	defb 076h,0c8h,000h,000h	; 97a1
	defb 076h,028h,0c0h,000h	; 97a5
	defb 000h,000h,000h,000h	; 97a9
	defb 000h,000h,000h,000h	; 97ad
	defb 000h,000h,000h,000h	; 97b1
	defb 000h,000h,000h,000h	; 97b5
	defb 000h,000h,000h,000h	; 97b9
	defb 000h,000h,000h,000h	; 97bd
	defb 000h,000h,000h,000h	; 97c1
	defb 000h,000h,000h,000h	; 97c5
	defb 000h,000h,000h,000h	; 97c9
	defb 000h,000h,000h,000h	; 97cd
	defb 000h,000h,000h,000h	; 97d1
	defb 000h,000h,000h,000h	; 97d5
	defb 000h,000h,000h,000h	; 97d9
	defb 000h,000h,000h,000h	; 97dd
	defb 000h,000h,000h,000h	; 97e1
	defb 000h,000h,000h,000h	; 97e5
	defb 000h,000h,000h,000h	; 97e9
	defb 000h,000h,000h,000h	; 97ed
	defb 000h,000h,000h,000h	; 97f1
	defb 000h,000h,000h,000h	; 97f5
	defb 000h,000h,000h,000h	; 97f9
	defb 000h,000h,000h,000h	; 97fd
	defb 000h,000h,000h,000h	; 9801
	defb 000h,000h,000h,000h	; 9805
	defb 000h,000h,000h,000h	; 9809
	defb 000h,000h,000h,000h	; 980d
	defb 000h,000h,000h,000h	; 9811
	defb 000h,000h,000h,000h	; 9815
	defb 000h,000h,000h,000h	; 9819
	defb 000h,000h,000h,000h	; 981d

; ======================================================================
; CODIGO 0x9821..0x9a75  (596 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== GOLPES =====
; ----------------------------------------------------------------------
golpe:		; Un toque: tres cuadros apartandose, un punto menos de carroceria y, a veces, los frenos
	ld a,(ix+05bh)		;9821   ; +0x5B ya ha tocado
	or a			;9824
	call nz,golpe_lado		;9825   ; golpe_lado: Hacia donde sale
	ld a,(ix+03dh)		;9828   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	or a			;982b
	ret nz			;982c
	ld a,001h		;982d
	ld (ix+03dh),a		;982f   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,003h		;9832
	ld (ix+03eh),a		;9834   ; +0x3E cuadros que le quedan
	ld a,(ix+028h)		;9837   ; ¿le queda carroceria?
	or a			;983a
	jr z,golpe_fin		;983b   ; golpe_fin: Sin carroceria
	dec a			;983d
	ld (ix+028h),a		;983e   ; +0x28 carroceria
	jr z,golpe_fin		;9841   ; golpe_fin: Sin carroceria
	ld b,a			;9843   ; uno de cada tantos, segun la que queda
	call azar_c		;9844   ; azar_c: Azar por debajo de B, con el registro R. Nadie la llama desde aqui
	dec a			;9847
	ret nz			;9848
	ld a,(ix+036h)		;9849   ; +0x36 desgaste de los frenos
	add a,020h		;984c
	cp 0c0h		;984e   ; ¿192?
	jr nc,golpe_frenos		;9850   ; golpe_frenos: Frenos rotos
	ld (ix+036h),a		;9852   ; +0x36 desgaste de los frenos
	ret			;9855
golpe_frenos:		; Frenos rotos
	ld (ix+05dh),a		;9856   ; +0x5D frenos rotos
	ret			;9859
golpe_fin:		; Sin carroceria: fuera de la carrera
	inc a			;985a
	ld (ix+051h),a		;985b   ; +0x51 fuera de carrera
	ret			;985e
golpe_lado:		; Hacia donde sale: lo contrario de la pared
	ld a,(ix+03fh)		;985f   ; +0x3F tipo de fila que pisa
	ld hl,063c9h		;9862
	add a,l			;9865   ; HL + A
	ld l,a			;9866
	jr nc,golpe_lado2		;9867   ; golpe_lado2: El centro de la pista, segun la fila
	inc h			;9869
golpe_lado2:		; El centro de la pista, segun la fila
	ld a,(hl)			;986a
	srl a		;986b
	and 078h		;986d
	ld c,a			;986f
	ld a,(hl)			;9870
	and 00fh		;9871   ; 0 a 15
	srl a		;9873
	add a,(ix+040h)		;9875   ; +0x40 X de esa fila
	sub 004h		;9878
	add a,a			;987a   ; x2
	add a,a			;987b   ; x4
	add a,a			;987c   ; x8
	add a,c			;987d
	ld c,a			;987e
	ld a,(ix+011h)		;987f   ; +0x11 X en la pista
	cp c			;9882
	jr c,golpe_lado3		;9883   ; golpe_lado3: A la derecha
	ld a,021h		;9885
	ld (ix+043h),a		;9887   ; +0x43 mando
	ret			;988a
golpe_lado3:		; A la derecha
	ld a,024h		;988b
	ld (ix+043h),a		;988d   ; +0x43 mando
	ret			;9890

; ----------------------------------------------------------------------
; ===== BOXES =====
; ----------------------------------------------------------------------
boxes:		; Segun el paso: 1 aparta, 2 entra, 3 busca sitio, 4 aparca, 5 endereza, 6 para, 7 gasolina, 8 carroceria, 9 motor, 10 neumaticos, 11 frenos, 12 nitro y 13 acaba
	dec a			;9891
	jp z,07f1ch		;9892   ; b0B aparta_cuenta: 1
	dec a			;9895
	jp z,boxes_entra		;9896   ; boxes_entra: 2
	dec a			;9899
	jp z,boxes_sitio		;989a   ; boxes_sitio: 3
	dec a			;989d
	jp z,boxes_aparca		;989e   ; boxes_aparca: 4
	dec a			;98a1
	jp z,boxes_recto		;98a2   ; boxes_recto: 5
	dec a			;98a5
	jp z,boxes_para		;98a6   ; boxes_para: 6
	dec a			;98a9
	jp z,boxes_gasolina		;98aa   ; boxes_gasolina: 7
	dec a			;98ad
	jp z,boxes_carroceria		;98ae   ; boxes_carroceria: 8
	dec a			;98b1
	jp z,boxes_motor		;98b2   ; boxes_motor: 9
	dec a			;98b5
	jp z,boxes_neumaticos		;98b6   ; boxes_neumaticos: 10
	dec a			;98b9
	jp z,boxes_frenos		;98ba   ; boxes_frenos: 11
	dec a			;98bd
	jp z,boxes_nitro		;98be   ; boxes_nitro: 12
	dec a			;98c1
	jp z,boxes_acaba		;98c2   ; boxes_acaba: Quita la lista
	ld hl,0915bh		;98c5
	call rellena_colores		;98c8   ; rellena_colores: Las series de colores del panel
	xor a			;98cb
	ld (ix+03dh),a		;98cc   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;98cf
boxes_acaba:		; Quita la lista
	ld hl,0915bh		;98d0
	call rellena_colores		;98d3   ; rellena_colores: Las series de colores del panel
	inc (ix+03dh)		;98d6   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;98d9
boxes_entra:		; 2: se mete en el carril
	call boxes_carril		;98da   ; boxes_carril: Hacia donde queda el carril
	xor a			;98dd
	ld (ix+024h),a		;98de   ; +0x24 nitro en marcha
	ld a,(ix+040h)		;98e1   ; +0x40 X de esa fila
	sub 003h		;98e4
	ld c,a			;98e6
	ld a,(ix+011h)		;98e7   ; +0x11 X en la pista
	rrca			;98ea   ; entre 8
	rrca			;98eb
	rrca			;98ec
	and 01fh		;98ed   ; 0 a 31
	cp c			;98ef
	jr c,boxes_entra2		;98f0   ; boxes_entra2: Ya esta dentro
	ld a,001h		;98f2
	or b			;98f4
	ld (ix+043h),a		;98f5   ; +0x43 mando
	ret			;98f8
boxes_entra2:		; Ya esta dentro
	inc (ix+03dh)		;98f9   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,030h		;98fc
	and b			;98fe
	ld (ix+043h),a		;98ff   ; +0x43 mando
	ret			;9902
boxes_carril:		; Hacia donde queda el carril
	call boxes_freno		;9903   ; boxes_freno: Por el carril no se pasa del limite de 979F
	ld hl,079a8h		;9906
	ld a,(ix+03fh)		;9909   ; +0x3F tipo de fila que pisa
	sub 050h		;990c
	add a,l			;990e   ; HL + A
	ld l,a			;990f
	jr nc,boxes_carril2		;9910   ; boxes_carril2: Segun la fila
	inc h			;9912
boxes_carril2:		; Segun la fila
	ld e,(hl)			;9913
	ld a,(ix+040h)		;9914   ; +0x40 X de esa fila
	add a,e			;9917
	ld e,a			;9918
	ld a,(0d019h)		;9919   ; 0xD019 ventana: X
	rrca			;991c   ; entre 8
	rrca			;991d
	rrca			;991e
	and 01fh		;991f   ; 0 a 31
	add a,006h		;9921
	cp e			;9923
	ret c			;9924
	inc b			;9925
	ret			;9926
boxes_sitio:		; 3: hasta su plaza, que depende del puesto de salida
	call boxes_freno		;9927   ; boxes_freno: Por el carril no se pasa del limite de 979F
	ld a,b			;992a
	ld (ix+043h),a		;992b   ; +0x43 mando
	ld l,(ix+02ah)		;992e   ; +0x2A posicion (bajo)
	ld h,(ix+02bh)		;9931   ; +0x2B posicion (alto)
	ld e,(ix+041h)		;9934   ; +0x41 final del area (bajo)
	ld d,(ix+042h)		;9937   ; +0x42 final del area (alto)
	or a			;993a   ; sin acarreo
	sbc hl,de		;993b
	ret c			;993d
	ld a,(ix+003h)		;993e   ; +0x03 puesto de salida, 2
	or a			;9941
	jr z,boxes_sitio2		;9942   ; boxes_sitio2: Ha llegado
	add a,a			;9944   ; x2
	add a,a			;9945   ; x4
	add a,a			;9946   ; x8
	add a,a			;9947   ; x2
	add a,a			;9948   ; x4
	cp l			;9949
	ret nc			;994a
boxes_sitio2:		; Ha llegado
	inc (ix+03dh)		;994b   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,001h		;994e
	ld (ix+043h),a		;9950   ; +0x43 mando
	ld a,008h		;9953
	ld (ix+03eh),a		;9955   ; +0x3E cuadros que le quedan
	ret			;9958
boxes_aparca:		; 4: se mete en la P
	ld hl,(0d000h)		;9959   ; 0xD000 velocidad del que toca
	ld de,00080h		;995c
	or a			;995f   ; sin acarreo
	sbc hl,de		;9960
	jr c,boxes_aparca2		;9962   ; boxes_aparca2: A 80 como mucho
	ld (0d000h),de		;9964   ; 0xD000 velocidad del que toca
boxes_aparca2:		; A 80 como mucho
	ld a,(ix+040h)		;9968   ; +0x40 X de esa fila
	sub 004h		;996b
	jr nc,boxes_aparca3		;996d   ; boxes_aparca3: Hacia la izquierda
	xor a			;996f
boxes_aparca3:		; Hacia la izquierda
	ld c,a			;9970
	ld a,(0d019h)		;9971   ; 0xD019 ventana: X
	rrca			;9974   ; entre 8
	rrca			;9975
	rrca			;9976
	and 01fh		;9977   ; 0 a 31
	cp c			;9979
	jr c,boxes_aparca5		;997a   ; boxes_aparca5: Recto
	ld a,001h		;997c
boxes_aparca4:		; Ocho cuadros
	ld (ix+043h),a		;997e   ; +0x43 mando
	dec (ix+03eh)		;9981   ; +0x3E cuadros que le quedan
	ret nz			;9984
	inc (ix+03dh)		;9985   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;9988
boxes_aparca5:		; Recto
	xor a			;9989
	jr boxes_aparca4		;998a   ; boxes_aparca4: Ocho cuadros
boxes_recto:		; 5: endereza las ruedas
	inc (ix+03dh)		;998c   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,002h		;998f
	ld a,028h		;9991
	ld (ix+00dh),a		;9993   ; +0x0D angulo: 0x28, recto
	xor a			;9996
	ld (ix+043h),a		;9997   ; +0x43 mando
	ret			;999a
boxes_para:		; 6: parado del todo
	ld a,(ix+011h)		;999b   ; +0x11 X en la pista
	or 004h		;999e
	ld (ix+011h),a		;99a0   ; +0x11 X en la pista
	xor a			;99a3
	ld (ix+007h),a		;99a4   ; +0x07 velocidad (BCD, bajo)
	ld (ix+008h),a		;99a7   ; +0x08 velocidad (BCD, alto)
	ld (ix+029h),a		;99aa   ; +0x29 posicion, fraccion
	ld (ix+043h),a		;99ad   ; +0x43 mando
	ld (ix+024h),a		;99b0   ; +0x24 nitro en marcha
	ld (ix+025h),a		;99b3   ; +0x25 lo que suma el nitro
	ld a,028h		;99b6
	ld (ix+00dh),a		;99b8   ; +0x0D angulo: 0x28, recto
	inc (ix+03dh)		;99bb   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;99be
boxes_gasolina:		; 7: dos puntos por cuadro, hasta 44
	ld a,(ix+020h)		;99bf   ; +0x20 gasolina
	add a,002h		;99c2
	cp 02dh		;99c4
	jr c,boxes_gasolina2		;99c6   ; boxes_gasolina2: La guarda
	inc (ix+03dh)		;99c8   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,02ch		;99cb
boxes_gasolina2:		; La guarda
	ld (ix+020h),a		;99cd   ; +0x20 gasolina
	ret			;99d0
boxes_carroceria:		; 8: un punto cada tantos cuadros, segun PIT.T
	ld a,(ix+03eh)		;99d1   ; +0x3E cuadros que le quedan
	or a			;99d4
	jr z,boxes_carroceria2		;99d5   ; boxes_carroceria2: El plazo
	dec a			;99d7
	ld (ix+03eh),a		;99d8   ; +0x3E cuadros que le quedan
	ret			;99db
boxes_carroceria2:		; El plazo
	ld a,(ix+004h)		;99dc   ; +0x04 lo que tarda en boxes
	rra			;99df   ; de bit en bit
	and 00fh		;99e0   ; 0 a 15
	ld (ix+03eh),a		;99e2   ; +0x3E cuadros que le quedan
	ld a,(ix+028h)		;99e5   ; +0x28 carroceria
	cp (ix+005h)		;99e8   ; +0x05 carroceria entera
	jr nc,boxes_carroceria3		;99eb   ; boxes_carroceria3: Entera
	inc a			;99ed
	ld (ix+028h),a		;99ee   ; +0x28 carroceria
	ret			;99f1
boxes_carroceria3:		; Entera
	inc (ix+03dh)		;99f2   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;99f5
boxes_motor:		; 9: ocho menos de desgaste por cuadro
	ld a,(ix+034h)		;99f6   ; +0x34 desgaste del motor
	or a			;99f9
	jr z,boxes_motor3		;99fa   ; boxes_motor3: Como nuevo
	sub 008h		;99fc
	jr nc,boxes_motor2		;99fe   ; boxes_motor2: Lo guarda
	xor a			;9a00
boxes_motor2:		; Lo guarda
	ld (ix+034h),a		;9a01   ; +0x34 desgaste del motor
	ret nz			;9a04
boxes_motor3:		; Como nuevo
	inc (ix+03dh)		;9a05   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ld a,(ix+004h)		;9a08   ; +0x04 lo que tarda en boxes
	ld (ix+03eh),a		;9a0b   ; +0x3E cuadros que le quedan
	ret			;9a0e
boxes_neumaticos:		; 10: juego nuevo, si estan gastados
	ld a,(ix+035h)		;9a0f   ; +0x35 desgaste de los neumaticos
	cp 020h		;9a12   ; ¿un espacio?
	jr c,boxes_neumaticos2		;9a14   ; boxes_neumaticos2: Listos
	dec (ix+03eh)		;9a16   ; +0x3E cuadros que le quedan
	ret nz			;9a19
	xor a			;9a1a
	ld (ix+054h),a		;9a1b   ; +0x54 derrape: cuenta
	ld (ix+035h),a		;9a1e   ; +0x35 desgaste de los neumaticos
boxes_neumaticos2:		; Listos
	ld a,(ix+004h)		;9a21   ; +0x04 lo que tarda en boxes
	ld (ix+03eh),a		;9a24   ; +0x3E cuadros que le quedan
	inc (ix+03dh)		;9a27   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;9a2a
boxes_frenos:		; 11: frenos nuevos
	ld a,(ix+036h)		;9a2b   ; +0x36 desgaste de los frenos
	cp 020h		;9a2e   ; ¿un espacio?
	jr c,boxes_frenos2		;9a30   ; boxes_frenos2: Listos
	dec (ix+03eh)		;9a32   ; +0x3E cuadros que le quedan
	ret nz			;9a35
	xor a			;9a36
	ld (ix+036h),a		;9a37   ; +0x36 desgaste de los frenos
	ld (ix+05dh),a		;9a3a   ; +0x5D frenos rotos
boxes_frenos2:		; Listos
	inc (ix+03dh)		;9a3d   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;9a40
boxes_nitro:		; 12: los ocho nitros, uno por cuadro
	ld a,(ix+023h)		;9a41   ; +0x23 nitros
	cp 008h		;9a44
	jr nc,boxes_nitro2		;9a46   ; boxes_nitro2: Llenos
	inc a			;9a48
	ld (ix+023h),a		;9a49   ; +0x23 nitros
	ret			;9a4c
boxes_nitro2:		; Llenos
	inc (ix+03dh)		;9a4d   ; +0x3D lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes
	ret			;9a50
boxes_freno:		; Por el carril no se pasa del limite de 979F: frena solo
	ld b,000h		;9a51
	ld hl,(0d000h)		;9a53   ; 0xD000 velocidad del que toca
	ld de,(0979fh)		;9a56   ; 0x979F limite de velocidad en boxes
	xor a			;9a5a   ; sin acarreo
	sbc hl,de		;9a5b
	jr c,boxes_acelera		;9a5d   ; boxes_acelera: Y si va despacio, acelera
	ld de,00040h		;9a5f
	or a			;9a62   ; sin acarreo
	sbc hl,de		;9a63
	ret c			;9a65
	ld b,020h		;9a66   ; 32
	ret			;9a68
boxes_acelera:		; Y si va despacio, acelera
	ld a,(ix+020h)		;9a69   ; +0x20 gasolina
	or a			;9a6c
	jr z,boxes_acelera2		;9a6d   ; boxes_acelera2: Sin gasolina, con el nitro
	ld b,010h		;9a6f
	ret			;9a71
boxes_acelera2:		; Sin gasolina, con el nitro
	ld b,002h		;9a72
	ret			;9a74

; ----------------------------------------------------------------------
; DATOS hueco_9a75: Ceros. Desde 9A80 se usa de almacen para el trafico del
;   circuito
;   0x9a75..0xa000  (1419 bytes)
DATA_hueco_9a75:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9aa5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ab5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ac5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ad5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ae5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9af5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ba5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9be5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bf5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ca5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ce5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cf5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9da5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9db5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9de5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9df5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ea5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9eb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ec5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ed5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ee5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ef5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f65  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fa5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fe5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ff5  ...........
