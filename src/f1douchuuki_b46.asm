; ==========================================================================
; F1 Douchuuki - Namcot (1990) - MSX2 - disquete - 46: lo que se copia a D680
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d680


; ----------------------------------------------------------------------
; DATOS fm_notas: Nota a octava y tono del MSX-MUSIC: dos bytes por nota
;   0xd680..0xd740  (192 bytes)
DATA_fm_notas:
	defb 000h,000h	; d680
	defb 000h,001h	; d682
	defb 000h,002h	; d684
	defb 000h,003h	; d686
	defb 000h,004h	; d688
	defb 000h,005h	; d68a
	defb 000h,006h	; d68c
	defb 000h,007h	; d68e
	defb 000h,008h	; d690
	defb 000h,009h	; d692
	defb 000h,00ah	; d694
	defb 000h,00bh	; d696
	defb 001h,000h	; d698
	defb 001h,001h	; d69a
	defb 001h,002h	; d69c
	defb 001h,003h	; d69e
	defb 001h,004h	; d6a0
	defb 001h,005h	; d6a2
	defb 001h,006h	; d6a4
	defb 001h,007h	; d6a6
	defb 001h,008h	; d6a8
	defb 001h,009h	; d6aa
	defb 001h,00ah	; d6ac
	defb 001h,00bh	; d6ae
	defb 002h,000h	; d6b0
	defb 002h,001h	; d6b2
	defb 002h,002h	; d6b4
	defb 002h,003h	; d6b6
	defb 002h,004h	; d6b8
	defb 002h,005h	; d6ba
	defb 002h,006h	; d6bc
	defb 002h,007h	; d6be
	defb 002h,008h	; d6c0
	defb 002h,009h	; d6c2
	defb 002h,00ah	; d6c4
	defb 002h,00bh	; d6c6
	defb 003h,000h	; d6c8
	defb 003h,001h	; d6ca
	defb 003h,002h	; d6cc
	defb 003h,003h	; d6ce
	defb 003h,004h	; d6d0
	defb 003h,005h	; d6d2
	defb 003h,006h	; d6d4
	defb 003h,007h	; d6d6
	defb 003h,008h	; d6d8
	defb 003h,009h	; d6da
	defb 003h,00ah	; d6dc
	defb 003h,00bh	; d6de
	defb 004h,000h	; d6e0
	defb 004h,001h	; d6e2
	defb 004h,002h	; d6e4
	defb 004h,003h	; d6e6
	defb 004h,004h	; d6e8
	defb 004h,005h	; d6ea
	defb 004h,006h	; d6ec
	defb 004h,007h	; d6ee
	defb 004h,008h	; d6f0
	defb 004h,009h	; d6f2
	defb 004h,00ah	; d6f4
	defb 004h,00bh	; d6f6
	defb 005h,000h	; d6f8
	defb 005h,001h	; d6fa
	defb 005h,002h	; d6fc
	defb 005h,003h	; d6fe
	defb 005h,004h	; d700
	defb 005h,005h	; d702
	defb 005h,006h	; d704
	defb 005h,007h	; d706
	defb 005h,008h	; d708
	defb 005h,009h	; d70a
	defb 005h,00ah	; d70c
	defb 005h,00bh	; d70e
	defb 006h,000h	; d710
	defb 006h,001h	; d712
	defb 006h,002h	; d714
	defb 006h,003h	; d716
	defb 006h,004h	; d718
	defb 006h,005h	; d71a
	defb 006h,006h	; d71c
	defb 006h,007h	; d71e
	defb 006h,008h	; d720
	defb 006h,009h	; d722
	defb 006h,00ah	; d724
	defb 006h,00bh	; d726
	defb 007h,000h	; d728
	defb 007h,001h	; d72a
	defb 007h,002h	; d72c
	defb 007h,003h	; d72e
	defb 007h,004h	; d730
	defb 007h,005h	; d732
	defb 007h,006h	; d734
	defb 007h,007h	; d736
	defb 007h,008h	; d738
	defb 007h,009h	; d73a
	defb 007h,00ah	; d73c
	defb 007h,00bh	; d73e

; ----------------------------------------------------------------------
; DATOS fm_tonos: Los doce tonos del MSX-MUSIC
;   0xd740..0xd758  (24 bytes)
DATA_fm_tonos:
	defw 000abh,000b5h,000c0h,000cch,000d8h,000e5h,000f2h,00101h,00110h,00120h,00131h,00143h	; d740

; ----------------------------------------------------------------------
; DATOS psg_notas: Periodo del PSG de cada nota
;   0xd758..0xd818  (192 bytes)
DATA_psg_notas:
	defw 00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,008ebh,0086bh,007f2h,00780h,00714h	; d758
	defw 006afh,0064eh,005f4h,0059eh,0054eh,00501h,004bah,00476h,00436h,003f9h,003c0h,0038ah	; d770
	defw 00357h,00327h,002fah,002cfh,002a7h,00281h,0025dh,0023bh,0021bh,001fdh,001e0h,001c5h	; d788
	defw 001ach,00194h,0017dh,00168h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000f0h,000e3h	; d7a0
	defw 000d6h,000cah,000beh,000b4h,000aah,000a0h,00097h,0008fh,00087h,0007fh,00078h,00071h	; d7b8
	defw 0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch,00039h	; d7d0
	defw 00035h,00032h,00030h,0002dh,0002ah,00028h,00026h,08b12h,08af8h,01443h,00488h,046ffh	; d7e8
	defw 0eb06h,0c7e4h,00646h,00000h,0768bh,08206h,09abah,00001h,01174h,07e8bh,0ff12h,01246h	; d800

; ----------------------------------------------------------------------
; DATOS resto_d818: Codigo de 8086 que se quedo en el sector. b07 lee aqui los
;   volumenes (D818), los instrumentos (D918) y las envolventes (D93A): no
;   estan en el disquete
;   0xd818..0xd9e0  (456 bytes)
DATA_resto_d818:
	defb 08ah,082h,09ah,001h,088h,005h,0ffh,046h,006h,0ebh,0e5h,08bh,076h,012h,0c6h,004h	; d818  .......F....v...
	defb 000h,083h,07eh,010h,000h,074h,01ah,08dh,046h,00ah,050h,08dh,046h,004h,050h,0e8h	; d828  ..~..t..F.P.F.P.
	defb 0cbh,001h,08bh,0e5h,085h,0c0h,074h,009h,0b8h,001h,000h,081h,0c4h,0b8h,001h,05dh	; d838  ......t........]
	defb 0c3h,0c7h,046h,010h,001h,000h,08dh,086h,0dch,000h,050h,0e8h,04eh,03dh,08bh,0e5h	; d848  ..F.......P.N=..
	defb 089h,046h,00ch,040h,075h,02ch,08dh,086h,0dch,000h,050h,0e8h,082h,003h,08bh,0e5h	; d858  .F.@u,....P.....
	defb 03dh,002h,000h,089h,046h,008h,075h,002h,0ebh,037h,083h,07eh,008h,003h,075h,01bh	; d868  =...F.u..7.~..u.
	defb 08dh,086h,0dch,000h,050h,0ffh,076h,00ah,0ffh,076h,004h,0e8h,026h,002h,08bh,0e5h	; d878  ....P.v..v..&...
	defb 0ebh,009h,083h,07eh,00ch,0fch,07dh,003h,0e9h,0bah,000h,08dh,086h,07ch,001h,050h	; d888  ...~..}......|.P
	defb 0e8h,0e5h,04fh,08bh,0e5h,0e8h,025h,043h,085h,0c0h,075h,003h,0e9h,002h,0ffh,0ebh	; d898  ..O...%C..u.....
	defb 000h,033h,0c0h,081h,0c4h,0b8h,001h,05dh,0c3h,08dh,046h,014h,089h,046h,012h,08bh	; d8a8  .3.....]..F..F..
	defb 076h,012h,08ah,004h,030h,0e4h,03dh,020h,000h,075h,005h,0ffh,046h,012h,0ebh,0efh	; d8b8  v...0.= .u..F...
	defb 0c7h,046h,006h,000h,000h,08bh,076h,012h,08ah,004h,084h,0c0h,074h,01dh,030h,0e4h	; d8c8  .F....v.....t.0.
	defb 03dh,020h,000h,074h,016h,08bh,046h,006h,0ffh,046h,006h,08bh,0f0h,08bh,07eh,012h	; d8d8  = .t..F..F....~.
	defb 08ah,005h,088h,082h,02ch,001h,0ffh,046h,012h,0ebh,0dah,08bh,076h,006h,0c6h,082h	; d8e8  ....,..F....v...
	defb 02ch,001h,000h,085h,0f6h,074h,07ch,08dh,086h,02ch,001h,050h,0e8h,09dh,03ch,08bh	; d8f8  ,....t|..,.P..<.
	defb 0e5h,03dh,0ffh,0ffh,089h,046h,00ch,074h,005h,03dh,0feh,0ffh,075h,037h,083h,07eh	; d908  .=...F.t.=..u7.~
	defb 010h,000h,074h,01ah,08dh,046h,00ah,050h,08dh,046h,004h,050h,0e8h,0deh,000h,08bh	; d918  ..t..F.P.F.P....
	defb 0e5h,085h,0c0h,074h,009h,0b8h,001h,000h,081h,0c4h,0b8h,001h,05dh,0c3h,0c7h,046h	; d928  ...t........]..F
	defb 010h,001h,000h,08dh,086h,02ch,001h,050h,0ffh,076h,00ah,0ffh,076h,004h,0e8h,063h	; d938  .....,.P.v..v..c
	defb 001h,08bh,0e5h,0ebh,01dh,08bh,046h,00ch,085h,0c0h,078h,005h,0a3h,098h,019h,0ebh	; d948  ......F...x.....
	defb 008h,0ffh,076h,00ch,0e8h,024h,000h,08bh,0e5h,0b8h,001h,000h,081h,0c4h,0b8h,001h	; d958  ..v..$..........
	defb 05dh,0c3h,08bh,076h,012h,08ah,004h,030h,0e4h,085h,0c0h,074h,006h,0ffh,046h,012h	; d968  ]..v...0...t..F.
	defb 0e9h,03ch,0ffh,033h,0c0h,081h,0c4h,0b8h,001h,05dh,0c3h,055h,083h,0ech,002h,08bh	; d978  .<.3.....].U....
	defb 0ech,0ffh,076h,006h,0e8h,014h,000h,08bh,0e5h,089h,046h,006h,085h,0c0h,074h,006h	; d988  ..v.......F...t.
	defb 050h,0e8h,080h,06ch,08bh,0e5h,083h,0c4h,002h,05dh,0c3h,055h,083h,0ech,002h,08bh	; d998  P..l.....].U....
	defb 0ech,083h,07eh,006h,0feh,075h,007h,0c7h,046h,006h,019h,000h,0ebh,047h,083h,07eh	; d9a8  ..~..u..F....G.~
	defb 006h,0fdh,075h,007h,0c7h,046h,006h,004h,000h,0ebh,03ah,083h,07eh,006h,0fch,075h	; d9b8  ..u..F....:.~..u
	defb 007h,0c7h,046h,006h,016h,000h,0ebh,02dh,083h,07eh,006h,0fbh,075h,007h,0c7h,046h	; d9c8  ..F....-.~..u..F
	defb 006h,020h,000h,0ebh,020h,083h,07eh,006h	; d9d8  . .. .~.
